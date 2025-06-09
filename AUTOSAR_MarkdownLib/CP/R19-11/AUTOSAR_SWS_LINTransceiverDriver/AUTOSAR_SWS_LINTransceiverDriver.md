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

(CONC\_639)

Final to published

Restricted initial state to

Editorial changes

function

Editorial Changes

**Document Title** Specification of LIN

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 257

Transceiver Driver

**Document Change History**

1 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

Added intimation to LinIf for wakeup

Modified header file structure and

Removed SWS\_LinTrcv\_00160

Removed chapter(s) on change

Removed SWS\_LinTrcv\_00141 and

LINTRCV\_E\_PARAM\_TRCV\_WAK

LINTRCV\_E\_PARAM\_TRCV\_OPM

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

Administration

Administration

Release Management

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

Literals changed names:

are introduced.

1. the imported LIN interface

parameters (from LINInterface) are removed, instead 3 local parameters

 LINIF\_TRCV\_MODE\_NORMAL -> LINTRCV\_TRCV\_MODE\_NORMAL LINIF\_TRCV\_MODE\_STANDBY -> LINTRCV\_TRCV\_MODE\_STANDB

 LINIF\_TRCV\_MODE\_SLEEP -> LINTRCV\_TRCV\_MODE\_SLEEP

**Document Change History**

Y

Initial release

**Date Release Changed by Change Description**

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

3 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

**Disclaimer**

in writing from the publisher.

work.

4 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

<span id="page-6-0"></span>**1 Introduction**

ECU.

7 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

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

transceiver hardware.⌋ (SRS\_BSW\_00162)

<span id="page-7-0"></span>**1.2 Explicitly uncovered LIN transceiver functionality**

detection capability for diagnostics.

control" and others are not supported.

Some LIN bus transceivers offer additional functionality like ECU self test or error

ECU self test and error detection are not defined within AUTOSAR and requiring such functionality in general would lock out most currently used transceiver hardware chips. Therefore, features like "ground shift detection", "selective wakeup", "slope

8 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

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

9 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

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

10 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[6\]](#page-9-4) (SWS

11 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

Thus, the specification SWS BSW General shall be considered as additional and

required specification for LIN Transceiver Driver.

<span id="page-11-0"></span>**4 Constraints and assumptions**

cannot be used together with LIN transceiver driver.

<span id="page-11-2"></span>**4.2 Applicability to car domains**

The used APIs of underlying drivers like DIO or SPI shall be synchronous.

Implementations of underlying drivers, which do not support synchronous behavior,

This driver might be applicable in all car domains using LIN for communication.

<span id="page-11-1"></span>**4.1 Limitations**

12 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

<span id="page-12-0"></span>**5 Dependencies to other modules**

LinIf All LIN transceiver drivers are arranged below LinIf.

ComM ComM steers LIN transceiver driver communication modes via LinIf. Independent

steering of each single LIN transceiver channel is possible.

Dio Dio module is used to access LIN transceiver hardware connected via ports.

Spi Spi module is used to access LIN transceiver hardware connected via Spi

Det Det gets development error information from LIN transceiver driver.

EcuM EcuM gets wakeup information from LIN transceiver driver via LinIf.

<span id="page-12-2"></span>**5.1.1 Naming convention for transceiver driver implementation**

**[SWS\_LinTrcv\_00070]** ⌈ In case different LIN transceiver hardware

implementations are used in one ECU the function names of the different LIN

are generated. The names may be extended with a vendor ID or a type ID.⌋

transceiver drivers must be modified such that no two functions with the same names

For details, refer to the section 5.1.6 "Code file structure" of the SWS BSW General

Icu Icu module might perform LIN transceiver hardware interrupts.

*Module Dependencies*

<span id="page-12-1"></span>**5.1 File structure**

(SRS\_BSW\_00347)

[\[6\].](#page-9-4)

<span id="page-12-3"></span>**5.1.2 Code file structure**

13 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

<span id="page-13-0"></span>**5.1.3 Header file structure**

control the LIN bus transceiver hardware)

⌋ (SRS\_BSW\_00301, SRS\_BSW\_00409)

interrupts)

operation modes)

(SRS\_BSW\_00361)

**[SWS\_LinTrcv\_00067]** ⌈ The include file structure shall be as follows LinTrcv.c shall include Det.h (needed to notify about development errors) if

LinTrcv.c shall include Dio.h (DIO APIs needed to access Transceiver pins)

LinTrcv.c shall include Tm.h (needed for wait states for changing transceiver

LinTrcv.c shall include Icu.h (if ICU APIs needed to perform LIN transceiver hardware

LinTrcv.c shall include Spi.h (if the LIN bus transceiver driver use drivers for Spi to

**[SWS\_LinTrcv\_00061]** ⌈ Name of compiler specific header file is Compiler.h. All mappings of not standardized keywords of compiler specific scope shall be placed

development error detection for the module LinTrcv is enabled.

and organized in this compiler specific type and keyword header.⌋

14 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00001

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00042

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00067

<span id="page-14-0"></span>**6 Requirements Traceability**

SRS\_BSW\_00005 Modules of the µC Abstraction Layer

horizontal interfaces

compiler dependent.

SRS\_BSW\_00007 All Basic SW Modules written in C

SRS\_BSW\_00009 All Basic SW Modules shall be

standard.

function

C 2012 Standard.

SRS\_BSW\_00010 The memory consumption of all Basic

supported platforms.

SRS\_BSW\_00101 The Basic Software Module shall be

SRS\_BSW\_00159 All modules of the AUTOSAR Basic

SRS\_BSW\_00161 The AUTOSAR Basic Software shall

SRS\_BSW\_00162 The AUTOSAR Basic Software shall

SRS\_BSW\_00167 All AUTOSAR Basic Software Modules

SRS\_BSW\_00168 SW components shall be tested by a

SRS\_BSW\_00170 The AUTOSAR SW Components shall

SRS\_BSW\_00301 All AUTOSAR Basic Software Modules

information

the Basis-SW

SRS\_BSW\_00164 The Implementation of interrupt

modules

checks

configuration

SRS\_BSW\_00006 The source code of software modules

(MCAL) may not have hard coded

above the µC Abstraction Layer (MCAL) shall not be processor and

language shall conform to the MISRA

documented according to a common

SW Modules shall be documented for

a defined configuration for all

able to initialize variables and hardware in a separate initialization

Software shall support a tool based

provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

provide a hardware abstraction layer

service routines shall be done by the Operating System, complex drivers or

shall provide configuration rules and constraints to enable plausibility

function defined in a common API in

provide information about their dependency from faults, signal qualities, driver demands

shall only import the necessary

**Requirement Description Satisfied by**

15 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00002, SWS\_LinTrcv\_00005, SWS\_LinTrcv\_00007, SWS\_LinTrcv\_00008, SWS\_LinTrcv\_00012

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SRS\_BSW\_00304 All AUTOSAR Basic Software Modules

SRS\_BSW\_00306 AUTOSAR Basic Software Modules

SRS\_BSW\_00308 AUTOSAR Basic Software Modules

SRS\_BSW\_00309 All AUTOSAR Basic Software Modules

the const keyword

SRS\_BSW\_00321 The version numbers of AUTOSAR

SRS\_BSW\_00328 All AUTOSAR Basic Software Modules

SRS\_BSW\_00330 It shall be allowed to use macros

SRS\_BSW\_00331 All Basic Software Modules shall

SRS\_BSW\_00333 For each callback function it shall be

context or not

SRS\_BSW\_00334 All Basic Software Modules shall

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00342 It shall be possible to create an

SRS\_BSW\_00341 Module documentation shall contains all needed informations

meta data

information

SRS\_BSW\_00325 The runtime of interrupt service

independent

shall use the following data types instead of native C data types

shall be compiler and platform

shall not define global data in their header files, but in the C file

shall indicate all global data with readonly purposes by explicitly assigning

SRS\_BSW\_00310 API naming convention SWS\_LinTrcv\_00001,

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_LinTrcv\_00999

routines and functions that are running in interrupt context shall be kept short

SRS\_BSW\_00327 Error values naming convention SWS\_LinTrcv\_00050

Basic Software Modules shall be enumerated according specific rules

shall avoid the duplication of code

instead of functions where source code is used and runtime is critical

strictly separate error and status

specified if it is called from interrupt

provide an XML file that contains the

AUTOSAR ECU out of modules

SRS\_BSW\_00335 Status values naming convention SWS\_LinTrcv\_00999

SRS\_BSW\_00305 Data types naming convention SWS\_LinTrcv\_00999

SRS\_BSW\_00307 Global variables naming convention SWS\_LinTrcv\_00999

16 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00016, SWS\_LinTrcv\_00070

SWS\_LinTrcv\_00002

SWS\_LinTrcv\_00001

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00061

SWS\_LinTrcv\_00002, SWS\_LinTrcv\_00005, SWS\_LinTrcv\_00007, SWS\_LinTrcv\_00008, SWS\_LinTrcv\_00012

SWS\_LinTrcv\_00001, SWS\_LinTrcv\_00002, SWS\_LinTrcv\_00005, SWS\_LinTrcv\_00007, SWS\_LinTrcv\_00008, SWS\_LinTrcv\_00012

SWS\_LinTrcv\_00012

SWS\_LinTrcv\_00005, SWS\_LinTrcv\_00007

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00050

provided as source code and modules provided as object code, even mixed

instances of BSW drivers shall be in

standard return type shall be defined

implemented by AUTOSAR Basic Software Modules shall be void

callback functions shall avoid return types other than void if possible

callback functions are allowed to have

keywords of compiler specific scope shall be placed and organized in a compiler specific type and keyword

shall not return specific development

API parameter is forbidden for all AUTOSAR Basic Software Modules

specifications shall specify which other configuration files from other modules they use at least in the description

specifications shall specify at least in the description which other modules

configuration for detecting an error

SRS\_BSW\_00385 List possible error notifications SWS\_LinTrcv\_00050

SRS\_BSW\_00344 BSW Modules shall support link-time configuration

SRS\_BSW\_00347 A Naming seperation of different

SRS\_BSW\_00357 For success/failure of an API call a

SRS\_BSW\_00358 The return type of init() functions

SRS\_BSW\_00359 All AUTOSAR Basic Software Modules

SRS\_BSW\_00360 AUTOSAR Basic Software Modules

parameters

header

SRS\_BSW\_00361 All mappings of not standardized

SRS\_BSW\_00369 All AUTOSAR Basic Software Modules

SRS\_BSW\_00371 The passing of function pointers as

SRS\_BSW\_00375 Basic Software Modules shall report wake-up reasons

SRS\_BSW\_00377 A Basic Software Module can return a module specific types

SRS\_BSW\_00378 AUTOSAR shall provide a boolean

type

SRS\_BSW\_00383 The Basic Software Module

SRS\_BSW\_00384 The Basic Software Module

SRS\_BSW\_00386 The BSW shall specify the

they require

error codes via the API

place

17 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00002, SWS\_LinTrcv\_00007, SWS\_LinTrcv\_00008, SWS\_LinTrcv\_00012, SWS\_LinTrcv\_00105

SWS\_LinTrcv\_00008

SWS\_LinTrcv\_00067

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00016

SWS\_LinTrcv\_00001, SWS\_LinTrcv\_00172, SWS\_LinTrcv\_00173

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SRS\_BSW\_00398 The link-time configuration is achieved

SRS\_BSW\_00399 Parameter-sets shall be located in a

after the code

SRS\_BSW\_00400 Parameter shall be selected from

available

SRS\_BSW\_00401 Documentation of multiple instances of

SRS\_BSW\_00404 BSW Modules shall support post-build configuration

SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets

SRS\_BSW\_00406 A static status variable denoting if a

SRS\_BSW\_00407 Each BSW module shall provide a

implementation

SRS\_BSW\_00409 All production code error ID symbols

SRS\_BSW\_00410 Compiler switches shall have defined

SRS\_BSW\_00414 Init functions shall have a pointer to a

SRS\_BSW\_00417 Software which is not part of the SW-C

DEM is fully operational.

SRS\_BSW\_00413 An index-based accessing of the

parameter

SRS\_BSW\_00416 The sequence of modules to be

SRS\_BSW\_00422 Pre-de-bouncing of error status

SRS\_BSW\_00423 BSW modules with AUTOSAR

SRS\_BSW\_00426 BSW Modules shall ensure data

values

done

compiling and before linking

has been loaded and started

configuration parameters shall be

BSW module is initialized shall be initialized with value 0 before any APIs

of the BSW module is called

function to read out the version information of a dedicated module

are defined by the Dem module and shall be retrieved by the other BSW modules from Dem configuration

instances of BSW modules shall be

configuration structure as single

initialized shall be configurable

shall report error events only after the

information is done within the DEM

means of the SW-C Template

between BSW modules

interfaces shall be describable with the

consistency of data which is shared

SRS\_BSW\_00427 ISR functions shall be defined and SWS\_LinTrcv\_00999

on object code basis in the stage after

separate segment and shall be loaded

multiple sets of parameters after code

18 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00001

SWS\_LinTrcv\_00001, SWS\_LinTrcv\_00002, SWS\_LinTrcv\_00005, SWS\_LinTrcv\_00007, SWS\_LinTrcv\_00012

SWS\_LinTrcv\_00002, SWS\_LinTrcv\_00055

SWS\_LinTrcv\_00002, SWS\_LinTrcv\_00055

SWS\_LinTrcv\_00002, SWS\_LinTrcv\_00055

SWS\_LinTrcv\_00005

SWS\_LinTrcv\_00007

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00066

SWS\_LinTrcv\_00999

documented in the BSW module

SRS\_BSW\_00429 Access to OS is restricted SWS\_LinTrcv\_00999

processing functions for read/receive

allowed to be called from task bodies provided by the BSW Scheduler

provide an API to initialize the driver

support an API to send the addressed transceiver into its Standby mode

support an API to send the addressed

support an API to send the addressed transceiver into its Normal mode

support an API to read out the current operation mode of the transceiver of a

support an API to read out the reason of the last wakeup of a specified bus

support an API to enable and disable the wakeup notification for each bus

driver to directly copy up to 8 byte directly from/to the frame buffers.

shall be applicable for LIN master

upper layer about wake-up events

to wake-up a LIN channel cluster

SRS\_Lin\_01522 LIN-SDU shall be copied consistently SWS\_LinTrcv\_00999

transceiver into its Sleep mode

specified bus within the ECU

and write/transmit data path

description template

SRS\_BSW\_00432 Modules should have separate main

SRS\_BSW\_00433 Main processing functions are only

SRS\_Can\_01096 The bus transceiver driver shall

SRS\_Can\_01098 The bus transceiver driver shall

SRS\_Can\_01099 The bus transceiver driver shall

SRS\_Can\_01100 The bus transceiver driver shall

SRS\_Can\_01101 The bus transceiver driver shall

SRS\_Can\_01103 The bus transceiver driver shall

within the ECU

SRS\_Can\_01115 The bus transceiver driver shall

separately

SRS\_Lin\_01502 The LIN Interface shall support an API for RX/TX notifications.

SRS\_Lin\_01503 An API shall exist that enables the LIN

SRS\_Lin\_01504 The usage of AUTOSAR architecture

SRS\_Lin\_01515 The LIN Interface shall provide an API

SRS\_Lin\_01514 The LIN Interface shall inform an

nodes

SRS\_Can\_01097 CAN Bus Transceiver driver API shall be synchronous

internally

19 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00002, SWS\_LinTrcv\_00055

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00066

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00002, SWS\_LinTrcv\_00055

for transfer

SRS\_Lin\_01523 There shall be an API call to set the LIN bus to sleep-mode.

SRS\_Lin\_01524 The LIN Driver shall be able to put the

SRS\_Lin\_01534 The AUTOSAR LIN Transport Layer

SRS\_Lin\_01539 The Transport connection properties

SRS\_Lin\_01540 The LIN Transport Layer shall provide an API for initialization.

SRS\_Lin\_01545 The LIN Transport Layer services shall

the module.

SRS\_Lin\_01546 The LIN Interface shall contain a

master nodes.

nodes

SRS\_Lin\_01547 The LIN Driver shall support standard

SRS\_Lin\_01549 The LIN Interface needs to use a timer

SRS\_Lin\_01551 One LIN Interface shall support one or more LIN Drivers.

SRS\_Lin\_01552 The LIN Driver shall offer a Hardware independent interface.

SRS\_Lin\_01553 The LIN Driver shall fulfill the general

SRS\_Lin\_01555 The LIN driver shall have an interface

SRS\_Lin\_01556 One LIN driver shall be able to handle

SRS\_Lin\_01560 If a wakeup occurs during transition to

to the running mode

SRS\_Lin\_01564 A Schedule Table Manager shall be

SRS\_Lin\_01566 Transition to sleep-mode shall be handled

to retrieve transmit / receive

more than one LIN channel

Modules.

notifications.

SRS\_Lin\_01558 The LIN Interface shall check for

nodes

SRS\_Lin\_01563 The LIN Driver shall provide a

connections.

operation mode if needed

LIN hardware to a reduced power

shall support half-duplex physical

SRS\_Lin\_01544 Errors shall be handled SWS\_LinTrcv\_00999

not be operational before initializing

Schedule Table Handler for LIN

UART and LIN optimized HW

service for scheduling for LIN master

SPAL requirements for Basic Software

successful data transfer for LIN master

sleep-mode, this channel shall go back

notification for wake-up events

available for LIN master nodes.

shall be statically configured.

20 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00999

SWS\_LinTrcv\_00074, SWS\_LinTrcv\_00075

SRS\_Lin\_01568 The LIN Interface implementation and

SRS\_Lin\_01571 Transmission request service shall be

SRS\_Lin\_01576 The ISO 17987 specifications shall be reused as far as possible

SRS\_Lin\_01577 It shall be compatible to LIN protocol specification

SRS\_Lin\_01579 The AUTOSAR LIN Transport Layer

parameters per bus

SRS\_Lin\_01580 The LIN Transceiver Driver shall

SRS\_Lin\_01569 The LIN Interface shall support

separately

provided

SRS\_Lin\_01572 The LIN Driver shall support the

separately

SRS\_Lin\_01574 It shall be possible to have one

underlying LIN hardware.

interface shall be independent from

initialization of each LIN channel

initialization of each LIN channel

instance of the TP for each channel

shall be based on the Diagnostic Transport Layer for ISO 17987.

support separate configuration

21 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

<span id="page-21-0"></span>**7 Functional specification**

SRS\_Can\_01099, SRS\_Can\_01100)

used hardware.

optional LinTrcvSetOpMode (LinTRCV\_TRCV\_MODE\_STANDBY)

Lin Transceiver Operation Modes 7-1

<span id="page-21-1"></span>**7.1 LIN transceiver driver operation modes**

**[SWS\_LinTrcv\_00055]** ⌈ The LIN transceiver driver operation modes are described in the state diagram below.⌋ (SRS\_Lin\_01566, SRS\_Lin\_01524, SRS\_Can\_01098,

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

22 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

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

23 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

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

**[SWS\_LinTrcv\_00066]** ⌈ Wakeup notification must be supported by Lin Transceiver driver, therefore LIN transceiver driver covers 2 wakeup modes, internal wakeup by

An internal wakeup is initiated by an upper layer, e.g. by calling LinTrcv\_Init() or

Wakeup detected by LIN transceiver driver is forwarded to the upper layer through the API LinTrcv\_CheckWakeup which has to be called by the LinIf.

an upper layer or external wakeup by LIN channel.⌋ (SRS\_Lin\_01514,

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

24 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

Hint: WakeUp through ISR is not supported by the Lin Transceiver Driver but is only

25 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

E

<span id="page-24-2"></span>⌋ (SRS\_BSW\_00327, SRS\_BSW\_00385, SRS\_BSW\_00386)

**[SWS\_LinTrcv\_00074]** ⌈ Selection of wakeup mode shall be done by configuration

**[SWS\_LinTrcv\_00075]** ⌈ Support of wakeup shall be switched on and off for each

[SWS\_LinTrcv\_00161] ⌈ LinTrcv driver shall use the following APIs provided by ICU

[SWS\_LinTrcv\_00162] ⌈ LinTrcv driver shall enable the ICU channels when the

[SWS\_LinTrcv\_00163] ⌈ LinTrcv driver shall disable the ICU channels when the

*Type or error Relevance Related error code Value* 

Development LINTRCV\_E\_INVALID\_LIN\_NETWORK 0x01

Development LINTRCV\_E\_PARAM\_POINTER 0x02

Development LINTRCV\_E\_UNINIT 0x11

LINTRCV\_E\_TRCV\_NOT\_NORMAL

Development LINTRCV\_E\_TRCV\_NOT\_SLEEP

Development LINTRCV\_E\_INVALID\_TRCV\_OPMOD

parameter LinTrcvWakeUpSupport.⌋ **(**SRS\_Lin\_01580**)**

LinTrcvWakeupByBusUsed.⌋ **(**SRS\_Lin\_01580**)**

- Icu\_EnableNotification - Icu\_DisableNotification⌋ ()

<span id="page-24-1"></span><span id="page-24-0"></span>**7.5 Error classification**

**7.5.1 Development Errors**

**[SWS\_LinTrcv\_00050]** ⌈

API called with wrong parameter for LIN network

parameter

initialization

API called with null pointer

API service used without

API service called in wrong transceiver operation mode

API service called with invalid mode because optional transition is not enabled

**7.5.2 Runtime Errors**

There are no runtime errors.

LIN transceiver channel individually by configuration parameter

transceiver transmits to standby mode (LINTRCV\_STANDBY)⌋ ()

transceiver transmits to Normal mode (LINTRCV\_NORMAL)⌋ ()

Rationale: LinTrcv driver shall avoid the loss of wakeup events.

driver, to enable and disable the wakeup event notification:

AUTOSAR CP R19-11

*[hex]*

0x21 0x22

0x25

<span id="page-25-0"></span>**7.5.3 Transient Faults**

<span id="page-25-1"></span>There are no transient faults.

**7.6 Error notification**

26 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

**[SWS\_LinTrcv\_00105]** ⌈ If development errors are enabled and the state of the LIN

**[SWS\_LinTrcv\_00106]** ⌈ If development errors are enabled and any API that uses the parameter "LinNetwork" receives an invalid value for this parameter this function shall report the development error code LINTRCV\_E\_INVALID\_LIN\_NETWORK.⌋ ()

**[SWS\_LinTrcv\_00159]** ⌈ If development errors are enabled and any API that uses a

Transceiver is NOT\_ACTIVE and a function is called except LinTrcv\_Init or LinTrcv\_GetVersionInfo the corresponding function shall report the development

pointer as parameter receives a null pointer as parameter shall report the

development error code LINTRCV\_E\_PARAM\_POINTER.⌋ ()

error code LINTRCV\_E\_UNINIT.⌋ (SRS\_BSW\_00406)

<span id="page-26-0"></span>**7.7 Preconditions for driver initialization** 

hardware in time for all other users within the ECU.

the same type. ⌋ (SRS\_BSW\_00347, SRS\_BSW\_00413)

used underlying drivers.

specific state, e.g. sleep.

<span id="page-26-1"></span>**7.8 Instance concept**

<span id="page-26-2"></span>**7.9 Wait states**

wait states.

The timing requirements might be that

**[SWS\_LinTrcv\_00099]** ⌈ The LIN bus transceiver driver might use drivers for Dio or Spi to control the LIN bus transceiver hardware. Thus these drivers must be available

sequence and the access to the transceiver device, which must be fulfilled by these

The call of the LIN bus transceiver driver initialization has to be performed very early after power up to be able to read all necessary information out of the transceiver

The runtime of the used underlying services is very short and synchronous to enable the driver to keep his own timing requirements limited by the used hardware device. The runtime of the driver may be enlarged, as some hardware devices have the need

**[SWS\_LinTrcv\_00016]** ⌈ For each LIN transceiver hardware type an ECU has one LIN transceiver driver instance. One instance serves all LIN transceiver hardware of

For changing operation modes, the LIN transceiver hardware may have to perform

**[SWS\_LinTrcv\_00171]**⌈ The LIN Transceiver Driver shall use the Time service Tm\_BusyWait1us16bit to realize the wait time for transceiver state changes.⌋ ()

to have the port pin level valid for e.g. 50µs before changing it again to reach a

and ready to operate before the LIN bus transceiver driver is initialized.⌋ ()

The LIN transceiver driver may have timing requirements for the initialization

27 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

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

Lin\_GeneralTypes.h LinTrcv\_TrcvWakeupModeType

Lin\_GeneralTypes.h LinTrcv\_TrcvWakeupReasonType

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

**[SWS\_LinTrcv\_00172]**⌈

*Elements*

Lin\_GeneralTypes

28 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

*Type* --

*Comment* --

LINTRCV\_TRCV\_MODE\_NORMAL -- Transceiver mode NORMAL

LINTRCV\_TRCV\_MODE\_STANDBY -- Transceiver mode STANDBY

addressed network.

addressed network.

network.

The notification for wakeup events is enabled on the

The notification for wakeup events is disabled on the

A stored wakeup event is cleared on the addressed

LINTRCV\_TRCV\_MODE\_SLEEP -- Transceiver mode SLEEP

*Description* Configuration data structure of the LinTrcv module.

*Description* Operating modes of the LIN Transceiver Driver

*Available via* LinTrcv.h

**8.2.2 LinTrcv\_TrcvModeType**

*Name* LinTrcv\_TrcvModeType

**8.2.3 LinTrcv\_TrcvWakeupModeType**

*Name* LinTrcv\_TrcvWakeupModeType

LINTRCV\_WUMODE\_ ENABLE --

LINTRCV\_WUMODE\_ DISABLE --

LINTRCV\_WUMODE\_ CLEAR --

*Description* Wake up operating modes of the LIN Transceiver Driver.

<span id="page-28-0"></span>⌋(SRS\_BSW\_00414)

**[SWS\_LinTrcv\_00168]**⌈

*Kind* Enumeration

*Available via* LinTrcv.h

**[SWS\_LinTrcv\_00169]**⌈

*Kind* Enumeration

*via* Lin\_GeneralTypes.h

*Range*

<span id="page-28-1"></span>⌋()

*Range*

*Available* 

⌋()

29 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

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

<span id="page-29-0"></span>**8.2.4 LinTrcv\_TrcvWakeupReasonType**

*Name* LinTrcv\_TrcvWakeupReasonType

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

**[SWS\_LinTrcv\_00170]**⌈

*Kind* Enumeration

*Range*

*Available* 

⌋()

30 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

<span id="page-30-0"></span>**8.3 Function definitions**

*Service Name* LinTrcv\_Init

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* LinTrcv.h

NULL\_PTR value⌋ (SRS\_BSW\_00414)

NULL\_PTR value.

⌋ ()

Caveats:

usable before.

**[SWS\_LinTrcv\_00119]** ⌈

LINTRCV\_TRCV\_MODE\_SLEEP.

)

void LinTrcv\_Init (

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

⌋(SRS\_BSW\_00310, SRS\_BSW\_00358, SRS\_BSW\_00371, SRS\_BSW\_00414,

**[SWS\_LinTrcv\_00173**]⌈ The Configuration pointer configPtr shall always have a

The Configuration pointer configPtr is currently not used and shall therefore be set

The function LinTrcv\_Init shall set the LIN transceiver hardware to the state

The initialization sequence after reset (e.g. power up) is a critical phase for the LIN

transceiver hardware. Therefore all necessary BSW drivers must be initialized and

transceiver driver. The driver will use SPAL functionality (DIO) to access the

*Description* Initializes the Lin Transceiver Driver module.

SRS\_BSW\_00101, SRS\_Can\_01096, SRS\_Can\_01097)

const LinTrcv\_ConfigType\* ConfigPtr

<span id="page-30-1"></span>**8.3.1 LinTrcv\_Init**

*Syntax*

**[SWS\_LinTrcv\_00001]**⌈

31 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

32 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

channel LinNetwork to the value of LINTRCV\_TRCV\_MODE\_STANDBY if one of

a) the channel LinNetwork is in mode LINTRCV\_TRCV\_MODE\_SLEEP and the optional transition from this mode to LINTRCV\_TRCV\_MODE\_STANDBY is enabled.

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

⌋(SRS\_BSW\_00310, SRS\_BSW\_00357, SRS\_BSW\_00369, SRS\_BSW\_00371,

**[SWS\_LinTrcv\_00108]** ⌈ The function LinTrcv\_SetOpMode shall switch the internal state of channel LinNetwork to the value of the parameter OpMode which can be LINTRCV\_TRCV\_MODE\_NORMAL, LINTRCV\_TRCV\_MODE\_STANDBY or

SRS\_BSW\_00406, SRS\_Lin\_01566, SRS\_Lin\_01524, SRS\_Can\_01097,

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

LINTRCV\_TRCV\_MODE\_SLEEP.⌋ ()

the follwing conditions is fullfilled:

parameter OpMode.

SRS\_Can\_01098, SRS\_Can\_01099, SRS\_Can\_01100)

*(in)*

*[hex]* 0x01

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

b) the channel LinNetwork is in mode LINTRCV\_TRCV\_MODE\_NORMAL and the optional transition from this mode to LINTRCV\_TRCV\_MODE\_STANDBY is enabled.

channel LinNetwork to the value of LINTRCV\_TRCV\_MODE\_SLEEP if one of

b) the channel LinNetwork is in mode LINTRCV\_TRCV\_MODE\_STANDBY and the optional transition from this mode to LINTRCV\_TRCV\_MODE\_SLEEP is enabled.

channel LinNetwork to the value of LINTRCV\_TRCV\_MODE\_NORMAL if one of

b) the channel LinNetwork is in mode LINTRCV\_TRCV\_MODE\_STANDBY and the optional transition from this mode to LINTRCV\_TRCV\_MODE\_NORMAL is enabled.

**[SWS\_LinTrcv\_00111]** ⌈ This API is applicable to each transceiver with each value for parameter LinTrcv\_SetOpMode regardless of whether the transceiver hardware supports these modes or not. This is to simplify the view of the LinIf to the assigned

**[SWS\_LinTrcv\_00112]** ⌈ If the requested mode is not supported by the underlying transceiver hardware, the function LinTrcv\_SetOpMode shall return E\_NOT\_OK.

**[SWS\_LinTrcv\_00113]** ⌈ If there is no/incorrect communication to the transceiver,

**[SWS\_LinTrcv\_00114]** ⌈ If development error detection for the module LinTrcv is

LINTRCV\_STANDBY is not enabled, the function LinTrcv\_SetOpMode shall report

**[SWS\_LinTrcv\_00148]** ⌈ If development error detection for the module LinTrcv is

LINTRCV\_TRCV\_MODE\_STANDBY and the channel LinNetwork is in mode LINTRCV\_NORMAL but the optional transition from LINTRCV\_NORMAL to

LINTRCV\_TRCV\_MODE\_STANDBY and the channel LinNetwork is in mode

LINTRCV\_SLEEP but the optional transition from LINTRCV\_SLEEP to

a) the channel LinNetwork is in mode LINTRCV\_TRCV\_MODE\_NORMAL

The function LinTrcv\_SetOpMode shall switch the internal state of

The function LinTrcv\_SetOpMode shall switch the internal state of

the function LinTrcv\_SetOpMode shall return E\_NOT\_OK.⌋ ()

If the function LinTrcv\_SetOpMode is called with OpMode ==

the development error LINTRCV\_E\_INVALID\_TRCV\_OPMODE.⌋ ()

If the function LinTrcv\_SetOpMode is called with OpMode ==

the development error LINTRCV\_E\_INVALID\_TRCV\_OPMODE.⌋ ()

a) the channel LinNetwork is in mode LINTRCV\_TRCV\_MODE\_SLEEP

⌋ ()

⌋ ()

⌋ ()

⌋ ()

bus. ⌋ ()

enabled:

enabled:

enabled:

**[SWS\_LinTrcv\_00110]** ⌈

**[SWS\_LinTrcv\_00147]** ⌈

the follwing conditions is fullfilled:

the follwing conditions is fullfilled:

33 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

**[SWS\_LinTrcv\_00115]** ⌈ If development error detection for the module LinTrcv is

LINTRCV\_STANDBY is not enabled, the function LinTrcv\_SetOpMode shall report

If optional transition from LINTRCV\_STANDBY to LINTRCV\_SLEEP is not enabled

LINTRCV\_TRCV\_MODE\_NORMAL, the function LinTrcv\_SetOpMode shall report

**[SWS\_LinTrcv\_00149]** ⌈ If development error detection for the module LinTrcv is

**[SWS\_LinTrcv\_00116]** ⌈ If development error detection for the module LinTrcv is

LinTrcv\_SetOpMode shall report the development error LINTRCV\_E\_UNINIT.⌋ ()

**[SWS\_LinTrcv\_00117]** ⌈ If development error detection for the module LinTrcv is

**[SWS\_LinTrcv\_00157]** ⌈ A mode request of the current mode is allowed and shall

LINTRCV\_TRCV\_MODE\_SLEEP and the channel LinNetwork is not in mode

If optional transition from LINTRCV\_STANDBY to LINTRCV\_NORMAL is not enabled and the function LinTrcv\_SetOpMode is called with OpMode == LINTRCV\_TRCV\_MODE\_NORMAL and the channel LinNetwork is not in mode LINTRCV\_TRCV\_MODE\_SLEEP, the function LinTrcv\_SetOpMode shall report

and the function LinTrcv\_SetOpMode is called with OpMode ==

the development error LINTRCV\_E\_TRCV\_NOT\_NORMAL.⌋ ()

the development error LINTRCV\_E\_TRCV\_NOT\_SLEEP.⌋ ()

If called before the LinTrcv module has been initialized, the function

If called with an invalid network number LinNetwork, the function

LinTrcv\_SetOpMode shall report the development error

LINTRCV\_E\_INVALID\_LIN\_NETWORK.⌋ ()

not lead to an error even if DET is enabled.⌋ ()

enabled:

enabled:

enabled:

34 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

35 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

<span id="page-34-0"></span>**8.3.3 LinTrcv\_GetOpMode**

*Service Name* LinTrcv\_GetOpMode

)

Std\_ReturnType LinTrcv\_GetOpMode (

LinTrcv\_TrcvModeType\* OpMode

*(in)* LinNetwork LIN network to which API call has to be applied

*Description* API detects the actual software state of LIN transceiver driver.

state of the LIN transceiver driver in the parameter OpMode.⌋ ()

the function LinTrcv\_GetOpMode shall return E\_NOT\_OK.⌋ ()

If called before the LinTrcv module has been initialized, the function

If called with an invalid network number LinNetwork, the function

LinTrcv\_GetOpMode shall report the development error

LINTRCV\_E\_INVALID\_LIN\_NETWORK.⌋ ()

*(out)* OpMode Pointer to operation mode of the bus the API is applied to.

⌋(SRS\_BSW\_00310, SRS\_BSW\_00369, SRS\_BSW\_00371, SRS\_BSW\_00377,

**[SWS\_LinTrcv\_00121]** ⌈ The function LinTrcv\_GetOpMode shall return the actual

**[SWS\_LinTrcv\_00122]** ⌈ If there is no/incorrect communication to the transceiver,

**[SWS\_LinTrcv\_00123]** ⌈ If development error detection for the module LinTrcv is

LinTrcv\_GetOpMode shall report the development error LINTRCV\_E\_UNINIT.⌋ ()

**[SWS\_LinTrcv\_00124]** ⌈ If development error detection for the module LinTrcv is

E\_OK: will be returned if the operation mode is detected E\_NOT\_OK: will be returned, if service request is failed due to development errors or the operation mode is not detected.

uint8 LinNetwork,

**[SWS\_LinTrcv\_00005]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

enabled:

enabled:

*[hex]* 0x02

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Return value* Std\_Return-

*Available via* LinTrcv.h

Type

SRS\_Can\_01097, SRS\_Can\_01101)

36 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

**[SWS\_LinTrcv\_00126]** ⌈ The function LinTrcv\_GetBusWuReason shall return the

**[SWS\_LinTrcv\_00125]** ⌈ If development error detection for the module LinTrcv is

If called with OpMode == NULL, the function LinTrcv\_GetOpMode shall report the

<span id="page-35-0"></span>The number of supported busses is statically set in the configuration phase.

Std\_ReturnType LinTrcv\_GetBusWuReason (

LinTrcv\_TrcvWakeupReasonType\* Reason

*(in)* LinNetwork LIN network to which API call has to be applied

*(out)* Reason Pointer to wakeup reason of the bus the API is applied to.

reasons depends strongly on the LIN transceiver hardware.

⌋(SRS\_BSW\_00310, SRS\_BSW\_00369, SRS\_BSW\_00371, SRS\_BSW\_00377,

reason for the wake up that the LIN transceiver has detected in the parameter

SRS\_BSW\_00406, SRS\_Can\_01097, SRS\_Can\_01103)

E\_OK: will be returned if the wake up reason is detected E\_NOT\_OK: will be returned, if service request is failed due to development errors or the wakeup reason is not detected.

This API provides the reason for the wakeup that the LIN transceiver has detected in the parameter "Reason". The ability to detect and differentiate the possible wakeup

development error LINTRCV\_E\_PARAM\_POINTER.⌋ ()

uint8 LinNetwork,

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

Reason⌋ ()

*(inout)* None

*Return value* Std\_Return-

*Available via* LinTrcv.h

Type

*[hex]* 0x03

Configuration:

**[SWS\_LinTrcv\_00127]** ⌈ If there is no/incorrect communication to the transceiver,

**[SWS\_LinTrcv\_00128]** ⌈ If development error detection for the module LinTrcv is

LinTrcv\_GetBusWuReason shall report development error LINTRCV\_E\_UNINIT.

**[SWS\_LinTrcv\_00129]** ⌈ If development error detection for the module LinTrcv is

**[SWS\_LinTrcv\_00130]** ⌈ If development error detection for the module LinTrcv is

If called with Reason == NULL, the function LinTrcv\_GetBusWuReason shall

The number of supported busses is statically set in the configuration phase.

Be aware that if more than one bus is available each bus may report a different wakeup reason. E.g. if an ECU has LIN, a wakeup by LIN may occur and the

The LIN transceiver driver has a "per bus" view and does not vote the more important reason or sequence internally. The same may be true if e.g. one transceiver controls

the function LinTrcv\_GetBusWuReason shall return E\_NOT\_OK.⌋ ()

If called before the LinTrcv module has been initialized, the function

If called with an invalid network number LinNetwork, the function LinTrcv\_GetBusWuReason shall report development error

report the development error LINTRCV\_E\_PARAM\_POINTER.⌋ ()

incoming data may cause an internal wakeup for another LIN bus.

void LinTrcv\_GetVersionInfo (

Std\_VersionInfoType\* versioninfo

<span id="page-36-0"></span>the power supply and the other is just powered or un-powered.

LINTRCV\_E\_INVALID\_LIN\_NETWORK.⌋ ()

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

*Parameters (in)* None

*(inout)* None

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Reentrant

⌋ ()

37 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

*Parameters (out)* versioninfo Pointer to version information of this module.

in Std\_VersionInfoType in "AUTOSAR\_SWS\_StandardTypes".⌋ ()

report development error LINTRCV\_E\_PARAM\_POINTER.⌋ ()

uint8 LinNetwork

parameter "versioninfo".

*Description* This service provides the version information of this module through the

⌋(SRS\_BSW\_00310, SRS\_BSW\_00369, SRS\_BSW\_00371, SRS\_BSW\_00406,

**[SWS\_LinTrcv\_00131]** ⌈ The function LinTrcv\_GetVersionInfo shall return the version information of this module. The version information contains all data defined

**[SWS\_LinTrcv\_00134]** ⌈ If development error detection for the module LinTrcv is

If called with VersionInfo == NULL, the function LinTrcv\_GetVersionInfo shall

Std\_ReturnType LinTrcv\_CheckWakeup (

*Parameters (in)* LinNetwork LIN network to which API call has to be applied.

detected

*Description* Notifies the calling function if a wakeup is detected.

*Return value* None

*Available via* LinTrcv.h

<span id="page-37-0"></span>**8.3.6 LinTrcv\_CheckWakeup**

*Service Name* LinTrcv\_CheckWakeup

)

**[SWS\_LinTrcv\_00012]**⌈

*Service ID [hex]* 0x07

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* LinTrcv.h

Type

SRS\_BSW\_00406, SRS\_Can\_01097)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

SRS\_BSW\_00407)

enabled:

*Syntax*

*Parameters* 

38 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

⌋(SRS\_BSW\_00310, SRS\_BSW\_00369, SRS\_BSW\_00371, SRS\_BSW\_00375,

E\_OK: Will be returned, if a wakeup has been detected. E\_NOT\_OK: Will be returned, if no wakeup has been

**[SWS\_LinTrcv\_00144]** ⌈ If development error detection for the module LinTrcv is

LinTrcv\_CheckWakeup shall report the development error LINTRCV\_E\_UNINIT.

**[SWS\_LinTrcv\_00145]** ⌈ If development error detection for the module LinTrcv is

**[SWS\_LinTrcv\_00166]**⌈ The function LinTrcv\_CheckWakeup shall evaluate the wakeup on the addressed LIN network. When a wake-up event on the addressed LIN network is detected (e.g. dominant bus state or negative edge at wakeup pin), the function LinTrcv\_CheckWakeup shall notify the ECU State Manager module

**[SWS\_LinTrcv\_00167]**⌈ If development error detection for the module LinTrcv is enabled: If the addressed LIN network is not in mode LINTRCV\_TRCV\_MODE\_SLEEP,

the function LinTrcv\_CheckWakeup shall report the development error

Std\_ReturnType LinTrcv\_SetWakeupMode (

LinTrcv\_TrcvWakeupModeType TrcvWakupMode

If called before the LinTrcv module has been initialized, the function

If called with an invalid network number LinNetwork, the function LinTrcv\_CheckWakeup shall report the development error

immediately via the EcuM\_SetWakeupEvent and LinIf via

LinIf\_WakeupConfirmation callback function.⌋ ()

See configuration parameter LinTrcvWakeUpSupport.

uint8 LINNetwork,

LINTRCV\_E\_TRCV\_NOT\_SLEEP.⌋ ()

<span id="page-38-0"></span>**8.3.7 LinTrcv\_SetWakeupMode**

)

*Service Name* LinTrcv\_SetWakeupMode

**[SWS\_LinTrcv\_00009]**⌈

LINTRCV\_E\_INVALID\_LIN\_NETWORK.⌋ ()

enabled:

enabled:

Configuration:

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x05

*Sync/Async* Synchronous

*Reentrancy* non Reentrant

TrcvWakup

⌋ ()

39 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

LINNetwork LIN network to which API call has to be applied

Mode Requested transceiver wakup reason.

E\_OKwill be returned if the transceiver state has been changed to

E\_NOT\_OK will be returned, if service request is failed due to

development errors or the wakeup mode is not set.

the requested mode.

*Description* This API enables, disables and clears the notification for wakeup events on the

**[SWS\_LinTrcv\_00135]** ⌈ **Enabled:** If the function LinTrcv\_SetWakeupMode is called with TrcvWakeupMode == LINTRCV\_WUMODE\_ENABLE and if the LinTrcv module has a stored wakeup event pending for the addressed bus, the LinTrcv module shall execute the notification within the API call or immediately after

**[SWS\_LinTrcv\_00136]** ⌈ **Disabled:** If the function LinTrcv\_SetWakeupMode is

notifications for wakeup events are disabled on the addressed network. It is required by the transceiver device and the underlying communication driver to detect the wakeup events and store it internally in order to raise the event when the wakeup

**[SWS\_LinTrcv\_00137]** ⌈ **Clear:** If the function LinTrcv\_SetWakeupMode is called with TrcvWakeupMode == LINTRCV\_WUMODE\_CLEAR, then a stored

wakeup event is cleared on the addressed network. Clearing of wakeup events have to be used when the wake up notification is disabled to clear all stored wake up

**[SWS\_LinTrcv\_00138]** ⌈ If there is no/incorrect communication to the transceiver,

**[SWS\_LinTrcv\_00139]** ⌈ If development error detection for the module LinTrcv is

LinTrcv\_SetWakeupMode shall report development error LINTRCV\_E\_UNINIT.⌋

**[SWS\_LinTrcv\_00140]** ⌈ If development error detection for the module LinTrcv is

the function LinTrcv\_SetWakeupMode shall return E\_NOT\_OK.⌋ ()

If called before the LinTrcv has been initialized, the function

If called with an invalid network number LinNetwork, the function LinTrcv\_SetWakeupMode shall report development error

called with TrcvWakeupMode == LINTRCV\_WUMODE\_DISABLE, then the

*Parameters* 

*Parameters* 

⌋()

enabled:

enabled:

()

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* LinTrcv.h

Type

(depending on the implementation).⌋ ()

notification is enabled again.⌋ ()

events under control of the higher layer.⌋ ()

LINTRCV\_E\_INVALID\_LIN\_NETWORK.⌋ ()

addressed network.

40 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

41 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

This chapter lists all functions provided by the LinTrcv module and called directly by the Basic Software Module Scheduler. There are no cyclical called functions provided

This chapter defines all interfaces which are required to fulfill the core functionality of

during CheckWakeup or after power on by bus.

This chapter defines all interfaces which are required to fulfill an optional functionality

The LIN Driver or LIN Transceiver Driver will call this function to report the wake up source after the successful wakeup detection

There are no callback notifications provided by Lin Transceiver Driver.

In this chapter all interfaces required from other modules are listed.

*File Description*

*File Description*

Det\_ReportError Det.h Service to report development errors.

Dio\_ReadChannel Dio.h Returns the value of the specified DIO channel.

Dio\_ReadPort Dio.h Returns the level of all channels of that port.

Dio\_WriteChannel Dio.h Service to set a level of a channel.

ChannelGroup Dio.h This Service reads a subset of the adjoining bits of a port.

<span id="page-40-0"></span>**8.4 Scheduled functions**

<span id="page-40-1"></span>**8.5 Call-back notifications**

<span id="page-40-2"></span>**8.6 Expected Interfaces**

<span id="page-40-3"></span>**8.6.1 Mandatory Interfaces**

**[SWS\_LinTrcv\_91002]**⌈

*API Function Header* 

Confirmation LinIf.h

<span id="page-40-4"></span>**8.6.2 Optional Interfaces**

**[SWS\_LinTrcv\_91003]**⌈

*API Function Header* 

the module.

LinIf\_Wakeup-

of the module.

Dio\_Read-

⌋()

by Lin Transceiver Driver.

Group Dio.h Service to set a subset of the adjoining bits of a port to a specified

level.

Spi\_SyncTransmit Spi.h Service to transmit data on the SPI bus

There are no configurable interfaces for LIN transceiver driver.

waiting time.

reference is configured for the parameter LinTrcvIcuChannelRef.⌋ ()

Notification Icu.h This function disables the notification of a channel.

Notification Icu.h This function enables the notification on the given channel.

Spi\_GetStatus Spi.h Service returns the SPI Handler/Driver software module status.

Spi\_ReadIB Spi.h Service for reading synchronously one or more data from an IB SPI

Spi\_SetupEB Spi.h Service to setup the buffers and the length of data for the EB SPI Handler/Driver Channel specified.

Spi\_WriteIB Spi.h Service for writing one or more data to an IB SPI Handler/Driver Channel specified by parameter.

Wait1us16bit Tm.h Performs busy waiting by polling with a guaranteed minimum

[SWS\_LinTrcv\_00165] ⌈ LinTrcv driver shall enable/disable ICU channels only if

Handler/Driver Channel specified by parameter.

Dio\_WritePort Dio.h Service to set a value of the port.

WakeupEvent EcuM.h Sets the wakeup event.

Dio\_WriteChannel-

EcuM\_Set-

Icu\_Disable-

Icu\_Enable-

Tm\_Busy-

<span id="page-41-0"></span>**8.6.3 Configurable interfaces**

⌋()

42 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

<span id="page-42-0"></span>**9 Sequence diagrams**

Manager.

For all wakeup related sequence diagrams please refer to chapter 9 of ECU State

43 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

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

44 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

Container gives LIN transceiver driver information about a single LIN transceiver channel. Any LIN transceiver driver has

such LIN transceiver channels.

LinTrcvGeneral 1 Container gives LIN transceiver driver basic information.

<span id="page-44-0"></span>**10.2 Containers and configuration parameters**

<span id="page-44-1"></span>**10.2.1 Variants**

<span id="page-44-2"></span>**10.2.2 LinTrcv**

*Included Containers* 

meanings of the parameters are described in preceding chapters.

meanings of the parameters describe Chapters 7 and Chapter 8.

*Module Description* Configuration of LIN Transceiver Driver module

*SWS Item* **ECUC\_LinTrcv\_00161 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

*Module Name LinTrcv*

*Post-Build Variant Support* false

LinTrcvChannel 1..\*

The following chapters summarize all configuration parameters. The detailed

The following chapters summarize all configuration parameters. The detailed

45 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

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

*SWS Item* **ECUC\_LinTrcv\_00090 :** 

*SWS Item* **ECUC\_LinTrcv\_00001 :**  *Name* LinTrcvDevErrorDetect

*Container Name* LinTrcvGeneral

*Parent Container* LinTrcvGeneral

*Parent Container* LinTrcv

<span id="page-45-0"></span>**10.2.3 LinTrcvGeneral**

*Configuration Parameters* 

+container +subContainer

*Description* Container gives LIN transceiver driver basic information.

LinTrcvEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \* LinTrcvChannelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+container

46 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

true: detection and notification is enabled.

false: detection and notification is disabled.

*Description* Switches the development error detection and notification on or off.

AUTOSAR CP R19-11

None: EcucEnumerationLiteralDef

Timer\_1us16bit: EcucEnumerationLiteralDef

+literal

+literal

LinTrcvDioAccess: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

+choice

LinTrcvSpiSequence: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* LinTrcvTimerType *Parent Container* LinTrcvGeneral

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false

*Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_LinTrcv\_00159 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_LinTrcv\_00003 :**  *Name* LinTrcvVersionInfoApi *Parent Container* LinTrcvGeneral

*Type* EcucBooleanParamDef

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* LinTrcvIndex *Parent Container* LinTrcvGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinTrcv\_00153 :** 

*Type* EcucIntegerParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Type of the Time Service Predefined Timer.

*Range* None None

*Link time* -- *Post-build time* --

present it shall have the Id 0.

*Link time* -- *Post-build time* --

*Description* Specifies the InstanceId of this module instance. If only one instance is

Timer\_1us16bit 16 bit 1us timer

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

47 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

*Description* Switches version information API on and off. If switched off, function need

not be present in compiled code.

True: Is used False: Is not used

*Value Configuration Class Pre-compile time* X All Variants

*Description* Wait time for transceiver state changes in seconds.

*Value Configuration Class Pre-compile time* X All Variants

True: Is used False: Is not used

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

dependency: LinTrcvWakeupByBusUsed

*Description* Maps the Lin transceiver driver to zero or multiple ECUC partitions to make

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Name* LinTrcvWaitTime *Parent Container* LinTrcvGeneral

*Type* EcucFloatParamDef

*Range* [0 .. 2.55E-4]

*Scope / Dependency* scope: local

*Parent Container* LinTrcvGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* LinTrcvGeneral

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_LinTrcv\_00107 :**  *Name* LinTrcvWakeUpSupport

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinTrcv\_00162 :**  *Name* LinTrcvEcucPartitionRef

*Type* Reference to [ EcucPartition ]

*SWS Item* **ECUC\_LinTrcv\_00160 :** 

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Informs whether wake up is supported or not. In case wake up is not

transceiver by LinTrcvWakeupSourceRef.

supported by LIN transceiver hardware the setting shall be false. The wake

the modules API available in this partition. The Lin transceiver driver will

operate as an independent instance in each of the partitions.

up ability may be switched on or off for each channel of one LIN

48 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

*Link time* --

*Pre-compile time* X All Variants

*Post-build time* --

*Link time* -- *Post-build time* --

<span id="page-48-0"></span>**[SWS\_LinTrcv\_00175]** ⌈The module will operate as an independent instance in each of the partitions, means the called API will only target the partition it is called in.⌋()

> Container gives LIN transceiver driver information about a single LIN transceiver channel. Any LIN transceiver driver has such LIN transceiver

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_LinTrcv\_00091 :** 

*SWS Item* **ECUC\_LinTrcv\_00011 :** 

*Name* LinTrcvChannelId *Parent Container* LinTrcvChannel

channels.

*Description* Unique identifier of the LIN Transceiver Channel.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Shall the related LIN transceiver channel be used?

True: Is used False Is not used

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Container Name* LinTrcvChannel

*Parent Container* LinTrcv

*No Included Containers* 

**10.2.4 LinTrcvChannel**

*Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Default value* true *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* LinTrcvChannel

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_LinTrcv\_00004 :**  *Name* LinTrcvChannelUsed *Parent Container* LinTrcvChannel

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinTrcv\_00006 :**  *Name* LinTrcvWakeupByBusUsed

*Description* 

49 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

*Description* Is wake up by bus supported? If LIN transceiver hardware does not

support wake up by bus value is always FALSE. If LIN transceiver hardware supports wake up by bus value is TRUE or FALSE depending

The ECUC partition referenced is a subset of the ECUC partitions where

whether it is used or not. TRUE = Is used. FALSE = Is not used.

*Link time* -- *Post-build time* --

dependency: LinTrcvWakeUpSupport

*Description* Maps one single Lin transceiver channel to zero or one ECUC partitions.

*Pre-compile time* X All Variants

*Description* Reference to the IcuChannel to enable/disable the interrupts for wakeups.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

the Lin transceiver driver is mapped to.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ IcuChannel ]

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* LinTrcvChannel

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* LinTrcvChannel

*SWS Item* **ECUC\_LinTrcv\_00012 :**  *Name* LinTrcvWakeupSourceRef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_LinTrcv\_00157 :**  *Name* LinTrcvIcuChannelRef *Parent Container* LinTrcvChannel

*Post-Build Variant* 

*Class* 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinTrcv\_00163 :** 

*Name* LinTrcvChannelEcucPartitionRef

*Type* Reference to [ EcucPartition ]

50 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

*Description* Reference to a wakeup source in the EcuM configuration. This reference is

only needed if LinTrcvWakeupByBusUsed is true. Implementation Type:

reference to EcuM\_WakeupSourceType.

*Pre-compile time* X All Variants

*Type* Symbolic name reference to [ EcuMWakeupSource ]

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

reference one of these ECUC partitions as well.⌋()

channel shall all reference the same ECUC partition.⌋()

**[SWS\_LinTrcv\_00176]** ⌈The ECUC partitions referenced by

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

dependency: LinTrcvWakeupByBusUsed

LinTrcvAccess 1 Container gives LIN transceiver driver access about a single LIN transceiver channel.

LinTrcvChannelEcucPartitionRef shall be a subset of the ECUC partitions referenced

**[SWS\_LinTrcv\_00178]** ⌈If LinTrcvEcucPartitionRef references one or more ECUC partitions, LinTrcvChannelEcucPartitionRef shall have a multiplicity of one and

**[SWS\_LinTrcv\_00177]** ⌈LinTrcvChannel and LinChannel of one communication

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

by LinTrcvEcucPartitionRef .()

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

51 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

LinTrcvChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

> LinTrcvChannelUsed: EcucBooleanParamDef defaultValue = true

min = 0 max = 255

+parameter

+parameter

+reference

+parameter

+subContainer

+reference

+reference

*SWS Item* **ECUC\_LinTrcv\_00154 :** 

*Choice container Name* LinTrcvAccess *Parent Container* LinTrcvChannel

<span id="page-51-0"></span>**10.2.5 LinTrcvAccess**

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

52 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

*Description* Container gives LIN transceiver driver access about a single LIN

AUTOSAR CP R19-11

EcuMWakeupSourceId: EcucIntegerParamDef symbolicNameValue = true

min = 0 max = 31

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

Container gives LIN transceiver driver information about accessing ports and port pins. In addition relation between LIN

information is given. If a LIN transceiver hardware has no Dio

Container gives LIN transceiver driver information about one

If a LIN transceiver hardware has no SPI interface, there is no

transceiver hardware pin names and Dio port access

One SPI sequence used by LIN transceiver driver is in exclusive use for it. No other driver is allowed to access this sequence. LIN transceiver driver may use one sequence to access n LIN transceiver hardwares chips of the same type or n sequences are used to access one single LIN transceiver

interface, there is no instance of this container.

LinTrcvSpiSequenceName: EcucReferenceDef requiresSymbolicNameValue = true

SpiSequence: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

Container gives LIN transceiver driver information about accessing ports and port pins. In addition relation between LIN transceiver hardware pin names and Dio port access information is given. If a LIN transceiver hardware has no Dio interface, there is no instance of this container.

+destination

transceiver channel.

SPI sequence.

hardware chip.

instance of this container.

*Container Name Multiplicity Scope / Dependency* 

LinTrcvSpiSequence: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice +reference

LinTrcvDioAccess: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

*SWS Item* **ECUC\_LinTrcv\_00094 :**  *Container Name* LinTrcvDioAccess *Parent Container* LinTrcvAccess

*Container Name Multiplicity Scope / Dependency* 

*Container Choices* 

LinTrcvAccess: EcucChoiceContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

<span id="page-52-0"></span>**10.2.6 LinTrcvDioAccess**

*Configuration Parameters* 

*Included Containers* 

*Description* 

LinTrcvDioAccess 0..1

LinTrcvSpiSequence 0..1

53 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

LinTrcvDioChannelAccess 1..\* Container gives DIO channel access by single Lin transceiver

channel.

AUTOSAR CP R19-11

SpiSequenceId: EcucIntegerParamDef symbolicNameValue = true max = 255

+parameter

<span id="page-53-0"></span>**10.2.7 LinTrcvDioChannelAccess**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_LinTrcv\_00158 :**  *Container Name* LinTrcvDioChannelAccess

*SWS Item* **ECUC\_LinTrcv\_00009 :**  *Name* LinTrcvHardwareInterfaceName *Parent Container* LinTrcvDioChannelAccess

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_LinTrcv\_00102 :**  *Name* LinTrcvDioSymRefName *Parent Container* LinTrcvDioChannelAccess

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Choice Reference to a DIO Port, DIO Channel or DIO Channel Group. This

LINTRCV\_DIO\_CHANNEL\_SYM\_NAME and

*Type* Choice reference to [ DioChannel , DioChannelGroup , DioPort ]

*Link time* -- *Post-build time* --

reference replaces the LINTRCV\_DIO\_PORT\_SYM\_NAME,

LINTRCV\_DIO\_GROUP\_SYM\_NAME references in the Lin Trcv SWS.

*Description* Container gives DIO channel access by single Lin transceiver channel.

*Description* LIN transceiver hardware interface name. It is typically the name of a pin.

LINTRCV\_DIO\_PORT\_SYMBOLIC\_NAME or LINTRCV\_DIO\_CHANNEL\_SYMBOLIC\_NAME or

group. Depending on this fact either

From a Dio point of view it is either a port, a single channel or a channel

LINTRCV\_DIO\_CHANNEL\_GROUP\_SYMBOLIC\_NAME shall reference a Dio configuration. The LIN transceiver driver implementation description shall list up this name for the appropriate LIN transceiver hardware.

*Parent Container* LinTrcvDioAccess

54 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

+subContainer

+subContainer

+destination

+destination

+destination

LinTrcvHardwareInterfaceName: EcucStringParamDef lowerMultiplicity = 1 upperMultiplicity = 1

Container gives LIN transceiver driver information about one SPI

One SPI sequence used by LIN transceiver driver is in exclusive use for it. No other driver is allowed to access this sequence. LIN transceiver driver may use one sequence to access n LIN transceiver hardwares chips of the same type or n sequences are used to access one single LIN transceiver

If a LIN transceiver hardware has no SPI interface, there is no instance of

+parameter

+reference

LinTrcvDioSymRefName: EcucChoiceReferenceDef lowerMultiplicity = 1 upperMultiplicity = 1

LinTrcvDioChannelAccess: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

<span id="page-54-0"></span>**10.2.8 LinTrcvSpiSequence**

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_LinTrcv\_00155 :**  *Container Name* LinTrcvSpiSequence *Parent Container* LinTrcvAccess

*SWS Item* **ECUC\_LinTrcv\_00156 :**  *Name* LinTrcvSpiSequenceName *Parent Container* LinTrcvSpiSequence

sequence.

hardware chip.

this container.

*Type* Symbolic name reference to [ SpiSequence ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to a Spi sequence configuration container.

*Link time* -- *Post-build time* --

dependency: SpiSequence

LinTrcvDioAccess: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

55 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

AUTOSAR CP R19-11

DioChannelGroup: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

DioPort: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

DioChannel: EcucParamConfContainerDef

upperMultiplicity = \* lowerMultiplicity = 0

<span id="page-55-0"></span>**10.3 Published Information**

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

56 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -

<span id="page-56-0"></span>**11 Not applicable requirements**

**[SWS\_LinTrcv\_00999]** ⌈ These requirements are not applicable to this specification. ⌋ (SRS\_BSW\_00304, SRS\_BSW\_00305, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00312, SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00333, SRS\_BSW\_00334, SRS\_BSW\_00335, SRS\_BSW\_00336, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00344, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00378, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00401, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00410, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00159, SRS\_BSW\_00161, SRS\_BSW\_00164, SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_00170,

SRS\_Lin\_01576, SRS\_Lin\_01504, SRS\_Lin\_01522, SRS\_Lin\_01560, SRS\_Lin\_01577, SRS\_Lin\_01551, SRS\_Lin\_01568, SRS\_Lin\_01569, SRS\_Lin\_01564, SRS\_Lin\_01546, SRS\_Lin\_01549, SRS\_Lin\_01571, SRS\_Lin\_01515, SRS\_Lin\_01502, SRS\_Lin\_01558, SRS\_Lin\_01523, SRS\_Lin\_01553, SRS\_Lin\_01552, SRS\_Lin\_01503, SRS\_Lin\_01555, SRS\_Lin\_01547, SRS\_Lin\_01572, SRS\_Lin\_01556, SRS\_Lin\_01579, SRS\_Lin\_01540, SRS\_Lin\_01545, SRS\_Lin\_01534, SRS\_Lin\_01574,

SRS\_Lin\_01539, SRS\_Lin\_01544, SRS\_Can\_01115)

57 of 57 Document ID 257: AUTOSAR\_SWS\_LINTransceiverDriver - AUTOSAR confidential -