1 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

**Document Change History**

Editorial changes

Abstraction Interface

Editorial changes

requirements

Editorial changes

Editorial changes

documentation

module's main function

of function Fee\_Write

 New configuration parameter FeeMainFunctionPeriod

Removed chapter(s) on change

Block result

Updated tracing information

Links to requirements added

 Requirements linked to features, general and module specific

Timing requirement removed from

"const" qualifier added to prototype

MEMIF\_BLOCK\_INCONSISTENT extended to blocks which can't be foundError classification reworked

**Date Release Changed by Change Description**

Document Title Specification of Memory

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2017-12-08 4.3.1 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 285

**Document Status** Final

**Part of Standard Release** 4.3.1

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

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

SWS\_BSWGeneral

10 added

(clean-up)

added

extended

added

adapted

adjusted

Initial Release

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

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

3 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

8.6.3 Configurable interfaces [.........................................................................](#page-26-1) 27

9 Sequence diagrams [..........................................................................................](#page-27-0) 28

10 [Configuration specification.............................................................................](#page-28-0) 29

11 Not applicable requirements [..........................................................................](#page-30-0) 31

10.1 [Containers and configuration parameters](#page-28-1) ................................................ 29 10.1.1 [MemIf.................................................................................................](#page-28-2) 29 10.1.2 [MemIfGeneral....................................................................................](#page-28-3) 29

5 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

**Memory Hardware Abstraction:: EEPROM Abstraction**

**Memory Driv ers:: EEPROM Driv er**

<span id="page-5-0"></span>**1 Introduction and functional overview**

modules) (see [Figure 1\)](#page-5-1).

**id Component Model**

**NVRAM Manager**

**Memory Hardware Abstraction**

**Memory Hardware Abstraction:: Flash EEPROM Emulation**

**Memory Driv ers:: Flash Driv er**

**Memory Driv ers**

on a uniform linear address space.

This specification describes the functionality, API and configuration of the AUTOSAR Basic Software Module "Memory Abstraction Interface" (MemIf). This module allows the NVRAM manager to access several memory abstraction modules (FEE or EA

**Memory Hardware Abstraction::Memory Abstraction Interface**

**Memory Driv ers:: Vendor Specific Library**

**Figure 1: Module overview of memory hardware abstraction layer**

<span id="page-5-1"></span>The Memory Abstraction Interface (MemIf) shall abstract from the number of underlying FEE or EA modules and provide upper layers with a virtual segmentation

6 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

<span id="page-6-0"></span>**2 Acronyms and abbreviations**

*Description:*

EA EEPROM Abstraction

NvM NVRAM Manager

FEE Flash EEPROM Emulation

MemIf Memory Abstraction Interface

NVRAM Non-volatile RAM (Random Access Memory)

device / communication media.

*Abbreviation / Acronym:*

Vendor specific

library

Acronyms and abbreviations which have a local scope and therefore are not

Fast Mode E.g. during startup / shutdown the underlying driver may be switched into fast mode

Slow Mode During normal operation the underlying driver may be used in slow mode in order to

*capabilities of the underlying device. Whether it is done depends on the* 

*capabilities of the underlying device. Whether it is done depends on the* 

*Note: Whether this is possible depends on the implementation of the driver and the* 

*configuration of the NVRAM manager and thus on the needs of a specific project.*

reduce the resource usage in terms of runtime or blocking time of the underlying

*Note: Whether this is possible depends on the implementation of the driver and the* 

*configuration of the NVRAM manager and thus on the needs of a specific project.*

A vendor specific library is an ICC-2 implementation of the FEE/FLS and EA/EEP modules respectively. It provides the same upper layer interface (API) and

in order to allow for fast reading / writing in those phases.

functionality as the corresponding ICC-3 implementation.

contained in the AUTOSAR glossary must appear in a local glossary.

EEPROM Electrically Erasable and Programmable ROM (Read Only Memory)

LSB Least significant bit / byte (depending on context). Here it's bit.

MSB Most significant bit / byte (depending on context). Here it's bit.

7 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

<span id="page-7-0"></span>**3 Related documentation**

<span id="page-7-1"></span>**3.1 Input documents** 

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

[4] General Requirements on SPAL AUTOSAR\_SRS\_SPALGeneral.pdf

[6] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

[7] Specification of NVRAM Manager AUTOSAR\_SWS\_NVRAMManager.doc

<span id="page-7-2"></span>**3.2 Related standards and norms**

[8] Specification of Flash EEPROM Emulation AUTOSAR\_SWS\_FlashEEPROMEmulation.pdf

[9] Specification of EEPROM Abstraction AUTOSAR\_SWS\_EEPROMAbstraction.pdf

<span id="page-7-3"></span>**3.3 Related specification**

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf.pdf

[3] General Requirements on Basic Software Modules

[5] Requirements on Memory Hardware Abstraction Layer

AUTOSAR\_SRS\_MemoryHWAbstractionLayer.doc

[7] General Specification of Basic Software Modules

8 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

<span id="page-8-0"></span>**4 Constraints and assumptions**

<span id="page-8-2"></span>**4.2 Applicability to car domains**

<span id="page-8-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

9 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

<span id="page-9-0"></span>**5 Dependencies to other modules**

**[SWS\_MemIf\_00002]** ⌈ The file include structure shall be as follows: ⌋ (SRS\_BSW\_00381, SRS\_BSW\_00383, SRS\_BSW\_00384, SRS\_BSW\_00346,

<span id="page-9-1"></span>**5.1 Header File structure** 

*Abstraction Interface.*

SRS\_BSW\_00158, SRS\_BSW\_00301)

10 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

**Figure 2: Memory Abstraction Layer File Include Structure**

*Note: Only header files of such memory abstraction modules (FEE, EA) which are present in a specific implementation / configuration shall be included by the Memory* 

SWS\_MemIf\_00042

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00002

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

<span id="page-10-0"></span>**6 Requirements traceability**

RS\_BRF\_02272 AUTOSAR shall offer tracing of

SRS\_BSW\_00005 Modules of the µC Abstraction

SRS\_BSW\_00006 The source code of software

interfaces

dependent.

SRS\_BSW\_00007 All Basic SW Modules written in

SRS\_BSW\_00009 All Basic SW Modules shall be

SRS\_BSW\_00010 The memory consumption of all

platforms.

SRS\_BSW\_00101 The Basic Software Module

SRS\_BSW\_00158 All modules of the AUTOSAR

SRS\_BSW\_00159 All modules of the AUTOSAR

beings

SRS\_BSW\_00161 The AUTOSAR Basic Software

layers

SRS\_BSW\_00162 The AUTOSAR Basic Software

SRS\_BSW\_00160 Configuration files of

implementation

**Requirement Description Satisfied by**

RS\_BRF\_01472 AUTOSAR shall support modes SWS\_MemIf\_00038

application software behavior

Layer (MCAL) may not have hard coded horizontal

Abstraction Layer (MCAL) shall not be processor and compiler

C language shall conform to the MISRA C 2012 Standard.

documented according to a

Basic SW Modules shall be documented for a defined configuration for all supported

shall be able to initialize variables and hardware in a separate initialization function

Basic Software shall strictly separate configuration from

Basic Software shall support a tool based configuration

AUTOSAR Basic SW module shall be readable for human

shall provide a microcontroller abstraction layer which provides a standardized interface to higher software

shall provide a hardware

abstraction layer

common standard.

modules above the µC

11 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00002

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SRS\_BSW\_00164 The Implementation of interrupt

SRS\_BSW\_00168 SW components shall be tested

SRS\_BSW\_00172 The scheduling strategy that is

system

SRS\_BSW\_00300 All AUTOSAR Basic Software

SRS\_BSW\_00301 All AUTOSAR Basic Software

SRS\_BSW\_00302 All AUTOSAR Basic Software

SRS\_BSW\_00304 All AUTOSAR Basic Software

SRS\_BSW\_00306 AUTOSAR Basic Software

SRS\_BSW\_00307 Global variables naming

SRS\_BSW\_00308 AUTOSAR Basic Software

modules

data types

convention

the C file

keyword

SRS\_BSW\_00314 All internal driver modules shall

routine

SRS\_BSW\_00321 The version numbers of

SRS\_BSW\_00309 All AUTOSAR Basic Software

SRS\_BSW\_00170 The AUTOSAR SW

service routines shall be done by the Operating System, complex drivers or modules

by a function defined in a common API in the Basis-SW

Components shall provide information about their

dependency from faults, signal qualities, driver demands

built inside the Basic Software Modules shall be compatible with the strategy used in the

Modules shall be identified by an unambiguous name

Modules shall only import the

Modules shall use the following data types instead of native C

Modules shall be compiler and

Modules shall not define global data in their header files, but in

Modules shall indicate all global data with read-only purposes by explicitly assigning the const

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_MemIf\_00999

separate the interrupt frame definition from the service

AUTOSAR Basic Software

platform independent

necessary information

Modules shall only export information needed by other

12 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

SWS\_MemIf\_00022

SWS\_MemIf\_00999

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

SWS\_MemIf\_00002

SWS\_MemIf\_00999

SWS\_MemIf\_00999

Modules shall be enumerated according specific rules

Modules shall check passed API parameters for validity

routines and functions that are running in interrupt context

SRS\_BSW\_00327 Error values naming convention SWS\_MemIf\_00006

macros instead of functions where source code is used and

shall be specified if it is called from interrupt context or not

shall provide an XML file that contains the meta data

Modules shall avoid the duplication of code

shall be kept short

runtime is critical

relevant error status

contains all needed

code, even mixed

AUTOSAR ECU out of modules provided as source code and modules provided as object

specification and configuration of Basic SW modules shall be preferably in physical time unit

Modules shall provide at least a

basic set of module files

different instances of BSW drivers shall be in place

and constants shall be placed and organized in a standard

informations

SRS\_BSW\_00323 All AUTOSAR Basic Software

SRS\_BSW\_00325 The runtime of interrupt service

SRS\_BSW\_00328 All AUTOSAR Basic Software

SRS\_BSW\_00330 It shall be allowed to use

SRS\_BSW\_00333 For each callback function it

SRS\_BSW\_00334 All Basic Software Modules

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00337 Classification of development errors

SRS\_BSW\_00341 Module documentation shall

SRS\_BSW\_00342 It shall be possible to create an

SRS\_BSW\_00346 All AUTOSAR Basic Software

SRS\_BSW\_00348 All AUTOSAR standard types

type header file

SRS\_BSW\_00347 A Naming seperation of

SRS\_BSW\_00339 Reporting of production

SRS\_BSW\_00343 The unit of time for

13 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00024

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00002

SWS\_MemIf\_00002

SWS\_MemIf\_00002, SWS\_MemIf\_00047

SRS\_BSW\_00353 All integer type definitions of

header

SRS\_BSW\_00359 All AUTOSAR Basic Software

SRS\_BSW\_00360 AUTOSAR Basic Software

SRS\_BSW\_00361 All mappings of not

SRS\_BSW\_00358 The return type of init()

target and compiler specific scope shall be placed and organized in a single type

functions implemented by AUTOSAR Basic Software Modules shall be void

Modules callback functions shall avoid return types other

Modules callback functions are allowed to have parameters

standardized keywords of compiler specific scope shall be placed and organized in a compiler specific type and

Modules shall not return specific development error

pointers as API parameter is forbidden for all AUTOSAR Basic Software Modules

of each AUTOSAR Basic Software Module shall be named according the defined

report wake-up reasons

stored in memory shall be placed into separate c-files

specifications shall specify which other configuration files from other modules they use at

specifications shall specify at

least in the description

parameters shall be placed into a separate configuration

than void if possible

keyword header

codes via the API

SRS\_BSW\_00369 All AUTOSAR Basic Software

SRS\_BSW\_00373 The main processing function

SRS\_BSW\_00375 Basic Software Modules shall

SRS\_BSW\_00380 Configuration parameters being

SRS\_BSW\_00378 AUTOSAR shall provide a

SRS\_BSW\_00381 The pre-compile time

convention

boolean type

header file

SRS\_BSW\_00383 The Basic Software Module

SRS\_BSW\_00384 The Basic Software Module

SRS\_BSW\_00371 The passing of function

14 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

least in the description which other modules they require SRS\_BSW\_00385 List possible error notifications SWS\_MemIf\_00048

configuration for detecting an

achieved on object code basis in the stage after compiling and

in a separate segment and shall be loaded after the code

instances of configuration parameters shall be available

post-build configuration

multiple configuration sets

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

provide a function to read out the version information of a

parameters shall be placed into

the instances of BSW modules

pointer to a configuration structure as single parameter

exclusively for one module shall be separated into a dedicated header file

initialized shall be configurable

dedicated module implementation

a separate h-file

shall be done

from multiple sets of parameters after code has been loaded and started

SRS\_BSW\_00392 Parameters shall have a type SWS\_MemIf\_00037, SWS\_MemIf\_00064,

SRS\_BSW\_00386 The BSW shall specify the

error

SRS\_BSW\_00398 The link-time configuration is

SRS\_BSW\_00399 Parameter-sets shall be located

SRS\_BSW\_00400 Parameter shall be selected

SRS\_BSW\_00401 Documentation of multiple

SRS\_BSW\_00404 BSW Modules shall support

SRS\_BSW\_00405 BSW Modules shall support

SRS\_BSW\_00406 A static status variable

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00412 References to c-configuration

SRS\_BSW\_00413 An index-based accessing of

SRS\_BSW\_00414 Init functions shall have a

SRS\_BSW\_00415 Interfaces which are provided

SRS\_BSW\_00416 The sequence of modules to be

before linking

15 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

SWS\_MemIf\_00006, SWS\_MemIf\_00023

SWS\_MemIf\_00065, SWS\_MemIf\_00066

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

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

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00040

SWS\_MemIf\_00017

SWS\_MemIf\_00035

SWS\_MemIf\_00011, SWS\_MemIf\_00018,

SRS\_BSW\_00417 Software which is not part of

SRS\_BSW\_00422 Pre-de-bouncing of error status

DEM

SRS\_BSW\_00423 BSW modules with AUTOSAR

SRS\_BSW\_00424 BSW module main processing

SRS\_BSW\_00425 The BSW module description

objects

modules

SRS\_BSW\_00427 ISR functions shall be defined

SRS\_BSW\_00428 A BSW module shall state if its

SRS\_BSW\_00432 Modules should have separate

SRS\_BSW\_00433 Main processing functions are

SRS\_MemHwAb\_14010 The FEE and EA modules shall

SRS\_MemHwAb\_14019 The Memory Abstraction

SRS\_MemHwAb\_14020 The Memory Abstraction

data path

BSW Scheduler

SRS\_BSW\_00426 BSW Modules shall ensure

Template

the SW-C shall report error events only after the DEM is

information is done within the

interfaces shall be describable with the means of the SW-C

functions shall not be allowed

template shall provide means to model the defined trigger conditions of schedulable

data consistency of data which is shared between BSW

and documented in the BSW module description template

main processing function(s) has to be executed in a specific

SRS\_BSW\_00429 Access to OS is restricted SWS\_MemIf\_00999

main processing functions for read/receive and write/transmit

only allowed to be called from task bodies provided by the

provide a write service that operates only on complete configured logical blocks

Interface shall provide uniform access to the API services of the underlying memory abstraction modules

Interface shall allow the selection of an underlying memory abstraction module by

using a device index

order or sequence

to enter a wait state

fully operational.

16 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

SWS\_MemIf\_00022

SWS\_MemIf\_00044

SWS\_MemIf\_00039

SWS\_MemIf\_00041

SWS\_MemIf\_00046

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SRS\_MemHwAb\_14021 The Memory Abstraction

SRS\_MemHwAb\_14022 The Memory Abstraction

SRS\_MemHwAb\_14023 The Memory Abstraction

SRS\_MemHwAb\_14028 The FEE and EA modules shall

SRS\_MemHwAb\_14029 The FEE and EA modules shall

SRS\_MemHwAb\_14031 The FEE and EA modules shall

SRS\_MemHwAb\_14032 The FEE and EA modules shall

SRS\_SPAL\_00157 All drivers and handlers of the

handlers

initialization

operations

operation mode

SRS\_SPAL\_12056 All driver modules shall allow

SRS\_SPAL\_12063 All driver modules shall only

SRS\_SPAL\_12064 All driver modules shall raise

SRS\_SPAL\_12067 All driver modules shall set

SRS\_SPAL\_12057 All driver modules shall

immediate data

logical block

logical block

Interface shall allow the precompile time configuration of the number of underlying memory abstraction modules

Interface shall preserve the functionality of the underlying memory abstraction module

Interface shall only check those parameters that are used within

provide a service to invalidate a

provide a read service that allows reading all or part of a

provide a service that allows canceling an ongoing asynchronous operation

provide an erase service that operates only on complete logical blocks containing

AUTOSAR Basic Software shall implement notification mechanisms of drivers and

the static configuration of notification mechanism

implement an interface for

support raw value mode

an error if the change of the operation mode leads to degradation of running

their wake-up conditions depending on the selected

SRS\_SPAL\_12068 The modules of the MCAL shall SWS\_MemIf\_00999

the interface itself

17 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

AUTOSAR CP Release 4.3.1

SWS\_MemIf\_00018, SWS\_MemIf\_00019, SWS\_MemIf\_00020, SWS\_MemIf\_00022

SWS\_MemIf\_00010, SWS\_MemIf\_00017, SWS\_MemIf\_00038, SWS\_MemIf\_00039, SWS\_MemIf\_00040, SWS\_MemIf\_00041, SWS\_MemIf\_00042, SWS\_MemIf\_00043, SWS\_MemIf\_00044, SWS\_MemIf\_00046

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

SWS\_MemIf\_00023

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00999

SWS\_MemIf\_00019, SWS\_MemIf\_00020

be initialized in a defined

wake up from a wake-up interrupt shall report the wake-

streaming capabilities shall use

sequence

up reason

application buffers

blocking implementation

way that is most efficient in terms of memory and runtime

accessed by its handler or

initialize the configured

for resetting the interrupt flags and calling the according notification function

implement an interface for de-

configuration of specific module parameter types at link time

modules shall allow the

initialized by MCAL drivers and/or the MCU driver

specific behavior after a development error detection

initialization of controller

settings shall be published

implementations

forwarded

registers shall apply to all driver

settings shall be combined and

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

SRS\_SPAL\_12265 Configuration data shall be kept constant

SRS\_SPAL\_12448 All driver modules shall have a

SRS\_SPAL\_12267 Wakeup sources shall be

SRS\_SPAL\_12461 Specific rules regarding

SRS\_SPAL\_12462 The register initialization

SRS\_SPAL\_12463 The register initialization

18 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

<span id="page-18-0"></span>**7 Functional specification**

<span id="page-18-1"></span>**7.1 Error classification**

<span id="page-18-2"></span>**7.1.1 Development Errors**

(development/production):

API service called with wrong device index

API service called with NULL pointer argument

**7.1.2 Runtime Errors**

There are no such errors.

<span id="page-18-4"></span>**7.1.3 Transient Faults**

<span id="page-18-5"></span>There are no such errors.

**7.1.4 Production Errors**

<span id="page-18-6"></span>There are no such errors.

There are no such errors.

**7.1.5 Extended Production Errors**

parameter

19 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

**[SWS\_MemIf\_00006]** ⌈The following errors and exceptions shall be detectable by the Memory Abstraction Interface depending on its configuration

Development MEMIF\_E\_PARAM\_DEVICE 0x01

Development MEMIF\_E\_PARAM\_POINTER 0x02

*Type or error Relevance Related error code Value* 

<span id="page-18-3"></span>⌋ (SRS\_BSW\_00337, SRS\_BSW\_00386, SRS\_BSW\_00327)

AUTOSAR CP Release 4.3.1

*[hex]*

<span id="page-19-0"></span>**8 API specification**

<span id="page-19-1"></span>**8.1 Imported types**

In this chapter, all types included from the following files are listed:

**[SWS\_MemIf\_00010]** ⌈The types specified in this chapter shall not be changed or extended for a specific memory abstraction module or hardware platform. ⌋

**[SWS\_MemIf\_00011]** ⌈The data type for the memory device index shall be uint8. The lowest value to be used for this device index shall be 0. The allowed range of indices

*Range:* MEMIF\_UNINIT --The underlying abstraction module or device driver has

currently idle.

currently busy.

*Description:* Denotes the current status of the underlying abstraction module and device drive.

can be busy or idle.

MEMIF\_JOB\_FAILED --The job has not been finished successfully.

not been initialized (yet). MEMIF\_IDLE --The underlying abstraction module or device driver is

MEMIF\_BUSY --The underlying abstraction module or device driver is

MEMIF\_BUSY\_INTERNAL --The underlying abstraction module is busy with internal

management operations. The underlying device driver

thus shall be 0..MEMIF\_NUMBER\_OF\_DEVICES-1. ⌋ (SRS\_MemHwAb\_14020)

Std\_VersionInfoType

<span id="page-19-2"></span>**8.1.1 Standard types**

**[SWS\_MemIf\_00037]** ⌈

⌋ (SRS\_BSW\_00392)

<span id="page-19-3"></span>**8.2 Type definitions**

(SRS\_MemHwAb\_14022)

<span id="page-19-4"></span>**8.2.1 MemIf\_StatusType**

*Name:* MemIf\_StatusType *Type:* Enumeration

**[SWS\_MemIf\_00064]** ⌈

⌋ (SRS\_BSW\_00392)

**[SWS\_MemIf\_00065]** ⌈

<span id="page-19-5"></span>**8.2.2 MemIf\_JobResultType**

*Type:* Enumeration

*Name:* MemIf\_JobResultType

*Module Imported Type* Std\_Types Std\_ReturnType

20 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

MEMIF\_JOB\_PENDING --The job has not yet been finished.

*Range:* MEMIF\_JOB\_OK --The job has been finished successfully.

the requested operation can not be performed.

MEMIF\_JOB\_CANCELED --The job has been canceled.

*Range:* MEMIF\_MODE\_SLOW --The underlying memory abstraction modules and drivers

*Description:* Denotes the operation mode of the underlying abstraction modules and device

**[SWS\_MemIf\_00017]** ⌈The API specified in this chapter shall be mapped to the API of the underlying memory abstraction modules. For functional behavior refer to the specification of those modules respectively to that of the underlying memory drivers. ⌋

**[SWS\_MemIf\_00018]** ⌈The parameter DeviceIndex shall be used for selection of memory abstraction modules (and thus memory devices). If only one memory abstraction module is configured, the parameter DeviceIndex shall be ignored. ⌋

**[SWS\_MemIf\_00019]** ⌈If only one memory abstraction module is configured, the Memory Abstraction Interface shall be implemented as a set of macros mapping the Memory Abstraction Interface API to the API of the corresponding memory

**[SWS\_MemIf\_00020]** ⌈If more than one memory abstraction module is configured, the Memory Abstraction Interface shall use efficient mechanisms to map the API calls to the appropriate memory abstraction module. ⌋ (SRS\_SPAL\_12078,

*Note: One solution is to use tables of pointers to functions where the parameter* 

abstraction module. ⌋ (SRS\_SPAL\_12078, SRS\_MemHwAb\_14021)

are working in slow mode.

are working in fast mode.

MEMIF\_MODE\_FAST --The underlying memory abstraction modules and drivers

*Description:* Denotes the result of the last job.

drivers.

(SRS\_MemHwAb\_14019, SRS\_MemHwAb\_14022)

(SRS\_MemHwAb\_14020, SRS\_MemHwAb\_14021)

#define MemIf\_Write(DeviceIndex, BlockNumber, DataPtr) \

#define MemIf\_Write(DeviceIndex, BlockNumber, DataPtr) \

MemIf\_WriteFctPtr[DeviceIndex](BlockNumber,DataPtr)

Fee\_Write(BlockNumber, DataPtr)

*DeviceIndex is used as array index.*

<span id="page-20-0"></span>⌋ (SRS\_BSW\_00392) **8.2.3 MemIf\_ModeType**

**[SWS\_MemIf\_00066]** ⌈

⌋ (SRS\_BSW\_00392)

Example:

Example:

SRS\_MemHwAb\_14021)

*Name:* MemIf\_ModeType *Type:* Enumeration

<span id="page-20-1"></span>**8.3 Function definitions**

MEMIF\_BLOCK\_INCONSISTENT -- 1. The requested block is inconsistent, it may

MEMIF\_BLOCK\_INVALID --The requested block has been marked as invalid,

contain corrupted data. 2. Block is NOT found.

21 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

*Note: The service IDs given in this interface specification are related to the service IDs of the underlying memory abstraction module(s). For that reason, they may not* 

**[SWS\_MemIf\_00022]** ⌈If more than one memory abstraction module is configured and development error detection is enabled for this module, the functions of the Memory Abstraction Interface API shall check the parameter DeviceIndex for being an existing device or the broadcast identifier within the module's services. ⌋

**[SWS\_MemIf\_00023]** ⌈The functions of the Memory Abstraction Interface API shall report detected errors attributed to an illegal parameter DeviceIndex to the Default Error Tracer (DET) with the error code MEMIF\_E\_PARAM\_DEVICE and the called service

**[SWS\_MemIf\_00024]** ⌈If a called function of the Memory Abstraction Interface API has detected an error attributed to an illegal parameter DeviceIndex and has a

(SRS\_BSW\_00323, SRS\_MemHwAb\_14021, SRS\_MemHwAb\_14023)

shall not be executed. ⌋ (SRS\_BSW\_00386, SRS\_SPAL\_12448)

All other functions: E\_NOT\_OK. ⌋( SRS\_BSW\_00369)

MemIf\_ModeType Mode

*Parameters (in):* Mode --

return value, it shall be set as follows:

<span id="page-21-0"></span>**8.3.1 MemIf\_SetMode**

**[SWS\_MemIf\_00038]** ⌈

*Service ID[hex]:* 0x01

*Parameters (out):* None *Return value:* None

<span id="page-21-1"></span>**8.3.2 MemIf\_Read**

**[SWS\_MemIf\_00039]** ⌈

*Service name:* MemIf\_Read

*Parameters (inout):*

*Service name:* MemIf\_SetMode

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* void MemIf\_SetMode(

None

switched to different modes individually.

⌋ (RS\_BRF\_01472, SRS\_MemHwAb\_14022)

*Syntax:* Std\_ReturnType MemIf\_Read(

)

MemIf\_GetStatus: MEMIF\_UNINIT MemIf\_GetJobResult: MEMIF\_JOB\_FAILED

*start with 0.*

22 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

*Description:* Invokes the "SetMode" functions of all underlying memory abstraction modules.

Note: The device index was intentionally left out in the above function, that is the Memory Interface shall switch all underlying modules into the requested mode. An extra "broadcast" parameter is not needed in this case since the devices shall not be

Std\_ReturnType In case development error detection is enabled for the Memory

Std\_ReturnType In case development error detection is enabled for the Memory

Abstraction Interface and a development error is detected according to SWS\_MemIf\_00022 the function shall return E\_NOT\_OK else it shall return the value of the called function of

the underlying module. *Description:* Invokes the "Read" function of the underlying memory abstraction module selected

Abstraction Interface and a development error is detected according to SWS\_MemIf\_00022 the function shall return E\_NOT\_OK else it shall return the value of the called function of

uint8 DeviceIndex, uint16 BlockNumber, uint16 BlockOffset, uint8\* DataBufferPtr,

uint16 Length

by the parameter DeviceIndex.

uint8 DeviceIndex, uint16 BlockNumber,

by the parameter DeviceIndex.

⌋ (SRS\_MemHwAb\_14010, SRS\_MemHwAb\_14022)

const uint8\* DataBufferPtr

⌋ (SRS\_MemHwAb\_14029, SRS\_MemHwAb\_14022)

*Syntax:* Std\_ReturnType MemIf\_Write(

DeviceIndex -- BlockNumber -- DataBufferPtr --

DeviceIndex -- BlockNumber -- BlockOffset -- Length --

)

None

*Parameters (out):* DataBufferPtr --

*Service ID[hex]:* 0x02

*Parameters (in):*

*Parameters (inout):*

*Return value:*

<span id="page-22-0"></span>**8.3.3 MemIf\_Write**

**[SWS\_MemIf\_00040]** ⌈

*Service ID[hex]:* 0x03

*Parameters (out):* None

<span id="page-22-1"></span>**8.3.4 MemIf\_Cancel**

**[SWS\_MemIf\_00041]** ⌈

*Service name:* MemIf\_Cancel

*Syntax:* void MemIf\_Cancel(

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Service name:* MemIf\_Write

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

)

None

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

23 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

the underlying module. *Description:* Invokes the "Write" function of the underlying memory abstraction module selected

uint8 DeviceIndex

*Parameters (in):* DeviceIndex --

*Description:* Invokes the "Cancel" function of the underlying memory abstraction module

*Parameters (in):* DeviceIndex --

*Return value:* MemIf\_StatusType -- *Description:* Invokes the "GetStatus" function of the underlying memory abstraction module

**[SWS\_MemIf\_00035]** ⌈If the function MemIf\_GetStatus is called with the device index denoting a broadcast to all configured devices (MEMIF\_BROADCAST\_ID), the Memory Abstraction Interface module shall call the "GetStatus" functions of all

MEMIF\_UNINIT – if at least one device returned this state, all other returned

MEMIF\_BUSY – if at least one configured device returned this state and no

 MEMIF\_BUSY\_INTERNAL – if at least one configured device returned this state and no other device returned MEMIF\_BUSY or MEMIF\_UNINIT ⌋

*Note: The special "broadcast" device ID in the call to MemIf\_GetStatus is used to* 

selected by the parameter DeviceIndex.

⌋ (SRS\_MemHwAb\_14031, SRS\_MemHwAb\_14022)

*Syntax:* MemIf\_StatusType MemIf\_GetStatus(

uint8 DeviceIndex

selected by the parameter DeviceIndex.

MEMIF\_IDLE – if all underlying devices have returned this state

)

None

*Service ID[hex]:* 0x04

*Parameters (out):* None *Return value:* None

<span id="page-23-0"></span>**8.3.5 MemIf\_GetStatus**

**[SWS\_MemIf\_00042]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* MemIf\_GetStatus

)

None

⌋ (RS\_BRF\_02272, SRS\_MemHwAb\_14022)

underlying devices in turn. It shall return the value

other device returned MEMIF\_UNINIT

*query whether all devices are idle in order to shut down the ECU.*

states shall be ignored

(SRS\_MemHwAb\_14020)

<span id="page-23-1"></span>**8.3.6 MemIf\_GetJobResult**

**[SWS\_MemIf\_00043]** ⌈

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

24 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

Memory Abstraction Interface and a development error is detected according to SWS\_MemIf\_00022 the function shall return MEMIF\_JOB\_FAILED else it shall return the value of the called function of the underlying module.

MemIf\_JobResultType In case development error detection is enabled for the

Std\_ReturnType In case development error detection is enabled for the Memory

Abstraction Interface and a development error is detected according to SWS\_MemIf\_00022 the function shall return E\_NOT\_OK else it shall return the value of the called function of

*Description:* Invokes the "GetJobResult" function of the underlying memory abstraction module

selected by the parameter DeviceIndex.

*Syntax:* Std\_ReturnType MemIf\_InvalidateBlock( uint8 DeviceIndex, uint16 BlockNumber

BlockNumber --

⌋ (SRS\_MemHwAb\_14028, SRS\_MemHwAb\_14022)

*Syntax:* void MemIf\_GetVersionInfo(

*Service name:* MemIf\_GetJobResult

)

*Parameters (in):* DeviceIndex --

None

*Service ID[hex]:* 0x06

*Parameters (out):* None

<span id="page-24-0"></span>⌋ (SRS\_MemHwAb\_14022) **8.3.7 MemIf\_InvalidateBlock**

*Service name:* MemIf\_InvalidateBlock

)

None

**[SWS\_MemIf\_00044]** ⌈

*Service ID[hex]:* 0x07

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant *Parameters (in):* DeviceIndex --

<span id="page-24-1"></span>**8.3.8 MemIf\_GetVersionInfo**

*Service name:* MemIf\_GetVersionInfo

)

**[SWS\_MemIf\_00045]** ⌈

*Service ID[hex]:* 0x08

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None *Parameters* None

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* MemIf\_JobResultType MemIf\_GetJobResult( uint8 DeviceIndex

25 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

Std\_VersionInfoType\* VersionInfoPtr

the underlying module. *Description:* Invokes the "InvalidateBlock" function of the underlying memory abstraction module selected by the parameter DeviceIndex.

*Parameters (out):* VersionInfoPtr Pointer to standard version information structure.

*Syntax:* Std\_ReturnType MemIf\_EraseImmediateBlock( uint8 DeviceIndex, uint16 BlockNumber

*(inout):*

*Return value:* None

⌋ (SRS\_BSW\_00407)

**[SWS\_MemIf\_00046]** ⌈

*Service ID[hex]:* 0x09

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant *Parameters (in):* DeviceIndex --

*Description:* Returns version information.

<span id="page-25-0"></span>**8.3.9 MemIf\_EraseImmediateBlock**

)

None

<span id="page-25-1"></span>**8.4 Call-back notifications**

memory abstraction modules.

<span id="page-25-2"></span>**8.5 Scheduled functions**

<span id="page-25-3"></span>**8.6 Expected Interfaces**

*API function Description*

<span id="page-25-4"></span>**8.6.1 Mandatory Interfaces**

**[SWS\_MemIf\_00047]** ⌈

the module.

*Service name:* MemIf\_EraseImmediateBlock

BlockNumber --

⌋ (SRS\_MemHwAb\_14032, SRS\_MemHwAb\_14022)

None, there are no asynchronous functions in this module.

26 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

This chapter defines all interfaces which are required to fulfill the core functionality of

Std\_ReturnType In case development error detection is enabled for the Memory

the underlying module. *Description:* Invokes the "EraseImmediateBlock" function of the underlying memory abstraction

None, the NVRAM manager shall provide the callback routines for the underlying

module selected by the parameter DeviceIndex.

Abstraction Interface and a development error is detected according to SWS\_MemIf\_00022 the function shall return E\_NOT\_OK else it shall return the value of the called function of

Ea\_Cancel Cancels the ongoing asynchronous operation.

buffer DataBufferPtr.

layer software.

Ea\_Read Reads Length bytes of block Blocknumber at offset BlockOffset into the

Fee\_GetJobResult Service to query the result of the last accepted job issued by the upper

This chapter defines all interfaces which are required to fulfill an optional functionality

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The names of these kind of

Ea\_SetMode Function to switch the mode of the underlying EEPROM Driver Ea\_Write Writes the contents of the DataBufferPtr to the block BlockNumber. Fee\_Cancel Service to call the cancel function of the underlying flash driver.

Fee\_SetMode Function to switch the mode of the underlying Flash Driver

Ea\_EraseImmediateBlock Erases the block BlockNumber. Ea\_GetJobResult Service to return the JobResult. Ea\_GetStatus Service to return the Status.

Ea\_InvalidateBlock Invalidates the block BlockNumber.

Fee\_EraseImmediateBlock Service to erase a logical block.

Fee\_InvalidateBlock Service to invalidate a logical block.

Det\_ReportError Service to report development errors.

interfaces is not fixed because they are configurable.

There are no configurable interfaces for this module.

Fee\_GetStatus Service to return the status.

Fee\_Read Service to initiate a read job.

Fee\_Write Service to initiate a write job.

<span id="page-26-0"></span>⌋ (SRS\_BSW\_00384) **8.6.2 Optional Interfaces**

**[SWS\_MemIf\_00048]** ⌈

⌋ (SRS\_BSW\_00385)

*API function Description*

<span id="page-26-1"></span>**8.6.3 Configurable interfaces**

of the module.

27 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

<span id="page-27-0"></span>**9 Sequence diagrams**

Refer to the specifications of the memory abstraction modules.

28 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

<span id="page-28-0"></span>**10 Configuration specification**

*SWS Item* **ECUC\_MemIf\_00025 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*SWS Item* **ECUC\_MemIf\_00034 :** 

*SWS Item* **ECUC\_MemIf\_00035 :**  *Name* MemIfDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_MemIf\_00033 :**  *Name* MemIfNumberOfDevices

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* MemIfGeneral

*Parent Container* MemIfGeneral

*Container Name Multiplicity Scope / Dependency* 

*Module Name MemIf*

*Post-Build Variant Support* false

<span id="page-28-2"></span>**10.1.1 MemIf**

*Included Containers* 

<span id="page-28-3"></span>**10.1.2 MemIfGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* MemIfGeneral

<span id="page-28-1"></span>**10.1 Containers and configuration parameters**

meaning of the parameters are described in Chapter [7](#page-18-0) and Chapter [8.](#page-19-0)

The following chapters summarize all configuration parameters. The detailed

*Module Description* Configuration of the MemIf (Memory Abstraction Interface) module.

MemIfGeneral 1 Configuration of the memory abstraction interface (Memif)

module.

*Description* Configuration of the memory abstraction interface (Memif) module.

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

*Description* Concrete number of underlying memory abstraction modules.

Calculation Formula:

true: detection and notification is enabled.

false: detection and notification is disabled.

29 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

Count number of configured EA and FEE modules.

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 1 .. 2 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_MemIf\_00032 :**  *Name* MemIfVersionInfoApi *Parent Container* MemIfGeneral

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

version information.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

true: Version info API enabled. false: Version info API disabled.

*Link time* -- *Post-build time* --

*Description* Pre-processor switch to enable / disable the API to read out the modules

30 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -

<span id="page-30-0"></span>**11 Not applicable requirements**

SRS\_SPAL\_12265)

**[SWS\_MemIf\_00999]** ⌈These requirements are not applicable to this specification. ⌋ (SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00159, SRS\_BSW\_00170, SRS\_BSW\_00380, SRS\_BSW\_00412, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00375, SRS\_BSW\_00101, SRS\_BSW\_00416, SRS\_BSW\_00406, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_BSW\_00300, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00373, SRS\_BSW\_00314, SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00304, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00371, SRS\_BSW\_00358, SRS\_BSW\_00414, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00330, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_BSW\_00334, SRS\_SPAL\_12263, SRS\_SPAL\_12056, SRS\_SPAL\_12267, SRS\_SPAL\_12057, SRS\_SPAL\_12125, SRS\_SPAL\_12163, SRS\_SPAL\_12461, SRS\_SPAL\_12462, SRS\_SPAL\_12463, SRS\_SPAL\_12068, SRS\_SPAL\_12069, SRS\_SPAL\_00157, SRS\_SPAL\_12063, SRS\_SPAL\_12075, SRS\_SPAL\_12129, SRS\_SPAL\_12064, SRS\_SPAL\_12067, SRS\_SPAL\_12077, SRS\_SPAL\_12092,

31 of 31 Document ID 285: AUTOSAR\_SWS\_MemoryAbstractionInterface - AUTOSAR confidential -