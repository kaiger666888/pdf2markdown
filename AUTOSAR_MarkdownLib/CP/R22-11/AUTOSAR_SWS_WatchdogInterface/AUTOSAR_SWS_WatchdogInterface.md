1 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

**Document Change History**

**Document Title** Specification of Watchdog

Interface

Editorial changes

Editorial changes

the error sections

 Corrected error codes Removed the error code

 Corrected uptrace of [SWS\_WdgIf\_00046]

Final to published

 Header File Cleanup Editorial changes

Minor fixes

to development errors.

WDGIF\_E\_INV\_POINTER

 Cleanup diagrams in chapter 10 Changed Document Status from

Renaming – default errors changed

Minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

Updated the structure and tables of

**Date Release Changed by Change Description**

Release Management

Release

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Management

2022-11-24 R22-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 41

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

Editorial changes

Editorial changes

documentation

Artifact path fixed

requirements

traceability

SWS\_BSWGeneral New indexing scheme for

Modification in DeviceIndex

Modifications for windowed

Further maintenance for R4.0

The main bullets summarizing the

Contents generated from AUTOSAR

Tables of chapter 8 has been

Document meta information

Small layout adaptations made

watchdog concept

Legal disclaimer revised

Legal disclaimer revised

changes are

replaced with

BSW model

extended

New template with requirements

 Update of module version check, addition of invalid pointer as error code and checking for null pointer

Removed chapter(s) on change

Reworked according to the new

2 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Administration

Administration

Administration

Administration

Administration

Administration

Administration

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

 In chapter 5.1.2 the file include structure has been changed to comply with the SPAL general

 Document structure adapted to common Release 2.0 SWS

include structure. Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

Template

Initial release

3 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

4 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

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

10.2.2 [WdgIfGeneral.......................................................................................31](#page-30-0) 10.2.3 [WdgIfDevice.........................................................................................32](#page-31-0) 10.3 [Published parameters.................................................................................34](#page-33-0)

11 Not applicable requirements [................................................................................35](#page-34-0)

6 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

7 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

<span id="page-6-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module Watchdog Interface.

and functionality of the underlying driver.

This specification describes the functionality, API and the configuration of the

In case of more than one watchdog device and watchdog driver (e.g. both an internal software watchdog and an external hardware watchdog) being used on an ECU, this module allows the watchdog manager (or any other client of the watchdog) to select the correct watchdog driver - and thus the watchdog device - while retaining the API

The Watchdog Interface is part of the Onboard Device Abstraction Layer (see [\[1\]\)](#page-8-4).

**[SWS\_WdgIf\_00026]** ⌈The Watchdog Interface provides uniform access to services

of the underlying watchdog drivers like mode switching and setting trigger conditions⌋

(SRS\_Wdg\_12165, SRS\_Wdg\_12167, SRS\_MemHwAb\_14019)

8 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

*Note: For this module there are no local acronyms and abbreviations. All used acronyms and abbreviations should be contained in the AUTOSAR glossary.*

9 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

AUTOSAR provides a General Specification on Basic Software modules [\[9\]](#page-8-5) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-1"></span>**3.1 Input documents** 

<span id="page-8-4"></span>[1] Layered Software Architecture

[3] General Requirements on SPAL

<span id="page-8-6"></span>[5] Specification of Watchdog Driver

[6] Specification of Default Error Tracer

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_SWS\_WatchdogDriver.pdf

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

[7] Basic Software Module Description Template

[8] AUTOSAR Requirements on Watchdog Driver AUTOSAR\_SRS\_WatchdogDriver.pdf

<span id="page-8-5"></span>[9] General Specification of Basic Software Modules

BSW General), which is also valid for Watchdog Interface.

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-8-2"></span>**3.2 Related standards and norms**

required specification for Watchdog Interface.

<span id="page-8-3"></span>**3.3 Related specification**

None

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[4] Requirements on Memory Hardware Abstraction Layer AUTOSAR\_SRS\_MemoryHWAbstractionLayer.pdf

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

[2] General Requirements on Basic Software Modules

10 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-2"></span>**4.2 Applicability to car domains**

<span id="page-9-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

11 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

<span id="page-10-0"></span>**5 Dependencies to other modules**

number of watchdog drivers below.

<span id="page-10-1"></span>**5.1 File structure**

<span id="page-10-3"></span>**5.1.2 Version check**

<span id="page-10-2"></span>**5.1.1 Code file structure**

The Watchdog Interface is part of the ECU Abstraction Layer. It allows the upper layer, especially the watchdog manager, to uniformly access one or more watchdog drivers. The implementation of the Watchdog Interface therefore depends on the

For details refer to the chapter 5.1.6 "Code file structure" in *SWS\_BSWGeneral.*

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

12 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

<span id="page-11-0"></span>**6 Requirements traceability**

SRS\_BSW\_00003 All software modules shall provide version

imported include files

horizontal interfaces

compiler dependent.

2012 Standard.

SRS\_BSW\_00010 The memory consumption of all Basic SW

SRS\_BSW\_00101 The Basic Software Module shall be able

SRS\_BSW\_00004 All Basic SW Modules shall perform a

SRS\_BSW\_00005 Modules of the \mu C Abstraction Layer

SRS\_BSW\_00006 The source code of software modules

SRS\_BSW\_00007 All Basic SW Modules written in C

SRS\_BSW\_00009 All Basic SW Modules shall be

standard.

platforms.

SRS\_BSW\_00159 All modules of the AUTOSAR Basic

configuration

SRS\_BSW\_00160 Configuration files of AUTOSAR Basic

SRS\_BSW\_00161 The AUTOSAR Basic Software shall

SRS\_BSW\_00162 The AUTOSAR Basic Software shall

SRS\_BSW\_00164 The Implementation of interrupt service

SRS\_BSW\_00167 All AUTOSAR Basic Software Modules

SRS\_BSW\_00168 SW components shall be tested by a

Basis-SW

higher software layers

beings

and identification information

**Requirement Description Satisfied by**

pre-processor check of the versions of all

(MCAL) may not have hard coded

above the \mu C Abstraction Layer (MCAL) shall not be processor and

language shall conform to the MISRA C

documented according to a common

Modules shall be documented for a defined configuration for all supported

to initialize variables and hardware in a

Software shall support a tool based

SW module shall be readable for human

provide a microcontroller abstraction layer which provides a standardized interface to

provide a hardware abstraction layer

shall provide configuration rules and constraints to enable plausibility checks

function defined in a common API in the

SRS\_BSW\_00170 The AUTOSAR SW Components shall SWS\_WdgIf\_NA\_00999

routines shall be done by the Operating System, complex drivers or modules

separate initialization function

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_00028

SWS\_WdgIf\_00041

SWS\_WdgIf\_00013

13 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

provide information about their

driver demands

SRS\_BSW\_00172 The scheduling strategy that is built inside

SRS\_BSW\_00300 All AUTOSAR Basic Software Modules

SRS\_BSW\_00301 All AUTOSAR Basic Software Modules

SRS\_BSW\_00302 All AUTOSAR Basic Software Modules

other modules

SRS\_BSW\_00304 All AUTOSAR Basic Software Modules

SRS\_BSW\_00306 AUTOSAR Basic Software Modules shall

SRS\_BSW\_00308 AUTOSAR Basic Software Modules shall

but in the C file

SRS\_BSW\_00309 All AUTOSAR Basic Software Modules

const keyword

SRS\_BSW\_00314 All internal driver modules shall separate

service routine

SRS\_BSW\_00318 Each AUTOSAR Basic Software Module

SRS\_BSW\_00321 The version numbers of AUTOSAR Basic

SRS\_BSW\_00323 All AUTOSAR Basic Software Modules

SRS\_BSW\_00325 The runtime of interrupt service routines

validity

according specific rules

context shall be kept short

header file

information

SRS\_BSW\_00171 Optional functionality of a Basic-SW

system

name

dependency from faults, signal qualities,

component that is not required in the ECU shall be configurable at pre-compile-time

the Basic Software Modules shall be compatible with the strategy used in the

shall be identified by an unambiguous

shall only export information needed by

shall use only AUTOSAR data types instead of native C data types

be compiler and platform independent

SRS\_BSW\_00305 Data types naming convention SWS\_WdgIf\_NA\_00999

SRS\_BSW\_00307 Global variables naming convention SWS\_WdgIf\_NA\_00999

not define global data in their header files,

shall indicate all global data with readonly purposes by explicitly assigning the

the interrupt frame definition from the

file shall provide version numbers in the

Software Modules shall be enumerated

shall check passed API parameters for

and functions that are running in interrupt

SRS\_BSW\_00310 API naming convention SWS\_WdgIf\_NA\_00999 SRS\_BSW\_00312 Shared code shall be reentrant SWS\_WdgIf\_NA\_00999

shall only import the necessary

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_00028

14 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

SRS\_BSW\_00327 Error values naming convention SWS\_WdgIf\_00006

of functions where source code is used

separate error and status information

specified if it is called from interrupt

an XML file that contains the meta data

SRS\_BSW\_00337 Classification of development errors SWS\_WdgIf\_00006

AUTOSAR ECU out of modules provided as source code and modules provided as

configuration of Basic SW modules shall

be preferably in physical time unit

shall provide at least a basic set of

instances of BSW drivers shall be in place

constants shall be placed and organized

shall allow the enabling/disabling of detection and reporting of development

compiler specific scope shall be placed and organized in a single type header

in a standard type header file

methods to map objects

SRS\_BSW\_00335 Status values naming convention SWS\_WdgIf\_NA\_00999

shall avoid the duplication of code

SRS\_BSW\_00328 All AUTOSAR Basic Software Modules

SRS\_BSW\_00330 It shall be allowed to use macros instead

SRS\_BSW\_00331 All Basic Software Modules shall strictly

SRS\_BSW\_00333 For each callback function it shall be

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00339 Reporting of production relevant error status

SRS\_BSW\_00341 Module documentation shall contains all needed informations

object code, even mixed

SRS\_BSW\_00342 It shall be possible to create an

SRS\_BSW\_00343 The unit of time for specification and

SRS\_BSW\_00344 BSW Modules shall support link-time configuration

SRS\_BSW\_00345 BSW Modules shall support pre-compile configuration

SRS\_BSW\_00346 All AUTOSAR Basic Software Modules

module files

SRS\_BSW\_00347 A Naming seperation of different

SRS\_BSW\_00348 All AUTOSAR standard types and

errors.

SRS\_BSW\_00351 Encapsulation of compiler specific

SRS\_BSW\_00350 All AUTOSAR Basic Software Modules

SRS\_BSW\_00353 All integer type definitions of target and

context or not

SRS\_BSW\_00334 All Basic Software Modules shall provide

and runtime is critical

SWS\_WdgIf\_00046

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_00047, SWS\_WdgIf\_00048

SWS\_WdgIf\_00006

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

15 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

SRS\_BSW\_00357 For success/failure of an API call a

SRS\_BSW\_00358 The return type of init() functions

SRS\_BSW\_00359 All AUTOSAR Basic Software Modules

SRS\_BSW\_00360 AUTOSAR Basic Software Modules

parameters

SRS\_BSW\_00369 All AUTOSAR Basic Software Modules

SRS\_BSW\_00373 The main processing function of each

convention

SRS\_BSW\_00375 Basic Software Modules shall report wake-up reasons

SRS\_BSW\_00377 A Basic Software Module can return a

SRS\_BSW\_00379 All software modules shall provide a

files

SRS\_BSW\_00380 Configuration parameters being stored in

SRS\_BSW\_00383 The Basic Software Module specifications

in the description

SRS\_BSW\_00384 The Basic Software Module specifications

SRS\_BSW\_00386 The BSW shall specify the configuration

for the same object

SRS\_BSW\_00390 Parameter content shall be unique within the module

SRS\_BSW\_00388 Containers shall be used to group

module specific types

SRS\_BSW\_00374 All Basic Software Modules shall provide

codes via the API

standard return type shall be defined

implemented by AUTOSAR Basic Software Modules shall be void

other than void if possible

callback functions shall avoid return types

callback functions are allowed to have

shall not return specific development error

AUTOSAR Basic Software Module shall

a readable module vendor identification

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type SWS\_WdgIf\_NA\_00999

module identifier in the header file and in

memory shall be placed into separate c-

shall specify which other configuration files from other modules they use at least

shall specify at least in the description which other modules they require

SRS\_BSW\_00385 List possible error notifications SWS\_WdgIf\_00006

and conditions for detecting an error

configuration parameters that are defined

SRS\_BSW\_00389 Containers shall have names SWS\_WdgIf\_NA\_00999

SRS\_BSW\_00392 Parameters shall have a type SWS\_WdgIf\_NA\_00999 SRS\_BSW\_00393 Parameters shall have a range SWS\_WdgIf\_NA\_00999

the module XML description file.

be named according the defined

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

16 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

SRS\_BSW\_00394 The Basic Software Module specifications

SRS\_BSW\_00395 The Basic Software Module specifications

SRS\_BSW\_00396 The Basic Software Module specifications

SRS\_BSW\_00398 The link-time configuration is achieved on

dependencies

SRS\_BSW\_00397 The configuration parameters in pre-

SRS\_BSW\_00399 Parameter-sets shall be located in a

after the code

SRS\_BSW\_00401 Documentation of multiple instances of

SRS\_BSW\_00403 The Basic Software Module specifications

SRS\_BSW\_00404 BSW Modules shall support post-build configuration

SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets

SRS\_BSW\_00406 A static status variable denoting if a BSW

module is called

implementation

SRS\_BSW\_00408 All AUTOSAR Basic Software Modules

SRS\_BSW\_00409 All production code error ID symbols are

Dem configuration

SRS\_BSW\_00407 Each BSW module shall provide a

available

SRS\_BSW\_00402 Each module shall provide version information

SRS\_BSW\_00400 Parameter shall be selected from multiple

loaded and started

starts

shall specify the scope of the configuration parameters

shall list all configuration parameter

classes for changing values and

shall specify the supported configuration

multiplicities for each parameter/container

compile time are fixed before compilation

object code basis in the stage after

separate segment and shall be loaded

sets of parameters after code has been

shall specify for each parameter/container whether it supports different values or multiplicity in different configuration sets

module is initialized shall be initialized with value 0 before any APIs of the BSW

configuration parameters shall be named according to a specific naming rule

defined by the Dem module and shall be retrieved by the other BSW modules from

SRS\_BSW\_00410 Compiler switches shall have defined SWS\_WdgIf\_NA\_00999

function to read out the version information of a dedicated module

configuration parameters shall be

compiling and before linking

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_00006

17 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

values

API

SRS\_BSW\_00413 An index-based accessing of the

SRS\_BSW\_00414 Init functions shall have a pointer to a

parameter

SRS\_BSW\_00415 Interfaces which are provided exclusively

SRS\_BSW\_00416 The sequence of modules to be initialized shall be configurable

SRS\_BSW\_00417 Software which is not part of the SW-C

SRS\_BSW\_00423 BSW modules with AUTOSAR interfaces

SW-C Template

SRS\_BSW\_00424 BSW module main processing functions

SRS\_BSW\_00425 The BSW module description template

SRS\_BSW\_00426 BSW Modules shall ensure data

SRS\_BSW\_00427 ISR functions shall be defined and

SRS\_BSW\_00428 A BSW module shall state if its main

SRS\_BSW\_00432 Modules should have separate main

SRS\_BSW\_00433 Main processing functions are only

SRS\_BSW\_00437 Memory mapping shall provide the

SRS\_BSW\_00419 If a pre-compile time configuration

SRS\_BSW\_00422 Pre-de-bouncing of error status

dedicated header file

Dem is fully operational.

SRS\_BSW\_00411 All AUTOSAR Basic Software Modules

shall apply a naming rule for

configuration structure as single

enabling/disabling the existence of the

instances of BSW modules shall be done

for one module shall be separated into a

shall report error events only after the

parameter is implemented as const it should be placed into a separate c-file

information is done within the Dem

shall be describable with the means of the

shall not be allowed to enter a wait state

shall provide means to model the defined trigger conditions of schedulable objects

processing function(s) has to be executed

SRS\_BSW\_00429 Access to OS is restricted SWS\_WdgIf\_NA\_00999

processing functions for read/receive and

possibility to define RAM segments which are not to be initialized during startup

allowed to be called from task bodies provided by the BSW Scheduler

consistency of data which is shared

documented in the BSW module

in a specific order or sequence

between BSW modules

description template

write/transmit data path

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

18 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

SRS\_BSW\_00438 Configuration data shall be defined in a structure

SRS\_BSW\_00440 The callback function invocation by the

Rte\_Call API

SRS\_BSW\_00441 Naming convention for type, macro and function

SRS\_BSW\_00447 Standardizing Include file structure of

Service

SRS\_BSW\_00449 BSW Service APIs used by Autosar

Std\_ReturnType

SRS\_BSW\_00450 A Main function of a un-initialized module

SRS\_BSW\_00451 Hardware registers shall be protected if

occur

SRS\_BSW\_00454 An alternative interface without a

SW

SRS\_BSW\_00459 It shall be possible to concurrently

shall return immediately

parameter of category

harmonize BSW Modules

SRS\_BSW\_00456 A Header file shall be defined in order to

SRS\_BSW\_00457 Callback functions of Application software

SRS\_BSW\_00461 Modules called by generic modules shall

generic module

SRS\_BSW\_00462 All Standardized Autosar Interfaces shall

SRS\_BSW\_00464 File names shall be considered case

SRS\_BSW\_00465 It shall not be allowed to name any two

of their letters

which they are used

SRS\_BSW\_00448 Module SWS shall not contain

SRS\_BSW\_00439 Enable BSW modules to handle interrupts SWS\_WdgIf\_NA\_00999

BSW module shall follow the signature provided by RTE to invoke servers via

BSW Modules Implementing Autosar

requirements from other modules

Application Software shall return a

concurrent access to these registers

SRS\_BSW\_00452 Classification of runtime errors SWS\_WdgIf\_NA\_00999 SRS\_BSW\_00453 BSW Modules shall be harmonized SWS\_WdgIf\_NA\_00999

DATA\_REFERENCE shall be available.

components shall be invoked by the Basis

SRS\_BSW\_00458 Classification of production errors SWS\_WdgIf\_NA\_00999

SRS\_BSW\_00460 Reentrancy Levels SWS\_WdgIf\_NA\_00999

execute a service offered by a BSW

satisfy all interfaces requested by the

have unique requirement Id / number

SRS\_BSW\_00463 Naming convention of callout prototypes SWS\_WdgIf\_NA\_00999

sensitive regardless of the filesystem in

files so that they only differ by the cases

module in different partitions

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_00006

19 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

SRS\_BSW\_00466 Classification of extended production errors

SRS\_BSW\_00467 The init / deinit services shall only be

SRS\_BSW\_00469 Fault detection and healing of production

SRS\_BSW\_00470 Execution frequency of production error detection

SRS\_BSW\_00471 Do not cause dead-locks on detection of

SRS\_BSW\_00472 Avoid detection of two production errors

SRS\_BSW\_00477 The functional interfaces of AUTOSAR

SRS\_BSW\_00479 Interfaces for handling request from external devices

rule

SRS\_BSW\_00480 Null pointer errors shall follow a naming

SRS\_BSW\_00481 Invalid configuration set selection errors

SRS\_BSW\_00482 Get version information function shall

SRS\_BSW\_00484 Input parameters of scalar and enum

SRS\_BSW\_00485 Input parameters of structure type shall

SRS\_BSW\_00486 Input parameters of array type shall be

array base type

SRS\_BSW\_00487 Errors for module initialization shall follow a naming rule

SRS\_BSW\_00491 Specification of trigger conditions and context data

SRS\_BSW\_00494 ServiceInterface argument with a pointer datatype

SRS\_BSW\_00492 Reporting of security events during startup

structure

SRS\_BSW\_00483 BSW Modules shall handle buffer

shall follow a naming rule

follow a naming rule

alignments internally

types shall be passed as a value.

be passed as a reference to a constant

passed as a reference to the constant

SRS\_BSW\_00488 Classification of security events SWS\_WdgIf\_NA\_00999 SRS\_BSW\_00489 Reporting of security events SWS\_WdgIf\_NA\_00999 SRS\_BSW\_00490 List possible security events SWS\_WdgIf\_NA\_00999

SRS\_BSW\_00493 Definition of security event ID symbols SWS\_WdgIf\_NA\_00999

with the same root cause.

called by BswM or EcuM

errors and extended production errors

production errors - the ability to heal from previously detected production errors

SRS\_BSW\_00473 Classification of transient faults SWS\_WdgIf\_NA\_00999

BSW modules shall be specified in C99

SRS\_BSW\_00478 Timing limits of main functions SWS\_WdgIf\_NA\_00999

SWS\_WdgIf\_00017, SWS\_WdgIf\_00026

SWS\_WdgIf\_00018

SWS\_WdgIf\_00019, SWS\_WdgIf\_00020

SWS\_WdgIf\_00003

SWS\_WdgIf\_00028

SWS\_WdgIf\_00003

SWS\_WdgIf\_00028

SWS\_WdgIf\_00016, SWS\_WdgIf\_00042, SWS\_WdgIf\_00057, SWS\_WdgIf\_00061

SWS\_WdgIf\_00017, SWS\_WdgIf\_00026

SWS\_WdgIf\_00017, SWS\_WdgIf\_00026

SWS\_WdgIf\_00044

20 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

SRS\_MemHwAb\_14019 The Memory Abstraction Interface shall

SRS\_MemHwAb\_14020 The Memory Abstraction Interface shall

device index

SRS\_MemHwAb\_14021 The Memory Abstraction Interface shall

SRS\_MemHwAb\_14022 The Memory Abstraction Interface shall

SRS\_MemHwAb\_14023 The Memory Abstraction Interface shall

SRS\_MemHwAb\_14024 The Memory Abstraction Interface shall

and their APIs

SRS\_SPAL\_12448 All driver modules shall have a specific

detection

SRS\_Wdg\_12018 The watchdog driver shall provide a

SRS\_Wdg\_12165 For an external watchdog driver the same

SRS\_Wdg\_12167 The external watchdog driver shall have a

watchdog driver

SRS\_Wdg\_13500 The watchdog driver shall provide a

condition

internal watchdog driver

abstraction modules

abstraction modules

provide uniform access to the API services of the underlying memory

allow the selection of an underlying memory abstraction module by using a

allow the pre-compile time configuration of the number of underlying memory

preserve the functionality of the underlying memory abstraction module

used within the interface itself

only check those parameters that are

preserve the timing behavior of the underlying memory abstraction modules

behavior after a development error

requirements shall apply like for an

service to set the watchdog trigger

SWS\_BSW\_00212 NULL pointer checking SWS\_WdgIf\_00006

semantically identical API as an internal

service for selecting the watchdog mode

21 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

**[SWS\_WdgIf\_00003]** ⌈The Watchdog Interface shall not add functionality to the watchdog drivers. Also the Watchdog Interface does not abstract from watchdog properties like toggle or window mode, timeout periods etc. that is it does not hide any features of the underlying watchdog driver and watchdog hardware. ⌋

*Type of error Related error code Error value*

API service called with wrong device index parameter WDGIF\_E\_PARAM\_DEVICE 0x01

NULL pointer checking WDGIF\_E\_PARAM\_POINTER 0x03

⌋(SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_00327,

**[SWS\_WdgIf\_00028]** ⌈ If more than one watchdog driver is configured and the development error detection is enabled for this module, the parameter DeviceIndex shall be checked for being an existing device within the module's services. Detected errors shall be reported to the Default Error Tracer (DET) with the error code WDGIF\_E\_PARAM\_DEVICE and the called service shall not be executed. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00350, SRS\_SPAL\_12448,

SRS\_BSW\_00414, SRS\_BSW\_00480, SWS\_BSW\_00212)

<span id="page-20-0"></span>**7 Functional specification**

(SRS\_MemHwAb\_14022, SRS\_MemHwAb\_14024)

<span id="page-20-1"></span>**7.1 General behavior**

<span id="page-20-2"></span>**7.2 Error classification**

<span id="page-20-3"></span>**7.2.1 Development Errors**

**[SWS\_WdgIf\_00006]**⌈

SRS\_MemHwAb\_14023)

<span id="page-20-4"></span>**7.2.2 Runtime Errors**

**7.2.3 Transient Faults**

<span id="page-20-5"></span>There are no runtime errors.

There are no transient faults.

22 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

<span id="page-21-0"></span>**7.2.4 Production Errors**

<span id="page-21-1"></span>There are no production errors.

**7.2.5 Extended Production Errors**

There are no extended production errors.

23 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

Note: The hardware specific settings behind these modes are given in the watchdog

**[SWS\_WdgIf\_00016]** ⌈The WdgIf\_ModeType values shall be passed as

parameters to the watchdog drivers mode switching function (Wdg\_SetMode).⌋

<span id="page-22-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

Note: The implementer of the Watchdog Interface shall not change or extend the type

MODE -- In this mode, the watchdog driver is disabled (switched off).

timeout period (fast triggering).

period (slow triggering).

In this mode, the watchdog driver is set up for a long timeout

In this mode, the watchdog driver is set up for a short

definitions of the Watchdog Interface for a specific watchdog device or platform.

*Module Header File Imported Type*

<span id="page-22-1"></span>**8.1 Imported types**

**[SWS\_WdgIf\_00041]**⌈

⌋(SRS\_BSW\_00301)

<span id="page-22-2"></span>**8.2 Type definitions**

<span id="page-22-3"></span>**8.2.1 WdgIf\_ModeType**

*Name* WdgIf\_ModeType

WDGIF\_OFF\_

WDGIF\_SLOW\_ MODE --

WDGIF\_FAST\_ MODE --

*Description* Mode type of the WdgIf module

**[SWS\_WdgIf\_00061]**⌈

*Kind* Enumeration

*Range*

*Available* 

*via* WdgIf.h

⌋(SRS\_Wdg\_12018)

(SRS\_Wdg\_12018)

drivers configuration set.

Std

24 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

**[SWS\_WdgIf\_00017]** ⌈The Watchdog Interface shall map the APIs specified in this chapter to the API of the underlying drivers. For functional behavior refer to the specification of the watchdog driver ⌋ (SRS\_Wdg\_12165, SRS\_Wdg\_12167,

**[SWS\_WdgIf\_00018]** ⌈ The Watchdog Interface shall use the parameter DeviceIndex for selection of watchdog drivers. If only one watchdog driver is configured, the parameter DeviceIndex shall be ignored. ⌋

**[SWS\_WdgIf\_00013]** ⌈ The data type for the watchdog device index shall be

uint8.DeviceIndex shall provide a zero-based consecutive index. ⌋

**[SWS\_WdgIf\_00019]** ⌈ If only one watchdog driver is configured, the Watchdog Interface shall cause no runtime overhead when mapping the Watchdog Interface

**[SWS\_WdgIf\_00020]** ⌈If more than one watchdog driver is configured, the Watchdog Interface shall use efficient mechanisms to map the API calls to the appropriate

Implementation hint: One solution is to use tables of pointers to functions where the

Note: The service IDs are related to the service IDs of the watchdog driver

API to the API of the corresponding Watchdog Driver.⌋(SRS\_MemHwAb\_14021)

Implementation hint: This could be done by using macros as for example

#define WdgIf\_SetMode(DeviceIndex, WdgMode) \

#define WdgIf\_SetMode(DeviceIndex, WdgMode) \

*Syntax* Std\_ReturnType WdgIf\_SetMode (

uint8 DeviceIndex,

parameter DeviceIndex is used as array index, for example

specification (see [\[5\]\)](#page-8-6). For that reason, they may not start with 0.

Wdg\_SetMode(WdgMode)

watchdog driver.⌋(SRS\_MemHwAb\_14021)

SetModeFctPtr[DeviceIndex](WdgMode)

<span id="page-23-1"></span>**8.3.1 WdgIf\_SetMode**

**[SWS\_WdgIf\_00042]**⌈

*Service Name* WdgIf\_SetMode

<span id="page-23-0"></span>**8.3 Function definitions**

SRS\_MemHwAb\_14019)

(SRS\_MemHwAb\_14020)

(SRS\_BSW\_00304)

25 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

Timeout Timeout value (milliseconds) for setting the trigger counter.

DeviceIndex Identifies the Watchdog Driver instance.

WdgIf\_ModeType WdgMode

DeviceIndex Identifies the Watchdog Driver instance.

*Description* Map the service WdgIf\_SetMode to the service Wdg\_SetMode of the

**[SWS\_WdgIf\_00057]** ⌈WdgIf\_SetMode shall return the value which it gets from the

service Wdg\_SetMode of the corresponding Watchdog Driver.⌋(SRS\_Wdg\_12018)

Possible content of the return value is specified by the Watchdog Driver, see [\[5\].](#page-8-6)

void WdgIf\_SetTriggerCondition (

uint8 DeviceIndex, uint16 Timeout

corresponding Watchdog Driver.

WdgMode The watchdog driver mode (see Watchdog Driver).

)

*Return value* Std\_ReturnType --

<span id="page-24-0"></span>**8.3.2 WdgIf\_SetTriggerCondition**

*Service Name* WdgIf\_SetTriggerCondition

)

*Service ID [hex]* 0x01

*(inout)* None

*Parameters (out)* None

*Available via* WdgIf.h

⌋(SRS\_Wdg\_12018)

**[SWS\_WdgIf\_00044]**⌈

*[hex]* 0x02

*(inout)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service ID* 

*Parameters (in)*

*Parameters* 

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

26 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

*Description* Map the service WdgIf\_SetTriggerCondition to the service Wdg\_SetTrigger Condition of the corresponding Watchdog Driver.

void WdgIf\_GetVersionInfo (

module.

Std\_VersionInfoType\* VersionInfoPtr

Pointer to where to store the version information of this

*Parameters* 

*(out)* None

*Return value* None

*Available via* WdgIf.h

<span id="page-25-0"></span>**8.3.3 WdgIf\_GetVersionInfo**

*Service Name* WdgIf\_GetVersionInfo

)

⌋(SRS\_Wdg\_13500)

**[SWS\_WdgIf\_00046]**⌈

*Service ID [hex]* 0x03

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*(inout)* None

*Return value* None

*Available via* WdgIf.h

<span id="page-25-1"></span>**8.4 Call-back notifications**

<span id="page-25-2"></span>**8.5 Scheduled functions**

⌋(SRS\_BSW\_00357)

*Parameters (out)* VersionInfo

Ptr

*Description* Returns the version information.

This module does not provide any callback functions.

This module does not need any scheduled functions.

*Syntax*

*Parameters* 

27 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

<span id="page-26-0"></span>**8.6 Expected interfaces**

<span id="page-26-1"></span>**8.6.1 Mandatory interfaces**

**[SWS\_WdgIf\_00047]**⌈

⌋(SRS\_BSW\_00384)

**[SWS\_WdgIf\_00048]**⌈

⌋(SRS\_BSW\_00384)

<span id="page-26-3"></span>**8.6.3 Configurable interfaces**

of the module.

<span id="page-26-2"></span>**8.6.2 Optional interfaces**

the module.

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

*API Function Header File Description*

There are no configurable interfaces for this module.

This chapter defines all interfaces which are required to fulfill the core functionality of

Wdg\_SetMode Wdg.h Switches the watchdog into the mode Mode.

Wdg\_SetTriggerCondition Wdg.h Sets the timeout value for the trigger counter.

This chapter defines all interfaces which are required to fulfill an optional functionality

Det\_ReportError Det.h Service to report development errors.

28 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

<span id="page-27-0"></span>**9 Sequence diagrams**

Refer to specification of watchdog driver [\[5\].](#page-8-6)

29 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

<span id="page-28-0"></span>**10 Configuration specification**

<span id="page-28-1"></span>**10.1 How to read this chapter**

comprehension.

*SWS\_BSWGeneral.*

WdgIf.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter 10.1 describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

Chapter 10.3 specifies published information of the module WdgIf.

30 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

WdgIfDevice 1..\* It contains the information for the selection of a particular Watchdog

WdgIfGeneral 1 This container collects all generic watchdog interface parameters.

device in case multiple Watchdog drivers are connected.

<span id="page-29-0"></span>**10.2 Containers and configuration parameters**

meanings of the parameters are described in chapters [7](#page-20-0) and [8.](#page-22-0)

Also [Figure 10-1](#page-29-2) depicts the Watchdog Interface configuration.

WdgIfGeneral: EcucParamConfContainerDef

+container

+container

**SWS Item** [ECUC\_WdgIf\_00033]

**Supported Config Variants** VARIANT-PRE-COMPILE

**Name Multiplicity Scope / Dependency**

**Module Name** WdgIf

**Post-Build Variant Support** false

WdgIfDevice: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

WdgIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-29-2"></span><span id="page-29-1"></span>**10.2.1 WdgIf**

**Included Containers**

**Container** 

The following chapters summarize all configuration parameters. The detailed

+parameter

+parameter

WdgIfDevErrorDetect: EcucBooleanParamDef defaultValue = false

> min = 0 max = 255

+reference

**Figure 10-1 Watchdog Interface configuration**

**Description** Configuration of the WdgIf (Watchdog Interface) module.

+parameter

WdgIfDeviceIndex: EcucIntegerParamDef symbolicNameValue = true

WdgIfDriverRef: EcucReferenceDef requiresSymbolicNameValue = true

WdgIfVersionInfoApi: EcucBooleanParamDef defaultValue = false

AUTOSAR CP R22-11

WdgGeneral: EcucParamConfContainerDef

WdgIndex: EcucIntegerParamDef symbolicNameValue = true

+parameter

min = 0 max = 255

+destination

31 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

<span id="page-30-0"></span>**10.2.2 WdgIfGeneral**

**Parent Container** WdgIf

**Configuration Parameters**

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_WdgIf\_00003]

**Parameter Name** WdgIfVersionInfoApi

**Type** EcucBooleanParamDef

information.

service disabled

**Parent Container** WdgIfGeneral

**Value Configuration Class**

**Multiplicity** 1

**Default value** false

**Post-Build Variant** false

**Description**

**Description**

**Container Name** WdgIfGeneral

**SWS Item** [ECUC\_WdgIf\_00001]

**SWS Item** [ECUC\_WdgIf\_00005]

**Parameter Name** WdgIfDevErrorDetect

**Type** EcucBooleanParamDef

**Parent Container** WdgIfGeneral

**Description** This container collects all generic watchdog interface parameters.

Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

**Pre-compile time** X All Variants

Pre-processor switch to enable / disable the service returning the version

true: Version information service enabled false: Version information

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** It contains the information for the selection of a particular Watchdog device in case

**Description** Represents the watchdog interface ID so that it can be referenced by the

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

multiple Watchdog drivers are connected.

watchdog manager.

32 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

**Pre-compile time** X All Variants

**Value**

**Class**

**Container** 

**Parent** 

**Value Configuration** 

**No Included Containers**

<span id="page-31-0"></span>**10.2.3 WdgIfDevice**

**Name** WdgIfDevice

**Container** WdgIf

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_WdgIf\_00007]

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_WdgIf\_00002]

**SWS Item** [ECUC\_WdgIf\_00006]

**Parameter Name** WdgIfDeviceIndex

**Parent Container** WdgIfDevice

33 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

**Parameter Name** WdgIfDriverRef

interface.

**Type** Symbolic name reference to WdgGeneral

**Description** Reference to the watchdog drivers that are controlled by the watchdog

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Parent Container** WdgIfDevice

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration** 

**No Included Containers**

**Class**

34 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

<span id="page-33-0"></span>**10.3Published parameters**

35 of 35 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface

SRS\_BSW\_00492, SRS\_BSW\_00493, SRS\_BSW\_00494)

<span id="page-34-0"></span>**11 Not applicable requirements**

**[SWS\_WdgIf\_NA\_00999]** ⌈These requirements are not applicable to this

specification.⌋(SRS\_BSW\_00003, SRS\_BSW\_00004, SRS\_BSW\_00005,

SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00101, SRS\_BSW\_00159, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00171, SRS\_BSW\_00172, SRS\_BSW\_00300, SRS\_BSW\_00302, SRS\_BSW\_00305, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00310, SRS\_BSW\_00312, SRS\_BSW\_00314, SRS\_BSW\_00318, SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00333, SRS\_BSW\_00334, SRS\_BSW\_00335, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00344, SRS\_BSW\_00345, SRS\_BSW\_00346, SRS\_BSW\_00347, SRS\_BSW\_00348, SRS\_BSW\_00351, SRS\_BSW\_00353, SRS\_BSW\_00358, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00369, SRS\_BSW\_00373, SRS\_BSW\_00374, SRS\_BSW\_00375, SRS\_BSW\_00377, SRS\_BSW\_00378, SRS\_BSW\_00379, SRS\_BSW\_00380, SRS\_BSW\_00383, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00401, SRS\_BSW\_00402, SRS\_BSW\_00403, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00406, SRS\_BSW\_00407, SRS\_BSW\_00408, SRS\_BSW\_00409, SRS\_BSW\_00410, SRS\_BSW\_00411, SRS\_BSW\_00413, SRS\_BSW\_00415, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_00439, SRS\_BSW\_00440, SRS\_BSW\_00441, SRS\_BSW\_00447, SRS\_BSW\_00448, SRS\_BSW\_00449, SRS\_BSW\_00450, SRS\_BSW\_00451, SRS\_BSW\_00452, SRS\_BSW\_00453, SRS\_BSW\_00454, SRS\_BSW\_00456, SRS\_BSW\_00457, SRS\_BSW\_00458, SRS\_BSW\_00459, SRS\_BSW\_00460, SRS\_BSW\_00461, SRS\_BSW\_00462, SRS\_BSW\_00463, SRS\_BSW\_00464, SRS\_BSW\_00465, SRS\_BSW\_00466, SRS\_BSW\_00467, SRS\_BSW\_00469, SRS\_BSW\_00470, SRS\_BSW\_00471, SRS\_BSW\_00472, SRS\_BSW\_00473, SRS\_BSW\_00477, SRS\_BSW\_00478, SRS\_BSW\_00479, SRS\_BSW\_00481, SRS\_BSW\_00482, SRS\_BSW\_00483, SRS\_BSW\_00484, SRS\_BSW\_00485, SRS\_BSW\_00486, SRS\_BSW\_00487, SRS\_BSW\_00488, SRS\_BSW\_00489, SRS\_BSW\_00490, SRS\_BSW\_00491,