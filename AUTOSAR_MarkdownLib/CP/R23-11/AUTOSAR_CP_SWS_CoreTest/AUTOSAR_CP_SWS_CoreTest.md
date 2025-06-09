1 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Document Change History**

**Document Title** Specification of Core Test

No content changes

Changed SWS\_CorTst\_00999 to

SWS\_CorTst\_NA\_00999

 Artifact inclusion based on ArtifactAnalysis corrected.

chapter

Clean up of Error Classification

 Incorporated changes to support MCALMulticoreDistribution Changed Document Status from

 Incorporated changes to support MCALMulticoreDistribution (Draft)

Final to published

Minor corrections

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2023-11-23 R23-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 259

2022-11-24 R22-11 AUTOSAR

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

Replaced Development Error Tracer

 Correction of CorTst\_Init prototype Added CorTst\_ConfigType and

Debugging support marked as

 CORTST\_E\_CORE\_FAILURE extended production error

Removed timing attribute of

formalization, including healing.

CorTst\_GetCurrentStatus prototype

requirement SWS\_CorTst\_00067

Removed chapter(s) on change

SWS\_BSWGeneral document Updated document for Extended

Alignment to official naming in other

CorTst\_ResultType

obsolete

Correction of

Editorial changes

documentation

Alignment to the new

Production Errors

Autosar documents

Minor corrections

with Default Error Tracer Removed Debugging Support

Removed Variants section

section

2 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Administration

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

Clarification of some requirements.

Removed redundant and useless

configuration and error detection. Clarification of some requirements.

Removed obsolete requirements.

Added new requirements for

Added new configuration

Improvement of static error

Removed unused types.

Typos correction.

requirements.

parameters.

detection.

Initial release

3 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

4 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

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

7 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

<span id="page-6-0"></span>**1 Introduction and functional overview**

situations of an ECU or during ECU application runtime.

asynchronous or synchronous.

(MCAL).

This specification specifies the functionality, API and configuration of the AUTOSAR Basic Software module called Core Test Driver. This specification is applicable to drivers for all kind of cores regardless if the driver is executing during power-on

The Core Test Driver provides services for configuring, starting, polling, terminating and notifying the application about Core Test results. It also provides services for returning test results in a predefined way. Furthermore it provides several tests to verify dedicated core functionality like e.g. general purpose registers or Arithmetical and Logical Unit (ALU). It is assumed that every tested core hardware functionality can be exclusively accessed for testing purposes. It is up to the user of Core Test Driver API to choose suitable test combination and a scheduled execution order to fulfill the safety requirements of the system. The behaviour of those services is

A Core Test driver accesses the microcontroller core directly without any intermediate software layers and is located in the Microcontroller Abstraction Layer

8 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

As this is a document from professionals for professionals, all other terms are

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

DEM Diagnostic Event Manager

CPU Central Processing Unit MPU Memory Protection Unit

DET Default Error Tracer

MCU Microcontroller Unit BIST Built in Self Test IRQ Interrupt Request

*Term: Description:*

*Description:*

MCAL Microcomputer Abstraction Layer

st level memory

nd level memory

Core A CPU plus closely located functional resources

'Good Case' The execution finished without reporting an error

interrupted.

A numerical representation of the result of a test execution.

Reference value used for comparison (e.g. Checksum/Signature)

selected by a CORETest driver user. It can be tested in one or several atomic sequences. It is a core internal unit which executes a unique

The caller/calling entity is located on a higher AUTOSAR or ISO

background mode) on the hardware resources that are configured

A partial test is defined as the test of one or more 'hardware resources'. (A partial test is interruptible because it is executed in

Background test Background test is called periodically by a SW-scheduler/RTOS.

to a previously computed test result value.

interrupted. It is called via user application calls.

An atomic sequence is a piece of test which shall not be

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

9 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

AUTOSAR provides a General Specification on Basic Software modules [9] (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-8-0"></span>**3 Related documentation**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

[4] Specification of BSW Scheduler AUTOSAR\_SWS\_BSW\_Scheduler.pdf

[5] ECU Configuration Specification

[6] Specification of Memory Mapping AUTOSAR\_SWS\_MemoryMapping.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

**3.3 Related specification**

required specification for Core Test.

<span id="page-8-3"></span>www.iso.org

<span id="page-8-2"></span>**3.2 Related standards and norms**

BSW General), which is also valid for Core Test.

[7] Requirement on Core Test AUTOSAR\_SRS\_CoreTest.pdf

AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

[8] AUTOSAR Basic Software Module Description Template

[10] ISO 26262:2018 (all parts) - Road vehicles - Functional Safety

AUTOSAR\_RS\_BSWModuleDescriptionTemplate.pdf

[9] General Specification of Basic Software Modules

<span id="page-8-1"></span>**3.1 Input documents** 

10 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

A Core test module implementation might be limited to be executed during powerup/start-up time where core resources are not shared among different active AUTOSAR related software tasks or hardware-entities (e.g. IRQ-controller, DMA,

-OR-

might be limited to test resources which are not shared during runtime software execution (e.g. ALU and CPU-registers). This is overall automotive system architecture dependent and cannot be covered in a MCAL Core Test SWS

There must be a managing entity or architecture available who manages tasks like 'hardware-resource-access-managing' due to the inability of a MCAL-driver to handle

This module can be used within safety related systems if the upper layer software

and the Core Test module implementation is embedded into a system safety

<span id="page-9-0"></span>**4 Constraints and assumptions**

Cache, MMU/MPU and MemoryIF)

**4.2 Applicability to car domains**

- Checksum/signature protection

**4.3 Applicability to safety related environments**

provides mechanisms to handle the Core Test API results by:

- Checking Core Test code integrity before using it

- Redundant storage of Checksum/signature - External decision execution of Core Test results

<span id="page-9-1"></span>**4.1 Limitations**

specification.

<span id="page-9-3"></span>No restrictions.

architecture concept.

<span id="page-9-2"></span>such tasks on its own.

11 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

<span id="page-10-0"></span>**5 Dependencies to other modules**

implementation and even on a silicon revision.

only. ⌋(SRS\_BSW\_00164, SRS\_CoreTst\_14105)

<span id="page-10-1"></span>working core clock domain.

**Code file structure**

<span id="page-10-2"></span>**5.1 File structure**

[SWS\_CorTst\_00002]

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

12 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

<span id="page-11-0"></span>**6 Requirements traceability**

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

13 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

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

14 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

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

SRS\_BSW\_00369 All AUTOSAR Basic Software Modules

SRS\_BSW\_00371 The passing of function pointers as API

error codes via the API

parameter is forbidden for all AUTOSAR Basic Software Modules

provide a readable module vendor

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type SWS\_CorTst\_00999

module identifier in the header file and

parameters

SRS\_BSW\_00374 All Basic Software Modules shall

identification

SRS\_BSW\_00375 Basic Software Modules shall report wake-up reasons

SRS\_BSW\_00379 All software modules shall provide a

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

15 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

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

16 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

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

SWS\_CorTst\_00016, SWS\_CorTst\_00044, SWS\_CorTst\_00118, SWS\_CorTst\_00149, SWS\_CorTst\_00161, SWS\_CorTst\_00183

SWS\_CorTst\_00999

SWS\_CorTst\_00048, SWS\_CorTst\_00050

SWS\_CorTst\_00999

SWS\_CorTst\_00999

SWS\_CorTst\_01008, SWS\_CorTst\_01010, SWS\_CorTst\_01011, SWS\_CorTst\_01012

SWS\_CorTst\_00026

17 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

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

SRS\_CoreTst\_14122 An Interface to the DET shall be Available

SRS\_CoreTst\_14124 The implementation of the Core test

(rejected)

SRS\_CoreTst\_14126 It Shall Be Possible to Cancel a Running Test

SRS\_CoreTst\_14127 The Test Shall Have the Ability to

External Entity

SRS\_CoreTst\_14128 Core Test shall Not Interfere With the Application

SRS\_CoreTst\_14130 Destructive Test Shall Restore Original State of tested Entity

result

Errors

SRS\_CoreTst\_14114 A Main Function for the Core Test Shall Be Available

Tested

(MMU/MPU) Test Shall Be Available

Select Which Component Shall Be

returns a checksum/signature as test

SRS\_CoreTst\_14121 Timing Requirements SWS\_CorTst\_00999

shall have to comply with the IEC61508

SRS\_CoreTst\_14125 Diagnostic Coverage (rejected) SWS\_CorTst\_00999

SRS\_CoreTst\_14129 Multimicrocontroller Support SWS\_CorTst\_01006,

Request a Checksum From An

SWS\_CorTst\_00055, SWS\_CorTst\_00056, SWS\_CorTst\_01005

SWS\_CorTst\_00137, SWS\_CorTst\_00139

SWS\_CorTst\_00061, SWS\_CorTst\_00064, SWS\_CorTst\_00065, SWS\_CorTst\_00122, SWS\_CorTst\_00144, SWS\_CorTst\_00159, SWS\_CorTst\_01011

SWS\_CorTst\_00077

SWS\_CorTst\_00041, SWS\_CorTst\_00179

SWS\_CorTst\_00179

SWS\_CorTst\_00045

18 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

SRS\_CoreTst\_14131 A Service shall be provided which

SRS\_CoreTst\_14134 A Foreground Core Test Shall be Available

SRS\_SPAL\_00157 All drivers and handlers of the

SRS\_CoreTst\_14133 Each Core Test interval shall have an identifier

returns a Pass/Fail Status Representation as a test result

AUTOSAR Basic Software shall implement notification mechanisms of

drivers and handlers

interface for initialization

the configured resources

interface for de-initialization

SRS\_SPAL\_12057 All driver modules shall implement an

SRS\_SPAL\_12125 All driver modules shall only initialize

SRS\_SPAL\_12163 All driver modules shall implement an

19 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

<span id="page-18-0"></span>**7 Functional specification**

⌈ Core Test shall provide a procedure to test all CPU registers. ⌋

The Core Test shall provide an Interrupt Controller and Exception detection test. Especially the detection of an interrupt itself and a branch to a valid interrupt service address shall be part of the test. It is regardless if the test is triggered by software exceptions or by a dedicated hardware unit built in silicon. ⌋(SRS\_CoreTst\_14105)

⌈ The Core Test shall provide an Arithmetic and Logical Unit (ALU) test. ⌋

⌈ The Core Test shall provide an address generation test. ⌋(SRS\_CoreTst\_14107)

⌈ The Core Test shall provide a core memory interface test. This explicitly excludes tests on memory locations themselves which are connected external to a core itself

Details of the required tests to be executed are provided in the corresponding HW

⌈ The Core Test shall provide a memory protection unit test (MPU). This is valid even

⌈The Core Test shall provide a Cache Controller Test. Especially the coherency and consistency between data or instructions located in memory outside the core and its

appropriate cache entry representation shall be tested. ⌋(SRS\_CoreTst\_14110)

if a Memory Management Unit (MMU) executes MPU functionality. ⌋

<span id="page-18-1"></span>**7.1 General Behavior**

[SWS\_CorTst\_00008]

(SRS\_CoreTst\_14104)

[SWS\_CorTst\_00009] ⌈

[SWS\_CorTst\_00010]

(SRS\_CoreTst\_14106)

[SWS\_CorTst\_00011]

[SWS\_CorTst\_00012]

[SWS\_CorTst\_00013]

(SRS\_CoreTst\_14109)

[SWS\_CorTst\_00014]

[SWS\_CorTst\_00137]

Note:

or reside internal in a core. ⌋(SRS\_CoreTst\_14108)

documentation e.g. HW safety manual.

**t**

**HRt\_ 1**

Other\_Function()

20 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Figure 3 – Backgound Test: Scheduling of Core Test (CorTst)**

**HRt\_ x**

⌈ Each Core Test Interval shall have an Identifier, which shall be incremented by

each start of a new test interval in background mode. ⌋(SRS\_CoreTst\_14133)

⌈ Core Test module shall provide test execution services in background and

Core Test states in background mode are described in Figure 2. The described

**Figure 2 - State Diagram** ⌋()

Core Test is structured in partial tests (sets of hardware resource test) which can be

CorTst\_MainFunction

()

**HRt\_ 2**

Overall Software

test

foreground mode. ⌋(SRS\_CoreTst\_14112, SRS\_CoreTst\_14114)

states are driver states in background operation mode only.

[SWS\_CorTst\_00144]

[SWS\_CorTst\_00153] ⌈

[SWS\_CorTst\_00145] ⌈

CorTst\_MainFunction

()

**HRt\_ 1**

**Hardware resource test software modules**

**Other software modules**

interrupted by a higher priority task. ⌋()

CoreTest Interval

**t**

Example of time needed to complete a higher priority task

*value*

FAILURE 0x01

21 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

API service called with wrong parameter range CORTST\_E\_PARAM\_ 0x11

*Type of error Related error code Error* 

A particular API is called in an unexpected state CORTST\_E\_STATUS\_

Each partial test is made up of atomic sequences which cannot be interrupted. The following picture shows how *CorTst\_MainFunction* is called by the scheduler, and

CorTst\_MainFunction()

accomplish one atomic test sequence

As described in the Core Test SRS, the Core Test is focused on testing the core, which includes the CPU and locally coupled units like e.g. MMU/MPU and Interrupt

Due to complexity of a core implementation, a very deep knowledge of the core structure is a prerequisite to implement a Core Test. Therefore, it is assumed that a silicon manufacturer is the right entity to implement a Core Test by using an AUTOSAR API and provides the test as a library to user or application implementer.

Furthermore, it is assumed that a Core Test implementation may rarely be given away as a plain source code module from the silicon manufacturer to avoid IP

⌈ Except faults detected inside the CPU itself (e.g.ALU, MAC, etc…), which cannot be

reliably reported by software. The errors that cannot be reliably reported by the

Dem\_SetEventStatus API shall be documented by the implementer.

how it can be interrupted between atomic pieces by higher priority tasks.

<span id="page-20-0"></span>**Background & Rationale**

interrupted (by a higher priority task) Time needed to

CorTst\_MainFunction()

Time needed to accomplish a partial test if CorTst**\_**MainFunction is not

controller.

<span id="page-20-1"></span>draining.

**7.2 Error classification**

[SWS\_CorTst\_00021]

<span id="page-20-2"></span>⌋(SRS\_CoreTst\_14117)

**[SWS\_CorTst\_00016]**⌈

**Development Errors** 

INVALID

CORTST\_E\_ALREADY\_

CORTST\_E\_PARAM\_

INITIALIZED 0x23

POINTER 0x24

API called without Core Test initialization CORTST\_E\_UNINIT 0x20

<span id="page-21-0"></span>⌋(SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_CoreTst\_14117)

*Long Description:* This error indicates that the CorTst module detected a failure in a core.

detecting an error.

errors can reliably be reported by software.

See SWS\_CorTst\_00154 and SWS\_CorTst\_00155.

foreground or background tests (see ECUC\_CorTst\_00125)

Fail PREFAILED is reported when CorTst\_Start or

Pass PREPASSED is reported when CorTst\_Start or

CorTst\_MainFunction detect a core failure.

See SWS\_CorTst\_00154, SWS\_CorTst\_00155.

CorTst\_MainFunction could complete a core test without

See SWS\_CorTst\_01001, and SWS\_CorTst\_01002.

The PREPASSED and PREFAILED detection is always active. However PREFAILED status may not be reported if the core is not in a state where

The time required to detect a failure depends on the frequency of the CorTst\_Start or CorTst\_MainFunction invocation and the number of

The time required to recover from a failure may be longer as transient hardware failures from a core should be considered as failures.

See SWS\_CorTst\_00154, SWS\_CorTst\_00155, SWS\_CorTst\_01001,

API service CorTst\_Init() called again without a CorTst\_De

API service called with a NULL pointer for CorTst\_Get

VersionInfo() and CorTst\_GetCurrentStatus()

**Runtime Errors**

<span id="page-21-1"></span>There are no runtime errors.

**Transient Faults**

**Production Errors** 

**Extended Production Errors**

*Error Name:* CORTST\_E\_CORE\_FAILURE *Short Description:* Core failure during tests

**7.2.5.1 CORTST\_E\_CORE\_FAILURE**

<span id="page-21-3"></span>There are no production errors.

[SWS\_CorTst\_01000]⌈

*Detection Criteria:*

*Secondary Parameters:*

*Monitor Frequency* Continuous

*Time Required:*

<span id="page-21-2"></span>There are no transient faults.

Init() inbetween

22 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

23 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

and SWS\_CorTst\_01002.

<span id="page-22-0"></span>SRS\_BSW\_00466, SRS\_BSW\_00469)

achievements of a Core Test implementation. ⌋()

status before returning to calling service. ⌋(SRS\_CoreTst\_14130)

**7.3 General Requirements**

[SWS\_CorTst\_00023]

[SWS\_CorTst\_00024]

[SWS\_CorTst\_00026]

⌋( SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00385, SRS\_BSW\_00386,

⌈ Due to the fact that Core Test is a MCAL driver module with no knowledge about the hardware/software system architecture, the tested entities and resources (e.g.

⌈ The Core Test implementer shall give an indication on the fault coverage

⌈ The Core Test shall be nondestructive to the tested entity. If Core Test modifies an entity setup, values, settings or selections on its own, it has to restore previous entity

ALU] shall be exclusively available prior start of test execution during runtime. ⌋()

24 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

<span id="page-23-0"></span>**8 API specification**

<span id="page-23-1"></span>**8.1 Imported types** 

**[SWS\_CorTst\_00027]**⌈

<span id="page-23-2"></span>⌋(SRS\_BSW\_00304)

**8.2 Type definitions**

<span id="page-23-3"></span>**[SWS\_CorTst\_01003]**⌈

*Elements*

*Kind* Structure

*Available via* CorTst.h

**CorTst\_CsumSignatureType**

*Basetype Variation*

uint16 --

uint32 --

*Name* CorTst\_CsumSignatureType

<span id="page-23-4"></span>⌋(SRS\_BSW\_00414)

**[SWS\_CorTst\_00037]**⌈

*Kind* Type

*Derived from*

**CorTst\_ConfigType**

*Name* CorTst\_ConfigType

Dem

Std

This chapter lists all types included from other BSW modules.

*Module Header File Imported Type*

implementation specific

*Description* Configuration data structure of the CorTst module.

Rte\_Dem\_Type.h Dem\_EventIdType

Std\_Types.h Std\_ReturnType

Rte\_Dem\_Type.h Dem\_EventStatusType

Std\_Types.h Std\_VersionInfoType

*Type* --

*Comment* --

25 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

*Comment* value of CorTstTestIntervalId, which is incremented by each start of a test

*Range* 16..32 bit -- Size depends on target platform.

API to the caller of the API.

**CorTst\_CsumSignatureBgndType**

*Name* CorTst\_CsumSignatureBgndType

implementation specifc

*Type* uint8, uint16, uint 32

0..<CorTstTestIntervalId EndValue>

test interval.

0..<CorTstTestIntervalId EndValue>

*Type* uint8, uint16, uint32

interval.

*Type* CorTst\_ResultType

*Type* uint8, uint16, uint32

*Description* Type for test signature in background mode

*Comment* Implementation specific type

*Available* 

*Elements*

*Available* 

*Elements*

*via* CorTst.h

<span id="page-24-1"></span>⌋(SRS\_CoreTst\_14116)

**[SWS\_CorTst\_00038]**⌈

*Kind* Structure

**CorTst\_ErrOkType**

returnvalue

*Name* CorTst\_ErrOkType

*via* CorTst.h

<span id="page-24-0"></span>⌋(SRS\_BSW\_00331)

**[SWS\_CorTst\_00176]**⌈

*Kind* Structure

*Description* This is the type of the Core Test return value if a checksum/signature is returned from

*Comment* value of CorTstTestIntervalId, which is incremented by each start of a

CORTST\_E\_NOT\_OK The Core Test detected at least one single test errors. CORTST\_E\_OKAY The Core test passed without errors. CORTST\_E\_NOT\_TESTED There is no Core Test result available

*Description* This is the type of the Core Test test return if a status is retuned from API to the caller

CORTST\_E\_NOT\_OK 0x00 The Core Test detected at least one single test errors.

TESTED 0x02 There is no Core Test result available (default)

CORTST\_E\_OKAY 0x01 The Core test passed without errors.

*Description* This is the type of the Core Test test return if a status is retuned from API to the caller

26 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

CORTST\_ABORT 0x00 The Core Test has been cancelled by API Cor Tst\_Abort().

CORTST\_INIT 0x01 The Core Test is initialized and can be started.

*Comment*

of the API.

**CorTst\_ResultType**

CORTST\_E\_NOT\_

of the API.

**CorTst\_StateType** 

*Name* CorTst\_StateType

*Name* CorTst\_ResultType

*Available* 

*via* CorTst.h

⌋(SRS\_BSW\_00331)

[SWS\_CorTst\_00138]

<span id="page-25-0"></span>**[SWS\_CorTst\_01005]**⌈

*Kind* Enumeration

*Range*

*Available* 

*Range*

*via* CorTst.h

<span id="page-25-1"></span>⌋(SRS\_CoreTst\_14131)

**[SWS\_CorTst\_00039]**⌈

*Kind* Enumeration

(default)

⌈ For the type CorTst\_ErrOkType, the enumeration value

CORTST\_E\_NOT\_TESTED shall be the default value after a reset. CorTstTestIntervalId shall have value zero per default. ⌋()

27 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

CORTST\_UNINIT 0x02 The Core Test can be initialized.

BGND 0x03 The Core Test is currently executed

CORTST\_RUNNING\_

**CorTst\_TestIdFgndType** 

*Basetype Variation*

*Range* 8..32 bit -- Size depends on target platform.

This is the type of the parameter (Id) used for a specific foreground test configuration to run. (The Id shall be used in the call to the API CorTst\_Start(CorTst\_TestIdFgnd

uint16 --

uint32 --

uint8 --

Type TestId)).

*Name* CorTst\_TestIdFgndType

*Available* 

*via* CorTst.h

<span id="page-26-0"></span>⌋(SRS\_BSW\_00331)

**[SWS\_CorTst\_00160]**⌈

*Kind* Type

*Derived from*

*Description*

*Available* 

*via* CorTst.h

⌋(SRS\_CoreTst\_14113)

*Description* This is a status value returned by the API CorTst\_GetState().

28 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

⌈ The function CorTst\_Init shall only initialize the configured resources and shall

not touch resources that are not configured in the configuration file. ⌋

<span id="page-27-0"></span>**8.3 Function definitions**

*Service Name* CorTst\_Init

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* CorTst.h

[SWS\_CorTst\_01004]

be set NULL\_PTR value.

[SWS\_CorTst\_00041]

[SWS\_CorTst\_00179]

(SRS\_SPAL\_12057, SRS\_SPAL\_12125)

SRS\_BSW\_00414)

)

**CorTst\_Init**

**[SWS\_CorTst\_00040]**⌈

*Syntax*

<span id="page-27-1"></span>This is a list of functions provided for calling services and upper layer modules.

const CorTst\_ConfigType\* ConfigPtr

void CorTst\_Init (

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

*Description* Service for initialization and change of state of the Core Test

⌋(SRS\_BSW\_00101, SRS\_BSW\_00406, SRS\_BSW\_00358, SRS\_BSW\_00414)

⌈ The configuration pointer ConfigPtr shall always have NULL\_PTR value. ⌋(

Note: The configuration pointer ConfigPtr is currently not used and shall therefore

⌈ The function CorTst\_Init shall initialize all CorTst relevant data structures, global variables, registers and special test hardware (if existing) with appropriate values

used for core test. ⌋(SRS\_BSW\_00101, SRS\_SPAL\_12057)

29 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

*Description* Service to change from CORTST\_ABORT or CORTST\_INIT to CORTST\_

⌈ Execution state will be changed to CORTST\_INIT if the driver is called while in

unchanged, the API call CorTst\_Init() is ignored. ⌋()

⌈ If CorTst\_Init is called again while not in state CORTST\_UNINIT a development error CORTST\_E\_ALREADY\_INITIALIZED is reported. Execution state remains

⌈The function CorTst\_Init shall be called first before calling any other CoreTest functions except the functions CorTst\_GetState and CorTst\_GetVersionInfo.

If this sequence is not respected, the error code CORTST\_E\_UNINIT shall be

reported to the Default Error Tracer (if development error detection is

void CorTst\_DeInit (

void

UNINIT state

⌋(SRS\_BSW\_00336, SRS\_SPAL\_12163)

)

[SWS\_CorTst\_00042]

state CORTST\_UNINIT. ⌋()

[SWS\_CorTst\_00178]

[SWS\_CorTst\_00044]

<span id="page-28-0"></span>enabled). ⌋(SRS\_BSW\_00406)

**CorTst\_DeInit**

*Service Name* CorTst\_DeInit

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**[SWS\_CorTst\_00045]**⌈

*Service ID [hex]* 0x01

*Parameters (in)* None

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* CorTst.h

[SWS\_CorTst\_00046]

*Parameters* 

30 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

*Description* Service to change from CORTST\_INIT to CORTST\_ABORT state

⌈ The function API CorTst\_DeInit shall initialize all data structures, global variables, registers and special test hardware (if existing) with the default values after running the startup software (variable/structures) or power-on (HW-default). ⌋

⌈ If in state CORTST\_INIT: The state shall be changed from CORTST\_INIT to

⌈ If in state CORTST\_ABORT: The state shall be changed from CORTST\_ABORT to

CORTST\_RUNNING\_BGND, the function CortTst\_DeInit shall report the error value

⌈ If the DET is enabled and the status of the CORE Test module is

void CorTst\_Abort (

void

)

<span id="page-29-0"></span>CORTST\_E\_STATUS\_FAILURE to the DET, and then immediately return. ⌋()

(SRS\_BSW\_00336)

[SWS\_CorTst\_00047]

[SWS\_CorTst\_00136]

[SWS\_CorTst\_00149]

CORTST\_UNINIT state. ⌋()

CORTST\_UNINIT state. ⌋()

**CorTst\_Abort**

*Service Name* CorTst\_Abort

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**[SWS\_CorTst\_00048]**⌈

*Service ID [hex]* 0x02

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* CorTst.h

⌋(SRS\_CoreTst\_14126)

[SWS\_CorTst\_00049]

31 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

⌈ If the current state is CORTST\_INIT the state shall be changed from CORTST\_INIT

⌈ If the current state is CORTST\_RUNNING\_BGND the state shall be changed from

⌈ When the CorTst\_Abort function is called, CorTst\_MainFunction shall finish the current atomic sequence it is executing plus shall provide already finished atomic test sequence results, before changing from CORTST\_RUNNING\_BGND to

⌈ After a call to CorTst\_Abort, CorTst\_MainFunction shall not begin testing again when called by the scheduler before a complete re-initialization of the Core test

⌈ A call to CorTst\_Abort while already being in state CORTST\_ABORT does not

module takes place by calling CorTst\_DeInit and CorTst\_Init again. ⌋()

<span id="page-30-0"></span>CorTst\_GetCurrentStatus to return CORTST\_E\_NOT\_TESTED. ⌋()

CorTst\_StateType CorTst\_GetState (

CORTST\_RUNNING\_BGND to CORTST\_ABORT state. ⌋()

CORTST\_ABORT state. ⌋(SRS\_CoreTst\_14126)

⌈ A call to CorTst\_Abort shall set the result of function

to CORTST\_ABORT state. ⌋()

[SWS\_CorTst\_00105]

[SWS\_CorTst\_00050]

[SWS\_CorTst\_00051]

[SWS\_CorTst\_00052]

change the state. ⌋()

[SWS\_CorTst\_00152]

**CorTstGetState**

*Service Name* CorTst\_GetState

)

void

**[SWS\_CorTst\_00053]**⌈

*Service ID [hex]* 0x03

*Parameters (in)* None

*(inout)* None

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

32 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

*Description* Service for Core Test to get indicator of the last executed Core Test result

⌈ The function CorTst\_GetCurrentStatus shall return the result of the last

completed Core Test run plus it shall return the Test Interval Id of the last

*Parameters (out)* None

*Available via* CorTst.h

⌋(SRS\_CoreTst\_14118)

[SWS\_CorTst\_00054]

**[SWS\_CorTst\_00055]**⌈

*Service ID [hex]* 0x04

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* CorTst.h

background test. ⌋(SRS\_CoreTst\_14131)

⌋(SRS\_CoreTst\_14131)

[SWS\_CorTst\_00056]

[SWS\_CorTst\_00120]

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

Test.

<span id="page-31-0"></span>execution state. ⌋(SRS\_CoreTst\_14118)

**CorTst\_GetCurrentStatus**

*Service Name* CorTst\_GetCurrentStatus

)

*Parameters (out)* ErrOk See type definition

*Return value* CorTst\_StateType See type definition

*Description* Service for Core Test to immediately return status on currently executed Core

⌈ The function CorTst\_GetState shall return the current Core Test execution state regardless which state is currently executed. It is allowed to call this function in any

> void CorTst\_GetCurrentStatus ( CorTst\_ErrOkType\* ErrOk

33 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

⌈ The function CorTst\_GetCurrentStatus shall return

**CorTstGetSignature**

*Service Name* CorTst\_GetSignature

)

void

⌋(SRS\_CoreTst\_14115, SRS\_CoreTst\_14116)

background mode. ⌋(SRS\_CoreTst\_14116)

provide a first valid signature representation. ⌋()

<span id="page-32-1"></span>**CorTst\_GetFgndSignature**

*Service Name* CorTst\_GetFgndSignature

**[SWS\_CorTst\_00057]**⌈

*Service ID [hex]* 0x05

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Available via* CorTst.h

[SWS\_CorTst\_00058]

[SWS\_CorTst\_00121]

**[SWS\_CorTst\_00060]**⌈

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

<span id="page-32-0"></span>CORTST\_E\_NOT\_TESTED per default if no result is available. ⌋()

CorTst\_CsumSignatureBgndType CorTst\_GetSignature (

*Return value* CorTst\_CsumSignatureBgndType Implementation specific

*Description* Service to get signature of the last executed Core Test in background mode.

⌈ The function CorTst\_GetSignature shall return currently pending Core Test

⌈ The function CorTst\_GetSignature shall return value zero per default as signature until a first initial Core Test run has successfully been executed which will

result signature and Core Test Interval Id of the last completed test run in

CorTst\_CsumSignatureType CorTst\_GetFgndSignature (

*Return value* CorTst\_CsumSignatureType Implementation specific

*Description* Service to get signature of the last executed Core Test in foreground mode.

⌈ The function CorTst\_GetFgndSignature shall return Core Test result signature

type as Core Test result of the last completed test run in foreground mode. ⌋

⌈ The function CorTst\_GetFgndSignature shall return value zero per default as signature until a first initial Core Test run has successfully been executed which will

34 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

Std\_ReturnType CorTst\_Start ( CorTst\_TestIdFgndType TestId

*Syntax*

void

⌋(SRS\_CoreTst\_14115, SRS\_CoreTst\_14116)

provide first valid signature representation. ⌋()

)

*Service ID [hex]* 0x06

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Available via* CorTst.h

[SWS\_CorTst\_00061]

(SRS\_CoreTst\_14116)

[SWS\_CorTst\_00122]

<span id="page-33-0"></span>**CorTst\_Start**

*Service Name* CorTst\_Start

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

**[SWS\_CorTst\_00064]**⌈

*Service ID [hex]* 0x07

*Syntax*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

35 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

*Parameters (in)* TestId Id of the foreground test configuration to be executed.

⌈ The function CorTst\_Start is only applicable for Foreground mode Core Test

⌈ If the execution state is CORTST\_RUNNING\_BGND while this function API is called,

the function shall return without any action and the return value shall be E\_OK. ⌋()

⌈ In case an error occurs during test, the CorTst\_Start function shall report the extended production error CORTST\_E\_CORE\_FAILURE (see ECUC\_CorTst\_00157) as DEM\_EVENT\_STATUS\_PREFAILED to the DEM if the core can still report errors reliably by software. ⌋ (SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00409,

⌈In case no errors occured during test, the CorTst\_Start function shall report the extended production error CORTST\_E\_CORE\_FAILURE (see ECUC\_CorTst\_00157)

as DEM\_EVENT\_STATUS\_PREPASSED to the DEM.⌋ (SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00409, SRS\_BSW\_00466, SRS\_BSW\_00469)

⌈ If development error detection is enabled and the parameter TestId is out of the range, the DET error value CORTST\_E\_PARAM\_INVALID shall be raised and the

function shall return without any action with return value E\_NOT\_OK. ⌋

E\_NOT\_OK: Foreground test not accepted

*Return value* Std\_ReturnType E\_OK: Foreground test processed

⌋(SRS\_BSW\_00357, SRS\_CoreTst\_14112, SRS\_CoreTst\_14113)

*Description* Service for executing foreground Core Test.

*Parameters (inout)* None

*Parameters (out)* None

*Available via* CorTst.h

[SWS\_CorTst\_00065]

[SWS\_CorTst\_00109]

[SWS\_CorTst\_00154]

[SWS\_CorTst\_01001]

[SWS\_CorTst\_00161]

(SRS\_BSW\_00323)

SRS\_BSW\_00466, SRS\_BSW\_00469)

operation. ⌋()

36 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**CorTst\_GetVersionInfo**

*Service Name* CorTst\_GetVersionInfo

)

void CorTst\_GetVersionInfo (

*Description* Service returns the version information of this module.

before returning without any further action. ⌋(SRS\_BSW\_00407)

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

⌋(SRS\_BSW\_00004, SRS\_BSW\_00407, SRS\_BSW\_00003, SRS\_BSW\_00411)

If the function CorTst\_GetVersionInfo is called with a NULL pointer as parameter, it shall return immediately without any further action. If DET is enabled, this function shall report the error value CORTST\_E\_PARAM\_POINTER to the DET module,

Since Core Test module is a MCAL driver module, it does not provide any call-back

<span id="page-35-3"></span>For details refer to the chapter 8.5 "Scheduled functions" in *SWS\_BSWGeneral*

<span id="page-35-0"></span>**[SWS\_CorTst\_00112]**⌈

*Service ID [hex]* 0x08

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* CorTst.h

[SWS\_CorTst\_00118] ⌈

<span id="page-35-1"></span>**8.4 Call-back notifications**

<span id="page-35-2"></span>functions for lower layered modules.

**CorTst\_MainFunction**

*Service Name* CorTst\_MainFunction

**8.5 Scheduled functions**

**[SWS\_CorTst\_00067]**⌈

*Sync/Async* Synchronous

*Reentrancy* Reentrant

37 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

*Syntax*

void CorTst\_MainFunction (

⌋(SRS\_BSW\_00433, SRS\_CoreTst\_14112, SRS\_CoreTst\_14114)

*Description* Cyclically called by scheduler to perform processing of Core Test.

⌈ The function CorTst\_MainFunction shall set state to CORTST\_INIT, if all work

⌈ The function CorTst\_MainFunction shall set state to CORTST\_INIT, if no work

⌈ CorTst\_MainFunction shall test all selected core hardware entities as

CORTST\_E\_OKAY or CORTST\_E\_NOT\_OK after each complete test cycle - which may consist itself of many different atomic test cycles - depending on the result of Core

⌈ CORTST\_E\_OKAY shall be set as status from CorTst\_MainFunction processing only in the case that every selected atomic part of CorTst\_MainFunction has been successfully executed without any kind of errors. In all other cases CORTST\_E\_NOT\_OK is returned as current status. Status can be checked by calling

⌈ The function CorTst\_MainFunction shall set Core Test result status to

⌈ If the CoreTest module is in the state CORTST\_INIT, a call to the API

CorTst\_MainFunction shall change the state of the module to

void

within a Core Test interval has been finished. ⌋()

within a Core Test needs to be done. ⌋()

configured in ECUC\_CorTst\_00087. ⌋()

CorTst\_GetCurrentStatus. ⌋()

)

*Available via* SchM\_CorTst.h

*Service ID [hex]* 0x0b

[SWS\_CorTst\_00068]

[SWS\_CorTst\_00069]

[SWS\_CorTst\_00070]

[SWS\_CorTst\_00071]

[SWS\_CorTst\_00072]

[SWS\_CorTst\_00073]

[SWS\_CorTst\_00074]

Test. ⌋()

CORTST\_RUNNING\_BGND. ⌋()

38 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

Called by SW-Cs or BSW modules to report monitor status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/DemConfigSet/Dem EventParameter/DemEventReportingType} == STANDARD\_REPORTING)

⌈ CorTst\_MainFunction shall set CORTST\_E\_NOT\_OK status after first detected error in a sequence of atomic parts of Core Test module. Status can be checked by

⌈ The function CorTst\_MainFunction shall increment Test Interval Id before start of a new test interval. The first test interval shall always have the Test Interval Id = "0"

CorTstTestIntervalIdEndValue Test Interval Id shall start again with value "0" (=zero) for the next test interval. The value shall be provided as part of the return values of CorTst\_GetSignature and CorTst\_GetCurrentStatus in

⌈ In case an error occurs during test, the CorTest\_MainFunction function shall

ECUC\_CorTst\_00157) as DEM\_EVENT\_STATUS\_PREFAILED to the DEM if the core can still report errors reliably by software. ⌋ (SRS\_BSW\_00339, SRS\_BSW\_00422,

⌈In case a core test is completed during a CorTst\_MainFunction invocation and no errors occured during this test, the CorTst\_MainFunction function shall report the extended production error CORTST\_E\_CORE\_FAILURE (see ECUC\_CorTst\_00157) as DEM\_EVENT\_STATUS\_PREPASSED to the DEM.⌋ (SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00409, SRS\_BSW\_00466,

<span id="page-37-1"></span>This chapter lists all functions the Core Test module requires from other modules.

This chapter lists all functions the Core Test module requires to fulfill its task.

report the extended production error CORTST\_E\_CORE\_FAILURE (see

calling CorTst\_GetCurrentStatus. ⌋()

background mode. ⌋(SRS\_CoreTst\_14133)

(=zero). If Test Interval Id becomes greater than or equal to

SRS\_BSW\_00409, SRS\_BSW\_00466, SRS\_BSW\_00469)

[SWS\_CorTst\_00139]

[SWS\_CorTst\_00155]

[SWS\_CorTst\_01002]

<span id="page-37-0"></span>SRS\_BSW\_00469)

**8.6 Expected Interfaces**

**[SWS\_CorTst\_00177]**⌈

*API Function*

Dem\_Set-

EventStatus Dem.h

⌋(SRS\_BSW\_00339)

**Mandatory Interfaces**

*Header* 

*File Description*

39 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

*Description* The function CorTst\_TestCompletedNotification shall be called every time when a

complete test cycle has been executed.

⌋(SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_CoreTst\_14119)

<span id="page-38-0"></span>This chapter lists all functions the Core Test module requires to fulfill an optional

In this chapter, all interfaces are listed where the target function could be configured.

void CorTst\_TestCompletedNotification ( CorTst\_ErrOkType ResultOfLastCorTstRun

finished with no errors

with errors.

CORTST\_E\_OKAY Last Core Test execution successfully

CORTST\_E\_NOT\_OK Last Core Test execution finished

Det\_ReportError Det.h Service to report development errors.

**Optional Interfaces**

**Configurable interfaces**

*API Function Header File Description*

The target function is usually a callback function.

**8.6.3.1 CorTst Test Completed Notification**

*Service Name* CorTst\_TestCompletedNotification

)

<span id="page-38-1"></span>⌋(SRS\_BSW\_00369, SRS\_BSW\_00338, SRS\_BSW\_00350)

functionality.

**[SWS\_CorTst\_00183]**⌈

**[SWS\_CorTst\_00076]**⌈

*Service ID [hex]* 0x0c

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Parameters (in)* ResultOfLastCor

TstRun

*Syntax*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* CorTst.h

[SWS\_CorTst\_00077]

40 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

⌈ The Core Test module shall call the callback notification

compile time configurable by the configuration parameter

CorTstNotificationSupported. ⌋()

[SWS\_CorTst\_00140]

background mode. ⌋(SRS\_CoreTst\_14119, SRS\_SPAL\_00157)

CorTst\_TestCompletedNotification every time when it has executed a complete Core Test cycle based on a combination of atomic parts of Core Test in

⌈ The call of function CorTst\_TestCompletedNotification shall be pre

> «Module» CorTst::CorTst

41 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Figure 4 – Core Test Init**

CorTst\_Init(ConfigPtr)

CorTst\_Init

Description: CorTst\_Init() gives service for Core Test initialization.

<span id="page-40-0"></span>**9 Sequence diagrams**

Generic Elements::CorTst User

<span id="page-40-1"></span>**9.1 Initialization**

comments:

**sd CorTst\_Init()**

> «Module» CorTst::CorTst

42 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Figure 5 – Core Test De-initialization**

CorTst\_DeInit()

CorTst\_DeInit

Description: CorTst\_DeInit() gives service for CorTest De-initialization.

<span id="page-41-0"></span>**9.2 Deinitialization**

Generic Elements::CoreTst User

**sd CorTst\_DeInit()**

comments:

BSW scheduler

43 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Figure 6 – Result Calculation within Core Test Driver**

<span id="page-42-1"></span><span id="page-42-0"></span>**9.3 Background Test**

**sd CorTst\_Main\_GetTestResultBackgnd**

Generic Elements::CorTst User

**loop(background test)** 

**Test Result Calculation within Core Test Module**

CorTst\_Init()

CorTst\_Init

CorTst\_TestCompletedNotification() CorTst\_TestCompletedNotification

CorTst\_GetCurrentStatus(CorTst\_ErrOkType)

CorTst\_GetCurrentStatus

«Module» CorTst::CorTst

State: CORTST\_UNINIT

State: CORTST\_INIT

State: CORTST\_RUNNING

CorTst\_MainFunction() [running]

CorTst\_MainFunction [running]

State:CORTST\_INIT

BSW scheduler

44 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Figure 7 – Result Calculation on Calling Entity**

**Core Test Signature provided to Calling Entity**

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

<span id="page-43-0"></span>**sd CorTst\_Main\_GetTestSignature** Generic Elements::CorTst User

**loop(background test)** 

45 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

<span id="page-44-0"></span>**10 Configuration specification**

**10.1 How to read this chapter**

not supported by the implementation. ⌋

<span id="page-44-1"></span>containers.

SWS\_BSWGeneral

[SWS\_CorTst\_01006]

In general, this chapter defines configuration parameters and their clustering into

For details refer to the chapter 10.1 "Introduction to configuration specification" in

⌈The Core Test module shall reject configurations with partition mappings which are

46 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

<span id="page-45-0"></span>**10.2 Containers and configuration parameters**

<span id="page-45-1"></span>**SWS Item** [ECUC\_CorTst\_00125]

**Description** Configuration of the CorTst module.

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-PRE-COMPILE

0..\* Multiple Configuration Set Container, defines background mode.

extended by vendor-specific error references.

1..\* Multiple Configuration Set Container , defines foreground mode.

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the

referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be

API specification.

**Included Containers**

**Container** 

CorTstConfig-

CorTstDem-Event-

CorTst-Foreground-ConfigSet

ParameterRefs

ApiServices <sup>1</sup> --

CorTstGeneral 1 --

0..1

CorTst-Background-ConfigSet

**CorTst**

**Module Name** CorTst

**Post-Build Variant Support** false

**Name Multiplicity Scope / Dependency**

The following chapters summarize all configuration parameters. The detailed meanings of the parameters describe Chapter Functional specification and Chapter

> EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> > +destination

+destination

+destination

CorTstSelect: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

CorTstBackgroundEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CorTstEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

CorTstTestIdFgnd: EcucIntegerParamDef lowerMultiplicity = 1 upperMultiplicity = 1 min = 0 max = 4294967295

CORTST\_E\_CORE\_FAILURE: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

CorTstForegroundEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

requiresSymbolicNameValue = true

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

47 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

CorTst: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1 +container

+container

CorTstGeneral: EcucParamConfContainerDef

+container +reference

CorTstBackgroundConfigSet: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

CorTstForegroundConfigSet: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

+subContainer

+reference

+reference

+reference

+parameter

+parameter

CorTstDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

**CorTstGeneral**

**Parent Container** CorTst

**SWS Item** [ECUC\_CorTst\_00082]

**Parameter Name** CorTstDevErrorDetect

**Parent Container** CorTstGeneral

**Description** --

**Configuration Parameters**

+container

DemEventId: EcucIntegerParamDef max = 65535 min = 1

symbolicNameValue = true

<span id="page-46-0"></span>**SWS Item** [ECUC\_CorTst\_00081]

**Container Name** CorTstGeneral

CorTstConfigApiServices: EcucParamConfContainerDef

Switches the development error detection and notification on or off.

true: detection and notification is enabled.

false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** This parameter holds the number of test configurations available for the foreground tests as defined in this configuration.

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

48 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Description** Switch to indicate that the notification is supported.

**Description**

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CorTst\_00159]

**Parameter Name** CorTstFgndTestNumber

**Type** EcucIntegerParamDef

**Range** 1 .. 4294967295

**Parent Container** CorTstGeneral

**Multiplicity** 1

**Default value** --

**Value** false

**Dependency** scope: local

**SWS Item** [ECUC\_CorTst\_00083]

**Parent Container** CorTstGeneral

**Parameter Name** CorTstNotificationSupported

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Scope /** 

**Value Configuration Class**

**Type** EcucBooleanParamDef

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

Switch for enabling test result comparison within the Core test driver. In this mode a core test result OK or NOTOK shall not be calculated from the core test driver. Within core test driver no comparison against the reference value is

**Link time** --

**Post-build time** --

49 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Multiplicity** 1

**Default value** true

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CorTst\_00086]

**Parameter Name** CorTstTestResultMode

**Parent Container** CorTstGeneral

**Description**

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item** [ECUC\_CorTst\_00143]

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Parent Container** CorTstGeneral

**Parameter Name** CorTstTestIntervalIdEndValue

**Description** Defines the end value of the Test Interval Id.

**Value Configuration Class**

**Type** EcucBooleanParamDef

50 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Maps the core test to zero or multiple ECUC partitions to make the modules API available in this partition.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

processed.

**SWS Item** [ECUC\_CorTst\_00160]

**Parameter Name** CorTstEcucPartitionRef

**Type** Reference to EcucPartition

**Parent Container** CorTstGeneral

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false

**Variant Value** false

**Dependency** scope: local

**Multiplicity** 0..\*

**Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**No Included Containers**

[SWS\_CorTst\_01007]

**Multiplicity** 

**Class**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

> EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

51 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

This container specifies configuration parameters to select individual tests for foreground mode and background mode. The availability is hardware and

⌈The module will operate as an independent instance in each of the partitions, means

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

min = 0

min = 1

the called API will only target the partition it is called in.⌋

+parameter

+parameter

+parameter

+parameter

+reference

**Container** CorTstBackgroundConfigSet, CorTstForegroundConfigSet

implementation specific.

**SWS Item** [ECUC\_CorTst\_00130]

**Description** Enable/Disables core address test.

**Parameter Name** CorTstAddress

**Parent Container** CorTstSelect

**CorTstSelect**

<span id="page-50-0"></span>**SWS Item** [ECUC\_CorTst\_00089]

**Name** CorTstSelect

**Configuration Parameters**

**Container** 

**Description**

**Parent** 

+parameter

CorTstGeneral: EcucParamConfContainerDef

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** --

**Post-build time** --

52 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CorTstAlu

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CorTstCache

**Parent Container** CorTstSelect

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item** [ECUC\_CorTst\_00133]

**Type** EcucBooleanParamDef

**Description** Enable/Disables core cache test.

**Value Configuration Class**

**Parent Container** CorTstSelect

**SWS Item** [ECUC\_CorTst\_00129]

**Type** EcucBooleanParamDef

**Description** Enable/Disables core ALU test.

**Value Configuration Class**

**Type** EcucBooleanParamDef

53 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Post-build time** --

**Post-build time** --

**Post-build time** --

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Scope / Dependency** scope: local

**Parameter Name** CorTstInterrupt

**Parent Container** CorTstSelect

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CorTst\_00131]

**Type** EcucBooleanParamDef

**Description** Enable/Disables core memory interface test

**Parameter Name** CorTstMemoryIf

**Parent Container** CorTstSelect

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CorTstMpu

**Parent Container** CorTstSelect

**SWS Item** [ECUC\_CorTst\_00132]

**Value Configuration Class**

**Value Configuration Class**

**SWS Item** [ECUC\_CorTst\_00128]

**Type** EcucBooleanParamDef

**Description** Enable/Disables core interrupt test

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** X VARIANT-LINK-TIME

**Link time** X VARIANT-LINK-TIME

**Post-build time** --

54 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Post-build time** --

**Description** Enable/Disables core MPU test

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CorTstRegister

**Parent Container** CorTstSelect

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**SWS Item** [ECUC\_CorTst\_00127]

**Type** EcucBooleanParamDef

**Description** Enable/Disables core register test

**Value Configuration Class**

CorTstRegister: EcucBooleanParamDef

CorTstInterrupt: EcucBooleanParamDef

CorTstAlu: EcucBooleanParamDef

CorTstAddress: EcucBooleanParamDef

CorTstMemoryIf: EcucBooleanParamDef

CorTstMpu: EcucBooleanParamDef

CorTstCache: EcucBooleanParamDef

Maps the background test configuration to zero or one ECUC partitions. The ECUC partition referenced is a subset of the ECUC partitions where the CorTst

defaultValue = false

defaultValue = false

defaultValue = false

defaultValue = false

defaultValue = false

+parameter

+parameter

+parameter

+parameter

+parameter

**Description** Multiple Configuration Set Container, defines background mode.

**CorTstBackgroundConfigSet**

<span id="page-54-0"></span>**SWS Item** [ECUC\_CorTst\_00087]

**SWS Item** [ECUC\_CorTst\_00161]

**Parameter Name** CorTstBackgroundEcucPartitionRef

driver is mapped to.

**Parent Container** CorTstBackgroundConfigSet

**Type** Reference to EcucPartition

**Parent Container** CorTst

**Configuration Parameters**

**Multiplicity** 0..1

**Variant Value** false

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Container Name** CorTstBackgroundConfigSet

+parameter

+parameter

defaultValue = false

defaultValue = false

55 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Link time** --

**Pre-compile time** X All Variants

CorTstSelect: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

This container specifies configuration parameters to select individual tests for foreground mode and background mode. The availability is

hardware and implementation specific.

⌈The ECUC partitions referenced by CorTstBackgroundEcucPartitionRef shall be a

CorTstBackgroundEcucPartitionRef shall have a multiplicity of one and reference one

subset of the ECUC partitions referenced by CorTstEcucPartitionRef. ⌋

⌈If CorTstEcucPartitionRef references one or more ECUC partitions,

**Description** Multiple Configuration Set Container , defines foreground mode.

**CorTstForegroundConfigSet**

56 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Description** This is the Id of this specific foreground test configuration. The value shall be

used in the call to the API CorTst\_Start(CorTst\_TestIdFgndType TestId).

**Class Post-build time** --

**Name Multiplicity Scope / Dependency**

**Scope /** 

**Container** 

Select <sup>1</sup>

[SWS\_CorTst\_01008]

[SWS\_CorTst\_01010]

of these ECUC partitions as well⌋

**Parent Container** CorTst

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Post-Build Variant** false

<span id="page-55-0"></span>**SWS Item** [ECUC\_CorTst\_00088]

**SWS Item** [ECUC\_CorTst\_00158]

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Parent Container** CorTstForegroundConfigSet

**Parameter Name** CorTstTestIdFgnd

**Container Name** CorTstForegroundConfigSet

CorTst-

**Dependency** scope: ECU

**Included Containers**

57 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

CorTstForegroundEcucPartitionRef shall have a multiplicity of one and reference one

hardware and implementation specific.

⌈The ECUC partitions referenced by CorTstForegroundEcucPartitionRef shall be a

subset of the ECUC partitions referenced by CorTstEcucPartitionRef. ⌋

⌈If CorTstEcucPartitionRef references one or more ECUC partitions,

**Pre-compile time** X All Variants

Maps the foreground test configuration to zero or one ECUC partitions. The ECUC partition referenced is a subset of the ECUC partitions where the CorTst

This container specifies configuration parameters to select individual tests for foreground mode and background mode. The availability is

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Value**

**Value** 

**Class**

**Scope /** 

**Description**

**Post-Build** 

**Configuration** 

**Included Containers**

**Value** 

**Class**

**Scope /** 

**Container** 

Select <sup>1</sup>

[SWS\_CorTst\_01011]

[SWS\_CorTst\_01012]

of these ECUC partitions as well ⌋

CorTst-

**Multiplicity** 0..1

**Variant Value** false

**Dependency** scope: ECU

**Configuration** 

**Dependency** scope: local

**SWS Item** [ECUC\_CorTst\_00162]

**Parameter Name** CorTstForegroundEcucPartitionRef

driver is mapped to.

**Parent Container** CorTstForegroundConfigSet

**Type** Reference to EcucPartition

**Name Multiplicity Scope / Dependency**

58 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Description** Adds / removes the service CorTst\_GetCurrentStatus() from the code.

**CorTstConfigApiServices**

**Parent Container** CorTst

**SWS Item** [ECUC\_CorTst\_00094]

**Parent Container** CorTstConfigApiServices

**Type** EcucBooleanParamDef

**Description** Adds / removes the service CorTst\_Abort() from the code.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Parameter Name** CorTstAbortApi

**Description** --

**Configuration Parameters**

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CorTst\_00104]

**Parameter Name** CorTstGetCurrentStatus

**Parent Container** CorTstConfigApiServices

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-57-0"></span>**SWS Item** [ECUC\_CorTst\_00092]

**Container Name** CorTstConfigApiServices

59 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Description** Adds / removes the service CorTst\_GetState() from the code.

**SWS Item** [ECUC\_CorTst\_00103]

**Parameter Name** CorTstGetFgndSignature

**Parent Container** CorTstConfigApiServices

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**SWS Item** [ECUC\_CorTst\_00096]

**Parent Container** CorTstConfigApiServices

**Parameter Name** CorTstGetStateApi

**Value Configuration Class**

**SWS Item** [ECUC\_CorTst\_00097]

**Parent Container** CorTstConfigApiServices

**Type** EcucBooleanParamDef

**Parameter Name** CorTstGetSignature

**Value Configuration Class**

**Description** Adds / removes the service CorTst\_GetFgndSignature() from the code.

**Link time** --

**Post-build time** --

**Description** Adds / removes the service CorTst\_GetSignature() from the code.

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Adds / removes the service CorTst\_Start() from the code.

60 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Description** Adds / removes the service CorTst\_GetVersionInfo() from the code.

**Type** EcucBooleanParamDef

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** CorTstStartApi

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_CorTst\_00098]

**Parameter Name** CorTstVersionInfoApi

**Parent Container** CorTstConfigApiServices

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item** [ECUC\_CorTst\_00093]

**Parent Container** CorTstConfigApiServices

**Type** EcucBooleanParamDef

**Value Configuration Class**

CorTstStartApi: EcucBooleanParamDef

CorTstAbortApi: EcucBooleanParamDef

CorTstGetStateApi: EcucBooleanParamDef

CorTstGetSignature: EcucBooleanParamDef

CorTstGetFgndSignature: EcucBooleanParamDef

CorTstGetCurrentStatus: EcucBooleanParamDef

CorTstVersionInfoApi: EcucBooleanParamDef

defaultValue = false

defaultValue = false

defaultValue = false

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

**CorTstDemEventParameterRefs**

vendor-specific error references.

<span id="page-60-0"></span>**SWS Item** [ECUC\_CorTst\_00156]

**Name** CorTstDemEventParameterRefs

**Container** 

**Description**

**Container** CorTst

**Configuration Parameters**

**Parent** 

defaultValue = false

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

61 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**Scope / Dependency** scope: local

**No Included Containers**

CorTstConfigApiServices: EcucParamConfContainerDef

62 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

**SWS Item** [ECUC\_CorTst\_00157]

**Multiplicity** 0..1

**Multiplicity** false

**Value** false

**Scope / Dependency** scope: local

<span id="page-61-0"></span>**10.3 Published Information**

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**No Included Containers**

**Multiplicity** 

**Class**

**Parameter Name** CORTST\_E\_CORE\_FAILURE

**Parent Container** CorTstDemEventParameterRefs

**Description** Reference to the DemEventParameter which shall be issued when the

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral*

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

error "CORE failure" has occured.

**Type** Symbolic name reference to DemEventParameter

dependency: Dem

63 of 63 Document ID 259: AUTOSAR\_CP\_SWS\_CoreTest

<span id="page-62-0"></span>**11 Not applicable requirements**

SRS\_CoreTst\_14128)

**[SWS\_CorTst\_NA\_00999]** ⌈ These requirements are not applicable to this

specification. ⌋ (SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_00339, SRS\_BSW\_00344, SRS\_BSW\_00375, SRS\_BSW\_00383, SRS\_BSW\_00386, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00409, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00437, SRS\_BSW\_00438, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00170, SRS\_BSW\_00171, SRS\_BSW\_00172, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00310, SRS\_BSW\_00312, SRS\_BSW\_00314, SRS\_BSW\_00318, SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00333, SRS\_BSW\_00334, SRS\_BSW\_00341, SRS\_BSW\_00346, SRS\_BSW\_00374, SRS\_BSW\_00378, SRS\_BSW\_00379, SRS\_BSW\_00413, SRS\_CoreTst\_14125,

SRS\_CoreTst\_14124, SRS\_CoreTst\_14121, SRS\_CoreTst\_14127,