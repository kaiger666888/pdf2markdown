Ea\_SetMode() service is removed.

 Added support for buffer alignment for read and write operations. Replaced Eep by MemAcc module as lower layer API interface to Ea.

EA\_E\_INIT\_FAILED is removed

Changed Document Status from

Configuration layouts added

Introduction of runtime errors

Ea\_InvalidateBlock and in Ea\_EraseImmediateBlock

error reporting updated Updated tracing information Range / limits on main function

acceptance/rejection and related

Final to published

Set MEMIF\_BUSY in

Rules for request

changed

Editorial changes

Ea\_Cancel() service is now

asynchronous.

1 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

**Document Change History**

**Document Title** Specification of EEPROM

Abstraction

**Date Release Changed by Change Description**

Release Management

Release Management

Release

Release Management

Release Management

Release Management

Management

2021-11-25 R21-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 287

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

Error classification reworked

Parameter ranges corrected

 Requirements linked to BSW features, general and module

specific requirements

module's main function

 New configuration parameter EaMainFunctionPeriod Fls\_GetStatus returns

of function Ea\_Write

initialized

10 added

deprecated

deprecated

Editorial changes

documentation

SWS\_BSWGeneral

Published parameter

can't be found

Editorial changes

Debug support marked as obsolete

Job result clarified if requested block

Timing requirement removed from

"const" qualifier Added to prototype

MEMIF\_UNINIT if module is not

Removed chapter(s) on change

Reworked according to the new

EaMaximumBlockingTime

Configuration parameter EaIndex

Introduced parameter checks and

Handling of internal management

corresponding DET errors

Module short name changed

operations detailed

Scope attribute in tables in chapter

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

2 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

 Check fpr NULL pointer added Inter module checks detailed

 Configuration variants clarified Multiplicity of notification routines

 Job result handling re-formulated File include structure changed

EA\_MAXIMUM\_BLOCKING\_TIME

Small reformulations resulting from

Legal disclaimer revised

Legal disclaimer revised

as published parameter

 Tables in chapters 8 and 10 generated from UML model Document meta information

Small layout adaptations made

File include structure updated

Range of EA block numbers

 Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

API of initialization function adapted

table generation

extended

adapted

Initial release

corected

Description of return values clarified

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

3 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

**Disclaimer**

in writing from the publisher.

work.

4 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

7 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

**Figure 1: Module overview of memory hardware abstraction layer**

<span id="page-6-1"></span>The EEPROM Abstraction (EA) abstracts from the device specific addressing scheme and segmentation and provides the upper layers with a virtual addressing scheme and segmentation as well as a "virtually" unlimited number of erase cycles.

<span id="page-6-0"></span>**1 Introduction and functional overview**

Abstraction Layer (see [Figure 1\)](#page-6-1).

This specification describes the functionality, API and configuration of the EEPROM

8 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

*Description:*

EA EEPROM Abstraction

Mem Memory Driver MemAcc Memory Access

NvM NVRAM Manager

size.

FEE Flash EEPROM Emulation

MemIf Memory Abstraction Interface

logical address area.

NVRAM Non-volatile RAM (Random Access Memory) NVRAM block Management unit as seen by the NVRAM Manager

software (e.g. door module).

reliability of data storage.

more virtual pages.

address calculation.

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

integer multiple of the virtual page size (see [Figure 2](#page-21-0)). Virtual address Consisting of 16 bit block number and 16 bit offset inside the logical block.

contained in the AUTOSAR glossary must appear in a local glossary.

EEPROM Electrically Erasable and Programmable ROM (Read Only Memory)

LSB Least significant bit / byte (depending on context). Here it's bit.

MSB Most significant bit / byte (depending on context). Here it's bit.

Address Area Contiguous memory area in the logical address space

9 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

<span id="page-8-0"></span>**3 Related documentation**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

[4] General Requirements on SPAL AUTOSAR\_SRS\_SPALGeneral.pdf

[6] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer.pdf

[7] Specification of ECU Configuration, AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-8-2"></span>**3.2 Related standards and norms**

[2] Specification of Memory Abstraction Interface, AUTOSAR\_SWS\_MemoryAbstractionInterface.pdf

[3] Specification of Memory Access Module,

[4] Specification of Flash EEPROM Emulation, AUTOSAR\_SWS\_FlashEEPROMEmulation.pdf

AUTOSAR\_SWS\_MemoryAccess.pdf

<span id="page-8-3"></span>**3.3 Related specification**

[1] Specification of NVRAM Manager, AUTOSAR\_SWS\_NVRAMManager.doc

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

[5] Requirements on Memory Hardware Abstraction Layer

AUTOSAR\_SRS\_MemoryHWAbstractionLayer.doc

[8] Basic Software Module Description Template, AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pd

<span id="page-8-4"></span>[9] General Specification of Basic Software Modules

<span id="page-8-1"></span>**3.1 Input documents** 

AUTOSAR provides a General Specification on Basic Software modules [\[9\]](#page-8-4) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

BSW General), which is also valid for EEPROM Abstraction.

required specification for EEPROM Abstraction.

10 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

11 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-2"></span>**4.2 Applicability to car domains**

<span id="page-10-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

12 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

<span id="page-11-0"></span>**5 Dependencies to other modules**

the configuration of the NVRAM manager.

This module depends on the capabilities of the underlying EEPROM driver as well as

SWS\_Ea\_00026, SWS\_Ea\_00056, SWS\_Ea\_00072, SWS\_Ea\_00089, SWS\_Ea\_00090, SWS\_Ea\_00174

SWS\_Ea\_00097, SWS\_Ea\_00098

SWS\_Ea\_00051, SWS\_Ea\_00053, SWS\_Ea\_00054, SWS\_Ea\_00055, SWS\_Ea\_00094, SWS\_Ea\_00095, SWS\_Ea\_00141, SWS\_Ea\_00142, SWS\_Ea\_00143, SWS\_Ea\_00144, SWS\_Ea\_00145, SWS\_Ea\_00146, SWS\_Ea\_00153, SWS\_Ea\_00154

SWS\_Ea\_00085, SWS\_Ea\_00150,

SWS\_Ea\_00193, SWS\_Ea\_00195

SWS\_Ea\_00192

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00017, SWS\_Ea\_00084

13 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

<span id="page-12-0"></span>**6 Requirements traceability**

RS\_BRF\_01048 AUTOSAR module design

RS\_BRF\_01056 AUTOSAR BSW modules

RS\_BRF\_01064 AUTOSAR BSW shall

RS\_BRF\_01480 AUTOSAR shall support

RS\_BRF\_01812 AUTOSAR non-volatile

SRS\_BSW\_00005 Modules of the µC

SRS\_BSW\_00006 The source code of

SRS\_BSW\_00007 All Basic SW Modules

SRS\_BSW\_00009 All Basic SW Modules shall

SRS\_BSW\_00010 The memory consumption

SRS\_BSW\_00101 The Basic Software Module

environment

interfaces

layer modules

**Requirement Description Satisfied by**

shall support modules to cooperate in a multitasking

shall provide standardized

provide callback functions in order to access upper

software component local modes, ECU global modes, and system wide modes

memory functionality shall support the prioritization and asynchronous execution of jobs

Abstraction Layer (MCAL) may not have hard coded horizontal interfaces

software modules above the µC Abstraction Layer (MCAL) shall not be processor and compiler

written in C language shall conform to the MISRA C

be documented according to a common standard.

of all Basic SW Modules shall be documented for a defined configuration for all supported platforms.

shall be able to initialize variables and hardware in a separate initialization

dependent.

2012 Standard.

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

14 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

function

AUTOSAR Basic SW module shall be readable

Software shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

Software shall provide a hardware abstraction layer

interrupt service routines shall be done by the

drivers or modules

Operating System, complex

tested by a function defined in a common API in the

that is built inside the Basic Software Modules shall be compatible with the

strategy used in the system

Software Modules shall be

Software Modules shall only export information needed by other modules

Software Modules shall use only AUTOSAR data types instead of native C data

Modules shall be compiler and platform independent

Modules shall not define global data in their header files, but in the C file

identified by an unambiguous name

for human beings

SRS\_BSW\_00160 Configuration files of

SRS\_BSW\_00161 The AUTOSAR Basic

SRS\_BSW\_00162 The AUTOSAR Basic

SRS\_BSW\_00164 The Implementation of

SRS\_BSW\_00168 SW components shall be

SRS\_BSW\_00172 The scheduling strategy

SRS\_BSW\_00300 All AUTOSAR Basic

SRS\_BSW\_00302 All AUTOSAR Basic

SRS\_BSW\_00304 All AUTOSAR Basic

SRS\_BSW\_00305 Data types naming

types

SRS\_BSW\_00306 AUTOSAR Basic Software

SRS\_BSW\_00307 Global variables naming

SRS\_BSW\_00308 AUTOSAR Basic Software

convention

convention

Basis-SW

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00065, SWS\_Ea\_00135, SWS\_Ea\_00147, SWS\_Ea\_00148, SWS\_Ea\_00149, SWS\_Ea\_00152, SWS\_Ea\_00158, SWS\_Ea\_00159, SWS\_Ea\_00161, SWS\_Ea\_00162, SWS\_Ea\_00164, SWS\_Ea\_00165, SWS\_Ea\_00167, SWS\_Ea\_00168, SWS\_Ea\_00169, SWS\_Ea\_00170, SWS\_Ea\_00172, SWS\_Ea\_00173, SWS\_Ea\_00175, SWS\_Ea\_00176

15 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

SRS\_BSW\_00309 All AUTOSAR Basic

SRS\_BSW\_00312 Shared code shall be

SRS\_BSW\_00314 All internal driver modules

SRS\_BSW\_00321 The version numbers of

SRS\_BSW\_00323 All AUTOSAR Basic

SRS\_BSW\_00328 All AUTOSAR Basic

code

SRS\_BSW\_00330 It shall be allowed to use

SRS\_BSW\_00333 For each callback function

or not

SRS\_BSW\_00334 All Basic Software Modules

SRS\_BSW\_00336 Basic SW module shall be

SRS\_BSW\_00339 Reporting of production

SRS\_BSW\_00341 Module documentation

SRS\_BSW\_00342 It shall be possible to

Software Modules shall indicate all global data with read-only purposes by explicitly assigning the

shall separate the interrupt frame definition from the

AUTOSAR Basic Software

Software Modules shall check passed API parameters for validity

Software Modules shall avoid the duplication of

macros instead of functions where source code is used and runtime is critical

it shall be specified if it is called from interrupt context

shall provide an XML file that contains the meta data

able to shutdown

informations

relevant error status

shall contains all needed

create an AUTOSAR ECU out of modules provided as source code and modules

const keyword

service routine

Modules shall be enumerated according

specific rules

reentrant

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00096

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00092

SWS\_Ea\_00099, SWS\_Ea\_00100

SWS\_Ea\_00083, SWS\_Ea\_00117

SWS\_Ea\_00035, SWS\_Ea\_00128, SWS\_Ea\_00129, SWS\_Ea\_00130, SWS\_Ea\_00131, SWS\_Ea\_00132, SWS\_Ea\_00134, SWS\_Ea\_00136, SWS\_Ea\_00171, SWS\_Ea\_00178

SWS\_Ea\_00190, SWS\_Ea\_00191

16 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

provided as object code,

different instances of BSW drivers shall be in place

types and constants shall be placed and organized in a standard type header file

of target and compiler specific scope shall be placed and organized in a

standardized keywords of compiler specific scope shall be placed and organized in a compiler specific type and keyword

function of each AUTOSAR Basic Software Module shall be named according the defined convention

instances of configuration parameters shall be

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

provide a function to read out the version information of a dedicated module

pointer to a configuration structure as single

SRS\_BSW\_00415 Interfaces which are SWS\_Ea\_00999

implementation

parameter

single type header

even mixed

SRS\_BSW\_00347 A Naming seperation of

SRS\_BSW\_00348 All AUTOSAR standard

SRS\_BSW\_00353 All integer type definitions

header

SRS\_BSW\_00361 All mappings of not

SRS\_BSW\_00373 The main processing

SRS\_BSW\_00378 AUTOSAR shall provide a

SRS\_BSW\_00392 Parameters shall have a type

SRS\_BSW\_00401 Documentation of multiple

SRS\_BSW\_00406 A static status variable

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00414 Init functions shall have a

SRS\_BSW\_00385 List possible error

boolean type

notifications

available

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00005, SWS\_Ea\_00068, SWS\_Ea\_00075, SWS\_Ea\_00137

17 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

provided exclusively for one module shall be separated into a dedicated header file

to be initialized shall be

of the SW-C shall report error events only after the DEM is fully operational.

status information is done

AUTOSAR interfaces shall be describable with the means of the SW-C

processing functions shall not be allowed to enter a

description template shall provide means to model the defined trigger conditions of

data consistency of data which is shared between

defined and documented in

schedulable objects

BSW modules

the BSW module description template

its main processing function(s) has to be executed in a specific order

SRS\_BSW\_00429 Access to OS is restricted SWS\_Ea\_00999

separate main processing functions for read/receive and write/transmit data path

are only allowed to be called from task bodies provided by the BSW

shall allow the configuration

or sequence

configurable

within the DEM

Template

wait state

SRS\_BSW\_00426 BSW Modules shall ensure

SRS\_BSW\_00428 A BSW module shall state if

SRS\_BSW\_00427 ISR functions shall be

SRS\_BSW\_00432 Modules should have

SRS\_BSW\_00433 Main processing functions

SRS\_MemHwAb\_14001 The FEE and EA modules

Scheduler

SRS\_BSW\_00416 The sequence of modules

SRS\_BSW\_00417 Software which is not part

SRS\_BSW\_00422 Pre-de-bouncing of error

SRS\_BSW\_00423 BSW modules with

SRS\_BSW\_00424 BSW module main

SRS\_BSW\_00425 The BSW module

SWS\_Ea\_00080

SWS\_Ea\_00024

SWS\_Ea\_00021

SWS\_Ea\_00063

SWS\_Ea\_00025

SWS\_Ea\_00104

SWS\_Ea\_00104

SWS\_Ea\_00150

SWS\_Ea\_00066, SWS\_Ea\_00075

SWS\_Ea\_00007, SWS\_Ea\_00021, SWS\_Ea\_00024, SWS\_Ea\_00036,

SWS\_Ea\_00087, SWS\_Ea\_00151, SWS\_Ea\_00159, SWS\_Ea\_00181

SWS\_Ea\_00046, SWS\_Ea\_00047, SWS\_Ea\_00188, SWS\_Ea\_00189

18 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

of the alignment of the start and end addresses of

shall allow the configuration of a required number of write cycles for each logical

shall provide upper layer modules with a virtual 32bit

length for reading a block shall not be limited to a certain alignment

shall provide a conversion between the logical linear addresses and the physical

shall provide a write service that operates only on complete configured logical

memory addresses

SRS\_MemHwAb\_14012 Spreading of write access SWS\_Ea\_00079

shall not be delayed by internal management operations nor by erasing the memory area to be

shall detect possible data inconsistencies due to aborted / interrupted write

shall report possible data

shall not return inconsistent

extend the functional scope of an EEPROM driver

logical blocks

address space

boundary

block erase or write operation shall always be aligned to the virtual 64K

SRS\_MemHwAb\_14002 The FEE and EA modules

SRS\_MemHwAb\_14005 The FEE and EA modules

SRS\_MemHwAb\_14006 The start address for a

SRS\_MemHwAb\_14007 The start address and

SRS\_MemHwAb\_14009 The FEE and EA modules

SRS\_MemHwAb\_14010 The FEE and EA modules

SRS\_MemHwAb\_14013 Writing of immediate data

SRS\_MemHwAb\_14014 The FEE and EA modules

SRS\_MemHwAb\_14015 The FEE and EA modules

SRS\_MemHwAb\_14016 The FEE and EA modules

SRS\_MemHwAb\_14017 The EA module shall

blocks

written to

operations

inconsistencies

data to the caller

block

SWS\_Ea\_00999

SWS\_Ea\_00006

SWS\_Ea\_00104

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00037, SWS\_Ea\_00074, SWS\_Ea\_00091, SWS\_Ea\_00194

SWS\_Ea\_00022, SWS\_Ea\_00086, SWS\_Ea\_00158, SWS\_Ea\_00179

SWS\_Ea\_00077, SWS\_Ea\_00078, SWS\_Ea\_00088, SWS\_Ea\_00160

SWS\_Ea\_00063, SWS\_Ea\_00064, SWS\_Ea\_00065, SWS\_Ea\_00093,

19 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

SRS\_MemHwAb\_14018 The FEE module shall

SRS\_MemHwAb\_14026 The block numbers 0x0000

SRS\_MemHwAb\_14028 The FEE and EA modules

SRS\_MemHwAb\_14029 The FEE and EA modules

SRS\_MemHwAb\_14031 The FEE and EA modules

SRS\_MemHwAb\_14032 The FEE and EA modules

SRS\_SPAL\_00157 All drivers and handlers of

SRS\_SPAL\_12063 All driver modules shall

SRS\_SPAL\_12064 All driver modules shall

SRS\_SPAL\_12067 All driver modules shall set

SRS\_SPAL\_12068 The modules of the MCAL

SRS\_SPAL\_12069 All drivers of the SPAL that

SRS\_SPAL\_12077 All drivers shall provide a

SRS\_SPAL\_12078 The drivers shall be coded

mode

operation

used

extend the functional scope of an internal flash driver

and 0xFFFF shall not be

shall provide a service to invalidate a logical block

shall provide a read service that allows reading all or part of a logical block

shall provide a service that allows canceling an ongoing asynchronous

shall provide an erase service that operates only on complete logical blocks containing immediate data

the AUTOSAR Basic Software shall implement notification mechanisms of drivers and handlers

only support raw value

raise an error if the change of the operation mode leads to degradation of running operations

their wake-up conditions depending on the selected

shall be initialized in a defined sequence

wake up from a wake-up interrupt shall report the

operation mode

wake-up reason

in a way that is most

non blocking implementation

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

SWS\_Ea\_00999

20 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

efficient in terms of memory and runtime resources

accessed by its handler or

only initialize the configured

responsible for resetting the interrupt flags and calling the according notification

implement an interface for

driver modules shall allow the configuration of specific module parameter types at

initialized by MCAL drivers and/or the MCU driver

initialization of controller registers shall apply to all driver implementations

settings shall be published

settings shall be combined

and forwarded

SRS\_SPAL\_12092 The driver's API shall be

SRS\_SPAL\_12125 All driver modules shall

SRS\_SPAL\_12163 All driver modules shall

SRS\_SPAL\_12263 The implementation of all

SRS\_SPAL\_12265 Configuration data shall be

SRS\_SPAL\_12267 Wakeup sources shall be

SRS\_SPAL\_12461 Specific rules regarding

SRS\_SPAL\_12462 The register initialization

SRS\_SPAL\_12463 The register initialization

SRS\_SPAL\_12129 The ISRs shall be

manager

resources

function

link time

kept constant

de-initialization

21 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

EA\_VIRTUAL\_PAGE\_SIZE). ⌋(SRS\_MemHwAb\_14001)

**[SWS\_Ea\_00137]** ⌈ The EEPROM Abstraction (EA) shall only accept one job at a time, i.e. the module shall not provide a queue for pending jobs (that's the job of the

*Note: Since the NvM is the only caller for this module and in order to keep this module reasonably small, the modules functions shall not check, whether the module is currently busy or not. It is the responsibility of the NvM to serialize the pending jobs* 

The EEPROM Abstraction (EA) provides upper layers with a 32bit virtual linear address space and uniform segmentation scheme. This virtual 32bit addresses

 a 16bit block number – allowing a (theoretical) number of 65536 logical blocks a 16bit block offset – allowing a (theoretical) block size of 64Kbyte per block

The 16bit block number represents a configurable (virtual) paging mechanism. The values for this address alignment can be derived from that of the underlying EEPROM driver and device. This virtual paging is configurable via the parameter

**[SWS\_Ea\_00075]** ⌈ The configuration of the Ea module shall be such that the virtual page size (defined in EA\_VIRTUAL\_PAGE\_SIZE) is an integer multiple of the physical page size, i.e. it is not allowed to configure a smaller virtual page than the

*The size of a virtual page is configured to be eight bytes, thus the address alignment is eight bytes. The logical block with block number 1 is placed at physical address x. The logical block with the block number 2 then would be placed at x+8, block number* 

*Note: This specification requirement allows the physical start address of a logical block to be calculated rather than making a lookup table necessary for the address* 

**[SWS\_Ea\_00005]** ⌈ Each configured logical block shall take up an integer multiple of the configured virtual page size (see also Chapter 10.2.3, configuration parameter

actual physical page size. ⌋(SRS\_MemHwAb\_14001, SRS\_MemHwAb\_14005)

*and only start a new job after the previous one has been finished or canceled.*

<span id="page-20-0"></span>**7 Functional specification**

NVRAM Manager). ⌋(SRS\_MemHwAb\_14001)

<span id="page-20-2"></span>**7.1.1 Addressing scheme and segmentation**

<span id="page-20-1"></span>**7.1 General behavior**

consists of

*Example:*

*mapping.*

EA\_VIRTUAL\_PAGE\_SIZE.

*3 would be placed at x+16.*

Physical address space Page size: 8 Bytes

100 Bytes

38 Bytes

32 Bytes

<span id="page-21-0"></span>22 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

**Figure 2: Virtual vs. physical memory layout**

Note: Sizes not shown to scale

*Example: If the virtual page size is configured to be eight bytes, logical blocks can be* 

**[SWS\_Ea\_00068]** ⌈ Logical blocks must not overlap each other and must not be

*Example: The address alignment / virtual paging is configured to be eight bytes by setting the parameter* EA\_VIRTUAL\_PAGE\_SIZE *accordingly. The logical block number 1 is configured to have a size of 32 bytes (see* [Figure 2](#page-21-0)*). This logical block would use exactly 4 virtual pages. The next logical block thus would get the block number 5, since block numbers 2, 3 and 4 are "blocked" by the first logical block. This second block is configured to have a size of 100 bytes, taking up 13 virtual pages and leaving 4 bytes of the last page unused. The next available logical block* 

*of size 8, 16, 24, 32, … bytes but not e.g. 10, 20, 50, … bytes.*

contained within one another. ⌋(SRS\_MemHwAb\_14001)

Block 1

100 Bytes

32 Bytes

Virtual address space Page size: 64 KBytes

Block 2

38 Bytes

Block 3

*number thus would be 17.*

16 Bit Block Number

16 Bit Block Offset

AUTOSAR CP R21-11

Block #1 with 32 byte uses 4 pages, no internal residue

Block #5 with 100 byte uses 13 pages, 4 byte internal residue

Block #17 with 38 byte uses 5 pages, 2 byte internal residue

**[SWS\_Ea\_00006]** ⌈ The block numbers 0x0000 and 0xFFFF shall not be configurable for a logical block (see chapter 10.2.3, EaBlockNumber for details).

**[SWS\_Ea\_00007]** ⌈ Depending on the implementation of the EA module and the exact address format used, the functions of the EA module shall combine the 16bit block number and 16bit block offset to derive the physical EEPROM address needed

*Note: The exact address format needed by the underlying EEPROM driver and therefore the mechanism how to derive the physical EEPROM address from the given 16bit block number and 16bit block offset depends on the EEPROM device and the implementation of the EEPROM device driver and can therefore not be specified* 

**[SWS\_Ea\_00066]** ⌈ Only those bits of the 16bit block number, that do not denote a specific dataset or redundant copy shall be used for address calculation.

*Note: Since this information is needed by the NVRAM manager, the number of bits to encode this can be configured for the NVRAM manager with the parameter* 

*Example: Dataset information is configured to be encoded in the four LSB's of the 16bit block number (allowing for a maximum of 16 datasets per NVRAM block and a total of 4094 NVRAM blocks). An implementer decides to store all datasets of a logical block directly adjacent and using the length of the block and a pointer to access each dataset. To calculate the start address of the block (the address of the first dataset) she/he uses only the 12 MSB's, to access a specific dataset she/he adds the size of the block multiplied by the dataset index (the four LSB's) to this start* 

for the underlying EEPROM driver. ⌋(SRS\_MemHwAb\_14009)

⌋(SRS\_MemHwAb\_14026)

<span id="page-22-0"></span>**7.1.2 Address calculation**

*in this document.*

*address (*[Figure 3](#page-23-1)*).*

⌋(SRS\_MemHwAb\_14005)

*NVM\_DATASET\_SELECTION\_BITS.*

23 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

NVM\_DATASET\_SELECTION\_BITS configured to be four (bits), leaving twelve bit for the block number. Each logical block thus can be subdivided

> "indexed" addressing

in up to 16 datasets.

Dataset index

Block number

Address conversion

<span id="page-23-1"></span><span id="page-23-0"></span>**7.1.3 Limitation of erase / write cycles**

module. ⌋(SRS\_MemHwAb\_14002)

EaNumberOfWriteCycles. ⌋(SRS\_MemHwAb\_14012)

100 Bytes

Data set 2

Data set 3

Data set 1

Data set 0

24 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

**Figure 3: Block number and dataset index**

**[SWS\_Ea\_00079]** ⌈ The configuration of the Ea module shall define the expected number of erase/write cycles for each logical block in the configuration parameter

**[SWS\_Ea\_00080]** ⌈ If the underlying EEPROM device or device driver does not provide at least the configured number of erase/write cycles per physical memory cell (given in the parameter EepAllowedWriteCycles), the EA module shall provide mechanisms to spread the erase/ write access such that the physical device is not overstressed. This shall also apply to all management data used internally by the EA

*Example: The logical block number 1 is configured for an expected 500.000 write cycles, the underlying EEPROM device and device driver are only specified for 100.000 erase cycles. In this case the EA module has to provide (at least) five separate memory areas and alternate the access between those areas internally, so that each physical memory location is only erased for a maximum of the specified* 

Blocks, containing immediate data, have to be written instantaneously, i.e. such blocks shall be writable without the need, to first erase the corresponding memory area (e.g. by using pre-erased memory). An ongoing lower priority read / erase / write or compare job shall be canceled by the NVRAM manager before immediate data is

*Note: A running operation on the hardware (e.g. writing one page or erasing one sector) can usually not be aborted once it has been started. The maximum time of the longest hardware operation thus has to be accepted as delay even for immediate* 

*Example: Three blocks with 10 bytes each have been configured for immediate data. The EA module / configuration tool reserves these 30 bytes (plus the implementation specific overhead per block / page if needed) for use by this immediate data only.* 

*Now, the NVRAM manager has requested the EA module to write a data block of 100 bytes. While this block is being written a situation occurs that one (or several) of the immediate data blocks need to be written. Therefore the NVRAM manager cancels the ongoing write request and subsequently issues the write request for the (first) block containing immediate data. The cancelation of the ongoing write request is performed synchronously by the EA module and the underlying EEPROM driver that is the write request for the immediate data can be started without any further delay. However, before the first bytes of immediate data can be written, the EA module respectively the underlying EEPROM driver have to wait for the end of an ongoing hardware access from the previous write request (e.g. writing of a page, erasing of a* 

*That is this memory area shall not be used for storage of other data blocks.* 

*100.000 cycles.*

written.

*data.*

<span id="page-24-0"></span>**7.1.4 Handling of "immediate" data**

*sector, transfer via SPI, …).* 

<span id="page-24-1"></span>**7.1.5 Managing block consistency information**

block's contents. ⌋(SRS\_MemHwAb\_14014)

25 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

<span id="page-24-2"></span>**[SWS\_Ea\_00046]** ⌈ The Ea module shall manage for each block the information, whether this block is "correct" from the point of view of the EA module or not. This consistency information shall only concern the internal handling of the block, not the

. Upon the successful end of the block

<span id="page-25-4"></span>**[SWS\_Ea\_00047]** ⌈ When a block write operation is started the EA module shall

write operation, the EA module shall mark the block as consistent (again).

*Note: This internal management information should not be mixed up with the validity information of a block which can be manipulated by using the Ea\_InvalidateBlock service, i.e. the EA module shall be able to distinguish between an inconsistent block* 

*Type of error Related error code Error value*

API service called while module is not (yet) initialized EA\_E\_UNINIT 0x01

API service called with invalid block number EA\_E\_INVALID\_BLOCK\_NO 0x02

API service called with invalid block offset EA\_E\_INVALID\_BLOCK\_OFS 0x03

API service called with invalid pointer argument EA\_E\_PARAM\_POINTER 0x04

API service called with invalid block length information EA\_E\_INVALID\_BLOCK\_LEN 0x05

*and a block that has been deliberately invalidated by the upper layer.*

[SWS\_Ea\_00197]⌈The Ea shall align internal buffers to the

[SWS\_Ea\_00198]⌈The Ea shall align read request to the

mark the corresponding block as inconsistent<sup>1</sup>

⌋(SRS\_MemHwAb\_14014)

<span id="page-25-0"></span>**7.1.6 Buffer Alignment**

EaBufferAlignmentValueRef.⌋()

EaMinimumReadPageSize.⌋()

<span id="page-25-2"></span><span id="page-25-1"></span>**7.2 Error classification**

**7.2.1 Development Errors**

**[SWS\_Ea\_91001]**⌈

**7.2.2 Runtime Errors**

**[SWS\_Ea\_91002]**⌈

shall be avoided.

<span id="page-25-3"></span>⌋()

26 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

<sup>1</sup> This does not necessarily mean a write operation on the physical device. If there are other means to detect the consistency of a logical block, changing the management information stored with the block

*Type of error Related error code Error value*

27 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

API service called while module is busy EA\_E\_BUSY 0x06

Ea\_Cancel called while no job was pending EA\_E\_INVALID\_CANCEL 0x08

⌋()

<span id="page-26-0"></span>**7.2.3 Transient Faults**

<span id="page-26-1"></span>There are no transient faults.

**7.2.4 Production Errors**

<span id="page-26-2"></span>There are no production errors.

**7.2.5 Extended Production Errors**

There are no extended production errors.

28 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

*Type* --

*Comment* --

<span id="page-27-0"></span>**8 API specification**

*Module Header File Imported Type*

MemAcc.h MemAcc\_AddressAreaIdType (draft)

MemAcc.h MemAcc\_AddressType (draft)

MemAcc.h MemAcc\_JobResultType (draft)

MemIf.h MemIf\_JobResultType (obsolete)

**[SWS\_Ea\_00117]** ⌈ The types mentioned in SWS\_Ea\_00083 shall not be changed

or extended for a specific EA module or hardware platform. ⌋(SRS\_BSW\_00392)

MemAcc.h MemAcc\_LengthType (draft)

MemIf.h MemIf\_ModeType (obsolete)

MemIf.h MemIf\_StatusType

Std\_Types.h Std\_VersionInfoType

Std\_Types.h Std\_ReturnType

implementation specific

*Description* Configuration data structure of the Ea module.

MemAcc.h MemAcc\_DataType (draft)

<span id="page-27-1"></span>**8.1 Imported Types**

**[SWS\_Ea\_00083]**⌈

MemAcc

MemIf

Std

⌋(SRS\_BSW\_00392)

<span id="page-27-2"></span>**8.2 Type definitions**

*Name* Ea\_ConfigType

*Kind* Structure

*Available via* Ea.h

⌋(SRS\_BSW\_00414)

**[SWS\_Ea\_00190]**⌈

*Elements*

<span id="page-28-0"></span>**8.3 Function definitions**

*Service Name* Ea\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Ea.h

⌋(SRS\_BSW\_00101)

NULL\_PTR value.

⌋(SRS\_BSW\_00414)

set NULL\_PTR value.

⌋(SRS\_BSW\_00101)

*running operation of the EA module.*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

void Ea\_Init (

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

*Description* Initializes the EEPROM abstraction module.

)

const Ea\_ConfigType\* ConfigPtr

[**SWS\_Ea\_00191**]⌈ The configuration pointer ConfigPtr shall always have a

Note: the Configuration pointer ConfigPtr is currently not used and shall therefore be

**[SWS\_Ea\_00017]** ⌈ The function Ea\_Init shall shall set the module state from MEMIF\_UNINIT to MEMIF\_BUSY\_INTERNAL once it starts the module's initialization.

**[SWS\_Ea\_00128]** ⌈ If initialization is finished within Ea\_Init, the function Ea\_Init shall set the module state from MEMIF\_BUSY\_INTERNAL to MEMIF\_IDLE once

initialization has been successfully finished. ⌋(SRS\_BSW\_00406)

<span id="page-28-1"></span>**8.3.1 Ea\_Init**

*Syntax*

**[SWS\_Ea\_00084]**⌈

29 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

*Note: The Ea module's environment shall not call the function Ea\_Init during a* 

30 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

[**SWS\_Ea\_00192**]{OBSOLETE} ⌈ The function Ea\_SetMode shall check if the module state is MEMIF\_IDLE or MEMIF\_BUSY\_INTERNAL. If this is the case the

<span id="page-29-0"></span>**8.3.2 Ea\_SetMode**

*Syntax*

**[SWS\_Ea\_00085]**{OBSOLETE} ⌈

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Ea.h

⌋(SRS\_MemHwAb\_14017, RS\_BRF\_01480)

⌋(RS\_BRF\_01480)

⌋(SRS\_BSW\_00406)

mode switch. ⌋(SRS\_BSW\_00323)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Service Name* Ea\_SetMode (obsolete)

)

void Ea\_SetMode ( MemIf\_ModeType Mode

*Parameters (in)* Mode Desired mode for the underlying EEPROM driver

*Description* Function to switch the mode of the underlying EEPROM Driver

**[SWS\_Ea\_00150]**{OBSOLETE} ⌈ The function Ea\_SetMode shall be enabled / disabled via the pre-compile time parameter EaSetModeSupported such that the function is completely removed from the code if it is disabled.

**[SWS\_Ea\_00129]**{OBSOLETE} ⌈ If development error detection is enabled for the module: the function Ea\_SetMode shall check if the module state is MEMIF\_UNINIT. If this is the case, the function Ea\_SetMode shall raise the development error EA\_E\_UNINIT and return to the caller without executing the mode switch.

**[SWS\_Ea\_00165]**{OBSOLETE} ⌈ The function Ea\_SetMode shall check if the module state is MEMIF\_BUSY. If this is the case, the function Ea\_SetMode shall raise the runtime error EA\_E\_BUSY and return to the caller without executing the

**Tags:** atp.Status=obsolete

module shall accept the mode change request. The mode change shall be executed asynchronously in the module's main function as soon as the module has finished the

<span id="page-30-0"></span>**[SWS\_Ea\_00193]** {OBSOLETE} ⌈ The Ea module shall execute the mode change

request asynchronously within the Ea module's main function.⌋(RS\_BRF\_01812)

BlockNumber Number of logical block, also denoting start address of that

E\_OK: The requested job has been accepted by the module. E\_NOT\_OK: The requested job has not been accepted by the

block in EEPROM.

BlockOffset Read address offset inside the block

Length Number of bytes to read

EA module.

*Description* Reads Length bytes of block Blocknumber at offset BlockOffset into the buffer

Std\_ReturnType Ea\_Read ( uint16 BlockNumber, uint16 BlockOffset, uint8\* DataBufferPtr,

uint16 Length

*Parameters (out)* DataBufferPtr Pointer to data buffer

DataBufferPtr.

internal management operation.

⌋(RS\_BRF\_01480)

<span id="page-30-1"></span>**8.3.3 Ea\_Read**

*Syntax*

**[SWS\_Ea\_00086]**⌈

*Service Name* Ea\_Read

*Service ID [hex]* 0x02

*Parameters (in)*

*Parameters* 

*(inout)* None

*Available via* Ea.h

⌋(SRS\_MemHwAb\_14029)

SRS\_MemHwAb\_14009)

*Return value* Std\_Return-

Type

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

)

31 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

**[SWS\_Ea\_00021]** ⌈ The function Ea\_Read shall take the block number and offset

and calculate the corresponding memory read address. ⌋(SRS\_MemHwAb\_14007,

*Note: The address offset and length parameter can take any value within the given types range, this allows reading of an arbitrary number of bytes from an arbitrary* 

**[SWS\_Ea\_00072]** ⌈ The EA module shall execute the read operation asynchronously

**[SWS\_Ea\_00022]** ⌈ If the current module status is MEMIF\_IDLE or if the current module status is MEMIF\_BUSY INTERNAL, the function Ea\_Read shall accept the read request, copy the given / computed parameters to module internal variables, initiate a read job, set the EA module status to MEMIF\_BUSY, set the job result to

<span id="page-31-5"></span>[SWS\_Ea\_00179] ⌈ If the current module status is MEMIF\_UNINIT or MEMIF\_BUSY, the function Ea\_Read shall reject the job request and return with E\_NOT\_OK.

<span id="page-31-0"></span>**[SWS\_Ea\_00130]** ⌈ If development error detection for the module EA is enabled: the function Ea\_Read shall check if the module state is MEMIF\_UNINIT. If this is the case, the function Ea\_Read shall reject the read request, raise the development error

<span id="page-31-2"></span>**[SWS\_Ea\_00167]** ⌈ The function Ea\_Read shall check if the module state is MEMIF\_BUSY. If this is the case, the function Ea\_Read shall reject the read request, raise the runtime error EA\_E\_BUSY and return with E\_NOT\_OK. ⌋(SRS\_BSW\_00323)

<span id="page-31-1"></span>**[SWS\_Ea\_00147]** ⌈ If development error detection is enabled for the module: the function Ea\_Read shall check whether the given block number is valid (i.e. inside the configured range). If this is not the case, the function Ea\_Read shall reject the read request, raise the development error EA\_E\_INVALID\_BLOCK\_NO and return

<span id="page-31-3"></span>**[SWS\_Ea\_00168]** ⌈ If development error detection is enabled for the module: the function Ea\_Read shall check that the given block offset is valid (i.e. that it is less than the block length configured for this block). If this is not the case, the function Ea\_Read shall reject the read request, raise the development error

EA\_E\_INVALID\_BLOCK\_OFS and return with E\_NOT\_OK. ⌋(SRS\_BSW\_00323)

MEMIF\_JOB\_PENDING and return with E\_OK.⌋(SRS\_MemHwAb\_14029)

EA\_E\_UNINIT and return with E\_NOT\_OK. ⌋(SRS\_BSW\_00406)

within the EA module's main function. ⌋(RS\_BRF\_01048)

*address inside a logical block.*

⌋(SRS\_MemHwAb\_14029)

E\_NOT\_OK. ⌋(SRS\_BSW\_00323)

32 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

<span id="page-31-4"></span>**[SWS\_Ea\_00169]** ⌈ If development error detection is enabled for the module: the function Ea\_Read shall check that the given length information is valid, i.e. that the requested length information plus the block offset do not exceed the block end address (block start address plus configured block length). If this is not the case, the

function Ea\_Read shall reject the read request, raise the development error

<span id="page-32-1"></span>**[SWS\_Ea\_00170]** ⌈ If development error detection is enabled for the module: the function Ea\_Read shall check that the given data pointer is valid (i.e. that it is not NULL). If this is not the case, the function Ea\_Read shall reject the read request, raise the development error EA\_E\_PARAM\_POINTER and return with E\_NOT\_OK.

**[SWS\_Ea\_00158]** ⌈ If a read request is rejected by the function Ea\_Read, i.e. requirements [SWS\\_Ea\\_00130,](#page-31-0) [SWS\\_Ea\\_00147,](#page-31-1) [SWS\\_Ea\\_00167,](#page-31-2) [SWS\\_Ea\\_00168,](#page-31-3) [SWS\\_Ea\\_00169,](#page-31-4) [SWS\\_Ea\\_00170](#page-32-1) or [SWS\\_Ea\\_00179](#page-31-5) apply, the function Ea\_Read shall not change the current module status or job result. ⌋(SRS\_MemHwAb\_14029,

> Std\_ReturnType Ea\_Write ( uint16 BlockNumber,

const uint8\* DataBufferPtr

DataBufferPtr Pointer to data buffer

EA module.

*Description* Writes the contents of the DataBufferPtr to the block BlockNumber.

EA\_E\_INVALID\_BLOCK\_LEN and return with E\_NOT\_OK. ⌋(SRS\_BSW\_00323)

⌋(SRS\_BSW\_00323)

SRS\_BSW\_00323)

<span id="page-32-0"></span>**8.3.4 Ea\_Write**

*Syntax*

**[SWS\_Ea\_00087]**⌈

*Service Name* Ea\_Write

*Service ID [hex]* 0x03

*(inout)* None

*Parameters (out)* None

*Available via* Ea.h

⌋(SRS\_MemHwAb\_14010)

*Return value* Std\_Return-

Type

*Parameters (in)*

*Parameters* 

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

)

33 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

BlockNumber Number of logical block, also denoting start address of that

E\_OK: The requested job has been accepted by the module. E\_NOT\_OK: The requested job has not been accepted by the

block in EEPROM.

**[SWS\_Ea\_00024]** ⌈ The function Ea\_Write shall take the block number and calculate the corresponding memory write address. The block offset shall be fixed to zero for this address calculation. ⌋(SRS\_MemHwAb\_14006,

**[SWS\_Ea\_00151]** ⌈ The function Ea\_Write shall set the length parameter for the

<span id="page-33-4"></span>**[SWS\_Ea\_00181]** ⌈ If the current module status is MEMIF\_UNINIT or MEMIF\_BUSY, the function Ea\_Write shall reject the job request and return with E\_NOT\_OK.

**[SWS\_Ea\_00026]** ⌈ The EA module shall execute the write job of the function

Ea\_Write asynchronously within the EA module's main function. ⌋(RS\_BRF\_01048)

<span id="page-33-0"></span>**[SWS\_Ea\_00131]** ⌈ If development error detection for the module EA is enabled: the function Ea\_Write shall check if the module state is MEMIF\_UNINIT. If this is the case, the function Ea\_Write shall reject the write request, raise the development

<span id="page-33-1"></span>**[SWS\_Ea\_00171]** ⌈ The function Ea\_Write shall check if the module state is MEMIF\_BUSY. If this is the case, the function Ea\_Write shall reject the write request, raise the runtime error EA\_E\_BUSY and return with E\_NOT\_OK.

<span id="page-33-2"></span>**[SWS\_Ea\_00148]** ⌈ If development error detection for the module EA is enabled: the function Ea\_Write shall check whether the given block number is valid (i.e. inside the configured range). If this is not the case, the function Ea\_Write shall reject the write request, raise the development error EA\_E\_INVALID\_BLOCK\_NO and return

write job to the length configured for this logical block. ⌋(SRS\_MemHwAb\_14010)

**[SWS\_Ea\_00025]** ⌈ If the current module status is MEMIF\_IDLE or if the current module status is MEMIF\_BUSY INTERNAL, the function Ea\_Write shall accept the write request, copy the given / computed parameters to module internal variables, initiate a write job, set the EA module status to MEMIF\_BUSY, set the job result to

MEMIF\_JOB\_PENDING and return with E\_OK.⌋(SRS\_MemHwAb\_14013)

error EA\_E\_UNINIT and return with E\_NOT\_OK. ⌋(SRS\_BSW\_00406)

SRS\_MemHwAb\_14009)

⌋(SRS\_MemHwAb\_14010)

⌋(SRS\_BSW\_00406)

with E\_NOT\_OK. ⌋(SRS\_BSW\_00323)

34 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

<span id="page-33-3"></span>**[SWS\_Ea\_00172]** ⌈ If development error detection is enabled for the module: the function Ea\_Write shall check that the given data pointer is valid (i.e. that it is not NULL). If this is not the case, the function Ea\_Write shall reject the write request,

raise the development error EA\_E\_PARAM\_POINTER and return with E\_NOT\_OK.

**[SWS\_Ea\_00159]** ⌈ If a write request is rejected by the function Ea\_Write, i.e. requirements [SWS\\_Ea\\_00131,](#page-33-0) [SWS\\_Ea\\_00171,](#page-33-1) [SWS\\_Ea\\_00148,](#page-33-2) [SWS\\_Ea\\_00172](#page-33-3) or [SWS\\_Ea\\_00181](#page-33-4) apply, the function Ea\_Write shall not change the current

module status or job result. ⌋(SRS\_MemHwAb\_14010, SRS\_BSW\_00323)

void Ea\_Cancel (

 void )

*Description* Cancels the ongoing asynchronous operation.

⌋(SRS\_BSW\_00323)

<span id="page-34-0"></span>**8.3.5 Ea\_Cancel**

**[SWS\_Ea\_00088]**⌈

*Syntax*

*Service Name* Ea\_Cancel

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x04

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Ea.h

⌋(SRS\_MemHwAb\_14031)

⌋(SRS\_MemHwAb\_14031)

35 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

**[SWS\_Ea\_00132]** ⌈ If development error detection for the module EA is enabled: the function Ea\_Cancel shall check if the module state is MEMIF\_UNINIT. If this is the case, the function Ea\_Cancel shall raise the development error EA\_E\_UNINIT and

**[SWS\_Ea\_00077]** ⌈ If the current module status is MEMIF\_BUSY (i.e. the request to cancel a pending job is accepted by the function Ea\_Cancel), the function Ea\_Cancel shall call the cancel function of the underlying EEPROM driver.

return to the caller without changing any internal variables. ⌋(SRS\_BSW\_00406)

**[SWS\_Ea\_00078]** ⌈ If the current module status is MEMIF\_BUSY (i.e. the request to cancel a pending job is accepted by the function Ea\_Cancel), the function Ea\_Cancel shall reset the EA module's internal variables to make the module ready for a new job request. I.e. the function Ea\_Cancel shall set the job result to MEMIF\_JOB\_CANCELED and the module status to MEMIF\_IDLE.

**[SWS\_Ea\_00160]** ⌈ If the current module status is not MEMIF\_BUSY (i.e. the request to cancel a pending job is rejected by the function Ea\_Cancel), the function Ea\_Cancel shall not change the current module status or job result.

**[SWS\_Ea\_00173]** ⌈ If the current module status is not MEMIF\_BUSY (i.e. there is no job to cancel and therefore the request to cancel a pending job is rejected by the function Ea\_Cancel), the function Ea\_Cancel shall raise the runtime error

⌋(SRS\_MemHwAb\_14031)

⌋(SRS\_MemHwAb\_14031)

<span id="page-35-0"></span>**8.3.6 Ea\_GetStatus**

*Service ID [hex]* 0x05

*Parameters (in)* None

*(inout)* None

*(out)* None

*Return value* MemIf\_-

*Available via* Ea.h

*Parameters* 

*Parameters* 

*Service Name* Ea\_GetStatus

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

 void )

StatusType

*Description* Service to return the Status.

**[SWS\_Ea\_00089]**⌈

*Syntax*

EA\_E\_INVALID\_CANCEL. ⌋(SRS\_BSW\_00323)

MemIf\_StatusType Ea\_GetStatus (

36 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

internal management operations.

MEMIF\_UNINIT: The EA module has not been initialized (yet).

MEMIF\_BUSY\_INTERNAL: The EA module is currently busy with

MEMIF\_IDLE: The EA module is currently idle. MEMIF\_BUSY: The EA module is currently busy.

37 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

currently being executed.

MEMIF\_JOB\_OK: The last job has been finished successfully. MEMIF\_JOB\_PENDING: The last job is waiting for execution or

**[SWS\_Ea\_00034]** ⌈ The function Ea\_GetStatus shall return MEMIF\_UNINIT if the

**[SWS\_Ea\_00156]** ⌈ The function Ea\_GetStatus shall return MEMIF\_IDLE if the module is neither processing a request from the upper layer nor is it doing an internal

**[SWS\_Ea\_00157]** ⌈ The function Ea\_GetStatus shall return MEMIF\_BUSY if it is

MEMIF\_BUSY\_INTERNAL, if an internal management operation is currently ongoing.

*Note: Internal management operation may e.g. be a re-organization of the used EEPROM memory (garbage collection). This may imply that the underlying device* 

MemIf\_JobResultType Ea\_GetJobResult (

⌋(RS\_BRF\_01048)

management operation. ⌋()

⌋()

module has not (yet) been initialized. ⌋()

*driver is – at least temporarily – busy.*

<span id="page-36-0"></span>**8.3.7 Ea\_GetJobResult**

*Service Name* Ea\_GetJobResult

 void )

**[SWS\_Ea\_00090]**⌈

*[hex]* 0x06

*(in)* None

*(inout)* None

*(out)* None

*Return value* MemIf\_Job-

ResultType

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

currently processing a request from the upper layer. ⌋()

**[SWS\_Ea\_00073]** ⌈ The function Ea\_GetStatus shall return

MEMIF\_JOB\_CANCELED: The last job has been canceled

MEMIF\_BLOCK\_INCONSISTENT: The requested block is

MEMIF\_BLOCK\_INVALID: The requested block has been invalidated, the requested operation can not be performed.

inconsistent, it may contain corrupted data.

**[SWS\_Ea\_00134]** ⌈ If development error detection for the module EA is enabled: the function Ea\_GetJobResult shall check if the module state is MEMIF\_UNINIT. If this is the case, the function Ea\_GetJobResult shall raise the development error

**[SWS\_Ea\_00035]** ⌈The function Ea\_GetJobResult shall return the status of the

**[SWS\_Ea\_00174]** ⌈ Only those jobs which have been requested directly by the upper layer shall have influence on the job result returned by the function Ea\_GetJobResult. I.e. jobs which are issued by the EA module itself in the course

of internal management operations shall not alter the job result. ⌋(RS\_BRF\_01048)

*Note: To facilitate this, the EA module may have to implement a second set of local* 

*Note: Internal management operations (e.g. "garbage collection") will only be invoked in the context of jobs requested from the NvM. Whether they have to be done before or after the requested job is the decision of the modules implementor and shall not be* 

EA\_E\_UNINIT and return with MEMIF\_JOB\_FAILED. ⌋(SRS\_BSW\_00406)

last job requested by the NVRAM manager. ⌋(SRS\_BSW\_00406)

MEMIF\_JOB\_FAILED: The last job was not finished successfully

(which means it failed).

(it failed).

*Description* Service to return the JobResult.

*variables to store the data for internal jobs.*

*detailed in this specification.*

<span id="page-37-0"></span>**8.3.8 Ea\_InvalidateBlock**

*Service Name* Ea\_InvalidateBlock

)

*Sync/Async* Asynchronous

**[SWS\_Ea\_00091]**⌈

*Service ID [hex]* 0x07

*Syntax*

*Available via* Ea.h

⌋(RS\_BRF\_01048)

38 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

Std\_ReturnType Ea\_InvalidateBlock (

uint16 BlockNumber

Number of logical block, also denoting start address of that block

E\_OK: The requested job has been accepted by the module. E\_NOT\_OK - only if DET is enabled: The requested job has not

been accepted by the EA module.

**[SWS\_Ea\_00036]** ⌈ The function Ea\_InvalidateBlock shall take the block number and calculate the corresponding memory block address.

**[SWS\_Ea\_00037]** ⌈ Depending on implementation, the function Ea\_InvalidateBlock shall invalidate the block <BlockNumber> by either calling the erase function of the underlying device driver or changing some module internal

*Note: How exactly the requested block is invalidated depends on the module's implementation and will not be further detailed in this specification. The internal management information has to be stored in NV memory since it has to be resistant against resets. What this information is and how it is stored is not further detailed by* 

<span id="page-38-0"></span>**[SWS\_Ea\_00135]** ⌈ If development error detection for the module Ea is enabled: the function Ea\_InvalidateBlock shall check if the module state is MEMIF\_UNINIT. If this is the case, the function Ea\_InvalidateBlock shall reject the invalidation request, raise the development error EA\_E\_UNINIT and return with E\_NOT\_OK.

<span id="page-38-1"></span>**[SWS\_Ea\_00175]** ⌈ The function Ea\_InvalidateBlock shall check if the module state is MEMIF\_BUSY. If this is the case, the function Ea\_InvalidateBlock shall reject the invalidation request, raise the runtime error EA\_E\_BUSY and return with

management information accordingly. ⌋(SRS\_MemHwAb\_14028)

39 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

*Reentrancy* Non Reentrant

Number

Type

*Description* Invalidates the block BlockNumber.

in EEPROM.

*Parameters (in)* Block

*(inout)* None

*(out)* None

*Available via* Ea.h

⌋(SRS\_MemHwAb\_14028)

⌋(SRS\_MemHwAb\_14009)

*this specification.*

⌋(SRS\_BSW\_00323)

E\_NOT\_OK. ⌋(SRS\_BSW\_00323)

*Return value* Std\_Return-

*Parameters* 

*Parameters* 

[**SWS\_Ea\_00194**]⌈ The function Ea\_InvalidateBlock shall check if the module state is MEMIF\_IDLE or MEMIF\_BUSY\_INTERNAL. If this is the case the module shall accept the invalidation request, set the Ea module status to MEMIF\_BUSY, set the job result to MEMIF\_JOB\_PENDING and return E\_OK to the caller.⌋

[**SWS\_Ea\_00195**]⌈ The Ea module shall execute the block invalidation request

<span id="page-39-1"></span>**[SWS\_Ea\_00149]** ⌈ If development error detection for the module EA is enabled: the function Ea\_InvalidateBlock shall check whether the given block number is valid (i.e. it has been configured). If this is not the case, the function Ea\_InvalidateBlock shall reject the request, raise the development error

**[SWS\_Ea\_00161]** ⌈ If an invalidation request is rejected by the function Ea\_InvalidateBlock, i.e. requirements [SWS\\_Ea\\_00135,](#page-38-0) [SWS\\_Ea\\_00149](#page-39-1) or [SWS\\_Ea\\_00175](#page-38-1) apply, the function Ea\_InvalidateBlock shall not change the

Std\_VersionInfoType\* VersionInfoPtr

asynchronously within the Ea module's main function.⌋(RS\_BRF\_01812)

EA\_E\_INVALID\_BLOCK\_NO and return with E\_NOT\_OK. ⌋(SRS\_BSW\_00323)

void Ea\_GetVersionInfo (

current module status or job result. ⌋(SRS\_BSW\_00323)

(SRS\_MemHwAb\_14028)

<span id="page-39-0"></span>**8.3.9 Ea\_GetVersionInfo**

*Service ID [hex]* 0x08

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* Ea.h

⌋(SRS\_BSW\_00407)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* Ea\_GetVersionInfo

)

**[SWS\_Ea\_00092]**⌈

*Syntax*

40 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

*Parameters (out)* VersionInfoPtr Pointer to standard version information structure.

*Description* Service to get the version information of this module.

41 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

been accepted by the EA module.

*Note: The function* Ea\_EraseImmediateBlock *shall only be called by e.g. diagnostic or similar system services to pre-erase the area for immediate data if* 

**[SWS\_Ea\_00063]** ⌈ The function Ea\_EraseImmediateBlock shall take the block number and calculate the corresponding memory block address. The block offset shall be fixed to zero for this address calculation. ⌋(SRS\_MemHwAb\_14009,

**[SWS\_Ea\_00164]** ⌈ If development error detection for the module EA is enabled: the function EA\_GetVersionInfo shall check that the given data pointer is valid (i.e. that it is not NULL). If this is not the case, the function Ea\_GetVersionInfo shall

raise the development error EA\_E\_PARAM\_POINTER. ⌋(SRS\_BSW\_00323)

Std\_ReturnType Ea\_EraseImmediateBlock (

in EEPROM.

Number of logical block, also denoting start address of that block

E\_OK: The requested job has been accepted by the module. E\_NOT\_OK - only if DET is enabled: The requested job has not

<span id="page-40-0"></span>**8.3.10 Ea\_EraseImmediateBlock**

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Service Name* Ea\_EraseImmediateBlock

Number

Type

*Description* Erases the block BlockNumber.

uint16 BlockNumber

**[SWS\_Ea\_00093]**⌈

*Service ID [hex]* 0x09

*Parameters (in)* Block

*(inout)* None

*(out)* None

*Available via* Ea.h

⌋(SRS\_MemHwAb\_14032)

SRS\_MemHwAb\_14032)

*Return value* Std\_Return-

*Parameters* 

*Parameters* 

*necessary.*

*Syntax*

<span id="page-41-5"></span>**[SWS\_Ea\_00064]** ⌈ The function Ea\_EraseImmediateBlock shall ensure that the EA module can write immediate data. Whether this involves physically erasing a memory area and therefore calling the erase function of the underlying driver

<span id="page-41-1"></span>**[SWS\_Ea\_00136]** ⌈ If development error detection for the module EA is enabled: the function Ea\_EraseImmediateBlock shall check if the module state is MEMIF\_UNINIT. If this is the case, the function Ea\_EraseImmediateBlock shall reject the erase request, raise the development error EA\_E\_UNINIT and return with

<span id="page-41-2"></span>**[SWS\_Ea\_00176]** ⌈ The function Ea\_EraseImmediateBlock shall check if the module state is MEMIF\_BUSY. If this is the case, the function shall reject the erase request, raise the runtime error EA\_E\_BUSY and return with

<span id="page-41-3"></span>**[SWS\_Ea\_00152]** ⌈ If development error detection for the module EA is enabled: the function Ea\_EraseImmediateBlock shall check whether the given block number is valid (i.e. it has been configured). If this is not the case, the function Ea\_EraseImmediateBlock shall reject the erase request, raise the development error EA\_E\_INVALID\_BLOCK\_NO and return with E\_NOT\_OK. ⌋(SRS\_BSW\_00323)

<span id="page-41-4"></span>**[SWS\_Ea\_00065]** ⌈ If development error detection for the EA module is enabled, the function Ea\_EraseImmediateBlock shall check whether the addressed logical block is configured as containing immediate data (configuration parameter EaImmediateData == TRUE). If not, the function Ea\_EraseImmediateBlock shall reject the erase request, raise the deleopment error EA\_E\_INVALID\_BLOCK\_NO and return with E\_NOT\_OK. ⌋(SRS\_BSW\_00323,

**[SWS\_Ea\_00162]** ⌈ If an erase request for an immediate block is rejected by the function Ea\_EraseImmediateBlock, i.e. requirements [SWS\\_Ea\\_00136,](#page-41-1) [SWS\\_Ea\\_00176,](#page-41-2) [SWS\\_Ea\\_00152](#page-41-3) or [SWS\\_Ea\\_00065](#page-41-4) apply, the function Ea\_EraseImmediateBlock shall not change the current module status or job

depends on the implementation. ⌋(SRS\_MemHwAb\_14032)

E\_NOT\_OK. ⌋(SRS\_BSW\_00406)

E\_NOT\_OK.⌋(SRS\_BSW\_00323)

SRS\_MemHwAb\_14032)

result. ⌋(SRS\_BSW\_00323)

<span id="page-41-0"></span>**8.4 Call-back notifications**

42 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

This chaper lists all functions provided by the Ea module to lower layer modules.

43 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

**[SWS\_Ea\_00051]** ⌈ The function Ea\_JobEndNotification shall perform any necessary block management operations and shall call the corresponding callback

The underlying EEPROM driver shall call the function Ea\_JobEndNotification to

**[SWS\_Ea\_00153]** ⌈ If the job result is currently MEMIF\_JOB\_PENDING, the function Ea\_JobEndNotification shall set the job result to MEMIF\_JOB\_OK, else it shall leave

*Description* Service to report to this module the successful end of an asynchronous

*Note: Depending on the implementation of the modules making up the NV memory stack, callback routines provided by the EA module may be called on interrupt level. The implementation of the EA module therefore has to make sure that the runtime of those routines is reasonably short, i.e. since callbacks may be propagated upward through several software layers. Whether callback routines are allowable / feasible on interrupt level depends on the project specific needs (reaction time) and limitations (runtime in interrupt context). Therefore system design has to make sure* 

*that the configuration of the involved modules meets those requirements.*

void Ea\_JobEndNotification (

<span id="page-42-0"></span>**8.4.1 Ea\_JobEndNotification**

*Service Name* Ea\_JobEndNotification

 void )

operation.

the job result untouched. ⌋(RS\_BRF\_01064)

report the successful end of an asynchronous operation.

**[SWS\_Ea\_00094]**⌈

*Service ID [hex]* 0x10

*Parameters (in)* None

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Ea.h

⌋(RS\_BRF\_01064)

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

routine of the upper layer module (Ea\_NvMJobEndNotification).

**[SWS\_Ea\_00200]**{DRAFT} ⌈ The function Ea\_JobEndNotification shall perform any necessary block management and error handling operations and shall call the corresponding callback routine of the upper layer module

*Note: The function Ea\_JobEndNotification shall be callable on interrupt level.*

void Ea\_JobErrorNotification (

⌋(RS\_BRF\_01064)

*Syntax*

(Ea\_NvMJobErrorNotification). ⌋()

<span id="page-43-0"></span>**8.4.2 Ea\_JobErrorNotification**

**[SWS\_Ea\_00095]**{OBSOLETE} ⌈

*Service ID [hex]* 0x11

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Ea.h

⌋(RS\_BRF\_01064)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service Name* Ea\_JobErrorNotification (obsolete)

 void )

44 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

**[SWS\_Ea\_00053]**{OBSOLETE} ⌈The function Ea\_JobErrorNotification shall perform any necessary block management and error handling operations and shall

*Description* Service to report to this module the failure of an asynchronous operation.

The underlying EEPROM driver shall call the function Ea\_JobErrorNotification

**[SWS\_Ea\_00154]**{OBSOLETE} ⌈ If the job result is currently MEMIF\_JOB\_PENDING, the function Ea\_JobErrorNotification shall set the job result to MEMIF\_JOB\_FAILED,

**Tags:** atp.Status=obsolete

else it shall leave the job result untouched. ⌋(RS\_BRF\_01064)

to report the failure of an asynchronous operation.

call the corresponding callback routine of the upper layer module

*Note: The function Ea\_JobErrorNotification shall be callable on interrupt level.*

These functions are directly called by the Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non re-

*Description* Service to handle the requested jobs and the internal management operations.

*Note: The cycle time for the function Ea\_MainFunction should be the same as that* 

**[SWS\_Ea\_00178]** ⌈ If the module initialization (started in the function Ea\_Init) is completed in the module's main function, the function Ea\_MainFunction shall set the module status from MEMIF\_BUSY\_INTERNAL to MEMIF\_IDLE once initialization

**[SWS\_Ea\_00056]** ⌈ The function Ea\_MainFunction shall asynchronously handle the read / write / erase / invalidate jobs requested by the upper layer and internal

**[SWS\_Ea\_00074]** ⌈The function Ea\_MainFunction shall check, whether the block requested for reading has been invalidated by the upper layer module. If so, the function Ea\_MainFunction shall set the job result to MEMIF\_BLOCK\_INVALID and

of the module has been successfully finished. ⌋(SRS\_BSW\_00406)

(Ea\_NvMJobErrorNotification). ⌋(RS\_BRF\_01064)

void Ea\_MainFunction (

<span id="page-44-0"></span>**8.5 Scheduled functions**

<span id="page-44-1"></span>**8.5.1 Ea\_MainFunction**

*Service Name* Ea\_MainFunction

 void )

*configured for the underlying EEPROM driver.*

management operations. ⌋(RS\_BRF\_01048)

**[SWS\_Ea\_00096]**⌈

*Service ID [hex]* 0x12

⌋(SRS\_BSW\_00373)

*Available via* SchM\_Ea.h

entrant.

*Syntax*

45 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

call the job error notification function if configured. ⌋(SRS\_MemHwAb\_14028)

46 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

state. For any other states, the request will be ignored.

**[SWS\_Ea\_00104]** ⌈The function Ea\_MainFunction shall check the consistency of the logical block being read before notifying the caller. If an inconsistency of the block is detected (see [SWS\\_Ea\\_00046](#page-24-2) and [SWS\\_Ea\\_00047\)](#page-25-4) or if the requested block can't be found, the function Ea\_MainFunction shall set the job result to MEMIF\_BLOCK\_INCONSISTENT and call the error notification routine of the upper layer if configured. ⌋(SRS\_MemHwAb\_14032, SRS\_MemHwAb\_14015,

*Note: In this case the upper layer shall not use the contents of the data buffer.*

layer has been finished. ⌋(SRS\_MemHwAb\_14014)

been finished. ⌋(SRS\_MemHwAb\_14014)

<span id="page-45-0"></span>**8.6 Expected Interfaces**

<span id="page-45-1"></span>**8.6.1 Mandatory Interfaces**

*Header* 

Mem Acc.h

*File Description*

Status Eep.h Returns the EEPROM status.

the module.

Det\_Report-Runtime-Error

Eep\_Get-

MemAcc\_- Cancel (draft)

*API Function*

**[SWS\_Ea\_00097]**⌈

[**SWS\_Ea\_00188**] ⌈ If an internal management operation has been suspended because of a job request from the upper layer, the function Ea\_MainFunction shall resume this internal management operation once the job requested by the upper

[**SWS\_Ea\_00189**] ⌈ If an internal management operation has been aborted because of a job request from the upper layer, the function Ea\_MainFunction shall restart this internal management operation once the job requested by the upper layer has

This chapter defines all interfaces which are required to fulfill the core functionality of

Det.h Service to report runtime errors. If a callout has been configured then this

Triggers a cancel operation of the pending job for the address area referenced by the addressAreaId. Cancelling affects only jobs in pending

In this chapter all interfaces required from other modules are listed.

callout shall be called.

**Tags:** atp.Status=draft

SRS\_MemHwAb\_14016)

47 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

*Note: Depending on the implementation of the modules making up the NV memory stack, callback routines invoked by the EA module may be called on interrupt level. The implementor of the module providing these routines therefore has to make sure that their runtime is reasonably short, i.e. since callbacks may be propagated upward through several software layers. Whether callback routines are allowable / feasible* 

MemAcc\_- Erase (draft)

MemAcc\_- GetJob-Result (draft)

MemAcc\_- Read (draft)

MemAcc\_- Write (draft)

⌋(RS\_BRF\_01056)

of the module.

**[SWS\_Ea\_00098]**⌈

⌋(RS\_BRF\_01056)

<span id="page-46-1"></span>**8.6.3 Configurable interfaces**

are not fixed because they are configurable.

<span id="page-46-0"></span>**8.6.2 Optional Interfaces**

Mem Acc.h

Mem Acc.h

Mem Acc.h

Mem Acc.h Triggers an erase job of the given area.

the result of the job is MEM\_JOB\_FAILED.

**Tags:** atp.Status=draft

uncorrectable ECC error. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

*API Function Header File Description*

addressAreaId. **Tags:** atp.Status=draft

Triggers an erase job of the given area defined by targetAddress and length. The result of this service can be retrieved using the Mem\_GetJob Result API. If the erase operation was successful, the result of the job is MEM\_JOB\_OK. If the erase operation failed, e.g. due to a hardware issue,

Returns the consolidated job result of the address area referenced by

Triggers a read job to copy data from the source address into the referenced destination data buffer. The result of this service can be retrieved using the MemAcc\_GetJobResult API. If the read operation was successful, the result of the job is MEMACC\_MEM\_OK. If the read operation failed, the result of the job is either MEMACC\_MEM\_FAILED in

case of a general error or MEMACC\_MEM\_ECC\_CORRECTED/ MEMACC\_MEM\_ECC\_UNCORRECTED in case of a correctable/

using the MemAcc\_GetJobResult API. If the write operation was successful, the job result is MEMACC\_MEM\_OK. If there was an issue

writing the data, the result is MEMACC\_MEM\_FAILED.

This chapter defines all interfaces which are required to fulfill an optional functionality

Det\_ReportError Det.h Service to report development errors.

Triggers a write job to store the passed data to the provided address area with given address and length. The result of this service can be retrieved

*on interrupt level depends on the project specific needs (reaction time) and limitations (runtime in interrupt context). Therefore system design has to make sure* 

*Description* Function to be used by the underlying memory abstraction to signal end of job

**[SWS\_Ea\_00054]** ⌈ The Ea module shall call the function defined in the configuration parameter EaNvMJobEndNotification upon successful end of an asynchronous read operation after performing all necessary internal management operations. Successful end of an asynchronous read operation implies the read job is finished

**[SWS\_Ea\_00141]** ⌈ The Ea module shall call the function defined in the configuration parameter EaNvMJobEndNotification upon successful end of an asynchronous write operation after performing all necessary internal management operations. Successful end of an asynchronous write operation implies the write job is finished,

**[SWS\_Ea\_00142]** ⌈ The Ea module shall call the function defined in the configuration parameter EaNvMJobEndNotification upon successful end of an asynchronous erase operation after performing all necessary internal management operations. Successful end of an asynchronous erase operation implies the erase job for immediate data is finished and the result is OK (see [SWS\\_Ea\\_00064](#page-41-5)).

the result is OK and the block has been marked as valid. ⌋(RS\_BRF\_01064)

*that the configuration of the involved modules meets those requirements.*

void NvM\_JobEndNotification (

**[SWS\_Ea\_00099]**⌈

*Syntax*

*Parameters* 

*Service Name* NvM\_JobEndNotification

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Parameters (in)* None

*(inout)* None

*Parameters (out)* None

*Return value* None

⌋(SRS\_BSW\_00385)

⌋(RS\_BRF\_01064)

*Available via* NvM\_MemIf.h

 void )

without error.

and the result is OK. ⌋(RS\_BRF\_01064)

48 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

**[SWS\_Ea\_00143]** ⌈ The Ea module shall call the function defined in the configuration parameter EaNvMJobEndNotification upon successful end of an asynchronous block invalidation operation after performing all necessary internal management operations. Successful end of an asynchronous block invalidation operation implies the block invalidation job is finished and the result is OK (i.e. the block has been

void NvM\_JobErrorNotification (

*Description* Function to be used by the underlying memory abstraction to signal end of job

**[SWS\_Ea\_00055]** ⌈ The Ea module shall call the function defined in the configuration parameter EaNvMJobErrorNotification upon failure of an asynchronous read operation after performing all necessary internal management and error handling operations. Failure of an asynchronous read operation implies the read job is finished

**[SWS\_Ea\_00144]** ⌈ The Ea module shall call the function defined in the configuration parameter EaNvMJobErrorNotification upon failure of an asynchronous write operation after performing all necessary internal management and error handling operations. Failure of an asynchronous write operation implies the write job is finished and has failed and block has been marked as inconsistent.

and has failed (i.e. block invalid or inconsistent). ⌋(RS\_BRF\_01064)

marked as invalid). ⌋(RS\_BRF\_01064)

*Service Name* NvM\_JobErrorNotification

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Parameters (in)* None

*(inout)* None

*Parameters (out)* None

*Return value* None

⌋(SRS\_BSW\_00385)

⌋(RS\_BRF\_01064)

*Available via* NvM\_MemIf.h

 void )

with error.

**[SWS\_Ea\_00100]**⌈

*Syntax*

*Parameters* 

49 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

**[SWS\_Ea\_00145]** ⌈ The Ea module shall call the function defined in the configuration parameter EaNvMJobErrorNotification upon failure of an asynchronous erase

operation after performing all necessary internal management and error handling operations. Failure of an asynchronous erase operation implies the erase job for immediate data is finished and has failed (see [SWS\\_Ea\\_00064\)](#page-41-5). ⌋(RS\_BRF\_01064)

**[SWS\_Ea\_00146]** ⌈ The Ea module shall call the function defined in the configuration parameter EaNvMJobErrorNotification upon failure of an asynchronous block invalidation operation after performing all necessary internal management and error handling operations. Failure of an asynchronous block invalidation operation implies

the block invalidation job is finished and has failed. ⌋(RS\_BRF\_01064)

50 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

«module» E a

51 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

*Note: For a vendor specific library the following sequence diagrams are valid only insofar as they show the relation to the calling modules (Ecu\_StateManager resp. memory abstraction interface). The calling relations from a memory abstraction module to an underlying driver are not relevant / binding for a vendor specific library.*

The following figure shows the call sequence for the Ea\_Init routine. It is different from that of all other services of this module as it is not called by the NVRAM

Ea\_Init()

**Figure 4: Sequence diagram of "Ea\_Init" service**

Ea\_Init(const Ea\_ConfigType\*)

manager and not called via the memory abstraction interface.

<span id="page-50-0"></span>**9 Sequence diagrams**

<span id="page-50-1"></span>**9.1 Ea\_Init**

«module» EcuM

«module» MemAcc

> Mem\_Write(Std\_ReturnType, Mem\_InstanceIdType, Mem\_AddressType, const Mem\_DataType\*, Mem\_LengthType)

> > Mem\_Write()

Mem\_MainFunction()

Mem\_MainFunction()

Mem\_GetJobResult (Mem\_JobResultType, Mem\_InstanceIdType)

Mem\_GetJobResult()

<span id="page-51-0"></span>**9.2 Ea\_Write**

this module.

«module» NvM

loop MemAcc\_MainFunction

«module» MemIf

> Ea\_Write(Std\_ReturnType, uint16, const uint8\*)

> > Ea\_Write()

Ea\_MainFunction()

Ea\_MainFunction()

BSW Task (OS task or cyclic call)

MemIf\_Write(Std\_ReturnType, uint16,

MemIf\_Write()

uint16, const uint8\*)

52 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

**Figure 5: Sequence diagram "Ea\_Write"**

MemAcc\_MainFunction()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

NvM\_JobEndNotification()

NvM\_JobEndNotification()

Ea\_JobEndNotification()

MemAcc\_Write()

MemAcc\_Write(Std\_ReturnType, MemAcc\_AddressAreaIdType, MemAcc\_AddressType, const MemAcc\_DataType\*, MemAcc\_LengthType)

Ea\_JobEndNotification()

The following figure shows as an example the call sequence for the Ea\_Write service. This sequence diagram also applies to the other asynchronous services of

> «module» E a

AUTOSAR CP R21-11

«module» Mem

53 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

The following figure shows as an example the call sequence for a canceled Ea\_Write service. This sequence diagram shows that Ea\_Cancel is asynchronous

w.r.t. the underlying hardware while itself being synchronous.

<span id="page-52-0"></span>**9.3 Ea\_Cancel**

Check if hardware is free (idle). If so, issue first write command.

Check HW status. Check job status. If HW is finished and job is not finished, issue next write command.

Check HW status, check job status, if HW is finished and job is not finished issue next write command

> The current pending physical write operation is still being completed but MemAcc will not request further physical write operations.

Now the EEPROM hardware is performing the requested write operation.

Check if hardware is free (idle). If so, issue first write command.

«module» Mem

54 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

Mem\_GetJobResult (Mem\_JobResultType, Mem\_InstanceIdType)

Mem\_MainFunction() Mem\_MainFunction()

Mem\_GetJobResult()

MemAcc\_Write()

Mem\_Write(Std\_ReturnType, Mem\_InstanceIdType, Mem\_AddressType, const Mem\_DataType\*, Mem\_LengthType)

«module» NvM

loop MemAcc\_MainFunction

alt request pending

[no further request until next main function cycle]

MemIf\_Cancel()

MemIf\_Cancel(DeviceIndex)

[request issued before next main function cycle is due]

MemIf\_Write(Std\_ReturnType, uint16, uint16, const uint8\*)

MemIf\_Write()

Ea\_MainFunction()

Ea\_MainFunction()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

Ea\_Cancel()

Ea\_Cancel()

Ea\_Write(Std\_ReturnType, uint16, const uint8\*)

Ea\_Write()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

Ea\_JobEndNotification()

Ea\_JobEndNotification()

MemAcc\_Cancel()

MemAcc\_Cancel (MemAcc\_AddressAreaIdType)

MemAcc\_Write()

MemAcc\_Write (Std\_ReturnType, MemAcc\_AddressAreaIdType, MemAcc\_AddressType, const MemAcc\_DataType\*, MemAcc\_LengthType)

MemAcc\_MainFunction()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

«module» MemIf

Ea\_MainFunction()

Ea\_MainFunction()

Ea\_Write(Std\_ReturnType, uint16, const uint8\*)

Ea\_Write()

«module» E a

> MemAcc\_Write(Std\_ReturnType, MemAcc\_AddressAreaIdType, MemAcc\_AddressType, const MemAcc\_DataType\*, MemAcc\_LengthType)

> > MemAcc\_Write()

«module» MemAcc

Mem\_MainFunction()

Mem\_GetJobResult()

Mem\_MainFunction()

Mem\_GetJobResult (Mem\_JobResultType, Mem\_InstanceIdType)

Mem\_Write()

Mem\_Write(Std\_ReturnType, Mem\_InstanceIdType, Mem\_AddressType, const Mem\_DataType\*, Mem\_LengthType)

BSW Task (OS task or cyclic call)

MemIf\_Write(Std\_ReturnType, uint16, uint16, const uint8\*)

MemIf\_Write()

AUTOSAR CP R21-11

«Peripheral» EEPROM

**Figure 6: Sequence diagram "Ea\_Cancel"**

55 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

56 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

<span id="page-55-0"></span>**10 Configuration specification**

*SWS Item* **ECUC\_Ea\_00133 :** 

<span id="page-55-2"></span>**10.1.1 Ea**

*Module Description* 

*Included Containers* 

*Module Name Ea*

*Post-Build Variant Support* false

EaGeneral 1

EaPublishedInformation 1

<span id="page-55-1"></span>**10.1 Containers and configuration parameters**

cycles.

*Container Name Multiplicity Scope / Dependency* 

*Supported Config Variants* VARIANT-PRE-COMPILE

The following chapters summarize all configuration parameters. The detailed

EaBlockConfiguration 1..\* Configuration of block specific parameters for the EEPROM abstraction module.

parameters.

Configuration of the Ea (EEPROM Abstraction) module.

The module shall abstract from the device specific addressing scheme and segmentation and provide the upper layers with a virtual addressing scheme and segmentation as well as a 'virtually' unlimited number of erase

General configuration of the EEPROM abstraction module.

Note that these parameters do not have any configuration

This container lists block independent configuration

Additional published parameters not covered by CommonPublishedInformation container.

class setting, since they are published information.

meanings of the parameters are described in Chapters [7](#page-20-0) and Chapter [8.](#page-27-0)

+parameter

+parameter

defaultValue = false EaNvmJobEndNotification:

+parameter

+parameter

max = 65535 EaPageOverhead:

+parameter

upperMultiplicity = 1 EaNvmJobErrorNotification:

+parameter

EaDevErrorDetect: EcucBooleanParamDef defaultValue = false

EaSetModeSupported: EcucBooleanParamDef defaultValue = True

EcucFunctionNameDef lowerMultiplicity = 0

EaBufferAlignmentValue: EcucReferenceDef requiresSymbolicNameValue = true

EaBlockOverhead: EcucIntegerParamDef

min = 0

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

**Figure 7: Ea Configuration Layout**

*Description* General configuration of the EEPROM abstraction module. This container lists block independent configuration parameters.

EaPollingMode: EcucBooleanParamDef

57 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

true: detection and notification is enabled.

*Description* Switches the development error detection and notification on or off.

EaBlockConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

EaPublishedInformation: EcucParamConfContainerDef

+container

+container

+container

*SWS Item* **ECUC\_Ea\_00039 :** 

*SWS Item* **ECUC\_Ea\_00120 :**  *Name* EaDevErrorDetect

*Container Name* EaGeneral

*Parent Container* EaGeneral

<span id="page-56-0"></span>**10.1.2 EaGeneral**

*Parent Container* Ea

*Configuration Parameters* 

EaGeneral: EcucParamConfContainerDef

Ea: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

AUTOSAR CP R21-11

EaMainFunctionPeriod: EcucFloatParamDef

min = 0 max = INF

EaVirtualPageSize: EcucIntegerParamDef max = 65535 min = 0

EaMinimumReadPageSize: EcucIntegerParamDef max = 65535 min = 0

EaVersionInfoApi: EcucBooleanParamDef

EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucIntegerParamDef

MemAccAddressAreaConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+destination

min = 0 max = 65535

false: detection and notification is disabled.

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EaGeneral

*Range* ]0 .. INF[

*Scope / Dependency* scope: ECU

*Parent Container* EaGeneral

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Parent Container* EaGeneral

*Multiplicity* 0..1

*Multiplicity* false

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Post-Build Variant* 

*SWS Item* **ECUC\_Ea\_00121 :**  *Name* EaNvmJobEndNotification

*Type* EcucFunctionNameDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Ea\_00135 :**  *Name* EaMinimumReadPageSize

*Type* EcucIntegerParamDef

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Ea\_00132 :**  *Name* EaMainFunctionPeriod

*Type* EcucFloatParamDef

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* The period between successive calls to the main function in seconds.

*Link time* -- *Post-build time* --

align read requests to this size.

*Link time* -- *Post-build time* --

*Description* Minimum Page size will be a multiple of the minimum page size. Ea shall

58 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

*Description* Mapped to the job end notification routine provided by the upper layer module (NvM\_JobEndNotification).

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Mapped to the job error notification routine provided by the upper layer module (NvM\_JobErrorNotification).

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Pre-processor switch to enable and disable the polling mode for this

true: Polling mode enabled, callback functions (provided to EEP module)

false: Polling mode disabled, callback functions (provided to EEP module)

*Value Configuration Class Pre-compile time* X All Variants

module.

disabled.

enabled.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Compile switch to enable / disable the function Ea\_SetMode.

atp.Status=obsolete

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EaGeneral

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Ea\_00123 :**  *Name* EaPollingMode *Parent Container* EaGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Ea\_00001 : (Obsolete)** 

**Tags:**

*Name* EaSetModeSupported

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EaGeneral

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Ea\_00122 :** 

*Name* EaNvmJobErrorNotification

*Type* EcucFunctionNameDef

*Multiplicity Configuration* 

*Class* 

59 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EaGeneral

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Parent Container* EaGeneral

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Ea\_00136 :**  *Name* EaBufferAlignmentValue

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Ea\_00125 :**  *Name* EaVirtualPageSize

*Type* EcucIntegerParamDef

*Default value* true *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Ea\_00124 :**  *Name* EaVersionInfoApi *Parent Container* EaGeneral

*Type* EcucBooleanParamDef

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

version information.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

need to have.

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

**Tags:**

*Link time* -- *Post-build time* --

true: Version info API enabled. false: Version info API disabled.

*Link time* -- *Post-build time* --

*Description* The size in bytes to which logical blocks shall be aligned.

*Link time* -- *Post-build time* --

*Description* Pre-processor switch to enable / disable the API to read out the modules

60 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

*Description* Parameter determines the alignment of the start address that Ea buffers

*Type* Symbolic name reference to [ MemAccAddressAreaConfiguration ]

*Link time* -- *Post-build time* --

Value shall be inherited from MemAccBufferAlignmentValue.

61 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

false: Block does not contain immediate data.

*Description* Configuration of block specific parameters for the EEPROM abstraction

min = 2^NVM\_DATASET\_SELECTION\_BITS

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

true: Block contains immediate data.

max = 0xFFFF -2^NVM\_DATASET\_SELECTION\_BITS

0x0000 and 0xFFFF shall not be used for block numbers (see

Note: Depending on the number of bits set aside for dataset selection several other block numbers shall also be left out to ease implementation.

<span id="page-60-0"></span>**10.1.3 EaBlockConfiguration** *SWS Item* **ECUC\_Ea\_00040 :**  *Container Name* EaBlockConfiguration

*SWS Item* **ECUC\_Ea\_00130 :**  *Name* EaBlockNumber *Parent Container* EaBlockConfiguration *Description* Block identifier (handle).

module.

Range:

SWS\_Ea\_00006).

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* Ea

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 1 .. 65534

*Scope / Dependency* scope: ECU

*Name* EaBlockSize

*Range* 1 .. 65535

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Ea\_00131 :** *Name* EaImmediateData *Parent Container* EaBlockConfiguration *Description* Marker for high priority data.

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Ea\_00128 :** 

*Parent Container* EaBlockConfiguration

*Type* EcucIntegerParamDef

*Description* Size of a logical block in bytes.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

This reference is mutually exclusicve to EaMemAccAddressArea.

dependency: This information is needed by the NVRAM manager

This reference is mutually exclusicve to EaMemAccAddressArea.

This reference is mutually exclusicve to EaDeviceIndex.

respectively the Memory Abstraction Interface to address a certain logical block. It is listed in this specification to give a complete overview over all

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

block related configuration parameters.

*Description* Number of write cycles required for this block.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to the device this block is stored in.

*Type* Symbolic name reference to [ EepGeneral ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to the MemAccAddressAreaConfiguration.

atp.Status=draft

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Ea\_00129 :**  *Name* EaDeviceIndex *Parent Container* EaBlockConfiguration

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Ea\_00134 :** 

*Parent Container* EaBlockConfiguration

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Name* EaMemAccAddressressArea

**Tags:**

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Ea\_00119 :**  *Name* EaNumberOfWriteCycles *Parent Container* EaBlockConfiguration

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

62 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

*Pre-compile time* X All Variants

*Type* Symbolic name reference to [ MemAccAddressAreaConfiguration ]

*Link time* --

*Post-build time* --

*Link time* -- *Post-build time* --

> EaBlockSize: EcucIntegerParamDef

EaNumberOfWriteCycles: EcucIntegerParamDef

EaDeviceIndex: EcucReferenceDef

requiresSymbolicNameValue = true

EepGeneral: EcucParamConfContainerDef

EaMemAccAddressressArea: EcucReferenceDef

requiresSymbolicNameValue = true

**Figure 8: Ea Block Configuration Layout**

+reference +destination

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

+destination

max = 65535

min = 0

+reference

+parameter

+parameter

dependency: This reference is mutually exclusicve to EaDeviceIndex.

min = 1 EaBlockNumber: EcucIntegerParamDef

max = 4294967295 EaImmediateData:

+parameter

+parameter

max = 65534 min = 1

symbolicNameValue = true

EcucBooleanParamDef

MemAccAddressAreaConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

MemAccAddressAreaId: EcucIntegerParamDef

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

+parameter

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

<span id="page-62-0"></span>**10.2Published Information**

*Parent Container* Ea

*Configuration Parameters* 

*Description* 

<span id="page-62-1"></span>**10.2.1 EaPublishedInformation** *SWS Item* **ECUC\_Ea\_00043 :**  *Container Name* EaPublishedInformation

*SWS Item* **ECUC\_Ea\_00126 :** 

*No Included Containers* 

EaBlockConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

63 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

since they are published information.

Additional published parameters not covered by CommonPublishedInformation container.

Note that these parameters do not have any configuration class setting,

Note: If the management overhead depends on the block size or block location a formula has to be provided that allows the configurator to

Note: If the management overhead depends on the block size or block location a formula has to be provided that allows the configurator to

calculate the management overhead correctly.

calculate the management overhead correctly.

*Name* EaBlockOverhead *Parent Container* EaPublishedInformation

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Ea\_00127 :**  *Name* EaPageOverhead *Parent Container* EaPublishedInformation

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Description* Management overhead per logical block in bytes.

*Value Configuration Class Published Information* X All Variants

*Description* Management overhead per page in bytes.

*Value Configuration Class Published Information* X All Variants

64 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

65 of 65 Document ID 287: AUTOSAR\_SWS\_EEPROMAbstraction

<span id="page-64-0"></span>**11 Not applicable requirements**

SRS\_SPAL\_12078, SRS\_SPAL\_12092, SRS\_SPAL\_12265,

SRS\_MemHwAb\_14018)

**[SWS\_Ea\_00999]** ⌈ These requirements are not applicable to this specification. ⌋ (SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00342, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_BSW\_00300, SRS\_BSW\_00347, SRS\_BSW\_00305, SRS\_BSW\_00307, SRS\_BSW\_00314, SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00304, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00330, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_BSW\_00334, SRS\_SPAL\_12263, SRS\_SPAL\_12267, SRS\_SPAL\_12125, SRS\_SPAL\_12163, SRS\_SPAL\_12461, SRS\_SPAL\_12462, SRS\_SPAL\_12463, SRS\_SPAL\_12068, SRS\_SPAL\_12069, SRS\_SPAL\_00157, SRS\_SPAL\_12063, SRS\_SPAL\_12129, SRS\_SPAL\_12064, SRS\_SPAL\_12067, SRS\_SPAL\_12077,