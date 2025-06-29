1 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of DIO Driver

Removed unused artifacts

Removed SWS\_Dio\_00065

Removed the definition of the

Changed Figure 2: Include File

DET Renaming and Extension

precomplile configuration

 DIO: ReadChannelGroup / WriteChannelGroup pointer

The generation of link-time

parameters aggregated by a

not be possible. Reference to SWS\_BSW\_00380 is removed.

Changed DioChannelId, DioPortId

parameters. Provided support for

postBuildChangeable container may

 Replaced content of "7.6.2 Runtime Errors" by "There are no runtime

 Replaced content of "7.6.3 Transient Faults" by "There are no transient

"configuration variants" from 10.1.1

Editorial changes

errors."

faults

Structure

Incorporation

Link time only.

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

2017-12-08 4.3.1 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 020

**Document Status** Final

**Part of Standard Release** 4.3.1

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

 Formalization of Service Interfaces Revised return values of Service

Removed chapter(s) on change

Updated chapter#10 for 'Scope'

Requirement IDs changed to new

SWS\_Dio\_00171 and added new requirement SWS\_Dio\_00194

Dio\_FlipChannel(Dio\_ChannelType ChannelId)" to flip (change from 1 to

channel and return the level of the

 Removed requirement DIO174 and rephrased SWS\_Dio\_00106.

SWS\_Dio\_00189, to report DET error DIO\_E\_PARAM\_POINTER

Added a new API "Dio\_LevelType

0 or from 0 to 1) the level of a

Changed 'MemMap.h' to

'Dio\_MemMap.h' Added Subchapter 3.x

Removed Dem.h from

channel after flip.

Added requirements

SWS\_DIO\_00188 and

Clean up of configuration

Legal disclaimer revised

Legal disclaimer revised

structure

from Dio\_GetVersionInfo().

 Clarification of SWS\_Dio\_00014 DioVersionInfoApi added to DIO071

parameters and header file inclusion

Interfaces Editorial changes

values

format

documentation

2 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Release Management

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

Harmonized initialization with MCAL

 Added explanation on dependency between DIO\_PORT\_MASK and

Optional inclusion of the DEM

Small layout adaptations made

In the configuration where pre-

variant for pre-compile is now always "PC" and not "All variants".

Changes in referencing symbolic

regarding SRS\_BSW\_00435 and

Updated traceability matrix

 Major changes in chapter 10, Configuration specification Structure of document changed

Readback support moved to PORT

SRS\_BSW\_00436 Legal disclaimer revised "Advice for users" revised "Revision Information" added

compile and link time is possible the

DIO\_PORT\_OFFSET Document meta information

 File structure update Removed BSW00324

Added Chapter 8.6

naming

partly

Driver

Initial Release

3 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

**Document Change History**

modules

header file

extended

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

4 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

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

7 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-6-0"></span>**1 Introduction and functional overview**

The DIO Driver provides services for reading and writing to/from

AUTOSAR Basic Software module DIO Driver.

The behaviour of those services is synchronous.

DIO Channels (Pins)

DIO Channel Groups

structure in the DIO Driver.

DIO Ports

This specification specifies the functionality, API and the configuration of the

This module works on pins and ports which are configured by the PORT driver for this purpose. For this reason, there is no configuration and initialization of this port

This specification is applicable to drivers only for on chip DIO pins and ports.

> line is DIO Driver specific

8 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

PORT

Port Data Read

Processor Specific

DIO\_WriteChannel

DIO\_ReadPort

DIO\_WriteGroup

Other DIO Driver Functions

Port Data Write

PIN0 PIN1 PIN2 PIN3 PIN... PINn

**Figure 1: DIO Driver Structure and Integration**

The diagram below identifies the DIO Driver functions, and the structure of the PORT

I/O HW Abstraction Driver Functions

**Software** Inside this dotted

**PORT Driver DIO Driver**

Driver and DIO Driver within the MCAL software layer.

**MCAL Software**

**IO HW Abstraction**

> **On-Chip Registers**

**On-Chip Hardware** Port Function

PORT\_Init

PORT\_Config

Other PORT Driver Functions

Port Direction

Processor Specific

9 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

LSB Least Significant Bit MSB Most Significant Bit DIO Digital Input Output

ADC Analog to Digital Converter SPI Serial Peripheral Interface PWM Pulse Width Modulation ICU Input Capture Unit DET Default Error Tracer DEM Diagnostic Event Manager

ID Identifier

*Abbreviation / Acronym:*

AUTOSAR glossary. These must appear in a local glossary.

*Description:*

DIO channel: Represents a single general-purpose digital input/output pin DIO port: Represents several DIO channels that are grouped by hardware

value '1' represents a HIGH.

value '1' represents a HIGH.

Acronyms and abbreviations that have a local scope are not contained in the

(typically controlled by one hardware register). Example: Port A (8 bit) of Freescale HC08 DIO channel group: Represents several adjoining DIO channels represented by a logical

Physical Level (Input): Two states possible: LOW/HIGH. A bit value '0' represents a LOW, a bit

Physical Level (Output): Two states possible: LOW/HIGH. A bit value '0' represents a LOW, a bit

group. A DIO channel group shall belong to one DIO port. Example: Port pins 2..6 of an 8 bit port addressing a multiplexer

10 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[7\]](#page-9-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-9-0"></span>**3 Related documentation**

<span id="page-9-1"></span>**3.1 Deliverables of AUTOSAR** 

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[4] General Requirements on Basic Software Modules

[1] Layered Software Architecture

[2] List of Basic Software Modules

[3] General Requirements on SPAL

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

[5] Specification of ECU Configuration

AUTOSAR\_SWS\_PortDriver.pdf

AUTOSAR\_SWS\_StandardTypes.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

BSW General), which is also valid for DIO Driver.

[6] AUTOSAR Basic Software Module Description Template, AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-9-3"></span>[7] General Specification of Basic Software Modules

[6] Specification of Standard Types,

<span id="page-9-2"></span>**3.2 Related specification**

required specification for DIO Driver.

[5] Specification of PORT Driver,

11 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-2"></span>**4.2 Applicability to car domains**

<span id="page-10-1"></span>**4.1 Limitations**

No limitations

No restrictions.

12 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-11-0"></span>**5 Dependencies to other modules**

Many ports and port pins are assigned by the PORT Driver Module to various

**[SWS\_Dio\_00061]** ⌈The Dio module shall not provide APIs for overall configuration and initialization of the port structure which is used in the Dio module. These actions

**[SWS\_Dio\_00063]** ⌈The Dio module shall adapt its configuration and usage to the

**[SWS\_Dio\_00102]** ⌈The Dio module's user shall only use the Dio functions after the Port Driver has been initialized. Otherwise the Dio module will exhibit undefined

**[SWS\_Dio\_00117]** ⌈The Dio module shall comply with the following file structure

**Port Driver Module**

 ADC SPI PWM

behavior.⌋ ()

<span id="page-11-1"></span>**5.1 File structure**

functionalities as for example: General purpose I/O

microcontroller and ECU.⌋ ()

are done by the PORT Driver Module.⌋ ()

13 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

**Figure 2: Include File Structure**

14 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

⌋ (SRS\_BSW\_00158, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00346, SRS\_BSW\_00381, SRS\_BSW\_00409, SRS\_BSW\_00412, SRS\_BSW\_00419,

**[SWS\_Dio\_00194]** ⌈Dio.c shall **i**nclude Det.h if detection of development error (DET)

**[SWS\_Dio\_00170]** ⌈Dio.h shall include Std\_Types.h.⌋ ()

SRS\_BSW\_00344)

is enabled.⌋ ()

15 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-14-0"></span>**6 Requirements traceability**

SRS\_BSW\_00005 Modules of the µC Abstraction Layer

horizontal interfaces

compiler dependent.

SRS\_BSW\_00007 All Basic SW Modules written in C

2012 Standard.

SRS\_BSW\_00010 The memory consumption of all Basic

SRS\_BSW\_00101 The Basic Software Module shall be

SRS\_BSW\_00158 All modules of the AUTOSAR Basic

SRS\_BSW\_00160 Configuration files of AUTOSAR Basic

human beings

SRS\_BSW\_00161 The AUTOSAR Basic Software shall

SRS\_BSW\_00162 The AUTOSAR Basic Software shall

SRS\_BSW\_00164 The Implementation of interrupt service

SRS\_BSW\_00167 All AUTOSAR Basic Software Modules

SRS\_BSW\_00168 SW components shall be tested by a

Basis-SW

SRS\_BSW\_00009 All Basic SW Modules shall be

standard.

platforms.

SRS\_BSW\_00006 The source code of software modules

This chapter refers to input requirements specified in the SRS documents (Software

The table below lists links to specification items of the DIO driver SWS document,

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00117

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

that satisfy the input requirements. Only functional requirements are referenced.

**Requirement Description Satisfied by**

(MCAL) may not have hard coded

above the µC Abstraction Layer (MCAL) shall not be processor and

language shall conform to the MISRA C

documented according to a common

SW Modules shall be documented for a defined configuration for all supported

able to initialize variables and hardware in a separate initialization function

Software shall strictly separate configuration from implementation

SW module shall be readable for

provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

provide a hardware abstraction layer

shall provide configuration rules and constraints to enable plausibility checks

function defined in a common API in the

routines shall be done by the Operating System, complex drivers or modules

Requirements Specifications) that are applicable for this software module.

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00117

SWS\_Dio\_00117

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

SWS\_Dio\_00074, SWS\_Dio\_00075,

16 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

SRS\_BSW\_00170 The AUTOSAR SW Components shall

SRS\_BSW\_00172 The scheduling strategy that is built

SRS\_BSW\_00301 All AUTOSAR Basic Software Modules

SRS\_BSW\_00302 All AUTOSAR Basic Software Modules

SRS\_BSW\_00304 All AUTOSAR Basic Software Modules

other modules

SRS\_BSW\_00306 AUTOSAR Basic Software Modules

SRS\_BSW\_00308 AUTOSAR Basic Software Modules

SRS\_BSW\_00309 All AUTOSAR Basic Software Modules

the const keyword

from the service routine

SRS\_BSW\_00314 All internal driver modules shall

validity

SRS\_BSW\_00321 The version numbers of AUTOSAR

SRS\_BSW\_00323 All AUTOSAR Basic Software Modules

SRS\_BSW\_00325 The runtime of interrupt service routines

SRS\_BSW\_00328 All AUTOSAR Basic Software Modules

SRS\_BSW\_00331 All Basic Software Modules shall strictly

SRS\_BSW\_00333 For each callback function it shall be

context or not

SRS\_BSW\_00330 It shall be allowed to use macros

independent

the system

information

provide information about their dependency from faults, signal qualities, driver demands

shall only import the necessary

shall use the following data types instead of native C data types

shall be compiler and platform

SRS\_BSW\_00307 Global variables naming convention SWS\_Dio\_00195

shall indicate all global data with readonly purposes by explicitly assigning

separate the interrupt frame definition

shall check passed API parameters for

Basic Software Modules shall be enumerated according specific rules

and functions that are running in interrupt context shall be kept short

shall avoid the duplication of code

is used and runtime is critical

instead of functions where source code

separate error and status information

specified if it is called from interrupt

SRS\_BSW\_00334 All Basic Software Modules shall SWS\_Dio\_00195

shall not define global data in their header files, but in the C file

inside the Basic Software Modules shall be compatible with the strategy used in

shall only export information needed by

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00117

SWS\_Dio\_00117

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00117

SWS\_Dio\_00001, SWS\_Dio\_00002,

17 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

provide an XML file that contains the

SRS\_BSW\_00335 Status values naming convention SWS\_Dio\_00195

AUTOSAR ECU out of modules provided as source code and modules provided as object code, even mixed

configuration of Basic SW modules shall be preferably in physical time unit

shall provide at least a basic set of

instances of BSW drivers shall be in

standard return type shall be defined

callback functions shall avoid return types other than void if possible

callback functions are allowed to have

shall not return specific development

AUTOSAR Basic Software Module shall

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type SWS\_Dio\_00195

be placed into a separate configuration

meta data

status

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00339 Reporting of production relevant error

SRS\_BSW\_00341 Module documentation shall contains all needed informations

SRS\_BSW\_00343 The unit of time for specification and

SRS\_BSW\_00344 BSW Modules shall support link-time configuration

SRS\_BSW\_00346 All AUTOSAR Basic Software Modules

module files

SRS\_BSW\_00347 A Naming seperation of different

SRS\_BSW\_00357 For success/failure of an API call a

SRS\_BSW\_00359 All AUTOSAR Basic Software Modules

SRS\_BSW\_00360 AUTOSAR Basic Software Modules

SRS\_BSW\_00369 All AUTOSAR Basic Software Modules

SRS\_BSW\_00371 The passing of function pointers as API

SRS\_BSW\_00373 The main processing function of each

SRS\_BSW\_00375 Basic Software Modules shall report wake-up reasons

SRS\_BSW\_00377 A Basic Software Module can return a module specific types

SRS\_BSW\_00381 The pre-compile time parameters shall

header file

convention

error codes via the API

parameter is forbidden for all AUTOSAR Basic Software Modules

be named according the defined

parameters

place

SRS\_BSW\_00342 It shall be possible to create an

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00117

SWS\_Dio\_00139

SWS\_Dio\_00117

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00117

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

18 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

SRS\_BSW\_00384 The Basic Software Module

they require

SRS\_BSW\_00399 Parameter-sets shall be located in a

after the code

SRS\_BSW\_00400 Parameter shall be selected from

SRS\_BSW\_00404 BSW Modules shall support post-build configuration

SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets

SRS\_BSW\_00406 A static status variable denoting if a

SRS\_BSW\_00409 All production code error ID symbols

SRS\_BSW\_00411 All AUTOSAR Basic Software Modules

API

done

SRS\_BSW\_00412 References to c-configuration

separate h-file

SRS\_BSW\_00413 An index-based accessing of the

SRS\_BSW\_00416 The sequence of modules to be

SRS\_BSW\_00417 Software which is not part of the SW-C

SRS\_BSW\_00419 If a pre-compile time configuration

SRS\_BSW\_00422 Pre-de-bouncing of error status

SRS\_BSW\_00423 BSW modules with AUTOSAR

state

DEM is fully operational.

specifications shall specify at least in the description which other modules

separate segment and shall be loaded

multiple sets of parameters after code

BSW module is initialized shall be initialized with value 0 before any APIs

are defined by the Dem module and shall be retrieved by the other BSW modules from Dem configuration

enabling/disabling the existence of the

parameters shall be placed into a

instances of BSW modules shall be

shall report error events only after the

parameter is implemented as "const" it should be placed into a separate c-file

interfaces shall be describable with the

information is done within the DEM

shall not be allowed to enter a wait

shall provide means to model the defined trigger conditions of

means of the SW-C Template

SRS\_BSW\_00424 BSW module main processing functions

SRS\_BSW\_00425 The BSW module description template

initialized shall be configurable

of the BSW module is called

shall apply a naming rule for

has been loaded and started

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00004, SWS\_Dio\_00007, SWS\_Dio\_00034, SWS\_Dio\_00035, SWS\_Dio\_00051, SWS\_Dio\_00089

SWS\_Dio\_00008, SWS\_Dio\_00039, SWS\_Dio\_00040, SWS\_Dio\_00051, SWS\_Dio\_00056, SWS\_Dio\_00089, SWS\_Dio\_00090, SWS\_Dio\_00091

SWS\_Dio\_00006, SWS\_Dio\_00028, SWS\_Dio\_00029, SWS\_Dio\_00051, SWS\_Dio\_00079, SWS\_Dio\_00089, SWS\_Dio\_00127, SWS\_Dio\_00128

SWS\_Dio\_00013, SWS\_Dio\_00031, SWS\_Dio\_00051, SWS\_Dio\_00089

SWS\_Dio\_00014, SWS\_Dio\_00037, SWS\_Dio\_00051, SWS\_Dio\_00056, SWS\_Dio\_00089, SWS\_Dio\_00092,

SWS\_Dio\_00011, SWS\_Dio\_00027, SWS\_Dio\_00051, SWS\_Dio\_00089, SWS\_Dio\_00127, SWS\_Dio\_00128

SWS\_Dio\_00012, SWS\_Dio\_00064, SWS\_Dio\_00070, SWS\_Dio\_00083,

SWS\_Dio\_00022, SWS\_Dio\_00026,

SWS\_Dio\_00093

SWS\_Dio\_00084

SWS\_Dio\_00113

SWS\_Dio\_00195

19 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

SRS\_Dio\_12355 Symbolic names shall be configured SWS\_Dio\_00017, SWS\_Dio\_00020,

schedulable objects

between BSW modules

description template

SRS\_BSW\_00428 A BSW module shall state if its main

SRS\_BSW\_00432 Modules should have separate main

SRS\_BSW\_00433 Main processing functions are only

SRS\_Dio\_12003 The DIO Driver shall provide a service

SRS\_Dio\_12004 The DIO Driver shall provide a service

SRS\_Dio\_12005 The DIO Driver shall provide a service

SRS\_Dio\_12006 The DIO Driver shall provide a service

assigned DIO port

SRS\_Dio\_12007 The DIO Driver shall provide a service

SRS\_Dio\_12008 The DIO Driver shall provide a service

SRS\_Dio\_12352 The DIO driver shall allow reading from

groups and channels

drivers and handlers

a DIO port

channel

SRS\_SPAL\_00157 All drivers and handlers of the

DIO port

DIO port

sequence

consistency of data which is shared

documented in the BSW module

processing function(s) has to be executed in a specific order or

SRS\_BSW\_00429 Access to OS is restricted SWS\_Dio\_00195

processing functions for read/receive

allowed to be called from task bodies provided by the BSW Scheduler

that writes a data word to the assigned

for write access to single DIO channels

for reading a data word from the

for reading a selectable number of adjoining bits from an assigned part of

for reading one bit of an assigned DIO

SRS\_Dio\_12424 Provide atomicity of DIO access SWS\_Dio\_00005

SRS\_SPAL\_12057 All driver modules shall implement an SWS\_Dio\_00195

AUTOSAR Basic Software shall implement notification mechanisms of

and writing to DIO ports, channel

that writes a selectable number of adjoining bits to an assigned part of a

and write/transmit data path

SRS\_BSW\_00426 BSW Modules shall ensure data

SRS\_BSW\_00427 ISR functions shall be defined and

SWS\_Dio\_00001, SWS\_Dio\_00002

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

SWS\_Dio\_00022

SWS\_Dio\_00195

SWS\_Dio\_00195

SWS\_Dio\_00119

SWS\_Dio\_00017, SWS\_Dio\_00020,

SWS\_Dio\_00074, SWS\_Dio\_00075, SWS\_Dio\_00114, SWS\_Dio\_00118,

SWS\_Dio\_00001, SWS\_Dio\_00002

SWS\_Dio\_00001, SWS\_Dio\_00002

20 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

interface for initialization

the change of the operation mode leads to degradation of running operations

up conditions depending on the selected operation mode

initialized in a defined sequence

from a wake-up interrupt shall report

capabilities shall use application buffers

is most efficient in terms of memory and

resetting the interrupt flags and calling the according notification function

operation modes shall provide a service

modules shall allow the configuration of specific module parameter types at link

MCAL drivers and/or the MCU driver

behavior after a development error

controller registers shall apply to all

SRS\_SPAL\_12063 All driver modules shall only support raw value mode

SRS\_SPAL\_12064 All driver modules shall raise an error if

SRS\_SPAL\_12067 All driver modules shall set their wake-

SRS\_SPAL\_12068 The modules of the MCAL shall be

SRS\_SPAL\_12069 All drivers of the SPAL that wake up

SRS\_SPAL\_12075 All drivers with random streaming

the wake-up reason

SRS\_SPAL\_12077 All drivers shall provide a non blocking implementation

SRS\_SPAL\_12078 The drivers shall be coded in a way that

runtime resources

SRS\_SPAL\_12092 The driver's API shall be accessed by its handler or manager

SRS\_SPAL\_12125 All driver modules shall only initialize

SRS\_SPAL\_12163 All driver modules shall implement an

SRS\_SPAL\_12169 All driver modules that provide different

for mode selection

SRS\_SPAL\_12263 The implementation of all driver

SRS\_SPAL\_12265 Configuration data shall be kept constant

detection

SRS\_SPAL\_12267 Wakeup sources shall be initialized by

SRS\_SPAL\_12448 All driver modules shall have a specific

SRS\_SPAL\_12461 Specific rules regarding initialization of

SRS\_SPAL\_12462 The register initialization settings shall be published

driver implementations

time

SRS\_SPAL\_12129 The ISRs shall be responsible for

the configured resources

interface for de-initialization

SWS\_Dio\_00001, SWS\_Dio\_00002

21 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

SRS\_SPAL\_12463 The register initialization settings shall

be combined and forwarded

22 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-21-0"></span>**7 Functional specification**

Furthermore, it allows the grouping of those pins.

The Dio SWS shall define functions allowing

The DIO Driver abstracts the access to the microcontroller's hardware pins.

-based read and write access to the internal general purpose I/O ports.

**[SWS\_Dio\_00051]** ⌈The Dio module shall not buffer data when providing read and

The Dio SWS shall define synchronous read/write services.⌋ (SRS\_Dio\_12003, SRS\_Dio\_12004, SRS\_Dio\_12005, SRS\_Dio\_12006, SRS\_Dio\_12007,

<span id="page-21-4"></span>**[SWS\_Dio\_00005]** ⌈The Dio module's read and write services shall ensure for all services, that the data is consistent (Interruptible read-modify-write sequences are

**[SWS\_Dio\_00089]** ⌈Values used by the DIO Driver for the software level of Channels are either STD\_HIGH or STD\_LOW.⌋ (SRS\_Dio\_12003, SRS\_Dio\_12004,

**[SWS\_Dio\_00128]** ⌈A general-purpose digital IO pin represents a **DIO channel**.⌋

**[SWS\_Dio\_00127]** ⌈The Port module shall configure a DIO channel as input or output [\[SWS\\_Dio\\_00001](#page-23-6) and [SWS\\_Dio\\_00002\]](#page-23-7).⌋ (SRS\_Dio\_12005,

**[SWS\_Dio\_00053]** ⌈In the DIO Driver, it shall be possible to group several DIO channels by hardware (typically controlled by one hardware register) to represent a

SRS\_Dio\_12005, SRS\_Dio\_12006, SRS\_Dio\_12007, SRS\_Dio\_12008)

<span id="page-21-1"></span>**7.1 General Behaviour**

<span id="page-21-3"></span>**7.1.2 Requirements**

Channel-group -

 Port- Channel-

write services.

SRS\_Dio\_12008)

SRS\_Dio\_12008)

**DIO port**.⌋ ()

not allowed).⌋ (SRS\_Dio\_12424)

(SRS\_Dio\_12005, SRS\_Dio\_12008)

<span id="page-21-2"></span>**7.1.1 Background & Rationale**

channel group

MSB 7 6 5 4 3 2 1 0 LSB 1 0 1 0 0 1 1 0

23 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

**Figure 4: DIO Services**

**Note:** The single DIO channel levels inside a DIO port represent a bit in the DIO port

<span id="page-22-0"></span>**[SWS\_Dio\_00056]** ⌈A channel group is a formal logical combination of several

0 0 0 0 0 0 1 1

ChannelGroupIdPtr: port: 5dez

Level: 0x03

**Figure 3: Schematic description of a ChannelGroup**

The Dio SWS shall define functions to modify the levels of output channels

 The Dio SWS shall define functions to read the level of input and output (see [SWS\\_Dio\\_00083\)](#page-26-3) channels individually, for a port or for a channel group.

read

port

port

channel

channel

channel group

channel group

write

where:

Dio\_WriteChannelGroup(ChannelGroupIdPtr, Level)

offset: 1dez mask: 0x1E

value, depending on their position inside the port.

adjoining DIO channels within a DIO port.

MSB 7 6 5 4 3 2 1 0 LSB 1 0 1 0 0 1 1 0

> 8-bit Port (e.g. Port 5 Id = 5)

The DIO Driver provides the following services:

individually, for a port or for a channel group.

DIO service

24 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-23-7"></span>**[SWS\_Dio\_00002]** ⌈The PORT driver shall provide the reconfiguration of the port pin direction during runtime. ⌋ (SRS\_BSW\_00344, SRS\_SPAL\_12064,

**[SWS\_Dio\_00060]** ⌈All read and write functions of the Dio module shall be re-

Reason: The DIO Driver may be accessed by different upper layer handlers or

<span id="page-23-8"></span>**[SWS\_Dio\_00026]** ⌈The configuration process for Dio module shall provide symbolic

**[SWS\_Dio\_00113]** ⌈The Dio module shall publish the symbolic names which have been created during the configuration process in the file "Dio\_Cfg.h". ⌋

<span id="page-23-6"></span>**[SWS\_Dio\_00001]** ⌈The Dio module shall not provide an interface for initialization of the hardware. The Port Driver performs this. ⌋ (SRS\_BSW\_00344, SRS\_SPAL\_12064, SRS\_SPAL\_12461, SRS\_SPAL\_12462, SRS\_SPAL\_12463)

drivers. These upper layer modules may access the driver concurrently. ⌋ ()

names for each configured DIO channel, port and group.⌋ (SRS\_Dio\_12355)

⌋ (SRS\_Dio\_12004, SRS\_Dio\_12007)

entrant.

(SRS\_Dio\_12355)

<span id="page-23-0"></span>**7.2 Initialization**

<span id="page-23-2"></span>**7.2.2 Requirements**

<span id="page-23-5"></span>**7.3.2 Requirements**

<span id="page-23-1"></span>**7.2.1 Background & Rationale**

<span id="page-23-3"></span>**7.3 Runtime reconfiguration**

<span id="page-23-4"></span>**7.3.1 Background & Rationale**

Initialization of the hardware is done by the PORT Driver.

Runtime reconfiguration is provided by the PORT Driver.

SRS\_SPAL\_12461, SRS\_SPAL\_12462, SRS\_SPAL\_12463)

25 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

**[SWS\_Dio\_00008]** ⌈The Dio\_WriteChannelGroup function shall simultaneously set an adjoining subset of DIO channels (channel group). A bit value '0' sets the

<span id="page-24-0"></span>**7.4 DIO write service**

<span id="page-24-2"></span>**7.4.2 Requirements**

(SRS\_SPAL\_12448)

**7.4.2.1 DIO channel write service**

**7.4.2.2 DIO port write service**

STD\_HIGH. ⌋ (SRS\_Dio\_12003)

**7.4.2.3 DIO channel group write service**

<span id="page-24-1"></span>**7.4.1 Background & Rationale**

channels. ⌋ (SRS\_Dio\_12352)

The DIO Driver provides services to transfer data to the microcontroller's pins

**[SWS\_Dio\_00064]** ⌈The Dio module's write functions shall work on input and output

**[SWS\_Dio\_00070]** ⌈If a Dio write function is used on an input channel, it shall have

**[SWS\_Dio\_00109]** ⌈If supported by hardware, the Dio module shall set/clear the output data latch of an input channel so that the required level is output from the pin

<span id="page-24-3"></span>**[SWS\_Dio\_00119]** ⌈If development errors are enabled and an error ocurred, the Dio

**[SWS\_Dio\_00006]** ⌈The Dio\_WriteChannel function shall set the level of a single

**[SWS\_Dio\_00007]** ⌈The Dio\_WritePort function shall simultaneously set the levels of all output channels. A bit value '0' sets the corresponding channel to physical STD\_LOW, a bit value '1' sets the corresponding channel to physical

**[SWS\_Dio\_00004]** ⌈The Dio\_WritePort function shall ensure that the functionality

of the input channels of that port is not affected. ⌋ (SRS\_Dio\_12003)

no effect on the physical output level. ⌋ (SRS\_Dio\_12352)

when the port driver configures the pin as a DIO output pin. ⌋ ()

module's write functions shall NOT process the write command. ⌋

DIO channel to STD\_HIGH or STD\_LOW. ⌋ (SRS\_Dio\_12005)

26 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

corresponding channel to physical STD\_LOW, a bit value '1' sets the corresponding

The DIO Driver provides services to transfer data from the microcontroller's pins.

**[SWS\_Dio\_00012]** ⌈The Dio module's read functions shall work on input and output

<span id="page-25-3"></span>**[SWS\_Dio\_00118]** ⌈If development errors are enabled and an error ocurred the Dio

**[SWS\_Dio\_00011]** ⌈The Dio\_ReadChannel function shall read the level of a

**[SWS\_Dio\_00013]** ⌈The Dio\_ReadPort function shall read the levels of all channels of one port. A bit value '0' indicates that the corresponding channel is physical STD\_LOW, a bit value '1' indicates that the corresponding channel is physical

**[SWS\_Dio\_00014]** ⌈The Dio\_ReadChannelGroup function shall read the levels of a DIO channel group. A bit value '0' indicates that the corresponding channel is physical STD\_LOW, a bit value '1' indicates that the corresponding channel is physical

module's read functions shall return with the value '0'. ⌋ (SRS\_SPAL\_12448)

channel to physical STD\_HIGH. ⌋ (SRS\_Dio\_12004)

<span id="page-25-0"></span>**7.5 DIO Read Service**

<span id="page-25-2"></span>**7.5.2 Requirements**

<span id="page-25-1"></span>**7.5.1 Background & Rationale**

channels. ⌋ (SRS\_Dio\_12352)

**7.5.2.1 DIO channel read Service**

**7.5.2.2 DIO port read service**

STD\_HIGH. ⌋ (SRS\_Dio\_12006)

STD\_HIGH. ⌋ (SRS\_Dio\_12007)

**7.5.2.4 DIO readback of output pins** 

**7.5.2.3 DIO channel group read service**

single DIO channel. ⌋ (SRS\_Dio\_12008)

27 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-26-3"></span>**[SWS\_Dio\_00083]** ⌈If the microcontroller supports the direct read-back of a pin value, the Dio module's read functions shall provide the real pin level, when they are

<span id="page-26-4"></span>**[SWS\_Dio\_00084]** ⌈If the microcontroller does not support the direct read-back of a pin value, the Dio module's read functions shall provide the value of the output register, when they are used on a channel which is configured as an output channel.⌋

used on a channel which is configured as an output channel.⌋ (SRS\_Dio\_12352)

(SRS\_Dio\_12352)

<span id="page-26-0"></span>**7.6 Error classification**

<span id="page-26-1"></span>**7.6.1 Development Errors**

Value: [hex]: 0x0A ⌋ ()

Value: [hex]: 0x14 ⌋ ( )

Value: [hex]: 0x1F ⌋ ()

<span id="page-26-2"></span>Value: [hex]: 0x20 ⌋ ()

**7.6.2 Runtime Errors**

⌋ ( )

There are no runtime errors.

**[SWS\_Dio\_00175]** ⌈Invalid channel requested.

**[SWS\_Dio\_00177]** ⌈Invalid port requested.

Related error code: DIO\_E\_PARAM\_INVALID\_CHANNEL\_ID

Related error code: DIO\_E\_PARAM\_INVALID\_PORT\_ID

**[SWS\_Dio\_00188]** ⌈API service called with a NULL pointer.

*Type of error Related error code Value [hex]*

**[SWS\_Dio\_00178]** ⌈Invalid channel group requested. Related error code: DIO\_E\_PARAM\_INVALID\_GROUP

Related error code: DIO\_E\_PARAM\_POINTER

**[SWS\_<MA>\_XXXXX]** Runtime Error Types

28 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

**[SWS\_Dio\_00074]** ⌈If development error detection is enabled, the services Dio\_ReadChannel, Dio\_WriteChannel and Dio\_FlipChannel shall check the "ChannelId" parameter to be valid within the current configuration. If the "ChannelId" parameter is invalid, the functions shall report the error code DIO\_E\_PARAM\_INVALID\_CHANNEL\_ID to the DET. ⌋ (SRS\_BSW\_00323,

Dio\_ReadPort and Dio\_WritePort shall check the "PortId" parameter to be valid within the current configuration. If the "PortId" parameter is invalid, the functions shall

**[SWS\_Dio\_00114]** ⌈ If development error detection is enabled, the functions Dio\_ReadChannelGroup and Dio\_WriteChannelGroup shall check the "ChannelGroupIdPtr" parameter to be valid within the current configuration. If the "ChannelGroupIdPtr" parameter is invalid, the functions shall report the error code DIO\_E\_PARAM\_INVALID\_GROUP to the DET. ⌋ (SRS\_BSW\_00323,

**[SWS\_Dio\_00075]** ⌈ If development error detection is enabled, the functions

report the error code DIO\_E\_PARAM\_INVALID\_PORT\_ID to the DET. ⌋

<span id="page-27-0"></span>**7.6.3 Transient Faults**

<span id="page-27-1"></span>⌋ ( )

There are no transient faults.

**7.6.4 Production Errors**

<span id="page-27-2"></span>**7.7 Error detection**

SRS\_SPAL\_12448)

SRS\_SPAL\_12448)

<span id="page-27-3"></span>**7.7.1 API Parameter checking**

(SRS\_BSW\_00323, SRS\_SPAL\_12448)

**[SWS\_<MA>\_XXXXX]** Transient Faults Types

This module does not specify any production errors.

*Type of error Related error code Value [hex]*

29 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

**[SWS\_Dio\_00015]** ⌈Parameters of type Dio\_ChannelType contain the numeric ID

**[SWS\_Dio\_00180]** ⌈The mapping of the ID is implementation specific but not

**[SWS\_Dio\_00017]** ⌈For parameter values of type Dio\_ChannelType, the Dio's user shall use the symbolic names provided by the configuration description.

Furthermore, [SWS\\_Dio\\_00103](#page-28-4) applies to the type Dio\_ChannelType. ⌋

<span id="page-28-0"></span>**8 API specification**

*Module Imported Type* Std\_Types Std\_ReturnType

<span id="page-28-2"></span>**8.2 Type definitions**

<span id="page-28-3"></span>**8.2.1 Dio\_ChannelType**

*Type:* uint *Range:* This is

of a DIO channel. ⌋ ()

configurable. ⌋ ()

*Name:* Dio\_ChannelType

type.

(SRS\_SPAL\_12263, SRS\_Dio\_12355)

*Description:* Numeric ID of a DIO channel.

**[SWS\_Dio\_00182]** ⌈

In this chapter all types included from the following files are listed:

<span id="page-28-4"></span>**[SWS\_Dio\_00103]** ⌈The port width within the types defined for the DIO Driver shall be the size of the largest port on the MCU which may be accessed by the DIO Driver.

-- Shall cover all available DIO channels

Std\_VersionInfoType

implementation specific but not all values may be valid within the

<span id="page-28-1"></span>**8.1 Imported types** 

**[SWS\_Dio\_00131]** ⌈

⌋ ()

⌋ ()

⌋ ()

-- Shall cover all available DIO Ports.

**[SWS\_Dio\_00018]** ⌈Parameters of type Dio\_PortType contain the numeric ID of a

**[SWS\_Dio\_00020]** ⌈For parameter values of type Dio\_PortType, the user shall

*Element:* uint8/16/32 mask This element mask which defines the

*Description:* Type for the definition of a channel group, which consists of several adjoining

**[SWS\_Dio\_00021]** ⌈Dio\_ChannelGroupType is the type for the definition of a

**[SWS\_Dio\_00022]** ⌈For parameter values of type Dio\_ChannelGroupType, the

Furthermore, [SWS\\_Dio\\_00056](#page-22-0) applies to the type Dio\_ChannelGroupType. ⌋

channel group, which consists of several adjoining channels within a port. ⌋ ()

user shall use the symbolic names provided by the configuration description.

uint8 offset This element shall be the position of the

Dio\_PortType port This shall be the port on which the

from the LSB.

positions of the channel group.

Channel group is defined.

Channel Group on the port, counted

**[SWS\_Dio\_00181]** ⌈The mapping of ID is implementation specific but not

use the symbolic names provided by the configuration description.

Furthermore, [SWS\\_Dio\\_00103](#page-28-4) applies to the type Dio\_PortType. ⌋

30 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-29-0"></span>**8.2.2 Dio\_PortType**

**[SWS\_Dio\_00183]** ⌈

⌋ ()

DIO port. ⌋ ()

configurable. ⌋ ()

*Type:* uint

*Name:* Dio\_PortType

*Range:* 0..<number of

ports>

*Description:* Numeric ID of a DIO port.

(SRS\_SPAL\_12263, SRS\_Dio\_12355)

*Name:* Dio\_ChannelGroupType

(SRS\_SPAL\_12263, SRS\_Dio\_12355)

channels within a port.

<span id="page-29-1"></span>**8.2.3 Dio\_ChannelGroupType**

*Type:* Structure

**[SWS\_Dio\_00184]** ⌈

⌋ ()

31 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

Dio\_LevelType STD\_HIGH The physical level of the corresponding Pin is

STD\_LOW The physical level of the corresponding Pin is

<span id="page-30-0"></span>**8.2.4 Dio\_LevelType**

*Type:* uint8

<span id="page-30-1"></span>**8.2.5 Dio\_PortLevelType**

**[SWS\_Dio\_00186]** ⌈

*Type:* uint

<span id="page-30-2"></span>**8.3 Function definitions**

<span id="page-30-3"></span>**8.3.1 Dio\_ReadChannel**

*Service name:* Dio\_ReadChannel

)

**[SWS\_Dio\_00133]** ⌈

*Service ID[hex]:* 0x00

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Name:* Dio\_LevelType

channel can have (input or output). ⌋ ()

*Name:* Dio\_PortLevelType

*Range:* STD\_LOW 0x00 Physical state 0V

STD\_HIGH 0x01 Physical state 5V or 3.3V

**[SWS\_Dio\_00023]** ⌈Dio\_LevelType is the type for the possible levels that a DIO

*Range:* 0...xxx -- If the µC owns ports of different port widths (e.g. 4,

**[SWS\_Dio\_00024]** ⌈Dio\_PortLevelType is the type for the value of a DIO port.

Furthermore, [SWS\\_Dio\\_00103](#page-28-4) applies to the type Dio\_PortLevelType. ⌋ ()

Dio\_ChannelType ChannelId

STD\_HIGH

inherits the size of the largest port.

This is a list of functions provided for upper layer modules.

*Syntax:* Dio\_LevelType Dio\_ReadChannel(

*Parameters (in):* ChannelId ID of DIO channel

None

largest port *Description:* If the µC owns ports of different port widths (e.g. 4, 8,16...Bit) Dio\_PortLevelType

8,16...Bit) Dio\_PortLevelType inherits the size of the

*Description:* These are the possible levels a DIO channel can have (input or output)

**[SWS\_Dio\_00185]** ⌈

⌋ ()

⌋ ()

32 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

STD\_LOW

Furthermore, the requirements [SWS\\_Dio\\_00005,](#page-21-4) [SWS\\_Dio\\_00118](#page-25-3) and [SWS\\_Dio\\_00026](#page-23-8) are applicable to the Dio\_ReadChannel function. ⌋

Dio\_ChannelType ChannelId,

Level Value to be written

**[SWS\_Dio\_00028]** ⌈If the specified channel is configured as an output channel, the Dio\_WriteChannel function shall set the specified Level for the specified channel.

**[SWS\_Dio\_00029]** ⌈If the specified channel is configured as an input channel, the

**[SWS\_Dio\_00079]** ⌈If the specified channel is configured as an input channel, the Dio\_WriteChannel function shall have no influence on the result of the next Read-

Dio\_WriteChannel function shall have no influence on the physical output. ⌋

Furthermore, the requirements [SWS\\_Dio\\_00005,](#page-21-4) [SWS\\_Dio\\_00119](#page-24-3) and [SWS\\_Dio\\_00026](#page-23-8) are applicable to the Dio\_WriteChannel function. ⌋

Dio\_LevelType Level

*Parameters (in):* ChannelId ID of DIO channel

**[SWS\_Dio\_00027]** ⌈The Dio\_ReadChannel function shall return the value of the

Regarding the return value of the Dio\_ReadChannel function, the requirements

*Description:* Returns the value of the specified DIO channel.

[\[SWS\\_Dio\\_00083\]](#page-26-3) and [\[SWS\\_Dio\\_00084\]](#page-26-4) are applicable.

⌋ ()

specified DIO channel.

(SRS\_Dio\_12008)

**[SWS\_Dio\_00134]** ⌈

*Service ID[hex]:* 0x01

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Dio\_12005)

(SRS\_Dio\_12005)

(SRS\_Dio\_12005)

Service.

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

<span id="page-31-0"></span>**8.3.2 Dio\_WriteChannel**

*Service name:* Dio\_WriteChannel

)

None

*Description:* Service to set a level of a channel.

*Syntax:* void Dio\_WriteChannel(

33 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-32-0"></span>**8.3.3 Dio\_ReadPort**

**[SWS\_Dio\_00135]** ⌈

*Service ID[hex]:* 0x02

*Parameters (out):* None

<span id="page-32-1"></span>**8.3.4 Dio\_WritePort**

**[SWS\_Dio\_00136]** ⌈

*Service ID[hex]:* 0x03

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

*Service name:* Dio\_WritePort

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* void Dio\_WritePort(

None

*Description:* Service to set a value of the port.

)

*Parameters (inout):*

⌋ ()

*Service name:* Dio\_ReadPort

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

)

None

channels of that port. ⌋ (SRS\_Dio\_12006)

bits corresponding to undefined port pins to 0.

*Syntax:* Dio\_PortLevelType Dio\_ReadPort(

*Parameters (in):* PortId ID of DIO Port

*Description:* Returns the level of all channels of that port.

Dio\_PortType PortId

*Return value:* Dio\_PortLevelType Level of all channels of that port

Furthermore, the requirements [SWS\\_Dio\\_00005,](#page-21-4) [SWS\\_Dio\\_00118](#page-25-3) and

[SWS\\_Dio\\_00026](#page-23-8) are applicable to the Dio\_ReadPort function. ⌋ ()

Dio\_PortType PortId, Dio\_PortLevelType Level

Level Value to be written

*Parameters (in):* PortId ID of DIO Port

**[SWS\_Dio\_00031]** ⌈The Dio\_ReadPort function shall return the level of all

**[SWS\_Dio\_00104]** ⌈When reading a port which is smaller than the Dio\_PortType using the Dio\_ReadPort function (see [\[SWS\\_Dio\\_00103\]](#page-28-4)), the function shall set the

34 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

**[SWS\_Dio\_00034]** ⌈The Dio\_WritePort function shall set the specified value for

**[SWS\_Dio\_00035]** ⌈When the Dio\_WritePort function is called, DIO Channels

**[SWS\_Dio\_00105]** ⌈When writing a port which is smaller than the Dio\_PortType using the Dio\_WritePort function (see [\[SWS\\_Dio\\_00103\]](#page-28-4)), the function shall

**[SWS\_Dio\_00108]** ⌈The Dio\_WritePort function shall have no effect on channels

that are configured as input shall remain unchanged.⌋ (SRS\_Dio\_12003)

Furthermore, the requirements [SWS\\_Dio\\_00005,](#page-21-4) [SWS\\_Dio\\_00119](#page-24-3) and [SWS\\_Dio\\_00026](#page-23-8) are applicable to the Dio\_WritePort function. ⌋ ()

within this port which are configured as input channels.

the specified port. ⌋ (SRS\_Dio\_12003)

ignore the MSB. ⌋ ()

35 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

Level Value to be written

*Description:* Service to set a subset of the adjoining bits of a port to a specified level.

<span id="page-34-0"></span>**8.3.5 Dio\_ReadChannelGroup**

*Service name:* Dio\_ReadChannelGroup

)

None

the channel group. ⌋ (SRS\_Dio\_12007)

<span id="page-34-1"></span>**8.3.6 Dio\_WriteChannelGroup**

*Service name:* Dio\_WriteChannelGroup

)

None

*Syntax:* void Dio\_WriteChannelGroup(

**[SWS\_Dio\_00138]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Syntax:* Dio\_PortLevelType Dio\_ReadChannelGroup(

*Parameters (in):* ChannelGroupIdPtr Pointer to ChannelGroup

*Description:* This Service reads a subset of the adjoining bits of a port.

the adjoining bits of a port (channel group). ⌋ (SRS\_Dio\_12007)

that the values read by the function are aligned to the LSB.

Furthermore, the requirements [SWS\\_Dio\\_00005,](#page-21-4) [SWS\\_Dio\\_00056,](#page-22-0)

applicable to the Dio\_ReadChannelGroup function. ⌋ (SRS\_Dio\_12007)

Dio\_PortLevelType Level

*Parameters (in):* ChannelGroupIdPtr Pointer to ChannelGroup

*Return value:* Dio\_PortLevelType Level of a subset of the adjoining bits of a port

**[SWS\_Dio\_00037]** ⌈The Dio\_ReadChannelGroup function shall read a subset of

**[SWS\_Dio\_00092]** ⌈The Dio\_ReadChannelGroup function shall do the masking of

**[SWS\_Dio\_00093]** ⌈The Dio\_ReadChannelGroup function shall do the shifting so

[SWS\\_Dio\\_00083,](#page-26-3) [SWS\\_Dio\\_00084,](#page-26-4) [SWS\\_Dio\\_00118](#page-25-3) and [SWS\\_Dio\\_00026](#page-23-8) are

const Dio\_ChannelGroupType\* ChannelGroupIdPtr,

const Dio\_ChannelGroupType\* ChannelGroupIdPtr

**[SWS\_Dio\_00137]** ⌈

*Service ID[hex]:* 0x04

*Parameters (out):* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

36 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

Dio\_ChannelType ChannelId

**[SWS\_Dio\_00039]** ⌈The Dio\_WriteChannelGroup function shall set a subset of the adjoining bits of a port (channel group) to a specified level. ⌋ (SRS\_Dio\_12004)

**[SWS\_Dio\_00040]** ⌈The Dio\_WriteChannelGroup shall not change the remaining channels of the port and channels which are configured as input. ⌋ (SRS\_Dio\_12004)

**[SWS\_Dio\_00090]** ⌈The Dio\_WriteChannelGroup function shall do the masking

**[SWS\_Dio\_00091]** ⌈The function Dio\_WriteChannelGroup shall do the shifting

Std\_VersionInfoType\* VersionInfo

*Parameters (out):* VersionInfo Pointer to where to store the version information of this module.

**[SWS\_Dio\_00189]** ⌈If DET is enabled for the DIO Driver module, the function Dio\_GetVersionInfo shall raise DIO\_E\_PARAM\_POINTER, if the argument is NULL

so that the values written by the function are aligned to the LSB.

[SWS\\_Dio\\_00119](#page-24-3) and [SWS\\_Dio\\_00026](#page-23-8) are applicable for the

*Description:* Service to get the version information of this module.

Dio\_WriteChannelGroup function.⌋ (SRS\_Dio\_12004)

Furthermore, the requirements [SWS\\_Dio\\_00005,](#page-21-4) [SWS\\_Dio\\_00056,](#page-22-0)

of the channel group.⌋ (SRS\_Dio\_12004)

<span id="page-35-0"></span>**8.3.7 Dio\_GetVersionInfo**

*Service name:* Dio\_GetVersionInfo

)

None

pointer and return without any action.

*Syntax:* void Dio\_GetVersionInfo(

**[SWS\_Dio\_00139]** ⌈

*Service ID[hex]:* 0x12

*Return value:* None

⌋ (SRS\_BSW\_00411)

See also Chapter [10.](#page-42-0) ⌋ ()

<span id="page-35-1"></span>**8.3.8 Dio\_FlipChannel**

*Service name:* Dio\_FlipChannel

*Syntax:* Dio\_LevelType Dio\_FlipChannel(

**[SWS\_Dio\_00190]** ⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

37 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

)

None

*Parameters (in):* ChannelId ID of DIO channel

Dio\_LevelType STD\_HIGH: The physical level of the corresponding Pin is

STD\_LOW: The physical level of the corresponding Pin is

STD\_HIGH.

STD\_LOW.

the level of the channel after flip.

*Description:* Service to flip (change from 1 to 0 or from 0 to 1) the level of a channel and return

*Service ID[hex]:* 0x11

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

38 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

This chapter lists all functions the Dio module requires from other modules.

**[SWS\_Dio\_00191]** ⌈If the specified channel is configured as an output channel, the Dio\_FlipChannel function shall read level of the channel (requirements [\[SWS\\_Dio\\_00083\]](#page-26-3) & [\[SWS\\_Dio\\_00084\]](#page-26-4) are applicable) and invert it, then write the inverted level to the channel. The return value shall be the inverted level of the

**[SWS\_Dio\_00192]** ⌈If the specified channel is configured as an input channel, the

**[SWS\_Dio\_00193]** ⌈If the specified channel is configured as an input channel, the Dio\_FlipChannel function shall have no influence on the result of the next Read-

Furthermore, the requirements [SWS\\_Dio\\_00005,](#page-21-4) [SWS\\_Dio\\_00119](#page-24-3) and

The Dio module does not provide any callback notifications. Callbacks related to the functionality of the Dio module are implemented in another module (ICU Driver

This chapter lists all functions called directly by the Basic Software Module

Dio\_FlipChannel function shall have no influence on the physical output.

The return value shall be the level of the specified channel. ⌋ ()

[SWS\\_Dio\\_00026](#page-23-8) are applicable to the Dio\_FlipChannel function.

This chapter lists all functions provided by the Dio module to lower layers.

specified channel. ⌋ ()

See also Chapter [10.](#page-42-0) ⌋ ()

and/or complex drivers).

Scheduler.

None

<span id="page-37-1"></span>**8.5 Scheduled functions**

<span id="page-37-2"></span>**8.6 Expected Interfaces**

<span id="page-37-3"></span>**8.6.1 Mandatory Interfaces**

The Dio module has no scheduled functions.

<span id="page-37-0"></span>**8.4 Call-back notifications**

Service.

39 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

This chapter defines all interfaces which are required to fulfill an optional functionality

<span id="page-38-0"></span>**8.6.2 Optional Interfaces**

*API function Description*

Det\_ReportError Service to report development errors.

of the module.

⌋ ()

**[SWS\_Dio\_00140]** ⌈

> «Peripheral» Dio Hardware

40 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

**Figure 5: Read Service Sequence Chart (normal operation mode)**

The diagrams below show the sequences when calling the Dio\_ReadChannel() and Dio\_WriteChannel() service. They show normal operation mode and development mode with error condition. For development mode with no error the diagrams for normal operation mode are valid. Since all other services which are defined in chapter [8.3](#page-30-2) have exactly the same synchronous behavior concerning,

Dio

Request()

Level()

there are intentionally no further sequence diagrams in this document.

User «module»

Dio\_ReadChannel(Dio\_LevelType, Dio\_ChannelType)

Dio\_ReadChannel=STD\_HIGH or STD\_LOW()

<span id="page-39-0"></span>**9 Sequence diagrams**

Status: proposed (as per SWS Dio 2.0.3)

- Normal Operation Mode / No Error - Normal Operation Mode / Error Occured - Development Error / No Error

Description: Diagram valid for:

<span id="page-39-1"></span>**9.1 Read a value from a digital I/O - 1**

> «Peripheral» Dio Hardware

«Peripheral» Dio Hardware

Dio

41 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

**Figure 7: Write Service Sequence Chart (normal operation mode)**

<span id="page-40-0"></span>**9.2 Read a value from a digital I/O - 2**

«module» Det

Description: Diagram valid for:

Status: proposed (as per SWS Dio 2.0.3)

- Development Error / Error Occured

Status: proposed (as per SWS Dio 2.0.3)

- Normal Operation Mode / No Error - Normal Operation Mode / Error Occured - Development Error / No Error

Description: Diagram valid for:

<span id="page-40-1"></span>**9.3 Write a value to a digital I/O - 1**

Dio\_LevelType)

Dio\_WriteChannel(Dio\_ChannelType,

User «module»

Dio\_WriteChannel()

User «module»

Dio\_ReadChannel(Dio\_ChannelType) :Dio\_LevelType

Dio\_ReadChannel=STD\_LOW()

**Figure 6: Read Service Sequence Chart (development error mode)**

Dio

Level()

Det\_ReportError(Std\_ReturnType, uint16, uint8, uint8, uint8)

Det\_ReportError()

> «Peripheral» Dio Hardware

Dio

User «module»

Dio\_WriteChannel()

Dio\_WriteChannel(Dio\_ChannelType,

Dio\_LevelType)

**Figure 8: Write Service Sequence Chart (development error mode)**

Det\_ReportError(Std\_ReturnType, uint16, uint8, uint8, uint8)

Det\_ReportError()

42 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-41-0"></span>**9.4 Write a value to a digital I/O - 2**

«module» Det

Description: Diagram valid for:

Status: proposed (as per SWS Dio 2.0.3)

- Development Error / Error Occured

43 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

true: detection and notification is enabled.

false: detection and notification is disabled.

*Description* Switches the development error detection and notification on or off.

<span id="page-42-0"></span>**10 Configuration specification**

<span id="page-42-2"></span>**10.1.1 Variants**

implementation:

<span id="page-42-3"></span>**10.1.2 Dio**

- VARIANT-PRE-COMPILE - VARIANT-LINK-TIME⌋ ()

*Module Name Dio*

*Post-Build Variant Support* false

*Included Containers* 

**10.1.3 DioGeneral**

*Configuration Parameters* 

*SWS Item* **ECUC\_Dio\_00154 :** 

*SWS Item* **ECUC\_Dio\_00141 :** 

*SWS Item* **ECUC\_Dio\_00142 :**  *Name* DioDevErrorDetect

*Container Name* DioGeneral

*Parent Container* DioGeneral

<span id="page-42-1"></span>**10.1 Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-21-0) and Chapter [8.](#page-28-0)

*Module Description* Configuration of the Dio (Digital IO) module.

*Container Name Multiplicity Scope / Dependency* 

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-PRE-COMPILE

*Description* General DIO module configuration parameters.

<span id="page-42-4"></span>DioGeneral 1 General DIO module configuration parameters.

This chapter defines configuration parameters and their clustering into containers.

The following chapters summarize all configuration parameters. The detailed

**[SWS\_Dio\_00129]** ⌈At least one of the following variants has to be supported by

DioConfig 1 This container contains the configuration parameters and sub

containers of the AUTOSAR DIO module.

44 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

Note that this container definition does not explicitly

Configuration of individual DIO ports, consisting of channels and possible

define a symbolic name parameter. Instead, the container's short name will be used in the Ecu Configuration Description to specify the symbolic name

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* DioGeneral

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Dio\_00143 :**  *Name* DioVersionInfoApi *Parent Container* DioGeneral

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

<span id="page-43-0"></span>**10.1.4 DioPort**

*Description* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Dio\_00144 :** 

*SWS Item* **ECUC\_Dio\_00145 :** 

*Container Name* DioPort

*Name* DioPortId *Parent Container* DioPort

*Configuration Parameters* 

*SWS Item* **ECUC\_Dio\_00153 :**  *Name* DioFlipChannelApi

*Type* EcucBooleanParamDef

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

channel groups.

of the port.

*Link time* -- *Post-build time* --

*Description* Adds / removes the service Dio\_FlipChannel() from the code.

*Link time* -- *Post-build time* --

*Description* Adds / removes the service Dio\_ GetVersionInfo() from the code.

*Link time* -- *Post-build time* --

45 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

*Description* Numeric identifier of the DIO port. Not all MCU ports may be used for DIO,

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

by a logical group.

*Description* Channel Id of the DIO channel. This value will be assigned to the symbolic

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

DioChannel 0..\* Configuration of an individual DIO channel.

DioPort container).

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

<span id="page-44-0"></span>**10.1.5 DioChannel**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

*Range* 0 .. 4294967295

*Scope / Dependency* scope: ECU

DioChannelGroup 0..\*

*SWS Item* **ECUC\_Dio\_00146 :** 

*SWS Item* **ECUC\_Dio\_00147 :** 

*Description* Configuration of an individual DIO channel.

names.

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* DioChannel

*Name* DioChannelId *Parent Container* DioChannel

*Range* 0 .. 4294967295

*Scope / Dependency* scope: ECU

thus there may be "gaps" in the list of all IDs. This value will be

assigned to the DIO port symbolic name (i.e. the SHORT-NAME of the

Definition and configuration of DIO channel groups. A channel group represents several adjoining DIO channels represented

define a symbolic name parameter. Instead, the container's short name will be used in the Ecu Configuration Description to

Note that this container definition does not explicitly

specify the symbolic name of the channel group.

Definition and configuration of DIO channel groups. A channel group represents several adjoining DIO channels represented by a logical group.

define a symbolic name parameter. Instead, the container's short name will be used in the Ecu Configuration Description to specify the symbolic name

structure (of type Dio\_ChannelGroupType). That data structure contains

This parameter contains the code fragment that has to be inserted in the API call of the calling module to get the address of the variable in memory

which holds the channel group information. Example values are

The channels shall consist of adjoining bits in the same port.

*Link time* X VARIANT-LINK-TIME

from the LSB. This value can be derived from DioPortMask.

Note that this container definition does not explicitly

*Description* The DIO channel group is identified in DIO API by a pointer to a data

"&MyDioGroup1" or "&MyDioGroupArray[0]"

*Type* EcucStringParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Description* This shall be the mask which defines the positions of the channel

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* The position of the Channel Group on the port, counted

The data type depends on the port width.

the channel group information.

of the channel group.

*Value Configuration Class Pre-compile time* X All Variants

group.

46 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-45-0"></span>**10.1.6 DioChannelGroup**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Name* DioPortMask *Parent Container* DioChannelGroup

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* DioPortOffset *Parent Container* DioChannelGroup

*SWS Item* **ECUC\_Dio\_00151 :** 

*SWS Item* **ECUC\_Dio\_00150 :** 

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Description* 

*SWS Item* **ECUC\_Dio\_00148 :**  *Container Name* DioChannelGroup

*SWS Item* **ECUC\_Dio\_00149 :** 

*Parent Container* DioChannelGroup

*Name* DioChannelGroupIdentification

calculationFormula = Position of the first bit of DioPortMask which is set to

Configuration of individual DIO ports, consisting of channels

define a symbolic name parameter. Instead, the container's short name will be used in the Ecu Configuration Description to

Note that this container definition does not explicitly

'1' counted from LSB

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

the AUTOSAR DIO module.

*Link time* X VARIANT-LINK-TIME

*Description* This container contains the configuration parameters and sub containers of

and possible channel groups.

specify the symbolic name of the port.

*Multiplicity* 1

<span id="page-46-0"></span>*No Included Containers* 

**10.1.7 DioConfig**

*Configuration Parameters* 

*Included Containers* 

*Range* 0 .. 31 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Dio\_00152 :** 

*Container Name Multiplicity Scope / Dependency* 

*Container Name* DioConfig

DioPort 1..\*

*Type* EcucIntegerParamDef

47 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

48 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-47-0"></span>**10.2Published Information**

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

49 of 49 Document ID 020: AUTOSAR\_SWS\_DIODriver - AUTOSAR confidential -

<span id="page-48-0"></span>**11 Not applicable requirements**

SRS\_SPAL\_12265, SRS\_SPAL\_12267)

**[SWS\_Dio\_00195]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00101, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00172, SRS\_BSW\_00304, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00314, SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00333, SRS\_BSW\_00334, SRS\_BSW\_00335, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00347, SRS\_BSW\_00357, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00369, SRS\_BSW\_00371, SRS\_BSW\_00373, SRS\_BSW\_00375, SRS\_BSW\_00377, SRS\_BSW\_00378, SRS\_BSW\_00384, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00406, SRS\_BSW\_00413, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_SPAL\_00157, SRS\_SPAL\_12057, SRS\_SPAL\_12063, SRS\_SPAL\_12067, SRS\_SPAL\_12068, SRS\_SPAL\_12069, SRS\_SPAL\_12075, SRS\_SPAL\_12077, SRS\_SPAL\_12078, SRS\_SPAL\_12092, SRS\_SPAL\_12125, SRS\_SPAL\_12129, SRS\_SPAL\_12163, SRS\_SPAL\_12169,