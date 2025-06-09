Improve the structure of the 'error

Cleanup diagrams in chapter 10

Chapter "7.1 Error classification"

Changed Document Status from

Configuration layout added

Updated tracing information

Links to requirements added

 Requirements linked to features, general and module specific

MEMIF\_BLOCK\_INCONSISTENT extended to blocks which can't be foundError classification reworked

Final to published

Editorial changes

Editorial changes

Editorial changes

requirements

Editorial changes

Block result

sections'

Abstraction Interface

was reshaped

1 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

**Document Change History**

**Date Release Changed by Change Description**

Document Title Specification of Memory

Release Management

Release Management

Release Management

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

**Document Identification No** 285

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

Timing requirement removed from

"const" qualifier added to prototype

module's main function

of function Fee\_Write

Editorial changes

documentation

10 added

(clean-up)

added

extended

added

adapted

adjusted

SWS\_BSWGeneral

 New configuration parameter FeeMainFunctionPeriod

Removed chapter(s) on change

Reworked according to the new

Scope attribute in tables in chapter

Requirement IDs for type definitions

Consistency checking reformulated

Changes in file include structure

Module short name changed

 Check for NULL pointer added Inter module checks detailed

Description of return values

 File include structure changed Variant requirement description

Legal disclaimer revised

Legal disclaimer revised

 Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

 File include structure updated Return types of various APIs

Ranges of configuration parameters

**Document Change History**

**Date Release Changed by Change Description**

Administration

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

2007-12-21 3.0.1 AUTOSAR

2 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

Initial Release

**Document Change History**

**Date Release Changed by Change Description**

Administration

2006-05-16 2.0 AUTOSAR

3 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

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

4 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

10 Configuration specification [...............................................................................34](#page-33-0)

11 Not applicable requirements [............................................................................36](#page-35-0)

10.1 [Containers and configuration parameters](#page-33-1) ..................................................34 10.1.1 MemIf [...................................................................................................34](#page-33-2) 10.1.2 MemIfGeneral [......................................................................................34](#page-33-3)

6 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

«module» E a

«use»

«use»

«use»

«Peripheral» EEPROM

«use»

«module» Mem\_Eep

<span id="page-6-0"></span>**1 Introduction and functional overview**

«module» Fee

«use»

«Peripheral» Flash Memory

«use»

«module» Mem\_Fls

modules) (see [Figure 1\)](#page-6-1).

MemHwA

MemAcc

Mem

Hardware

MemServices

This specification describes the functionality, API and configuration of the AUTOSAR Basic Software Module "Memory Abstraction Interface" (MemIf). This module allows the NVRAM manager to access several memory abstraction modules (FEE or EA

> «module» MemIf

«use»

«module» MemAcc

«use»

«use»

«module» NvM

<span id="page-6-1"></span>7 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

**Figure 1: Module overview of memory hardware abstraction layer**

The Memory Abstraction Interface (MemIf) shall abstract from the number of underlying FEE or EA modules and provide upper layers with a virtual segmentation

on a uniform linear address space.

8 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

*Description:*

EA EEPROM Abstraction

NvM NVRAM Manager

FEE Flash EEPROM Emulation

MemIf Memory Abstraction Interface

*Abbreviation / Acronym:*

Vendor specific

library

Acronyms and abbreviations which have a local scope and therefore are not

Address area Contiguous memory area in the logical address space. Typically, multiple physical memory sectors are combined to one logical address area. Fast Mode E.g. during startup / shutdown the underlying driver may be switched into fast mode

*Note: Whether this is possible depends on the implementation of the driver and the* 

*configuration of the NVRAM manager and thus on the needs of a specific project.*

reduce the resource usage in terms of runtime or blocking time of the underlying

*Note: Whether this is possible depends on the implementation of the driver and the* 

*configuration of the NVRAM manager and thus on the needs of a specific project.*

A vendor specific library is an ICC-2 implementation of the FEE/FLS and EA/EEP modules respectively. It provides the same upper layer interface (API) and

*capabilities of the underlying device. Whether it is done depends on the* 

*capabilities of the underlying device. Whether it is done depends on the* 

Slow Mode During normal operation the underlying driver may be used in slow mode in order to

in order to allow for fast reading / writing in those phases.

functionality as the corresponding ICC-3 implementation.

contained in the AUTOSAR glossary must appear in a local glossary.

EEPROM Electrically Erasable and Programmable ROM (Read Only Memory)

LSB Least significant bit / byte (depending on context). Here it's bit.

MSB Most significant bit / byte (depending on context). Here it's bit.

Mem AUTOSAR Basic Software Module Memory Driver MemAcc AUTOSAR Basic Software Module Memory Access

NVRAM Non-volatile RAM (Random Access Memory)

device / communication media.

9 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

<span id="page-9-0"></span>**3 Related documentation**

<span id="page-9-1"></span>**3.1 Input documents** 

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

[4] General Requirements on SPAL AUTOSAR\_SRS\_SPALGeneral.pdf

[6] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

[7] Specification of NVRAM Manager AUTOSAR\_SWS\_NVRAMManager.doc

<span id="page-9-2"></span>**3.2 Related standards and norms**

[8] Specification of Flash EEPROM Emulation AUTOSAR\_SWS\_FlashEEPROMEmulation.pdf

[9] Specification of EEPROM Abstraction AUTOSAR\_SWS\_EEPROMAbstraction.pdf

<span id="page-9-3"></span>**3.3 Related specification**

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf.pdf

[3] General Requirements on Basic Software Modules

[5] Requirements on Memory Hardware Abstraction Layer

AUTOSAR\_SRS\_MemoryHWAbstractionLayer.doc

[7] General Specification of Basic Software Modules

10 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-2"></span>**4.2 Applicability to car domains**

<span id="page-10-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

11 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

<span id="page-11-0"></span>**5 Dependencies to other modules**

12 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

SWS\_MemIf\_00042

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

<span id="page-12-0"></span>**6 Requirements traceability**

RS\_BRF\_02272 AUTOSAR shall offer tracing of

SRS\_BSW\_00005 Modules of the µC Abstraction

SRS\_BSW\_00006 The source code of software

dependent.

SRS\_BSW\_00007 All Basic SW Modules written in

SRS\_BSW\_00009 All Basic SW Modules shall be

SRS\_BSW\_00010 The memory consumption of all

platforms.

SRS\_BSW\_00101 The Basic Software Module

SRS\_BSW\_00159 All modules of the AUTOSAR

SRS\_BSW\_00160 Configuration files of AUTOSAR

SRS\_BSW\_00161 The AUTOSAR Basic Software

SRS\_BSW\_00162 The AUTOSAR Basic Software

SRS\_BSW\_00164 The Implementation of interrupt

SRS\_BSW\_00168 SW components shall be tested

**Requirement Description Satisfied by**

application software behavior

Layer (MCAL) may not have hard coded horizontal interfaces

C language shall conform to the MISRA C 2012 Standard.

documented according to a

Basic SW Modules shall be documented for a defined configuration for all supported

shall be able to initialize variables and hardware in a separate initialization function

Basic Software shall support a tool based configuration

Basic SW module shall be readable for human beings

shall provide a hardware

by a function defined in a common API in the Basis-SW

service routines shall be done by the Operating System, complex drivers or modules

abstraction layer

shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

common standard.

modules above the µC Abstraction Layer (MCAL) shall not be processor and compiler

13 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00022

SWS\_MemIf\_00999

SRS\_BSW\_00170 The AUTOSAR SW

SRS\_BSW\_00172 The scheduling strategy that is

system

SRS\_BSW\_00300 All AUTOSAR Basic Software

SRS\_BSW\_00302 All AUTOSAR Basic Software

SRS\_BSW\_00304 All AUTOSAR Basic Software

SRS\_BSW\_00306 AUTOSAR Basic Software

SRS\_BSW\_00307 Global variables naming

SRS\_BSW\_00308 AUTOSAR Basic Software

modules

Components shall provide information about their

dependency from faults, signal qualities, driver demands

built inside the Basic Software Modules shall be compatible with the strategy used in the

Modules shall be identified by an

AUTOSAR data types instead of

Modules shall be compiler and

Modules shall not define global data in their header files, but in

Modules shall indicate all global data with read-only purposes by explicitly assigning the const

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_MemIf\_00999

separate the interrupt frame definition from the service

AUTOSAR Basic Software Modules shall be enumerated according specific rules

parameters for validity

Modules shall check passed API

routines and functions that are running in interrupt context shall

SRS\_BSW\_00327 Error values naming convention SWS\_MemIf\_00006

unambiguous name

Modules shall only export information needed by other

Modules shall use only

native C data types

platform independent

convention

the C file

keyword

SRS\_BSW\_00314 All internal driver modules shall

routine

SRS\_BSW\_00323 All AUTOSAR Basic Software

SRS\_BSW\_00325 The runtime of interrupt service

be kept short

SRS\_BSW\_00321 The version numbers of

SRS\_BSW\_00309 All AUTOSAR Basic Software

14 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00006

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SRS\_BSW\_00328 All AUTOSAR Basic Software

SRS\_BSW\_00330 It shall be allowed to use macros

is critical

SRS\_BSW\_00334 All Basic Software Modules shall

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00337 Classification of development errors

SRS\_BSW\_00341 Module documentation shall

SRS\_BSW\_00342 It shall be possible to create an

SRS\_BSW\_00343 The unit of time for specification

SRS\_BSW\_00347 A Naming seperation of different

SRS\_BSW\_00348 All AUTOSAR standard types

SRS\_BSW\_00353 All integer type definitions of

header

SRS\_BSW\_00358 The return type of init() functions

void

SRS\_BSW\_00359 All AUTOSAR Basic Software

SRS\_BSW\_00360 AUTOSAR Basic Software

void if possible

be in place

type header file

code, even mixed

physical time unit

SRS\_BSW\_00339 Reporting of production relevant error status

the meta data

SRS\_BSW\_00333 For each callback function it

Modules shall avoid the duplication of code

instead of functions where source code is used and runtime

shall be specified if it is called from interrupt context or not

provide an XML file that contains

contains all needed informations

AUTOSAR ECU out of modules provided as source code and modules provided as object

and configuration of Basic SW modules shall be preferably in

instances of BSW drivers shall

and constants shall be placed and organized in a standard

target and compiler specific scope shall be placed and organized in a single type

implemented by AUTOSAR Basic Software Modules shall be

Modules callback functions shall avoid return types other than

Modules callback functions are

15 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

SWS\_MemIf\_00999

SWS\_MemIf\_00024

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00047

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00006, SWS\_MemIf\_00023

SWS\_MemIf\_00064, SWS\_MemIf\_00065

allowed to have parameters

keywords of compiler specific scope shall be placed and organized in a compiler specific type and keyword header

Modules shall not return specific development error codes via the

each AUTOSAR Basic Software

Module shall be named according the defined

report wake-up reasons

stored in memory shall be placed into separate c-files

specifications shall specify at least in the description which other modules they require

SRS\_BSW\_00385 List possible error notifications SWS\_MemIf\_00048

configuration for detecting an

SRS\_BSW\_00392 Parameters shall have a type SWS\_MemIf\_00037,

achieved on object code basis in the stage after compiling and

in a separate segment and shall

from multiple sets of parameters after code has been loaded and

be loaded after the code

instances of configuration parameters shall be available

post-build configuration

multiple configuration sets

SRS\_BSW\_00406 A static status variable denoting SWS\_MemIf\_00999

SRS\_BSW\_00361 All mappings of not standardized

SRS\_BSW\_00369 All AUTOSAR Basic Software

API

SRS\_BSW\_00375 Basic Software Modules shall

SRS\_BSW\_00380 Configuration parameters being

SRS\_BSW\_00384 The Basic Software Module

SRS\_BSW\_00386 The BSW shall specify the

error

SRS\_BSW\_00398 The link-time configuration is

SRS\_BSW\_00399 Parameter-sets shall be located

started

SRS\_BSW\_00400 Parameter shall be selected

SRS\_BSW\_00401 Documentation of multiple

SRS\_BSW\_00404 BSW Modules shall support

SRS\_BSW\_00405 BSW Modules shall support

before linking

SRS\_BSW\_00378 AUTOSAR shall provide a

SRS\_BSW\_00373 The main processing function of

convention

boolean type

16 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

SWS\_MemIf\_00045

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW

a function to read out the version information of a dedicated module implementation

pointer to a configuration structure as single parameter

instances of BSW modules shall

exclusively for one module shall be separated into a dedicated

initialized shall be configurable

SW-C shall report error events only after the DEM is fully

information is done within the

interfaces shall be describable with the means of the SW-C

functions shall not be allowed to

template shall provide means to model the defined trigger conditions of schedulable

consistency of data which is shared between BSW modules

and documented in the BSW module description template

main processing function(s) has to be executed in a specific

SRS\_BSW\_00429 Access to OS is restricted SWS\_MemIf\_00999 SRS\_BSW\_00432 Modules should have separate SWS\_MemIf\_00999

module is called

SRS\_BSW\_00407 Each BSW module shall provide

SRS\_BSW\_00413 An index-based accessing of the

be done

SRS\_BSW\_00414 Init functions shall have a

SRS\_BSW\_00415 Interfaces which are provided

header file

SRS\_BSW\_00416 The sequence of modules to be

SRS\_BSW\_00417 Software which is not part of the

SRS\_BSW\_00422 Pre-de-bouncing of error status

DEM

SRS\_BSW\_00423 BSW modules with AUTOSAR

SRS\_BSW\_00424 BSW module main processing

SRS\_BSW\_00425 The BSW module description

objects

SRS\_BSW\_00426 BSW Modules shall ensure data

SRS\_BSW\_00427 ISR functions shall be defined

SRS\_BSW\_00428 A BSW module shall state if its

order or sequence

Template

enter a wait state

operational.

17 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

SWS\_MemIf\_00999

SWS\_MemIf\_00040

SWS\_MemIf\_00017

SWS\_MemIf\_00011,

SWS\_MemIf\_00018, SWS\_MemIf\_00019,

SWS\_MemIf\_00010, SWS\_MemIf\_00017, SWS\_MemIf\_00039, SWS\_MemIf\_00040, SWS\_MemIf\_00041, SWS\_MemIf\_00042, SWS\_MemIf\_00043,

SWS\_MemIf\_00022

SWS\_MemIf\_00044

SWS\_MemIf\_00039

SWS\_MemIf\_00041

SWS\_MemIf\_00046

SWS\_MemIf\_00018, SWS\_MemIf\_00035

SWS\_MemIf\_00020, SWS\_MemIf\_00022

SWS\_MemIf\_00044, SWS\_MemIf\_00046

main processing functions for read/receive and write/transmit

only allowed to be called from task bodies provided by the

provide a write service that operates only on complete configured logical blocks

Interface shall provide uniform access to the API services of the underlying memory abstraction

Interface shall allow the selection of an underlying memory abstraction module by

Interface shall allow the precompile time configuration of the number of underlying memory

Interface shall preserve the functionality of the underlying memory abstraction module

Interface shall only check those parameters that are used within

provide a service to invalidate a

provide a read service that allows reading all or part of a

provide a service that allows canceling an ongoing asynchronous operation

provide an erase service that operates only on complete logical blocks containing

using a device index

abstraction modules

the interface itself

data path

BSW Scheduler

SRS\_BSW\_00433 Main processing functions are

SRS\_MemHwAb\_14010 The FEE and EA modules shall

modules

SRS\_MemHwAb\_14019 The Memory Abstraction

SRS\_MemHwAb\_14020 The Memory Abstraction

SRS\_MemHwAb\_14021 The Memory Abstraction

SRS\_MemHwAb\_14022 The Memory Abstraction

SRS\_MemHwAb\_14023 The Memory Abstraction

SRS\_MemHwAb\_14028 The FEE and EA modules shall

SRS\_MemHwAb\_14029 The FEE and EA modules shall

SRS\_MemHwAb\_14031 The FEE and EA modules shall

SRS\_MemHwAb\_14032 The FEE and EA modules shall

immediate data

logical block

logical block

18 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00019, SWS\_MemIf\_00020

SRS\_SPAL\_00157 All drivers and handlers of the

handlers

SRS\_SPAL\_12056 All driver modules shall allow the

SRS\_SPAL\_12057 All driver modules shall

SRS\_SPAL\_12063 All driver modules shall only

SRS\_SPAL\_12064 All driver modules shall raise an

operations

SRS\_SPAL\_12067 All driver modules shall set their

SRS\_SPAL\_12068 The modules of the MCAL shall

SRS\_SPAL\_12069 All drivers of the SPAL that

SRS\_SPAL\_12075 All drivers with random

SRS\_SPAL\_12077 All drivers shall provide a non

SRS\_SPAL\_12078 The drivers shall be coded in a

SRS\_SPAL\_12092 The driver's API shall be

SRS\_SPAL\_12125 All driver modules shall only

SRS\_SPAL\_12129 The ISRs shall be responsible

SRS\_SPAL\_12163 All driver modules shall

resources

manager

resources

initialization

SRS\_SPAL\_12263 The implementation of all driver

sequence

up reason

application buffers

blocking implementation

way that is most efficient in terms of memory and runtime

accessed by its handler or

initialize the configured

for resetting the interrupt flags and calling the according notification function

implement an interface for de-

modules shall allow the

mechanism

initialization

AUTOSAR Basic Software shall

static configuration of notification

implement an interface for

support raw value mode

error if the change of the operation mode leads to degradation of running

wake-up conditions depending on the selected operation mode

be initialized in a defined

wake up from a wake-up interrupt shall report the wake-

streaming capabilities shall use

implement notification mechanisms of drivers and

19 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00023

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

configuration of specific module parameter types at link time

initialized by MCAL drivers and/or the MCU driver

specific behavior after a development error detection

initialization of controller

implementations

shall be published

shall be combined and

SRS\_SPAL\_12462 The register initialization settings

SRS\_SPAL\_12463 The register initialization settings

forwarded

registers shall apply to all driver

SRS\_SPAL\_12265 Configuration data shall be kept constant

SRS\_SPAL\_12448 All driver modules shall have a

SRS\_SPAL\_12267 Wakeup sources shall be

SRS\_SPAL\_12461 Specific rules regarding

20 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

<span id="page-20-0"></span>**7 Functional specification**

<span id="page-20-1"></span>**7.1 Error classification**

may occur in BSW modules.

**7.1.1 Development Errors**

**[SWS\_MemIf\_00006]**⌈

**7.1.2 Runtime Errors**

**7.1.3 Transient Faults**

<span id="page-20-4"></span>There are no runtime errors.

<span id="page-20-5"></span>There are no transient faults.

**7.1.4 Production Errors**

There are no production errors.

<span id="page-20-6"></span>**7.1.5 Extended Production Errors**

There are no extended production errors.

<span id="page-20-2"></span>the respective subsections below.

21 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

The section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error value*

API service called with wrong device index parameter MEMIF\_E\_PARAM\_DEVICE 0x01

API service called with NULL pointer argument MEMIF\_E\_PARAM\_POINTER 0x02

<span id="page-20-3"></span>⌋(SRS\_BSW\_00337, SRS\_BSW\_00386, SRS\_BSW\_00327)

<span id="page-21-0"></span>**8 API specification**

<span id="page-21-1"></span>**8.1 Imported types**

In this chapter, all types included from the following modules are listed:

MemAcc.h MemAcc\_AddressAreaIdType (draft)

MemAcc.h MemAcc\_AddressType (draft)

MemAcc.h MemAcc\_JobResultType (draft)

**[SWS\_MemIf\_00010]** ⌈The types specified in this chapter shall not be changed or extended for a specific memory abstraction module or hardware platform. ⌋

**[SWS\_MemIf\_00011]** ⌈The data type for the memory device index shall be uint8. The lowest value to be used for this device index shall be 0. The allowed range of indices

thus shall be 0..MEMIF\_NUMBER\_OF\_DEVICES-1. ⌋ (SRS\_MemHwAb\_14020)

MemAcc.h MemAcc\_LengthType (draft)

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

MemAcc.h MemAcc\_DataType (draft)

*Module Header File Imported Type*

<span id="page-21-2"></span>**8.1.1 Standard types**

**[SWS\_MemIf\_00037]**⌈

⌋(SRS\_BSW\_00392)

<span id="page-21-3"></span>**8.2 Type definitions**

(SRS\_MemHwAb\_14022)

<span id="page-21-4"></span>**8.2.1 MemIf\_StatusType**

*Name* MemIf\_StatusType

MEMIF\_UNINIT --

MEMIF\_IDLE --

**[SWS\_MemIf\_00064]**⌈

*Kind* Enumeration

*Range*

MemAcc

Std

22 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

been initialized (yet).

idle.

The underlying abstraction module or device driver has not

The underlying abstraction module or device driver is currently

The underlying abstraction module or device driver is currently

1. The requested block is inconsistent, it may contain

The requested block has been marked as invalid, the

corrupted data. 2. Block is NOT found.

requested operation can not be performed.

The underlying abstraction module is busy with internal management operations. The underlying device driver can be

MEMIF\_BUSY --

MEMIF\_BUSY\_ INTERNAL --

*Available* 

*Range*

*Available* 

*via* MemIf.h

⌋(SRS\_BSW\_00392)

<span id="page-22-1"></span>**8.3 Function definitions**

*via* MemIf.h

⌋(SRS\_BSW\_00392)

*Kind* Enumeration

<span id="page-22-0"></span>**8.2.2 MemIf\_JobResultType**

**[SWS\_MemIf\_00065]**{OBSOLETE} ⌈

MEMIF\_JOB\_

MEMIF\_BLOCK\_

MEMIF\_BLOCK\_

*Description* Denotes the result of the last job.

INCONSISTENT --

INVALID --

**Tags:** atp.Status=obsolete

(SRS\_MemHwAb\_14019, SRS\_MemHwAb\_14022)

(SRS\_MemHwAb\_14020, SRS\_MemHwAb\_14021)

*Name* MemIf\_JobResultType (obsolete)

busy.

busy or idle.

*Description* Denotes the current status of the underlying abstraction module and device drive.

MEMIF\_JOB\_OK -- The job has been finished successfully.

MEMIF\_JOB\_PENDING -- The job has not yet been finished.

CANCELED -- The job has been canceled.

MEMIF\_JOB\_FAILED -- The job has not been finished successfully.

23 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

**[SWS\_MemIf\_00017]** ⌈The API specified in this chapter shall be mapped to the API of the underlying memory abstraction modules. For functional behavior refer to the specification of those modules respectively to that of the underlying memory drivers. ⌋

**[SWS\_MemIf\_00018]** ⌈The parameter DeviceIndex shall be used for selection of memory abstraction modules (and thus memory devices). If only one memory abstraction module is configured, the parameter DeviceIndex shall be ignored. ⌋

**[SWS\_MemIf\_00019]** ⌈If only one memory abstraction module is configured, the Memory Abstraction Interface shall be implemented as a set of macros mapping the Memory Abstraction Interface API to the API of the corresponding memory

**[SWS\_MemIf\_00020]** ⌈If more than one memory abstraction module is configured, the Memory Abstraction Interface shall use efficient mechanisms to map the API calls to the appropriate memory abstraction module. ⌋ (SRS\_SPAL\_12078,

*Note: One solution is to use tables of pointers to functions where the parameter* 

*Note: The service IDs given in this interface specification are related to the service IDs of the underlying memory abstraction module(s). For that reason, they may not* 

**[SWS\_MemIf\_00022]** ⌈If more than one memory abstraction module is configured and development error detection is enabled for this module, the functions of the Memory Abstraction Interface API shall check the parameter DeviceIndex for being an existing device or the broadcast identifier within the module's services. ⌋

**[SWS\_MemIf\_00023]** ⌈The functions of the Memory Abstraction Interface API shall report detected errors attributed to an illegal parameter DeviceIndex to the Default Error Tracer (DET) with the error code MEMIF\_E\_PARAM\_DEVICE and the called service

**[SWS\_MemIf\_00024]** ⌈If a called function of the Memory Abstraction Interface API has detected an error attributed to an illegal parameter DeviceIndex and has a

abstraction module. ⌋ (SRS\_SPAL\_12078, SRS\_MemHwAb\_14021)

#define MemIf\_Write(DeviceIndex, BlockNumber, DataPtr) \

#define MemIf\_Write(DeviceIndex, BlockNumber, DataPtr) \

MemIf\_WriteFctPtr[DeviceIndex](BlockNumber,DataPtr)

(SRS\_BSW\_00323, SRS\_MemHwAb\_14021, SRS\_MemHwAb\_14023)

shall not be executed. ⌋ (SRS\_BSW\_00386, SRS\_SPAL\_12448)

All other functions: E\_NOT\_OK. ⌋( SRS\_BSW\_00369)

Fee\_Write(BlockNumber, DataPtr)

*DeviceIndex is used as array index.*

return value, it shall be set as follows:

<span id="page-23-0"></span>**8.3.1 MemIf\_Read**

*Service* 

**[SWS\_MemIf\_00039]**⌈

*Name* MemIf\_Read

MemIf\_GetStatus: MEMIF\_UNINIT MemIf\_GetJobResult: MEMIF\_JOB\_FAILED

*Syntax* Std\_ReturnType MemIf\_Read (

uint16 DeviceIndex,

Example:

Example:

*start with 0.*

SRS\_MemHwAb\_14021)

24 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

uint16 BlockNumber, uint16 BlockOffset, uint8\* DataBufferPtr,

uint16 Length

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Device Index --

Block

Block

Data

Std\_- Return-Type

Number --

Offset --

Length --

BufferPtr --

by the parameter DeviceIndex.

⌋(SRS\_MemHwAb\_14029, SRS\_MemHwAb\_14022)

Std\_ReturnType MemIf\_Write ( uint16 DeviceIndex, uint16 BlockNumber,

const uint8\* DataBufferPtr

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(out)*

*(inout)* None

*Available via* MemIf.h

<span id="page-24-0"></span>**8.3.2 MemIf\_Write**

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x03

**[SWS\_MemIf\_00040]**⌈

*Name* MemIf\_Write

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*(in)*

*[hex]* 0x02

25 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

In case development error detection is enabled for the Memory

*Description* Invokes the "Read" function of the underlying memory abstraction module selected

Abstraction Interface and a development error is detected according to SWS\_MemIf\_00022 the function shall return E\_NOT\_OK else it shall return the value of the called function of the underlying module.

In case development error detection is enabled for the Memory

*Description* Invokes the "Write" function of the underlying memory abstraction module selected

Abstraction Interface and a development error is detected according to SWS\_MemIf\_00022 the function shall return E\_NOT\_OK else it shall return the value of the called function of the underlying module.

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(inout)* None

*(out)* None

*Available via* MemIf.h

<span id="page-25-0"></span>**8.3.3 MemIf\_Cancel**

**[SWS\_MemIf\_00041]**⌈

*Service ID [hex]* 0x04

*(inout)* None

*(out)* None

*Return value* None

*Available via* MemIf.h

*Syntax*

*Parameters* 

*Parameters* 

*Service Name* MemIf\_Cancel

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

Device Index --

Block

Data

Std\_- Return-Type

by the parameter DeviceIndex.

⌋(SRS\_MemHwAb\_14010, SRS\_MemHwAb\_14022)

void MemIf\_Cancel ( uint16 DeviceIndex

*Parameters (in)* DeviceIndex --

selected by the parameter DeviceIndex.

Number --

BufferPtr --

*(in)*

26 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

*Description* Invokes the "Cancel" function of the underlying memory abstraction module

⌋(SRS\_MemHwAb\_14031, SRS\_MemHwAb\_14022)

uint16 DeviceIndex

MemIf\_StatusType MemIf\_GetStatus (

*Parameters (in)* DeviceIndex --

*Return value* MemIf\_StatusType --

MEMIF\_IDLE – if all underlying devices have returned this state

selected by the parameter DeviceIndex.

*Description* Invokes the "GetStatus" function of the underlying memory abstraction module

**[SWS\_MemIf\_00035]** ⌈If the function MemIf\_GetStatus is called with the device index denoting a broadcast to all configured devices (MEMIF\_BROADCAST\_ID), the Memory Abstraction Interface module shall call the "GetStatus" functions of all

MEMIF\_UNINIT – if at least one device returned this state, all other returned

MEMIF\_BUSY – if at least one configured device returned this state and no

 MEMIF\_BUSY\_INTERNAL – if at least one configured device returned this state and no other device returned MEMIF\_BUSY or MEMIF\_UNINIT ⌋

*Note: The special "broadcast" device ID in the call to MemIf\_GetStatus is used to* 

<span id="page-26-0"></span>**8.3.4 MemIf\_GetStatus**

*Service Name* MemIf\_GetStatus

)

**[SWS\_MemIf\_00042]**⌈

*Service ID [hex]* 0x05

*(inout)* None

*(out)* None

*Available via* MemIf.h

⌋(RS\_BRF\_02272, SRS\_MemHwAb\_14022)

states shall be ignored

(SRS\_MemHwAb\_14020)

<span id="page-26-1"></span>**8.3.5 MemIf\_GetJobResult**

**[SWS\_MemIf\_00043]**⌈

underlying devices in turn. It shall return the value

other device returned MEMIF\_UNINIT

*query whether all devices are idle in order to shut down the ECU.*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters* 

*Parameters* 

27 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

In case development error detection is enabled for the Memory

*Description* Invokes the "GetJobResult" function of the underlying memory abstraction module

selected by the parameter DeviceIndex.

Std\_ReturnType MemIf\_InvalidateBlock (

uint16 DeviceIndex, uint16 BlockNumber

Abstraction Interface and a development error is detected according to SWS\_MemIf\_00022 the function shall return MEMIF\_JOB\_FAILED else it shall return the value of the called function of the underlying module.

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(inout)* None

*(out)* None

*Available via* MemIf.h

**[SWS\_MemIf\_00044]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*(in)*

*[hex]* 0x07

*Parameters* None

<span id="page-27-0"></span>⌋(SRS\_MemHwAb\_14022) **8.3.6 MemIf\_InvalidateBlock**

*Name* MemIf\_InvalidateBlock

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Device Index --

Block

Number --

*(in)*

*[hex]* 0x06

*Name* MemIf\_GetJobResult

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Device Index --

MemIf\_- Job-Result-Type

MemIf\_JobResultType MemIf\_GetJobResult (

uint16 DeviceIndex

28 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

In case development error detection is enabled for the Memory

*Description* Invokes the "InvalidateBlock" function of the underlying memory abstraction module

void MemIf\_GetVersionInfo (

*Parameters (out)* VersionInfoPtr Pointer to standard version information structure.

Std\_VersionInfoType\* VersionInfoPtr

selected by the parameter DeviceIndex.

⌋(SRS\_MemHwAb\_14028, SRS\_MemHwAb\_14022)

Abstraction Interface and a development error is detected according to SWS\_MemIf\_00022 the function shall return E\_NOT\_OK else it shall return the value of the called function of the underlying module.

*(inout)*

*Parameters* 

*Return value*

*(out)* None

*Available via* MemIf.h

**[SWS\_MemIf\_00045]**⌈

*Service ID [hex]* 0x08

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* MemIf.h

<span id="page-28-1"></span>**8.3.8 MemIf\_EraseImmediateBlock**

*Name* MemIf\_EraseImmediateBlock

uint16 DeviceIndex, uint16 BlockNumber

⌋(SRS\_BSW\_00407)

**[SWS\_MemIf\_00046]**⌈

)

*Service* 

*Syntax*

*Syntax*

<span id="page-28-0"></span>**8.3.7 MemIf\_GetVersionInfo**

*Service Name* MemIf\_GetVersionInfo

)

*Description* Returns version information.

Std\_- Return-Type

29 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

Std\_ReturnType MemIf\_EraseImmediateBlock (

In case development error detection is enabled for the Memory

*Description* Invokes the "EraseImmediateBlock" function of the underlying memory abstraction

None, the NVRAM manager shall provide the callback routines for the underlying

module selected by the parameter DeviceIndex.

⌋(SRS\_MemHwAb\_14032, SRS\_MemHwAb\_14022)

None, there are no asynchronous functions in this module.

*File Description*

Ea\_Erase- Ea.h Erases the block BlockNumber.

Abstraction Interface and a development error is detected according to SWS\_MemIf\_00022 the function shall return E\_NOT\_OK else it shall return the value of the called function of the underlying module.

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(inout)* None

*(out)* None

*Available via* MemIf.h

*(in)*

*[hex]* 0x09

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Device Index --

Block

Std\_- Return-Type

<span id="page-29-0"></span>**8.4 Call-back notifications**

memory abstraction modules.

<span id="page-29-1"></span>**8.5 Scheduled functions**

<span id="page-29-2"></span>**8.6 Expected Interfaces**

<span id="page-29-3"></span>**8.6.1 Mandatory Interfaces**

**[SWS\_MemIf\_00047]**⌈

*API Function Header* 

the module.

Number --

30 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

This chapter defines all interfaces which are required to fulfill the core functionality of

Immediate-Block

Ea\_Invalidate-

Fee\_Erase-Immediate-Block

Fee\_Get-

MemAcc\_- Cancel (draft)

MemAcc\_Get-JobResult (draft)

MemAcc\_- Read (draft)

MemAcc\_- Write (draft)

⌋(SRS\_BSW\_00384)

**[SWS\_MemIf\_00048]**⌈

⌋(SRS\_BSW\_00385)

of the module.

<span id="page-30-0"></span>**8.6.2 Optional Interfaces**

Fee\_- Invalidate-Block

Ea\_GetStatus Ea.h Service to return the Status.

Status Fee.h Service to return the status.

Mem Acc.h

Mem Acc.h

Mem Acc.h

Mem Acc.h

Block Ea.h Invalidates the block BlockNumber.

Fee.h Service to erase a logical block.

Fee.h Service to invalidate a logical block.

**Tags:** atp.Status=draft

uncorrectable ECC error. **Tags:** atp.Status=draft

**Tags:** atp.Status=draft

*API Function Header File Description*

addressAreaId. **Tags:** atp.Status=draft

Triggers a cancel operation of the pending job for the address area referenced by the addressAreaId. Cancelling affects only jobs in pending

Returns the consolidated job result of the address area referenced by

Triggers a read job to copy data from the source address into the referenced destination data buffer. The result of this service can be retrieved using the MemAcc\_GetJobResult API. If the read operation was successful, the result of the job is MEMACC\_MEM\_OK. If the read operation failed, the result of the job is either MEMACC\_MEM\_FAILED in

case of a general error or MEMACC\_MEM\_ECC\_CORRECTED/ MEMACC\_MEM\_ECC\_UNCORRECTED in case of a correctable/

using the MemAcc\_GetJobResult API. If the write operation was successful, the job result is MEMACC\_MEM\_OK. If there was an issue

writing the data, the result is MEMACC\_MEM\_FAILED.

Triggers a write job to store the passed data to the provided address area with given address and length. The result of this service can be retrieved

state. For any other states, the request will be ignored.

31 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

Det\_ReportError Det.h Service to report development errors.

This chapter defines all interfaces which are required to fulfill an optional functionality

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The names of these kind of

<span id="page-31-0"></span>**8.6.3 Configurable interfaces**

interfaces is not fixed because they are configurable.

There are no configurable interfaces for this module.

32 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

<span id="page-32-0"></span>**9 Sequence diagrams**

Refer to the specifications of the memory abstraction modules.

33 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

MemIfDevErrorDetect: EcucBooleanParamDef

MemIfNumberOfDevices: EcucIntegerParamDef

MemIfVersionInfoApi: EcucBooleanParamDef

<span id="page-33-0"></span>**10 Configuration specification**

*SWS Item* **ECUC\_MemIf\_00025 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

+container

<span id="page-33-3"></span>**10.1.2 MemIfGeneral**

*Parent Container* MemIf

*Configuration Parameters* 

*SWS Item* **ECUC\_MemIf\_00034 :** 

*SWS Item* **ECUC\_MemIf\_00035 :** *Name* MemIfDevErrorDetect

*Container Name* MemIfGeneral

*Parent Container* MemIfGeneral

*Container Name Multiplicity Scope / Dependency* 

MemIfGeneral: EcucParamConfContainerDef

**10.1.1 MemIf**

*Included Containers* 

MemIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

*Module Name MemIf*

*Post-Build Variant Support* false

<span id="page-33-1"></span>**10.1 Containers and configuration parameters**

<span id="page-33-2"></span>meaning of the parameters are described in Chapter [7](#page-20-0) and Chapter [8.](#page-21-0)

The following chapters summarize all configuration parameters. The detailed

*Module Description* Configuration of the MemIf (Memory Abstraction Interface) module.

MemIfGeneral 1 Configuration of the memory abstraction interface (Memif)

+parameter

+parameter

+parameter

*Description* Configuration of the memory abstraction interface (Memif) module.

*Description* Switches the development error detection and notification on or off.

**Figure 2: MemIf Configuration Layout**

defaultValue = false

max = 2 min = 1

defaultValue = false

module.

34 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

true: detection and notification is enabled.

false: detection and notification is disabled.

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 1 .. 2 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* MemIfGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_MemIf\_00033 :**  *Name* MemIfNumberOfDevices

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_MemIf\_00032 :**  *Name* MemIfVersionInfoApi *Parent Container* MemIfGeneral

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Concrete number of underlying memory abstraction modules.

*Link time* -- *Post-build time* --

true: Version info API enabled. false: Version info API disabled.

*Link time* -- *Post-build time* --

*Description* Pre-processor switch to enable / disable the API to read out the modules

Count number of configured EA and FEE modules.

Calculation Formula:

*Value Configuration Class Pre-compile time* X All Variants

version information.

*Value Configuration Class Pre-compile time* X All Variants

35 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface

<span id="page-35-0"></span>**11 Not applicable requirements**

SRS\_SPAL\_12077, SRS\_SPAL\_12092, SRS\_SPAL\_12265)

**[SWS\_MemIf\_00999]** ⌈These requirements are not applicable to this specification. ⌋ (SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00159, SRS\_BSW\_00170, SRS\_BSW\_00380, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00375, SRS\_BSW\_00101, SRS\_BSW\_00416, SRS\_BSW\_00406, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_BSW\_00300, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00373, SRS\_BSW\_00314, SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00304, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00358, SRS\_BSW\_00414, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00330, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_BSW\_00334, SRS\_SPAL\_12263, SRS\_SPAL\_12056, SRS\_SPAL\_12267, SRS\_SPAL\_12057, SRS\_SPAL\_12125, SRS\_SPAL\_12163, SRS\_SPAL\_12461, SRS\_SPAL\_12462, SRS\_SPAL\_12463, SRS\_SPAL\_12068, SRS\_SPAL\_12069, SRS\_SPAL\_00157, SRS\_SPAL\_12063, SRS\_SPAL\_12075, SRS\_SPAL\_12129, SRS\_SPAL\_12064, SRS\_SPAL\_12067,

36 of 36 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface