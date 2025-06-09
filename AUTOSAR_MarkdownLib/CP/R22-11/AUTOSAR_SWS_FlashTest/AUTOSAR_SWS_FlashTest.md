Changed SWS\_FlsTst\_00166 to

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_00019 removed

Included Development Errors as

ECUC\_FlsTst\_00175 removed Changed Document Status from

 FlsTstBlockBgndConfigSet and FlsTstBlockFgndConfigSet

FlsTstEcucPartitionRef configuration

minor corrections / clarifications /

editorial changes; for details please refer to the ChangeDocumentation

FlsTstMainFunctionPeriod added;

 Unresolved references BSW00431, BSW00434, SRS\_BSW\_00326,

SWS\_FlsTst\_00081 removed;

SRS\_BSW\_00436 deleted

artifact

"DRAFT" status of

Final to published

parameter added

Numeric value definition

ECUC\_FlsTst\_00172:

SRS\_BSW\_00435,

removed;

1 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Document Title** Specification of Flash Test

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11 AUTOSAR

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 261

Debugging support marked as

ECUC\_FlsTst\_00119 set to

ECUC\_FlsTst\_00161 created;

ECUC\_FlsTst\_00151 modified (pre-

SWS\_FlsTst\_00133 removed; SWS\_FlsTst\_00007: Error code

Extended production error table with

SWS\_FlsTst\_00168 created:

 SWS\_FlsTst\_00161 modified; SWS\_FlsTst\_00167 created;

3.1, SWS\_FlsTst\_00011;

 Formal text modifications in: SWS\_FlsTst\_00138, SWS\_FlsTst\_00140, SWS\_FlsTst\_00142, SWS\_FlsTst\_00143, SWS\_FlsTst\_00071, SWS\_FlsTst\_00115, SWS\_FlsTst\_00116, SWS\_FlsTst\_00117,

ECUC\_FlsTst\_00160, Figure

 ECUC\_FlsTst\_00086: configuration FlsTstConfigurationOfOptApiService

7/8/9/10

s added

 Renaming from Development Error Tracer to Default Error Tracer; changes in abbreviations, chapter

 Template changes; chapters runtime errors and transient faults added

obsolete

obsolete;

compile only); SWS\_FlsTst\_00023, SWS\_FlsTst\_00026,

0x05 modified

pass/fail criteria;

2 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Document Change History**

**Date Release Changed by Change Description**

Release Management

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

Release Management

VARIABLE\_CYCLIC\_OR\_ON\_PRE

CONDITION in table removed

Removed chapter(s) on change

 Chapter 10: scope of configuration parameters are changed to "local"

MemMap.h to FlsTst\_MemMap.h SWS\_FlsTst\_00007: production

 New chapters Production Errors and Extended Production Errors created

SWS\_FlsTst\_00026: minor text

SWS\_FlsTst\_00052: parameter

SWS\_FlsTst\_00053: minor text

Figure1: IRQ files removed

SWS\_FlsTst\_00003: Rename

 Rework according to the new SWS\_BSWGeneral document Added Subchapter 3.x due to SWS

3 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Document Change History**

SWS\_FlsTst\_00066:

Editorial changes

documentation

General Rollout

errors removed

range modified

correction

change

**Date Release Changed by Change Description**

Administration

Administration

Release Management

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

FlsTst\_BlockIdFgndType: type

change to uint8-32

"0xFFFFFFFF"

 FlsTstBlockIndex: FlsTstBlockSize:

FlsTst015 removed

for each block

changed to "1".

table included

Initial release

 Limit range of the following parameters to max. value

 FlsTstBlockNumberBgnd: FlsTstBlockNumberFgnd:

FlsTstNumberOfTestedCells:

FlsTstTestIntervalIdEndValue:

FlsTstNumberOfTestedCellsAtomic:

ECUC\_FlsTst\_00119: configuration

ECUC\_FlsTst\_00158: multiplicity

FlsTstDemEventParameterRefs

4 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

5 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the work. The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

in writing from the publisher.

8 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

<span id="page-7-0"></span>**1 Introduction and functional overview**

will not provide the required diagnostic coverage on its own.

AUTOSAR Basic Software module Flash Test driver.

different test algorithms is configurable.

This specification specifies the functionality, API and the configuration of the

This Flash test module provides algorithm to test invariable memory. Invariable memory can be data/program flash, program SRAM, locked cache and is either embedded in the microcontroller or memory mapped connected to the

The test service can be executed at any time after MCU initialization and it is up to the user of the Flash Test Driver to choose the suitable test algorithm and the right execution place to fulfill the safety requirements of the system. The test service itself is dependant on the storage concept of the system. Therefore, the availability of

The Flash Test driver is intended to be integrated in the overall safety concept and

microcontroller. For simplification the SW module is called Flash Test driver.

9 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

*Acronym: Description:* BSW BasicSoftWare PC PreCompile PB PostBuild

*Abbreviation: Description:*

*Term: Description:*

Memory block Defined memory area

interval

document.

Invariable memory

DEM Diagnostic Event Manager. DET Default Error Tracer. MCU Micro Controller Unit. PLL Phase Locked Loop. ISR Interrupt Service Routine.

AUTOSAR glossary. These appear in a local glossary below.

split up over many scheduled tasks.

Test interval Interval of a complete Flash test in background mode Test time Time for partial test defined within one scheduled task.

Partial test Test to be executed in one scheduler interval

Flash cell Smallest entity to be addressed, in this case bytes shall be used

Test block Defined memory area to be tested in foreground and background mode.

Signature Unique calculation result of the content of a specific memory block

Foreground test Foreground test is called via users call.

Acronyms and abbreviations that have a local scope are not contained in the

The following table lists important Term and Definition, which are used within this

Background test Background test is called periodically by a scheduler, and is interruptible. The test is

Test Interval Id Identifier of a test interval, which shall be incremented by each start of a new test

Invariable memory can be program flash, program SRAM, locked cache and ROM

10 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

AUTOSAR provides a General Specification on Basic Software modules [\[9\]](#page-9-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-9-0"></span>**3 Related documentation**

<span id="page-9-1"></span>**3.1 Input documents** 

[1] Layered Software Architecture

[2] General Requirements on SPAL

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

[4] Specification of Default Error Tracer

AUTOSAR\_SWS\_MCUDriver.pdf

[6] Specification of ECU Configuration,

[8] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList

<span id="page-9-2"></span>**3.2 Related specification**

required specification for Flash Test.

AUTOSAR\_SWS\_BSWGeneral.pdf

[5] Specification of MCU Driver

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

[7] Basic Software Module Description Template,

<span id="page-9-3"></span>[9] General Specification of Basic Software Modules

BSW General), which is also valid for Flash Test.

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

11 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

<span id="page-10-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

<span id="page-10-2"></span>During Flash Test operation, the Flash area under test shall not be modified.

<span id="page-10-1"></span>**4.1 Limitations**

No restrictions.

12 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

<span id="page-11-0"></span>**5 Dependencies to other modules**

Note: Refer to SWS\_BSWGeneral document [9].

**5.1 File structure**

<span id="page-11-2"></span>**5.1.1 Code file structure**

The Flash Test module depends on the following modules:

<span id="page-11-1"></span>BSW scheduler is required to trigger main function in background mode

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_00017

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

13 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

<span id="page-12-0"></span>**6 Requirements traceability**

SRS\_BSW\_00003 All software modules shall provide

information

SRS\_BSW\_00006 The source code of software

dependent.

SRS\_BSW\_00009 All Basic SW Modules shall be

SRS\_BSW\_00010 The memory consumption of all

platforms.

SRS\_BSW\_00159 All modules of the AUTOSAR

SRS\_BSW\_00161 The AUTOSAR Basic Software

SRS\_BSW\_00162 The AUTOSAR Basic Software

SRS\_BSW\_00164 The Implementation of interrupt

SRS\_BSW\_00167 All AUTOSAR Basic Software

checks

software layers

abstraction layer

drivers or modules

Modules shall provide configuration rules and

SRS\_BSW\_00101 The Basic Software Module shall

SRS\_BSW\_00007 All Basic SW Modules written in C

SRS\_BSW\_00005 Modules of the \mu C Abstraction

version and identification

modules above the \mu C Abstraction Layer (MCAL) shall not be processor and compiler

language shall conform to the MISRA C 2012 Standard.

documented according to a

Basic SW Modules shall be documented for a defined configuration for all supported

be able to initialize variables and

Basic Software shall support a tool based configuration

shall provide a microcontroller abstraction layer which provides a standardized interface to higher

shall provide a hardware

service routines shall be done by the Operating System, complex

constraints to enable plausibility

SRS\_BSW\_00168 SW components shall be tested SWS\_FlsTst\_NA\_00166

hardware in a separate initialization function

common standard.

Layer (MCAL) may not have hard coded horizontal interfaces

**Requirement Description Satisfied by**

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_00016

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_00033

SWS\_FlsTst\_NA\_00166

14 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

by a function defined in a common API in the Basis-SW

shall provide information about their dependency from faults, signal qualities, driver demands

built inside the Basic Software Modules shall be compatible with the strategy used in the system

Modules shall be identified by an

Modules shall only import the

SRS\_BSW\_00170 The AUTOSAR SW Components

SRS\_BSW\_00172 The scheduling strategy that is

SRS\_BSW\_00300 All AUTOSAR Basic Software

SRS\_BSW\_00301 All AUTOSAR Basic Software

SRS\_BSW\_00302 All AUTOSAR Basic Software

modules

SRS\_BSW\_00304 All AUTOSAR Basic Software

SRS\_BSW\_00306 AUTOSAR Basic Software

SRS\_BSW\_00307 Global variables naming convention

SRS\_BSW\_00308 AUTOSAR Basic Software

the C file

SRS\_BSW\_00309 All AUTOSAR Basic Software

keyword

SRS\_BSW\_00323 All AUTOSAR Basic Software

SRS\_BSW\_00325 The runtime of interrupt service

be kept short

unambiguous name

necessary information

Modules shall only export information needed by other

Modules shall use only

native C data types

platform independent

AUTOSAR data types instead of

Modules shall be compiler and

Modules shall not define global data in their header files, but in

Modules shall indicate all global data with read-only purposes by explicitly assigning the const

Modules shall check passed API

routines and functions that are running in interrupt context shall

parameters for validity

SRS\_BSW\_00310 API naming convention SWS\_FlsTst\_NA\_00166 SRS\_BSW\_00312 Shared code shall be reentrant SWS\_FlsTst\_NA\_00166

SRS\_BSW\_00327 Error values naming convention SWS\_FlsTst\_NA\_00166 SRS\_BSW\_00328 All AUTOSAR Basic Software SWS\_FlsTst\_NA\_00166

SRS\_BSW\_00305 Data types naming convention SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_00027

SWS\_FlsTst\_00007

SWS\_FlsTst\_00112

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_00063

SWS\_FlsTst\_00042, SWS\_FlsTst\_00060,

15 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

Modules shall avoid the duplication of code

instead of functions where source code is used and runtime is

strictly separate error and status

provide an XML file that contains

contains all needed informations

AUTOSAR ECU out of modules provided as source code and modules provided as object code,

and configuration of Basic SW modules shall be preferably in

instances of BSW drivers shall be

target and compiler specific scope shall be placed and organized in

a standard return type shall be

constants shall be placed and organized in a standard type

Modules shall allow the enabling/disabling of detection and reporting of development

a single type header

SRS\_BSW\_00357 For success/failure of an API call

SRS\_BSW\_00335 Status values naming convention SWS\_FlsTst\_NA\_00166

SRS\_BSW\_00330 It shall be allowed to use macros

SRS\_BSW\_00331 All Basic Software Modules shall

information

SRS\_BSW\_00334 All Basic Software Modules shall

the meta data

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00337 Classification of development errors

SRS\_BSW\_00341 Module documentation shall

SRS\_BSW\_00342 It shall be possible to create an

even mixed

SRS\_BSW\_00343 The unit of time for specification

SRS\_BSW\_00344 BSW Modules shall support linktime configuration

SRS\_BSW\_00347 A Naming seperation of different

SRS\_BSW\_00348 All AUTOSAR standard types and

header file

SRS\_BSW\_00350 All AUTOSAR Basic Software

errors.

SRS\_BSW\_00353 All integer type definitions of

in place

physical time unit

SRS\_BSW\_00339 Reporting of production relevant error status

critical

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_00018

SWS\_FlsTst\_00011

SWS\_FlsTst\_00044

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_00007

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_00025, SWS\_FlsTst\_00033, SWS\_FlsTst\_00056, SWS\_FlsTst\_00059, SWS\_FlsTst\_00062, SWS\_FlsTst\_00065, SWS\_FlsTst\_00089, SWS\_FlsTst\_00091, SWS\_FlsTst\_00093, SWS\_FlsTst\_00114

SWS\_FlsTst\_00048

16 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

defined

SRS\_BSW\_00358 The return type of init() functions

SRS\_BSW\_00373 The main processing function of

SRS\_BSW\_00375 Basic Software Modules shall

SRS\_BSW\_00377 A Basic Software Module can

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type

SRS\_BSW\_00386 The BSW shall specify the

SRS\_BSW\_00398 The link-time configuration is

SRS\_BSW\_00401 Documentation of multiple

SRS\_BSW\_00405 BSW Modules shall support

called

before linking

SRS\_BSW\_00406 A static status variable denoting if

SRS\_BSW\_00407 Each BSW module shall provide a

implementation

specific naming rule

Dem configuration

SRS\_BSW\_00408 All AUTOSAR Basic Software

SRS\_BSW\_00409 All production code error ID

SRS\_BSW\_00410 Compiler switches shall have defined values

detecting an error

implemented by AUTOSAR Basic Software Modules shall be void

each AUTOSAR Basic Software Module shall be named according

the defined convention

report wake-up reasons

return a module specific types

SRS\_BSW\_00385 List possible error notifications SWS\_FlsTst\_00007

configuration and conditions for

achieved on object code basis in the stage after compiling and

instances of configuration parameters shall be available

multiple configuration sets

a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is

function to read out the version information of a dedicated module

Modules configuration parameters shall be named according to a

symbols are defined by the Dem module and shall be retrieved by the other BSW modules from

SRS\_BSW\_00411 All AUTOSAR Basic Software SWS\_FlsTst\_00044

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

17 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

Modules shall apply a naming rule

instances of BSW modules shall

to a configuration structure as

exclusively for one module shall be separated into a dedicated

initialized shall be configurable

SW-C shall report error events only after the Dem is fully

parameter is implemented as const it should be placed into a

information is done within the

interfaces shall be describable with the means of the SW-C

functions shall not be allowed to

template shall provide means to model the defined trigger

conditions of schedulable objects

consistency of data which is shared between BSW modules

and documented in the BSW module description template

main processing function(s) has to be executed in a specific order

main processing functions for read/receive and write/transmit

SRS\_BSW\_00429 Access to OS is restricted SWS\_FlsTst\_NA\_00166

for enabling/disabling the existence of the API

SRS\_BSW\_00413 An index-based accessing of the

SRS\_BSW\_00414 Init functions shall have a pointer

single parameter

be done

SRS\_BSW\_00415 Interfaces which are provided

header file

SRS\_BSW\_00416 The sequence of modules to be

SRS\_BSW\_00417 Software which is not part of the

operational.

SRS\_BSW\_00419 If a pre-compile time configuration

separate c-file

SRS\_BSW\_00422 Pre-de-bouncing of error status

SRS\_BSW\_00423 BSW modules with AUTOSAR

Template

SRS\_BSW\_00424 BSW module main processing

SRS\_BSW\_00425 The BSW module description

SRS\_BSW\_00426 BSW Modules shall ensure data

SRS\_BSW\_00427 ISR functions shall be defined

SRS\_BSW\_00428 A BSW module shall state if its

or sequence

SRS\_BSW\_00432 Modules should have separate

enter a wait state

Dem

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_00018

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_00139

SWS\_FlsTst\_00091

SWS\_FlsTst\_00032

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_00062

SWS\_FlsTst\_00065

SWS\_FlsTst\_00066, SWS\_FlsTst\_00071

SWS\_FlsTst\_00066, SWS\_FlsTst\_00071,

SWS\_FlsTst\_00040, SWS\_FlsTst\_00041,

SWS\_FlsTst\_00077, SWS\_FlsTst\_00078

SWS\_FlsTst\_00054, SWS\_FlsTst\_00055, SWS\_FlsTst\_00056, SWS\_FlsTst\_00057, SWS\_FlsTst\_00058, SWS\_FlsTst\_00059, SWS\_FlsTst\_00115, SWS\_FlsTst\_00116

SWS\_FlsTst\_00042, SWS\_FlsTst\_00043, SWS\_FlsTst\_00093, SWS\_FlsTst\_00112, SWS\_FlsTst\_00113, SWS\_FlsTst\_00114

SWS\_FlsTst\_00034, SWS\_FlsTst\_00036, SWS\_FlsTst\_00037, SWS\_FlsTst\_00088

SWS\_FlsTst\_00035, SWS\_FlsTst\_00038, SWS\_FlsTst\_00039, SWS\_FlsTst\_00089

SWS\_FlsTst\_00030, SWS\_FlsTst\_00031,

SWS\_FlsTst\_00033, SWS\_FlsTst\_00050, SWS\_FlsTst\_00051, SWS\_FlsTst\_00137, SWS\_FlsTst\_00143, SWS\_FlsTst\_00149

SWS\_FlsTst\_00060, SWS\_FlsTst\_00061,

18 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

SRS\_FlsTst\_14224 ECC Circuitry shall be tested SWS\_FlsTst\_00063, SWS\_FlsTst\_00064,

data path SRS\_BSW\_00433 Main processing functions are

Scheduler

SRS\_BSW\_00437 Memory mapping shall provide

SRS\_BSW\_00438 Configuration data shall be

SRS\_BSW\_00439 Enable BSW modules to handle interrupts

SRS\_BSW\_00440 The callback function invocation

SRS\_FlsTst\_14208 Background Flash test shall be interruptible

SRS\_FlsTst\_14209 The memory to be tested shall be

SRS\_FlsTst\_14211 Flash test execution status shall be available

SRS\_FlsTst\_14212 Flash test execution completion

mechanism

SRS\_FlsTst\_14213 Calculation signature/checksum

SRS\_FlsTst\_14214 Service for Flash test execution

SRS\_FlsTst\_14215 Suspend Flash test execution

SRS\_FlsTst\_14216 Flash test execution shall be

SRS\_FlsTst\_14217 Flash test execution shall be

SRS\_FlsTst\_14219 Foreground Flash test shall be available

SRS\_FlsTst\_14221 Memory Content to Be Tested

SRS\_FlsTst\_14223 Flash Test Error details shall be reported

Test

shall be possible

provided

only allowed to be called from task bodies provided by the BSW

the possibility to define RAM segments which are not to be initialized during startup

by the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call API

split into individual smaller pieces

shall be provided by a notification

of a finalized test shall be

result shall be provided.

resumed when suspended

Should Not be Valid During the

stopped when wanted

defined in a structure

SWS\_FlsTst\_00153, SWS\_FlsTst\_00154,

SWS\_FlsTst\_00040, SWS\_FlsTst\_00042, SWS\_FlsTst\_00054, SWS\_FlsTst\_00057, SWS\_FlsTst\_00060, SWS\_FlsTst\_00072, SWS\_FlsTst\_00073, SWS\_FlsTst\_00077,

SWS\_FlsTst\_00017, SWS\_FlsTst\_00020

SWS\_FlsTst\_00155

SWS\_FlsTst\_00112

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_00027, SWS\_FlsTst\_00028

SWS\_FlsTst\_00022

19 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

SRS\_FlsTst\_14225 Each Flash test Interval shall

SRS\_SPAL\_00157 All drivers and handlers of the

handlers

initialization

SRS\_SPAL\_12064 All driver modules shall raise an

SRS\_SPAL\_12067 All driver modules shall set their

SRS\_SPAL\_12068 The modules of the MCAL shall

sequence

SRS\_SPAL\_12069 All drivers of the SPAL that wake

SRS\_SPAL\_12075 All drivers with random streaming

buffers

SRS\_SPAL\_12077 All drivers shall provide a non

SRS\_SPAL\_12078 The drivers shall be coded in a

SRS\_SPAL\_12092 The driver's API shall be

manager

SRS\_SPAL\_12125 All driver modules shall only

function

initialization

SRS\_SPAL\_12169 All driver modules that provide

selection

SRS\_SPAL\_12265 Configuration data shall be kept constant

SRS\_SPAL\_12163 All driver modules shall

SRS\_SPAL\_12129 The ISRs shall be responsible for

SRS\_SPAL\_12057 All driver modules shall

have an Identifier

implement notification mechanisms of drivers and

implement an interface for

error if the change of the operation mode leads to

be initialized in a defined

blocking implementation

accessed by its handler or

degradation of running operations

wake-up conditions depending on the selected operation mode

up from a wake-up interrupt shall report the wake-up reason

capabilities shall use application

way that is most efficient in terms of memory and runtime resources

initialize the configured resources

resetting the interrupt flags and calling the according notification

implement an interface for de-

different operation modes shall provide a service for mode

SRS\_SPAL\_12267 Wakeup sources shall be SWS\_FlsTst\_NA\_00166

AUTOSAR Basic Software shall

SWS\_FlsTst\_00025, SWS\_FlsTst\_00033,

SWS\_FlsTst\_00039

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

SWS\_FlsTst\_NA\_00166

20 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

initialized by MCAL drivers and/or

initialization of controller registers

shall be combined and forwarded

the MCU driver

specific behavior after a development error detection

shall apply to all driver implementations

SRS\_SPAL\_12448 All driver modules shall have a

SRS\_SPAL\_12462 The register initialization settings shall be published

SRS\_SPAL\_12463 The register initialization settings

SRS\_SPAL\_12461 Specific rules regarding

21 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**[SWS\_FlsTst\_00156]** ⌈Each Flash test Interval shall have an Identifier, which shall

be incremented by each start of a new test interval in background mode. ⌋ ( )

**[SWS\_FlsTst\_00137]** ⌈The Flash test module provides test execution services in

**[SWS\_FlsTst\_00138]** ⌈The memory blocks to be tested shall be configurable for

**[SWS\_FlsTst\_00139]** ⌈In background mode the test blocks shall be tested in the same order they are configured in configuration structure. When all blocks are tested, one test interval is completed (see Figure 2). In background testing the partial tests shall be triggered via FlsTst\_MainFunction (see SWS\_FlsTst\_00066). ⌋

Test Interval

FlsTst\_MainFunction() FlsTst\_MainFunction() FlsTst\_MainFunction() FlsTst\_MainFunction() FlsTst\_MainFunction() FlsTst\_MainFunction()

Test Interval (n) Start Test Interval (n+1) Start

required time for a partial test without interruption is defined as "Test time". ⌋ ( )

**Figure 2: Background Test: Test Interval**

**[SWS\_FlsTst\_00140]** ⌈The length of a partial test is defined by the number of tested cells, which shall be tested in one scheduled task. (see ECUC\_FlsTst\_00161). The

Note: The partial test can be interrupted by a higher priority task at any time, because the Flash test does not require atomic sequences. It is the responsibility of the user to ensure that the interruptible partial test is finished before the scheduler interval is

**[SWS\_FlsTst\_00142]** ⌈A background test shall be aborted or suspended via the API services FlsTst\_Abort() or FlsTst\_Suspended(). The maximum latency

time until the API call request is processed, shall be configurable (see

background and foreground mode (see also chapter 2). ⌋ (SRS\_FlsTst\_14219)

<span id="page-20-0"></span>**7 Functional specification**

background and foreground mode separately. ⌋ ( )

<span id="page-20-1"></span>**7.1 General behavior**

(SRS\_FlsTst\_14209)

Scheduler Interval

started(See Figure 3).

ECUC\_FlsTst\_00120). ⌋ ( )

Continue background flash test

**FLSTST\_INIT**

autostart

22 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Figure 4: State Diagram – Background mode**

**[SWS\_FlsTst\_00143]** ⌈Foreground tests are defined as synchronous tests which shall not be interrupted. The execution of Foreground tests is configurable (see ECUC\_FlsTst\_00086) and can be called after module initialization at any time. ⌋

**FLSTST\_SUSPENDED FLSTST\_RUNNING**

FlsTst\_Resume()

FlsTst\_Suspend()

FlsTst\_Suspend()

FlsTst\_Abort()

Test completed

FlsTst\_Abort()

FlsTst\_Init()

Test time Required time to test the configured number of cells (NumberOfTestedCells) without interruption

<span id="page-21-0"></span>**7.1.1 State Diagram**

**stm FlsTst\_state diagram**

Reset

FlsTst\_Suspend()

(SRS\_FlsTst\_14219)

Max. Latency time before test can be suspended or aborted (defined in "NumberOfTestedCellsAtomic")

described states are driver states in background operation mode.

**FLSTST\_UNINIT**

**FLSTST\_ABORTED**

FlsTst\_DeInit()

FlsTst\_Abort()

Scheduled task: FlsTst\_MainFunction()

User Request:

**Figure 3: Background Test: Test Process**

The Flash test driver states in background mode are described in Figure 4. The

FlsTst\_Abort() Scheduled task: FlsTst\_MainFunction() Interrupt by higher priority task

Scheduled task: FlsTst\_MainFunction()

*value*

FAILURE 0x01

INVALID 0x02

INITIALIZED 0x04

FAILED 0x05

POINTER 0x06

FLSTST\_E\_INIT\_

23 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

<span id="page-22-0"></span>**7.2 Error Classification**

<span id="page-22-1"></span>respective subsections below.

**7.2.1 Development Errors**

**[SWS\_FlsTst\_00007]**⌈

**7.2.2 Runtime Errors**

**7.2.3 Transient Faults**

<span id="page-22-3"></span>There are no runtime errors.

<span id="page-22-4"></span>There are no transient faults.

**7.2.4 Production Errors**

There are no production errors.

modules.

The section 7.2 "Error Handling" of the document "General Specification of Basic

Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types that may occur in BSW

Based on this foundation, the following section specifies particular errors arranged in the

*Type of error Related error code Error* 

API service used without module initialization FLSTST\_E\_UNINIT 0x03

Failure within Flash Test execution state FLSTST\_E\_STATE\_

API parameter out of specified range FLSTST\_E\_PARAM\_

Flash Test module is already initialized FLSTST\_E\_ALREADY\_

Pointer is a NULL pointer FLSTST\_E\_PARAM\_

For Variant PB: Configuration pointer is a NULL pointer. For Variant PC: Configuration pointer is NOT a NULL pointer.

<span id="page-22-2"></span>⌋(SRS\_BSW\_00337, SRS\_BSW\_00409, SRS\_BSW\_00385)

24 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

<span id="page-23-0"></span>**7.2.5 Extended Production Errors**

*Error Name:* FLSTST\_E\_FLSTST\_FAILURE *Short Description:* Failure detection in background mode

*Long Description:* This Extended Production Error shall be issued in case a failure is

detected in background mode within a test interval.

**[SWS\_FlsTst\_00011]** ⌈The function FlsTst\_Init shall be called first before calling any other Flash Test functions except the function FlsTst\_GetCurrentState. If this sequence is not respected, the error code FLSTST\_E\_UNINIT shall be reported to the Default Error Tracer (if development error detection is enabled). ⌋

Fail At least one block within a test interval in background mode is NOT OK (see SWS\_FlsTst\_00167) Pass All blocks within a test interval in background mode are

tested with the result OK.(see SWS\_FlsTst\_00161)

**[SWS\_FlsTst\_00168]**⌈

*Detection Criteria:*

<span id="page-23-2"></span>(SRS\_BSW\_00406)

**7.4 Version Check**

No requirement defined.

**7.5 Debugging Support**

<span id="page-23-1"></span>⌋()

*Secondary Parameters:* N/A *Time Required:* N/A

*Monitor Frequency* continuous

**7.3 Initialization Sequence**

<span id="page-23-3"></span>Note: Refer to SWS\_BSWGeneral document [9].

25 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

This chapter lists data type definitions for the included variables and constants.

Rte\_Dem\_Type.h Dem\_EventIdType

Std\_Types.h Std\_ReturnType

Rte\_Dem\_Type.h Dem\_EventStatusType

Std\_Types.h Std\_VersionInfoType

*Module Header File Imported Type*

<span id="page-24-0"></span>**8 API specification**

<span id="page-24-1"></span>**8.1 Imported types**

**[SWS\_FlsTst\_00016]**⌈

<span id="page-24-2"></span>⌋(SRS\_BSW\_00304)

**8.2 Type definitions**

<span id="page-24-3"></span>**8.2.1 FlsTst\_ConfigType**

*Name* FlsTst\_ConfigType

Test.

<span id="page-24-4"></span>⌋(SRS\_BSW\_00405, SRS\_BSW\_00438)

implementation specific

*Type* --

*Comment* implementation specific

*Description* This type of external data structure shall contain the initialization data for the Flash

**[SWS\_FlsTst\_00018]**⌈

*Kind* Structure

*via* FlsTst.h

**8.2.2 FlsTst\_StateType**

*Name* FlsTst\_StateType

**[SWS\_FlsTst\_00048]**⌈

*Kind* Enumeration

*Elements*

*Available* 

Dem

Std

26 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

FLSTST\_UNINIT 0x00 The Flash Test is not initialized or not usable.

FLSTST\_RUNNING 0x02 The Flash Test is currently running.

ABORTED 0x03 The Flash Test is aborted.

*Description* This is a state value returned by the API service FlsTst\_GetCurrentState().

<span id="page-25-0"></span>FLSTST\_UNINIT shall be the default value after a reset.⌋ ( )

*Description* Return type of API service FlsTst\_GetResultFgnd().

**[SWS\_FlsTst\_00049]** ⌈For the type FlsTst\_StateType, the enumeration value

TESTED 0x00 There is no result available.

FLSTST\_OK 0x01 The last Flash Test has been tested with OK result.

FLSTST\_NOT\_OK 0x02 The last Flash Test has been tested with NOT\_OK

result.

**[SWS\_FlsTst\_00053]** ⌈For the type FlsTst\_TestResultFgndType, the enumeration value FLSTST\_NOT\_TESTED shall be the default value after a reset. ⌋ (

FLSTST\_INIT 0x01 The Flash Test is initialized and ready to be started.

SUSPENDED 0x04 The Flash Test is waiting to be resumed or is waiting to start foreground mode test

*Range*

*Available* 

*Range*

*Available* 

⌋()

<span id="page-25-1"></span>)

*via* FlsTst.h

**[SWS\_FlsTst\_00153]**⌈

*via* FlsTst.h

⌋(SRS\_BSW\_00377)

**[SWS\_FlsTst\_00052]**⌈

*Kind* Enumeration

FLSTST\_

FLSTST\_

**8.2.3 FlsTst\_TestResultFgndType**

*Name* FlsTst\_TestResultFgndType

FLSTST\_NOT\_

**8.2.4 FlsTst\_TestResultBgndType**

27 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

*Description* This type specifies the identification (ID) for a Flash block to be tested in foreground

mode, which is configured in the configuration structure.

The range is dependent on the number of Foreground Flash blocks defined in the configuration structure. The type shall be chosen depending on the MCU platform for best performance.

*Name* FlsTst\_TestResultBgndType

result

*Comment* --

0..<FlsTstTestIntervalIdEndValue>

*Type* FlsTst\_TestResultType

*Description* Return type of API service FlsTst\_GetTestResultBgnd().

start of an test interval.

*Comment* current value of FlsTstTestIntervalId, which is incremented by each new

**[SWS\_FlsTst\_00154]** ⌈For the type FlsTst\_TestResultBgndType, the enumeration value FLSTST\_RESULT\_NOT\_TESTED shall be the default value after a

*Type* uint8, uint16, uint32

*Kind* Structure

*Elements*

*Available* 

*via* FlsTst.h

⌋(SRS\_FlsTst\_14225)

<span id="page-26-0"></span>reset.⌋ (SRS\_FlsTst\_14225)

**[SWS\_FlsTst\_00100]**⌈

*Kind* Type

*Derived from*

*Range*

*Available* 

⌋()

*via* FlsTst.h

**8.2.5 FlsTst\_BlockIdFgndType**

*Name* FlsTst\_BlockIdFgndType

*Basetype Variation*

--

uint16 --

uint32 --

uint8 --

0..<FlsTstBlock NumberFgnd > -

1

28 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

*Comment* current value of FlsTstTestIntervalId, which is incremented by each new

<span id="page-27-0"></span>**8.2.6 FlsTst\_ErrorDetailsType**

*Name* FlsTst\_ErrorDetailsType

implementation specific

Flash test module.

**8.2.7 FlsTst\_TestSignatureFgndType**

*Name* FlsTst\_TestSignatureFgndType

implementation specific

*Type* --

*Description* Type for test signature in foreground mode

0..<FlsTstTestIntervalIdEndValue>

start of an test interval.

*Type* uint8, uint16, uint32

*Comment* Implementation specific type

*Type* --

*Comment* implementation specific

*Description* This type shall specify implementation specific error information monitored in the

**[SWS\_FlsTst\_00108]**⌈

*Kind* Structure

*via* FlsTst.h

**[SWS\_FlsTst\_00109]**⌈

*Kind* Structure

*Available via* FlsTst.h

**[SWS\_FlsTst\_00155]**⌈

*Kind* Structure

*Elements*

**8.2.8 FlsTst\_TestSignatureBgndType**

*Name* FlsTst\_TestSignatureBgndType

*Elements*

*Available* 

*Elements*

<span id="page-27-2"></span>⌋()

<span id="page-27-1"></span>⌋()

29 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

const FlsTst\_ConfigType\* ConfigPtr

void FlsTst\_Init (

Implementation specific

*Type* uint8, uint16, uint32

*Description* Type for test signature in background mode.

FLSTST\_RESULT\_NOT\_

FLSTST\_RESULT\_NOT\_

<span id="page-28-2"></span>This is a list of functions provided for upper layer modules.

)

*Available* 

*Range*

*Description* --

*via* FlsTst.h

**8.3.1 FlsTst\_Init**

*Syntax*

**[SWS\_FlsTst\_00017]**⌈

**8.3 Function definitions**

*Service Name* FlsTst\_Init

*Service ID [hex]* 0x00

*Available* 

<span id="page-28-1"></span>⌋()

*via* FlsTst.h

<span id="page-28-0"></span>⌋(SRS\_FlsTst\_14225)

**[SWS\_FlsTst\_00164]**⌈

*Kind* Enumeration

**8.2.9 FlsTst\_TestResultType**

*Name* FlsTst\_TestResultType

*Comment* It represents the signature value of the last completed test interval. Value

might be generated from several block signatures.

TESTED 0x00 There is no test result available.

FLSTST\_RESULT\_OK 0x01 The last Flash Test interval has been tested with OK result

OK 0x02 The last Flash Test interval has been tested with NOT-OK result.

30 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* FlsTst.h

FLSTST\_INIT. ⌋ (SRS\_SPAL\_12057)

file. ⌋ (SRS\_SPAL\_12125)

**8.3.2 FlsTst\_DeInit**

**[SWS\_FlsTst\_00027]**⌈

*Syntax*

*Service Name* FlsTst\_DeInit

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (in)* None

*Parameters (inout)* None

⌋(SRS\_BSW\_00101, SRS\_SPAL\_12057)

*Parameters (in)* ConfigPtr Pointer to configuration set

**[SWS\_FlsTst\_00020]** ⌈The function FlsTst\_Init shall initialize all Flash Test relevant registers and global variables and change the execution state to

**[SWS\_FlsTst\_00022]** ⌈The function FlsTst\_Init shall only initialize the configured resources and shall not touch resources that are not configured in the configuration

**[SWS\_FlsTst\_00025]** ⌈If development error detection is enabled, calling the routine

development error FLSTST\_E\_ALREADY\_INITIALIZED. The function shall be left

Note: The FlsTst\_Init function shall be called only once after a reset, unless an

void FlsTst\_DeInit (

FlsTst\_Init while the Flash Test driver is already initialized shall cause

<span id="page-29-0"></span>FlsTst\_DeInit call is made before calling FlsTst\_Init again.

void

)

*Description* Service for Flash Test initialization.

without any action. ⌋ (SRS\_BSW\_00386, SRS\_SPAL\_12448)

31 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**[SWS\_FlsTst\_00050]** ⌈The function FlsTst\_StartFgnd is only applicable for

*Parameters (out)* None

*Return value* None

*Available via* FlsTst.h

<span id="page-30-0"></span>module state to FLSTST\_UNINIT. ⌋ ( )

(SRS\_SPAL\_12163)

**8.3.3 FlsTst\_StartFgnd**

*Service Name* FlsTst\_StartFgnd

)

**[SWS\_FlsTst\_00149]**⌈

*Service ID [hex]* 0x02

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* FlsTst.h

⌋(SRS\_FlsTst\_14219)

Type

*Description* Service for executing foreground Flash Test.

Foreground mode Flash Test operation. ⌋ (SRS\_FlsTst\_14219)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters* 

⌋(SRS\_BSW\_00336, SRS\_SPAL\_12163)

*Description* Service for Flash Test De-Initialization.

**[SWS\_FlsTst\_00028]** ⌈The function FlsTst\_DeInit shall de-initialize all Flash Test relevant registers and global variables that were initialized by FlsTst\_Init. ⌋

**[SWS\_FlsTst\_00029]** ⌈The function FlsTst\_DeInit shall set the Flash Test

Std\_ReturnType FlsTst\_StartFgnd ( FlsTst\_BlockIdFgndType FgndBlockId

*Parameters (in)* FgndBlockId Number of the foreground test to be executed. This is

dependent on configuration.

E\_OK: Foreground test processed

E\_NOT\_OK: Foreground test not accepted

32 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**[SWS\_FlsTst\_00031]** ⌈This function shall abort Flash test background operation and set the state to FLSTST\_ABORTED. When the FlsTst\_Abort function is called, FlsTst\_MainFunction shall finish the current atomic sequence it is running. ⌋

**[SWS\_FlsTst\_00032]** ⌈After an FlsTst\_Abort call, FlsTst\_MainFunction shall not begin testing again when called by the scheduler until after a complete re-

**[SWS\_FlsTst\_00051]** ⌈The function FlsTst\_StartFgnd shall be pre compile time configurable On/Off by the configuration parameter: FlsTst\_StartFgndApi. ⌋

**[SWS\_FlsTst\_00033]** ⌈If development error detection is enabled and the parameter FgndBlockId is out of range, the DET error value FLSTST\_E\_PARAM\_INVALID shall be raised and the function shall return without any action with return value

void FlsTst\_Abort (

void

)

*Description* Service for aborting the Flash Test.

<span id="page-31-1"></span>initialization of the Flash test module. ⌋ (SRS\_FlsTst\_14217)

<span id="page-31-0"></span>E\_NOT\_OK. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00386, SRS\_SPAL\_12448, SRS\_FlsTst\_14219)

(SRS\_FlsTst\_14219)

**8.3.4 FlsTst\_Abort**

*Syntax*

**[SWS\_FlsTst\_00030]**⌈

*Service Name* FlsTst\_Abort

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x03

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* FlsTst.h

⌋(SRS\_FlsTst\_14217)

(SRS\_FlsTst\_14217)

**8.3.5 FlsTst\_Suspend**

**[SWS\_FlsTst\_00034]**⌈

33 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

*Description* Service for suspending current operation of the Flash Test, until FlsTst\_Resume

**[SWS\_FlsTst\_00036]** ⌈The function FlsTst\_Suspend is only applicable for

**[SWS\_FlsTst\_00088]** ⌈The function FlsTst\_Suspend shall be pre compile time configurable On/Off by the configuration parameter: FlsTst\_SuspendResumeApi.

**[SWS\_FlsTst\_00037]** ⌈The function FlsTst\_Suspend shall set the Flash Test

execution state to FLSTST\_SUSPENDED in case the execution state was

*Service Name* FlsTst\_Suspend

*Service ID [hex]* 0x04

*Parameters (in)* None

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* FlsTst.h

⌋(SRS\_FlsTst\_14215)

<span id="page-32-0"></span>⌋ (SRS\_FlsTst\_14215)

**8.3.6 FlsTst\_Resume**

**[SWS\_FlsTst\_00035]**⌈

*Service ID [hex]* 0x05

*Sync/Async* Synchronous

*Syntax*

*Service Name* FlsTst\_Resume

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

void FlsTst\_Suspend (

void

is called.

Background mode Flash Test operation. ⌋ (SRS\_FlsTst\_14215)

FLSTST\_RUNNING or FLSTST\_INIT. ⌋ (SRS\_FlsTst\_14215)

void FlsTst\_Resume (

void

)

*Syntax*

34 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

*Description* Service for continuing the Flash Test at the point it was suspended.

**[SWS\_FlsTst\_00038]** ⌈The function FlsTst\_Resume shall change the execution state to FLSTST\_RUNNING when commanded to continue and the current execution

**[SWS\_FlsTst\_00039]** ⌈If development error detection is enabled and the execution state of the Flash Test module is not FLSTST\_SUSPENDED, the Flash Test module shall report the error value FLSTST\_E\_STATE\_FAILURE to the DET, and then

**[SWS\_FlsTst\_00162]** ⌈The function FlsTst\_Resume is only applicable for

**[SWS\_FlsTst\_00089]** ⌈The function FlsTst\_Resume shall be pre compile time configurable On/Off by the configuration parameter: FlsTst\_SuspendResumeApi.

FlsTst\_StateType FlsTst\_GetCurrentState (

immediately return from the function. ⌋ (SRS\_SPAL\_12448, SRS\_FlsTst\_14216)

*Reentrancy* Non Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* FlsTst.h

state is FLSTST\_SUSPENDED. ⌋ (SRS\_FlsTst\_14216)

Background mode Flash Test operation. ⌋ ( )

<span id="page-33-0"></span>⌋ (SRS\_BSW\_00386, SRS\_FlsTst\_14216)

*Service Name* FlsTst\_GetCurrentState

)

void

**8.3.7 FlsTst\_GetCurrentState**

**[SWS\_FlsTst\_00040]**⌈

*[hex]* 0x06

*Parameters (in)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service ID* 

⌋(SRS\_FlsTst\_14216)

FLSTST\_UNINIT The Flash Test is not initialized or not usable. FLSTST\_INIT The Flash Test is initialized and ready to be started.

FLSTST\_SUSPENDED The Flash Test is waiting to be resumed or

FLSTST\_RUNNING The Flash Test is currently running.

FLSTST\_ABORTED The Flash Test is aborted.

is waiting to start forground mode test

**[SWS\_FlsTst\_00041]** ⌈The function FlsTst\_GetCurrentState shall return the

**[SWS\_FlsTst\_00091]** ⌈The function FlsTst\_GetCurrentState shall be pre compile time configurable On/Off by the configuration parameter:

FlsTst\_TestResultBgndType FlsTst\_GetTestResultBgnd (

<span id="page-34-0"></span>FlsTst\_GetCurrentStateApi. ⌋ (SRS\_BSW\_00386, SRS\_FlsTst\_14211)

35 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

*Return value* FlsTst\_TestResultBgndType See type definition

*Description* Service returns the Background Flash Test result.

⌋(SRS\_BSW\_00339, SRS\_SPAL\_00157, SRS\_FlsTst\_14214)

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* FlsTst\_-

*Available via* FlsTst.h

StateType

⌋(SRS\_SPAL\_00157, SRS\_FlsTst\_14211)

**8.3.8 FlsTst\_GetTestResultBgnd**

*Service Name* FlsTst\_GetTestResultBgnd

)

void

**[SWS\_FlsTst\_00042]**⌈

*Service ID [hex]* 0x07

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Available via* FlsTst.h

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Description* Service returns the current Flash Test exection state.

current Flash Test execution state. ⌋ (SRS\_FlsTst\_14211)

36 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**[SWS\_FlsTst\_00113]** ⌈The function FlsTst\_GetTestResultFgnd shall return

**[SWS\_FlsTst\_00114]** ⌈The function FlsTst\_GetTestResultFgnd shall be pre compile time configurable On/Off by the configuration parameter:

**[SWS\_FlsTst\_00043]** ⌈The function FlsTst\_GetTestResultBgnd shall return the Flash test result and Test Interval Id of the last background test. ⌋

**[SWS\_FlsTst\_00093]** ⌈The function FlsTst\_GetTestResultBgnd shall be pre compile time configurable On/Off by the configuration parameter:

FlsTst\_TestResultFgndType FlsTst\_GetTestResultFgnd (

<span id="page-35-0"></span>FlsTst\_GetTestResultBgndApi. ⌋ (SRS\_BSW\_00386, SRS\_FlsTst\_14214)

*Return value* FlsTst\_TestResultFgndType See type definition

*Description* Service returns the Foreground Flash Test result.

⌋(SRS\_BSW\_00339, SRS\_SPAL\_00157, SRS\_FlsTst\_14214)

the Flash test result of the last foreground test. ⌋ (SRS\_FlsTst\_14214)

<span id="page-35-1"></span>FlsTst\_GetTestResultFgndApi. ⌋ (SRS\_BSW\_00386, SRS\_FlsTst\_14214)

(SRS\_FlsTst\_14214)

**[SWS\_FlsTst\_00112]**⌈

*Service ID [hex]* 0x0f

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Available via* FlsTst.h

**8.3.10 FlsTst\_GetVersionInfo**

*Service Name* FlsTst\_GetVersionInfo

**[SWS\_FlsTst\_00044]**⌈

*Syntax*

**8.3.9 FlsTst\_GetTestResultFgnd**

*Service Name* FlsTst\_GetTestResultFgnd

)

void

37 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

FlsTst\_GetTestSignatureBgnd shall return the signature and Test Interval Id of

*Return value* FlsTst\_TestSignatureBgndType See type definition

⌋(SRS\_FlsTst\_14213, SRS\_SPAL\_00157) [**SWS\_FlsTst\_00055**] ⌈The function

*Description* Service returns the Flash Test result in background mode.

*Syntax*

void FlsTst\_GetVersionInfo (

*Description* Service returns the version information of this module.

)

*Service ID [hex]* 0x08

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* FlsTst.h

**[SWS\_FlsTst\_00054]**⌈

*Service ID [hex]* 0x09

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Available via* FlsTst.h

the last background test. ⌋ (SRS\_FlsTst\_14213)

*Syntax*

⌋(SRS\_BSW\_00407, SRS\_BSW\_00411)

<span id="page-36-0"></span>**8.3.11 FlsTst\_GetTestSignatureBgnd**

)

*Service Name* FlsTst\_GetTestSignatureBgnd

void

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

FlsTst\_TestSignatureBgndType FlsTst\_GetTestSignatureBgnd (

38 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

FlsTst\_GetTestSignatureFgnd shall return the default signature value "0x0". ⌋

**[SWS\_FlsTst\_00058]** ⌈The function FlsTst\_GetTestSignatureFgnd shall

**[SWS\_FlsTst\_00059]** ⌈The function FlsTst\_GetTestSignatureFgnd shall be pre compile time configurable On/Off by the configuration parameter:

FlsTst\_GetTestSignatureFgndApi. ⌋ (SRS\_BSW\_00386, SRS\_FlsTst\_14213)

**[SWS\_FlsTst\_00056]** ⌈The function FlsTst\_GetTestSignatureBgnd shall be pre compile time configurable On/Off by the configuration parameter:

FlsTst\_GetTestSignatureBgnd shall return the default signature value "0x0". ⌋

FlsTst\_TestSignatureFgndType FlsTst\_GetTestSignatureFgnd (

FlsTst\_GetTestSignatureBgndApi. ⌋ (SRS\_BSW\_00386, SRS\_FlsTst\_14213)

*Return value* FlsTst\_TestSignatureFgndType See type definition

*Description* Service returns the Flash Test result in foreground mode.

return the signature of the last foreground test. ⌋ (SRS\_FlsTst\_14213)

**[SWS\_FlsTst\_00116]** ⌈If no signature is available, the function

**[SWS\_FlsTst\_00115]** ⌈If no signature is available, the function

<span id="page-37-0"></span>(SRS\_FlsTst\_14213)

*Syntax*

**[SWS\_FlsTst\_00057]**⌈

*Service ID [hex]* 0x0a

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Available via* FlsTst.h

(SRS\_FlsTst\_14213)

⌋(SRS\_FlsTst\_14213, SRS\_SPAL\_00157)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

**8.3.12 FlsTst\_GetTestSignatureFgnd**

)

*Service Name* FlsTst\_GetTestSignatureFgnd

void

FlsTst\_ErrorDetailsType FlsTst\_GetErrorDetails (

39 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

<span id="page-38-0"></span>**8.3.13 FlsTst\_GetErrorDetails**

*Service Name* FlsTst\_GetErrorDetails

)

void

*Return value* FlsTst\_ErrorDetailsType See type definition

*Description* Service returns error detais monitored from the Flash module.

**[SWS\_FlsTst\_00061]** ⌈The function FlsTst\_GetErrorDetails shall return the

**[SWS\_FlsTst\_00062]** ⌈The function FlsTst\_GetErrorDetails shall be pre compile time configurable On/Off by the configuration parameter:

⌋(SRS\_BSW\_00339, SRS\_SPAL\_00157, SRS\_FlsTst\_14223)

error details monitored from the Flash Test driver. ⌋ (SRS\_FlsTst\_14223)

<span id="page-38-1"></span>FlsTst\_GetErrorDetailsApi. ⌋ (SRS\_BSW\_00386, SRS\_FlsTst\_14223)

Std\_ReturnType FlsTst\_TestEcc (

**[SWS\_FlsTst\_00060]**⌈

*Service ID [hex]* 0x0b

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Available via* FlsTst.h

**8.3.14 FlsTst\_TestEcc**

**[SWS\_FlsTst\_00063]**⌈

*Service ID [hex]* 0x0c

*Parameters (in)* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service Name* FlsTst\_TestEcc

)

void

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

40 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**[SWS\_FlsTst\_00067]** ⌈The function FlsTst\_MainFunction shall test the defined flash blocks in background mode, starting with the first flash block in the

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* FlsTst.h

<span id="page-39-0"></span>(SRS\_BSW\_00386, SRS\_FlsTst\_14224)

**8.4 Callback notifications**

**8.5 Scheduled functions**

<span id="page-39-2"></span>**8.5.1 FlsTst\_MainFunction**

*Service Name* FlsTst\_MainFunction

)

⌋(SRS\_FlsTst\_14208, SRS\_FlsTst\_14209)

void

**[SWS\_FlsTst\_00066]**⌈

*Service ID [hex]* 0x0d

FlsTstConfigParams. ⌋ ( )

*Available via* SchM\_FlsTst.h

*Syntax*

<span id="page-39-1"></span>lower layer modules.

*Return value* Std\_ReturnType see type definition

hardware provices such functionality.

*Description* Service executes a test of ECC hardware. This is only applicable in case the

⌋(SRS\_BSW\_00357, SRS\_FlsTst\_14224) [SWS\_FlsTst\_00064] ⌈The function FlsTst\_TestEcc shall execute a test of the ECC circuitry. ⌋ (SRS\_FlsTst\_14224)

**[SWS\_FlsTst\_00065]** ⌈The function FlsTst\_TestEcc shall be pre compile time configurable On/Off by the configuration parameter: FlsTst\_TestEccApi. ⌋

Since the Flash Test is a driver module, it does not provide any callback functions for

void FlsTst\_MainFunction (

*Description* Service for executing the Flash Test in background mode.

41 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**[SWS\_FlsTst\_00068]** ⌈The function FlsTst\_MainFunction shall set the Flash Test execution state from FLSTST\_INIT to FLSTST\_RUNNING when calling the

**[SWS\_FlsTst\_00069]** ⌈When FlsTstTestResultSignature is true, the function FlsTst\_MainFunction shall provide the test signatures of all blocks within a test

**[SWS\_FlsTst\_00161]** ⌈When FlsTstTestResultSignature is disabled, the function FlsTst\_MainFunction shall set the overall result status for a test interval to FLSTST\_RESULT\_OK if all blocks are tested with result status OK. Additionally the DEM FLSTST\_E\_FLSTST\_FAILURE shall be triggered with the detection criteria

**[SWS\_FlsTst\_00167]** ⌈ When FlsTstTestResultSignature is disabled, the function FlsTst\_MainFunction shall set the overall result status for a test interval to FLSTST\_RESULT\_NOT\_OK if at least one block test result is not ok regardless whether all blocks are already tested or not. Additionally the DEM FLSTST\_E\_FLSTST\_FAILURE shall be triggered with the detection criteria "Fail". ⌋()

**[SWS\_FlsTst\_00070]** ⌈After the function FlsTst\_MainFunction has completed testing all flash blocks, the next call of the function FlsTst\_MainFunction shall

**[SWS\_FlsTst\_00071]** ⌈The function FlsTst\_MainFunction shall test a defined number of flash cells within one call. The defined number is specified by

**[SWS\_FlsTst\_00117]** ⌈The function FlsTst\_MainFunction shall test a defined number of flash cells without checking user request for Abort or Suspend. The

**[SWS\_FlsTst\_00121]** ⌈The function FlsTst\_MainFunction shall increment the Test Interval Id by 1 before start of a new test interval. The first test interval shall have the Test Interval Id = "0". If the end value = FlsTstIntervalIdEndValue is reached, Test Interval Id shall start with value "0" again. The value shall be provided

configuration (see ECUC\_FlsTst\_00161). ⌋ (SRS\_FlsTst\_14208, SRS\_FlsTst\_14209)

defined number is specified by configuration (see ECUC\_FlsTst\_00120). ⌋ ( )

as part of the return values of FlsTst\_GetTestResultBgnd and

In this chapter, all interfaces required from other modules are listed.

function the first time after initialization or after a complete test interval. ⌋ ( )

interval. ⌋ ()

"Pass". ⌋ ( )

restart the test from the beginning. ⌋ ( )

<span id="page-40-0"></span>FlsTst\_GetTestSignatureBgnd. ⌋ ( )

**8.6 Expected Interfaces**

42 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

This chapter defines all interfaces that are required to fulfill the core functionality of

This chapter defines all interfaces that are required to fulfill an optional functionality of

In this chapter, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of these kinds of

**[SWS\_FlsTst\_00074]** ⌈The callback notifications shall be configurable as function

**[SWS\_FlsTst\_00075]** ⌈The callback notifications shall have no parameters and no

**[SWS\_FlsTst\_00076]** ⌈If a callback notification is configured as null pointer, the

Det\_ReportError Det.h Service to report development errors.

pointers within the initialization data structure (FlsTst\_ConfigType). ⌋ ( )

Called by SW-Cs or BSW modules to report monitor status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/DemConfigSet/Dem EventParameter/DemEventReportingType} == STANDARD\_REPORTING)

<span id="page-41-0"></span>**8.6.1 Mandatory Interfaces**

*Header* 

*File Description*

*API Function Header File Description*

interfaces are not fixed because they are configurable.

<span id="page-41-3"></span>Flash Test module shall not execute the callback. ⌋ ( )

**8.6.3.1 FlsTst\_TestCompleted Notification**

**[SWS\_FlsTst\_00072]**⌈

EventStatus Dem.h

<span id="page-41-1"></span>⌋(SRS\_SPAL\_00157)

**[SWS\_FlsTst\_00073]**⌈

<span id="page-41-2"></span>⌋(SRS\_SPAL\_00157)

return value. ⌋ ( )

**[SWS\_FlsTst\_00077]**⌈

**8.6.3 Configurable interfaces**

**8.6.2 Optional Interfaces**

the module.

*API Function*

Dem\_Set-

the module.

43 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

*Service Name* FlsTst\_TestCompletedNotification

void

)

*Service ID [hex]* 0x0e

*Parameters (in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* FlsTst.h

*Parameters* 

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Don't care

void FlsTst\_TestCompletedNotification (

*Description* The function FlsTst\_TestCompleted shall be called every time when a complete

**[SWS\_FlsTst\_00078]** ⌈The Flash Test module shall call the callback notification FlsTst\_TestCompleted every time when it has tested a complete test cycle of a

**[SWS\_FlsTst\_00159]** ⌈The call of function FlsTst\_TestCompleted shall be pre compile time configurable On/Off by the configuration parameter

test cycle had been tested.

⌋(SRS\_SPAL\_00157, SRS\_FlsTst\_14212)

flash test in background mode. ⌋ (SRS\_FlsTst\_14212)

FlsTstTestCompletedNotificationSupported. ⌋ ( )

*Syntax*

FlsTst

«module» FlsTst

44 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Figure 6: Flash test driver de-initialization**

Description: FlsTst\_DeInit() gives service for Flash Test deinitialization.

FlsTst User «module»

FlsTst\_Init(ConfigPtr)

FlsTst\_Init()

**Figure 5: Flash test driver initialization**

FlsTst\_DeInit()

FlsTst\_DeInit()

Description: FlsTst\_Init() gives service for Flash Test initialization.

<span id="page-43-0"></span>**9 Sequence diagrams**

Comments:

Comments:

<span id="page-43-1"></span>**9.1 Initialization**

<span id="page-43-2"></span>**9.2 De-initialization**

FlsTst User

BSW Scheduler

45 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Figure 7: Background Test – Test result calculation in Flash test driver**

loop(background test)

State: FLSTST\_INIT

FlsTst

State: FLSTST\_UNINIT

State: FLSTST\_INIT

State: FLSTST\_RUNNING

[running]:FlsTst\_MainFunction()

[running]:FlsTst\_MainFunction()

<span id="page-44-0"></span>**9.3 Background Test**

<span id="page-44-1"></span>**9.3.1 Test Result Calculation within Flash test driver**

FlsTst User «module»

FlsTst\_Init()

FlsTst\_Init()

FlsTst\_GetTestResultBgnd(FlsTst\_TestResultBgndType)

FlsTst\_GetTestResultBgnd()

FlsTst\_TestCompleted()

FlsTst\_TestCompleted()

FlsTst\_GetResource()

FlsTest\_GetResource()

FlsTst\_FreeResource()

FlsTst\_FreeResource()

BSW Scheduler

46 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Figure 8: Background Test – Test signature provided to caller**

FlsTst\_GetTestSignature()

FlsTst\_GetTestSignature()

FlsTst\_TestCompleted()

FlsTst\_TestCompleted()

FlsTst\_GetResource()

FlsTst\_FreeResource()

FlsTst\_FreeResource()

FlsTst\_GetResource()

FlsTst\_Init()

FlsTst\_Init()

loop (background test)

«module» FlsTst

State\_ FLSTST\_UNINIT

State\_ FLSTST\_INIT

State\_ FLSTST\_RUNNING

FlsTst\_MainFunction()

[running]:FlsTst\_MainFunction()

State\_ FLSTST\_INIT

<span id="page-45-0"></span>**9.3.2 Test signature provided to caller**

FlsTst User

BSW Scheduler

47 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Figure 9: Suspend and Resume Background Testing**

<span id="page-46-0"></span>**9.4 Suspend and Resume Background Testing**

FlsTst User «module»

FlsTst\_Init()

FlsTst\_Init()

FlsTst\_Suspend()

FlsTst\_Resume()

FlsTst\_Resume()

FlsTst\_Suspend()

FlsTst\_TestCompleted()

FlsTst\_TestCompleted()

FlsTst\_FreeResource()

FlsTst\_FreeResource()

FlsTst\_GetResource()

FlsTst\_GetResource()

loop (background test)

FlsTst

State\_ FLSTST\_UNINIT

State\_ FLSTST\_INIT

State\_ FLSTST\_RUNNING

[running]:FlsTst\_MainFunction()

FlsTst\_MainFunction()

State\_ FLSTST\_INIT

State\_ FLSTST\_SUSPEND

State\_ FLSTST\_RUNNING

BSW Scheduler

48 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Figure 10: Foreground task interrupts Background Task**

<span id="page-47-0"></span>**9.5 Foreground Task interrupts Background Task**

FlsTst\_Init()

FlsTst\_Init()

FlsTst\_Start() FlsTst\_Start()

FlsTst\_FreeResource()

FlsTst\_FreeResource()

FlsTst\_GetCurrentState(FlsTst\_StateType) FlsTst\_GetCurrentState(): FLSTST\_RUNNING

FlsTst\_GetResource()

FlsTst\_GetResource()

Higher priority interruption()

Higher priority interruption()

«module» FlsTst

State\_ FLSTST\_UNINIT

State\_ FLSTST\_INIT

State\_ FLSTST\_RUNNING

FlsTst\_MainFunction()

FlsTst\_MainFunction()

FlsTst User

49 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

<span id="page-48-0"></span>**10 Configuration specification**

*Label Description*

*Label Description*

*Label Description*

<span id="page-48-3"></span>[API specification.](#page-24-0)

**10.2.1 Variants**

**10.2.2 FlsTst**

implementation is required.

function of the module.

**10.2Containers and configuration parameters**

<span id="page-48-4"></span>See AUTOSAR\_SWS\_BSWGeneral for definition of variants.

**SWS Item** [ECUC\_FlsTst\_00135]

**Module Name** FlsTst

**Description** --

x

L

M

<span id="page-48-1"></span>**10.1Specification template for configuration parameters**

x The configuration parameter shall be of configuration class *Link time*. -- The configuration parameter shall never be of configuration class *Link time*.

only one configuration parameter set resides in the ECU.

<span id="page-48-2"></span>-- The configuration parameter shall never be of configuration class *Post Build*.

The following chapters summarize all configuration parameters. The detailed meanings of the parameters describe Chapters [Functional specification](#page-20-0) and Chapter

x The configuration parameter shall be of configuration class *Pre-compile time*. -- The configuration parameter shall never be of configuration class *Pre-compile time*.

Link time - specifies whether the configuration parameter shall be

Post Build - specifies whether the configuration parameter shall be

of configuration class *Link time* or not

of configuration class *Post Build* or not

The configuration parameter shall be of configuration class *Post Build* and no specific

*Loadable* - the configuration parameter shall be of configuration class *Post Build* and

*Multiple* - the configuration parameter shall be of configuration class *Post Build* and is selected out of a set of multiple parameters by passing a dedicated pointer to the init

50 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Post-Build Variant Support** true

**Container Name Multiplicity Scope / Dependency**

1 --

**SWS Item** [ECUC\_FlsTst\_00082]

**Container Name** FlsTstGeneral

**Parent Container** FlsTst

**SWS Item** [ECUC\_FlsTst\_00083]

**Parameter Name** FlsTstDevErrorDetect

**Type** EcucBooleanParamDef

**Parent Container** FlsTstGeneral

**Description** --

**Included Containers**

FlsTstConfigSet 1

ConfigurationOf-OptApiServices

FlsTstDemEvent-ParameterRefs 0..1

FlsTstGeneral 1 --

<span id="page-49-0"></span>**10.2.3 FlsTstGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Description**

FlsTst-

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

This container contains the configuration parameters and sub

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be

Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

containers of the AUTOSAR FlsTst module.

extended by vendor-specific error references.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Determines the frequency at which the FlsTstMainFunction is called in

**Link time** --

**Post-build time** --

**Description** Configures the Number of cells to be tested in background mode during one scheduled task (FlsTst\_MainFunction() call).

**Pre-compile time** X All Variants

51 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** FlsTstGeneral

**Type** EcucFloatParamDef

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** FlsTstGeneral

**Multiplicity** 0..1

**Default value** --

**Post-Build Variant** false

**SWS Item** [ECUC\_FlsTst\_00161]

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Parameter Name** FlsTstNumberOfTestedCells

**Range** ]0 .. INF[

**SWS Item** [ECUC\_FlsTst\_00172]

**Parameter Name** FlsTstMainFunctionPeriod

[s].

**Value Configuration Class**

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Configures the Number of cells to be tested in background mode without checking user requests (Abort, Suspend).

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Parameter Name** FlsTstTestCompletedNotificationSupported

**Description** Switch to indicate that the notification is supported.

**Value Configuration Class Pre-compile time** X All Variants

52 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Value**

**Class**

**Scope /** 

**Value Configuration** 

**Dependency** scope: local

**Parent Container** FlsTstGeneral

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** true

**Post-Build Variant Value** false

**SWS Item** [ECUC\_FlsTst\_00084]

**Type** EcucBooleanParamDef

**Parent Container** FlsTstGeneral

**Post-Build Variant** 

**Value Configuration** 

**Class**

**SWS Item** [ECUC\_FlsTst\_00120]

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Parameter Name** FlsTstNumberOfTestedCellsAtomic

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

Configures the result of the test in background mode: True: Test Result is a signature (see SWS\_FlsTst\_00155, SWS\_FlsTst\_00054) False: Test Result is

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_FlsTst\_00158]

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Parent Container** FlsTstGeneral

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_FlsTst\_00160]

**Type** EcucBooleanParamDef

**Parent Container** FlsTstGeneral

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Multiplicity** 1

**Default value** false

**Variant Value** false

**Parameter Name** FlsTstTestResultSignature

**Parameter Name** FlsTstTestIntervalIdEndValue

**Description** Defines the end value of the Test Interval Id.

53 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

ok/not ok (see SWS\_FlsTst\_00153, SWS\_FlsTst\_00042)

54 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Scope /** 

**Dependency** scope: local

**Multiplicity** 0..1

**Multiplicity** true

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Parent Container** FlsTst

**Description** --

**Configuration Parameters**

<span id="page-53-0"></span>**10.2.4 FlsTstConfigurationOfOptApiServices**

**SWS Item** [ECUC\_FlsTst\_00085]

**SWS Item** [ECUC\_FlsTst\_00092]

**Container Name** FlsTstConfigurationOfOptApiServices

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**No Included Containers**

**Multiplicity** 

**Class**

**SWS Item** [ECUC\_FlsTst\_00175]

**Parameter Name** FlsTstEcucPartitionRef

**Type** Reference to EcucPartition

**Description** Maps the Flash test driver to zero or one ECUC partition to make the driver API available in this partition.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Parent Container** FlsTstGeneral

55 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Description** Adds / removes the service FlsTst\_GetTestResultBgnd() from the

**Parameter Name** FlsTstGetCurrentStateApi

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_FlsTst\_00098]

**Parameter Name** FlsTstGetErrorDetailsApi

**Type** EcucBooleanParamDef

**Parent Container** FlsTstConfigurationOfOptApiServices

**Value Configuration Class**

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_FlsTst\_00094]

**Parameter Name** FlsTstGetTestResultBgndApi

**Parent Container** FlsTstConfigurationOfOptApiServices

code.

**Value Configuration Class**

**Multiplicity** 1

**Parent Container** FlsTstConfigurationOfOptApiServices

**Description** Adds / removes the service FlsTst\_GetCurrentState() from the code.

**Link time** --

**Post-build time** --

**Description** Adds / removes the service FlsTst\_GetErrorDetails() from the code.

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Adds / removes the service FlsTst\_GetTestResultFgnd() from the

**Link time** --

**Post-build time** --

**Description** Adds / removes the service FlsTst\_GetTestSignatureBgnd() from the

56 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Value Configuration Pre-compile time** X All Variants

**Type** EcucBooleanParamDef

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**SWS Item** [ECUC\_FlsTst\_00096]

**Type** EcucBooleanParamDef

**Parameter Name** FlsTstGetTestSignatureBgndApi

**Parent Container** FlsTstConfigurationOfOptApiServices

code.

**Value Configuration** 

**Class**

**SWS Item** [ECUC\_FlsTst\_00150]

**Type** EcucBooleanParamDef

**Parameter Name** FlsTstGetTestResultFgndApi

**Parent Container** FlsTstConfigurationOfOptApiServices

code.

**Value Configuration** 

**Class**

57 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Link time** --

**Post-build time** --

**Class Link time** --

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_FlsTst\_00087]

**Value Configuration Class**

**SWS Item** [ECUC\_FlsTst\_00086]

**Type** EcucBooleanParamDef

**Parent Container** FlsTstConfigurationOfOptApiServices

**Parameter Name** FlsTstStartFgndApi

**Value Configuration** 

**Class**

**SWS Item** [ECUC\_FlsTst\_00097]

**Type** EcucBooleanParamDef

**Parameter Name** FlsTstGetTestSignatureFgndApi

**Parent Container** FlsTstConfigurationOfOptApiServices

code.

**Post-build time** --

**Description** Adds / removes the service FlsTst\_GetTestSignatureFgnd() from the

**Link time** --

**Post-build time** --

**Description** Adds / removes the service FlsTst\_StartFgnd() from the code.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

58 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Description** Adds / removes the service FlsTst\_GetVersionInfo() from the code.

**Parameter Name** FlsTstSuspendResumeApi

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** false

**Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_FlsTst\_00095]

**Parameter Name** FlsTstVersionInfoApi

**Parent Container** FlsTstConfigurationOfOptApiServices

**Value Configuration Class**

**Multiplicity** 1

**SWS Item** [ECUC\_FlsTst\_00099]

**Type** EcucBooleanParamDef

**Parent Container** FlsTstConfigurationOfOptApiServices

**Parameter Name** FlsTstTestEccApi

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Parent Container** FlsTstConfigurationOfOptApiServices

from the code.

**Description** Adds / removes the services FlsTst\_Suspend() and FlsTst\_Resume()

**Link time** --

**Post-build time** --

**Description** Adds / removes the service FlsTst\_TestEcc() from the code.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by

**Link time** --

**Post-build time** --

59 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Description** Reference to the DemEventParameter which shall be issued when the

error "Flash Failure" has occurred.

**Type** Symbolic name reference to DemEventParameter

**Type** EcucBooleanParamDef

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-58-0"></span>**10.2.5 FlsTstDemEventParameterRefs**

**Name** FlsTstDemEventParameterRefs

**SWS Item** [ECUC\_FlsTst\_00171]

**Parameter Name** FLSTST\_E\_FLSTST\_FAILURE

**Parent Container** FlsTstDemEventParameterRefs

false

vendor-specific error references.

**SWS Item** [ECUC\_FlsTst\_00170]

**Value Configuration Class**

**No Included Containers**

**Container** 

**Description**

**Container** FlsTst

**Configuration Parameters**

**Multiplicity** 0..1

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Multiplicity**

**Parent** 

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** This container specifies configuration parameters for an individual background

**Description** The scheduling for background test shall follow an order defined by this

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

index. '0' means highest priority.

**Value Configuration Pre-compile time** X All Variants

60 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Multiplicity** 

**Class**

**Parent** 

**Configuration Class**

**Value Configuration** 

**No Included Containers**

<span id="page-59-0"></span>**10.2.6 FlsTstBlockBgnd**

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_FlsTst\_00173]

test block.

**SWS Item** [ECUC\_FlsTst\_00174]

**Parameter Name** FlsTstBgndBlockIndex

**Parent Container** FlsTstBlockBgnd

**Range** 0 .. 4294967295

**Container Name** FlsTstBlockBgnd

**Container** FlsTstConfigSet

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

61 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Link time** --

**Class Link time** --

**SWS Item** [ECUC\_FlsTst\_00106]

**Type** EcucIntegerParamDef

**Range** 0 .. 18446744073709551615

**Parent Container** FlsTstBlockBgnd

**Parameter Name** FlsTstBlockBaseAddress

**Description** Start Address of the Flash block.

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_FlsTst\_00107]

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Parameter Name** FlsTstBlockSize

**Parent Container** FlsTstBlockBgnd

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Post-build time** --

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** --

**Description** This parameter shall represent the Flash Test block size.

62 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Pre-compile time** X VARIANT-PRE-COMPILE

**SWS Item** [ECUC\_FlsTst\_00123]

**Parameter Name** FlsTstSignatureAddress

**Type** EcucIntegerParamDef

**Range** 0 .. 18446744073709551615

**Description** Address of the signature reference value of the Flash test block.

**Link time** --

**Description** This is the configuration of the test algorithm. The availability of algorithm is

FLSTST\_16BIT\_CRC --

FLSTST\_32BIT\_CRC --

FLSTST\_8BIT\_CRC --

FLSTST\_CHECKSUM --

FLSTST\_DUPLICATED\_MEMORY --

FLSTST\_ECC --

**Link time** --

implementation specific.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** FlsTstBlockBgnd

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Multiplicity** 1

**Range**

**Class**

**Post-Build Variant** 

**Value Configuration** 

**Value** true

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_FlsTst\_00101]

**Type** EcucEnumerationParamDef

**Parameter Name** FlsTstTestAlgorithm

**Parent Container** FlsTstBlockBgnd

**Post-build time** X VARIANT-POST-BUILD

**Scope / Dependency** scope: local

**No Included Containers**

<span id="page-62-0"></span>**10.2.7 FlsTstBlockFgnd**

**Parent** 

**SWS Item** [ECUC\_FlsTst\_00105]

block.

**SWS Item** [ECUC\_FlsTst\_00106]

**Type** EcucIntegerParamDef

**Range** 0 .. 18446744073709551615

**Parent Container** FlsTstBlockFgnd

**Parameter Name** FlsTstBlockBaseAddress

**Description** Start Address of the Flash block.

**Container Name** FlsTstBlockFgnd

**Container** FlsTstConfigSet

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_FlsTst\_00107]

**Parameter Name** FlsTstBlockSize

**Parent Container** FlsTstBlockFgnd

**Configuration Parameters**

63 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Link time** --

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** This container specifies configuration parameters for an individual foreground test

64 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Description** Address of the signature reference value of the Flash test block.

**Description** This parameter shall represent the Flash Test block size.

**Link time** --

**Description** Index identifies block to be tested by FlsTst\_StartFgnd();

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_FlsTst\_00123]

**Parameter Name** FlsTstSignatureAddress

**Type** EcucIntegerParamDef

**Parent Container** FlsTstBlockFgnd

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_FlsTst\_00151]

**Parameter Name** FlsTstFgndBlockIndex

**Parent Container** FlsTstBlockFgnd

**Range** 0 .. 4294967295

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** --

**Description** This is the configuration of the test algorithm. The availability of algorithm is

FLSTST\_16BIT\_CRC --

FLSTST\_32BIT\_CRC --

FLSTST\_8BIT\_CRC --

FLSTST\_CHECKSUM --

FLSTST\_DUPLICATED\_MEMORY --

FLSTST\_ECC --

**Link time** --

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

implementation specific.

65 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

**Range** 0 .. 18446744073709551615

**Default value** --

**Value Configuration Class**

**Multiplicity** 1

**Range**

**Class**

**Post-Build Variant** 

**Value Configuration** 

**No Included Containers**

**Value** true

**Scope / Dependency** scope: local

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_FlsTst\_00101]

**Type** EcucEnumerationParamDef

**Parameter Name** FlsTstTestAlgorithm

**Parent Container** FlsTstBlockFgnd

66 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

<span id="page-65-0"></span>**10.3Published Information**

Note: The content of this chapter is specified in SWS\_BSWGeneral document [9].

67 of 67 Document ID 261: AUTOSAR\_SWS\_FlashTest

<span id="page-66-0"></span>**11 Not applicable requirements**

SRS\_SPAL\_12092, SRS\_SPAL\_12265, SRS\_FlsTst\_14221)

**[SWS\_FlsTst\_NA\_00166]** ⌈These requirements are not applicable to this

specification.⌋ (SRS\_BSW\_00344, SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_00170, SRS\_BSW\_00419, SRS\_BSW\_00398, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00007, SRS\_BSW\_00300, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00305, SRS\_BSW\_00307, SRS\_BSW\_00310, SRS\_BSW\_00373, SRS\_BSW\_00327, SRS\_BSW\_00335, SRS\_BSW\_00350, SRS\_BSW\_00408, SRS\_BSW\_00410, SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00358, SRS\_BSW\_00414, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00003, SRS\_BSW\_00341, SRS\_BSW\_00334, SRS\_BSW\_00437, SRS\_BSW\_00439, SRS\_BSW\_00440, SRS\_SPAL\_12267, SRS\_SPAL\_12461, SRS\_SPAL\_12462, SRS\_SPAL\_12463, SRS\_SPAL\_12068, SRS\_SPAL\_12069, SRS\_SPAL\_12169, SRS\_SPAL\_12075, SRS\_SPAL\_12129, SRS\_SPAL\_12064, SRS\_SPAL\_12067, SRS\_SPAL\_12077, SRS\_SPAL\_12078,