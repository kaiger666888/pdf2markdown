Incorporated changes to support MCALMulticoreDistribution (Draft)

Replaced Development Error Tracer

 Correction of CorTst\_Init prototype Added CorTst\_ConfigType and

Debugging support marked as

 CORTST\_E\_CORE\_FAILURE extended production error

Removed timing attribute of

formalization, including healing.

CorTst\_GetCurrentStatus prototype

requirement SWS\_CorTst\_00067

Removed chapter(s) on change

with Default Error Tracer Removed Debugging Support

Removed Variants section

CorTst\_ResultType

Minor corrections

section

obsolete

Correction of

Editorial changes

documentation

Minor corrections

1 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Core Test

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2018-10-31 4.4.0 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 259

**Document Status** Final

**Part of Standard Release** 4.4.0

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

 Incorporated changes to support MCALMulticoreDistribution (Draft)

SWS\_BSWGeneral document Updated document for Extended

Alignment to official naming in other

Clarification of some requirements.

Removed redundant and useless

configuration and error detection. Clarification of some requirements.

Removed obsolete requirements.

Added new requirements for

Added new configuration

Improvement of static error

Removed unused types.

Minor corrections

Alignment to the new

Production Errors

Autosar documents

Typos correction.

requirements.

parameters.

detection.

Initial release

2 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Administration

Administration

Administration

Administration

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

3 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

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

6 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

<span id="page-5-0"></span>**1 Introduction and functional overview**

situations of an ECU or during ECU application runtime.

asynchronous or synchronous.

(MCAL).

This specification specifies the functionality, API and configuration of the AUTOSAR Basic Software module called Core Test Driver. This specification is applicable to drivers for all kind of cores regardless if the driver is executing during power-on

The Core Test Driver provides services for configuring, starting, polling, terminating and notifying the application about Core Test results. It also provides services for returning test results in a predefined way. Furthermore it provides several tests to verify dedicated core functionality like e.g. general purpose registers or Arithmetical and Logical Unit (ALU). It is assumed that every tested core hardware functionality can be exclusively accessed for testing purposes. It is up to the user of Core Test Driver API to choose suitable test combination and a scheduled execution order to fulfill the safety requirements of the system. The behaviour of those services is

A Core Test driver accesses the microcontroller core directly without any intermediate software layers and is located in the Microcontroller Abstraction Layer

7 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

As this is a document from professionals for professionals, all other terms are

<span id="page-6-0"></span>**2 Acronyms and Abbreviations**

*Description:*

MCAL Microcomputer Abstraction Layer

st level memory

nd level memory

Core A CPU plus closely located functional resources

A numerical representation of the result of a test execution.

Reference value used for comparison (e.g. Checksum/Signature)

selected by a CORETest driver user. It can be tested in one or several atomic sequences. It is a core internal unit which executes a unique

The caller/calling entity is located on a higher AUTOSAR or ISO

background mode) on the hardware resources that are configured

A partial test is defined as the test of one or more 'hardware resources'. (A partial test is interruptible because it is executed in

An atomic sequence is a piece of test which shall not be

Background test Background test is called periodically by a SW-scheduler/RTOS.

to a previously computed test result value.

interrupted. It is called via user application calls.

Foreground test A foreground test is a synchronous test and shall not be

External device A physical external entity; e.g. a second microcontroller Resource A 'hardware resource' is the smallest unit (instance) that can be

functionality (e.g. IRQ-controller).

layer. It is the user of the API call.

to make one complete Core test.

start of a new test interval.

Entity/unit Hardware functionality inside the core (e.g. CPU, MMU etc.)

test interval *CoreTest test Interval*: the sum of all the *partial tests* (executed in

Test Interval Id Identifier of a test interval, which shall be incremented by each

background mode).

'Good Case' The execution finished without reporting an error

interrupted.

DEM Diagnostic Event Manager

CPU Central Processing Unit MPU Memory Protection Unit

DET Default Error Tracer

MCU Microcontroller Unit BIST Built in Self Test IRQ Interrupt Request

*Term: Description:*

*Abbreviation / Acronym:*

L1 1

L2 2

CSUM/Checksum

'Golden (Ref.)

atomic piece

Partial test (orange block in

Caller/calling

expected to be known.

Figure3)

entity

Atomic sequence/

Value'

/signature

8 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[9\]](#page-7-4) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-7-0"></span>**3 Related documentation**

<span id="page-7-1"></span>**3.1 Input documents** 

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

[4] Specification of BSW Scheduler AUTOSAR\_SWS\_BSW\_Scheduler.pdf

[5] ECU Configuration Specification

[6] Specification of Memory Mapping AUTOSAR\_SWS\_MemoryMapping.pdf

[7] Requirement on Core Test AUTOSAR\_SRS\_CoreTest.pdf

AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

[8] AUTOSAR Basic Software Module Description Template

AUTOSAR\_RS\_BSWModuleDescriptionTemplate.pdf

<span id="page-7-4"></span>[9] General Specification of Basic Software Modules

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-7-2"></span>**3.2 Related standards and norms**

BSW General), which is also valid for Core Test.

<span id="page-7-3"></span>[10] ISO DIS 26262, [www.iso.org](http://www.iso.org/)

**3.3 Related specification**

required specification for Core Test.

9 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

<span id="page-8-0"></span>**4 Constraints and assumptions**

Cache, MMU/MPU and MemoryIF)

**4.2 Applicability to car domains**

- Checksum/signature protection

**4.3 Applicability to safety related environments**

provides mechanisms to handle the Core Test API results by:

- Checking Core Test code integrity before using it

- Redundant storage of Checksum/signature - External decision execution of Core Test results

A Core test module implementation might be limited to be executed during powerup/start-up time where core resources are not shared among different active AUTOSAR related software tasks or hardware-entities (e.g. IRQ-controller, DMA,

-OR-

might be limited to test resources which are not shared during runtime software execution (e.g. ALU and CPU-registers). This is overall automotive system architecture dependent and cannot be covered in a MCAL Core Test SWS

There must be a managing entity or architecture available who manages tasks like 'hardware-resource-access-managing' due to the inability of a MCAL-driver to handle

This module can be used within safety related systems if the upper layer software

and the Core Test module implementation is embedded into a system safety

<span id="page-8-1"></span>**4.1 Limitations**

specification.

<span id="page-8-3"></span>No restrictions.

architecture concept.

<span id="page-8-2"></span>such tasks on its own.

10 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

<span id="page-9-0"></span>**5 Dependencies to other modules**

implementation and even on a silicon revision.

only. ⌋ (SRS\_BSW\_00164, SRS\_CoreTst\_14105)

<span id="page-9-1"></span>working core clock domain.

**5.1.1 Code file structure**

<span id="page-9-2"></span>**5.1 File structure**

[SWS\_CorTst\_00002]

-

The CoreTest module depends on the following modules:

BSW scheduler is required to trigger main function in background mode

The Core Test library module and/or source code module is dependent on the microcontroller platform and therefore on the silicon manufacturers hardware

The Core Test library module and/or source code module is dependent on an actively

⌈ The Core Test module shall provide interrupt service routines for test purposes

SWS\_CorTst\_00112

SWS\_CorTst\_00112

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00040, SWS\_CorTst\_00041

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00002

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00999

11 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

<span id="page-10-0"></span>**6 Requirements traceability**

SRS\_BSW\_00003 All software modules shall provide

SRS\_BSW\_00004 All Basic SW Modules shall perform a

SRS\_BSW\_00005 Modules of the µC Abstraction Layer

SRS\_BSW\_00006 The source code of software modules

SRS\_BSW\_00009 All Basic SW Modules shall be

standard.

platforms.

SRS\_BSW\_00101 The Basic Software Module shall be

SRS\_BSW\_00161 The AUTOSAR Basic Software shall

SRS\_BSW\_00162 The AUTOSAR Basic Software shall

SRS\_BSW\_00164 The Implementation of interrupt service

SRS\_BSW\_00167 All AUTOSAR Basic Software Modules

SRS\_BSW\_00168 SW components shall be tested by a

the Basis-SW

SRS\_BSW\_00171 Optional functionality of a Basic-SW

compile-time

SRS\_BSW\_00172 The scheduling strategy that is built

SRS\_BSW\_00170 The AUTOSAR SW Components shall

SRS\_BSW\_00010 The memory consumption of all Basic

all imported include files

horizontal interfaces

compiler dependent.

**Requirement Description Satisfied by**

version and identification information

pre-processor check of the versions of

(MCAL) may not have hard coded

above the µC Abstraction Layer (MCAL) shall not be processor and

documented according to a common

SW Modules shall be documented for a defined configuration for all supported

able to initialize variables and hardware in a separate initialization function

provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

provide a hardware abstraction layer

shall provide configuration rules and constraints to enable plausibility checks

function defined in a common API in

component that is not required in the ECU shall be configurable at pre-

inside the Basic Software Modules

provide information about their dependency from faults, signal qualities, driver demands

routines shall be done by the Operating System, complex drivers or modules

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00027

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00161

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00037, SWS\_CorTst\_00038, SWS\_CorTst\_00039

SWS\_CorTst\_00999

12 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

shall be compatible with the strategy

shall only export information needed by

shall only import the necessary

shall use the following data types instead of native C data types

shall be compiler and platform

shall not define global data in their header files, but in the C file

shall indicate all global data with readonly purposes by explicitly assigning

SRS\_BSW\_00310 API naming convention SWS\_CorTst\_00999 SRS\_BSW\_00312 Shared code shall be reentrant SWS\_CorTst\_00999

separate the interrupt frame definition

Module file shall provide version numbers in the header file

Basic Software Modules shall be enumerated according specific rules

shall check passed API parameters for

routines and functions that are running in interrupt context shall be kept short

SRS\_BSW\_00327 Error values naming convention SWS\_CorTst\_00016

instead of functions where source code

separate error and status information

specified if it is called from interrupt

shall avoid the duplication of code

is used and runtime is critical

used in the system SRS\_BSW\_00301 All AUTOSAR Basic Software Modules

information

SRS\_BSW\_00302 All AUTOSAR Basic Software Modules

SRS\_BSW\_00304 All AUTOSAR Basic Software Modules

other modules

SRS\_BSW\_00306 AUTOSAR Basic Software Modules

independent

SRS\_BSW\_00308 AUTOSAR Basic Software Modules

SRS\_BSW\_00309 All AUTOSAR Basic Software Modules

the const keyword

from the service routine

SRS\_BSW\_00314 All internal driver modules shall

SRS\_BSW\_00318 Each AUTOSAR Basic Software

SRS\_BSW\_00321 The version numbers of AUTOSAR

SRS\_BSW\_00323 All AUTOSAR Basic Software Modules

SRS\_BSW\_00328 All AUTOSAR Basic Software Modules

SRS\_BSW\_00331 All Basic Software Modules shall strictly

SRS\_BSW\_00333 For each callback function it shall be

context or not

SRS\_BSW\_00330 It shall be allowed to use macros

validity

SRS\_BSW\_00325 The runtime of interrupt service

SWS\_CorTst\_00999

SWS\_CorTst\_00045, SWS\_CorTst\_00046

SWS\_CorTst\_00154, SWS\_CorTst\_00155, SWS\_CorTst\_00177, SWS\_CorTst\_00999, SWS\_CorTst\_01000, SWS\_CorTst\_01001, SWS\_CorTst\_01002

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00183

SWS\_CorTst\_00064

SWS\_CorTst\_00040

SWS\_CorTst\_00076

SWS\_CorTst\_00076

SWS\_CorTst\_00183

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00999

13 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

SRS\_BSW\_00334 All Basic Software Modules shall

meta data

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00339 Reporting of production relevant error

SRS\_BSW\_00341 Module documentation shall contains

SRS\_BSW\_00344 BSW Modules shall support link-time configuration

SRS\_BSW\_00346 All AUTOSAR Basic Software Modules

SRS\_BSW\_00350 All AUTOSAR Basic Software Modules

module files

SRS\_BSW\_00357 For success/failure of an API call a

SRS\_BSW\_00358 The return type of init() functions

SRS\_BSW\_00359 All AUTOSAR Basic Software Modules

SRS\_BSW\_00360 AUTOSAR Basic Software Modules

parameters

SRS\_BSW\_00374 All Basic Software Modules shall

identification

SRS\_BSW\_00375 Basic Software Modules shall report wake-up reasons

SRS\_BSW\_00379 All software modules shall provide a

SRS\_BSW\_00369 All AUTOSAR Basic Software Modules

SRS\_BSW\_00371 The passing of function pointers as API

error codes via the API

parameter is forbidden for all AUTOSAR Basic Software Modules

provide a readable module vendor

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type SWS\_CorTst\_00999

module identifier in the header file and

errors.

all needed informations

shall provide at least a basic set of

shall allow the enabling/disabling of detection and reporting of development

standard return type shall be defined

implemented by AUTOSAR Basic Software Modules shall be void

callback functions shall avoid return types other than void if possible

callback functions are allowed to have

shall not return specific development

status

provide an XML file that contains the

SRS\_BSW\_00337 Classification of development errors SWS\_CorTst\_00016 SRS\_BSW\_00338 - SWS\_CorTst\_00183

SWS\_CorTst\_00999

SWS\_CorTst\_01000

SWS\_CorTst\_00999, SWS\_CorTst\_01000

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00040, SWS\_CorTst\_00044

SWS\_CorTst\_00112, SWS\_CorTst\_00118

SWS\_CorTst\_00154, SWS\_CorTst\_00155, SWS\_CorTst\_00999, SWS\_CorTst\_01001, SWS\_CorTst\_01002

SWS\_CorTst\_00112

SWS\_CorTst\_00999

SWS\_CorTst\_00040, SWS\_CorTst\_01003, SWS\_CorTst\_01004

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00154, SWS\_CorTst\_00155, SWS\_CorTst\_00999, SWS\_CorTst\_01000,

14 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

in the module XML description file.

specifications shall specify which other configuration files from other modules they use at least in the description

SRS\_BSW\_00385 List possible error notifications SWS\_CorTst\_00016,

configuration for detecting an error

compiling and before linking

on object code basis in the stage after

separate segment and shall be loaded

BSW module is initialized shall be initialized with value 0 before any APIs

of the BSW module is called

function to read out the version information of a dedicated module

shall apply a naming rule for

are defined by the Dem module and shall be retrieved by the other BSW modules from Dem configuration

enabling/disabling the existence of the

instances of BSW modules shall be

configuration structure as single

initialized shall be configurable

shall report error events only after the

information is done within the DEM

SRS\_BSW\_00383 The Basic Software Module

SRS\_BSW\_00386 The BSW shall specify the

SRS\_BSW\_00398 The link-time configuration is achieved

SRS\_BSW\_00399 Parameter-sets shall be located in a

after the code

SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets

SRS\_BSW\_00406 A static status variable denoting if a

SRS\_BSW\_00407 Each BSW module shall provide a

implementation

SRS\_BSW\_00409 All production code error ID symbols

SRS\_BSW\_00411 All AUTOSAR Basic Software Modules

API

done

SRS\_BSW\_00413 An index-based accessing of the

parameter

SRS\_BSW\_00416 The sequence of modules to be

SRS\_BSW\_00422 Pre-de-bouncing of error status

SRS\_BSW\_00414 Init functions shall have a pointer to a

SRS\_BSW\_00417 Software which is not part of the SW-C

DEM is fully operational.

SRS\_BSW\_00404 BSW Modules shall support post-build configuration

SWS\_CorTst\_01001, SWS\_CorTst\_01002

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00067

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_00154, SWS\_CorTst\_00155, SWS\_CorTst\_01000, SWS\_CorTst\_01001, SWS\_CorTst\_01002

SWS\_CorTst\_00154, SWS\_CorTst\_00155, SWS\_CorTst\_01000, SWS\_CorTst\_01001, SWS\_CorTst\_01002

SWS\_CorTst\_00002, SWS\_CorTst\_00009

SWS\_CorTst\_00011

SWS\_CorTst\_00012

SRS\_BSW\_00423 BSW modules with AUTOSAR

SRS\_BSW\_00424 BSW module main processing

wait state

SRS\_BSW\_00426 BSW Modules shall ensure data

sequence

SRS\_BSW\_00428 A BSW module shall state if its main

SRS\_BSW\_00432 Modules should have separate main

SRS\_BSW\_00433 Main processing functions are only

SRS\_BSW\_00437 Memory mapping shall provide the

SRS\_BSW\_00438 Configuration data shall be defined in a

SRS\_BSW\_00466 Classification of extended production

production errors

SRS\_CoreTst\_14105 Core Interrupt and Exception Detection

SRS\_CoreTst\_14107 Core Address Generator Test Shall Be Available

SRS\_CoreTst\_14108 Core Memory Interfaces Test Shall Be Available

Tests Shall Be Available

startup

structure

errors

SRS\_BSW\_00469 Fault detection and healing of

SRS\_BSW\_00425 The BSW module description template

schedulable objects

between BSW modules

interfaces shall be describable with the

functions shall not be allowed to enter a

shall provide means to model the defined trigger conditions of

consistency of data which is shared

processing function(s) has to be executed in a specific order or

SRS\_BSW\_00429 Access to OS is restricted SWS\_CorTst\_00999

processing functions for read/receive

allowed to be called from task bodies provided by the BSW Scheduler

possibility to define RAM segments which are not to be initialized during

production errors and extended

SRS\_CoreTst\_14104 Core Register Test Shall Be Available SWS\_CorTst\_00008

SRS\_CoreTst\_14106 Core ALU Test Shall Be Available SWS\_CorTst\_00010

and write/transmit data path

means of the SW-C Template

15 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

SWS\_CorTst\_00013

SWS\_CorTst\_00014

SWS\_CorTst\_00064, SWS\_CorTst\_00067, SWS\_CorTst\_00144

SWS\_CorTst\_00064, SWS\_CorTst\_00160

SWS\_CorTst\_00067, SWS\_CorTst\_00144

SWS\_CorTst\_00057, SWS\_CorTst\_00060

SWS\_CorTst\_00057, SWS\_CorTst\_00058, SWS\_CorTst\_00060, SWS\_CorTst\_00061, SWS\_CorTst\_00176

SWS\_CorTst\_00016, SWS\_CorTst\_00021

SWS\_CorTst\_00053, SWS\_CorTst\_00054

SWS\_CorTst\_00076, SWS\_CorTst\_00077

SWS\_CorTst\_00999

SWS\_CorTst\_00048, SWS\_CorTst\_00050

SWS\_CorTst\_00026

SWS\_CorTst\_00055, SWS\_CorTst\_00056, SWS\_CorTst\_01005

SWS\_CorTst\_00137, SWS\_CorTst\_00139

SWS\_CorTst\_00077

SWS\_CorTst\_00041, SWS\_CorTst\_00179

SWS\_CorTst\_00179

SWS\_CorTst\_00045

16 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

SRS\_CoreTst\_14109 Memory Management/Protection Unit

SRS\_CoreTst\_14110 Cache Controller Test Shall Be Available

SRS\_CoreTst\_14112 There Shall Be a Single API for the Core Test Service

SRS\_CoreTst\_14113 The API Shall Have a Parameter to

SRS\_CoreTst\_14115 Test Metrics Shall Be Available to Caller

SRS\_CoreTst\_14116 A Service shall be provided which

SRS\_CoreTst\_14117 Faults Shall Be Treated as Production

shall be provided to the user

SRS\_CoreTst\_14118 The results of the Core test module

SRS\_CoreTst\_14119 A Notification of Completion Shall Be Provided

SRS\_CoreTst\_14124 The implementation of the Core test

(rejected)

SRS\_CoreTst\_14126 It Shall Be Possible to Cancel a Running Test

SRS\_CoreTst\_14131 A Service shall be provided which

SRS\_SPAL\_00157 All drivers and handlers of the

SRS\_CoreTst\_14133 Each Core Test interval shall have an identifier

drivers and handlers

interface for initialization

the configured resources

interface for de-initialization

SRS\_SPAL\_12057 All driver modules shall implement an

SRS\_SPAL\_12125 All driver modules shall only initialize

SRS\_SPAL\_12163 All driver modules shall implement an

SRS\_CoreTst\_14130 Destructive Test Shall Restore Original State of tested Entity

> returns a Pass/Fail Status Representation as a test result

AUTOSAR Basic Software shall implement notification mechanisms of

result

Errors

SRS\_CoreTst\_14114 A Main Function for the Core Test Shall Be Available

Tested

(MMU/MPU) Test Shall Be Available

Select Which Component Shall Be

returns a checksum/signature as test

shall have to comply with the IEC61508

SRS\_CoreTst\_14125 Diagnostic Coverage (rejected) SWS\_CorTst\_00999

17 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

18 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

<span id="page-17-0"></span>**7 Functional specification**

⌈ Core Test shall provide a procedure to test all CPU registers.

or reside internal in a core. ⌋ (SRS\_CoreTst\_14108)

The Core Test shall provide an Interrupt Controller and Exception detection test. Especially the detection of an interrupt itself and a branch to a valid interrupt service address shall be part of the test. It is regardless if the test is triggered by software exceptions or by a dedicated hardware unit built in silicon. ⌋ (SRS\_CoreTst\_14105)

⌈ The Core Test shall provide an Arithmetic and Logical Unit (ALU) test.

⌈ The Core Test shall provide an address generation test. ⌋ (SRS\_CoreTst\_14107)

⌈ The Core Test shall provide a core memory interface test. This explicitly excludes tests on memory locations themselves which are connected external to a core itself

⌈ The Core Test shall provide a memory protection unit test (MPU). This is valid

⌈ The Core Test shall provide a Cache Controller Test. Especially the coherency and consistency between data or instructions located in memory outside the core and its appropriate cache entry representation shall be tested. ⌋ (SRS\_CoreTst\_14110)

⌈ Each Core Test Interval shall have an Identifier, which shall be incremented by each start of a new test interval in background mode. ⌋ (SRS\_CoreTst\_14133)

⌈ Core Test module shall provide test execution services in background and

Core Test states in background mode are described in Figure 2. The described

foreground mode. ⌋ (SRS\_CoreTst\_14112, SRS\_CoreTst\_14114)

states are driver states in background operation mode only.

even if a Memory Management Unit (MMU) executes MPU functionality.

<span id="page-17-1"></span>**7.1 General Behavior**

[SWS\_CorTst\_00008]

⌋ (SRS\_CoreTst\_14104)

[SWS\_CorTst\_00009] ⌈

[SWS\_CorTst\_00010]

[SWS\_CorTst\_00011]

[SWS\_CorTst\_00012]

[SWS\_CorTst\_00013]

⌋ (SRS\_CoreTst\_14109)

[SWS\_CorTst\_00014]

[SWS\_CorTst\_00137]

[SWS\_CorTst\_00144]

⌋ (SRS\_CoreTst\_14106)

Other\_Function()

**t**

Example of time needed to complete a higher priority task

**t**

**HRt\_ 1**

19 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

Time needed to accomplish one atomic test sequence

Figure 2 - State Diagram ⌋ ()

Core Test is structured in partial tests (sets of hardware resource test) which can be

CorTst\_MainFunction

()

**HRt\_ 2**

Overall Software

test

Figure 3 – Backgound Test: Scheduling of Core Test (CorTst)

CorTst\_MainFunction()

**HRt\_ x**

Each partial test is made up of atomic sequences which cannot be interrupted. The following picture shows how *CorTst\_MainFunction* is called by the scheduler, and

how it can be interrupted between atomic pieces by higher priority tasks.

[SWS\_CorTst\_00153] ⌈

[SWS\_CorTst\_00145] ⌈

CorTst\_MainFunction

()

**HRt\_ 1**

**Hardware resource test software modules**

CorTst\_MainFunction()

Time needed to accomplish a partial test if CorTst**\_**MainFunction is not interrupted (by a higher priority task)

**Other software modules**

interrupted by a higher priority task. ⌋ ()

CoreTest Interval

20 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

⌋ (SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_CoreTst\_14117)

As described in the Core Test SRS, the Core Test is focused on testing the core, which includes the CPU and locally coupled units like e.g. MMU/MPU and Interrupt

Due to complexity of a core implementation, a very deep knowledge of the core structure is a prerequisite to implement a Core Test. Therefore, it is assumed that a silicon manufacturer is the right entity to implement a Core Test by using an AUTOSAR API and provides the test as a library to user or application implementer.

Furthermore, it is assumed that a Core Test implementation may rarely be given away as a plain source code module from the silicon manufacturer to avoid IP

⌈ The Core Test shall detect the following API parameter errors depending on its

*error code*

PARAM\_INV

ALREADY\_IN ITIALIZED

PARAM\_POI NTER

STATUS\_FAI

LURE

ALID

UNINIT

Development CORTST\_E\_

Development CORTST\_E\_

Development CORTST\_E\_

Development CORTST\_E\_

Development CORTST\_E\_

*Value [hex]*

0x11

0x20

0x23

0x24

0x01

*ID: Type of error Relevance Related* 

API service called with wrong parameter range

API called without Core

API service CorTst\_Init() called again without a CorTst\_DeInit() in-

API service called with a

CorTst\_GetVersionInfo()

CorTst\_GetCurrentStatus(

A particular API is called in an unexpected state

Test initialization

NULL pointer for

between

and

)

<span id="page-19-3"></span>**7.2.2 Runtime Errors**

There are no runtime errors.

<span id="page-19-0"></span>**7.1.1 Background & Rationale**

<span id="page-19-2"></span>**7.2 Error classification**

**7.2.1 Development Errors** 

[SWS\_CorTst\_00016]

build options:

SWS\_CorT st\_00169

SWS\_CorT st\_00170

SWS\_CorT st\_00172

SWS\_CorT st\_00180

SWS\_CorT st\_00181

controller.

<span id="page-19-1"></span>draining.

21 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

⌈ Except faults detected inside the CPU itself (e.g.ALU, MAC, etc…), which cannot be reliably reported by software. The errors that cannot be reliably reported by the

<span id="page-20-0"></span>**7.2.3 Transient Faults**

<span id="page-20-1"></span>There are no transient faults.

**7.2.4 Production Errors** 

[SWS\_CorTst\_01000]⌈

*Detection Criteria:*

*Secondary Parameters:*

*Time Required:*

*Monitor Frequency*

<span id="page-20-3"></span>**7.3 Error notification**

[SWS\_CorTst\_00021]

⌋ (SRS\_CoreTst\_14117)

**7.2.5 Extended Production Errors**

**7.2.5.1 CORTST\_E\_CORE\_FAILURE**

<span id="page-20-2"></span>This module does not specify any production errors.

*Error Name:* CORTST\_E\_CORE\_FAILURE *Short Description:* Core failure during tests

Continuous

SRS\_BSW\_00466, SRS\_BSW\_00469)

and [SWS\\_CorTst\\_01002.](#page-34-4)

Dem\_SetEventStatus API shall be documented by the implementer.

*Long Description:* This error indicates that the CorTst module detected a failure in a core.

detecting an error.

errors can reliably be reported by software.

⌋ ( SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00385, SRS\_BSW\_00386,

See [SWS\\_CorTst\\_00154](#page-30-1) and [SWS\\_CorTst\\_00155.](#page-33-0)

foreground or background tests (see [ECUC\\_CorTst\\_00125\)](#page-41-2)

Fail PREFAILED is reported when CorTst\_Start or

Pass PREPASSED is reported when CorTst\_Start or

CorTst\_MainFunction detect a core failure.

See [SWS\\_CorTst\\_00154,](#page-30-1) [SWS\\_CorTst\\_00155.](#page-33-0)

CorTst\_MainFunction could complete a core test without

See [SWS\\_CorTst\\_01001,](#page-30-2) and [SWS\\_CorTst\\_01002.](#page-34-4)

The PREPASSED and PREFAILED detection is always active. However PREFAILED status may not be reported if the core is not in a state where

The time required to detect a failure depends on the frequency of the CorTst\_Start or CorTst\_MainFunction invocation and the number of

The time required to recover from a failure may be longer as transient hardware failures from a core should be considered as failures.

See [SWS\\_CorTst\\_00154,](#page-30-1) [SWS\\_CorTst\\_00155,](#page-33-0) [SWS\\_CorTst\\_01001,](#page-30-2)

22 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

⌈ Due to the fact that Core Test is a MCAL driver module with no knowledge about the hardware/software system architecture, the tested entities and resources (e.g. ALU] shall be exclusively available prior start of test execution during runtime. ⌋ ()

⌈ The Core Test implementer shall give an indication on the fault coverage

⌈ The Core Test shall be nondestructive to the tested entity. If Core Test modifies an entity setup, values, settings or selections on its own, it has to restore previous

entity status before returning to calling service. ⌋ (SRS\_CoreTst\_14130)

<span id="page-21-0"></span>**7.4 General Requirements**

achievements of a Core Test implementation. ⌋ ()

[SWS\_CorTst\_00023]

[SWS\_CorTst\_00024]

[SWS\_CorTst\_00026]

23 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

0..<CorTstTestIntervalId

implementation specifc Implementation specific type

value of CorTstTestIntervalId, which is incremented by each start of a test

*Description:* This is the type of the Core Test return value if a checksum/signature is returned

<span id="page-22-0"></span>**8 API specification**

<span id="page-22-1"></span>**8.1 Imported types** 

**[SWS\_CorTst\_00027]** ⌈

<span id="page-22-2"></span>⌋ (SRS\_BSW\_00304)

**8.2 Type definitions**

**[SWS\_CorTst\_01003]** ⌈

<span id="page-22-3"></span>**8.2.1 CorTst\_ConfigType**

*Type:* Structure

*Available via:* CorTst.h

<span id="page-22-4"></span>⌋ (SRS\_BSW\_00414)

**[SWS\_CorTst\_00037]** ⌈

*Available via:* CorTst.h

<span id="page-22-5"></span>⌋ (SRS\_BSW\_00331)

**[SWS\_CorTst\_00176]** ⌈

*Type:* Structure *Element:* uint8,

32

uint8, uint16,

*Name:* CorTst\_ConfigType

specific

*Name:* CorTst\_CsumSignatureType

**8.2.3 CorTst\_CsumSignatureBgndType**

*Name:* CorTst\_CsumSignatureBgndType

uint16, uint

*Range:* implementation

**8.2.2 CorTst\_CsumSignatureType**

*Type:* uint16, uint32

This chapter lists all types included from other BSW modules.

*Module Header File Imported Type* Dem Rte\_Dem\_Type.h Dem\_EventIdType

Std\_Types StandardTypes.h Std\_ReturnType

--

*Range:* 16..32 bit -- Size depends on target platform.

EndValue>

from API to the caller of the API.

*Description:* Configuration data structure of the CorTst module.

Rte\_Dem\_Type.h Dem\_EventStatusType

StandardTypes.h Std\_VersionInfoType

value of

errors.

of a test interval.

available (default)

CorTstTestIntervalId, which is incremented by each start

Core Test detected at least one single test errors. CORTST\_E\_OKAY The Core test passed without

CORTST\_E\_NOT\_TESTED There is no Core Test result

24 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

*Range:* CORTST\_ABORT 0x00 The Core Test has been cancelled by API

uint32 interval.

EndValue>

*Description:* This is the type of the Core Test test return if a status is retuned from API to the

*Range:* CORTST\_E\_NOT\_OK 0x00 The Core Test detected at least one single test

*Description:* This is the type of the Core Test test return if a status is retuned from API to the

errors. CORTST\_E\_OKAY 0x01 The Core test passed without errors.

CORTST\_E\_NOT\_TESTED 0x02 There is no Core Test result available (default)

0..<CorTstTestIntervalId

CorTst\_ResultType returnvalue CORTST\_E\_NOT\_OK The

*Description:* Type for test signature in background mode

<span id="page-23-0"></span>*Available via:* CorTst.h ⌋ (SRS\_CoreTst\_14116)

**8.2.4 CorTst\_ErrOkType**

*Type:* Structure

*Available via:* CorTst.h ⌋ (SRS\_BSW\_00331) [SWS\_CorTst\_00138]

<span id="page-23-1"></span>**8.2.5 CorTst\_ResultType**

*Type:* Enumeration

*Available via:* CorTst.h ⌋ (SRS\_CoreTst\_14131)

<span id="page-23-2"></span>**8.2.6 CorTst\_StateType** 

*Name:* CorTst\_StateType *Type:* Enumeration

**[SWS\_CorTst\_00039]** ⌈

*Name:* CorTst\_ResultType

caller of the API.

**[SWS\_CorTst\_01005]** ⌈

*Name:* CorTst\_ErrOkType

*Element:* uint8, uint16, uint32

caller of the API.

⌈ For the type CorTst\_ErrOkType, the enumeration value CORTST\_E\_NOT\_TESTED shall be the default value after a reset. CorTstTestIntervalId shall have value zero per default. ⌋ ()

**[SWS\_CorTst\_00038]** ⌈

CorTst\_Abort(). CORTST\_INIT 0x01 The Core Test is initialized and can be started.

CORTST\_UNINIT 0x02 The Core Test can be initialized. CORTST\_RUNNING\_BGND 0x03 The Core Test is currently executed

*Description:* This is a status value returned by the API CorTst\_GetState().

*Range:* 8..32 bit -- Size depends on target platform.

*Description:* This is the type of the parameter (Id) used for a specific foreground test

CorTst\_Start(CorTst\_TestIdFgndType TestId)).

configuration to run. (The Id shall be used in the call to the API

*Available via:* CorTst.h ⌋ (SRS\_BSW\_00331)

**[SWS\_CorTst\_00160]** ⌈

*Available via:* CorTst.h ⌋ (SRS\_CoreTst\_14113)

<span id="page-24-0"></span>**8.2.7 CorTst\_TestIdFgndType** 

*Name:* CorTst\_TestIdFgndType *Type:* uint8, uint16, uint32

25 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

26 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

<span id="page-25-0"></span>**8.3 Function definitions**

**8.3.1 CorTst\_Init**

**[SWS\_CorTst\_00040]** ⌈ *Service name:* CorTst\_Init

*Service ID[hex]:* 0x00

*Parameters (out):* None *Return value:* None

[SWS\_CorTst\_01004]

be set NULL\_PTR value.

[SWS\_CorTst\_00041]

[SWS\_CorTst\_00179]

[SWS\_CorTst\_00042]

[SWS\_CorTst\_00178]

state CORTST\_UNINIT. ⌋ ()

⌋ (SRS\_SPAL\_12057, SRS\_SPAL\_12125)

SRS\_BSW\_00414)

*Available via:* CorTst.h

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* void CorTst\_Init(

)

None

<span id="page-25-1"></span>This is a list of functions provided for calling services and upper layer modules.

const CorTst\_ConfigType\* ConfigPtr

⌋ (SRS\_BSW\_00101, SRS\_BSW\_00406, SRS\_BSW\_00358, SRS\_BSW\_00414)

⌈ The configuration pointer ConfigPtr shall always have NULL\_PTR value. ⌋ (

Note: The configuration pointer ConfigPtr is currently not used and shall therefore

⌈ The function CorTst\_Init shall initialize all CorTst relevant data structures, global variables, registers and special test hardware (if existing) with appropriate

⌈ The function CorTst\_Init shall only initialize the configured resources and shall not touch resources that are not configured in the configuration file.

⌈ Execution state will be changed to CORTST\_INIT if the driver is called while in

*Parameters (in):* ConfigPtr Pointer to the selected configuration set.

*Description:* Service for initialization and change of state of the Core Test

values used for core test. ⌋ (SRS\_BSW\_00101, SRS\_SPAL\_12057)

27 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

*Description:* Service to change from CORTST\_ABORT or CORTST\_INIT to CORTST\_UNINIT

⌈ The function API CorTst\_DeInit shall initialize all data structures, global variables, registers and special test hardware (if existing) with the default values after running the startup software (variable/structures) or power-on (HW-default).

⌈ If in state CORTST\_INIT: The state shall be changed from CORTST\_INIT to

⌈ If in state CORTST\_ABORT: The state shall be changed from CORTST\_ABORT

⌈ If CorTst\_Init is called again while not in state CORTST\_UNINIT a development error CORTST\_E\_ALREADY\_INITIALIZED is reported. Execution state

⌈ The function CorTst\_Init shall be called first before calling any other CoreTest functions except the functions CorTst\_GetState and CorTst\_GetVersionInfo.

If this sequence is not respected, the error code CORTST\_E\_UNINIT shall be

reported to the Default Error Tracer (if development error detection is

remains unchanged, the API call CorTst\_Init() is ignored. ⌋ ()

[SWS\_CorTst\_00044]

<span id="page-26-0"></span>**8.3.2 CorTst\_DeInit**

**[SWS\_CorTst\_00045]** ⌈

*Service ID[hex]:* 0x01

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

[SWS\_CorTst\_00046]

⌋ (SRS\_BSW\_00336)

[SWS\_CorTst\_00047]

[SWS\_CorTst\_00136]

[SWS\_CorTst\_00149]

CORTST\_UNINIT state. ⌋ ()

to CORTST\_UNINIT state. ⌋ ()

*Available via:* CorTst.h

*Parameters (inout):*

*Service name:* CorTst\_DeInit

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* void CorTst\_DeInit( void

None

state

⌋ (SRS\_BSW\_00336, SRS\_SPAL\_12163)

)

enabled). ⌋ (SRS\_BSW\_00406)

28 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

CorTst\_GetCurrentStatus to return CORTST\_E\_NOT\_TESTED. ⌋ ()

⌈ If the DET is enabled and the status of the CORE Test module is

**8.3.3 CorTst\_Abort**

**[SWS\_CorTst\_00048]** ⌈

*Service ID[hex]:* 0x02

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

[SWS\_CorTst\_00105]

[SWS\_CorTst\_00050]

[SWS\_CorTst\_00051]

[SWS\_CorTst\_00052]

change the state. ⌋ ()

[SWS\_CorTst\_00152]

*Available via:* CorTst.h ⌋ (SRS\_CoreTst\_14126) [SWS\_CorTst\_00049]

*Parameters (inout):*

*Service name:* CorTst\_Abort

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* void CorTst\_Abort( void

None

CORTST\_INIT to CORTST\_ABORT state. ⌋ ()

CORTST\_ABORT state. ⌋ (SRS\_CoreTst\_14126)

⌈ A call to CorTst\_Abort shall set the result of function

CORTST\_RUNNING\_BGND to CORTST\_ABORT state. ⌋ ()

)

CORTST\_RUNNING\_BGND, the function CortTst\_DeInit shall report the error value

<span id="page-27-0"></span>CORTST\_E\_STATUS\_FAILURE to the DET, and then immediately return. ⌋ ()

*Description:* Service to change from CORTST\_INIT to CORTST\_ABORT state

⌈ If the current state is CORTST\_INIT the state shall be changed from

⌈ If the current state is CORTST\_RUNNING\_BGND the state shall be changed from

⌈ When the CorTst\_Abort function is called, CorTst\_MainFunction shall finish the current atomic sequence it is executing plus shall provide already finished atomic test sequence results, before changing from CORTST\_RUNNING\_BGND to

⌈ After a call to CorTst\_Abort, CorTst\_MainFunction shall not begin testing again when called by the scheduler before a complete re-initialization of the Core test

⌈ A call to CorTst\_Abort while already being in state CORTST\_ABORT does not

module takes place by calling CorTst\_DeInit and CorTst\_Init again. ⌋ ()

29 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

*Description:* Service for Core Test to get indicator of the last executed Core Test result

⌈ The function CorTst\_GetCurrentStatus shall return the result of the last

completed Core Test run plus it shall return the Test Interval Id of the last

<span id="page-28-0"></span>**8.3.4 CorTstGetState**

**[SWS\_CorTst\_00053]** ⌈

*Service ID[hex]:* 0x03

*Parameters (in):* None

*Parameters (out):* None

*Available via:* CorTst.h ⌋ (SRS\_CoreTst\_14118) [SWS\_CorTst\_00054]

*Parameters (inout):*

*Service name:* CorTst\_GetState

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

)

None

Test.

<span id="page-28-1"></span>any execution state. ⌋ (SRS\_CoreTst\_14118)

*Syntax:* void CorTst\_GetCurrentStatus(

*Parameters (out):* ErrOk See type definition

⌈ The function CorTst\_GetCurrentStatus shall return

CORTST\_E\_NOT\_TESTED per default if no result is available. ⌋ ()

CorTst\_ErrOkType\* ErrOk

**8.3.5 CorTst\_GetCurrentStatus**

*Service name:* CorTst\_GetCurrentStatus

None

background test. ⌋ (SRS\_CoreTst\_14131)

)

**[SWS\_CorTst\_00055]** ⌈

*Service ID[hex]:* 0x04

*Parameters (in):* None

*Return value:* None

[SWS\_CorTst\_00120]

*Available via:* CorTst.h ⌋ (SRS\_CoreTst\_14131) [SWS\_CorTst\_00056]

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* CorTst\_StateType CorTst\_GetState(

*Return value:* CorTst\_StateType See type definition

*Description:* Service for Core Test to immediately return status on currently executed Core

⌈ The function CorTst\_GetState shall return the current Core Test execution state regardless which state is currently executed. It is allowed to call this function in

void

30 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

<span id="page-29-0"></span>**8.3.6 CorTstGetSignature**

*Service name:* CorTst\_GetSignature

)

None

⌋ (SRS\_CoreTst\_14115, SRS\_CoreTst\_14116)

background mode. ⌋ (SRS\_CoreTst\_14116)

provide a first valid signature representation. ⌋ ()

<span id="page-29-1"></span>**8.3.7 CorTst\_GetFgndSignature**

*Service name:* CorTst\_GetFgndSignature

None

⌋ (SRS\_CoreTst\_14115, SRS\_CoreTst\_14116)

)

void

**[SWS\_CorTst\_00060]** ⌈

*Service ID[hex]:* 0x06

*Parameters (in):* None

*Parameters (out):* None

[SWS\_CorTst\_00061]

*Available via:* CorTst.h

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

void

*Syntax:* CorTst\_CsumSignatureBgndType CorTst\_GetSignature(

*Return value:* CorTst\_CsumSignatureBgndType Implementation specific *Description:* Service to get signature of the last executed Core Test in background mode.

⌈ The function CorTst\_GetSignature shall return currently pending Core Test

⌈ The function CorTst\_GetSignature shall return value zero per default as signature until a first initial Core Test run has successfully been executed which will

result signature and Core Test Interval Id of the last completed test run in

*Syntax:* CorTst\_CsumSignatureType CorTst\_GetFgndSignature(

*Return value:* CorTst\_CsumSignatureType Implementation specific *Description:* Service to get signature of the last executed Core Test in foreground mode.

**[SWS\_CorTst\_00057]** ⌈

*Service ID[hex]:* 0x05

*Parameters (in):* None

*Parameters (out):* None

[SWS\_CorTst\_00058]

[SWS\_CorTst\_00121]

*Available via:* CorTst.h

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

31 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

⌈ In case no errors occured during test, the CorTst\_Start function shall report the extended production error CORTST\_E\_CORE\_FAILURE (see [ECUC\\_CorTst\\_00157\)](#page-51-1)

⌈ The function CorTst\_GetFgndSignature shall return Core Test result signature type as Core Test result of the last completed test run in foreground mode.

⌈ The function CorTst\_GetFgndSignature shall return value zero per default as signature until a first initial Core Test run has successfully been executed which will

⌋ (SRS\_CoreTst\_14116)

[SWS\_CorTst\_00122]

<span id="page-30-0"></span>**8.3.8 CorTst\_Start**

**[SWS\_CorTst\_00064]** ⌈ *Service name:* CorTst\_Start

*Service ID[hex]:* 0x07

*Parameters (out):* None

[SWS\_CorTst\_00065]

[SWS\_CorTst\_00109]

<span id="page-30-1"></span>[SWS\_CorTst\_00154]

<span id="page-30-2"></span>[SWS\_CorTst\_01001]

SRS\_BSW\_00466, SRS\_BSW\_00469)

operation. ⌋ ()

*Available via:* CorTst.h

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

provide first valid signature representation. ⌋ ()

*Syntax:* Std\_ReturnType CorTst\_Start(

)

None

CorTst\_TestIdFgndType TestId

*Return value:* Std\_ReturnType E\_OK: Foreground test processed

⌋ (SRS\_BSW\_00357, SRS\_CoreTst\_14112, SRS\_CoreTst\_14113)

*Description:* Service for executing foreground Core Test.

*Parameters (in):* TestId Id of the foreground test configuration to be executed.

⌈ The function CorTst\_Start is only applicable for Foreground mode Core Test

⌈ If the execution state is CORTST\_RUNNING\_BGND while this function API is called, the function shall return without any action and the return value shall be E\_OK. ⌋ ()

⌈ In case an error occurs during test, the CorTst\_Start function shall report the extended production error CORTST\_E\_CORE\_FAILURE (see [ECUC\\_CorTst\\_00157\)](#page-51-1) as DEM\_EVENT\_STATUS\_PREFAILED to the DEM if the core can still report errors reliably by software. ⌋ (SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00409,

E\_NOT\_OK: Foreground test not accepted

32 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

as DEM\_EVENT\_STATUS\_PREPASSED to the DEM.⌋ (SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00409, SRS\_BSW\_00466, SRS\_BSW\_00469)

function shall return without any action with return value E\_NOT\_OK.

⌈ If development error detection is enabled and the parameter TestId is out of the range, the DET error value CORTST\_E\_PARAM\_INVALID shall be raised and the

[SWS\_CorTst\_00161]

⌋ (SRS\_BSW\_00323)

33 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

<span id="page-32-0"></span>**8.3.9 CorTst\_GetVersionInfo**

*Service name:* CorTst\_GetVersionInfo

)

None

any further action. ⌋(SRS\_BSW\_00407)

<span id="page-32-1"></span>**8.4 Call-back notifications**

<span id="page-32-2"></span>functions for lower layered modules.

**8.5 Scheduled functions**

**8.5.1 CorTst\_MainFunction**

*Service name:* CorTst\_MainFunction

)

*Available via:* SchM\_CorTst.h

*Syntax:* void CorTst\_MainFunction( void

**[SWS\_CorTst\_00067]** ⌈

*Service ID[hex]:* 0x0b

[SWS\_CorTst\_00068]

*Syntax:* void CorTst\_GetVersionInfo(

Std\_VersionInfoType\* versioninfo

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

⌋ (SRS\_BSW\_00004, SRS\_BSW\_00407, SRS\_BSW\_00003, SRS\_BSW\_00411)

If the function CorTst\_GetVersionInfo is called with a NULL pointer as parameter, it shall return immediately without any further action. If DET is enabled, this function shall report the error value CORTST\_E\_PARAM\_POINTER to the DET module, before returning without

Since Core Test module is a MCAL driver module, it does not provide any call-back

<span id="page-32-3"></span>For details refer to the chapter 8.5 "Scheduled functions" in *SWS\_BSWGeneral*

*Description:* Cyclically called by scheduler to perform processing of Core Test.

⌋ (SRS\_BSW\_00433, SRS\_CoreTst\_14112, SRS\_CoreTst\_14114)

*Description:* Service returns the version information of this module.

**[SWS\_CorTst\_00112]** ⌈

*Service ID[hex]:* 0x08

*Return value:* None

[SWS\_CorTst\_00118] ⌈

*Available via:* CorTst.h

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

34 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

[ECUC\\_CorTst\\_00157\)](#page-51-1) as DEM\_EVENT\_STATUS\_PREFAILED to the DEM if the core

⌈ In case an error occurs during test, the CorTest\_MainFunction function shall

report the extended production error CORTST\_E\_CORE\_FAILURE (see

⌈ The function CorTst\_MainFunction shall set state to CORTST\_INIT, if all work

⌈ The function CorTst\_MainFunction shall set state to CORTST\_INIT, if no work

⌈ CorTst\_MainFunction shall test all selected core hardware entities as

CORTST\_E\_OKAY or CORTST\_E\_NOT\_OK after each complete test cycle - which may consist itself of many different atomic test cycles - depending on the result of Core

⌈ CORTST\_E\_OKAY shall be set as status from CorTst\_MainFunction processing only in the case that every selected atomic part of CorTst\_MainFunction has been successfully executed without any kind of errors. In all other cases CORTST\_E\_NOT\_OK is returned as current status. Status can be

⌈ CorTst\_MainFunction shall set CORTST\_E\_NOT\_OK status after first detected error in a sequence of atomic parts of Core Test module. Status can be checked by

⌈ The function CorTst\_MainFunction shall increment Test Interval Id before start of a new test interval. The first test interval shall always have the Test Interval Id = "0"

CorTstTestIntervalIdEndValue Test Interval Id shall start again with value "0" (=zero) for the next test interval. The value shall be provided as part of the return values of CorTst\_GetSignature and CorTst\_GetCurrentStatus in

⌈ The function CorTst\_MainFunction shall set Core Test result status to

⌈ If the CoreTest module is in the state CORTST\_INIT, a call to the API

CorTst\_MainFunction shall change the state of the module to

checked by calling CorTst\_GetCurrentStatus. ⌋ ()

(=zero). If Test Interval Id becomes greater than or equal to

calling CorTst\_GetCurrentStatus. ⌋ ()

background mode. ⌋ (SRS\_CoreTst\_14133)

within a Core Test interval has been finished. ⌋ ()

within a Core Test needs to be done. ⌋ ()

configured in [ECUC\\_CorTst\\_00087.](#page-47-1) ⌋ ()

[SWS\_CorTst\_00069]

[SWS\_CorTst\_00070]

[SWS\_CorTst\_00071]

[SWS\_CorTst\_00072]

[SWS\_CorTst\_00073]

[SWS\_CorTst\_00074]

[SWS\_CorTst\_00139]

<span id="page-33-0"></span>[SWS\_CorTst\_00155]

Test. ⌋ ()

CORTST\_RUNNING\_BGND. ⌋ ()

35 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

CorTst\_ErrOkType ResultOfLastCorTstRun

can still report errors reliably by software. ⌋ (SRS\_BSW\_00339, SRS\_BSW\_00422,

⌈ In case a core test is completed during a CorTst\_MainFunction invocation and no errors occured during this test, the CorTst\_MainFunction function shall report the extended production error CORTST\_E\_CORE\_FAILURE (see [ECUC\\_CorTst\\_00157\)](#page-51-1) as DEM\_EVENT\_STATUS\_PREPASSED to the DEM.⌋ (SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00409, SRS\_BSW\_00466,

<span id="page-34-1"></span>This chapter lists all functions the Core Test module requires from other modules.

This chapter lists all functions the Core Test module requires to fulfill its task.

*Description*

Dem\_SetEventStatus Dem.h Called by SW-Cs or BSW modules to report monitor status

This chapter lists all functions the Core Test module requires to fulfill an optional

In this chapter, all interfaces are listed where the target function could be configured.

information to the Dem. BSW modules calling

Dem\_SetEventStatus can safely ignore the return value.

SRS\_BSW\_00409, SRS\_BSW\_00466, SRS\_BSW\_00469)

<span id="page-34-4"></span>[SWS\_CorTst\_01002]

<span id="page-34-0"></span>SRS\_BSW\_00469)

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

*API function Header* 

*File*

Det\_ReportError Service to report development errors.

**[SWS\_CorTst\_00177]** ⌈

<span id="page-34-2"></span>⌋ (SRS\_BSW\_00339)

functionality.

**8.6.2 Optional Interfaces**

[SWS\_CorTst\_00183] ⌈

**[SWS\_CorTst\_00076]** ⌈

*API function Description*

**8.6.3 Configurable interfaces**

<span id="page-34-3"></span>⌋ (SRS\_BSW\_00369, SRS\_BSW\_00350)

The target function is usually a callback function.

**8.6.3.1 CorTst Test Completed Notification**

*Service name:* CorTst\_TestCompletedNotification

)

*Syntax:* void CorTst\_TestCompletedNotification(

ResultOfLastCorTstRun CORTST\_E\_OKAY Last Core Test execution

finished with errors.

*Description:* The function CorTst\_TestCompletedNotification shall be called every time when a

complete test cycle has been executed.

CorTst\_TestCompletedNotification every time when it has executed a complete Core Test cycle based on a combination of atomic parts of Core Test in

⌈ The call of function CorTst\_TestCompletedNotification shall be pre

⌋ (SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_CoreTst\_14119)

background mode. ⌋ (SRS\_CoreTst\_14119, SRS\_SPAL\_00157)

⌈ The Core Test module shall call the callback notification

compile time configurable by the configuration parameter

CorTstNotificationSupported. ⌋ ()

successfully finished with no errors

CORTST\_E\_NOT\_OK Last Core Test execution

36 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

*Service ID[hex]:* 0x0c

*Parameters (out):* None *Return value:* None

[SWS\_CorTst\_00077]

[SWS\_CorTst\_00140]

*Available via:* CorTst.h

*Parameters (in):*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

None

> «Module» CorTst::CorTst

37 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

<span id="page-36-0"></span>**9 Sequence diagrams**

Generic Elements::CorTst User

<span id="page-36-1"></span>**9.1 Initialization**

**sd CorTst\_Init()**

Figure 4 – Core Test Init

comments:

Description: CorTst\_Init() gives service for Core Test initialization.

CorTst\_Init(ConfigPtr)

CorTst\_Init

> «Module» CorTst::CorTst

38 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

<span id="page-37-0"></span>**9.2 Deinitialization**

Generic Elements::CoreTst User

**sd CorTst\_DeInit()**

comments:

Figure 5 – Core Test De-initialization

Description: CorTst\_DeInit() gives service for CorTest De-initialization.

CorTst\_DeInit()

CorTst\_DeInit

BSW scheduler

39 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

<span id="page-38-0"></span>**9.3 Background Test**

**sd CorTst\_Main\_GetTestResultBackgnd**

Generic Elements::CorTst User

**loop(background test)** 

<span id="page-38-1"></span>**9.3.1 Test Result Calculation within Core Test Module**

CorTst\_Init()

CorTst\_Init

CorTst\_TestCompletedNotification() CorTst\_TestCompletedNotification

«Module» CorTst::CorTst

State: CORTST\_UNINIT

State: CORTST\_INIT

State: CORTST\_RUNNING

CorTst\_MainFunction() [running]

CorTst\_MainFunction [running]

State:CORTST\_INIT

Figure 6 – Result Calculation within Core Test Driver

CorTst\_GetCurrentStatus(CorTst\_ErrOkType)

CorTst\_GetCurrentStatus

BSW scheduler

40 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

<span id="page-39-0"></span>**9.3.2 Core Test Signature provided to Calling Entity**

CorTst\_Init()

CorTst\_Init

CorTst\_TestCompletedNotification() CorTst\_TestCompletedNotification

CorTst\_GetSignature()

CorTst\_GetSignature

«Module» CorTst::CorTst

State: CORTST\_UNINIT

State: CORTST\_INIT

State: CORTST\_RUNNING

CorTst\_MainFunction() [running]

CorTst\_MainFunction

State: CORTST\_INIT

**sd CorTst\_Main\_GetTestSignature** Generic Elements::CorTst User

**loop(background test)** 

Figure 7 – Result Calculation on Calling Entity

41 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

<span id="page-40-0"></span>**10 Configuration specification**

**10.1 How to read this chapter**

not supported by the implementation. ⌋

[SWS\_CorTst\_01006] DRAFT ⌈

<span id="page-40-1"></span>containers.

SWS\_BSWGeneral

In general, this chapter defines configuration parameters and their clustering into

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The Core Test module shall reject configurations with partition mappings which are

42 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

<span id="page-41-0"></span>**10.2 Containers and configuration parameters**

<span id="page-41-2"></span>*SWS Item* **ECUC\_CorTst\_00125 :** 

*Module Description* Configuration of the CorTst module.

*Container Name Multiplicity Scope / Dependency* 

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-PRE-COMPILE

0..1

*Module Name CorTst*

*Post-Build Variant Support* false

CorTstDemEventParameterRef

CorTstConfigApiServices 1 --

CorTstGeneral 1 --

[API specification.](#page-22-0)

*Included Containers* 

s

<span id="page-41-1"></span>**10.2.1 CorTst**

The following chapters summarize all configuration parameters. The detailed meanings of the parameters describe Chapter Functional specification and Chapter

CorTstBackgroundConfigSet 0..\* Multiple Configuration Set Container, defines background mode.

CorTstForegroundConfigSet 1..\* Multiple Configuration Set Container , defines foreground mode.

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can

be extended by vendor-specific error references.

> EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

DemEventId: EcucIntegerParamDef max = 65535 min = 1

symbolicNameValue = true

43 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

true: detection and notification is enabled.

false: detection and notification is disabled.

CorTst: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

> CorTstGeneral: EcucParamConfContainerDef

CorTstBackgroundConfigSet: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CorTstForegroundConfigSet: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+parameter +container

CorTstDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

CorTstSelect: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

CorTstBackgroundEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+destination

+parameter

CorTstEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination +reference

CorTstTestIdFgnd: EcucIntegerParamDef lowerMultiplicity = 1 upperMultiplicity = 1 min = 0 max = 4294967295

CORTST\_E\_CORE\_FAILURE: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

CorTstForegroundEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

+reference

+reference

+subContainer

+subContainer

+reference

CorTstConfigApiServices: EcucParamConfContainerDef

+container

+container

+container

+container

*SWS Item* **ECUC\_CorTst\_00081 :** 

*SWS Item* **ECUC\_CorTst\_00082 :**  *Name* CorTstDevErrorDetect

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* CorTstGeneral

*Parent Container* CorTstGeneral

<span id="page-42-0"></span>**10.2.2 CorTstGeneral**

*Description* -- *Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

44 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

*Description* Switch for enabling test result comparison within the Core test driver. In

this mode a core test result OK or NOTOK shall not be calculated from the

core test driver. Within core test driver no comparison against the

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

reference value is processed.

*SWS Item* **ECUC\_CorTst\_00159 :**  *Name* CorTstFgndTestNumber

*Type* EcucIntegerParamDef *Range* 1 .. 4294967295

*SWS Item* **ECUC\_CorTst\_00083 :**  *Name* CorTstNotificationSupported

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CorTst\_00143 :**  *Name* CorTstTestIntervalIdEndValue

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Value Configuration Class Pre-compile time* X All Variants

*Description* Switch to indicate that the notification is supported.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Defines the end value of the Test Interval Id.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This parameter holds the number of test configurations available for the foreground tests as defined in this configuration.

*Parent Container* CorTstGeneral

*Scope / Dependency* scope: local

*Parent Container* CorTstGeneral

*Scope / Dependency* scope: local

*Parent Container* CorTstGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* true *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CorTstGeneral

*Multiplicity* 1

*SWS Item* **ECUC\_CorTst\_00086 :**  *Name* CorTstTestResultMode

*Post-Build Variant* 

*Class* 

45 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CorTst\_00160 :**  *Name* CorTstEcucPartitionRef

**Tags:**

*Type* Reference to [ EcucPartition ]

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Maps the core test to zero or multiple ECUC partitions to make the modules API available in this partition.

*Pre-compile time* X All Variants

[SWS\_CorTst\_01007] DRAFT ⌈ *The module will operate as an independent instance in each of the partitions, means the called API will only target the partition it is called* 

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* CorTstGeneral

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*in.*⌋

> EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

This container specifies configuration parameters to select individual tests for foreground mode and background mode. The availability is hardware

46 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME

CorTstDevErrorDetect: EcucBooleanParamDef

CorTstNotificationSupported: EcucBooleanParamDef

> CorTstTestResultMode: EcucBooleanParamDef

CorTstTestIntervalIdEndValue: EcucIntegerParamDef

> CorTstFgndTestNumber: EcucIntegerParamDef

CorTstEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

defaultValue = false

defaultValue = true

defaultValue = false

lowerMultiplicity = 0 upperMultiplicity = 1

max = 4294967295

max = 4294967295

and implementation specific.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

min = 0

min = 1

+reference

*SWS Item* **ECUC\_CorTst\_00089 :** 

*SWS Item* **ECUC\_CorTst\_00130 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CorTst\_00129 :** 

*Description* Enable/Disables core ALU test.

*Description* Enable/Disables core address test.

*Container Name* CorTstSelect

*Name* CorTstAddress *Parent Container* CorTstSelect

+parameter

+parameter

+parameter

+parameter

+parameter

CorTstGeneral: EcucParamConfContainerDef

<span id="page-45-0"></span>**10.2.3 CorTstSelect**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* CorTstAlu *Parent Container* CorTstSelect

*Multiplicity* 1

*Description* 

47 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CorTst\_00133 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CorTst\_00128 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CorTst\_00131 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CorTst\_00132 :** 

*Type* EcucBooleanParamDef

*Description* Enable/Disables core MPU test

*Description* Enable/Disables core memory interface test

*Description* Enable/Disables core interrupt test

*Description* Enable/Disables core cache test.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* CorTstCache *Parent Container* CorTstSelect

*Scope / Dependency* scope: local

*Name* CorTstInterrupt *Parent Container* CorTstSelect

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* CorTstMpu *Parent Container* CorTstSelect

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* CorTstMemoryIf *Parent Container* CorTstSelect

*Default value* false *Post-Build Variant Value* false

48 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

*Description* Multiple Configuration Set Container, defines background mode.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

+parameter

+parameter

+parameter

+parameter

<span id="page-47-1"></span>+parameter

+parameter

+parameter

*Scope / Dependency* scope: local

*Name* CorTstRegister *Parent Container* CorTstSelect

*Multiplicity* 1

*No Included Containers* 

CorTstSelect: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-47-0"></span>**10.2.4 CorTstBackgroundConfigSet**

*Configuration Parameters* 

*SWS Item* **ECUC\_CorTst\_00087 :**  *Container Name* CorTstBackgroundConfigSet

*SWS Item* **ECUC\_CorTst\_00161 :** 

*Name* CorTstBackgroundEcucPartitionRef

*SWS Item* **ECUC\_CorTst\_00127 :** 

*Type* EcucBooleanParamDef

*Description* Enable/Disables core register test

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

CorTstRegister: EcucBooleanParamDef

CorTstInterrupt: EcucBooleanParamDef

CorTstAlu: EcucBooleanParamDef

CorTstAddress: EcucBooleanParamDef

CorTstMemoryIf: EcucBooleanParamDef

CorTstMpu: EcucBooleanParamDef

CorTstCache: EcucBooleanParamDef

defaultValue = false

defaultValue = false

defaultValue = false

defaultValue = false

defaultValue = false

defaultValue = false

defaultValue = false

49 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

*Description* Maps the foreground test configuration to zero or one ECUC partitions.

*Parent Container* CorTstBackgroundConfigSet

*Type* Reference to [ EcucPartition ]

*Multiplicity* 0..1

*Post-Build Variant Value* false

*Included Containers* 

*Scope / Dependency* scope: ECU

CorTstSelect 1

referenced by CorTstEcucPartitionRef. ⌋

*SWS Item* **ECUC\_CorTst\_00088 :**  *Container Name* CorTstForegroundConfigSet

*SWS Item* **ECUC\_CorTst\_00158 :**  *Name* CorTstTestIdFgnd

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_CorTst\_00162 :** 

*Name* CorTstForegroundEcucPartitionRef *Parent Container* CorTstForegroundConfigSet

**Tags:**

*Type* Reference to [ EcucPartition ]

atp.Status=draft

*Parent Container* CorTstForegroundConfigSet

TestId).

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

the CorTst driver is mapped to.

<span id="page-48-0"></span>**10.2.5 CorTstForegroundConfigSet**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Scope / Dependency* scope: local

**Tags:**

*Container Name Multiplicity Scope / Dependency* 

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Description* Maps the background test configuration to zero or one ECUC partitions.

[SWS\_CorTst\_01008] DRAFT ⌈ The ECUC partitions referenced by CorTstBackgroundEcucPartitionRef shall be a subset of the ECUC partitions

*Description* This is the Id of this specific foreground test configuration. The value shall

be used in the call to the API CorTst\_Start(CorTst\_TestIdFgndType

The ECUC partition referenced is a subset of the ECUC partitions where

*Description* Multiple Configuration Set Container , defines foreground mode.

the CorTst driver is mapped to.

*Link time* -- *Post-build time* --

The ECUC partition referenced is a subset of the ECUC partitions where

This container specifies configuration parameters to select individual tests for foreground mode and background mode. The availability is hardware and implementation specific.

This container specifies configuration parameters to select individual tests for foreground mode and background mode. The availability is hardware and implementation specific.

50 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Description* Adds / removes the service CorTst\_GetFgndSignature() from the code.

*Post-Build Variant Value* false

*Included Containers* 

*Scope / Dependency* scope: ECU

CorTstSelect 1

*Description* -- *Configuration Parameters* 

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-49-0"></span>**10.2.6 CorTstConfigApiServices**

*SWS Item* **ECUC\_CorTst\_00092 :**  *Container Name* CorTstConfigApiServices

*SWS Item* **ECUC\_CorTst\_00094 :** 

*Parent Container* CorTstConfigApiServices

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CorTst\_00104 :**  *Name* CorTstGetCurrentStatus *Parent Container* CorTstConfigApiServices

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CorTst\_00103 :**  *Name* CorTstGetFgndSignature *Parent Container* CorTstConfigApiServices

*Type* EcucBooleanParamDef

*Name* CorTstAbortApi

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Link time* -- *Post-build time* --

*Description* Adds / removes the service CorTst\_Abort() from the code.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Adds / removes the service CorTst\_GetCurrentStatus() from the code.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

51 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* CorTstStartApi

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_CorTst\_00097 :**  *Name* CorTstGetSignature *Parent Container* CorTstConfigApiServices

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CorTst\_00096 :**  *Name* CorTstGetStateApi *Parent Container* CorTstConfigApiServices

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CorTst\_00093 :** 

*Parent Container* CorTstConfigApiServices

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_CorTst\_00098 :**  *Name* CorTstVersionInfoApi *Parent Container* CorTstConfigApiServices

*Type* EcucBooleanParamDef

*Description* Adds / removes the service CorTst\_GetSignature() from the code.

*Link time* -- *Post-build time* --

*Description* Adds / removes the service CorTst\_GetState() from the code.

*Link time* -- *Post-build time* --

*Description* Adds / removes the service CorTst\_Start() from the code.

*Link time* -- *Post-build time* --

*Description* Adds / removes the service CorTst\_GetVersionInfo() from the code.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

CorTstStartApi: EcucBooleanParamDef

CorTstAbortApi: EcucBooleanParamDef

CorTstGetStateApi: EcucBooleanParamDef

CorTstGetSignature: EcucBooleanParamDef

CorTstGetFgndSignature: EcucBooleanParamDef

CorTstGetCurrentStatus: EcucBooleanParamDef

CorTstVersionInfoApi: EcucBooleanParamDef

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

defaultValue = false

defaultValue = false

defaultValue = false

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

<span id="page-51-1"></span>specific error references.

*Type* Symbolic name reference to [ DemEventParameter ]

<span id="page-51-0"></span>**10.2.7 CorTstDemEventParameterRefs** *SWS Item* **ECUC\_CorTst\_00156 :** 

*SWS Item* **ECUC\_CorTst\_00157 :**  *Name* CORTST\_E\_CORE\_FAILURE *Parent Container* CorTstDemEventParameterRefs

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false

*Post-Build Variant* 

*Container Name* CorTstDemEventParameterRefs

defaultValue = false

defaultValue = false

defaultValue = false

defaultValue = false

error occurs. The EventId is taken from the referenced

52 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

*Description* Reference to the DemEventParameter which shall be issued when the error "CORE failure" has occured.

CorTstConfigApiServices: EcucParamConfContainerDef

53 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral*

*Value Configuration Class Pre-compile time* X All Variants

dependency: Dem

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-52-0"></span>**10.3 Published Information**

*Multiplicity Configuration* 

*No Included Containers* 

*Class* 

54 of 54 Document ID 259: AUTOSAR\_SWS\_CoreTest - AUTOSAR confidential -

<span id="page-53-0"></span>**11 Not applicable requirements**

SRS\_CoreTst\_14125, SRS\_CoreTst\_14124)

**[SWS\_CorTst\_00999]** ⌈ These requirements are not applicable to this specification. ⌋ (SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_00339, SRS\_BSW\_00344, SRS\_BSW\_00375, SRS\_BSW\_00383, SRS\_BSW\_00386, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00409, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00170, SRS\_BSW\_00171, SRS\_BSW\_00172, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00310, SRS\_BSW\_00312, SRS\_BSW\_00314, SRS\_BSW\_00318, SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00333, SRS\_BSW\_00334, SRS\_BSW\_00341, SRS\_BSW\_00346, SRS\_BSW\_00371, SRS\_BSW\_00374, SRS\_BSW\_00378, SRS\_BSW\_00379, SRS\_BSW\_00413,