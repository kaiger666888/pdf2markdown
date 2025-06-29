1 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

**Document Change History**

Changed

Variants

Runtime Error

TM\_E\_HARDWARE\_TIMER to

"configuration variants" from 10.2.1

Variants" to the table of the module

 Renamed "default error" to "development error"

Removed the definition of the

Added line "Supported Config

definition in 10.2.2 Tm Removed SWS\_Tm\_00058 Removed SRS\_BSW\_00326,

> SRS\_BSW\_00338, SRS\_BSW\_00376, SRS\_BSW\_00435, SRS\_BSW\_00436

Editorial changes

Editorial changes

Editorial changes

Initial Release

**Date Release Changed by Change Description**

**Document Title** Specification of Time

Service

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

2017-12-08 4.3.1 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 624

**Document Status** Final

**Part of Standard Release** 4.3.1

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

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

5 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

11 [Not applicable requirements.......................................................................](#page-51-0) 52

6 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

The Time Service Predef Timers are based on so-called "GPT Predef Timers", which

**Figure 1 – Architectural overview**

The Time Service module does not use and distribute all features of the GPT driver.

Several "timer types" - so called "Time Service Predef Timers" - are available, if

Each Predef Timer has a predefined tick duration (physical time unit) and a predefined number of bits (physical range). By this, compatibility of time based functionality is ensured for all platforms which support the required Predef Timers.

The Time Service module is not the top of a "Timer Stack".

are free running hardware timers, provided by the GPT driver.

supported by hardware and enabled by configuration.

<span id="page-5-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module "Time Service".

services for time based functionality. Use cases are:

Time measurement

Timeout supervision

Busy waiting

Time based state machine

This specification specifies the functionality, API and the configuration of the

The Time Service module is part of the Services Layer. The module provides

7 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

Services of the Time Service module may be used to measure CPU load and task load, because the services may be called in the PreTaskHook (and PostTaskHook)

The following Time Service Predef Timers are defined:

If a user wants to implement a time-based functionality, no user specific configuration of the Time Service module is necessary. The user can instantiate any timers (only limited by available memory) and can use the timer instances completely indepen-

The following time based services are provided ("…" means: extension on the left

All services are called by user (polling mode). Notifications are not supported.

For implementation of the Time Service module no interrupts are needed.

By using the Time Service module, execution time and cycle time of code can be

 Tm\_PredefTimer1us16bitType Tm\_PredefTimer1us24bitType Tm\_PredefTimer1us32bitType Tm\_PredefTimer100us32bitType

dently. So, hardware timers are reused.

 Tm\_ResetTimer… Tm\_GetTimeSpan… Tm\_ShiftTimer… Tm\_SyncTimer… Tm\_BusyWait…

The time services can be used in:

Cat2 interrupt service routines

Initialization phase

Tasks

OS hooks

<span id="page-6-0"></span>**1.1 Use cases**

Tasks

Functions

<span id="page-6-1"></span>**1.1.1 Time measurement**

Pieces of software

of the Operating System.

Time stamps can be generated.

measured, even run time and cycle time of:

Cat2 interrupt service routines

side):

8 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

<span id="page-7-0"></span>**1.1.2 Time based state machine**

 CPU speed Pipeline effects Cache effects

<span id="page-7-1"></span>**1.1.3 Timeout supervision and busy waiting**

"Time base state machine" means: State transitions depending on timing.

which are nearly independently from the cycle time of the calling task.

instructions" to implement timeout supervision or busy waiting.

intervals implemented in such a way are dependent on:

Access time to memory (bus width, wait states, ...)

Compiler version, compiler options, compiler optimizations

Interruption by Interrupt Service Routines

relating to the desired timing behavior, due to polling of time information.

By using the Time Service module, time based state machines can be implemented,

By using the Time Service module, errors and ambiguous behavior may be prevented in software modules by applying Predef Timers instead of "loops" or "nop

Using "loops" or "nop instructions" is a poor and critical design, because time

The user software has to ensure that the cycle time of the task is short enough

9 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

<span id="page-8-0"></span>**2 Acronyms, abbreviations and terms**

found in the official AUTOSAR glossary [\[8\].](#page-9-4)

nop No Operation

*Term Description*

Time Service Predef

Timer

*Description*

services.

*Acronym / Abbreviation*

Only a few acronyms and abbreviations are listed here which are helpful to understand this document or which have a local scope. Further information can be

**Table 1: Acronyms and abbreviations**

GPT Predef Timer A GPT Predef Timer is a free running up counter provided by the GPT driver.

Timer instance A timer instance is a data object of an API data type

Reference time The reference time is a time value stored for each timer instance. It's an

**Table 2: Terms**

GPT Predef Timer has predefined physical time unit and range.

Which GPT Predef Timer(s) are available depends on hardware (clock, hardware timers, prescaler, width of timer register, …) and configuration. A

A Time Service Predef Timer is a free running up counter with predefined physical time unit and range. The hardware timer functionality is based on the corresponding GPT Predef Timer. For each Predef Timer a set of API services is provided by the Time Service module. The user can instantiate any timers (only limited by available memory) and can use the instances

Tm\_PredefTimer…bitType, this means it is an instantiation of a Time Service Predef Timer on user software level. The user can instantiate any timers (only limited by available memory). The timer instances can be used completely independently of each other by methodes provided as API

implementation specific element of the API data types

The terms defined in the table below have a local scope within this document.

completely independently of each other.

Tm\_PredefTimer…bitType.

10 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

<span id="page-9-0"></span>**3 Related documentation**

[1] List of Basic Software Modules,

[2] Layered Software Architecture,

[4] Specification of Standard Types,

[5] Specification of Default Error Tracer,

[6] Specification of ECU Configuration,

AUTOSAR\_SRS\_TimeService.pdf

[7] Requirements on Time Service,

AUTOSAR\_TR\_Glossary.pdf

<span id="page-9-6"></span>[11] Specification of GPT Driver,

**3.3 Related specification**

<span id="page-9-4"></span>[8] Glossary,

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_StandardTypes.pdf

AUTOSAR\_SWS\_ DefaultErrorTracer.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

[9] Basic Software Module Description Template,

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_SWS\_GPTDriver.pdf

<span id="page-9-2"></span>**3.2 Related standards and norms**

<span id="page-9-3"></span>[12] IEC 7498-1 The Basic Model, IEC Norm, 1994

<span id="page-9-5"></span>[10] General Specification of Basic Software Modules,

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules,

<span id="page-9-1"></span>**3.1 Input documents** 

11 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[10\]](#page-9-5) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

BSW General), which is also valid for Time Service.

required specification for Time Service.

12 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

<span id="page-11-0"></span>**4 Constraints and assumptions**

Predef Timers) provided by the GPT Driver.

**No Standardized AUTOSAR Interfaces**

**4.3 Applicability to car domains**

**Functionality is based on HW timers which are not perhaps available**

The functionality of the Time Service module is based on hardware timers (GPT

Which GPT Predef Timer(s) can be enabled depends on clock and available timer hardware (prescaler, width of timer register). It is recommended to enable all GPT Predef Timers to ensure compatibility of time based functionality for all platforms.

In this specification no Standardized AUTOSAR Interfaces are defined. This means the services of the Time Service module are not accessible by AUTOSAR Software Components (SW-Cs) which are located above the RTE. In a further step (future AUTOSAR release/revision) the Standardized AUTOSAR Interfaces may be added

Because the Time Service module uses the GPT module to get the current time of a hardware timer both modules should run on the same BSW partition. If the Time Service module is used in systems with distributed BSW (e.g. in multi-core systems) it's recommended to have a functional cluster with a Time Service and GPT module

A master/satellite approach with GPT and Time Service master in one BSW partition and Time service satellite in another BSW partition seams not appropriate due to

in each BSW partition to prevent inter-partition communication.

<span id="page-11-1"></span>**4.1 Assumptions**

<span id="page-11-2"></span>No assumptions.

**4.2 Limitations**

to the specification.

**Multi Partition Support**

<span id="page-11-3"></span>performance reasons.

No restrictions.

13 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

**Figure 2 - Include file structure**

<span id="page-12-0"></span>**5 Dependencies to other modules**

This section describes the relations to other modules.

<span id="page-12-1"></span>driver, see [\[11\]](#page-9-6) (SWS GPT Driver).

**5.1 File structure**

<span id="page-12-2"></span>**5.1.1 Header file structure**

Tm\_MemMap.h

includes

SchM\_Tm.h

modules:

**GPT**:

The Time Service module has dependencies to the following other AUTOSAR

The functionality of the Time Service module is based on so called "GPT Predef Timers". A GPT Predef Timer is a free running up counter provided by the GPT

Tm.h Tm\_Cfg.h

Det.h

Std\_Types.h

Tm.c

Gpt.h

14 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

**[SWS\_Tm\_00061]** ⌈ The Tm.c file shall include Tm.h, Tm\_MemMap.h, SchM\_Tm.h,

**[SWS\_Tm\_00062]** ⌈ The Tm.h file shall include Tm\_Cfg.h and Std\_Types.h. ⌋

Gpt.h and Det.h. ⌋ (SRS\_BSW\_00300, SRS\_BSW\_00346)

(SRS\_BSW\_00300, SRS\_BSW\_00346, SRS\_BSW\_00381)

15 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

<span id="page-14-0"></span>**6 Requirements traceability**

SRS\_BSW\_00005 Modules of the µC

SRS\_BSW\_00006 The source code of software

SRS\_BSW\_00007 All Basic SW Modules

SRS\_BSW\_00009 All Basic SW Modules shall

SRS\_BSW\_00010 The memory consumption of

SRS\_BSW\_00159 All modules of the

SRS\_BSW\_00160 Configuration files of

SRS\_BSW\_00161 The AUTOSAR Basic

SRS\_BSW\_00162 The AUTOSAR Basic

SRS\_BSW\_00167 All AUTOSAR Basic

configuration

human beings

2012 Standard.

This chapter refers to input requirements specified in the SRS documents (Software

The table below lists links to specification items of the SWS document, which satisfy

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

Requirements Specifications) that are applicable for this software module.

the input requirements. Only functional requirements are referenced.

Abstraction Layer (MCAL) may not have hard coded

modules above the µC Abstraction Layer (MCAL) shall not be processor and

written in C language shall conform to the MISRA C

be documented according to

all Basic SW Modules shall be documented for a defined configuration for all

AUTOSAR Basic Software shall support a tool based

AUTOSAR Basic SW module shall be readable for

Software shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

Software shall provide a hardware abstraction layer

Software Modules shall provide configuration rules

horizontal interfaces

compiler dependent.

a common standard.

supported platforms.

**Requirement Description Satisfied by**

16 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

and constraints to enable

tested by a function defined in a common API in the

Components shall provide information about their dependency from faults, signal qualities, driver

is built inside the Basic Software Modules shall be compatible with the strategy

Software Modules shall be identified by an

Modules shall be compiler and platform independent

Modules shall not define global data in their header

Software Modules shall indicate all global data with read-only purposes by explicitly assigning the const

AUTOSAR Basic Software Modules shall be enumerated according

Software Modules shall check passed API parameters for validity

service routines and functions that are running in interrupt context shall be

files, but in the C file

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00025

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00061, SWS\_Tm\_00062

SWS\_Tm\_00007, SWS\_Tm\_00011, SWS\_Tm\_00017, SWS\_Tm\_00020,

SWS\_Tm\_00008, SWS\_Tm\_00012, SWS\_Tm\_00016, SWS\_Tm\_00018,

SWS\_Tm\_00021, SWS\_Tm\_00037

plausibility checks

SRS\_BSW\_00168 SW components shall be

Basis-SW

SRS\_BSW\_00170 The AUTOSAR SW

demands

SRS\_BSW\_00172 The scheduling strategy that

SRS\_BSW\_00300 All AUTOSAR Basic

SRS\_BSW\_00306 AUTOSAR Basic Software

SRS\_BSW\_00307 Global variables naming convention

SRS\_BSW\_00308 AUTOSAR Basic Software

SRS\_BSW\_00309 All AUTOSAR Basic

keyword

SRS\_BSW\_00312 Shared code shall be reentrant

SRS\_BSW\_00321 The version numbers of

specific rules

SRS\_BSW\_00323 All AUTOSAR Basic

SRS\_BSW\_00325 The runtime of interrupt

kept short

used in the system

unambiguous name

17 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

SRS\_BSW\_00328 All AUTOSAR Basic

SRS\_BSW\_00330 It shall be allowed to use

SRS\_BSW\_00331 All Basic Software Modules

SRS\_BSW\_00333 For each callback function it

SRS\_BSW\_00334 All Basic Software Modules

SRS\_BSW\_00335 Status values naming convention

SRS\_BSW\_00337 Classification of

SRS\_BSW\_00341 Module documentation shall

SRS\_BSW\_00342 It shall be possible to create

SRS\_BSW\_00344 BSW Modules shall support

SRS\_BSW\_00346 All AUTOSAR Basic

SRS\_BSW\_00347 A Naming seperation of

SRS\_BSW\_00348 All AUTOSAR standard

SRS\_BSW\_00353 All integer type definitions of

header

SRS\_BSW\_00357 For success/failure of an

SRS\_BSW\_00359 All AUTOSAR Basic

of module files

informations

development errors

or not

Software Modules shall avoid the duplication of code

macros instead of functions where source code is used

shall strictly separate error and status information

shall be specified if it is called from interrupt context

shall provide an XML file that contains the meta data

contains all needed

an AUTOSAR ECU out of modules provided as source code and modules provided as object code, even mixed

Software Modules shall provide at least a basic set

different instances of BSW drivers shall be in place

types and constants shall be placed and organized in a standard type header file

target and compiler specific scope shall be placed and organized in a single type

API call a standard return

Software Modules callback

type shall be defined

link-time configuration

and runtime is critical

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00030

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00031

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00061, SWS\_Tm\_00062

SWS\_Tm\_00008, SWS\_Tm\_00012, SWS\_Tm\_00038, SWS\_Tm\_00039, SWS\_Tm\_00043, SWS\_Tm\_00044, SWS\_Tm\_00048, SWS\_Tm\_00049, SWS\_Tm\_00053, SWS\_Tm\_00054,

18 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

functions shall avoid return types other than void if

Modules callback functions are allowed to have

standardized keywords of compiler specific scope shall be placed and organized in a compiler specific type and

Software Modules shall not return specific development error codes via the API

function of each AUTOSAR Basic Software Module shall be named according the

can return a module specific

parameters shall be placed into a separate configuration

achieved on object code basis in the stage after compiling and before linking

provide a function to read out the version information of a dedicated module

of the instances of BSW modules shall be done

provided exclusively for one module shall be separated into a dedicated header file

be initialized shall be

SRS\_BSW\_00417 Software which is not part of SWS\_Tm\_00059

defined convention

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00066

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00062

SWS\_Tm\_00059

SWS\_Tm\_00036

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

possible SRS\_BSW\_00360 AUTOSAR Basic Software

parameters

keyword header

SRS\_BSW\_00361 All mappings of not

SRS\_BSW\_00369 All AUTOSAR Basic

SRS\_BSW\_00373 The main processing

SRS\_BSW\_00377 A Basic Software Module

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type

SRS\_BSW\_00381 The pre-compile time

header file

SRS\_BSW\_00398 The link-time configuration is

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00413 An index-based accessing

SRS\_BSW\_00415 Interfaces which are

SRS\_BSW\_00416 The sequence of modules to

configurable

implementation

types

19 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

the SW-C shall report error events only after the DEM is

status information is done

AUTOSAR interfaces shall be describable with the means of the SW-C

processing functions shall not be allowed to enter a

description template shall provide means to model the defined trigger conditions of

data consistency of data which is shared between

defined and documented in the BSW module description

its main processing function(s) has to be executed in a specific order

SRS\_BSW\_00429 Access to OS is restricted SWS\_Tm\_00059

separate main processing functions for read/receive and write/transmit data path

are only allowed to be called from task bodies provided by the BSW Scheduler

provide the possibility to define RAM segments which are not to be initialized

invocation by the BSW module shall follow the signature provided by RTE

schedulable objects

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

SWS\_Tm\_00059

fully operational.

within the DEM

SRS\_BSW\_00422 Pre-de-bouncing of error

SRS\_BSW\_00423 BSW modules with

Template

SRS\_BSW\_00424 BSW module main

wait state

SRS\_BSW\_00425 The BSW module

SRS\_BSW\_00426 BSW Modules shall ensure

SRS\_BSW\_00427 ISR functions shall be

template

SRS\_BSW\_00428 A BSW module shall state if

or sequence

SRS\_BSW\_00432 Modules should have

SRS\_BSW\_00433 Main processing functions

SRS\_BSW\_00437 Memory mapping shall

SRS\_BSW\_00439 Enable BSW modules to handle interrupts

SRS\_BSW\_00440 The callback function

during startup

BSW modules

SWS\_Tm\_00032, SWS\_Tm\_00033, SWS\_Tm\_00034, SWS\_Tm\_00035, SWS\_Tm\_00038, SWS\_Tm\_00039, SWS\_Tm\_00040, SWS\_Tm\_00041, SWS\_Tm\_00042, SWS\_Tm\_00043, SWS\_Tm\_00044, SWS\_Tm\_00045, SWS\_Tm\_00046, SWS\_Tm\_00047, SWS\_Tm\_00048, SWS\_Tm\_00049, SWS\_Tm\_00050, SWS\_Tm\_00051, SWS\_Tm\_00052, SWS\_Tm\_00053, SWS\_Tm\_00054, SWS\_Tm\_00055,

SWS\_Tm\_00001, SWS\_Tm\_00002, SWS\_Tm\_00003, SWS\_Tm\_00004,

SWS\_Tm\_00038, SWS\_Tm\_00043,

SWS\_Tm\_00009, SWS\_Tm\_00039, SWS\_Tm\_00044, SWS\_Tm\_00049,

SWS\_Tm\_00006, SWS\_Tm\_00013, SWS\_Tm\_00040, SWS\_Tm\_00045,

SWS\_Tm\_00019, SWS\_Tm\_00041, SWS\_Tm\_00046, SWS\_Tm\_00051,

SWS\_Tm\_00022, SWS\_Tm\_00023, SWS\_Tm\_00024, SWS\_Tm\_00042,

SWS\_Tm\_00005, SWS\_Tm\_00057

SWS\_Tm\_00026, SWS\_Tm\_00027

SWS\_Tm\_00048, SWS\_Tm\_00053

SWS\_Tm\_00050, SWS\_Tm\_00055

SWS\_Tm\_00047, SWS\_Tm\_00052

SWS\_Tm\_00056

SWS\_Tm\_00054

SWS\_Tm\_00056

20 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

to invoke servers via

Timers shall be supported by the Time Service module

shall be used as time base for the Predef Timers of the

shall make it possible to configure which Predef

shall provide a synchronous service to reset a timer

shall provide a synchronous service to get the time span

shall provide a synchronous service to shift the reference time of a timer instance

shall provide a synchronous service to synchronize two

shall provide a synchronous service with tick duration 1µs to perform busy waiting

Time Service module

Timers are enabled

Rte\_Call API SRS\_Tm\_00001 Different types of Predef

SRS\_Tm\_00002 The GPT Predef Timers

SRS\_Tm\_00003 The Time Service module

SRS\_Tm\_00004 The Time Service module

instance

SRS\_Tm\_00005 The Time Service module

SRS\_Tm\_00006 The Time Service module

SRS\_Tm\_00007 The Time Service module

SRS\_Tm\_00008 The Time Service module

by polling

timer instances

21 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

Each Time Service Predef Timer has its own set of API services, due to performance reasons, especially for the 1µs timers. The services provide "simple" functionalitiy like

The functionality of the Time Service module is based on so called "GPT Predef

A Time Service Predef Timer is based on the corresponding GPT Predef Timer.

**Tick duration**

1 µs

Tm\_PredefTimer1us24bitType 16777215 24 bit 16 s Tm\_PredefTimer1us32bitType 4294967295 32 bit 71 minutes Tm\_PredefTimer100us32bitType 100 µs 4294967295 32 bit 4.9 days

**Table 3 - Characteristics of Time Service Predef Timers**

A timer instance can be created by defining a data object (RAM data) of a "Time

The data type (and so the timer instance) contains a so called "reference time". This

The detailed definition of the data types is out of scope of this specification, because

the structure element(s) shall not be used outside the Time Service module.

uint32 ui32RefTime; /\* Reference time of the timer \*/

Tm\_PredefTimer1us32bitType Timer1; /\* Define timer instance \*/

**Maximum tick value**

**Number of bits**

65535 16 bit 65 ms

**Maximum time span** (circa values)

For each Time Service Predef Timer a data type is defined.

<span id="page-20-0"></span>**7 Functional specification**

<span id="page-20-2"></span><span id="page-20-1"></span>**7.1 General behavior**

**7.1.1 GPT Predef Timers**

**Data type name of** 

typedef struct

{

a stopwatch:

 ResetTimer GetTimeSpan

**Time Service Predef Timer**

Tm\_PredefTimer1us16bitType

Service Predef Timer data type", for example:

reference time is necessary for some API services.

Example for data type Tm\_PredefTimer1us32bitType:

} Tm\_PredefTimer1us32bitType;

<span id="page-20-3"></span>Timers", see [\[11\]](#page-9-6) (SWS GPT Driver).

**7.1.2 Time Service Predef Timers**

22 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

Each service has at least one parameter (e.g. TimerPtr), which is a pointer to a timer

**[SWS\_Tm\_00001]** ⌈ The Time Service module shall use the GPT driver service Gpt\_GetPredefTimerValue to get the current time value for the desired Predef

**[SWS\_Tm\_00002]** ⌈ The "1us16bit" functions shall use the Timer GPT\_PREDEF\_TIMER\_1US\_16BIT as time base if a time base is needed. ⌋

**[SWS\_Tm\_00003]** ⌈ The "1us24bit" functions shall use the Timer GPT\_PREDEF\_TIMER\_1US\_24BIT as time base if a time base is needed. ⌋

**[SWS\_Tm\_00004]** ⌈ The "1us32bit" functions shall use the Timer GPT\_PREDEF\_TIMER\_1US\_32BIT as time base if a time base is needed. ⌋

**[SWS\_Tm\_00005]** ⌈ The "100us32bit" functions shall use the Timer GPT\_PREDEF\_TIMER\_100US\_32BIT as time base if a time base is needed. ⌋

The measurable time span is restricted to the maximum value of the corresponding GPT Predef Timer. A wrap-around of a timer is handled by the GetTimeSpan

The diagram ["Free running up counter"](#page-22-0) below shows the general behaviour of a free running up counter provided by the GPT driver. The services Tm\_ResetTimer… and

Tm\_GetTimeSpan… are used to measure three time spans, as example.

An example for a "1us16bit" function is: Tm\_ResetTimer1us16bit

 ShiftTimer SyncTime

BusyWait (only for 1µs timers)

instance defined on user software level.

The service names are built of two parts:

Timer. ⌋ (SRS\_Tm\_00002)

(SRS\_Tm\_00002)

(SRS\_Tm\_00002)

(SRS\_Tm\_00002)

(SRS\_Tm\_00002)

<span id="page-21-0"></span>**7.1.3 Maximal measurable time span**

functions, see [SWS\\_Tm\\_00010.](#page-25-1)

This chapter has to be considered on user software level.

Part1: what to do, e.g. Tm\_ResetTimer

Part2: which Predef Timer type is used, e.g. 1us32bit

Example of service name: Tm\_ResetTimer1us32bit

t

Tm\_GetTimeSpan… <sup>3</sup>

23 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

<span id="page-22-0"></span>**Figure 3 – Free running up counter**

Tm\_GetTimeSpan… <sup>2</sup>

By calling Tm\_ResetTimer… the current time of the related GPT Predef Timer is

By calling Tm\_GetTimeSpan… the time difference between the current time and the

it is not possible to calculate the correct time span, because the maximum time span is exceeded. It is not possible to detect such an exceeding. This is not a fault of this specification, it's a logical consequence caused by the technical principle. See also

To ensure correct behavior under every possible circumstance, the user of the

whether an interrupt or resource lock is necessary on user software level

reference time is calculated and delivered. For details see chapter [7.1.7.](#page-25-0)

["Unintentional behaviour of BusyWait services"](#page-28-0) in chapter [7.1.10.1.](#page-28-0)

whether the user software is tolerant of such problems

stored as a reference time. For details see chapter [7.1.6.](#page-24-1)

Tm\_GetTimeSpan… <sup>1</sup>

For:

For:

 Tm\_GetTimeSpan… <sup>1</sup> Tm\_GetTimeSpan… <sup>2</sup>

Tm\_GetTimeSpan… <sup>3</sup>

GetTimeSpan service has to check:

the task scheduling

which Predef Timer is required/sufficient

the time span will be calculated correctly.

Tm\_ResetTimer…

timer value

reference time

current time <sup>2</sup>

0

current time <sup>1</sup>

current time <sup>3</sup>

max. value

Comment

[Time quantization](#page-23-1)  [example diagram](#page-23-1)

<sup>1</sup>and <sup>2</sup>)

time in µs

24 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

In the example diagram above both calls of Tm\_GetTimeSpan1us32bit (

4 5 6 7 8 9

Tm\_GetTimeSpan1us32bit <sup>1</sup>

deliver the value 1, this means 1µs.

Tm\_ResetTimer1us32bit <sup>1</sup>

5

4

3

6

7

8

9

quantized time in µs ticks

<span id="page-23-1"></span>**Figure 4 – Time quantization example diagram**

Tm\_ResetTimer1us32bit <sup>2</sup>

<span id="page-23-0"></span>**7.1.4 Time quantization error**

Value delivered by GetTimeSpan function

Value Tick duration

For example:

This chapter has to be considered on user software level.

values delivered by the GetTimeSpan functions.

The theory of quantization error has to be considered at using/interpretation of the

1 µs nearly 0 µs nearly 2 µs See figure

Real time maximum

10 11 12

Tm\_GetTimeSpan1us32bit <sup>2</sup>

The value delivered by a GetTimeSpan function has an accuracy of +/- 1 tick.

Real time minimum

3400 µs nearly 3399 µs nearly 3401 µs 56 100µs nearly 5500 µs nearly 5700 µs

25 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

Depending on points in time the calls of Tm\_ResetTimer1us32bit and Tm\_GetTimeSpan1us32bit occur, the real time span can be in a range nearly 0µs

n+1 ticks must be observed by user software to ensure that an interval of at least n

If short time spans shall be measured on user software level, the execution times of the Tm services and the underlying GPT driver services shall be short enough

Realization of related GPT Predef Timer, see chapter GPT Predef Timer in [\[11\]](#page-9-6)

**[SWS\_Tm\_00006]** ⌈ The ResetTimer functions shall reset the timer instance passed by the parameter TimerPtr. This means, the reference time of the timer instance shall be set to the current time of the related GPT Predef Timer. ⌋ (SRS\_Tm\_00006)

**[SWS\_Tm\_00007]** ⌈ The ResetTimer functions shall be reentrant, if the timer

**[SWS\_Tm\_00008]** ⌈ If development error detection for the Time Service module is

If the pointer parameter is a null pointer, the ResetTimer functions shall raise the error TM\_E\_PARAM\_POINTER and shall return E\_NOT\_OK. ⌋ (SRS\_BSW\_00369,

The user has to check whether the execution times are sufficient for his use case.

The service ResetTimer resets a timer instance from user point of view.

An example for a ResetTimer function is: Tm\_ResetTimer1us32bit

instances used in concurrent calls are different. ⌋ (SRS\_BSW\_00312)

If a GetTimeSpan function is used to check a minimum time, e.g. for:

For busy waiting please use the BusyWait services, see chapter [7.1.10](#page-27-0)

<span id="page-24-0"></span>**7.1.5 Execution times of services / measurement of short time spans**

to nearly 2µs.

Timeout supervision

ticks has passed, see also [SWS\\_Tm\\_00024.](#page-27-1)

related to the time spans to be measured.

The execution times are dependent on:

 Implementation CPU speed

(SWS GPT Driver)

<span id="page-24-1"></span>**7.1.6 Service ResetTimer**

enabled:

SRS\_BSW\_00323)

This chapter has to be considered on user software level.

Busy waiting

26 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

**[SWS\_Tm\_00011]** ⌈ The GetTimeSpan functions shall be fully reentrant, this means

**[SWS\_Tm\_00012]** ⌈ If development error detection for the Time Service module is enabled: If a pointer parameter is a null pointer, the GetTimeSpan functions shall

**[SWS\_Tm\_00065]** ⌈ When an error is detected and the parameter TimeSpanPtr is not a null pointer, the GetTimeSpan functions shall deliver the time span "0". ⌋ ()

This is to achieve defined (repeatable) behavior on user software level, even if the

raise the error TM\_E\_PARAM\_POINTER and shall return E\_NOT\_OK. ⌋

<span id="page-25-0"></span>**7.1.7 Service GetTimeSpan**

software level, see chapter [7.1.3.](#page-21-0)

than value of reference time. ⌋ ()

using/interpretation of the values, see chapter [7.1.4.](#page-23-0)

(SRS\_Tm\_00005)

Note:

Note:

Hint:

For 16bit timer:

For 24bit timer:

For 32bit timer:

Note:

An example for a GetTimeSpan function is: Tm\_GetTimeSpan1us32bit

**[SWS\_Tm\_00009]** ⌈ The GetTimeSpan functions shall calculate and deliver the time difference between the current time and the reference time of the timer instance. ⌋

The restriction of maximal measurable time span has to be considered on user

Because the GetTimeSpan functions deliver time differences as integer values, the theory of quantization error has to be considered on user software level at

<span id="page-25-1"></span>**[SWS\_Tm\_00010]** ⌈ The GetTimeSpan functions shall perform proper wrap-around handling at subtraction (current time - reference time), if value of current time is less

Proper wrap-around handling can be achieved e.g. by following C code:

ui16TimeSpan = (uint16)(ui16CurrentTime - TimerPtr->ui16RefTime);

ui32TimeSpan = (uint32)(ui32CurrentTime - TimerPtr->ui32RefTime) & (uint32)0x00FFFFFFu;

ui32TimeSpan = (uint32)(ui32CurrentTime - TimerPtr->ui32RefTime;

even for the same timer instance. ⌋ (SRS\_BSW\_00312)

(SRS\_BSW\_00369, SRS\_BSW\_00323 )

return value (E\_OK, E\_NOT\_OK) is not used.

27 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

**[SWS\_Tm\_00019]** ⌈ The SyncTimer functions shall synchronize two timer instances. This means, the reference time of the destination timer instance shall be set to the

<span id="page-26-0"></span>**7.1.8 Service ShiftTimer**

maximum value of the timer. ⌋ ()

Hint:

For 16bit timer:

For 24bit timer:

For 32bit timer:

(SRS\_BSW\_00323)

<span id="page-26-1"></span>**7.1.9 Service SyncTimer**

An example for a ShiftTimer function is: Tm\_ShiftTimer1us32bit

Proper wrap-around handling can be achieved e.g. by following C code:

TimerPtr->ui16RefTime = (uint16)(TimerPtr->ui16RefTime

TimerPtr->ui32RefTime = (uint32)(TimerPtr->ui32RefTime + TimeValue) & (uint32)0x00FFFFFFu;

TimerPtr->ui32RefTime = (uint32)(TimerPtr->ui32RefTime

**[SWS\_Tm\_00015]** ⌈ The ShiftTimer functions with range 24bit shall limit the value of

**[SWS\_Tm\_00016]** ⌈ If development error detection for the Time Service module is enabled: If the value of the parameter TimeValue is greater than 0xFFFFFF, the ShiftTimer functions with range 24bit shall raise the error TM\_E\_PARAM\_VALUE. ⌋

**[SWS\_Tm\_00018]** ⌈ If development error detection for the Time Service module is enabled: If the pointer parameter is a null pointer, the ShiftTimer functions shall raise

**[SWS\_Tm\_00017]** ⌈ The ShiftTimer functions shall be reentrant, if the timer

instances used in concurrent calls are different. ⌋ (SRS\_BSW\_00312)

An example for a "SyncTimer" function is: Tm\_SyncTimer1us32bit

reference time of the source timer instance. ⌋ (SRS\_Tm\_00007)

the error TM\_E\_PARAM\_POINTER. ⌋ (SRS\_BSW\_00323)

time of the timer instance. ⌋ (SRS\_Tm\_00006)

+ TimeValue);

+ TimeValue;

the parameter TimeValue to 0xFFFFFF. ⌋ ()

**[SWS\_Tm\_00013]** ⌈ The ShiftTimer functions shall shift the reference time of the timer instance. This means, the value TimeValue shall be added to the reference

**[SWS\_Tm\_00014]** ⌈ The ShiftTimer functions shall perform proper wrap-around handling at adding (reference time + TimeValue), if the sum is greater than the

28 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

**[SWS\_Tm\_00066]** ⌈ When an error is detected, the BusyWait functions shall return

**[SWS\_Tm\_00020]** ⌈ The SyncTimer functions shall be reentrant, if the destination

**[SWS\_Tm\_00021]** ⌈ If development error detection for the Time Service module is enabled: If a pointer parameter is a null pointer, the SyncTimer functions shall raise

The service BusyWait performs busy waiting (active waiting) by polling with a guaranteed minimum waiting time. The BusyWait service should be used instead of own implementations on user software level to avoid risks of bad implementations.

"loops" or "nop instructions" are used instead of hardware timers, see chapter

The specification of the BusyWait functions considers the theory of quantization

Because the BusyWait service is based on polling, the user of the BusyWait service

The service is available for Predef Timers with tick duration 1µs. The waiting time is

**[SWS\_Tm\_00022]** ⌈ The BusyWait functions shall perform busy waiting for the

**[SWS\_Tm\_00023]** ⌈ The BusyWait functions shall not disable the interrupts. This means the real waiting time may be greater than the desired waiting time. ⌋

<span id="page-27-1"></span>**[SWS\_Tm\_00024]** ⌈ The BusyWait functions shall guarantee the minimum waiting. This means, n+1 ticks must be observed to ensure that an interval of at least n ticks

minimum time passed by the parameter WaitingTimeMin.⌋ (SRS\_Tm\_00008)

is responsible for avoiding unintentional behaviour, see chapter [7.1.10.1.](#page-28-0)

restricted to 8 bits (255µs) to prevent long time blocking of code execution.

An example for a BusyWait function is: Tm\_BusyWait1us32bit

**[SWS\_Tm\_00025]** ⌈ The BusyWait functions shall be reentrant. ⌋

E\_NOT\_OK and shall abort "waiting" immediately. ⌋ (SRS\_BSW\_00369)

timer instances used in concurrent calls are different. ⌋ (SRS\_BSW\_00312 )

<span id="page-27-0"></span>the error TM\_E\_PARAM\_POINTER. ⌋ (SRS\_BSW\_00323)

minimum waiting time is not guaranteed

**7.1.10 Service BusyWait**

Risks may be:

Note:

Note:

[1.1.3](#page-7-1)

(SRS\_Tm\_00008)

(SRS\_BSW\_00312)

has passed. ⌋ (SRS\_Tm\_00008)

error, see chapter [7.1.4.](#page-23-0)

29 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

<span id="page-28-0"></span>**7.1.10.1 Unintentional behaviour of BusyWait services**

Because the BusyWait services are based on polling, the user of a BusyWait service

65535 65535 Task still in state Ready, wrap-around of timer value with next tick

(Tm\_BusyWait1us16bit, Tm\_BusyWait1us24bit, Tm\_BusyWait1us32bit)

By using the service Tm\_BusyWait1us32bit a problem as described above can only occur, if a task which calls the busy wait service is preempted (not executed, in state

The Time Service module allows to configure which Predef Timers are enabled, see

**[SWS\_Tm\_00026]** ⌈ For each Predef Timer enabled by configuration the following set of API services shall be available: ResetTimer, GetTimeSpan, ShiftTimer,

**[SWS\_Tm\_00027]** ⌈ For each Predef Timer with tick duration 1µs enabled by

configuration the API service BusyWait shall be available. ⌋ (SRS\_Tm\_00003).

Example of configuration parameter: TmEnablePredefTimer1us16bit .

To ensure correct behavior under every possible circumstance, the user of the

whether an interrupt or resource lock is necessary on user software level

Tm\_BusyWait1us16bit(50); /\* Wait for 50us \*/

**Problem**: Busy wait service does not return although 65559µs

(> 50µs) elapsed since calling.

This chapter has to be considered on user software level.

**Action**

0 0 Task is in state Running

2 2 Task goes in state Ready

65559 23 Task goes in state Running again.

whether the user software is tolerant of such problems

21055 21055 Task still in state Ready

65536 0 Task still in state Ready

which Busy wait service is required/sufficient

Call of service

is responsible for avoiding unintentional behaviour.

Example of unintentional behaviour:

**16-bit base timer value in µs**

BusyWait service has to check:

<span id="page-28-1"></span>Ready) for more than 71 minutes.

**7.1.11 Configuration of API services**

configuration parameters in chapter 10.

SyncTimer. ⌋ (SRS\_Tm\_00003).

the task scheduling

**Elapsed time in µs**

30 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

(void)**Tm\_GetTimeSpan1us24bit**(&TimerTask100ms, &RunTimeTask100ms\_us);

<span id="page-29-0"></span>**7.2 Module initialization**

There is no requirement for an init function (Tm\_Init).

<span id="page-29-1"></span>For development error detection, please refer to chapter [7.6.](#page-33-3)

Sometimes execution time of code shall be measured.

(void)**Tm\_ResetTimer1us24bit**(&TimerIsr1);

(void)**Tm\_ResetTimer1us24bit**(&TimerTask100ms);

ensured by the GPT driver, see chapter [7.1.1.](#page-20-2)

**7.3 Sample code of use cases**

<span id="page-29-2"></span>described in chapter [1.1.](#page-6-0)

**7.3.1 Time measurement**

Sample code:

ISR(Isr1)

/\* Code \*/

TASK(Task100ms)

/\* Code \*/

(void)TerminateTask();

{

}

{

}

#include "Os.h" #include "**Tm.h**"

No variables (e.g. states) or hardware resources have to be initialized by the Time Service module. All GPT Predef Timers required by the Time Service module (assumed to be configured correct) run automatically whenwever possible. This is

This chapter contains example code of use cases in addition to the use cases

**Tm\_PredefTimer1us24bitType TimerIsr1;** /\* Define timer instance \*/ **Tm\_PredefTimer1us24bitType TimerTask100ms;** /\* Define timer instance \*/ uint32 RunTimeIsr1\_us; /\* Gross runtime of Isr1 \*/ uint32 RunTimeTask100ms\_us; /\* Gross runtime of Task100ms \*/

(void)**Tm\_GetTimeSpan1us24bit**(&TimerIsr1, &RunTimeIsr1\_us);

31 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

By implementing a time based state machine it is possible to realize time based

static **Tm\_PredefTimer1us24bitType** Timer**;** /\* Define timer instance \*/

uint32 WaitingTime1\_us = 500000u; /\* 500ms \*/ uint32 WaitingTime2\_us = 250000u; /\* 250ms \*/

(void)**Tm\_GetTimeSpan1us24bit**(&Timer, &Time\_us);

**Tm\_ShiftTimer1us24bit**(&Timer, WaitingTime1\_us);

(void)**Tm\_GetTimeSpan1us24bit**(&Timer, &Time\_us);

**Tm\_ShiftTimer1us24bit**(&Timer, WaitingTime2\_us);

(void)**Tm\_ResetTimer1us24bit**(&Timer);

if (Time\_us >= WaitingTime1\_us)

if (Time\_us >= WaitingTime2\_us)

functionality nearly independently from the cycle time of the calling task.

<span id="page-30-0"></span>**7.3.2 Time based state machine**

Sample code:

#include "Os.h" #include "**Tm.h**"

TASK(Task5ms)

switch (State)

case MY\_INIT:

case MY\_WAIT1:

case MY\_WAIT2:

uint32 Time\_us;

/\* Action ... \*/

State = MY\_WAIT1;

(void)TerminateTask();

uint32 Time\_us;

/\* Action ... \*/

State = MY\_WAIT2;

break;

State = MY\_WAIT1;

{

{

{

}

{

{

 } break;

}

{

{

 } break;

 } }

}

#define MY\_INIT 0 #define MY\_WAIT1 1 #define MY\_WAIT2 2

uint8\_least State = MY\_INIT;

32 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

In case of hardware accessing MCAL driver, sometimes it is necessary that a

hardware reaction is expected within certain but short time frame.

**Tm\_PredefTimer1us32bitType** Timer1; /\* Define timer instance \*/

<span id="page-31-0"></span>**7.3.3 Timeout supervision**

Sample code:

{

 do {

}

{

{

{

}

{

);

Sample code:

 /\* Code \*/ switch(OpMode)

 /\* Code \*/ break;

/\* Code \*/

#include "**Tm.h**"

<span id="page-31-1"></span>**7.3.4 Busy waiting**

but short time frame shall elapse.

case CANIF\_TRCV\_MODE\_NORMAL:

case CANIF\_TRCV\_MODE\_SLEEP:

#include "**Tm.h**"

#include "Register.h"

uint16 StatusRegisterBit0; uint32 TimeElapsed\_us;

void SampleFunction(void)

(void)**Tm\_ResetTimer1us32bit**(&Timer1);

StatusRegisterBit0 = HW\_STATUS\_REG & 0x0001u;

Std\_ReturnType CanTrcv\_SetOpMode(uint8 Transceiver,

CanIf\_TrcvModeType OpMode)

(void)**Tm\_GetTimeSpan1us32bit**(&Timer1, &TimeElapsed\_us);

&& (TimeElapsed\_us <= 40) /\* Timeout 40us \*/

} while ( (StatusRegisterBit0 != 0x0001u) /\* Wait until bit 0 is set\*/

In case of hardware accessing MCAL driver, sometimes it is necessary that a certain

33 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

timer failed Runtime TM\_E\_HARDWARE\_TIMER 0x03

*Type of error Relevance Related error code Value [hex]*

**[SWS\_Tm\_00028]** ⌈ The following errors shall be detectable by the Time Service

invalid pointer Development TM\_E\_PARAM\_POINTER 0x01

invalid value Development TM\_E\_PARAM\_VALUE 0x02

**[SWS\_Tm\_00030]** ⌈ Additional errors that are detected because of specific implementation shall be added in the specific implementation specification. The classification and enumeration shall be compatible to the errors listed. ⌋

*Type of error Relevance Related error code Value [hex]*

SetPinEnableHigh();

SetPinEnableLow();

 /\* Code \*/ break;

 /\* Code \*/ break;

**7.4 Version check**

**7.5 Error classification**

<span id="page-32-2"></span>**7.5.1 Development Errors**

API parameter checking:

API parameter checking:

<span id="page-32-3"></span>(SRS\_BSW\_00337)

**[SWS\_Tm\_00067]**⌈

**7.5.2 Runtime Errors**

Access to underlying hardware

⌋ ()

⌋ ()

/\* Code \*/

}

{

 } }

<span id="page-32-0"></span>}

(void)**Tm\_BusyWait1us32bit**(50);

case CANIF\_TRCV\_MODE\_STANDBY:

/\* Busy waiting: 50us (for TJA1054: at least 50us) \*/

<span id="page-32-1"></span>Please refer to chapter "Version Check" in *SWS\_BSWGeneral.*

module depending on its build version (development / production):

34 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

<span id="page-33-0"></span>**7.5.3 Transient Faults**

<span id="page-33-1"></span>There are no transient faults.

**7.5.4 Production Errors**

**7.6 Error detection**

differently / more in detail. ⌋ ()

TM\_E\_HARDWARE\_TIMER. ⌋ ()

<span id="page-33-4"></span>**7.7 Error notification**

**7.5.5 Extended Production Errors**

<span id="page-33-3"></span>There are no extended production errors.

<span id="page-33-2"></span>No production errors are defined for the Time Service module.

Please refer to chapter "Error detection" in *SWS\_BSWGeneral.*

Please refer to chapter "Error notification" in *SWS\_BSWGeneral.*

**[SWS\_Tm\_00063]** ⌈ When an error occurs the corresponding Time Service function shall return without any action, unless it is specified for the specific function

**[SWS\_Tm\_00064]** ⌈ If the underlying GPT driver service returns E\_NOT\_OK, the functions ResetTimer, GetTimeSpan and BusyWait shall raise the error

35 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

<span id="page-34-0"></span>**8 API specification**

*Module Imported Type* Gpt Gpt\_PredefTimerType Std\_Types Std\_ReturnType

In this chapter all types included from the following files are listed:

Std\_VersionInfoType

<span id="page-34-1"></span>**8.1 Imported types**

**[SWS\_Tm\_00031]** ⌈

<span id="page-34-2"></span>⌋ (SRS\_BSW\_00348)

**[SWS\_Tm\_00032]** ⌈

<span id="page-34-4"></span>⌋ (SRS\_Tm\_00001)

**[SWS\_Tm\_00033]** ⌈

<span id="page-34-5"></span>⌋ (SRS\_Tm\_00001)

**[SWS\_Tm\_00034]** ⌈

⌋ (SRS\_Tm\_00001)

*Type:* Structure

*Type:* Structure

**8.2 Type Definitions**

*Type:* Structure

<span id="page-34-3"></span>**8.2.1 Tm\_PredefTimer1us16bitType**

*Range:* Implementation specific.

**8.2.2 Tm\_PredefTimer1us24bitType**

*Range:* Implementation specific.

**8.2.3 Tm\_PredefTimer1us32bitType**

*Range:* Implementation specific.

*Name:* Tm\_PredefTimer1us16bitType

*Name:* Tm\_PredefTimer1us24bitType

*Name:* Tm\_PredefTimer1us32bitType

*Description:* Data type of Time Service Predef Timer 1us16bit.

*Description:* Data type of Time Service Predef Timer 1us24bit.

*Description:* Data type of Time Service Predef Timer 1us32bit.

The structure contains the reference time.

The structure contains the reference time.

The structure contains the reference time.

36 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

*Parameters (out):* TimerPtr Pointer to a timer instance defined by the user.

Tm\_PredefTimer1us16bitType\* TimerPtr

<span id="page-35-0"></span>**8.2.4 Tm\_PredefTimer100us32bitType**

*Range:* Implementation specific.

*Name:* Tm\_PredefTimer100us32bitType

*Description:* Data type of Time Service Predef Timer 100µs32bit.

The structure contains the reference time.

Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out):* VersionInfoPtr Pointer to where to store the version information of this module.

**[SWS\_Tm\_00037]** ⌈ If development error detection for the Time Service module is

enabled: If the parameter VersionInfoPtr is a null pointer, the function

Tm\_GetVersionInfo shall raise the error TM\_E\_PARAM\_POINTER. ⌋

**[SWS\_Tm\_00035]** ⌈

<span id="page-35-1"></span>⌋ (SRS\_Tm\_00001)

**[SWS\_Tm\_00036]** ⌈

*Service ID[hex]:* 0x1

*Return value:* None

⌋ **(SRS\_BSW\_00407)** 

(SRS\_BSW\_00323)

**[SWS\_Tm\_00038]** ⌈

*Service ID[hex]:* 0x2

*Parameters (in):* None

*Parameters (inout):*

*Sync/Async:* Synchronous

<span id="page-35-3"></span>**8.3.2 Tm\_ResetTimer1us16bit**

*Service name:* Tm\_ResetTimer1us16bit

)

None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

*Type:* Structure

**8.3 Function definitions**

*Service name:* Tm\_GetVersionInfo

)

None

*Description:* Returns the version information of this module.

*Syntax:* Std\_ReturnType Tm\_ResetTimer1us16bit(

*Reentrancy:* Reentrant but not for the same timer instance

*Syntax:* void Tm\_GetVersionInfo(

<span id="page-35-2"></span>**8.3.1 Tm\_GetVersionInfo**

Std\_ReturnType E\_OK: The underlying GPT driver service has returned E\_OK and no development error has been detected

const Tm\_PredefTimer1us16bitType\* TimerPtr,

Std\_ReturnType E\_OK: The underlying GPT driver service has returned E\_OK and no development error has been detected

> E\_NOT\_OK: The underlying GPT driver service has returned E\_NOT\_OK, or a development error has been detected

> E\_NOT\_OK: The underlying GPT driver service has returned E\_NOT\_OK, or a development error has been detected

37 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

Tm\_PredefTimer1us16bitType\* TimerPtr,

TimerPtr Pointer to a timer instance defined by the user.

*Return value:*

**[SWS\_Tm\_00039]** ⌈

*Service ID[hex]:* 0x3

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.3.4 Tm\_ShiftTimer1us16bit**

*Service name:* Tm\_ShiftTimer1us16bit

)

<span id="page-36-2"></span>⌋ **(SRS\_Tm\_00001, SRS\_Tm\_00006)** 

*Service name:* Tm\_SyncTimer1us16bit

**8.3.5 Tm\_SyncTimer1us16bit**

*Syntax:* void Tm\_ShiftTimer1us16bit(

**[SWS\_Tm\_00040]** ⌈

*Service ID[hex]:* 0x4

*Parameters (out):* None *Return value:* None

**[SWS\_Tm\_00041]** ⌈

*Parameters (inout):*

*Sync/Async:* Synchronous

*Description:* Resets a timer instance (user point of view). ⌋ **(SRS\_Tm\_00001, SRS\_Tm\_00004, SRS\_BSW\_00369)** 

*Syntax:* Std\_ReturnType Tm\_GetTimeSpan1us16bit(

uint16\* TimeSpanPtr

*Parameters (in):* TimerPtr Pointer to a timer instance defined by the user.

*Parameters (out):* TimeSpanPtr Pointer to time span destination data in RAM

*Description:* Delivers the time difference (current time - reference time).

<span id="page-36-1"></span>⌋ **(SRS\_Tm\_00001, SRS\_Tm\_00005, SRS\_BSW\_00369)** 

uint16 TimeValue

*Parameters (in):* TimeValue Time value in µs, the reference time has to be shifted.

*Reentrancy:* Reentrant but not for the same timer instance

*Description:* Shifts the reference time of the timer instance.

<span id="page-36-0"></span>**8.3.3 Tm\_GetTimeSpan1us16bit**

*Service name:* Tm\_GetTimeSpan1us16bit

)

None

38 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

Tm\_PredefTimer1us24bitType\* TimerPtr

*Syntax:* void Tm\_SyncTimer1us16bit(

*Reentrancy:* Reentrant but not for the same destination timer instance

*Parameters (in):* TimerSrcPtr Pointer to the source timer instance defined by the user.

*Parameters (out):* TimerDstPtr Pointer to the destination timer instance defined by the user.

)

None

<span id="page-37-0"></span>⌋ **(SRS\_Tm\_00001, SRS\_Tm\_00007)** 

*Service name:* Tm\_BusyWait1us16bit

)

None

⌋ **(SRS\_Tm\_00001, SRS\_Tm\_00008)** 

**8.3.7 Tm\_ResetTimer1us24bit**

*Service name:* Tm\_ResetTimer1us24bit

)

*Syntax:* Std\_ReturnType Tm\_ResetTimer1us24bit(

*Reentrancy:* Reentrant but not for the same timer instance

**[SWS\_Tm\_00043]** ⌈

*Service ID[hex]:* 0x7

*Parameters (in):* None

*Sync/Async:* Synchronous

**8.3.6 Tm\_BusyWait1us16bit**

*Description:* Synchronizes two timer instances.

*Syntax:* Std\_ReturnType Tm\_BusyWait1us16bit(

uint8 WaitingTimeMin

*Parameters (in):* WaitingTimeMin Minimum waiting time in microseconds.

*Description:* Performs busy waiting by polling with a guaranteed minimum waiting time.

Because the BusyWait service is based on polling, the user of the BusyWait service is responsible for avoiding unintentional behaviour, see chapter [7.1.10](#page-27-0) [Service](#page-27-0) 

*Service ID[hex]:* 0x5

*Return value:* None

**[SWS\_Tm\_00042]** ⌈

*Service ID[hex]:* 0x6

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

Note:

<span id="page-37-1"></span>[BusyWait.](#page-27-0)

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (inout):*

*Sync/Async:* Synchronous

Tm\_PredefTimer1us16bitType\* TimerDstPtr, const Tm\_PredefTimer1us16bitType\* TimerSrcPtr

Std\_ReturnType E\_OK: The underlying GPT driver service has returned E\_OK and no development error has been detected

> E\_NOT\_OK: The underlying GPT driver service has returned E\_NOT\_OK, or a development error has been detected

39 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

Tm\_PredefTimer1us24bitType\* TimerPtr,

TimerPtr Pointer to a timer instance defined by the user.

*Parameters (inout):*

*Return value:*

**[SWS\_Tm\_00044]** ⌈

*Service ID[hex]:* 0x8

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.3.9 Tm\_ShiftTimer1us24bit**

*Service name:* Tm\_ShiftTimer1us24bit

)

⌋ **(SRS\_Tm\_00001, SRS\_Tm\_00006)** 

*Syntax:* void Tm\_ShiftTimer1us24bit(

**[SWS\_Tm\_00045]** ⌈

*Service ID[hex]:* 0x9

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous

None

**8.3.8 Tm\_GetTimeSpan1us24bit**

*Service name:* Tm\_GetTimeSpan1us24bit

)

None

*Parameters (out):* TimerPtr Pointer to a timer instance defined by the user.

<span id="page-38-0"></span>*Description:* Resets a timer instance (user point of view). ⌋ **(SRS\_Tm\_00001, SRS\_Tm\_00004, SRS\_BSW\_00369)** 

*Syntax:* Std\_ReturnType Tm\_GetTimeSpan1us24bit(

uint32\* TimeSpanPtr

*Parameters (in):* TimerPtr Pointer to a timer instance defined by the user.

*Parameters (out):* TimeSpanPtr Pointer to time span destination data in RAM

*Description:* Delivers the time difference (current time - reference time).

<span id="page-38-1"></span>⌋ **(SRS\_Tm\_00001, SRS\_Tm\_00005, SRS\_BSW\_00369)** 

uint32 TimeValue

*Parameters (in):* TimeValue Time value in µs, the reference time has to be shifted. Range: 0-0xFFFFFF

*Reentrancy:* Reentrant but not for the same timer instance

*Description:* Shifts the reference time of the timer instance.

Std\_ReturnType E\_OK: The underlying GPT driver service has returned E\_OK and no development error has been detected

const Tm\_PredefTimer1us24bitType\* TimerPtr,

Std\_ReturnType E\_OK: The underlying GPT driver service has returned E\_OK and no development error has been detected

> E\_NOT\_OK: The underlying GPT driver service has returned E\_NOT\_OK, or a development error has been detected

> E\_NOT\_OK: The underlying GPT driver service has returned E\_NOT\_OK, or a development error has been detected

40 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

Tm\_PredefTimer1us32bitType\* TimerPtr

*Description:* Performs busy waiting by polling with a guaranteed minimum waiting time.

Because the BusyWait service is based on polling, the user of the BusyWait service is responsible for avoiding unintentional behaviour, see chapter [7.1.10](#page-27-0) [Service](#page-27-0) 

Std\_ReturnType E\_OK: The underlying GPT driver service has returned E\_OK and no development error has been detected

> E\_NOT\_OK: The underlying GPT driver service has returned E\_NOT\_OK, or a development error has been detected

<span id="page-39-0"></span>**8.3.10 Tm\_SyncTimer1us24bit**

*Service name:* Tm\_SyncTimer1us24bit

)

None

<span id="page-39-1"></span>⌋ **(SRS\_Tm\_00001, SRS\_Tm\_00007)** 

*Service name:* Tm\_BusyWait1us24bit

)

None

⌋ **(SRS\_Tm\_00001, SRS\_Tm\_00008)** 

**8.3.12 Tm\_ResetTimer1us32bit**

*Service name:* Tm\_ResetTimer1us32bit

)

*Syntax:* Std\_ReturnType Tm\_ResetTimer1us32bit(

**[SWS\_Tm\_00048]** ⌈

**8.3.11 Tm\_BusyWait1us24bit**

*Description:* Synchronizes two timer instances.

*Syntax:* Std\_ReturnType Tm\_BusyWait1us24bit(

uint8 WaitingTimeMin

*Parameters (in):* WaitingTimeMin Minimum waiting time in microseconds.

*Syntax:* void Tm\_SyncTimer1us24bit(

*Reentrancy:* Reentrant but not for the same destination timer instance

*Parameters (in):* TimerSrcPtr Pointer to the source timer instance defined by the user.

*Parameters (out):* TimerDstPtr Pointer to the destination timer instance defined by the user.

Tm\_PredefTimer1us24bitType\* TimerDstPtr, const Tm\_PredefTimer1us24bitType\* TimerSrcPtr

**[SWS\_Tm\_00046]** ⌈

*Service ID[hex]:* 0xa

*Return value:* None

**[SWS\_Tm\_00047]** ⌈

*Service ID[hex]:* 0xb

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

Note:

<span id="page-39-2"></span>[BusyWait.](#page-27-0)

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (inout):*

*Sync/Async:* Synchronous

41 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

TimerPtr Pointer to a timer instance defined by the user.

*Parameters (in):* TimeValue Time value in µs, the reference time has to be shifted.

Tm\_PredefTimer1us32bitType\* TimerPtr,

*Service ID[hex]:* 0xc

*Parameters (in):* None

*Parameters (inout):*

*Return value:*

**[SWS\_Tm\_00049]** ⌈

*Service ID[hex]:* 0xd

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

**8.3.14 Tm\_ShiftTimer1us32bit**

*Service name:* Tm\_ShiftTimer1us32bit

)

*Syntax:* void Tm\_ShiftTimer1us32bit(

**[SWS\_Tm\_00050]** ⌈

*Service ID[hex]:* 0xe

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

*Sync/Async:* Synchronous

*Sync/Async:* Synchronous

None

**8.3.13 Tm\_GetTimeSpan1us32bit**

*Service name:* Tm\_GetTimeSpan1us32bit

)

None

*Reentrancy:* Reentrant but not for the same timer instance

<span id="page-40-0"></span>*Description:* Resets a timer instance (user point of view). ⌋ **(SRS\_Tm\_00001, SRS\_Tm\_00004, SRS\_BSW\_00369)** 

*Syntax:* Std\_ReturnType Tm\_GetTimeSpan1us32bit(

uint32\* TimeSpanPtr

*Parameters (in):* TimerPtr Pointer to a timer instance defined by the user.

*Parameters (out):* TimeSpanPtr Pointer to time span destination data in RAM

*Description:* Delivers the time difference (current time - reference time).

<span id="page-40-1"></span>⌋ **(SRS\_Tm\_00001, SRS\_Tm\_00005, SRS\_BSW\_00369)** 

uint32 TimeValue

*Reentrancy:* Reentrant but not for the same timer instance

*Description:* Shifts the reference time of the timer instance.

*Parameters (out):* TimerPtr Pointer to a timer instance defined by the user.

Std\_ReturnType E\_OK: The underlying GPT driver service has returned E\_OK and no development error has been detected

const Tm\_PredefTimer1us32bitType\* TimerPtr,

Std\_ReturnType E\_OK: The underlying GPT driver service has returned E\_OK and no development error has been detected

> E\_NOT\_OK: The underlying GPT driver service has returned E\_NOT\_OK, or a development error has been detected

> E\_NOT\_OK: The underlying GPT driver service has returned E\_NOT\_OK, or a development error has been detected

42 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

*Description:* Performs busy waiting by polling with a guaranteed minimum waiting time.

Because the BusyWait service is based on polling, the user of the BusyWait service is responsible for avoiding unintentional behaviour, see chapter [7.1.10](#page-27-0) [Service](#page-27-0) 

Std\_ReturnType E\_OK: The underlying GPT driver service has returned E\_OK and no development error has been detected

> E\_NOT\_OK: The underlying GPT driver service has returned E\_NOT\_OK, or a development error has been detected

<span id="page-41-0"></span>⌋ **(SRS\_Tm\_00001, SRS\_Tm\_00006)** 

*Service name:* Tm\_SyncTimer1us32bit

)

None

<span id="page-41-1"></span>⌋ **(SRS\_Tm\_00001, SRS\_Tm\_00007)** 

*Service name:* Tm\_BusyWait1us32bit

)

None

⌋ **(SRS\_Tm\_00001, SRS\_Tm\_00008)** 

**8.3.17 Tm\_ResetTimer100us32bit**

*Service name:* Tm\_ResetTimer100us32bit

**8.3.16 Tm\_BusyWait1us32bit**

*Description:* Synchronizes two timer instances.

*Syntax:* Std\_ReturnType Tm\_BusyWait1us32bit(

uint8 WaitingTimeMin

*Parameters (in):* WaitingTimeMin Minimum waiting time in microseconds.

*Syntax:* void Tm\_SyncTimer1us32bit(

*Reentrancy:* Reentrant but not for the same destination timer instance

*Parameters (in):* TimerSrcPtr Pointer to the source timer instance defined by the user.

*Parameters (out):* TimerDstPtr Pointer to the destination timer instance defined by the user.

Tm\_PredefTimer1us32bitType\* TimerDstPtr, const Tm\_PredefTimer1us32bitType\* TimerSrcPtr

**8.3.15 Tm\_SyncTimer1us32bit**

**[SWS\_Tm\_00051]** ⌈

*Service ID[hex]:* 0xf

*Return value:* None

**[SWS\_Tm\_00052]** ⌈

*Service ID[hex]:* 0x10

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

Note:

<span id="page-41-2"></span>[BusyWait.](#page-27-0)

**[SWS\_Tm\_00053]** ⌈

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (inout):*

*Sync/Async:* Synchronous

43 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

TimerPtr Pointer to a timer instance defined by the user.

*Parameters (in):* TimeValue Time value in unit 100µs, the reference time has to be shifted.

Tm\_PredefTimer100us32bitType\* TimerPtr,

*Syntax:* Std\_ReturnType Tm\_ResetTimer100us32bit(

*Parameters (out):* TimerPtr Pointer to a timer instance defined by the user.

*Reentrancy:* Reentrant but not for the same timer instance

*Description:* Resets a timer instance (user point of view). ⌋ **(SRS\_Tm\_00001, SRS\_Tm\_00004, SRS\_BSW\_00369)** 

*Syntax:* Std\_ReturnType Tm\_GetTimeSpan100us32bit(

uint32\* TimeSpanPtr

*Parameters (in):* TimerPtr Pointer to a timer instance defined by the user.

*Parameters (out):* TimeSpanPtr Pointer to time span destination data in RAM

*Description:* Delivers the time difference (current time - reference time).

<span id="page-42-1"></span>⌋ **(SRS\_Tm\_00001, SRS\_Tm\_00005, SRS\_BSW\_00369)** 

uint32 TimeValue

*Reentrancy:* Reentrant but not for the same timer instance

)

None

<span id="page-42-0"></span>**8.3.18 Tm\_GetTimeSpan100us32bit**

)

None

**8.3.19 Tm\_ShiftTimer100us32bit**

*Service name:* Tm\_ShiftTimer100us32bit

)

*Syntax:* void Tm\_ShiftTimer100us32bit(

*Service name:* Tm\_GetTimeSpan100us32bit

*Service ID[hex]:* 0x11

*Parameters (in):* None

*Parameters (inout):*

*Return value:*

**[SWS\_Tm\_00054]** ⌈

*Service ID[hex]:* 0x12

*Parameters (inout):*

*Return value:*

**[SWS\_Tm\_00055]** ⌈

*Service ID[hex]:* 0x13

*Parameters (inout):*

*Sync/Async:* Synchronous

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Sync/Async:* Synchronous

Tm\_PredefTimer100us32bitType\* TimerPtr

Std\_ReturnType E\_OK: The underlying GPT driver service has returned E\_OK and no development error has been detected

const Tm\_PredefTimer100us32bitType\* TimerPtr,

Std\_ReturnType E\_OK: The underlying GPT driver service has returned E\_OK and no development error has been detected

> E\_NOT\_OK: The underlying GPT driver service has returned E\_NOT\_OK, or a development error has been detected

> E\_NOT\_OK: The underlying GPT driver service has returned E\_NOT\_OK, or a development error has been detected

44 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

Det\_ReportRuntimeError Service to report runtime errors. If a callout has been configured then

this callout shall be called. Gpt\_GetPredefTimerValue Delivers the current value of the desired GPT Predef Timer.

This chapter defines all interfaces, which are required to fulfill the core functionality of

*Parameters (out):* None *Return value:* None

**[SWS\_Tm\_00056]** ⌈

*Service ID[hex]:* 0x14

*Return value:* None

*Parameters (inout):*

<span id="page-43-2"></span>None.

<span id="page-43-3"></span>None.

the module.

**[SWS\_Tm\_00057]** ⌈

⌋ (SRS\_Tm\_00002)

*Sync/Async:* Synchronous

<span id="page-43-0"></span>⌋ **(SRS\_Tm\_00001, SRS\_Tm\_00006)** 

*Service name:* Tm\_SyncTimer100us32bit

)

None

<span id="page-43-1"></span>⌋ **(SRS\_Tm\_00001, SRS\_Tm\_00007)** 

**8.4 Call-back Notifications**

**8.5 Scheduled functions**

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

*API function Description*

*Description:* Synchronizes two timer instances.

*Syntax:* void Tm\_SyncTimer100us32bit(

*Reentrancy:* Reentrant but not for the same destination timer instance

<span id="page-43-4"></span>In this chapter all interfaces required from other modules are listed.

*Parameters (in):* TimerSrcPtr Pointer to the source timer instance defined by the user.

*Parameters (out):* TimerDstPtr Pointer to the destination timer instance defined by the user.

Tm\_PredefTimer100us32bitType\* TimerDstPtr, const Tm\_PredefTimer100us32bitType\* TimerSrcPtr

**8.3.20 Tm\_SyncTimer100us32bit**

*Description:* Shifts the reference time of the timer instance.

45 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

This chapter defines all interfaces, which are required to fulfill an optional

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The names of these kinds of

<span id="page-44-0"></span>**8.6.2 Optional Interfaces**

functionality of the module.

*API function Description*

**8.6.3 Configurable Interfaces**

Det\_ReportError Service to report development errors.

interfaces is not fixed because they are configurable.

**[SWS\_Tm\_00060]** ⌈

<span id="page-44-1"></span>⌋ ()

None.

46 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

<span id="page-45-0"></span>**9 Sequence diagrams**

<span id="page-45-1"></span>**9.1 Tm Normal Operation**

Gpt\_GetPredefTimerValue(GPT\_PREDEF\_TIMER\_1US\_32BIT, &…)

Gpt\_GetPredefTimerValue(GPT\_PREDEF\_TIMER\_1US\_32BIT, &…)

Gpt\_GetPredefTimerValue(GPT\_PREDEF\_TIMER\_1US\_32BIT, &…)

Gpt\_GetPredefTimerValue(GPT\_PREDEF\_TIMER\_1US\_32BIT, &…)

Gpt\_GetPredefTimerValue(GPT\_PREDEF\_TIMER\_1US\_32BIT, &…)

«module» Gpt

47 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

**Figure 5 – Sequence diagram "Tm\_Normal\_Operation"**

Tm User «module»

Tm\_ResetTimer1us32bit(&Timer1)

Reference time of Timer2 is set to the reference

Tm\_GetTimeSpan1us32bit(&Timer1, &TimeSpan1)

Tm\_GetTimeSpan1us32bit(&Timer2, &TimeSpan2)

Tm\_SyncTimer1us32bit(&Timer2, &Timer1)

Reference time of Timer1 is set

TimeSpan1 is time span since marker 1

TimeSpan2 is time span since marker 1

TimeSpan3 is time span since marker 2

TimeSpan1 is added to reference time of Timer1

Tm\_ShiftTimer1us32bit(&Timer1, TimeSpan1)

Tm\_GetTimeSpan1us32bit(&Timer1, &TimeSpan3)

Tm\_GetTimeSpan1us32bit(&Timer2, &TimeSpan4)

TimeSpan4 is time span since marker 1

time of Timer1

T m

marker 1

marker 2

48 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

<span id="page-47-0"></span>**10 Configuration specification**

**10.1 How to read this chapter**

<span id="page-47-1"></span>Chapter [10.3](#page-50-0) specifies published information of the module

comprehension.

SWS\_BSWGeneral

GPT

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-47-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter [10.1](#page-47-1) in the specification to guarantee

Chapter [10.2](#page-48-0) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 Introduction to configuration specification in

> TmDevErrorDetect : EcucBooleanParamDef

defaultValue = false TmEnablePredefTimer1us16bit : EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

TmEnablePredefTimer1us24bit : EcucBooleanParamDef

TmEnablePredefTimer1us32bit : EcucBooleanParamDef

TmEnablePredefTimer100us32bit : EcucBooleanParamDef

> TmVersionInfoApi : EcucBooleanParamDef

defaultValue = false

49 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

*Description* General configuration of Time Service module.

**Figure 6 – Configuration Tm**

<span id="page-48-0"></span>**10.2Containers and configuration parameters**

*SWS Item* **ECUC\_Tm\_00008 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*Module Name Tm*

*Post-Build Variant Support* false

*Included Containers* 

Tm :EcucModuleDef

<span id="page-48-2"></span>**10.2.2 TmGeneral**

*SWS Item* **ECUC\_Tm\_00001 :** 

*Container Name* TmGeneral

lowerMultiplicity = 0 upperMultiplicity = 1

**10.2.1 Tm**

<span id="page-48-1"></span>meanings of the parameters describe Chapter [7](#page-20-0) and Chapter [8.](#page-34-0)

*Module Description* Configuration of the Time Service module.

*Container Name Multiplicity Scope / Dependency* 

+container

TmGeneral 1 General configuration of Time Service module.

TmGeneral : EcucParamConfContainerDef

The following chapters summarize all configuration parameters. The detailed

50 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

*Description* Specifies if the Predef Timer 1µs24bit shall be enabled (functionality and

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* TmGeneral

*Scope / Dependency* scope: ECU

*Parent Container* TmGeneral

*Scope / Dependency* scope: ECU

*Parent Container* TmGeneral

*Multiplicity* 1

*Default value* --

*SWS Item* **ECUC\_Tm\_00004 :** 

*Type* EcucBooleanParamDef

*Name* TmEnablePredefTimer1us24bit

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Tm\_00003 :** 

*Type* EcucBooleanParamDef

*Name* TmEnablePredefTimer1us16bit

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Tm\_00006 :** 

*Type* EcucBooleanParamDef

*Name* TmEnablePredefTimer100us32bit

*SWS Item* **ECUC\_Tm\_00002 :**  *Name* TmDevErrorDetect

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

set of API services). ON or OFF.

*Link time* -- *Post-build time* --

set of API services). ON or OFF.

*Link time* -- *Post-build time* --

set of API services). ON or OFF.

*Description* Specifies if the Predef Timer 100µs32bit shall be enabled (functionality and

*Description* Specifies if the Predef Timer 1µs16bit shall be enabled (functionality and

*Description* Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

*Parent Container* TmGeneral

51 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* TmGeneral

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Tm\_00007 :**  *Name* TmVersionInfoApi *Parent Container* TmGeneral

*Type* EcucBooleanParamDef

OFF.

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-50-0"></span>**10.3Published Information**

*SWS Item* **ECUC\_Tm\_00005 :** 

*Type* EcucBooleanParamDef

*Name* TmEnablePredefTimer1us32bit

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

set of API services). ON or OFF.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

For details refer to the chapter 10.3 Published Information in SWS\_BSWGeneral.

*Description* Adds / removes the service Tm\_GetVersionInfo() from the code. ON or

*Description* Specifies if the Predef Timer 1µs32bit shall be enabled (functionality and

52 of 52 Document ID 624: AUTOSAR\_SWS\_TimeService - AUTOSAR confidential -

<span id="page-51-0"></span>**11 Not applicable requirements**

SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_BSW\_00334)

**[SWS\_Tm\_00059]** ⌈ These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00344, SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_00170, SRS\_BSW\_00398, SRS\_BSW\_00416, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00325, SRS\_BSW\_00342, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00373, SRS\_BSW\_00335, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00328, SRS\_BSW\_00006, SRS\_BSW\_00439, SRS\_BSW\_00357, SRS\_BSW\_00377, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00440, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00009, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333,