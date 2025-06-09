Updated for new memory stack Removed return codes for Det

Removed definitions of NVM

of SWS\_Fee\_00100

Fixed inconsistency in the example

Removed FEE\_E\_INIT\_FAILED

Changed Document Status from

Fixed typo in sequence diagram

Introduction of runtime errors

Updated tracing information

MEMIF\_BUSY\_INTERNAL

Range of main function adapted

 Added diagrams in chapter 10 Added limitation about parallel

access to Flash Driver

Final to published

Adjusted references

Behaviour during

reworked

1 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

**Document Change History**

errors

EEPROM Emulation

functions

**Date Release Changed by Change Description**

**Document Title** Specification of Flash

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2021-11-25 R21-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 286

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

FEE\_BUSY\_INTERNAL reworked

Job result clarified if requested block

Requirement for blank checking

 Requirements linked to features, general and module specific

Timing requirement removed from

"const" qualifier added to prototype

module's main function

of function Fee\_Write

 New configuration parameter FeeMainFunctionPeriod

Removed chapter(s) on change

Reworked according to the new

FeeMaximumBlockingTime

DET errors added / removed

Module short name changed

operations detailed

Configuration parameter FeeIndex

Handling of internal management

Consistency checking reformulated

Scope attribute in tables in chapter

 Error classification reworked Debugging support marked as

Behaviour during

can't be found

requirements

Editorial changes

Editorial changes

documentation

10 added

deprecated

deprecated

SWS\_BSWGeneral

Published parameter

obsolete

added

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Administration

Administration

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

Inter-module checks clarified

 Sequence diagram for Fee\_Cancel replaced for generated one Naming in [ECUC\\_Fee\\_00150](#page-60-0)

NVM\_DATASET\_SELECTION\_BIT

Sequence diagram for Fee\_Init

Inter module checks detailed

 NvM\_Cbk.h added to file include structure (SWS\_Fee\_00002) Ranges for FeeBlockNumber (ECUC\_Fee\_00150) and

 Initialization might not be finished within Fee\_Init, state machine

Handling of internal management

 Configuration variants clarified Job result handling re-formulated Range of configuration parameters

FeeBlockSize (ECUC\_Fee\_00148)

(SWS\_Fee\_00013)

adapted accordingly (SWS\_Fee\_00120, [SWS\\_Fee\\_00168,](#page-30-0) [SWS\\_Fee\\_00169\)](#page-46-0)

operations refined [\(SWS\\_Fee\\_00170](#page-31-0) .. SWS\_Fee\_00182 e.a.)

Legal disclaimer revised

Legal disclaimer revised

restricted

adjusted

Handling of internal management

(SWS\_Fee\_00013)

corrected to

extended

operations refined [\(SWS\\_Fee\\_00022,](#page-32-0) [SWS\\_Fee\\_00025,](#page-34-0) SWS\_Fee\_00173, [SWS\\_Fee\\_00174,](#page-35-0) SWS\_Fee\_00183)

S

**Document Change History**

**Date Release Changed by Change Description**

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

Administration

Administration

3 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

Small reformulations resulting from

 Tables in chapters 8 and 10 generated from UML model Document meta information

Small layout adaptations made

File include structure updated

Range of FEE block numbers

 Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

API of initialization function adapted

Various API descriptions enhanced

table generation

extended

adapted

Initial release

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

4 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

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

5 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

8.4.2 [Fee\\_JobErrorNotification.......................................................................46](#page-45-0) 8.5 Scheduled functions [.....................................................................................47](#page-46-1) 8.5.1 [Fee\\_MainFunction.................................................................................47](#page-46-2) 8.6 Expected Interfaces [......................................................................................48](#page-47-0) 8.6.1 [Mandatory Interfaces.............................................................................48](#page-47-1) 8.6.2 Optional Interfaces [................................................................................49](#page-48-0) 8.6.3 Configurable interfaces [.........................................................................49](#page-48-1)

9 Sequence diagrams [.............................................................................................51](#page-50-0)

10 Configuration specification [...............................................................................56](#page-55-0)

11 Not applicable requirements [............................................................................65](#page-64-0)

[Figure 1: Module overview of memory hardware abstraction layer..............................8](#page-7-1) Figure 2: Virtual vs. physical memory layout [..............................................................24](#page-23-1) Figure 3: Block number and dataset index [.................................................................26](#page-25-1) [Figure 4: Sequence diagram of Fee\\_Init.....................................................................51](#page-50-2) [Figure 5: Sequence diagram of Fee\\_Write.................................................................52](#page-51-1) [Figure 6: Sequence diagram of Fee\\_Cancel](#page-54-0) ..............................................................55 [Figure 7: Overview of configuration parameters of Fee](#page-56-1) .............................................57 [Figure 8: Overview of configuration parameters of FeeBlockConfiguration...............63](#page-62-0)

**List of Figures**

10.1 [Containers and configuration parameters](#page-55-1) ....................................................56 10.1.1 [Fee.........................................................................................................56](#page-55-2) 10.1.2 [FeeGeneral............................................................................................57](#page-56-0) 10.1.3 FeeBlockConfiguration [..........................................................................61](#page-60-1) 10.2 [Published Information...................................................................................64](#page-63-0) 10.2.1 FeePublishedInformation [......................................................................64](#page-63-1)

9.1 Fee\_Init [.........................................................................................................51](#page-50-1) 9.2 Fee\_Write [.....................................................................................................52](#page-51-0) 9.3 [Fee\\_Cancel...................................................................................................53](#page-52-0)

7 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

«module» E a

«use»

«use»

«use»

«Peripheral» EEPROM

«use»

«module» Mem\_Eep

<span id="page-7-0"></span>**1 Introduction and functional overview**

«module» Fee

«use»

«Peripheral» Flash Memory

«use»

«module» Mem\_Fls

<span id="page-7-1"></span>EEPROM Emulation Module.

MemHwA

MemAcc

Mem

Hardware

MemServices

This specification describes the functionality, API and configuration of the Flash

«module» MemIf

«use»

«module» MemAcc

«use»

«use»

«module» NvM

8 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

**Figure 1: Module overview of memory stack**

The Flash EEPROM Emulation (FEE) shall abstract from the device specific addressing scheme and segmentation and provide the upper layers with a virtual addressing scheme and segmentation as well as a "virtually" unlimited number of

erase cycles.

9 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

<span id="page-9-0"></span>**2 Acronyms and abbreviations**

*Description:*

logical address area.

NVRAM Non-volatile RAM (Random Access Memory) NVRAM block Management unit as seen by the NVRAM Manager

software (e.g. door module).

reliability of data storage.

more virtual pages.

address calculation.

EA EEPROM Abstraction

FEE Flash EEPROM Emulation

MemIf Memory Abstraction Interface

Mem Memory Driver MemAcc Memory Access

NvM NVRAM Manager

size.

*Abbreviation / Acronym:*

Physical address

Acronyms and abbreviations which have a local scope and therefore are not

Typically multiple physical memory sectors are combined to one

(Logical) block Smallest writable / erasable unit as seen by the modules user. Consists of one or

Virtual page May consist of one or several physical pages to ease handling of logical blocks and

Internal residue Unused space at the end of the last virtual page if the configured block size isn't an

EEPROM driver and device) that is used to access a logical block. Dataset Concept of the NVRAM manager: A user addressable array of blocks of the same

Redundant copy Concept of the NVRAM manager: Storing the same information twice to enhance

Address information in device specific format (depending on the underlying

E.g. could be used to provide different configuration settings for the CAN driver (CAN IDs, filter settings, …) to an ECU which has otherwise identical application

integer multiple of the virtual page size (see Figure 3)). Virtual address Consisting of 16 bit block number and 16 bit offset inside the logical block.

contained in the AUTOSAR glossary must appear in a local glossary.

EEPROM Electrically Erasable and Programmable ROM (Read Only Memory)

LSB Least significant bit / byte (depending on context). Here, "bit" is meant.

MSB Most significant bit / byte (depending on context). Here, "bit" is meant.

Address Area Contiguous memory area in the logical address space

10 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

<span id="page-10-0"></span>**3 Related documentation**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

[4] General Requirements on SPAL AUTOSAR\_SRS\_SPALGeneral.pdf

[6] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer.pdf

[7] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

<span id="page-10-2"></span>AUTOSAR\_SWS\_BSWGeneral.pdf

**3.2 Related standards and norms**

AUTOSAR\_SWS\_NVRAMManager.doc

[12] Specification of EEPROM Abstraction AUTOSAR\_SWS\_EEPROMAbstraction.pdf

[13] Specification of Memory Access AUTOSAR\_SWS\_MemoryAccess.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture..pdf

[3] General Requirements on Basic Software Modules

[5] Requirements on Memory Hardware Abstraction Layer

AUTOSAR\_SRS\_MemoryHWAbstractionLayer.doc

[8] Basic Software Module Description Template

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-10-3"></span>[9] General Specification of Basic Software Modules

[10] AUTOSAR Specification of NVRAM Manager

[11] Specification of Memory Abstraction Interface AUTOSAR\_SWS\_MemoryAbstractionInterface.pdf

<span id="page-10-1"></span>**3.1 Input documents** 

11 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

<span id="page-11-0"></span>[14] Specification of Memory Driver AUTOSAR\_SWS\_MemoryDriver.pdf

**3.3 Related specification**

12 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

AUTOSAR provides a General Specification on Basic Software modules [\[9\]](#page-10-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

BSW General), which is also valid for Flash EEPROM Emulation.

required specification for Flash EEPROM Emulation.

<span id="page-12-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

<span id="page-12-1"></span>**4.1 Limitations**

<span id="page-12-2"></span>No limitations.

No restrictions.

13 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

<span id="page-13-0"></span>**5 Dependencies to other modules**

configuration of the NVRAM manager.

This module depends on the capabilities of the underlying flash driver as well as the

14 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

SWS\_Fee\_00026, SWS\_Fee\_00035, SWS\_Fee\_00057, SWS\_Fee\_00073, SWS\_Fee\_00074, SWS\_Fee\_00075, SWS\_Fee\_00091, SWS\_Fee\_00097, SWS\_Fee\_00128, SWS\_Fee\_00129, SWS\_Fee\_00133, SWS\_Fee\_00144, SWS\_Fee\_00145, SWS\_Fee\_00146, SWS\_Fee\_00155, SWS\_Fee\_00156, SWS\_Fee\_00158, SWS\_Fee\_00162, SWS\_Fee\_00163, SWS\_Fee\_00164, SWS\_Fee\_00172, SWS\_Fee\_00174

SWS\_Fee\_00052, SWS\_Fee\_00054, SWS\_Fee\_00055, SWS\_Fee\_00056, SWS\_Fee\_00095, SWS\_Fee\_00096, SWS\_Fee\_00142, SWS\_Fee\_00143,

SWS\_Fee\_00191, SWS\_Fee\_00193

SWS\_Fee\_00194

SWS\_Fee\_00187

SWS\_Fee\_00086

SWS\_Fee\_00190

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

<span id="page-14-0"></span>**6 Requirements traceability**

RS\_BRF\_01048 AUTOSAR module design

RS\_BRF\_01064 AUTOSAR BSW shall

RS\_BRF\_01076 AUTOSAR basic software

RS\_BRF\_01448 AUTOSAR services shall

RS\_BRF\_01480 AUTOSAR shall support

RS\_BRF\_01812 AUTOSAR non-volatile

SRS\_BSW\_00005 Modules of the µC

SRS\_BSW\_00006 The source code of

SRS\_BSW\_00007 All Basic SW Modules

modes

environment

layer modules

management

**Requirement Description Satisfied by**

shall support modules to cooperate in a multitasking

provide callback functions in order to access upper

shall perform module local error recovery to the extent possible

support mode and state

software component local modes, ECU global modes, and system wide

memory functionality shall support the prioritization and asynchronous execution of jobs

Abstraction Layer (MCAL) may not have hard coded horizontal interfaces

software modules above the µC Abstraction Layer (MCAL) shall not be processor and compiler

written in C language shall conform to the MISRA C

dependent.

2012 Standard.

SRS\_BSW\_00009 All Basic SW Modules SWS\_Fee\_00999

15 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

SWS\_Fee\_00085, SWS\_Fee\_00168,

SWS\_Fee\_00999

SWS\_Fee\_00169

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

shall be documented according to a common

of all Basic SW Modules shall be documented for a defined configuration for all supported platforms.

Module shall be able to initialize variables and hardware in a separate initialization function

AUTOSAR Basic SW module shall be readable

Software shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

interrupt service routines shall be done by the Operating System, complex drivers or

tested by a function defined in a common API

Components shall provide information about their dependency from faults, signal qualities, driver

Basic-SW component that is not required in the ECU shall be configurable at pre-compile-time

that is built inside the Basic Software Modules shall be compatible with the strategy used in the

Software Modules shall be

in the Basis-SW

for human beings

standard.

SRS\_BSW\_00010 The memory consumption

SRS\_BSW\_00101 The Basic Software

SRS\_BSW\_00160 Configuration files of

SRS\_BSW\_00161 The AUTOSAR Basic

SRS\_BSW\_00164 The Implementation of

SRS\_BSW\_00168 SW components shall be

SRS\_BSW\_00170 The AUTOSAR SW

modules

demands

SRS\_BSW\_00171 Optional functionality of a

SRS\_BSW\_00172 The scheduling strategy

SRS\_BSW\_00300 All AUTOSAR Basic

system

identified by an unambiguous name

16 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00010

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00068, SWS\_Fee\_00134, SWS\_Fee\_00135, SWS\_Fee\_00136, SWS\_Fee\_00137, SWS\_Fee\_00138, SWS\_Fee\_00139, SWS\_Fee\_00140, SWS\_Fee\_00141, SWS\_Fee\_00147,

SRS\_BSW\_00302 All AUTOSAR Basic

SRS\_BSW\_00304 All AUTOSAR Basic

Software Modules shall only export information needed by other modules

Software Modules shall use only AUTOSAR data types instead of native C

Modules shall be compiler and platform independent

Modules shall not define global data in their header files, but in the C file

Software Modules shall indicate all global data with read-only purposes by explicitly assigning the

shall separate the interrupt frame definition from the

AUTOSAR Basic Software

Software Modules shall check passed API parameters for validity

Software Modules shall avoid the duplication of

macros instead of functions where source code is used and runtime

SRS\_BSW\_00331 All Basic Software SWS\_Fee\_00010

const keyword

service routine

Modules shall be enumerated according

specific rules

convention

code

is critical

SRS\_BSW\_00330 It shall be allowed to use

reentrant

data types

convention

SRS\_BSW\_00306 AUTOSAR Basic Software

SRS\_BSW\_00307 Global variables naming

SRS\_BSW\_00308 AUTOSAR Basic Software

SRS\_BSW\_00309 All AUTOSAR Basic

SRS\_BSW\_00312 Shared code shall be

SRS\_BSW\_00314 All internal driver modules

SRS\_BSW\_00321 The version numbers of

SRS\_BSW\_00323 All AUTOSAR Basic

SRS\_BSW\_00327 Error values naming

SRS\_BSW\_00328 All AUTOSAR Basic

17 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00010

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

Modules shall strictly separate error and status

it shall be specified if it is called from interrupt context or not

Modules shall provide an XML file that contains the

information

meta data

able to shutdown

development errors

relevant error status

informations

support link-time configuration

shall contains all needed

create an AUTOSAR ECU out of modules provided as source code and modules provided as object code, even mixed

different instances of BSW drivers shall be in place

types and constants shall be placed and organized in a standard type header

of target and compiler specific scope shall be placed and organized in a

Software Modules callback functions shall avoid return types other than void if

Modules callback functions

are allowed to have

SRS\_BSW\_00361 All mappings of not SWS\_Fee\_00999

single type header

possible

parameters

SRS\_BSW\_00360 AUTOSAR Basic Software

SRS\_BSW\_00333 For each callback function

SRS\_BSW\_00336 Basic SW module shall be

SRS\_BSW\_00339 Reporting of production

SRS\_BSW\_00341 Module documentation

SRS\_BSW\_00342 It shall be possible to

SRS\_BSW\_00344 BSW Modules shall

SRS\_BSW\_00347 A Naming seperation of

SRS\_BSW\_00348 All AUTOSAR standard

file

SRS\_BSW\_00353 All integer type definitions

SRS\_BSW\_00359 All AUTOSAR Basic

SRS\_BSW\_00334 All Basic Software

SRS\_BSW\_00337 Classification of

18 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00010

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00010, SWS\_Fee\_00034, SWS\_Fee\_00090, SWS\_Fee\_00121, SWS\_Fee\_00122, SWS\_Fee\_00123, SWS\_Fee\_00124, SWS\_Fee\_00125,

SWS\_Fee\_00104, SWS\_Fee\_00105

SWS\_Fee\_00016, SWS\_Fee\_00084

standardized keywords of compiler specific scope shall be placed and organized in a compiler specific type and keyword

shall report wake-up

being stored in memory shall be placed into separate c-files

Module specifications shall specify at least in the description which other modules they require

configuration for detecting

is achieved on object code basis in the stage after compiling and before

located in a separate segment and shall be loaded after the code

selected from multiple sets of parameters after code has been loaded and

instances of configuration parameters shall be

denoting if a BSW module is initialized shall be initialized with value 0

header

reasons

boolean type

SRS\_BSW\_00375 Basic Software Modules

SRS\_BSW\_00378 AUTOSAR shall provide a

SRS\_BSW\_00380 Configuration parameters

SRS\_BSW\_00386 The BSW shall specify the

SRS\_BSW\_00392 Parameters shall have a type

SRS\_BSW\_00398 The link-time configuration

SRS\_BSW\_00399 Parameter-sets shall be

SRS\_BSW\_00400 Parameter shall be

SRS\_BSW\_00404 BSW Modules shall

SRS\_BSW\_00405 BSW Modules shall

SRS\_BSW\_00406 A static status variable

linking

started

available

support post-build configuration

support multiple configuration sets

SRS\_BSW\_00401 Documentation of multiple

an error

SRS\_BSW\_00384 The Basic Software

19 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

SWS\_Fee\_00126, SWS\_Fee\_00127

SWS\_Fee\_00093

SWS\_Fee\_00188

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00999

before any APIs of the BSW module is called

provide a function to read out the version information of a dedicated module

pointer to a configuration structure as single

provided exclusively for one module shall be separated into a dedicated

to be initialized shall be

of the SW-C shall report error events only after the DEM is fully operational.

status information is done

AUTOSAR interfaces shall be describable with the means of the SW-C

processing functions shall not be allowed to enter a

description template shall provide means to model the defined trigger conditions of schedulable

ensure data consistency of data which is shared between BSW modules

defined and documented in the BSW module description template

if its main processing function(s) has to be executed in a specific

implementation

parameter

header file

configurable

within the DEM

Template

wait state

objects

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00414 Init functions shall have a

SRS\_BSW\_00416 The sequence of modules

SRS\_BSW\_00417 Software which is not part

SRS\_BSW\_00422 Pre-de-bouncing of error

SRS\_BSW\_00423 BSW modules with

SRS\_BSW\_00424 BSW module main

SRS\_BSW\_00425 The BSW module

SRS\_BSW\_00426 BSW Modules shall

SRS\_BSW\_00427 ISR functions shall be

SRS\_BSW\_00428 A BSW module shall state

SRS\_BSW\_00415 Interfaces which are

20 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

SWS\_Fee\_00005, SWS\_Fee\_00071,

SWS\_Fee\_00102, SWS\_Fee\_00103

SWS\_Fee\_00007, SWS\_Fee\_00036, SWS\_Fee\_00066, SWS\_Fee\_00100

SWS\_Fee\_00025, SWS\_Fee\_00026,

SWS\_Fee\_00009, SWS\_Fee\_00067

SWS\_Fee\_00999

SWS\_Fee\_00999

SWS\_Fee\_00076

SWS\_Fee\_00076

SWS\_Fee\_00024

SWS\_Fee\_00021

SWS\_Fee\_00088

order or sequence SRS\_BSW\_00429 Access to OS is restricted SWS\_Fee\_00999

> separate main processing functions for read/receive and write/transmit data

are only allowed to be called from task bodies provided by the BSW

SRS\_BSW\_00432 Modules should have

path

Scheduler

blocks

shall allow the configuration of the alignment of the start and end addresses of logical

shall allow the

each logical block

configuration of a required number of write cycles for

shall provide upper layer modules with a virtual 32bit address space

length for reading a block shall not be limited to a certain alignment

shall provide a conversion between the logical linear addresses and the physical memory addresses

shall provide a write service that operates only on complete configured

shall not be delayed by internal management operations nor by erasing the memory area to be

logical blocks

block erase or write operation shall always be aligned to the virtual 64K

boundary

SRS\_BSW\_00433 Main processing functions

SRS\_MemHwAb\_14001 The FEE and EA modules

SRS\_MemHwAb\_14002 The FEE and EA modules

SRS\_MemHwAb\_14005 The FEE and EA modules

SRS\_MemHwAb\_14006 The start address for a

SRS\_MemHwAb\_14007 The start address and

SRS\_MemHwAb\_14009 The FEE and EA modules

SRS\_MemHwAb\_14010 The FEE and EA modules

SRS\_MemHwAb\_14013 Writing of immediate data

21 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

SRS\_MemHwAb\_14012 Spreading of write access SWS\_Fee\_00102, SWS\_Fee\_00103

SWS\_Fee\_00023, SWS\_Fee\_00049, SWS\_Fee\_00153, SWS\_Fee\_00154,

SWS\_Fee\_00159

SWS\_Fee\_00023

SWS\_Fee\_00023

SWS\_Fee\_00999

SWS\_Fee\_00170

SWS\_Fee\_00006

SWS\_Fee\_00184

SWS\_Fee\_00037, SWS\_Fee\_00075, SWS\_Fee\_00092, SWS\_Fee\_00160, SWS\_Fee\_00165, SWS\_Fee\_00192

SWS\_Fee\_00022, SWS\_Fee\_00087

SWS\_Fee\_00080, SWS\_Fee\_00081, SWS\_Fee\_00089, SWS\_Fee\_00157,

SWS\_Fee\_00094, SWS\_Fee\_00166

written to

operations

inconsistencies

shall not return

shall detect possible data inconsistencies due to aborted / interrupted write

shall report possible data

inconsistent data to the

extend the functional scope of an EEPROM

extend the functional scope of an internal flash

0x0000 and 0xFFFF shall

shall provide a service to invalidate a logical block

shall provide a service that allows canceling an ongoing asynchronous

shall provide an erase service that operates only on complete logical blocks containing immediate data

shall provide a read service that allows reading all or part of a logical block

SRS\_MemHwAb\_14014 The FEE and EA modules

SRS\_MemHwAb\_14015 The FEE and EA modules

SRS\_MemHwAb\_14016 The FEE and EA modules

SRS\_MemHwAb\_14017 The EA module shall

SRS\_MemHwAb\_14018 The FEE module shall

SRS\_MemHwAb\_14026 The block numbers

caller

driver

driver

SRS\_MemHwAb\_14028 The FEE and EA modules

SRS\_MemHwAb\_14029 The FEE and EA modules

SRS\_MemHwAb\_14031 The FEE and EA modules

SRS\_MemHwAb\_14032 The FEE and EA modules

operation

not be used

22 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

<span id="page-22-0"></span>**7 Functional specification**

<span id="page-22-2"></span>**7.1.1 Addressing scheme and segmentation**

The Flash EEPROM Emulation (FEE) module provides upper layers with a 32bit virtual linear address space and uniform segmentation scheme. This virtual 32bit

 a 16bit block number – allowing a (theoretical) number of 65536 logical blocks a 16bit block offset – allowing a (theoretical) block size of 64KByte per block

The 16bit block number represents a configurable (virtual) paging mechanism. The values for this address alignment can be derived from that of the underlying flash driver and device. This virtual paging shall be configurable via the parameter

**[SWS\_Fee\_00076]** ⌈ The configuration of the Fee module shall be such that the virtual page size (defined in FeeVirtualPageSize) is an integer multiple of the physical page size, i.e. it is not allowed to configure a smaller virtual page than the

*Note: This specification requirement allows the physical start address of a logical block to be calculated rather than making a lookup table necessary for the address* 

*The size of a virtual page is configured to be eight bytes, thus the address alignment is eight bytes. The logical block with block number 1 is placed at physical address x. The logical block with the block number 2 then would be placed at x+8, block number* 

**[SWS\_Fee\_00005]** ⌈ Each configured logical block shall take up an integer multiple of the configured virtual page size (see also Chapter [10.1](#page-55-1) configuration parameter

*The address alignment / virtual paging is configured to be eight bytes by setting the parameter FeeVirtualPageSize accordingly. The logical block number 1 is configured to have a size of 32 bytes (see*[Figure 2](#page-23-1)*). This logical block would use exactly 4 virtual pages. The next logical block thus would get the block number 5, since block numbers 2, 3 and 4 are "blocked" by the first logical block. This second block is configured to have a size of 100 bytes, taking up 13 virtual pages and* 

actual physical page size. ⌋(SRS\_MemHwAb\_14001, SRS\_MemHwAb\_14005)

<span id="page-22-1"></span>**7.1 General behavior**

addresses shall consist of

FeeVirtualPageSize.

*3 would be placed at x+16.*

FeeVirtualPageSize). ⌋(SRS\_MemHwAb\_14001)

*mapping.*

*Example:*

*Example:*

23 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

Physical address space Page size: 8 Bytes

100 Bytes

38 Bytes

32 Bytes

*leaving 4 bytes of the last page unused. The next available logical block number thus* 

Block 1

100 Bytes

32 Bytes

Virtual address space Page size: 64 KBytes

Block 2

38 Bytes

Block 3

contained within one another. ⌋(SRS\_MemHwAb\_14001)

<span id="page-23-0"></span>configurable for a logical block. ⌋(SRS\_MemHwAb\_14026)

for the underlying flash driver. ⌋(SRS\_MemHwAb\_14009)

**7.1.2 Address calculation**

*would be 17.*

16 Bit Block Number

16 Bit Block Offset

24 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

*Note: The exact address format needed by the underlying flash driver and therefore the mechanism how to derive the physical flash address from the given 16bit block* 

Note: Sizes not shown to scale

**Figure 2: Virtual vs. physical memory layout**

<span id="page-23-1"></span>**[SWS\_Fee\_00071]** ⌈ Logical blocks must not overlap each other and must not be

**[SWS\_Fee\_00006]** ⌈ The block numbers 0x0000 and 0xFFFF shall not be

**[SWS\_Fee\_00007]** ⌈ Depending on the implementation of the FEE module and the exact address format used, the functions of the FEE module shall combine the 16bit block number and 16bit address offset to derive the physical flash address needed

AUTOSAR CP R21-11

Block #1 with 32 byte uses 4 pages, no internal residue

Block #5 with 100 byte uses 13 pages, 4 byte internal residue

Block #17 with 38 byte uses 5 pages, 2 byte internal residue

*number and 16bit address offset depends on the flash device and the implementation* 

**[SWS\_Fee\_00100]** ⌈ Only those bits of the 16bit block number, that do not denote a specific dataset or redundant copy shall be used for address calculation.

*Note: Since this information is needed by the NVRAM manager, the number of bits to encode this can be configured for the NVRAM manager with the parameter* 

*Dataset information is configured to be encoded in the four LSB's of the 16bit block number (allowing for a maximum of 16 datasets per NVRAM block and a total of 4094 NVRAM blocks). An implementer decides to store all datasets of a NVRAM block directly adjacent and using the length of the block and a pointer to access each dataset. To calculate the start address of the block (the address of the first dataset) she/he uses only the 12 MSB's, to access a specific dataset she/he adds the size of the block multiplied by the dataset index (the four LSB's) to this start address (***[Figure](#page-25-1)** 

*of this module and shall therefore not be standardized.*

⌋(SRS\_MemHwAb\_14009)

*Example:* 

**[3](#page-25-1)***).*

*NVM\_DATASET\_SELECTION\_BITS.*

25 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

NVM\_DATASET\_SELECTION\_BITS configured to be four (bits), leaving twelve bit for the block

> "indexed" addressing

**Figure 3: Block number and dataset index**

**[SWS\_Fee\_00102]** ⌈ The configuration of the FEE module shall define the expected number of erase/write cycles for each logical block in the configuration parameter FeeNumberOfWriteCycles. ⌋(SRS\_MemHwAb\_14002, SRS\_MemHwAb\_14012)

**[SWS\_Fee\_00103]** ⌈ If the underlying flash device or device driver does not provide at least the configured number of erase/write cycles per physical memory cell, the FEE module shall provide mechanisms to spread the write access such that the physical device is not overstressed. This shall also apply to all management data used internally by the FEE module. ⌋(SRS\_MemHwAb\_14002,

number. Each NVRAM block thus can be

subdivided in up to 16 datasets.

Dataset index

Block number

Address conversion

<span id="page-25-1"></span><span id="page-25-0"></span>**7.1.3 Limitation of erase cycles**

SRS\_MemHwAb\_14012)

*Example:*

100 Bytes

Data set 2

Data set 3

Data set 1

Data set 0

26 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

*memory location is only erased for a maximum of the specified 100.000 cycles.*

*The logical block number 1 is configured for an expected 500.000 write cycles, the underlying flash device and device driver are only specified for 100.000 erase cycles. In this case, the FEE module has to provide (at least) five separate memory areas and alternate the access between those areas internally so that each physical* 

**[SWS\_Fee\_00009]** ⌈ Blocks containing immediate data have to be written instantaneously, i.e. the FEE module has to ensure that it can write such blocks without the need to erase the corresponding memory area (e.g. by using pre-erased memory) and that the write request is not delayed by currently running module

*Note: An ongoing lower priority read / erase / write or compare job shall be canceled by the NVRAM manager before immediate data is written. The FEE module has only* 

*Note: A running operation on the hardware (e.g. writing one page or erasing one sector) can usually not be aborted once it has been started. The maximum time of the longest hardware operation thus has to be accepted as delay even for immediate* 

*Three blocks with 10 bytes each have been configured for immediate data. The FEE module / configuration tool reserves these 30 bytes (plus the implementation specific overhead per block / page if needed) for use by this immediate data only. That is, this* 

*Now, the NVRAM manager has requested the FEE module to write a data block of 100 bytes. While this block is being written, a situation occurs that one (or several) of the immediate data blocks need to be written. Therefore the NVRAM manager cancels the ongoing write request and subsequently issues the write request for the (first) block containing immediate data. The cancelation of the ongoing write request is performed synchronously by the FEE module and the underlying flash driver (i.e. the write request for the immediate data) can be started without any further delay. However, before the first bytes of immediate data can be written, the FEE module or rather the underlying flash driver have to wait for the end of an ongoing hardware access from the previous write request (e.g. writing of a page, erasing of a sector,* 

<span id="page-26-0"></span>**7.1.4 Handling of "immediate" data**

*data.*

*Example:* 

<span id="page-26-1"></span>*transfer via SPI, …).* 

internal management operations. ⌋(SRS\_MemHwAb\_14013)

*to ensure that this write request can be performed immediately.*

*memory area shall not be used for storage of other data blocks.* 

**7.1.5 Managing block correctness information**

not the block's contents. ⌋(SRS\_MemHwAb\_14014)

mark the corresponding block as "corrupted"<sup>1</sup>

detect the consistency of a logical block.

27 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

<sup>1</sup> This does not necessarily mean a write operation on the physical device, if there are other means to

**[SWS\_Fee\_00049]** ⌈ The FEE module shall manage for each block the information, whether this block is correct (i.e. "not corrupted") from the point of view of the FEE module or not. This information shall only concern the internal handling of the block,

**[SWS\_Fee\_00153]** ⌈ When a block write operation is started, the FEE module shall

. ⌋(SRS\_MemHwAb\_14014)

**[SWS\_Fee\_00154]** ⌈ Upon the successful end of the block write operation, the block

*Note: This internal management information should not be mixed up with the validity information of a block which can be manipulated by using the Fee\_InvalidateBlock service, i.e. the FEE shall be able to distinguish between a corrupted block and a* 

**[SWS\_Fee\_00195]**{DRAFT} ⌈ The Fee shall align internal buffers to the value of

**[SWS\_Fee\_00196]**{DRAFT} ⌈ The Fee shall align read request to the value of

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value*

API service called when module was not initialized FEE\_E\_UNINIT 0x01

API service called with invalid block number FEE\_E\_INVALID\_BLOCK\_NO 0x02

API service called with invalid block offset FEE\_E\_INVALID\_BLOCK\_OFS 0x03

API service called with invalid data pointer FEE\_E\_PARAM\_POINTER 0x04

API service called with invalid length information FEE\_E\_INVALID\_BLOCK\_LEN 0x05

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

shall be marked as "not corrupted" (again). ⌋(SRS\_MemHwAb\_14014)

<span id="page-27-0"></span>*block that has been deliberately invalidated by the upper layer.*

**7.1.6 Buffer Alignment**

FeeBufferAlignmentValueRef ⌋()

<span id="page-27-1"></span>FeeMinimumReadPageSize ⌋()

**7.2 Error classification**

may occur in BSW modules.

**7.2.1 Development Errors**

**[SWS\_Fee\_00010]**⌈

SRS\_BSW\_00331)

<span id="page-27-2"></span>the respective subsections below.

28 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

⌋(SRS\_BSW\_00406, SRS\_BSW\_00337, SRS\_BSW\_00386, SRS\_BSW\_00327,

CANCEL 0x08

<span id="page-28-0"></span>**7.2.2 Runtime Errors**

**7.2.3 Transient Faults**

<span id="page-28-2"></span>There are no transient faults.

**7.2.4 Production Errors**

<span id="page-28-3"></span>There are no production errors.

**7.2.5 Extended Production Errors**

There are no extended production errors.

API service called while module is busy processing a user

**[SWS\_Fee\_91002]**⌈

<span id="page-28-1"></span>⌋()

29 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

*Type of error Related error code Error* 

request FEE\_E\_BUSY 0x06

Fee\_Cancel called while no job was pending. FEE\_E\_INVALID\_

AUTOSAR CP R21-11

*value*

<span id="page-29-0"></span>**8 API specification**

<span id="page-29-1"></span>**8.1 Imported Types**

*Module Header File Imported Type*

MemAcc.h MemAcc\_AddressAreaIdType (draft)

MemAcc.h MemAcc\_AddressType (draft)

MemAcc.h MemAcc\_JobResultType (draft)

MemIf.h MemIf\_JobResultType (obsolete)

**[SWS\_Fee\_00016]** ⌈ The types mentioned in SWS\_Fee\_00084 shall not be changed

or extended for a specific FEE module or hardware platform. ⌋(SRS\_BSW\_00392)

MemAcc.h MemAcc\_LengthType (draft)

MemIf.h MemIf\_ModeType (obsolete)

MemIf.h MemIf\_StatusType

Std\_Types.h Std\_VersionInfoType

Std\_Types.h Std\_ReturnType

implementation specific

*Description* Configuration data structure of the Fee module.

MemAcc.h MemAcc\_DataType (draft)

**[SWS\_Fee\_00084]**⌈

MemAcc

MemIf

Std

⌋(SRS\_BSW\_00392)

<span id="page-29-2"></span>**8.2 Type definitions**

*Name* Fee\_ConfigType

*Kind* Structure

*Available via* Fee.h

**[SWS\_Fee\_00188]**⌈

*Elements*

30 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

*Type* --

*Comment* --

<span id="page-30-1"></span>⌋(SRS\_BSW\_00414)

<span id="page-30-2"></span>**8.3.1 Fee\_Init**

*Syntax*

**[SWS\_Fee\_00085]**⌈

**8.3 Function definitions**

*Service Name* Fee\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Fee.h

<span id="page-30-3"></span>*running operation of the FEE module.*

**[SWS\_Fee\_00086]**{OBSOLETE} ⌈

*Service Name* Fee\_SetMode (obsolete)

)

⌋(SRS\_BSW\_00101)

**8.3.2 Fee\_SetMode**

*Syntax*

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

void Fee\_Init (

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

)

*Description* Service to initialize the FEE module.

initialization has been successfully finished. ⌋(SRS\_BSW\_00101)

void Fee\_SetMode ( MemIf\_ModeType Mode

const Fee\_ConfigType\* ConfigPtr

31 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

<span id="page-30-0"></span>**[SWS\_Fee\_00168]** ⌈ If initialization is finished within Fee\_Init, the function Fee\_Init shall set the module state from MEMIF\_UNINIT to MEMIF\_IDLE once

*Note: The FEE module's environment shall not call the function Fee\_Init during a* 

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Fee.h

⌋(RS\_BRF\_01448)

**8.3.3 Fee\_Read**

*Syntax*

**[SWS\_Fee\_00087]**⌈

*Service Name* Fee\_Read

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Parameters (in)* Mode Desired mode for the underlying flash driver

*Description* Function to switch the mode of the underlying Flash Driver **Tags:** atp.Status=obsolete

development error FEE\_E\_UNINIT. ⌋(SRS\_BSW\_00406)

mode switch. ⌋(SRS\_MemHwAb\_14018)

internal management operation.⌋(RS\_BRF\_01480)

Std\_ReturnType Fee\_Read ( uint16 BlockNumber, uint16 BlockOffset,

**[SWS\_Fee\_00121]**{OBSOLETE} ⌈ If development error detection is enabled for the module: the function Fee\_SetMode shall check if the module status is MEMIF\_UNINIT. If this is the case, the function Fee\_SetMode shall raise the

<span id="page-31-0"></span>**[SWS\_Fee\_00170]**{OBSOLETE} ⌈ The function Fee\_SetMode shall check if the module state is MEMIF\_BUSY. If this is the case, the function Fee\_SetMode shall raise the runtime error FEE\_E\_BUSY and return to the caller without executing the

[**SWS\_Fee\_00190**]{OBSOLETE} ⌈ The function Fee\_SetMode shall check if the module state is MEMIF\_IDLE or MEMIF\_BUSY\_INTERNAL. If this is the case the module shall accept the mode change request. The mode change shall be executed asynchronously in the module's main function as soon as the module has finished the

[**SWS\_Fee\_00191**]{OBSOLETE} ⌈ The FEE module shall execute the mode change

<span id="page-31-1"></span>request asynchronously within the FEE module's main function.⌋(RS\_BRF\_01812)

32 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

BlockNumber Number of logical block, also denoting start address of that

E\_OK: The requested job has been accepted by the module. E\_NOT\_OK: The requested job has not been accepted by the

block in flash memory.

**[SWS\_Fee\_00021]** ⌈ The function Fee\_Read shall take the block start address and offset and calculate the corresponding memory read address.

*Note: The address offset and length parameter can take any value within the given types range. This allows reading of an arbitrary number of bytes from an arbitrary* 

<span id="page-32-0"></span>**[SWS\_Fee\_00022]** ⌈ If the current module status is MEMIF\_IDLE or if the current module status is MEMIF\_BUSY INTERNAL, the function Fee\_Read shall accept the read request, copy the given / computed parameters to module internal variables, initiate a read job, set the FEE module status to MEMIF\_BUSY, set the job result to

**[SWS\_Fee\_00172]** ⌈ If the current module status is MEMIF\_UNINIT or MEMIF\_BUSY, the function Fee\_Read shall reject the job request and return with

MEMIF\_JOB\_PENDING and return with E\_OK. ⌋(SRS\_MemHwAb\_14029)

BlockOffset Read address offset inside the block

Length Number of bytes to read

module.

uint8\* DataBufferPtr,

uint16 Length

*Parameters (out)* DataBufferPtr Pointer to data buffer

)

*Service ID [hex]* 0x02

*Parameters (in)*

*Parameters* 

*(inout)* None

*Available via* Fee.h

⌋(SRS\_MemHwAb\_14029)

⌋(SRS\_MemHwAb\_14007)

*start address inside a logical block.*

E\_NOT\_OK. ⌋(RS\_BRF\_01048)

*Return value* Std\_Return-

Type

*Description* Service to initiate a read job.

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

33 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

**[SWS\_Fee\_00073]** ⌈ The FEE module shall execute the read operation

<span id="page-33-0"></span>**[SWS\_Fee\_00122]** ⌈ If development error detection is enabled for the module: the function Fee\_Read shall check if the module state is MEMIF\_UNINIT. If this is the case, the function Fee\_Read shall raise the development error FEE\_E\_UNINIT.

<span id="page-33-1"></span>**[SWS\_Fee\_00133]** ⌈ The function Fee\_Read shall check if the module state is MEMIF\_BUSY. If this is the case, the function Fee\_Read shall reject the read request, raise the runtime error FEE\_E\_BUSY and return with E\_NOT\_OK. ⌋(RS\_BRF\_01048)

<span id="page-33-2"></span>**[SWS\_Fee\_00134]** ⌈ If development error detection is enabled for the module: the function Fee\_Read shall check that the given block number is valid (i.e. it has been configured). If this is not the case, the function Fee\_Read shall raise the

<span id="page-33-3"></span>**[SWS\_Fee\_00135]** ⌈ If development error detection is enabled for the module: the function Fee\_Read shall check that the given block offset is valid (i.e. that it is less than the block length configured for this block). If this is not the case, the function Fee\_Read shall raise the development error FEE\_E\_INVALID\_BLOCK\_OFS.

<span id="page-33-4"></span>**[SWS\_Fee\_00136]** ⌈ If development error detection is enabled for the module: the function Fee\_Read shall check that the given data pointer is valid (i.e. that it is not NULL). If this is not the case, the function Fee\_Read shall raise the development

<span id="page-33-5"></span>**[SWS\_Fee\_00137]** ⌈ If development error detection is enabled for the module: the function Fee\_Read shall check that the given length information is valid, i.e. that the requested length information plus the block offset do not exceed the block end address (block start address plus configured block length). If this is not the case, the function Fee\_Read shall raise the development error FEE\_E\_INVALID\_BLOCK\_LEN.

development error FEE\_E\_INVALID\_BLOCK\_NO. ⌋(SRS\_BSW\_00323)

error FEE\_E\_PARAM\_POINTER. ⌋(SRS\_BSW\_00323)

asynchronously within the FEE module's main function. ⌋(RS\_BRF\_01048)

⌋(SRS\_BSW\_00406)

⌋(SRS\_BSW\_00323)

⌋(SRS\_BSW\_00323)

⌋(RS\_BRF\_01048)

34 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

**[SWS\_Fee\_00162]** ⌈ If a read request is rejected by the function Fee\_Read, i.e. requirements [SWS\\_Fee\\_00122,](#page-33-0) [SWS\\_Fee\\_00133,](#page-33-1) [SWS\\_Fee\\_00134,](#page-33-2) [SWS\\_Fee\\_00135,](#page-33-3) [SWS\\_Fee\\_00136](#page-33-4) or [SWS\\_Fee\\_00137](#page-33-5) apply, the function Fee\_Read shall not change the current module status or job result.

**[SWS\_Fee\_00187]** ⌈ The function Fee\_Read shall call the function MemAcc\_BlankCheck to determine in advance whether a given memory area can be read without encountering e.g. ECC errors due to trying to read erased but not

BlockNumber Number of logical block, also denoting start address of that

E\_OK: The requested job has been accepted by the module. E\_NOT\_OK: The requested job has not been accepted by the

programmed flash cells. ⌋(RS\_BRF\_01076)

Std\_ReturnType Fee\_Write ( uint16 BlockNumber,

const uint8\* DataBufferPtr

DataBufferPtr Pointer to data buffer

module.

block in EEPROM.

<span id="page-34-1"></span>**8.3.4 Fee\_Write**

*Syntax*

**[SWS\_Fee\_00088]**⌈

*Service ID [hex]* 0x03

*(inout)* None

*Parameters (out)* None

*Available via* Fee.h

⌋(SRS\_MemHwAb\_14010)

*Return value* Std\_Return-

Type

*Description* Service to initiate a write job.

fixed to zero. ⌋(SRS\_MemHwAb\_14006)

*Parameters (in)*

*Parameters* 

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Service Name* Fee\_Write

)

35 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

**[SWS\_Fee\_00024]** ⌈ The function Fee\_Write shall take the block start address and calculate the corresponding memory write address. The block address offset shall be

<span id="page-34-0"></span>**[SWS\_Fee\_00025]** ⌈ If the current module status is MEMIF\_IDLE or if the current module status is MEMIF\_BUSY INTERNAL, the function Fee\_Write shall accept the write request, copy the given / computed parameters to module internal variables,

initiate a write job, set the FEE module status to MEMIF\_BUSY, set the job result to

<span id="page-35-0"></span>**[SWS\_Fee\_00174]** ⌈ If the current module status is MEMIF\_UNINIT or MEMIF\_BUSY, the function Fee\_Write shall reject the job request and return with

**[SWS\_Fee\_00026]** ⌈ The FEE module shall execute the write operation

asynchronously within the FEE module's main function. ⌋(SRS\_MemHwAb\_14010,

<span id="page-35-1"></span>**[SWS\_Fee\_00123]** ⌈ If development error detection is enabled for the module: the function Fee\_Write shall check if the module state is MEMIF\_UNINIT. If this is the case, the function Fee\_Write shall raise the development error FEE\_E\_UNINIT.

<span id="page-35-2"></span>**[SWS\_Fee\_00144]** ⌈ The function Fee\_Write shall check if the module state is MEMIF\_BUSY. If this is the case, the function Fee\_Write shall reject the write request, raise the runtime error FEE\_E\_BUSY and return with E\_NOT\_OK.

<span id="page-35-3"></span>**[SWS\_Fee\_00138]** ⌈ If development error detection is enabled for the module: the function Fee\_Write shall check that the given block number is valid (i.e. it has been configured). If this is not the case, the function Fee\_Write shall raise the

<span id="page-35-4"></span>**[SWS\_Fee\_00139]** ⌈ If development error detection is enabled for the module: the function Fee\_Write shall check that the given data pointer is valid (i.e. that it is not NULL). If this is not the case, the function Fee\_Write shall raise the development

**[SWS\_Fee\_00163]** ⌈ If a write request is rejected by the function Fee\_Write, i.e. requirements [SWS\\_Fee\\_00123,](#page-35-1) [SWS\\_Fee\\_00144,](#page-35-2) [SWS\\_Fee\\_00138](#page-35-3) or [SWS\\_Fee\\_00139](#page-35-4) apply, the function Fee\_Write shall not change the current

development error FEE\_E\_INVALID\_BLOCK\_NO. ⌋(SRS\_BSW\_00323)

error FEE\_E\_PARAM\_POINTER. ⌋(SRS\_BSW\_00323)

module status or job result. ⌋(RS\_BRF\_01048)

MEMIF\_JOB\_PENDING and return with E\_OK. ⌋(SRS\_MemHwAb\_14010)

E\_NOT\_OK. ⌋(RS\_BRF\_01048)

RS\_BRF\_01048)

⌋(SRS\_BSW\_00406)

⌋(RS\_BRF\_01048)

36 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

<span id="page-36-0"></span>**8.3.5 Fee\_Cancel**

**[SWS\_Fee\_00089]**⌈

*Syntax*

*Service Name* Fee\_Cancel

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x04

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Fee.h

⌋(SRS\_MemHwAb\_14031)

⌋(SRS\_BSW\_00406)

⌋(SRS\_MemHwAb\_14031)

⌋(RS\_BRF\_01048)

MEMIF\_IDLE. ⌋(SRS\_MemHwAb\_14031)

void Fee\_Cancel (

*Description* Service to call the cancel function of the underlying flash driver.

**[SWS\_Fee\_00124]** ⌈ If development error detection is enabled for the module: the function Fee\_Cancel shall check if the module state is MEMIF\_UNINIT. If this is the case the function Fee\_Cancel shall raise the development error FEE\_E\_UNINIT.

**[SWS\_Fee\_00080]** ⌈ If the current module status is MEMIF\_BUSY (i.e. the request to cancel a pending job is accepted by the function Fee\_Cancel), the function Fee\_Cancel shall call the cancel function of the underlying flash driver.

**[SWS\_Fee\_00081]** ⌈ If the current module status is MEMIF\_BUSY (i.e. the request to cancel a pending job is accepted by the function Fee\_Cancel), the function Fee\_Cancel shall reset the FEE module's internal variables to make the module ready for a new job request from the upper layer, i.e. it shall set the module status to

void

)

37 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

**[SWS\_Fee\_00164]** ⌈ If the current module status is not MEMIF\_BUSY (i.e. the request to cancel a pending job is rejected by the function Fee\_Cancel), the function Fee\_Cancel shall not change the current module status or job result.

MEMIF\_UNINIT: The FEE module has not been initialized.

MEMIF\_BUSY\_INTERNAL: The FEE module is busy with

MEMIF\_IDLE: The FEE module is currently idle. MEMIF\_BUSY: The FEE module is currently busy.

internal management operations.

**[SWS\_Fee\_00034]** ⌈ The function Fee\_GetStatus shall return MEMIF\_UNINIT if

**[SWS\_Fee\_00128]** ⌈ The function Fee\_GetStatus shall return MEMIF\_IDLE if the module is neither processing a request from the upper layer nor is it doing an internal

the module has not (yet) been initialized. ⌋(SRS\_BSW\_00406)

**[SWS\_Fee\_00184]** ⌈ If the current module status is not MEMIF\_BUSY (i.e. there is no job to cancel and therefore the request to cancel a pending job is rejected by the function Fee\_Cancel), the function Fee\_Cancel shall raise the runtime error

FEE\_E\_INVALID\_CANCEL. ⌋(SRS\_MemHwAb\_14031)

MemIf\_StatusType Fee\_GetStatus (

<span id="page-37-0"></span>**8.3.6 Fee\_GetStatus**

*Service Name* Fee\_GetStatus

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Return value* MemIf\_Status-

Type

*Description* Service to return the status.

management operation. ⌋(RS\_BRF\_01048)

)

void

**[SWS\_Fee\_00090]**⌈

*Service ID [hex]* 0x05

*Parameters (in)* None

*(inout)* None

*(out)* None

*Available via* Fee.h

⌋(SRS\_BSW\_00406)

*Parameters* 

*Parameters* 

*Syntax*

38 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

currently processing a request from the upper layer. ⌋(RS\_BRF\_01048)

**[SWS\_Fee\_00129]** ⌈ The function Fee\_GetStatus shall return MEMIF\_BUSY if it is

**[SWS\_Fee\_00074]** ⌈ The function Fee\_GetStatus shall return MEMIF\_BUSY\_INTERNAL, if an internal management operation is currently ongoing.

*Note: Internal management operation may e.g. be a re-organization of the used flash memory (garbage collection). This may imply that the underlying device driver is – at* 

MemIf\_JobResultType Fee\_GetJobResult (

⌋(RS\_BRF\_01048)

<span id="page-38-0"></span>*least temporarily – busy.*

**8.3.7 Fee\_GetJobResult**

*Service Name* Fee\_GetJobResult

)

void

**[SWS\_Fee\_00091]**⌈

*[hex]* 0x06

*(in)* None

*(inout)* None

*(out)* None

*Return value* MemIf\_Job-

*Available via* Fee.h

⌋(RS\_BRF\_01048)

ResultType

software.

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

39 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

if the last job has been finished successfully. ⌋(RS\_BRF\_01048)

**[SWS\_Fee\_00035]** ⌈ The function Fee\_GetJobResult shall return MEMIF\_JOB\_OK

currently being executed.

successfully (it failed).

*Description* Service to query the result of the last accepted job issued by the upper layer

means it failed).

MEMIF\_JOB\_OK: The last job has been finished successfully. MEMIF\_JOB\_PENDING: The last job is waiting for execution or

MEMIF\_JOB\_FAILED: The last job has not been finished

MEMIF\_BLOCK\_INCONSISTENT: The requested block is

MEMIF\_BLOCK\_INVALID: The requested block has been invalidated, the requested read operation can not be performed.

inconsistent, it may contain corrupted data.

MEMIF\_JOB\_CANCELED: The last job has been canceled (which

**[SWS\_Fee\_00156]** ⌈The function Fee\_GetJobResult shall return MEMIF\_JOB\_PENDING if the requested job is still waiting for execution or is currently

**[SWS\_Fee\_00157]** ⌈ The function Fee\_GetJobResult shall return MEMIF\_JOB\_CANCELED if the last job has been canceled by the upper layer.

**[SWS\_Fee\_00158]** ⌈ The function Fee\_GetJobResult shall return

**[SWS\_Fee\_00159]** ⌈ The function Fee\_GetJobResult shall return MEMIF\_BLOCK\_INCONSISTENT if the requested block is found to be inconsistent

**[SWS\_Fee\_00160]** ⌈ The function Fee\_GetJobResult shall return MEMIF\_BLOCK\_INVALID if the requested block has been invalidated by the upper

**[SWS\_Fee\_00155]** ⌈ Only those jobs which have been requested directly by the upper layer shall have influence on the job result returned by the function Fee\_GetJobResult. I.e. jobs which are issued by the FEE module itself in the course of internal management operations shall not alter the job result.

**[SWS\_Fee\_00125]** ⌈ If development error detection is enabled for the module: the function Fee\_GetJobResult shall check if the module state is MEMIF\_UNINIT. If this is the case, the function Fee\_GetJobResult shall raise the development error

MEMIF\_JOB\_FAILED if the last job has failed. ⌋(RS\_BRF\_01048)

(see chapter [7.1.5](#page-26-1) for details). ⌋(SRS\_MemHwAb\_14014)

being executed. ⌋(RS\_BRF\_01048)

⌋(SRS\_MemHwAb\_14031)

layer. ⌋(SRS\_MemHwAb\_14028)

<span id="page-39-0"></span>FEE\_E\_UNINIT. ⌋(SRS\_BSW\_00406)

**8.3.8 Fee\_InvalidateBlock**

*Service Name* Fee\_InvalidateBlock

)

*Sync/Async* Asynchronous

**[SWS\_Fee\_00092]**⌈

*Service ID [hex]* 0x07

*Syntax*

⌋(RS\_BRF\_01048)

40 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

Std\_ReturnType Fee\_InvalidateBlock (

uint16 BlockNumber

E\_OK: The requested job has been accepted by the module. E\_NOT\_OK - only if DET is enabled: The requested job has not

*Parameters (in)* BlockNumber Number of logical block, also denoting start address of that block

been accepted by the module.

**[SWS\_Fee\_00036]** ⌈ The function Fee\_InvalidateBlock shall take the block number and calculate the corresponding memory block address.

**[SWS\_Fee\_00037]** ⌈ The function Fee\_InvalidateBlock shall invalidate the requested block <BlockNumber> by calling the erase function of the underlying device driver and / or by changing some module internal management information

*Note: How exactly the requested block is invalidated depends on the module's implementation and will not be further detailed in this specification. The internal management information has to be stored in NV memory since it has to be resistant against resets. What this information is and how it is stored will not be further detailed* 

<span id="page-40-0"></span>**[SWS\_Fee\_00126]** ⌈ If development error detection is enabled for the module: the function Fee\_InvalidateBlock shall check if the module status is MEMIF\_UNINIT. If this is the case, the function Fee\_InvalidateBlock shall raise

<span id="page-40-1"></span>**[SWS\_Fee\_00145]** ⌈ The function Fee\_InvalidateBlock shall check if the module status is MEMIF\_BUSY. If this is the case, the function Fee\_InvalidateBlock shall reject the request, raise the runtime error

the development error FEE\_E\_UNINIT. ⌋(SRS\_BSW\_00406)

FEE\_E\_BUSY and return with E\_NOT\_OK. ⌋(RS\_BRF\_01048)

in flash memory.

*Reentrancy* Non Reentrant

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* Fee.h

⌋(SRS\_MemHwAb\_14028)

⌋(SRS\_MemHwAb\_14009)

*in this specification.*

*Return value* Std\_Return-

Type

accordingly. ⌋(SRS\_MemHwAb\_14028)

*Description* Service to invalidate a logical block.

41 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

[**SWS\_Fee\_00192**]⌈ The function Fee\_InvalidateBlock shall check if the module state is MEMIF\_IDLE or MEMIF\_BUSY\_INTERNAL. If this is the case the module

shall accept the invalidation request and shall return E\_OK to the caller. The block invalidation shall be executed asynchronously in the module's main function as soon as the module has finished the internal management operation. ⌋

[**SWS\_Fee\_00193**]⌈ The FEE module shall execute the block invalidation request

<span id="page-41-1"></span>**[SWS\_Fee\_00140]** ⌈ If development error detection is enabled for the module: the function Fee\_InvalidateBlock shall check that the given block number is valid (i.e. it has been configured). If this is not the case, the function Fee\_InvalidateBlock shall raise the development error

**[SWS\_Fee\_00165]** ⌈ If an invalidation request is rejected by the function Fee\_InvalidateBlock, i.e. requirements [SWS\\_Fee\\_00126,](#page-40-0) [SWS\\_Fee\\_00140](#page-41-1) or [SWS\\_Fee\\_00145](#page-40-1) apply, the function Fee\_InvalidateBlock shall not change the

Std\_VersionInfoType\* VersionInfoPtr

asynchronously within the FEE module's main function.⌋(RS\_BRF\_01812)

FEE\_E\_INVALID\_BLOCK\_NO. ⌋(SRS\_BSW\_00323)

current module status or job result. ⌋(SRS\_MemHwAb\_14028)

void Fee\_GetVersionInfo (

(SRS\_MemHwAb\_14028)

<span id="page-41-0"></span>**8.3.9 Fee\_GetVersionInfo**

*Service ID [hex]* 0x08

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* Fee.h

⌋(SRS\_BSW\_00407)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* Fee\_GetVersionInfo

)

**[SWS\_Fee\_00093]**⌈

*Syntax*

42 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

*Parameters (out)* VersionInfoPtr Pointer to standard version information structure.

*Description* Service to return the version information of the FEE module.

**[SWS\_Fee\_00147]** ⌈ If development error detection is enabled for the module: the function Fee\_GetVersionInfo shall check that the given data pointer is valid (i.e. that it is not NULL). If this is not the case, the function Fee\_GetVersionInfo shall

raise the development error FEE\_E\_PARAM\_POINTER. ⌋(SRS\_BSW\_00323)

Std\_ReturnType Fee\_EraseImmediateBlock (

*Parameters (in)* BlockNumber Number of logical block, also denoting start address of that block

been accepted by the module.

*Note: The function Fee\_EraseImmediateBlock shall only be called by e.g. diagnostic or similar system service to pre-erase the area for immediate data if* 

**[SWS\_Fee\_00066]** ⌈ The function Fee\_EraseImmediateBlock shall take the block number and calculate the corresponding memory block address.

E\_OK: The requested job has been accepted by the module. E\_NOT\_OK - only if DET is enabled: The requested job has not

in EEPROM.

<span id="page-42-0"></span>**8.3.10 Fee\_EraseImmediateBlock**

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Service Name* Fee\_EraseImmediateBlock

uint16 BlockNumber

**[SWS\_Fee\_00094]**⌈

*Service ID [hex]* 0x09

*(inout)* None

*(out)* None

*Available via* Fee.h

⌋(SRS\_MemHwAb\_14032)

⌋(SRS\_MemHwAb\_14009)

*Return value* Std\_Return-

Type

*Description* Service to erase a logical block.

*Syntax*

*Parameters* 

*Parameters* 

*necessary.*

43 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

<span id="page-42-1"></span>**[SWS\_Fee\_00067]** ⌈ The function Fee\_EraseImmediateBlock shall ensure that the FEE module can write immediate data. Whether this involves physically erasing a

memory area and therefore calling the erase function of the underlying driver

<span id="page-43-2"></span>**[SWS\_Fee\_00127]** ⌈ If development error detection is enabled for the module: the function Fee\_EraseImmediateBlock shall check if the module state is MEMIF\_UNINIT. If this is the case, the function Fee\_EraseImmediateBlock shall

<span id="page-43-4"></span>**[SWS\_Fee\_00146]** ⌈ The function Fee\_EraseImmediateBlock shall check if the module state is MEMIF\_BUSY. If this is the case, the function Fee\_EraseImmediateBlock shall reject the erase request, raise the runtime error

<span id="page-43-1"></span>**[SWS\_Fee\_00068]** ⌈ If development error detection is enabled for the module: the function Fee\_EraseImmediateBlock shall check whether the addressed logical block is configured as containing immediate data (FeeImmediateData == TRUE). If not, the function Fee\_EraseImmediateBlock shall raise the development error

<span id="page-43-3"></span>**[SWS\_Fee\_00141]** ⌈ If development error detection is enabled for the module: the function Fee\_EraseImmediateBlock shall check that the given block number is valid (i.e. it has been configured). If this is not the case, the function Fee\_EraseImmediateBlock shall raise the development error

**[SWS\_Fee\_00166]** ⌈ If a erase request is rejected by the function Fee\_EraseImmediateBlock, i.e. requirements [SWS\\_Fee\\_00068,](#page-43-1) [SWS\\_Fee\\_00127,](#page-43-2) [SWS\\_Fee\\_00141](#page-43-3) or [SWS\\_Fee\\_00146](#page-43-4) apply, the function Fee\_EraseImmediateBlock shall not change the current module status or job

depends on the implementation of the module. ⌋(SRS\_MemHwAb\_14013)

raise the development error FEE\_E\_UNINIT. ⌋(SRS\_BSW\_00406)

FEE\_E\_BUSY and return with E\_NOT\_OK. ⌋(RS\_BRF\_01048)

FEE\_E\_INVALID\_BLOCK\_NO. ⌋(SRS\_BSW\_00323)

FEE\_E\_INVALID\_BLOCK\_NO. ⌋(SRS\_BSW\_00323)

result. ⌋(SRS\_MemHwAb\_14032)

<span id="page-43-0"></span>**8.4 Call-back notifications**

44 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

This chapter lists all functions provided by the Fee module to lower layer modules.

*Note: Depending on the implementation of the modules making up the NV memory stack, callback routines provided by the FEE module may be called on interrupt level. The implementation of the FEE module therefore has to make sure that the runtime of those routines is reasonably short, i.e. since callbacks may be propagated upward through several software layers. Whether callback routines are allowable / feasible on interrupt level depends on the project specific needs (reaction time) and* 

*limitations (runtime in interrupt context). Therefore, system design has to make sure* 

<span id="page-44-0"></span>*that the configuration of the involved modules meets those requirements.*

void Fee\_JobEndNotification (

*Description* Service to report to this module the successful end of an asynchronous

The underlying flash driver shall call the function Fee\_JobEndNotification to

**[SWS\_Fee\_00052]** ⌈ The function Fee\_JobEndNotification shall perform any necessary block management operations and subsequently call the job end

**[SWS\_Fee\_00142]** ⌈ If the job result is currently MEMIF\_JOB\_PENDING, the function Fee\_JobEndNotification shall set the job result to MEMIF\_JOB\_OK, else it shall leave

notification routine of the upper layer module if configured. ⌋( RS\_BRF\_01064)

*8.4.1* **Fee\_JobEndNotification**

*Service Name* Fee\_JobEndNotification

)

void

operation.

the job result untouched. ⌋(RS\_BRF\_01064)

configured. ⌋(RS\_BRF\_01064)

report the successful end of an asynchronous operation.

**[SWS\_Fee\_00095]**⌈

*Service ID [hex]* 0x10

*Parameters (in)* None

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Fee.h

⌋(RS\_BRF\_01064)

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

45 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

**[SWS\_Fee\_00194]**{DRAFT} ⌈ The function Fee\_JobEndNotification shall perform any necessary block management and error handling operations and subsequently call the job error notification routine of the upper layer module if

<span id="page-45-0"></span>Note: The function Fee\_JobEndNotification shall be callable on interrupt level.

void Fee\_JobErrorNotification (

*Description* Service to report to this module the failure of an asynchronous operation.

The underlying flash driver shall call the function Fee\_JobErrorNotification to

**[SWS\_Fee\_00054]**{OBSOLETE} ⌈The function Fee\_JobErrorNotification shall perform any necessary block management and error handling operations and subsequently call the job error notification routine of the upper layer module if

**[SWS\_Fee\_00143]**{OBSOLETE} ⌈ If the job result is currently MEMIF\_JOB\_PENDING, the function Fee\_JobErrorNotification shall set the job result to MEMIF\_JOB\_FAILED, else it shall leave the job result untouched.

**Tags:** atp.Status=obsolete

report the failure of an asynchronous operation.

**8.4.2 Fee\_JobErrorNotification**

**[SWS\_Fee\_00096]**{OBSOLETE} ⌈

*Service ID [hex]* 0x11

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Fee.h

configured. ⌋(RS\_BRF\_01064)

⌋(RS\_BRF\_01064)

⌋(RS\_BRF\_01064)

level.

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service Name* Fee\_JobErrorNotification (obsolete)

void

)

46 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

Note: The function Fee\_JobErrorNotification shall be callable on interrupt

These functions are directly called by the Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non re-

*Description* Service to handle the requested read / write / erase jobs and the internal

<span id="page-46-0"></span>**[SWS\_Fee\_00169]** ⌈ If the module initialization (started in the function Fee\_Init) is completed in the module's main function, the function Fee\_MainFunction shall set the module status from MEMIF\_UNINIT to MEMIF\_IDLE once initialization of the

**[SWS\_Fee\_00057]** ⌈ The function Fee\_MainFunction shall asynchronously handle the read / write / erase / invalidate jobs requested by the upper layer and internal

**[SWS\_Fee\_00075]** ⌈ The function Fee\_MainFunction shall check, whether the block requested for reading has been invalidated by the upper layer module. If so, the function Fee\_MainFunction shall set the job result to MEMIF\_BLOCK\_INVALID and call the error notification routine of the upper layer if configured.

**[SWS\_Fee\_00023]** ⌈The function Fee\_MainFunction shall check the consistency of the logical block being read before notifying the caller. If an inconsistency of the read data is detected or if the requested block can't be found, the function Fee\_MainFunction shall set the job result to MEMIF\_BLOCK\_INCONSISTENT and call the error notification routine of the upper layer if configured.

<span id="page-46-1"></span>**8.5 Scheduled functions**

**8.5.1 Fee\_MainFunction**

*Service Name* Fee\_MainFunction

)

void

void Fee\_MainFunction (

management operations.

module has been successfully finished. ⌋(SRS\_BSW\_00101)

management operations. ⌋(RS\_BRF\_01048)

⌋(RS\_BRF\_01048, SRS\_MemHwAb\_14028)

**[SWS\_Fee\_00097]**⌈

*[hex]* 0x12

⌋(RS\_BRF\_01048)

*Available via* SchM\_Fee.h

<span id="page-46-2"></span>entrant.

*Syntax*

*Service ID* 

47 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

⌋(SRS\_MemHwAb\_14014, SRS\_MemHwAb\_14015, SRS\_MemHwAb\_14016)

<span id="page-47-0"></span>*Note: In this case, the upper layer must not use the contents of the data buffer.* 

This chapter defines all interfaces which are required to fulfill the core functionality of

Det.h Service to report runtime errors. If a callout has been configured then this

state. For any other states, the request will be ignored.

Triggers a cancel operation of the pending job for the address area referenced by the addressAreaId. Cancelling affects only jobs in pending

Triggers a job to compare the passed data to the memory content of the provided address area. The job terminates, if all bytes matched or a difference was detected. The result of this service can be retrieved using the MemAcc\_GetJobResult() API. If the compare operation determined a

mismatch, the result code is MEMACC\_MEM\_INCONSISTENT.

Triggers an erase job of the given area defined by targetAddress and length. The result of this service can be retrieved using the Mem\_GetJob Result API. If the erase operation was successful, the result of the job is MEM\_JOB\_OK. If the erase operation failed, e.g. due to a hardware issue,

Returns the consolidated job result of the address area referenced by

Triggers a read job to copy data from the source address into the referenced destination data buffer. The result of this service can be retrieved using the MemAcc\_GetJobResult API. If the read operation was successful, the result of the job is MEMACC\_MEM\_OK. If the read operation failed, the result of the job is either MEMACC\_MEM\_FAILED in

case of a general error or MEMACC\_MEM\_ECC\_CORRECTED/ MEMACC\_MEM\_ECC\_UNCORRECTED in case of a correctable/

Triggers a write job to store the passed data to the provided address area with given address and length. The result of this service can be retrieved

<span id="page-47-1"></span>In this chapter all interfaces required from other modules are listed.

callout shall be called.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

uncorrectable ECC error. **Tags:** atp.Status=draft

addressAreaId. **Tags:** atp.Status=draft

Triggers an erase job of the given area.

the result of the job is MEM\_JOB\_FAILED.

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

*Header* 

Mem Acc.h

Mem Acc.h

Mem Acc.h

Mem Acc.h

Mem Acc.h

Mem Acc.h

*File Description*

the module.

Det\_Report-Runtime-Error

MemAcc\_- Cancel (draft)

MemAcc\_- Compare (draft)

MemAcc\_- Erase (draft)

MemAcc\_- GetJob-Result (draft)

MemAcc\_- Read (draft)

MemAcc\_- Write (draft)

*API Function*

**[SWS\_Fee\_00105]**⌈

48 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

using the MemAcc\_GetJobResult API. If the write operation was successful, the job result is MEMACC\_MEM\_OK. If there was an issue

Checks if the passed address space is blank, i.e. erased and writeable. The result of this service can be retrieved using the MemAcc\_GetJob Result API. If the address area defined by targetAddress and length is blank, the result is MEMACC\_MEM\_OK, otherwise the result is MEMACC\_

writing the data, the result is MEMACC\_MEM\_FAILED.

This chapter defines all interfaces which are required to fulfill an optional functionality

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

*Note: Depending on the implementation of the modules making up the NV memory stack, callback routines invoked by the FEE module may be called on interrupt level. The implementor of the module providing these routines therefore has to make sure that their runtime is reasonably short, i.e. since callbacks may be propagated upward through several software layers. Whether callback routines are allowable / feasible on interrupt level depends on the project specific needs (reaction time) and limitations (runtime in interrupt context). Therefore system design has to make sure* 

*that the configuration of the involved modules meets those requirements.*

**Tags:** atp.Status=draft

<span id="page-48-0"></span>⌋(SRS\_BSW\_00384)

of the module.

Det\_Report-

MemAcc\_- BlankCheck (draft)

operations:

*API Function*

**[SWS\_Fee\_00104]**⌈

<span id="page-48-1"></span>⌋(SRS\_BSW\_00384)

**8.6.2 Optional Interfaces**

*Header* 

Mem Acc.h

**8.6.3 Configurable interfaces**

are not fixed because they are configurable.

- Read job finished & OK

*File Description*

Error Det.h Service to report development errors.

MEM\_INCONSISTENT. **Tags:** atp.Status=draft

49 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

**[SWS\_Fee\_00055]** ⌈ The FEE module shall call the function defined in the configuration parameter FeeNvmJobEndNotification upon successful end of an asynchronous operation and after performing all necessary internal management

- Write job finished & OK & block marked as valid

shall be callable on interrupt level.

error handling operations:

- Erase job for immediate data finished & OK (see [SWS\\_Fee\\_00067\)](#page-42-1)

- Invalidation of memory block finished & OK ⌋(RS\_BRF\_01064)

The function defined in the configuration parameter FeeNvmJobEndNotification

**[SWS\_Fee\_00056]** ⌈The FEE module shall call the function defined in the configuration parameter FeeNvmJobErrorNotification upon failure of an asynchronous operation and after performing all necessary internal management and

- Read job finished & failed (e.g. block invalid or inconsistent)

- Invalidation of memory block finished & failed ⌋(RS\_BRF\_01064)

The function defined in the configuration parameter

- Erase job for immediate data finished & failed (see [SWS\\_Fee\\_00067\)](#page-42-1)

- Write job finished & failed & block marked as invalid

FeeNvmJobErrorNotification shall be callable on interrupt level.

50 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

<span id="page-50-0"></span>**9 Sequence diagrams**

<span id="page-50-1"></span>**9.1 Fee\_Init**

«module» EcuM

[synchronous initialization]

[asynchronous initialization]

loop

alt

<span id="page-50-2"></span>51 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

**Figure 4: Sequence diagram of Fee\_Init**

Fee\_MainFunction()

Fee\_MainFunction()

Fee\_MainFunction()

Fee\_MainFunction()

Note: For a vendor specific library, the following sequence diagrams are valid only insofar as they show the relation to the calling modules (Ecu\_StateManager and memory abstraction interface). The calling relations from a memory abstraction module to an underlying driver are not relevant / binding for a vendor specific library.

The following figure shows the call sequence for the Fee\_Init routine. It is different from that of all other services of this module as it is not called by the NVRAM

> «module» Fee

manager and not called via the memory abstraction interface.

«module» SchM

Fee\_Init(const Fee\_ConfigType\*)

Fee\_Init()

Fee\_Init(const Fee\_ConfigType\*)

Fee\_Init()

AUTOSAR CP R21-11

Initialization is finished within Fee\_Init (synchronous), module status is set to MEMIF\_IDLE

Module initialization is started

Module initialization ongoing, module status still MEMIF\_BUSY\_INTERNAL

Module initialization finished, module status set to MEMIF\_IDLE

within Fee\_Init (asynchronous), module

status set to MEMIF\_BUSY\_INTERNAL

«module» MemAcc

The following figure shows exemplarily the call sequence for the Fee\_Write service. This sequence diagram also applies to the other asynchronous services of this

> «module» MemIf

NvM\_JobEndNotification()

<span id="page-51-1"></span>NvM\_JobEndNotification()

Fee\_Write(Std\_ReturnType, uint16, const uint8\*)

Fee\_Write()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

**Figure 5: Sequence diagram of Fee\_Write**

BSW Task (OS task or cyclic call)

MemIf\_Write(Std\_ReturnType, uint16,

uint16, const uint8\*)

MemIf\_Write()

«module» Fee

> MemAcc\_Write(Std\_ReturnType, MemAcc\_AddressAreaIdType, MemAcc\_AddressType, const MemAcc\_DataType\*, MemAcc\_LengthType)

> > MemAcc\_Write()

Fee\_JobEndNotification()

Fee\_JobEndNotification()

<span id="page-51-0"></span>**9.2 Fee\_Write**

module.

«module» NvM

loop MemAcc\_MainFunction

52 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

AUTOSAR CP R21-11

Mem\_MainFunction()

Mem\_MainFunction()

Mem\_GetJobResult (Mem\_JobResultType, Mem\_InstanceIdType)

Mem\_GetJobResult()

Mem\_Write()

Mem\_Write(Std\_ReturnType, Mem\_InstanceIdType, Mem\_AddressType, const Mem\_DataType\*, Mem\_LengthType)

«module» Mem

<span id="page-52-0"></span>**9.3 Fee\_Cancel**

while itself being synchronous.

53 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

The following figure shows as an example the call sequence for a canceled Fee\_Write service and a subsequent new Fee\_Write request. This sequence diagram shows that Fee\_Cancel is asynchronous w.r.t. the underlying hardware

check if hardware is free (idle); if so, issue first write command

check HW status, check job status, if HW is finished and job is not finished issue next write command

Mem\_MainFunction()

Mem\_GetJobResult (Mem\_JobResultType, Mem\_InstanceIdType)

Mem\_GetJobResult()

Mem\_MainFunction()

Mem\_Write()

Mem\_Write(Std\_ReturnType, Mem\_InstanceIdType, Mem\_AddressType, const Mem\_DataType\*, Mem\_LengthType)

> The current pending physical write operation is still being completed but MemAcc will not request further physical write operations.

> check HW status, check job status, if HW is finished and job is not finished issue next write command

check if hardware is free (idle); if so, issue first write command

Mem\_MainFunction()

Mem\_Write()

Mem\_Write(Std\_ReturnType, Mem\_InstanceIdType, Mem\_AddressType, const Mem\_DataType\*, Mem\_LengthType)

Mem\_MainFunction()

Mem\_GetJobResult (Mem\_JobResultType, Mem\_InstanceIdType)

Mem\_GetJobResult()

«module» Mem

«module» Fee

«module» MemAcc

MemAcc\_Write(Std\_ReturnType, MemAcc\_AddressAreaIdType, MemAcc\_AddressType, const MemAcc\_DataType\*, MemAcc\_LengthType)

MemAcc\_Write()

«module» MemIf

Fee\_Write()

Fee\_Write(uint16, uint8\*)

MemAcc\_MainFunction()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

Fee\_Cancel(void)

Fee\_Cancel()

MemAcc\_Cancel (MemAcc\_AddressAreaIdType)

Fee\_JobEndNotification()

MemAcc\_Cancel()

Fee\_JobEndNotification()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

Fee\_Write()

Fee\_Write (Std\_ReturnType, uint16, const uint8\*)

BSW Task (OS task or cyclic call)

MemIf\_Write(uint8, uint16, uint8\*)

MemIf\_Write()

«module» NvM

loop MemAcc\_MainFunction

alt request pending

[no further request until next main function cycle]

MemIf\_Cancel()

MemIf\_Cancel(DeviceIndex)

[request issued before next main function cycle is due]

MemIf\_Write(Std\_ReturnType, uint16, uint16, const uint8\*)

MemIf\_Write()

54 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

MemAcc\_Write(Std\_ReturnType, MemAcc\_AddressAreaIdType, MemAcc\_AddressType, const MemAcc\_DataType\*, MemAcc\_LengthType)

MemAcc\_Write()

AUTOSAR CP R21-11

«Peripheral» Flash Memory

<span id="page-54-0"></span>**Figure 6: Sequence diagram of Fee\_Cancel**

55 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

<span id="page-55-0"></span>**10 Configuration specification**

*SWS Item* **ECUC\_Fee\_00154 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

**10.1.1 Fee**

*Included Containers* 

*Module Name Fee*

*Post-Build Variant Support* false

FeePublishedInformation 1

<span id="page-55-1"></span>**10.1Containers and configuration parameters**

The following chapters summarize all configuration parameters. The detailed

*Module Description* Configuration of the Fee (Flash EEPROM Emulation) module.

FeeBlockConfiguration 1..\* Configuration of block specific parameters for the Flash

FeeGeneral 1 Container for general parameters. These parameters are not specific to a block.

EEPROM Emulation module.

Additional published parameters not covered by

class setting, since they are published information.

Note that these parameters do not have any configuration

CommonPublishedInformation container.

<span id="page-55-2"></span>meaning of the parameters are described in Chapter [7](#page-22-0) and Chapter [8.](#page-29-0)

56 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

+parameter

min = 0 FeeVersionInfoApi:

+parameter

+parameter

FeeNvmJobErrorNotification: upperMultiplicity = 1

+parameter

+parameter

max = 65535 FeePageOverhead:

+parameter

FeeVirtualPageSize: EcucIntegerParamDef max = 65535

FeeMinimumReadPageSize: EcucIntegerParamDef max = 65535 min = 0

FeeSetModeSupported: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

FeeBufferAlignmentValue: EcucReferenceDef requiresSymbolicNameValue = true

FeeBlockOverhead: EcucIntegerParamDef

min = 0

+parameter

**Figure 7: Overview of configuration parameters of Fee**

+reference

57 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

*Description* Container for general parameters. These parameters are not specific to a

FeeBlockConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+container

*SWS Item* **ECUC\_Fee\_00039 :** 

block.

*Container Name* FeeGeneral

<span id="page-56-1"></span><span id="page-56-0"></span>**10.1.2 FeeGeneral**

*Parent Container* Fee

*Configuration Parameters* 

+container

+container

FeePublishedInformation: EcucParamConfContainerDef

FeeGeneral: EcucParamConfContainerDef

Fee: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

AUTOSAR CP R21-11

FeeMainFunctionPeriod: EcucFloatParamDef

FeeDevErrorDetect: EcucBooleanParamDef defaultValue = false

min = 0 max = INF

EcucBooleanParamDef defaultValue = false

FeeNvmJobEndNotification: EcucFunctionNameDef lowerMultiplicity = 0

FeePollingMode: EcucBooleanParamDef

EcucIntegerParamDef

min = 0 max = 65535

MemAccAddressAreaConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+destination

*SWS Item* **ECUC\_Fee\_00111 :**  *Name* FeeDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Fee\_00153 :**  *Name* FeeMainFunctionPeriod

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Fee\_00156 :**  *Name* FeeMinimumReadPageSize

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Fee\_00112 :**  *Name* FeeNvmJobEndNotification

*Type* EcucFunctionNameDef

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

*Description* The period between successive calls to the main function in seconds.

*Link time* -- *Post-build time* --

align read requests to this size.

*Link time* -- *Post-build time* --

*Description* Minimum Page size will be a multiple of the minimum page size. Fee shall

true: detection and notification is enabled.

false: detection and notification is disabled.

*Parent Container* FeeGeneral

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FeeGeneral

*Range* ]0 .. INF[

*Scope / Dependency* scope: ECU

*Parent Container* FeeGeneral

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Parent Container* FeeGeneral

*Multiplicity* 0..1

*Default value* --

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

58 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

*Description* Mapped to the job end notification routine provided by the upper layer module (NvM\_JobEndNotification).

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Mapped to the job error notification routine provided by the upper layer module (NvM\_JobErrorNotification).

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Pre-processor switch to enable and disable the polling mode for this

true: Polling mode enabled, callback functions (provided to MemAcc

false: Polling mode disabled, callback functions (provided to MemAcc

*Value Configuration Class Pre-compile time* X All Variants

module.

module) disabled.

module) enabled.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FeeGeneral

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fee\_00114 :**  *Name* FeePollingMode *Parent Container* FeeGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Fee\_00119 : (Obsolete)** 

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Fee\_00113 :** 

*Type* EcucFunctionNameDef

*Name* FeeNvmJobErrorNotification

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

59 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

*Name* FeeSetModeSupported

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Fee\_00115 :**  *Name* FeeVersionInfoApi *Parent Container* FeeGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Fee\_00116 :**  *Name* FeeVirtualPageSize

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Fee\_00157 :**  *Name* FeeBufferAlignmentValue

module.

Note:

**Tags:**

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

version information.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

need to have.

*Link time* -- *Post-build time* --

true: Version info API enabled. false: Version info API disabled.

*Link time* -- *Post-build time* --

*Description* The size in bytes to which logical blocks shall be aligned.

*Link time* -- *Post-build time* --

*Description* Pre-processor switch to enable / disable the API to read out the modules

*Description* Compiler switch to enable/disable the 'SetMode' functionality of the FEE

TRUE: SetMode functionality supported / code present,

FALSE: SetMode functionality not supported / code not present.

underlying flash device drivers (configuration parameter FlsSetModeApi).

This configuration setting has to be consistent with that of all

*Parent Container* FeeGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FeeGeneral

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Parent Container* FeeGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

60 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

*Description* Parameter determines the alignment of the start address that Fee buffers

Value shall be inherited from MemAccBufferAlignmentValue.

0x0000 and 0xFFFF shall not be used for block numbers (see FEE006).

Note: Depending on the number of bits set aside for dataset selection several other block numbers shall also be left out to ease implementation.

**Tags:**

*Multiplicity* 1

<span id="page-60-1"></span>*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

**10.1.3 FeeBlockConfiguration**

*Parent Container* Fee

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 1 .. 65534

*Scope / Dependency* scope: ECU

*Name* FeeBlockSize

*Range* 1 .. 65535

*SWS Item* **ECUC\_Fee\_00148 :** 

*Parent Container* FeeBlockConfiguration

*Type* EcucIntegerParamDef

*Description* Size of a logical block in bytes.

*SWS Item* **ECUC\_Fee\_00040 :**  *Container Name* FeeBlockConfiguration

*SWS Item* **ECUC\_Fee\_00150 :**  *Name* FeeBlockNumber *Parent Container* FeeBlockConfiguration *Description* Block identifier (handle).

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ MemAccAddressAreaConfiguration ]

*Description* Configuration of block specific parameters for the Flash EEPROM

min = 2^NVM\_DATASET\_SELECTION\_BITS

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

max = 0xFFFF -2^NVM\_DATASET\_SELECTION\_BITS

<span id="page-60-0"></span>Emulation module.

Range:

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

61 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

*Link time* -- *Post-build time* --

true: Block contains immediate data.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

This reference is mutually exclusicve to FeeMemAccAddressArea.

dependency: This information is needed by the NVRAM manager

respectively the Memory Abstraction Interface to address a certain logical block. It is listed in this specification to give a complete overview over all

*Value Configuration Class Pre-compile time* X All Variants

*Description* Number of write cycles required for this block.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to the device this block is stored in.

*Type* Symbolic name reference to [ FlsGeneral ]

*Value Configuration Class Pre-compile time* X All Variants

atp.Status=obsolete

*SWS Item* **ECUC\_Fee\_00149 : (Obsolete)** 

**Tags:**

false: Block does not contain immediate data.

*Scope / Dependency* scope: ECU

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: local

*Name* FeeDeviceIndex *Parent Container* FeeBlockConfiguration

*SWS Item* **ECUC\_Fee\_00110 :**  *Name* FeeNumberOfWriteCycles *Parent Container* FeeBlockConfiguration

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Fee\_00151 :**  *Name* FeeImmediateData *Parent Container* FeeBlockConfiguration *Description* Marker for high priority data.

*Type* EcucBooleanParamDef

62 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

block related configuration parameters.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

This reference is mutually exclusicve to FeeMemAccAddressArea.

dependency: This reference is mutually exclusicve to FeeDeviceIndex.

+parameter

+parameter

+destination

FeeBlockNumber: EcucIntegerParamDef

symbolicNameValue = true

FeeImmediateData: EcucBooleanParamDef

> MemAccAddressAreaConfiguration: EcucParamConfContainerDef

MemAccAddressAreaId: EcucIntegerParamDef

lowerMultiplicity = 1 upperMultiplicity = 65535

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

+parameter

max = 65534 min = 1

This reference is mutually exclusicve to FeeDeviceIndex.

*SWS Item* **ECUC\_Fee\_00155 :**  *Name* FeeMemAccAddressArea *Parent Container* FeeBlockConfiguration

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*No Included Containers* 

FeeBlockConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

*Post-Build Variant* 

*Class* 

*Description* Reference to the MemAccAddressAreaConfiguration.

*Type* Symbolic name reference to [ MemAccAddressAreaConfiguration ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

> FeeBlockSize: EcucIntegerParamDef

FeeNumberOfWriteCycles: EcucIntegerParamDef

FeeDeviceIndex: EcucReferenceDef

requiresSymbolicNameValue = true

FlsGeneral: EcucParamConfContainerDef

FeeMemAccAddressArea: EcucReferenceDef

requiresSymbolicNameValue = true

lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

+parameter

+reference

lowerMultiplicity = 0 upperMultiplicity = 1

+destination

max = 65535 min = 1

min = 0 max = 4294967295

*Pre-compile time* X All Variants

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

**Tags:**

<span id="page-62-0"></span>63 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

**Figure 8: Overview of configuration parameters of FeeBlockConfiguration**

<span id="page-63-0"></span>**10.2Published Information**

*Parent Container* Fee

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Description* 

<span id="page-63-1"></span>**10.2.1 FeePublishedInformation**

*SWS Item* **ECUC\_Fee\_00043 :**  *Container Name* FeePublishedInformation

*SWS Item* **ECUC\_Fee\_00117 :**  *Name* FeeBlockOverhead *Parent Container* FeePublishedInformation

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Fee\_00118 :**  *Name* FeePageOverhead *Parent Container* FeePublishedInformation

*Type* EcucIntegerParamDef

64 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation

Additional published parameters not covered by CommonPublishedInformation container.

calculate the management overhead correctly.

calculate the management overhead correctly.

since they are published information.

*Description* Management overhead per logical block in bytes.

*Value Configuration Class Published Information* X All Variants

*Description* Management overhead per page in bytes.

*Value Configuration Class Published Information* X All Variants

Note that these parameters do not have any configuration class setting,

Note: If the management overhead depends on the block size or block location a formula has to be provided that allows the configurator to

Note: If the management overhead depends on the block size or block location a formula has to be provided that allows the configurator to

<span id="page-64-0"></span>**11 Not applicable requirements**

SRS\_MemHwAb\_14017)

**[SWS\_Fee\_00999]** ⌈ These requirements are not applicable to this specification. ⌋ (SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00171, SRS\_BSW\_00170, SRS\_BSW\_00380, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00323, SRS\_BSW\_00161, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00342, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_BSW\_00300, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00314, SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00304, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00330, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_BSW\_00334,

65 of 65 Document ID 286: AUTOSAR\_SWS\_FlashEEPROMEmulation