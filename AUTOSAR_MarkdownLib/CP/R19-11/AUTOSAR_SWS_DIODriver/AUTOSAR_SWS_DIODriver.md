1 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of DIO Driver

MCALMulticoreDistribution

Removed unused artifacts

Removed SWS\_Dio\_00065

 Replaced content of "7.6.2 Runtime Errors" by "There are no runtime

 Replaced content of "7.6.3 Transient Faults" by "There are no transient

 Removed the definition of the "configuration variants" from 10.1.1 Changed Figure 2: Include File

DET Renaming and Extension

Changed DioChannelId, DioPortId

precomplile configuration

Changed Document Status from

Introduced MaskedWritePort API

(CONC\_639)

Editorial changes

errors."

faults

Structure

Incorporation

Final to published

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 20

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

 DIO: ReadChannelGroup / WriteChannelGroup pointer parameters. Provided support for

 The generation of link-time parameters aggregated by a postBuildChangeable container may not be possible. Reference to

SWS\_BSW\_00380 is removed.

 Formalization of Service Interfaces Revised return values of Service

Removed chapter(s) on change

Updated chapter#10 for 'Scope'

Changed 'MemMap.h' to

Requirement IDs changed to new

 Removed Dem.h from SWS\_Dio\_00171 and added new

 Added a new API "Dio\_LevelType Dio\_FlipChannel(Dio\_ChannelType ChannelId)" to flip (change from 1 to 0 or from 0 to 1) the level of a channel and return the level of the

 Removed requirement DIO174 and rephrased SWS\_Dio\_00106. Added requirements SWS\_DIO\_00188 and SWS\_Dio\_00189, to report DET error DIO\_E\_PARAM\_POINTER

from Dio\_GetVersionInfo().

Legal disclaimer revised

 Clarification of SWS\_Dio\_00014 DioVersionInfoApi added to DIO071 Clean up of configuration parameters and header file inclusion

requirement SWS\_Dio\_00194

Link time only.

Interfaces Editorial changes

values

format

documentation

'Dio\_MemMap.h' Added Subchapter 3.x

channel after flip.

structure

2 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Administration

Administration

Administration

Administration

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

Legal disclaimer revised

DIO\_PORT\_OFFSET

 File structure update Removed BSW00324

Added Chapter 8.6

SRS\_BSW\_00436 Legal disclaimer revised "Advice for users" revised "Revision Information" added

naming

partly

Driver

Initial Release

modules

header file

extended

Harmonized initialization with MCAL

Optional inclusion of the DEM

 Added explanation on dependency between DIO\_PORT\_MASK and

Document meta information

 In the configuration where precompile and link time is possible the variant for pre-compile is now always "PC" and not "All variants".

Changes in referencing symbolic

 Updated traceability matrix regarding SRS\_BSW\_00435 and

Major changes in chapter 10,

Structure of document changed

Readback support moved to PORT

Configuration specification

Small layout adaptations made

3 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

4 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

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

7 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-6-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module DIO Driver.

The behaviour of those services is synchronous.

DIO Channels (Pins)

DIO Channel Groups

structure in the DIO Driver.

DIO Ports

This specification specifies the functionality, API and the configuration of the

This specification is applicable to drivers only for on chip DIO pins and ports.

This module works on pins and ports which are configured by the PORT driver for this purpose. For this reason, there is no configuration and initialization of this port

The DIO Driver provides services for reading and writing to/from

> line is DIO Driver specific

8 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

PORT

Port Data Read

Processor Specific

DIO\_WriteChannel

DIO\_ReadPort

DIO\_WriteGroup

Other DIO Driver Functions

Port Data Write

PIN0 PIN1 PIN2 PIN3 PIN... PINn

The diagram below identifies the DIO Driver functions, and the structure of the PORT

I/O HW Abstraction Driver Functions

**Software** Inside this dotted

**PORT Driver DIO Driver**

Driver and DIO Driver within the MCAL software layer.

**MCAL Software**

**IO HW Abstraction**

> **On-Chip Registers**

**On-Chip Hardware**

**Figure 1: DIO Driver Structure and Integration**

Port Function

PORT\_Init

PORT\_Config

Other PORT Driver Functions

Port Direction

Processor Specific

9 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

Abbreviation / Acronym:

Physical Level

(Output):

Acronyms and abbreviations that have a local scope are not contained in the

DIO channel: Represents a single general-purpose digital input/output pin DIO port: Represents several DIO channels that are grouped by

DIO channel group: Represents several adjoining DIO channels represented by

Physical Level (Input): Two states possible: LOW/HIGH. A bit value '0' represents a LOW, a bit value '1' represents a HIGH.

LOW, a bit value '1' represents a HIGH.

Example: Port A (8 bit) of Freescale HC08

hardware (typically controlled by one hardware register).

a logical group. A DIO channel group shall belong to one

Two states possible: LOW/HIGH. A bit value '0' represents a

Example: Port pins 2..6 of an 8 bit port addressing a

AUTOSAR glossary. These must appear in a local glossary.

Description:

DIO port.

multiplexer

LSB Least Significant Bit MSB Most Significant Bit DIO Digital Input Output

ICU Input Capture Unit DET Default Error Tracer

ADC Analog to Digital Converter SPI Serial Peripheral Interface PWM Pulse Width Modulation

DEM Diagnostic Event Manager

ID Identifier

10 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[7\]](#page-9-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-9-0"></span>**3 Related documentation**

<span id="page-9-1"></span>**3.1 Deliverables of AUTOSAR** 

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[4] General Requirements on Basic Software Modules

[1] Layered Software Architecture

[2] List of Basic Software Modules

[3] General Requirements on SPAL AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

[5] Specification of PORT Driver,

[5] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_SWS\_PortDriver.pdf

AUTOSAR\_SWS\_StandardTypes.pdf

[6] AUTOSAR Basic Software Module Description Template,

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-9-3"></span>[7] General Specification of Basic Software Modules

BSW General), which is also valid for DIO Driver.

[6] Specification of Standard Types,

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-9-2"></span>**3.2 Related specification**

required specification for DIO Driver.

AUTOSAR\_TR\_BSWModuleList.pdf

11 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-2"></span>**4.2 Applicability to car domains**

<span id="page-10-1"></span>**4.1 Limitations**

No limitations

No restrictions.

12 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-11-0"></span>**5 Dependencies to other modules**

Many ports and port pins are assigned by the PORT Driver Module to various

**[SWS\_Dio\_00061]** ⌈The Dio module shall not provide APIs for overall configuration and initialization of the port structure which is used in the Dio module. These actions

**[SWS\_Dio\_00063]** ⌈The Dio module shall adapt its configuration and usage to the

**[SWS\_Dio\_00102]** ⌈The Dio module's user shall only use the Dio functions after the Port Driver has been initialized. Otherwise the Dio module will exhibit undefined

**[SWS\_Dio\_00194]** ⌈Dio.c shall **i**nclude Det.h if detection of development error (DET)

Port Driver Module

 ADC SPI PWM

behavior.⌋ ()

is enabled.⌋ ()

functionalities as for example: General purpose I/O

microcontroller and ECU.⌋ ()

are done by the PORT Driver Module.⌋ ()

13 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-12-0"></span>**6 Requirements traceability**

SRS\_BSW\_00005 Modules of the µC Abstraction Layer

SRS\_BSW\_00006 The source code of software

SRS\_BSW\_00007 All Basic SW Modules written in C

SRS\_BSW\_00009 All Basic SW Modules shall be

standard.

SRS\_BSW\_00010 The memory consumption of all

platforms.

function

SRS\_BSW\_00160 Configuration files of AUTOSAR

for human beings

SRS\_BSW\_00161 The AUTOSAR Basic Software shall

SRS\_BSW\_00162 The AUTOSAR Basic Software shall

SRS\_BSW\_00164 The Implementation of interrupt

or modules

SRS\_BSW\_00167 All AUTOSAR Basic Software

plausibility checks

SRS\_BSW\_00101 The Basic Software Module shall be

horizontal interfaces

and compiler dependent.

language shall conform to the MISRA C 2012 Standard.

Basic SW Modules shall be documented for a defined configuration for all supported

able to initialize variables and hardware in a separate initialization

Basic SW module shall be readable

provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

provide a hardware abstraction layer

service routines shall be done by the Operating System, complex drivers

Modules shall provide configuration rules and constraints to enable

SRS\_BSW\_00168 SW components shall be tested by a SWS\_Dio\_00195

This chapter refers to input requirements specified in the SRS documents (Software

The table below lists links to specification items of the DIO driver SWS document,

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

that satisfy the input requirements. Only functional requirements are referenced.

**Requirement Description Satisfied by**

(MCAL) may not have hard coded

modules above the µC Abstraction Layer (MCAL) shall not be processor

documented according to a common

Requirements Specifications) that are applicable for this software module.

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00114

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00074, SWS\_Dio\_00075,

14 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

function defined in a common API in

shall provide information about their dependency from faults, signal qualities, driver demands

inside the Basic Software Modules shall be compatible with the strategy

Modules shall use the following data types instead of native C data types

shall be compiler and platform

SRS\_BSW\_00307 Global variables naming convention SWS\_Dio\_00195

shall not define global data in their header files, but in the C file

Modules shall indicate all global data with read-only purposes by explicitly

assigning the const keyword

separate the interrupt frame definition from the service routine

Basic Software Modules shall be enumerated according specific rules

Modules shall check passed API

routines and functions that are running in interrupt context shall be

Modules shall avoid the duplication

instead of functions where source code is used and runtime is critical

strictly separate error and status

specified if it is called from interrupt

provide an XML file that contains the

parameters for validity

the Basis-SW SRS\_BSW\_00170 The AUTOSAR SW Components

SRS\_BSW\_00172 The scheduling strategy that is built

SRS\_BSW\_00304 All AUTOSAR Basic Software

used in the system

SRS\_BSW\_00306 AUTOSAR Basic Software Modules

SRS\_BSW\_00308 AUTOSAR Basic Software Modules

independent

SRS\_BSW\_00309 All AUTOSAR Basic Software

SRS\_BSW\_00314 All internal driver modules shall

SRS\_BSW\_00323 All AUTOSAR Basic Software

SRS\_BSW\_00325 The runtime of interrupt service

kept short

SRS\_BSW\_00328 All AUTOSAR Basic Software

SRS\_BSW\_00330 It shall be allowed to use macros

SRS\_BSW\_00331 All Basic Software Modules shall

information

SRS\_BSW\_00333 For each callback function it shall be

context or not

SRS\_BSW\_00334 All Basic Software Modules shall

of code

SRS\_BSW\_00321 The version numbers of AUTOSAR

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00001, SWS\_Dio\_00002

15 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

meta data

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00339 Reporting of production relevant error status

SRS\_BSW\_00342 It shall be possible to create an

even mixed

unit

place

SRS\_BSW\_00343 The unit of time for specification and

SRS\_BSW\_00344 BSW Modules shall support link-time configuration

SRS\_BSW\_00347 A Naming seperation of different

SRS\_BSW\_00357 For success/failure of an API call a

SRS\_BSW\_00360 AUTOSAR Basic Software Modules

have parameters

SRS\_BSW\_00371 The passing of function pointers as

SRS\_BSW\_00373 The main processing function of

SRS\_BSW\_00359 All AUTOSAR Basic Software

possible

SRS\_BSW\_00369 All AUTOSAR Basic Software

SRS\_BSW\_00341 Module documentation shall contains all needed informations

SRS\_BSW\_00335 Status values naming convention SWS\_Dio\_00195

AUTOSAR ECU out of modules provided as source code and modules provided as object code,

configuration of Basic SW modules shall be preferably in physical time

instances of BSW drivers shall be in

standard return type shall be defined

Modules callback functions shall avoid return types other than void if

callback functions are allowed to

Modules shall not return specific development error codes via the API

API parameter is forbidden for all AUTOSAR Basic Software Modules

each AUTOSAR Basic Software Module shall be named according

specifications shall specify at least in the description which other modules

the defined convention

a module specific types

SRS\_BSW\_00375 Basic Software Modules shall report wake-up reasons

SRS\_BSW\_00377 A Basic Software Module can return

SRS\_BSW\_00378 AUTOSAR shall provide a boolean

type

SRS\_BSW\_00384 The Basic Software Module

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00139

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

16 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

they require SRS\_BSW\_00399 Parameter-sets shall be located in a

SRS\_BSW\_00400 Parameter shall be selected from

SRS\_BSW\_00404 BSW Modules shall support postbuild configuration

SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets

SRS\_BSW\_00406 A static status variable denoting if a

SRS\_BSW\_00411 All AUTOSAR Basic Software

of the API

done

SRS\_BSW\_00413 An index-based accessing of the

SRS\_BSW\_00416 The sequence of modules to be

SRS\_BSW\_00422 Pre-de-bouncing of error status

SRS\_BSW\_00423 BSW modules with AUTOSAR

SRS\_BSW\_00424 BSW module main processing

SRS\_BSW\_00425 The BSW module description

SRS\_BSW\_00426 BSW Modules shall ensure data

SRS\_BSW\_00427 ISR functions shall be defined and

enter a wait state

of schedulable objects

between BSW modules

description template

SRS\_BSW\_00428 A BSW module shall state if its main

sequence

SRS\_BSW\_00417 Software which is not part of the SW-

separate segment and shall be

multiple sets of parameters after code has been loaded and started

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

Modules shall apply a naming rule for enabling/disabling the existence

instances of BSW modules shall be

C shall report error events only after

information is done within the DEM

interfaces shall be describable with the means of the SW-C Template

functions shall not be allowed to

template shall provide means to model the defined trigger conditions

consistency of data which is shared

documented in the BSW module

processing function(s) has to be executed in a specific order or

SRS\_BSW\_00429 Access to OS is restricted SWS\_Dio\_00195

initialized shall be configurable

the DEM is fully operational.

loaded after the code

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00004, SWS\_Dio\_00007, SWS\_Dio\_00034, SWS\_Dio\_00035, SWS\_Dio\_00051, SWS\_Dio\_00089, SWS\_Dio\_00200, SWS\_Dio\_00201, SWS\_Dio\_00202, SWS\_Dio\_00203

SWS\_Dio\_00008, SWS\_Dio\_00039, SWS\_Dio\_00040, SWS\_Dio\_00051, SWS\_Dio\_00056, SWS\_Dio\_00089, SWS\_Dio\_00090, SWS\_Dio\_00091

SWS\_Dio\_00006, SWS\_Dio\_00028, SWS\_Dio\_00029, SWS\_Dio\_00051, SWS\_Dio\_00079, SWS\_Dio\_00089, SWS\_Dio\_00127, SWS\_Dio\_00128

SWS\_Dio\_00013, SWS\_Dio\_00031, SWS\_Dio\_00051, SWS\_Dio\_00089

SWS\_Dio\_00014, SWS\_Dio\_00037, SWS\_Dio\_00051, SWS\_Dio\_00056, SWS\_Dio\_00089, SWS\_Dio\_00092,

SWS\_Dio\_00011, SWS\_Dio\_00027, SWS\_Dio\_00051, SWS\_Dio\_00089, SWS\_Dio\_00127, SWS\_Dio\_00128

SWS\_Dio\_00012, SWS\_Dio\_00064, SWS\_Dio\_00070, SWS\_Dio\_00083,

SWS\_Dio\_00022, SWS\_Dio\_00026

SWS\_Dio\_00001, SWS\_Dio\_00002

SWS\_Dio\_00093

SWS\_Dio\_00084

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

17 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

SRS\_BSW\_00432 Modules should have separate main

SRS\_BSW\_00433 Main processing functions are only

assigned DIO port

SRS\_Dio\_12003 The DIO Driver shall provide a

SRS\_Dio\_12004 The DIO Driver shall provide a

SRS\_Dio\_12005 The DIO Driver shall provide a

channels

SRS\_Dio\_12006 The DIO Driver shall provide a

SRS\_Dio\_12007 The DIO Driver shall provide a

SRS\_Dio\_12008 The DIO Driver shall provide a

SRS\_Dio\_12352 The DIO driver shall allow reading

SRS\_SPAL\_00157 All drivers and handlers of the

SRS\_SPAL\_12057 All driver modules shall implement

SRS\_SPAL\_12063 All driver modules shall only support raw value mode

running operations

SRS\_SPAL\_12064 All driver modules shall raise an

SRS\_SPAL\_12067 All driver modules shall set their

the assigned DIO port

assigned DIO channel

processing functions for read/receive

allowed to be called from task bodies provided by the BSW Scheduler

service that writes a data word to the

service for write access to single DIO

service for reading a data word from

service for reading a selectable number of adjoining bits from an assigned part of a DIO port

service for reading one bit of an

from and writing to DIO ports, channel groups and channels

SRS\_Dio\_12424 Provide atomicity of DIO access SWS\_Dio\_00005

error if the change of the operation mode leads to degradation of

wake-up conditions depending on the selected operation mode

SRS\_SPAL\_12068 The modules of the MCAL shall be SWS\_Dio\_00195

AUTOSAR Basic Software shall implement notification mechanisms

of drivers and handlers

an interface for initialization

SRS\_Dio\_12355 Symbolic names shall be configured SWS\_Dio\_00017, SWS\_Dio\_00020,

service that writes a selectable number of adjoining bits to an assigned part of a DIO port

and write/transmit data path

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00022

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00119

SWS\_Dio\_00017, SWS\_Dio\_00020,

SWS\_Dio\_00074, SWS\_Dio\_00075, SWS\_Dio\_00114, SWS\_Dio\_00118,

SWS\_Dio\_00001, SWS\_Dio\_00002

SWS\_Dio\_00001, SWS\_Dio\_00002

SWS\_Dio\_00001, SWS\_Dio\_00002

18 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

initialized in a defined sequence

capabilities shall use application

that is most efficient in terms of memory and runtime resources

resetting the interrupt flags and calling the according notification

an interface for de-initialization

different operation modes shall provide a service for mode selection

modules shall allow the configuration of specific module parameter types

by MCAL drivers and/or the MCU

of controller registers shall apply to

shall be combined and forwarded

specific behavior after a development error detection

all driver implementations

from a wake-up interrupt shall report

SRS\_SPAL\_12069 All drivers of the SPAL that wake up

SRS\_SPAL\_12075 All drivers with random streaming

SRS\_SPAL\_12078 The drivers shall be coded in a way

SRS\_SPAL\_12092 The driver's API shall be accessed

SRS\_SPAL\_12125 All driver modules shall only initialize

SRS\_SPAL\_12129 The ISRs shall be responsible for

SRS\_SPAL\_12163 All driver modules shall implement

SRS\_SPAL\_12169 All driver modules that provide

SRS\_SPAL\_12263 The implementation of all driver

at link time

SRS\_SPAL\_12265 Configuration data shall be kept constant

driver

SRS\_SPAL\_12448 All driver modules shall have a

SRS\_SPAL\_12267 Wakeup sources shall be initialized

SRS\_SPAL\_12461 Specific rules regarding initialization

SRS\_SPAL\_12462 The register initialization settings shall be published

SRS\_SPAL\_12463 The register initialization settings

function

buffers

SRS\_SPAL\_12077 All drivers shall provide a non

the wake-up reason

blocking implementation

by its handler or manager

the configured resources

19 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-18-0"></span>**7 Functional specification**

<span id="page-18-1"></span>**7.1 General Behaviour**

<span id="page-18-2"></span>**7.1.1 Background & Rationale**

<span id="page-18-3"></span>**7.1.2 Requirements**

Channel-group -

 Port- Channel-

write services.

SRS\_Dio\_12008)

not allowed).⌋ (SRS\_Dio\_12424)

(SRS\_Dio\_12005, SRS\_Dio\_12008)

Furthermore, it allows the grouping of those pins.

The Dio SWS shall define functions allowing

The DIO Driver abstracts the access to the microcontroller's hardware pins.

-based read and write access to the internal general purpose I/O ports.

SRS\_Dio\_12004, SRS\_Dio\_12005, SRS\_Dio\_12006, SRS\_Dio\_12007,

SRS\_Dio\_12005, SRS\_Dio\_12006, SRS\_Dio\_12007, SRS\_Dio\_12008)

**[SWS\_Dio\_00051]** ⌈The Dio module shall not buffer data when providing read and

The Dio SWS shall define synchronous read/write services.⌋ (SRS\_Dio\_12003,

<span id="page-18-4"></span>**[SWS\_Dio\_00005]** ⌈The Dio module's read and write services shall ensure for all services, that the data is consistent (Interruptible read-modify-write sequences are

**[SWS\_Dio\_00089]** ⌈Values used by the DIO Driver for the software level of Channels are either STD\_HIGH or STD\_LOW.⌋ (SRS\_Dio\_12003, SRS\_Dio\_12004,

**[SWS\_Dio\_00128]** ⌈A general-purpose digital IO pin represents a **DIO channel**.⌋

20 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

The Dio SWS shall define functions to modify the levels of output channels

 The Dio SWS shall define functions to read the level of input and output (see [SWS\\_Dio\\_00083\)](#page-24-5) channels individually, for a port or for a channel group.

**[SWS\_Dio\_00127]** ⌈The Port module shall configure a DIO channel as input or

**[SWS\_Dio\_00053]** ⌈In the DIO Driver, it shall be possible to group several DIO channels by hardware (typically controlled by one hardware register) to represent a

<span id="page-19-0"></span>**[SWS\_Dio\_00056]** ⌈A channel group is a formal logical combination of several

0 0 0 0 0 0 1 1

ChannelGroupIdPtr: port: 5dez

Level: 0x03

Dio\_WriteChannelGroup(ChannelGroupIdPtr, Level)

offset: 1dez mask: 0x1E

**Note:** The single DIO channel levels inside a DIO port represent a bit in the DIO port

channel group

MSB 7 6 5 4 3 2 1 0 LSB 1 0 1 0 0 1 1 0

output [\[SWS\\_Dio\\_00001](#page-20-3) and [SWS\\_Dio\\_00002\]](#page-21-6).⌋ (SRS\_Dio\_12005,

value, depending on their position inside the port.

where:

**Figure 2: Schematic description of a ChannelGroup**

The DIO Driver provides the following services:

individually, for a port or for a channel group.

adjoining DIO channels within a DIO port.

MSB 7 6 5 4 3 2 1 0 LSB 1 0 1 0 0 1 1 0

> 8-bit Port (e.g. Port 5 Id = 5)

SRS\_Dio\_12008)

**DIO port**.⌋ ()

21 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-20-3"></span>**[SWS\_Dio\_00001]** ⌈The Dio module shall not provide an interface for initialization of

SRS\_SPAL\_12064, SRS\_SPAL\_12461, SRS\_SPAL\_12462, SRS\_SPAL\_12463)

the hardware. The Port Driver performs this. ⌋ (SRS\_BSW\_00344,

**Figure 3: DIO Services**

read

port

port

channel

channel

channel group

channel group

write

**[SWS\_Dio\_00060]** ⌈All read and write functions of the Dio module shall be re-

<span id="page-20-4"></span>**[SWS\_Dio\_00026]** ⌈The configuration process for Dio module shall provide symbolic

Reason: The DIO Driver may be accessed by different upper layer handlers or

drivers. These upper layer modules may access the driver concurrently. ⌋ ()

names for each configured DIO channel, port and group.⌋ (SRS\_Dio\_12355)

⌋ (SRS\_Dio\_12004, SRS\_Dio\_12007)

DIO service

entrant.

<span id="page-20-0"></span>**7.2 Initialization**

<span id="page-20-2"></span>**7.2.2 Requirements**

<span id="page-20-1"></span>**7.2.1 Background & Rationale**

Initialization of the hardware is done by the PORT Driver.

22 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

**[SWS\_Dio\_00064]** ⌈The Dio module's write functions shall work on input and output

**[SWS\_Dio\_00070]** ⌈If a Dio write function is used on an input channel, it shall have

**[SWS\_Dio\_00109]** ⌈If supported by hardware, the Dio module shall set/clear the output data latch of an input channel so that the required level is output from the pin

no effect on the physical output level. ⌋ (SRS\_Dio\_12352)

when the port driver configures the pin as a DIO output pin. ⌋ ()

<span id="page-21-6"></span>**[SWS\_Dio\_00002]** ⌈The PORT driver shall provide the reconfiguration of the port pin direction during runtime. ⌋ (SRS\_BSW\_00344, SRS\_SPAL\_12064,

The DIO Driver provides services to transfer data to the microcontroller's pins

<span id="page-21-0"></span>**7.3 Runtime reconfiguration**

<span id="page-21-1"></span>**7.3.1 Background & Rationale**

<span id="page-21-2"></span>**7.3.2 Requirements**

<span id="page-21-3"></span>**7.4 DIO write service**

<span id="page-21-5"></span>**7.4.2 Requirements**

channels. ⌋ (SRS\_Dio\_12352)

<span id="page-21-4"></span>**7.4.1 Background & Rationale**

Runtime reconfiguration is provided by the PORT Driver.

SRS\_SPAL\_12461, SRS\_SPAL\_12462, SRS\_SPAL\_12463)

23 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-22-0"></span>**[SWS\_Dio\_00119]** ⌈If development errors are enabled and an error ocurred, the Dio

**[SWS\_Dio\_00006]** ⌈The Dio\_WriteChannel function shall set the level of a single

**[SWS\_Dio\_00007]** ⌈The Dio\_WritePort function shall simultaneously set the levels of all output channels. A bit value '0' sets the corresponding channel to physical STD\_LOW, a bit value '1' sets the corresponding channel to physical

**[SWS\_Dio\_00004]** ⌈The Dio\_WritePort function shall ensure that the functionality

**[SWS\_Dio\_00008]** ⌈The Dio\_WriteChannelGroup function shall simultaneously set an adjoining subset of DIO channels (channel group). A bit value '0' sets the corresponding channel to physical STD\_LOW, a bit value '1' sets the corresponding

**[SWS\_Dio\_00200]** ⌈ The Dio\_MaskedWritePort function shall simultaneously set

Mask argument specifies which bits are selected: a bit value '0' means the corresponding channel is not selected, a bit value '1' means the corresponding

Level argument specifies the physical levels: a bit value '0' sets the corresponding channel to physical STD\_LOW, a bit value '1' sets the corresponding channel to

**[SWS\_Dio\_00201]** ⌈ The Dio\_MaskedWritePort function shall ensure that the functionality of the input channels of that port is not affected. ⌋ (SRS\_Dio\_12003)

of the input channels of that port is not affected. ⌋ (SRS\_Dio\_12003)

module's write functions shall NOT process the write command. ⌋

DIO channel to STD\_HIGH or STD\_LOW. ⌋ (SRS\_Dio\_12005)

(SRS\_SPAL\_12448)

**7.4.2.1 DIO channel write service**

**7.4.2.2 DIO port write service**

STD\_HIGH. ⌋ (SRS\_Dio\_12003)

**7.4.2.3 DIO channel group write service**

**7.4.2.4 DIO masked port write service**

the levels of the selected output channels.

physical STD\_HIGH.⌋ (SRS\_Dio\_12003)

channel is selected.

channel to physical STD\_HIGH. ⌋ (SRS\_Dio\_12004)

24 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

The DIO Driver provides services to transfer data from the microcontroller's pins.

**[SWS\_Dio\_00012]** ⌈The Dio module's read functions shall work on input and output

<span id="page-23-3"></span>**[SWS\_Dio\_00118]** ⌈If development errors are enabled and an error ocurred the Dio

**[SWS\_Dio\_00011]** ⌈The Dio\_ReadChannel function shall read the level of a

physical STD\_LOW, a bit value '1' indicates that the corresponding channel is physical

**[SWS\_Dio\_00014]** ⌈The Dio\_ReadChannelGroup function shall read the levels of

physical STD\_LOW, a bit value '1' indicates that the corresponding channel is physical

a DIO channel group. A bit value '0' indicates that the corresponding channel is

module's read functions shall return with the value '0'. ⌋ (SRS\_SPAL\_12448)

**[SWS\_Dio\_00013]** ⌈The Dio\_ReadPort function shall read the levels of all channels of one port. A bit value '0' indicates that the corresponding channel is

<span id="page-23-0"></span>**7.5 DIO Read Service**

<span id="page-23-2"></span>**7.5.2 Requirements**

channels. ⌋ (SRS\_Dio\_12352)

**7.5.2.1 DIO channel read Service**

**7.5.2.2 DIO port read service**

STD\_HIGH. ⌋ (SRS\_Dio\_12006)

STD\_HIGH. ⌋ (SRS\_Dio\_12007)

**7.5.2.4 DIO readback of output pins** 

**7.5.2.3 DIO channel group read service**

single DIO channel. ⌋ (SRS\_Dio\_12008)

<span id="page-23-1"></span>**7.5.1 Background & Rationale**

25 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-24-5"></span>**[SWS\_Dio\_00083]** ⌈If the microcontroller supports the direct read-back of a pin value, the Dio module's read functions shall provide the real pin level, when they are

used on a channel which is configured as an output channel.⌋ (SRS\_Dio\_12352)

pin value, the Dio module's read functions shall provide the value of the output

(SRS\_Dio\_12352)

<span id="page-24-0"></span>**7.6 Error classification**

<span id="page-24-1"></span>**7.6.1 Development Errors**

Value: [hex]: 0x0A ⌋ ()

Value: [hex]: 0x14 ⌋ ( )

Value: [hex]: 0x1F ⌋ ()

<span id="page-24-2"></span>Value: [hex]: 0x20 ⌋ ()

**7.6.2 Runtime Errors**

**7.6.3 Transient Faults**

<span id="page-24-3"></span>There are no runtime errors.

<span id="page-24-4"></span>There are no transient faults.

**7.6.4 Production Errors**

**[SWS\_Dio\_00175]** ⌈Invalid channel requested.

**[SWS\_Dio\_00177]** ⌈Invalid port requested.

Related error code: DIO\_E\_PARAM\_INVALID\_CHANNEL\_ID

Related error code: DIO\_E\_PARAM\_INVALID\_PORT\_ID

**[SWS\_Dio\_00188]** ⌈API service called with a NULL pointer.

**[SWS\_Dio\_00178]** ⌈Invalid channel group requested. Related error code: DIO\_E\_PARAM\_INVALID\_GROUP

Related error code: DIO\_E\_PARAM\_POINTER

This module does not specify any production errors.

<span id="page-24-6"></span>**[SWS\_Dio\_00084]** ⌈If the microcontroller does not support the direct read-back of a

register, when they are used on a channel which is configured as an output channel.⌋

26 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-25-0"></span>**7.7 Error detection**

SRS\_SPAL\_12448)

SRS\_SPAL\_12448)

SRS\_SPAL\_12448)

<span id="page-25-1"></span>**7.7.1 API Parameter checking**

**[SWS\_Dio\_00074]** ⌈If development error detection is enabled, the services

the "ChannelId" parameter to be valid within the current configuration. If the "ChannelId" parameter is invalid, the functions shall report the error code DIO\_E\_PARAM\_INVALID\_CHANNEL\_ID to the DET. ⌋ (SRS\_BSW\_00323,

**[SWS\_Dio\_00075]** ⌈ If development error detection is enabled, the functions

"PortId" parameter to be valid within the current configuration. If the "PortId"

**[SWS\_Dio\_00114]** ⌈ If development error detection is enabled, the functions Dio\_ReadChannelGroup and Dio\_WriteChannelGroup shall check the "ChannelGroupIdPtr" parameter to be valid within the current configuration. If the "ChannelGroupIdPtr" parameter is invalid, the functions shall report the error code

DIO\_E\_PARAM\_INVALID\_PORT\_ID to the DET. ⌋ (SRS\_BSW\_00323,

DIO\_E\_PARAM\_INVALID\_GROUP to the DET. ⌋ (SRS\_BSW\_00323,

parameter is invalid, the functions shall report the error code

Dio\_ReadPort, Dio\_WritePort and Dio\_MaskedWritePort shall check the

Dio\_ReadChannel, Dio\_WriteChannel and Dio\_FlipChannel shall check

Shall cover all available

DIO channels

27 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

may be valid within the type. --

<span id="page-26-0"></span>**8 API specification**

<span id="page-26-1"></span>**8.1 Imported types** 

**[SWS\_Dio\_00131]**⌈

<span id="page-26-2"></span>**8.2 Type definitions**

<span id="page-26-3"></span>**8.2.1 Dio\_ChannelType**

*Name* Dio\_ChannelType

*Range* This is implementation specific but not all values

*Description* Numeric ID of a DIO channel.

**[SWS\_Dio\_00182]**⌈

*Kind* Type

*from* uint

*Derived* 

Std

⌋()

⌋ ()

In this chapter all types included from the following modules are listed:

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

<span id="page-26-4"></span>**[SWS\_Dio\_00103]** ⌈The port width within the types defined for the DIO Driver shall be the size of the largest port on the MCU which may be accessed by the DIO Driver.

*Module Header File Imported Type*

28 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

**[SWS\_Dio\_00018]** ⌈Parameters of type Dio\_PortType contain the numeric ID of a

**[SWS\_Dio\_00181]** ⌈The mapping of ID is implementation specific but not

**[SWS\_Dio\_00015]** ⌈Parameters of type Dio\_ChannelType contain the numeric ID

**[SWS\_Dio\_00180]** ⌈The mapping of the ID is implementation specific but not

**[SWS\_Dio\_00017]** ⌈For parameter values of type Dio\_ChannelType, the Dio's user shall use the symbolic names provided by the configuration description.

Furthermore, [SWS\\_Dio\\_00103](#page-26-4) applies to the type Dio\_ChannelType. ⌋

*Range* 0..<number of ports> -- Shall cover all available DIO Ports.

*Available* 

⌋()

*via* Dio.h

of a DIO channel. ⌋ ()

<span id="page-27-0"></span>**8.2.2 Dio\_PortType**

**[SWS\_Dio\_00183]**⌈

*Kind* Type

*Derived from* uint

*Available via* Dio.h

⌋()

DIO port. ⌋ ()

configurable. ⌋ ()

*Name* Dio\_PortType

*Description* Numeric ID of a DIO port.

(SRS\_SPAL\_12263, SRS\_Dio\_12355)

configurable. ⌋ ()

29 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

**[SWS\_Dio\_00020]** ⌈For parameter values of type Dio\_PortType, the user shall

*Comment* This element mask which defines the positions of the channel group.

*Comment* This element shall be the position of the Channel Group on the port,

*Comment* This shall be the port on which the Channel group is defined.

*Description* Type for the definition of a channel group, which consists of several adjoining

counted from the LSB.

use the symbolic names provided by the configuration description.

(SRS\_SPAL\_12263, SRS\_Dio\_12355)

<span id="page-28-0"></span>**8.2.3 Dio\_ChannelGroupType**

*Name* Dio\_ChannelGroupType

mask

offset

port

*Type* uint8

*Type* Dio\_PortType

channels within a port.

*Type* uint8/16/32

**[SWS\_Dio\_00184]**⌈

*Kind* Structure

*Elements*

*Available* 

⌋()

*via* Dio.h

Furthermore, [SWS\\_Dio\\_00103](#page-26-4) applies to the type Dio\_PortType. ⌋

30 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

**[SWS\_Dio\_00021]** ⌈Dio\_ChannelGroupType is the type for the definition of a

**[SWS\_Dio\_00022]** ⌈For parameter values of type Dio\_ChannelGroupType, the

Furthermore, [SWS\\_Dio\\_00056](#page-19-0) applies to the type Dio\_ChannelGroupType. ⌋

STD\_LOW 0x00 Physical state 0V

*Description* These are the possible levels a DIO channel can have (input or output)

STD\_HIGH 0x01 Physical state 5V or 3.3V

**[SWS\_Dio\_00023]** ⌈Dio\_LevelType is the type for the possible levels that a DIO

channel group, which consists of several adjoining channels within a port. ⌋ ()

user shall use the symbolic names provided by the configuration description.

(SRS\_SPAL\_12263, SRS\_Dio\_12355)

<span id="page-29-0"></span>**8.2.4 Dio\_LevelType**

**[SWS\_Dio\_00185]**⌈

*Kind* Type

*Derived from* uint8

*Available via* Dio.h

<span id="page-29-1"></span>**8.2.5 Dio\_PortLevelType**

*Name* Dio\_PortLevelType

**[SWS\_Dio\_00186]**⌈

*Kind* Type

channel can have (input or output). ⌋ ()

*Range*

⌋()

*Name* Dio\_LevelType

If the µC owns ports of different port widths (e.g. 4, 8,16...Bit) Dio\_Port

LevelType inherits the size of the largest port

*Description* If the µC owns ports of different port widths (e.g. 4, 8,16...Bit) Dio\_PortLevelType

**[SWS\_Dio\_00024]** ⌈Dio\_PortLevelType is the type for the value of a DIO port.

Furthermore, [SWS\\_Dio\\_00103](#page-26-4) applies to the type Dio\_PortLevelType. ⌋ ()

Dio\_LevelType Dio\_ReadChannel ( Dio\_ChannelType ChannelId

inherits the size of the largest port.

This is a list of functions provided for upper layer modules.

31 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

*Derived* 

*Available* 

⌋()

*via* Dio.h

<span id="page-30-0"></span>**8.3 Function definitions**

<span id="page-30-1"></span>**8.3.1 Dio\_ReadChannel**

*Service Name* Dio\_ReadChannel

)

*Parameters (in)* ChannelId ID of DIO channel

**[SWS\_Dio\_00133]**⌈

*Service ID [hex]* 0x00

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters* None

*Syntax*

*from* uint

*Range* 0...xxx --

STD\_HIGH The physical level of the corresponding Pin is

STD\_LOW The physical level of the corresponding Pin is STD\_

32 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

void Dio\_WriteChannel (

Dio\_LevelType Level

Dio\_ChannelType ChannelId,

*(inout)*

⌋()

*Parameters (out)* None

*Available via* Dio.h

specified DIO channel.

(SRS\_Dio\_12008)

<span id="page-31-0"></span>**8.3.2 Dio\_WriteChannel**

**[SWS\_Dio\_00134]**⌈

*Syntax*

*Return value* Dio\_Level-

Type

STD\_HIGH

**[SWS\_Dio\_00027]** ⌈The Dio\_ReadChannel function shall return the value of the

Regarding the return value of the Dio\_ReadChannel function, the requirements

Furthermore, the requirements [SWS\\_Dio\\_00005,](#page-18-4) [SWS\\_Dio\\_00118](#page-23-3) and [SWS\\_Dio\\_00026](#page-20-4) are applicable to the Dio\_ReadChannel function. ⌋

LOW

*Description* Returns the value of the specified DIO channel.

[\[SWS\\_Dio\\_00083\]](#page-24-5) and [\[SWS\\_Dio\\_00084\]](#page-24-6) are applicable.

*Service Name* Dio\_WriteChannel

*Service ID [hex]* 0x01

*Sync/Async* Synchronous

*Reentrancy* Reentrant

)

*Parameters (in)* ChannelId ID of DIO channel

Level Value to be written

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Dio.h

⌋()

⌋ (SRS\_Dio\_12005)

(SRS\_Dio\_12005)

(SRS\_Dio\_12005)

<span id="page-32-0"></span>**8.3.3 Dio\_ReadPort**

**[SWS\_Dio\_00135]**⌈

*Syntax*

*Service Name* Dio\_ReadPort

*Service ID [hex]* 0x02

)

Service.

*Description* Service to set a level of a channel.

**[SWS\_Dio\_00028]** ⌈If the specified channel is configured as an output channel, the Dio\_WriteChannel function shall set the specified Level for the specified channel.

**[SWS\_Dio\_00029]** ⌈If the specified channel is configured as an input channel, the

**[SWS\_Dio\_00079]** ⌈If the specified channel is configured as an input channel, the Dio\_WriteChannel function shall have no influence on the result of the next Read-

Dio\_WriteChannel function shall have no influence on the physical output. ⌋

Furthermore, the requirements [SWS\\_Dio\\_00005,](#page-18-4) [SWS\\_Dio\\_00119](#page-22-0) and [SWS\\_Dio\\_00026](#page-20-4) are applicable to the Dio\_WriteChannel function. ⌋

33 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

Dio\_PortLevelType Dio\_ReadPort (

Dio\_PortType PortId

34 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

void Dio\_WritePort ( Dio\_PortType PortId, Dio\_PortLevelType Level

*Sync/Async* Synchronous

*Parameters (in)* PortId ID of DIO Port

*Description* Returns the level of all channels of that port.

*Return value* Dio\_PortLevelType Level of all channels of that port

**[SWS\_Dio\_00031]** ⌈The Dio\_ReadPort function shall return the level of all

Dio\_PortLevelType using the Dio\_ReadPort function (see [\[SWS\\_Dio\\_00103\]](#page-26-4)),

**[SWS\_Dio\_00104]** ⌈When reading a port which is smaller than the

the function shall set the bits corresponding to undefined port pins to 0.

Furthermore, the requirements [SWS\\_Dio\\_00005,](#page-18-4) [SWS\\_Dio\\_00118](#page-23-3) and

[SWS\\_Dio\\_00026](#page-20-4) are applicable to the Dio\_ReadPort function. ⌋ ()

)

*Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Dio.h

<span id="page-33-0"></span>**8.3.4 Dio\_WritePort**

**[SWS\_Dio\_00136]**⌈

*Syntax*

channels of that port. ⌋ (SRS\_Dio\_12006)

*Service Name* Dio\_WritePort

*Service ID [hex]* 0x03

⌋()

35 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

*Sync/Async* Synchronous

PortId ID of DIO Port

Level Value to be written

*Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Dio.h

the specified port. ⌋ (SRS\_Dio\_12003)

the function shall ignore the MSB. ⌋ ()

<span id="page-34-0"></span>**8.3.5 Dio\_ReadChannelGroup**

**[SWS\_Dio\_00137]**⌈

*Description* Service to set a value of the port.

**[SWS\_Dio\_00034]** ⌈The Dio\_WritePort function shall set the specified value for

**[SWS\_Dio\_00035]** ⌈When the Dio\_WritePort function is called, DIO Channels

Dio\_PortLevelType using the Dio\_WritePort function (see [\[SWS\\_Dio\\_00103\]](#page-26-4)),

**[SWS\_Dio\_00108]** ⌈The Dio\_WritePort function shall have no effect on channels

that are configured as input shall remain unchanged.⌋ (SRS\_Dio\_12003)

Furthermore, the requirements [SWS\\_Dio\\_00005,](#page-18-4) [SWS\\_Dio\\_00119](#page-22-0) and [SWS\\_Dio\\_00026](#page-20-4) are applicable to the Dio\_WritePort function. ⌋ ()

**[SWS\_Dio\_00105]** ⌈When writing a port which is smaller than the

within this port which are configured as input channels.

*Parameters (in)*

⌋()

36 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

*Service Name* Dio\_ReadChannelGroup

)

*Parameters (in)* ChannelGroupIdPtr Pointer to ChannelGroup

*Return value* Dio\_PortLevelType Level of a subset of the adjoining bits of a port

**[SWS\_Dio\_00037]** ⌈The Dio\_ReadChannelGroup function shall read a subset of

**[SWS\_Dio\_00092]** ⌈The Dio\_ReadChannelGroup function shall do the masking of

**[SWS\_Dio\_00093]** ⌈The Dio\_ReadChannelGroup function shall do the shifting so

[SWS\\_Dio\\_00083,](#page-24-5) [SWS\\_Dio\\_00084,](#page-24-6) [SWS\\_Dio\\_00118](#page-23-3) and [SWS\\_Dio\\_00026](#page-20-4) are

*Description* This Service reads a subset of the adjoining bits of a port.

the adjoining bits of a port (channel group). ⌋ (SRS\_Dio\_12007)

that the values read by the function are aligned to the LSB.

Furthermore, the requirements [SWS\\_Dio\\_00005,](#page-18-4) [SWS\\_Dio\\_00056,](#page-19-0)

applicable to the Dio\_ReadChannelGroup function. ⌋ (SRS\_Dio\_12007)

*Service ID [hex]* 0x04

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Dio.h

the channel group. ⌋ (SRS\_Dio\_12007)

<span id="page-35-0"></span>**8.3.6 Dio\_WriteChannelGroup**

**[SWS\_Dio\_00138]**⌈

⌋()

Dio\_PortLevelType Dio\_ReadChannelGroup (

const Dio\_ChannelGroupType\* ChannelGroupIdPtr

*Syntax*

37 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

*Service Name* Dio\_WriteChannelGroup

)

*Service ID [hex]* 0x05

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Dio.h

of the channel group.⌋ (SRS\_Dio\_12004)

⌋()

*Parameters (in)*

void Dio\_WriteChannelGroup (

Dio\_PortLevelType Level

const Dio\_ChannelGroupType\* ChannelGroupIdPtr,

ChannelGroupIdPtr Pointer to ChannelGroup

Level Value to be written

*Description* Service to set a subset of the adjoining bits of a port to a specified level.

**[SWS\_Dio\_00039]** ⌈The Dio\_WriteChannelGroup function shall set a subset of the adjoining bits of a port (channel group) to a specified level. ⌋ (SRS\_Dio\_12004)

**[SWS\_Dio\_00040]** ⌈The Dio\_WriteChannelGroup shall not change the remaining channels of the port and channels which are configured as input. ⌋ (SRS\_Dio\_12004)

**[SWS\_Dio\_00090]** ⌈The Dio\_WriteChannelGroup function shall do the masking

**[SWS\_Dio\_00091]** ⌈The function Dio\_WriteChannelGroup shall do the shifting

so that the values written by the function are aligned to the LSB.

[SWS\\_Dio\\_00119](#page-22-0) and [SWS\\_Dio\\_00026](#page-20-4) are applicable for the

Dio\_WriteChannelGroup function.⌋ (SRS\_Dio\_12004)

Furthermore, the requirements [SWS\\_Dio\\_00005,](#page-18-4) [SWS\\_Dio\\_00056,](#page-19-0)

*Syntax*

38 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-37-0"></span>**8.3.7 Dio\_GetVersionInfo**

*Service Name* Dio\_GetVersionInfo

)

void Dio\_GetVersionInfo (

*Description* Service to get the version information of this module.

Std\_VersionInfoType\* VersionInfo

*Parameters (out)* VersionInfo Pointer to where to store the version information of this module.

**[SWS\_Dio\_00189]** ⌈If DET is enabled for the DIO Driver module, the function

Dio\_GetVersionInfo shall raise DIO\_E\_PARAM\_POINTER, if the argument is NULL

**[SWS\_Dio\_00139]**⌈

*Service ID [hex]* 0x12

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* Dio.h

See also Chapter [10.](#page-45-0) ⌋ ()

<span id="page-37-1"></span>**8.3.8 Dio\_FlipChannel**

**[SWS\_Dio\_00190]**⌈

pointer and return without any action.

⌋(SRS\_BSW\_00411)

*Syntax*

39 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

STD\_HIGH: The physical level of the corresponding Pin is

STD\_LOW: The physical level of the corresponding Pin is

*Service Name* Dio\_FlipChannel

)

*Parameters (in)* ChannelId ID of DIO channel

*Service ID [hex]* 0x11

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Available via* Dio.h

⌋()

*Return value* Dio\_LevelType

Dio\_LevelType Dio\_FlipChannel ( Dio\_ChannelType ChannelId

STD\_HIGH.

STD\_LOW.

the level of the channel after flip.

*Description* Service to flip (change from 1 to 0 or from 0 to 1) the level of a channel and return

*Syntax*

*Parameters* 

*Parameters* 

40 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

Mask Channels to be masked in the port

**[SWS\_Dio\_00191]** ⌈If the specified channel is configured as an output channel, the

[\[SWS\\_Dio\\_00083\]](#page-24-5) & [\[SWS\\_Dio\\_00084\]](#page-24-6) are applicable) and invert it, then write the inverted level to the channel. The return value shall be the inverted level of the

**[SWS\_Dio\_00192]** ⌈If the specified channel is configured as an input channel, the

**[SWS\_Dio\_00193]** ⌈If the specified channel is configured as an input channel, the Dio\_FlipChannel function shall have no influence on the result of the next Read-

Dio\_FlipChannel function shall have no influence on the physical output.

Furthermore, the requirements [SWS\\_Dio\\_00005,](#page-18-4) [SWS\\_Dio\\_00119](#page-22-0) and [SWS\\_Dio\\_00026](#page-20-4) are applicable to the Dio\_FlipChannel function.

> void Dio\_MaskedWritePort ( Dio\_PortType PortId, Dio\_PortLevelType Level, Dio\_PortLevelType Mask

PortId ID of DIO Port

Level Value to be written

The return value shall be the level of the specified channel. ⌋ ()

Dio\_FlipChannel function shall read level of the channel (requirements

specified channel. ⌋ ()

See also Chapter [10.](#page-45-0) ⌋ ()

**[SWS\_Dio\_00300]**⌈

<span id="page-39-0"></span>**8.3.9 Dio\_MaskedWritePort**

*Service ID [hex]* 0x13

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (inout)* None

*Service Name* Dio\_MaskedWritePort

)

Service.

*Syntax*

*Parameters (in)*

41 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

*Parameters (out)* None

*Return value* None

*Available via* Dio.h

**8.4 Call-back notifications**

and/or complex drivers).

Scheduler.

<span id="page-40-1"></span>**8.5 Scheduled functions**

The Dio module has no scheduled functions.

(SRS\_Dio\_12003)

⌋()

*Description* Service to set the value of a given port with required mask.

for the channels in the specified port if the corresponding bit in Mask is '1'. ⌋

**[SWS\_Dio\_00203]** ⌈When the Dio\_MaskedWritePort function is called, DIO

This chapter lists all functions provided by the Dio module to lower layers.

This chapter lists all functions called directly by the Basic Software Module

The Dio module does not provide any callback notifications. Callbacks related to the functionality of the Dio module are implemented in another module (ICU Driver

**[SWS\_Dio\_00204]** ⌈ When writing a port which is smaller than the Dio\_PortLevelType using the Dio\_MaskedWritePort function (see

<span id="page-40-0"></span>[SWS\_Dio\_00103]), the function shall ignore the MSB.⌋ ()

**[SWS\_Dio\_00202]** ⌈ The Dio\_MaskedWritePort function shall set the specified value

Channels that are configured as input shall remain unchanged. ⌋ (SRS\_Dio\_12003)

42 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-41-0"></span>**8.6 Expected Interfaces**

<span id="page-41-1"></span>**8.6.1 Mandatory Interfaces**

<span id="page-41-2"></span>**8.6.2 Optional Interfaces**

*API Function Header File Description*

of the module.

⌋()

**[SWS\_Dio\_00140]**⌈

None

This chapter lists all functions the Dio module requires from other modules.

This chapter defines all interfaces which are required to fulfill an optional functionality

Det\_ReportError Det.h Service to report development errors.

> «Peripheral» Dio Hardware

43 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

**Figure 4: Read Service Sequence Chart (normal operation mode)**

The diagrams below show the sequences when calling the Dio\_ReadChannel()

Dio

Request()

Level()

and Dio\_WriteChannel() service. They show normal operation mode and development mode with error condition. For development mode with no error the diagrams for normal operation mode are valid. Since all other services which are defined in chapter [8.3](#page-30-0) have exactly the same synchronous behavior concerning,

there are intentionally no further sequence diagrams in this document.

<span id="page-42-0"></span>**9 Sequence diagrams**

Status: proposed (as per SWS Dio 2.0.3)

- Normal Operation Mode / No Error - Normal Operation Mode / Error Occured - Development Error / No Error

Description: Diagram valid for:

<span id="page-42-1"></span>**9.1 Read a value from a digital I/O - 1**

User «module»

Dio\_ReadChannel(Dio\_LevelType, Dio\_ChannelType)

Dio\_ReadChannel=STD\_HIGH or STD\_LOW()

> «Peripheral» Dio Hardware

«Peripheral» Dio Hardware

Dio

44 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

**Figure 6: Write Service Sequence Chart (normal operation mode)**

<span id="page-43-0"></span>**9.2 Read a value from a digital I/O - 2**

Status: proposed (as per SWS Dio 2.0.3)

- Development Error / Error Occured

Status: proposed (as per SWS Dio 2.0.3)

- Normal Operation Mode / No Error - Normal Operation Mode / Error Occured - Development Error / No Error

Description: Diagram valid for:

<span id="page-43-1"></span>**9.3 Write a value to a digital I/O - 1**

Dio\_LevelType)

User «module»

Dio\_WriteChannel()

Dio\_WriteChannel(Dio\_ChannelType,

Description: Diagram valid for:

«module» Det

User «module»

Dio\_ReadChannel(Dio\_ChannelType): Dio\_LevelType

Dio\_ReadChannel=STD\_LOW()

**Figure 5: Read Service Sequence Chart (development error mode)**

Dio

Level()

Det\_ReportError()

Det\_ReportError(Std\_ReturnType, uint16, uint8, uint8, uint8)

> «Peripheral» Dio Hardware

User «module»

Dio\_WriteChannel(Dio\_ChannelType,

Dio\_LevelType)

**Figure 7: Write Service Sequence Chart (development error mode)**

Dio\_WriteChannel()

Dio

45 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-44-0"></span>**9.4 Write a value to a digital I/O - 2**

Det\_ReportError(Std\_ReturnType, uint16, uint8, uint8, uint8)

Det\_ReportError()

Status: proposed (as per SWS Dio 2.0.3)

- Development Error / Error Occured

Description: Diagram valid for:

«module» Det

46 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

+subContainer

DioPort: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

DioDevErrorDetect: EcucBooleanParamDef defaultValue = false DioVersionInfoApi: EcucBooleanParamDef defaultValue = false

DioFlipChannelApi: EcucBooleanParamDef

DioMaskedWritePortApi: EcucBooleanParamDef defaultValue = false

DioEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

> DioChannelGroup: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

> DioChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+subContainer

+subContainer

<span id="page-45-0"></span>**10 Configuration specification**

**10.1.1 Variants**

implementation:

Dio: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

- VARIANT-PRE-COMPILE - VARIANT-LINK-TIME⌋ ()

+container

+container

<span id="page-45-1"></span>**10.1 Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-18-0) and Chapter [8.](#page-26-0)

<span id="page-45-2"></span>mappings which are not supported by the implementation.⌋ ()

DioGeneral: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 1

DioConfig: EcucParamConfContainerDef

This chapter defines configuration parameters and their clustering into containers.

The following chapters summarize all configuration parameters. The detailed

**[SWS\_Dio\_00205]** ⌈ The DIO module shall reject configurations with partition

**[SWS\_Dio\_00129]** ⌈At least one of the following variants has to be supported by

+parameter

+parameter

+parameter

+parameter

+reference

47 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-46-0"></span>**10.1.2 Dio**

*SWS Item* **ECUC\_Dio\_00154 :** 

*SWS Item* **ECUC\_Dio\_00141 :** 

*SWS Item* **ECUC\_Dio\_00142 :**  *Name* DioDevErrorDetect

*Type* EcucBooleanParamDef

*Container Name* DioGeneral

*Parent Container* DioGeneral

*Parent Container* Dio

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* DioGeneral

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Dio\_00153 :**  *Name* DioFlipChannelApi

*Type* EcucBooleanParamDef

*Module Description* Configuration of the Dio (Digital IO) module.

*Container Name Multiplicity Scope / Dependency* 

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-PRE-COMPILE

*Description* General DIO module configuration parameters.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-46-1"></span>DioGeneral 1 General DIO module configuration parameters.

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

*Description* Adds / removes the service Dio\_FlipChannel() from the code.

*Link time* -- *Post-build time* --

true: detection and notification is enabled.

false: detection and notification is disabled.

DioConfig 1 This container contains the configuration parameters and sub

containers of the AUTOSAR DIO module.

*Module Name Dio*

*Post-Build Variant Support* false

*Included Containers* 

**10.1.3 DioGeneral**

48 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

*SWS Item* **ECUC\_Dio\_00155 :**  *Name* DioMaskedWritePortApi

*Type* EcucBooleanParamDef

*Description* Adds / removes the service Dio\_MaskedWritePort() from the code.

*Link time* -- *Post-build time* --

*Description* Adds / removes the service Dio\_ GetVersionInfo() from the code.

*Link time* -- *Post-build time* --

*Description* Maps the DIO driver to zero or multiple ECUC partitions to make the modules API available in this partition.

> *Link time* -- *Post-build time* --

> *Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* DioGeneral

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Dio\_00143 :**  *Name* DioVersionInfoApi *Parent Container* DioGeneral

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* DioGeneral

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Dio\_00156 :**  *Name* DioEcucPartitionRef

*Type* Reference to [ EcucPartition ]

*Default value* false *Post-Build Variant Value* false

EcucPartition: EcucParamConfContainerDef

+destination

DioChannelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

DioPortEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference

lowerMultiplicity = 0 upperMultiplicity = \*

+destination

49 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Numeric identifier of the DIO port. Not all MCU ports may be used for DIO,

thus there may be "gaps" in the list of all IDs. This value will be

assigned to the DIO port symbolic name (i.e. the SHORT-NAME of the

DioPort: EcucParamConfContainerDef

DioChannel: EcucParamConfContainerDef

upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

DioChannelId: EcucIntegerParamDef

symbolicNameValue = true max = 4294967295

+destination

Configuration of individual DIO ports, consisting of channels and possible

define a symbolic name parameter. Instead, the container's short name will be used in the Ecu Configuration Description to specify the symbolic name

Note that this container definition does not explicitly

min = 0

+parameter

DioChannelGroup: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

+container

DioPortMask: EcucIntegerParamDef min = 0 max = 4294967295

+parameter +parameter +reference

DioChannelGroupEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference

channel groups.

DioPort container).

of the port.

DioConfig: EcucParamConfContainerDef

+subContainer

upperMultiplicity = \* lowerMultiplicity = 1

Dio: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

DioPortId: EcucIntegerParamDef

+parameter

symbolicNameValue = true max = 4294967295

DioChannelGroupIdentification: EcucStringParamDef symbolicNameValue = true

> min = 0 max = 31

<span id="page-48-0"></span>**10.1.4 DioPort**

*Description* 

DioPortOffset: EcucIntegerParamDef

+parameter

*SWS Item* **ECUC\_Dio\_00144 :** 

*SWS Item* **ECUC\_Dio\_00145 :** 

*Range* 0 .. 4294967295

*Name* DioPortId *Parent Container* DioPort

*Container Name* DioPort *Parent Container* DioConfig

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

min = 0

50 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

*Description* Channel Id of the DIO channel. This value will be assigned to the symbolic

*Value Configuration Class Pre-compile time* X All Variants

driver is mapped to.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

<span id="page-49-0"></span>one or several of these ECUC partitions as well.⌋()

*Description* Configuration of an individual DIO channel.

*SWS Item* **ECUC\_Dio\_00146 :** 

*SWS Item* **ECUC\_Dio\_00147 :** 

*Container Name* DioChannel *Parent Container* DioPort

*Name* DioChannelId *Parent Container* DioChannel

*Scope / Dependency* scope: ECU

*Parent Container* DioPort

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

DioChannelGroup 0..\*

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

**10.1.5 DioChannel**

*Configuration Parameters* 

*Class* 

*SWS Item* **ECUC\_Dio\_00157 :**  *Name* DioPortEcucPartitionRef

*Type* Reference to [ EcucPartition ]

*Link time* -- *Post-build time* --

*Description* Maps the DIO ports to zero or multiple ECUC partitions. The ECUC

*Pre-compile time* X All Variants

by a logical group.

**[SWS\_Dio\_00206]** ⌈The ECUC partitions referenced by DioPortEcucPartitionRef shall be a subset of the ECUC partitions referenced by DioEcucPartitionRef.⌋()

**[SWS\_Dio\_00209]** ⌈If DioEcucPartitionRef references one or more ECUC partitions, DioPortEcucPartitionRef shall have a multiplicity of greater than zero and reference

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

DioChannel 0..\* Configuration of an individual DIO channel.

partitions referenced are a subset of the ECUC partitions where the DIO

Definition and configuration of DIO channel groups. A channel group represents several adjoining DIO channels represented

define a symbolic name parameter. Instead, the container's short name will be used in the Ecu Configuration Description to

Note that this container definition does not explicitly

specify the symbolic name of the channel group.

51 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

of the channel group.

Note that this container definition does not explicitly

Definition and configuration of DIO channel groups. A channel group represents several adjoining DIO channels represented by a logical group.

define a symbolic name parameter. Instead, the container's short name will be used in the Ecu Configuration Description to specify the symbolic name

names.

*Value Configuration Class Pre-compile time* X All Variants

DIO port is mapped to.

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Maps a DIO channel to zero or multiple ECUC partitions. The ECUC

*Pre-compile time* X All Variants

**[SWS\_Dio\_00207]** ⌈The ECUC partitions referenced by DioChannelEcucPartitionRef shall be a subset of the ECUC partitions referenced by DioPortEcucPartitionRef.⌋()

**[SWS\_Dio\_00210]** ⌈If DioEcucPartitionRef references one or more ECUC partitions, DioPortEcucPartitionRef shall have a multiplicity of greater than zero and reference

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

partitions referenced are a subset of the ECUC partitions where the related

*Link time* -- *Post-build time* --

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 4294967295

*Scope / Dependency* scope: ECU

*Parent Container* DioChannel

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity Configuration* 

*No Included Containers* 

**10.1.6 DioChannelGroup**

*Configuration Parameters* 

*Description* 

*Parent Container* DioPort

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Dio\_00158 :** 

*Name* DioChannelEcucPartitionRef

*Type* Reference to [ EcucPartition ]

<span id="page-50-0"></span>one or several of these ECUC partitions as well.⌋()

*SWS Item* **ECUC\_Dio\_00148 :**  *Container Name* DioChannelGroup

*SWS Item* **ECUC\_Dio\_00149 :** 

*Name* DioChannelGroupIdentification

52 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

*Parent Container* DioChannelGroup

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Name* DioPortMask *Parent Container* DioChannelGroup

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 .. 31 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Dio\_00159 :** 

*Scope / Dependency* scope: local

*Name* DioPortOffset *Parent Container* DioChannelGroup

*SWS Item* **ECUC\_Dio\_00151 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Dio\_00150 :** 

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Description* The DIO channel group is identified in DIO API by a pointer to a data

"&MyDioGroup1" or "&MyDioGroupArray[0]"

*Type* EcucStringParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Description* This shall be the mask which defines the positions of the channel

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* The position of the Channel Group on the port, counted

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

'1' counted from LSB

The data type depends on the port width.

the channel group information.

*Value Configuration Class Pre-compile time* X All Variants

group.

structure (of type Dio\_ChannelGroupType). That data structure contains

This parameter contains the code fragment that has to be inserted in the API call of the calling module to get the address of the variable in memory

which holds the channel group information. Example values are

The channels shall consist of adjoining bits in the same port.

*Link time* X VARIANT-LINK-TIME

from the LSB. This value can be derived from DioPortMask.

*Link time* X VARIANT-LINK-TIME

calculationFormula = Position of the first bit of DioPortMask which is set to

53 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

*Name* DioChannelGroupEcucPartitionRef

*Type* Reference to [ EcucPartition ]

DIO port is mapped to.

*Value Configuration Class Pre-compile time* X All Variants

**[SWS\_Dio\_00208]** ⌈ The ECUC partitions referenced by

*Description* Maps a DIO channel group to zero or multiple ECUC partitions. The ECUC

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

DioChannelGroupEcucPartitionRef shall be a subset of the ECUC partitions

**[SWS\_Dio\_00211]** ⌈If DioPortEcucPartitionRef references one or more ECUC

<span id="page-52-0"></span>zero and reference one or several of these ECUC partitions as well.⌋()

the AUTOSAR DIO module.

partitions, DioChannelGroupEcucPartitionRef shall have a multiplicity of greater than

*Description* This container contains the configuration parameters and sub containers of

and possible channel groups.

specify the symbolic name of the port.

Configuration of individual DIO ports, consisting of channels

define a symbolic name parameter. Instead, the container's short name will be used in the Ecu Configuration Description to

Note that this container definition does not explicitly

partitions referenced are a subset of the ECUC partitions where the related

*Parent Container* DioChannelGroup

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

referenced by DioPortEcucPartitionRef.⌋()

*SWS Item* **ECUC\_Dio\_00152 :** 

*Container Name Multiplicity Scope / Dependency* 

*Container Name* DioConfig

DioPort 1..\*

*Parent Container* Dio

*Configuration Parameters* 

*Included Containers* 

*Multiplicity Configuration* 

*No Included Containers* 

**10.1.7 DioConfig**

*Post-Build Variant* 

*Class* 

54 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

<span id="page-53-0"></span>**10.2Published Information**

55 of 55 Document ID 20: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-54-0"></span>**11 Not applicable requirements**

SRS\_SPAL\_12265, SRS\_SPAL\_12267)

**[SWS\_Dio\_00195]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00101, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00172, SRS\_BSW\_00304, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00314, SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00333, SRS\_BSW\_00334, SRS\_BSW\_00335, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00347, SRS\_BSW\_00357, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00369, SRS\_BSW\_00371, SRS\_BSW\_00373, SRS\_BSW\_00375, SRS\_BSW\_00377, SRS\_BSW\_00378, SRS\_BSW\_00384, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00406, SRS\_BSW\_00413, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_SPAL\_00157, SRS\_SPAL\_12057, SRS\_SPAL\_12063, SRS\_SPAL\_12067, SRS\_SPAL\_12068, SRS\_SPAL\_12069, SRS\_SPAL\_12075, SRS\_SPAL\_12077, SRS\_SPAL\_12078, SRS\_SPAL\_12092, SRS\_SPAL\_12125, SRS\_SPAL\_12129, SRS\_SPAL\_12163, SRS\_SPAL\_12169,