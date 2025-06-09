Update optional interfaces relative to

 Delete requirement Sws\_Gpt\_00270 Replace requirements defined for

each error table defined in §7.4. Move chapter Error detection in §8

Changed Document Status from

 Incorporation of concept MCAL Multicore Distribution (Draft)

 Ensure consistency between default error tracer and development errors.

Add support of runtime errors and

Variant chapter reworked. Remove

SWS\_Gpt\_00342. Remove any

GPT\_E\_MODE and GPT\_E\_BUSY.

No content changes.

Final to published

Header File Cleanup

change type of errors

redundant requirement

Det renaming and extension

Debugging support marked as

Remove duplicated requirements in

reference to Dem.

incorporation

obsolete

traceability

each error by global requirement for

1 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

**Document Title** Specification of GPT Driver

**Document Change History**

EcuM

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Managemen

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 30

Init pointer check harmonized with

SWS\_GPT\_00340 items removed

BSW\_General, redundant

GPT Predef Timer functionality

Gpt\_GetTimeRemaining are fully

 Range added to ECUC\_Gpt\_00331 "module short name" replaced by

 Chapter 6 revised and chapter 13 added due to new traceability

GPT208, GPT376 and GPT378

ECUC\_Gpt\_00312 (chapter 10.2.6

Gpt\_GetTimeElapsed and

 MemMap.h renamed to Gpt\_MemMap.h

"module abbreviation"

Multiplicity changed in

 SWS\_Gpt\_00256 rephrased SWS\_Gpt\_00256 changed according to changed SRS\_BSW\_00004

SWS\_GPT\_00294,

 Added new error code GPT\_E\_INIT\_FAILED

Editorial changes

reentrant now

mechanism

removed

updated)

added

2 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Administration

Administration

Administration

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2011-04-15 4.0.2 AUTOSAR

 Revised completely, a lot of SWS items deleted, replaced, changed

Gpt\_Cbk\_CheckWakeup renamed

Parameter names of API services

Configuration parameters renamed,

 Introduction of consistent description of wakeup concept (as evaluated in Startup/ Wakeup Taskforce). This

extensions of textual descriptions as well as the modification of sequence

SWS Improvement: improvement of

includes modifications and

charts related to wakeup.

wording, alignment of API

development error in case of already initialized module Document meta information

Small layout adaptations made

Introduction of additional

description

extended

 Debugging Concept incorporated ClockReferencePoint mechanism

to Gpt\_CheckWakeup

deleted and added

 Traceability tables updated Legal disclaimer revised Chapter 10.3 revised

Legal disclaimer revised

and added

renamed

incorporated

3 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2009-12-18 4.0.1 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

Header file structure changed

Return values and development

and Gpt\_GetTimeElapsed()

 Development error checking of ConfigPtr in Gpt\_Init() changed Configuration container structure and configuration parameters

Interface Dem\_ReportErrorEvent()

 Document structure adapted to common Release 2.0 SWS

 Added wake-up functionality For more details see chapter 11

errors for Gpt\_GetTimeRemaining()

significantly

changed

changed

removed

Template.

Initial release

 Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

4 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

5 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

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

8 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

<span id="page-7-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module GPT driver.

Starting and stopping hardware timers

level is covered by other MCAL modules like:

 ICU Driver (driver for input capture unit) OCU Driver (driver for output compare unit)

PWM Driver (driver for pulse width modulation)

Getting timer values

and system configuration.

This specification specifies the functionality, API and the configuration of the

The GPT driver is part of the microcontroller abstraction layer (MCAL). It initializes

The tick duration of a timer channel depends on channel specific settings (part of GPT driver) as well as on system clock and settings of the clock tree controlled by

Not all hardware timers must be controlled by the GPT module. Some timers may be controlled by AUTOSAR Operating System or Complex Drivers directly. The number of timer channels controlled by the GPT driver depends on hardware, implementation

Beside the possibility to configure individual timer channels with individual properties, some free running up counters – so-called GPT Predef Timers – are defined. These timers have predefined tick durations and predefined number of bits (physical time units and ranges). The GPT Predef Timers are used by the Time Service module.

The GPT driver only generates time bases. Further time based functionality on driver

and controls the internal General Purpose Timer(s) (GPT) of the microcontroller.

 Controlling time triggered interrupt notifications, if supported by hardware Controlling time triggered wakeup interrupts, if supported by hardware

The GPT driver provides services and configuration parameters for

the MCU module. The tick duration is not limited by this specification.

9 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

<span id="page-8-0"></span>**2 Acronyms, abbreviations and terms**

found in the official AUTOSAR glossary [\[13\].](#page-9-2)

BSW Basic Software DET Default Error Tracer ECU Electronic Control Unit GPT General Purpose Timer ICU Input Capture Unit MCU Micro Controller Unit NOP, nop Null Operation OS Operating System

*Term Description*

*Description*

*Acronym / Abbreviation*

Only a few acronyms and abbreviations are listed here which are helpful to understand this document or which have a local scope. Further information can be

**Table 1: Acronyms and abbreviations**

Target time Time, something shall occur, when the value is reached. The behavior depends on the configuration and the enabled functionality.

GPT Predef Timer A GPT Predef Timer is a free running up counter provided by the GPT driver.

**Table 2: Terms**

GPT Predef Timer has predefined physical time unit and range.

Which GPT Predef Timer(s) are available depends on hardware (clock, hardware timers, prescaler, width of timer register, …) and configuration. A

The terms defined in the table below have a local scope within this document.

Timer channel Represents a logical timer entity assigned to a timer hardware

Tick Defines the timer resolution, the duration of a timer increment

10 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

<span id="page-9-0"></span>**3 Related documentation**

<span id="page-9-7"></span>[1] List of Basic Software Modules,

[2] Layered Software Architecture,

[4] Specification of Standard Types,

<span id="page-9-3"></span>[5] Specification of Default Error Tracer,

[6] Specification of ECU Configuration,

<span id="page-9-5"></span>[8] Specification of ECU State Manager,

[9] General Requirements on SPAL,

[10] Requirements on GPT Driver,

[11] Specification of ICU Driver,

<span id="page-9-4"></span>[12] Specification of MCU Driver,

<span id="page-9-2"></span>[13] Glossary,

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_StandardTypes.pdf

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_SWS\_ECUStateManager.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_SRS\_GPTDriver.pdf

AUTOSAR\_SWS\_ICUDriver.pdf

AUTOSAR\_SWS\_MCUDriver.pdf

[14] Basic Software Module Description Template,

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

AUTOSAR\_TR\_Glossary.pdf

AUTOSAR\_SWS\_DiagnosticEventManager.pdf

[7] Specification of Diagnostic Event Manager,

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-9-6"></span>[3] General Requirements on Basic Software Modules,

<span id="page-9-1"></span>**3.1 Input documents** 

11 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

AUTOSAR provides a General Specification on Basic Software modules [\[15\]](#page-10-2) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-10-2"></span>[15] General Specification of Basic Software Modules,

[16] IEC 7498-1 The Basic Model, IEC Norm, 1994

BSW General), which is also valid for GPT Driver.

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-10-0"></span>**3.2 Related standards and norms**

<span id="page-10-1"></span>**3.3 Related specification**

required specification for GPT Driver.

12 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

<span id="page-11-0"></span>**4 Constraints and assumptions**

**4.3 Applicability to car domains**

<span id="page-11-1"></span>**4.1 Assumptions**

<span id="page-11-2"></span>No assumptions.

**4.2 Limitations**

<span id="page-11-3"></span>No limitations.

No restrictions.

13 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

<span id="page-12-0"></span>**5 Dependencies to other modules**

In development mode the Error hook-function of module DET [\[5\]](#page-9-3) will be called.

Hence the conversions between time and ticks shall be part of an upper layer.

implementation. The GPT driver shall provide at least the following files, if the

The GPT depends on the system clock, prescaler(s) and PLL. Thus, changes of the system clock (e.g. PLL on PLL off) also affect the clock settings of the GPT hardware. Module GPT will not take care of settings which configure the clock, prescaler(s) and PLL in its init function. This has to be done by the MCU module [\[12\].](#page-9-4)

The GPT driver reports the wakeup interrupts to the ECU State Manager for further

The file structure is not defined within this specification completely. It depends on the

**[SWS\_Gpt\_00261]** ⌈Gpt\_Irq.c shall include Gpt.h for the prototype declaration

**[SWS\_Gpt\_00375]** ⌈Gpt.c shall include Det.h in any case to be able to raise

**Module DET** [\[5\]](#page-9-3)

**Module MCU** [\[12\]](#page-9-4)

**Module EcuM** [\[8\]](#page-9-5)

runtime error. ⌋ ( )

conditions described are fulfilled:

of the notification functions. ⌋ (SRS\_BSW\_00164)

processing. File structure

14 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

<span id="page-13-0"></span>**6 Requirements traceability**

SRS\_BSW\_00005 Modules of the µC Abstraction

SRS\_BSW\_00006 The source code of software

dependent.

SRS\_BSW\_00007 All Basic SW Modules written in

SRS\_BSW\_00009 All Basic SW Modules shall be

SRS\_BSW\_00010 The memory consumption of all

platforms.

SRS\_BSW\_00101 The Basic Software Module shall

SRS\_BSW\_00159 All modules of the AUTOSAR

SRS\_BSW\_00160 Configuration files of AUTOSAR

SRS\_BSW\_00161 The AUTOSAR Basic Software

SRS\_BSW\_00162 The AUTOSAR Basic Software

SRS\_BSW\_00164 The Implementation of interrupt

abstraction layer

drivers or modules

initialization function

tool based configuration

higher software layers

common standard.

This chapter refers to input requirements specified in the SRS documents (Software

The table below lists links to specification items of the GPT driver SWS document, which satisfy the input requirements. Only functional requirements are referenced.

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00261

SWS\_Gpt\_00006, SWS\_Gpt\_00280

Requirements Specifications) that are applicable for this software module.

**Requirement Description Satisfied by**

Layer (MCAL) may not have hard coded horizontal interfaces

modules above the µC Abstraction Layer (MCAL) shall not be processor and compiler

C language shall conform to the

documented according to a

Basic SW Modules shall be documented for a defined configuration for all supported

be able to initialize variables and hardware in a separate

Basic Software shall support a

Basic SW module shall be readable for human beings

shall provide a microcontroller abstraction layer which provides a standardized interface to

shall provide a hardware

service routines shall be done by the Operating System, complex

SRS\_BSW\_00167 All AUTOSAR Basic Software SWS\_Gpt\_00381

MISRA C 2012 Standard.

SWS\_Gpt\_00194, SWS\_Gpt\_00195, SWS\_Gpt\_00196, SWS\_Gpt\_00199, SWS\_Gpt\_00200, SWS\_Gpt\_00201,

SWS\_Gpt\_00218, SWS\_Gpt\_00338,

SWS\_Gpt\_00399, SWS\_Gpt\_00403

SWS\_Gpt\_00202, SWS\_Gpt\_00203

SWS\_Gpt\_00359, SWS\_Gpt\_00360

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SRS\_BSW\_00305 Data types naming convention SWS\_Gpt\_00357, SWS\_Gpt\_00358,

15 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

Modules shall provide configuration rules and constraints to enable plausibility

by a function defined in a common API in the Basis-SW

shall provide information about their dependency from faults, signal qualities, driver demands

SW component that is not required in the ECU shall be configurable at pre-compile-time

built inside the Basic Software Modules shall be compatible with the strategy used in the system

Modules shall be compiler and

Modules shall not define global data in their header files, but in

Modules shall indicate all global data with read-only purposes by explicitly assigning the const

AUTOSAR Basic Software Modules shall be enumerated

Modules shall check passed API

routines and functions that are running in interrupt context shall

Modules shall avoid the

instead of functions where source code is used and runtime

according specific rules

parameters for validity

checks

SRS\_BSW\_00168 SW components shall be tested

SRS\_BSW\_00170 The AUTOSAR SW Components

SRS\_BSW\_00171 Optional functionality of a Basic-

SRS\_BSW\_00172 The scheduling strategy that is

SRS\_BSW\_00306 AUTOSAR Basic Software

SRS\_BSW\_00307 Global variables naming convention

SRS\_BSW\_00308 AUTOSAR Basic Software

SRS\_BSW\_00309 All AUTOSAR Basic Software

SRS\_BSW\_00321 The version numbers of

SRS\_BSW\_00323 All AUTOSAR Basic Software

SRS\_BSW\_00325 The runtime of interrupt service

be kept short

SRS\_BSW\_00328 All AUTOSAR Basic Software

SRS\_BSW\_00330 It shall be allowed to use macros

duplication of code

the C file

keyword

platform independent

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00280

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00008, SWS\_Gpt\_00281

SWS\_Gpt\_00278, SWS\_Gpt\_00381

16 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

is critical

SRS\_BSW\_00331 All Basic Software Modules shall

SRS\_BSW\_00333 For each callback function it shall

SRS\_BSW\_00334 All Basic Software Modules shall

the meta data

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00341 Module documentation shall

SRS\_BSW\_00342 It shall be possible to create an

SRS\_BSW\_00344 BSW Modules shall support linktime configuration

SRS\_BSW\_00347 A Naming seperation of different

SRS\_BSW\_00348 All AUTOSAR standard types

be in place

header file

header

defined

void

SRS\_BSW\_00353 All integer type definitions of

SRS\_BSW\_00357 For success/failure of an API call

SRS\_BSW\_00358 The return type of init() functions

SRS\_BSW\_00359 All AUTOSAR Basic Software

void if possible

SRS\_BSW\_00360 AUTOSAR Basic Software

SRS\_BSW\_00361 All mappings of not standardized

code, even mixed

interrupt context or not

information

strictly separate error and status

be specified if it is called from

provide an XML file that contains

SRS\_BSW\_00335 Status values naming convention SWS\_Gpt\_00381

contains all needed informations

AUTOSAR ECU out of modules provided as source code and modules provided as object

instances of BSW drivers shall

and constants shall be placed and organized in a standard type

target and compiler specific scope shall be placed and organized in a single type

a standard return type shall be

implemented by AUTOSAR Basic Software Modules shall be

Modules callback functions shall avoid return types other than

Modules callback functions are allowed to have parameters

keywords of compiler specific scope shall be placed and

SWS\_Gpt\_00403

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00402

SWS\_Gpt\_00279

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00209, SWS\_Gpt\_00292

SWS\_Gpt\_00280, SWS\_Gpt\_00357

SWS\_Gpt\_00280, SWS\_Gpt\_00357

SWS\_Gpt\_00280, SWS\_Gpt\_00357

SWS\_Gpt\_00220, SWS\_Gpt\_00222, SWS\_Gpt\_00223, SWS\_Gpt\_00224, SWS\_Gpt\_00225, SWS\_Gpt\_00226, SWS\_Gpt\_00227, SWS\_Gpt\_00228, SWS\_Gpt\_00229, SWS\_Gpt\_00230, SWS\_Gpt\_00325, SWS\_Gpt\_00398,

17 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

organized in a compiler specific

Modules shall not return specific development error codes via the

each AUTOSAR Basic Software Module shall be named according the defined convention

type and keyword header

SRS\_BSW\_00369 All AUTOSAR Basic Software

SRS\_BSW\_00373 The main processing function of

SRS\_BSW\_00375 Basic Software Modules shall

SRS\_BSW\_00377 A Basic Software Module can

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type

SRS\_BSW\_00398 The link-time configuration is

before linking

SRS\_BSW\_00404 BSW Modules shall support

SRS\_BSW\_00405 BSW Modules shall support

SRS\_BSW\_00406 A static status variable denoting

module is called

SRS\_BSW\_00407 Each BSW module shall provide

SRS\_BSW\_00413 An index-based accessing of the

SRS\_BSW\_00414 Init functions shall have a pointer

SRS\_BSW\_00415 Interfaces which are provided

header file

SRS\_BSW\_00416 The sequence of modules to be

SRS\_BSW\_00417 Software which is not part of the

operational.

single parameter

be done

post-build configuration

multiple configuration sets

report wake-up reasons

return a module specific types

achieved on object code basis in the stage after compiling and

if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW

a function to read out the version information of a dedicated

instances of BSW modules shall

to a configuration structure as

exclusively for one module shall be separated into a dedicated

initialized shall be configurable

SW-C shall report error events only after the DEM is fully

module implementation

API

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00360

SWS\_Gpt\_00280, SWS\_Gpt\_00357

SWS\_Gpt\_00008, SWS\_Gpt\_00162,

SWS\_Gpt\_00281, SWS\_Gpt\_00308

18 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

SRS\_BSW\_00422 Pre-de-bouncing of error status

SRS\_BSW\_00423 BSW modules with AUTOSAR

SRS\_BSW\_00424 BSW module main processing

SRS\_BSW\_00425 The BSW module description

SRS\_BSW\_00426 BSW Modules shall ensure data

SRS\_BSW\_00427 ISR functions shall be defined

SRS\_BSW\_00428 A BSW module shall state if its

or sequence

SRS\_BSW\_00432 Modules should have separate

SRS\_BSW\_00433 Main processing functions are

data path

Scheduler

SRS\_BSW\_00437 Memory mapping shall provide

SRS\_BSW\_00438 Configuration data shall be

SRS\_BSW\_00439 Enable BSW modules to handle interrupts

SRS\_BSW\_00440 The callback function invocation

SRS\_BSW\_00441 Naming convention for type, macro and function

SRS\_Gpt\_12116 The GPT Driver shall provide the

state

enter a wait state

Template

DEM

information is done within the

interfaces shall be describable with the means of the SW-C

functions shall not be allowed to

template shall provide means to model the defined trigger conditions of schedulable objects

consistency of data which is shared between BSW modules

and documented in the BSW module description template

main processing function(s) has to be executed in a specific order

SRS\_BSW\_00429 Access to OS is restricted SWS\_Gpt\_00381

main processing functions for read/receive and write/transmit

only allowed to be called from task bodies provided by the BSW

the possibility to define RAM segments which are not to be

by the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call API

functionality to deinitialize timer channels to their power on reset

initialized during startup

defined in a structure

SWS\_Gpt\_00010, SWS\_Gpt\_00083,

SWS\_Gpt\_00282, SWS\_Gpt\_00283

SWS\_Gpt\_00013, SWS\_Gpt\_00285

SWS\_Gpt\_00014, SWS\_Gpt\_00286

SWS\_Gpt\_00015, SWS\_Gpt\_00287

SWS\_Gpt\_00274, SWS\_Gpt\_00275,

SWS\_Gpt\_00159, SWS\_Gpt\_00160,

SWS\_Gpt\_00151, SWS\_Gpt\_00152,

SWS\_Gpt\_00390, SWS\_Gpt\_00391,

SWS\_Gpt\_00394, SWS\_Gpt\_00395,

SWS\_Gpt\_00289, SWS\_Gpt\_00290

SWS\_Gpt\_00153, SWS\_Gpt\_00288

SWS\_Gpt\_00383, SWS\_Gpt\_00389

SWS\_Gpt\_00392, SWS\_Gpt\_00393

SWS\_Gpt\_00233

SWS\_Gpt\_00284

SWS\_Gpt\_00359

SWS\_Gpt\_00127

SWS\_Gpt\_00382

SWS\_Gpt\_00385

SWS\_Gpt\_00397

19 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

SRS\_Gpt\_12117 The GPT Driver shall provide a

timer channel

SRS\_Gpt\_12119 The GPT driver shall provide the

SRS\_Gpt\_12120 The GPT Driver shall provide a

SRS\_Gpt\_12121 The GPT Driver shall provide the

SRS\_Gpt\_12122 The GPT Driver shall provide the

SRS\_Gpt\_12128 The GPT driver shall provide a

SRS\_Gpt\_12328 The GPT driver shall use the

SRS\_Gpt\_13601 The GPT Driver shall be capable

SRS\_Gpt\_13602 The GPT driver shall provide a

timer channels

SRS\_Gpt\_13603 The GPT driver shall provide a

SRS\_Gpt\_13604 The GPT driver shall support

SRS\_Gpt\_13605 Different types of GPT Predef

SRS\_Gpt\_13606 The GPT driver shall make it

SRS\_Gpt\_13607 The GPT Predef Timers shall be

the GPT driver

SRS\_Gpt\_13608 The GPT driver shall provide a

GPT driver

enabled

up mode

period has expired

channels

specific parameters

elapsed

channel of the timer

synchronous service for reading the current timer value of each

service for stopping each

notification per channel that is called when the time period has

functionality to enable the call of a notification function per channel during the runtime

functionality to disable the call of a notification function per channel during the runtime

service for starting a timer with

time unit ticks for all API services which are related to GPT timer

of performing wakeup events, whenever a predefined wakeup

service for enabling / disabling the wake-up capability of single

service for selecting the Wake-

special free running up counters, so-called GPT Predef Timers

Timers shall be supported by the

possible to configure statically which GPT Predef Timers are

started/stopped automatically by

synchronous service for reading

SWS\_Gpt\_00014, SWS\_Gpt\_00015,

SWS\_Gpt\_00405, SWS\_Gpt\_00406

SWS\_Gpt\_00006, SWS\_Gpt\_00280

SWS\_Gpt\_00381, SWS\_Gpt\_00405

SWS\_Gpt\_00209, SWS\_Gpt\_00292

SWS\_Gpt\_00206, SWS\_Gpt\_00327

SWS\_Gpt\_00008, SWS\_Gpt\_00281

SWS\_Gpt\_00151, SWS\_Gpt\_00288

SWS\_Gpt\_00014, SWS\_Gpt\_00015,

SWS\_Gpt\_00359

SWS\_Gpt\_00233

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00381

SWS\_Gpt\_00068

20 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

the current timer value of each

AUTOSAR Basic Software shall implement notification mechanisms of drivers and

implement an interface for

error if the change of the operation mode leads to degradation of running

wake-up conditions depending on the selected operation mode

be initialized in a defined

up from a wake-up interrupt shall

streaming capabilities shall use

way that is most efficient in terms of memory and runtime

accessed by its handler or

initialize the configured

resetting the interrupt flags and calling the according notification

implement an interface for de-

different operation modes shall provide a service for mode

report the wake-up reason

blocking implementation

GPT Predef Timer

SRS\_SPAL\_00157 All drivers and handlers of the

SRS\_SPAL\_12057 All driver modules shall

initialization

SRS\_SPAL\_12063 All driver modules shall only

SRS\_SPAL\_12064 All driver modules shall raise an

operations

SRS\_SPAL\_12067 All driver modules shall set their

SRS\_SPAL\_12068 The modules of the MCAL shall

SRS\_SPAL\_12069 All drivers of the SPAL that wake

SRS\_SPAL\_12075 All drivers with random

SRS\_SPAL\_12077 All drivers shall provide a non

SRS\_SPAL\_12078 The drivers shall be coded in a

SRS\_SPAL\_12092 The driver's API shall be

SRS\_SPAL\_12125 All driver modules shall only

SRS\_SPAL\_12129 The ISRs shall be responsible for

SRS\_SPAL\_12163 All driver modules shall

initialization

selection

SRS\_SPAL\_12169 All driver modules that provide

resources

manager

resources

function

application buffers

sequence

support raw value mode

handlers

SWS\_Gpt\_00352, SWS\_Gpt\_00353, SWS\_Gpt\_00354, SWS\_Gpt\_00355,

SWS\_Gpt\_00357

SWS\_Gpt\_00381

SWS\_Gpt\_00332

SWS\_Gpt\_00356

SWS\_Gpt\_00381

SWS\_Gpt\_00381

21 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

SRS\_SPAL\_12263 The implementation of all driver

SRS\_SPAL\_12265 Configuration data shall be kept constant

SRS\_SPAL\_12448 All driver modules shall have a

SRS\_SPAL\_12461 Specific rules regarding

implementations

SRS\_SPAL\_12462 The register initialization settings shall be published

SRS\_SPAL\_12463 The register initialization settings

forwarded

modules shall allow the configuration of specific module parameter types at link time

specific behavior after a development error detection

initialization of controller registers shall apply to all driver

shall be combined and

**running**

Gpt\_StartTimer()

22 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

**Figure 1: Channel states and state transitions**

<span id="page-21-2"></span>A timer channel can be configured in "one-shot mode" or in "continuous mode".

**[SWS\_Gpt\_00329]** ⌈A timer channel starts counting at value zero. ⌋ ( )

**[SWS\_Gpt\_00185]** ⌈If a timer channel is configured in "one-shot mode":

The GPT driver provides services for starting and stopping timer channels (logical timer instances assigned to a timer hardware), individual for each channel by calling

The "target time" is passed as a parameter to Gpt\_StartTimer. So, for each start

**initialized**

The states and the state transitions of a timer channel are shown in [Figure 1](#page-21-2)

Gpt\_StartTimer()

Gpt\_StartTimer()

timer channel in "one-shot mode" has reached its target time

Gpt\_StopTimer() or Gpt\_SetMode() \*

<span id="page-21-0"></span>**7 Functional specification**

for each timer channel (module already initialized)

of a timer channel, the target time can be set individually.

<span id="page-21-1"></span>**7.1 General behavior**

Gpt\_StartTimer Gpt\_StopTimer

**stm GPT timer channel states**

**stopped**

**expired**

\* for details, see specification of Gpt\_SetMode()

of:

running expired

Gpt\_StartTimer <sup>3</sup>

-1, n=number of bits). ⌋

t

23 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

If the timer has reached the target time (timer value = target time), the timer shall stop automatically and maintain its timer value unchanged. The channel state shall

running expired stopped

running

Gpt\_StopTimer

**Figure 2: Timer channel in "one-shot mode"**

If the timer has reached the target time (timer value = target time), the timer shall continue running with the value "0" at next timer tick. So, the time interval of the recurrence is: target time + 1. This interval shall be independently of implementation,

**[SWS\_Gpt\_00186]** ⌈If a timer channel is configured in "continuous mode":

**[SWS\_Gpt\_00330]** ⌈If a timer channel is configured in "continuous mode":

the maximum value the timer is able to count (max value = 2<sup>n</sup>

Gpt\_StartTimer <sup>1</sup> Gpt\_StartTimer <sup>2</sup>

If supported by hardware, it shall be possible to realize a free running timer. This means: A timer which rolls over automatically by hardware, if the target time is set to

change from "running" to "expired".⌋

initialized

timer value

target time <sup>1</sup>

0

target time <sup>3</sup>

target time <sup>2</sup>

e.g. interrupt delays. ⌋

running

Gpt\_StartTimer <sup>2</sup>

Time remaining

t

Period 3

t

24 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

**Figure 4: Querying of time elapsed / time remaining for a timer channel in "continuous mode"**

Gpt\_GetTimeElapsed Gpt\_GetTimeRemaining

**[SWS\_Gpt\_00331]** ⌈If supported by hardware, a timer channel shall be able to be configured to call a notification function. If enabled, the function is called when the

Interrupt notifications can be enabled and disabled at runtime individually for each

target time is reached (timer value = target time). ⌋ ( )

Gpt\_GetTimeElapsed Gpt\_GetTimeRemaining

channel by calling of:

Gpt\_EnableNotification Gpt\_DisableNotification

**Figure 3: Timer channel in "continuous mode"**

running stopped

Gpt\_StopTimer

Both, the relative time elapsed and the time remaining can be queried by calling:

Gpt\_StartTimer Target time reached Target time reached

Period 1 Period 2

Time remaining Time elapsed

Gpt\_GetTimeElapsed Gpt\_GetTimeRemaining

Time elapsed

timer value

target time <sup>2</sup> target time <sup>1</sup>

0

initialized

Gpt\_StartTimer <sup>1</sup>

25 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

**Figure 5: GPT driver modes**

Beside the possibility to configure individual timer channels with individual properties, some GPT Predef Timers are defined. The API specified for "GPT timer channels"

**[SWS\_Gpt\_00127]** ⌈If supported by hardware, a timer channel shall be able to be configured as wakeup source of the ECU. If enabled, the wakeup occurs when the

Wakeup interrupts can be enabled and disabled at runtime individually for each

After initialization the GPT driver is in "normal mode". A wakeup interrupt can only occur when the driver is switched to "sleep mode". The operation mode can be set by

For a detailled description on wakeup handling please refer to the ECU State

The operation modes and the possible mode transitions of the GPT driver are shown

Gpt\_DeInit()

Gpt\_Init()

**uninitialized**

**GPT\_MODE\_SLEEP GPT\_MODE\_NORMAL**

Gpt\_SetMode(GPT\_MODE\_SLEEP)

Gpt\_SetMode(GPT\_MODE\_NORMAL)

target time is reached (timer value = target time). ⌋ (SRS\_Gpt\_13601)

channel by calling of:

Gpt\_SetMode

Manager specification [\[8\].](#page-9-5)

initial

Gpt\_DeInit()

<span id="page-24-1"></span><span id="page-24-0"></span>**7.2 GPT Predef Timers**

can not be used for GPT Predef Timers.

calling of:

in [Figure 5.](#page-24-1)

**stm GPT driv er modes**

Gpt\_EnableWakeup Gpt\_DisableWakeup

> **Number of bits**

65535 16 bit 65 ms

-1, n=number of

**Maximum time span** (circa values)

26 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

**[SWS\_Gpt\_00382]** ⌈A GPT Predef Timer is a free running up counter (user point of

bits), the timer shall continue running with the value "0" at next timer tick. ⌋

**duration**

1 µs

GPT\_PREDEF\_TIMER\_1US\_24BIT 16777215 24 bit 16 s GPT\_PREDEF\_TIMER\_1US\_32BIT 4294967295 32 bit 71 minutes GPT\_PREDEF\_TIMER\_100US\_32BIT 100 µs 4294967295 32 bit 4.9 days

**[SWS\_Gpt\_00384]** ⌈A GPT Predef Timer shall have a maximum tick tolerance of +/-

Which GPT Predef Timer(s) can be enabled depends on clock and available timer hardware (prescaler, width of timer register). It is recommended to enable all GPT Predef Timers to ensure compatibility of time based functionality for all platforms.

It is recommended to use one hardware timer per tick duration and to supply the hardware timer directly with the clock source "fclock = 1 / (tick duration)" by good choice of clock and prescaler(s). By this, the values of the timer counter register can be used directly without any need of adaptation (computation) for performance reasons. A lower bit timer can be derived from a higher bit timer by a simple software

For implementation of GPT Predef Timers, special hardware features may be used: Timers may be cascaded asynchronously to use a timer as a prescaler

Timers with bit number greater than 32 bit may be used

duration and lower bit number(s) shall be enabled also. ⌋ ( )

Timers may be cascaded synchronously to extend the timer range (number of

 Assembler code may be used to perform 64 bit arithmetic, if necessary GPT internal, e.g. if a 48 bit timer with tick duration 250 ns or 1 µs is used for all

**[SWS\_Gpt\_00385]** ⌈It shall be possible to configure which GPT Predef Timers are

**[SWS\_Gpt\_00386]** ⌈If a GPT Predef Timer is enabled, the timer(s) with the same tick

**Maximum tick value**

view). If the timer has reached the maximum value (max value = 2<sup>n</sup>

**[SWS\_Gpt\_00383]** ⌈Types of GPT Predef Timers **Name of GPT Predef Timer Tick** 

1 tick to ensure accuracy of time based functionality. ⌋ ( )

GPT\_PREDEF\_TIMER\_1US\_16BIT

(SRS\_Gpt\_13604)

⌋ (SRS\_Gpt\_13605)

mask operation.

bits)

GPT Predef Timers

enabled. ⌋ (SRS\_Gpt\_13606)

*value*

27 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

Implementation specific configuration parameters are allowed if needed, e.g. to

select the used hardware unit.

**7.3 Version checking**

**7.4 Error classification**

may occur in BSW modules.

**7.4.1 Development Errors**

**[SWS\_Gpt\_91000]**⌈

initialized

<span id="page-26-2"></span>the respective subsections below.

API service for initialization called when already

Gpt\_Init [\(SWS\\_Gpt\\_00390\)](#page-32-0)

Gpt\_DeInit [\(SWS\\_Gpt\\_00391\)](#page-34-1)

All enabled GPT Predef Timers run after calling of:

Gpt\_SetMode(GPT\_MODE\_NORMAL) [\(SWS\\_Gpt\\_00392\)](#page-44-1)

Gpt\_SetMode(GPT\_MODE\_SLEEP) [\(SWS\\_Gpt\\_00393\)](#page-44-2)

The current time value of the GPT Predef Timers can be got by calling of:

<span id="page-26-1"></span>For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

Section 7.x "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error* 

API service called without module initialization GPT\_E\_UNINIT 0x0A

API error return code: Init function failed GPT\_E\_INIT\_FAILED 0x0E

API parameter checking: invalid channel GPT\_E\_PARAM\_CHANNEL 0x14

API parameter checking: invalid value GPT\_E\_PARAM\_VALUE 0x15

API parameter checking: invalid pointer GPT\_E\_PARAM\_POINTER 0x16

API parameter checking: invalid mode GPT\_E\_PARAM\_MODE 0x1F

API parameter checking: invalid Predef Timer GPT\_E\_PARAM\_PREDEF\_

GPT\_E\_ALREADY\_

INITIALIZED 0x0D

TIMER 0x17

All enabled GPT Predef Timers are stopped by calling of:

<span id="page-26-0"></span>Gpt\_GetPredefTimerValue (SWS\_Gpt\_00394)

28 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

*Type of error Related error code Error value*

API service called when timer channel is still busy (running) GPT\_E\_BUSY 0x0B

API service called when driver is in wrong mode GPT\_E\_MODE 0x0C

<span id="page-27-0"></span>⌋()

<span id="page-27-1"></span>⌋()

**7.4.2 Runtime Errors**

**7.4.3 Transient Faults**

<span id="page-27-2"></span>There are no transient faults.

**7.4.4 Production Errors**

<span id="page-27-3"></span>There are no production errors.

**7.4.5 Extended Production Errors**

There are no extended production errors.

**[SWS\_Gpt\_91001]**⌈

29 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

*Comment* Implementation specific configuration data structure, see chapter 10 for

*Description* This is the type of the data structure including the configuration set required for

⌋(SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00438, SRS\_BSW\_00305,

<span id="page-28-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

Std\_Types.h Std\_ReturnType

configurable parameters.

Std\_Types.h Std\_VersionInfoType

EcuM EcuM.h EcuM\_WakeupSourceType

*Module Header File Imported Type*

<span id="page-28-1"></span>**8.1 Imported types**

**[SWS\_Gpt\_00278]**⌈

<span id="page-28-2"></span>⌋(SRS\_BSW\_00348)

**8.2 Type Definitions**

<span id="page-28-3"></span>**8.2.1 Gpt\_ConfigType**

*Name* Gpt\_ConfigType

--

*Type* --

<span id="page-28-4"></span>SRS\_BSW\_00414, SRS\_SPAL\_12263)

initializing the GPT timer unit.

**[SWS\_Gpt\_00357]**⌈

*Kind* Structure

*Elements*

*Available* 

*via* Gpt.h

**8.2.2 Gpt\_ChannelType**

*Name* Gpt\_ChannelType

**[SWS\_Gpt\_00358]**⌈

*Kind* Type

Std

Implementation specific. But not all values may be valid within this type. This type shall be chosen in order to have the most efficient implementation on a

The range of this type is µC dependent (width of the timer register) and has to

specific micro controller platform.

be described by the supplier.

<span id="page-29-1"></span>⌋(SRS\_BSW\_00305, SRS\_SPAL\_12063, SRS\_Gpt\_12328)

*Description* Type for reading and setting the timer values (in number of ticks).

30 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

SLEEP 0x01 Operation for reduced power operation mode. In sleep

mode only wakeup capable channels are available.

NORMAL 0x00 Normal operation mode of the GPT

*Derived* 

*Available* 

*from* uint

*Range* -- --

*via* Gpt.h

<span id="page-29-0"></span>⌋(SRS\_BSW\_00305)

**8.2.3 Gpt\_ValueType**

*Name* Gpt\_ValueType

**[SWS\_Gpt\_00359]**⌈

*Kind* Type

*from* uint

*Range* -- --

*via* Gpt.h

**8.2.4 Gpt\_ModeType**

*Name* Gpt\_ModeType

GPT\_MODE\_

GPT\_MODE\_

⌋(SRS\_BSW\_00441, SRS\_BSW\_00305)

*Description* Modes of the GPT driver.

*Kind* Enumeration

**[SWS\_Gpt\_00360]**⌈

*Derived* 

*Available* 

*Range*

*Available* 

*via* Gpt.h

*Description* Numeric ID of a GPT channel.

TIMER\_1US\_16BIT 0x00 GPT Predef Timer with tick duration 1µs

TIMER\_1US\_24BIT 0x01 GPT Predef Timer with tick duration 1µs

TIMER\_1US\_32BIT 0x02 GPT Predef Timer with tick duration 1µs

TIMER\_100US\_32BIT 0x03 GPT Predef Timer with tick duration 100µs

and range 16bit

and range 24bit

and range 32bit

and range 32bit

31 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

module.

Pointer to where to store the version information of this

<span id="page-30-0"></span>**8.2.5 Gpt\_PredefTimerType**

*Name* Gpt\_PredefTimerType

GPT\_PREDEF\_

GPT\_PREDEF\_

GPT\_PREDEF\_

GPT\_PREDEF\_

*Description* Type for GPT Predef Timers

**[SWS\_Gpt\_00389]**⌈

*Range*

*Available* 

*via* Gpt.h

<span id="page-30-1"></span>⌋(SRS\_Gpt\_13605)

**8.3 Function definitions**

**8.3.1 Gpt\_GetVersionInfo**

*Service Name* Gpt\_GetVersionInfo

)

**[SWS\_Gpt\_00279]**⌈

*Service ID [hex]* 0x00

*Parameters (in)* None

*(inout)* None

*Return value* None

*Parameters (out)* VersionInfo

Ptr

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

<span id="page-30-2"></span>This is a list of functions provided for upper layer modules.

void Gpt\_GetVersionInfo (

Std\_VersionInfoType\* VersionInfoPtr

*Kind* Enumeration

32 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

⌋**(SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00438, SRS\_BSW\_00101,** 

**[SWS\_Gpt\_00006]** ⌈The function Gpt\_Init shall initialize the hardware timer

module according to a configuration set referenced by ConfigPtr. ⌋

**[SWS\_Gpt\_00107]** ⌈The function Gpt\_Init shall disable all interrupt notifications,

*Description* Returns the version information of this module.

If the parameter VersionInfoPtr is a null pointer, the function

void Gpt\_Init (

*Parameters (in)* ConfigPtr Pointer to a selected configuration structure

)

Gpt\_GetVersionInfo shall raise the error GPT\_E\_PARAM\_POINTER. ⌋

**[SWS\_Gpt\_00338]** ⌈If development error detection is enabled for the GPT module:

const Gpt\_ConfigType\* ConfigPtr

*Available via* Gpt.h

⌋**(SRS\_BSW\_00407)**

<span id="page-31-0"></span>(SRS\_BSW\_00323)

**[SWS\_Gpt\_00280]**⌈

*Service Name* Gpt\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Gpt.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Description* Initializes the GPT driver.

(SRS\_BSW\_00101, SRS\_SPAL\_12057)

controlled by the GPT driver. ⌋ ( )

**SRS\_BSW\_00358, SRS\_BSW\_00414, SRS\_SPAL\_12057)**

**8.3.2 Gpt\_Init**

*Syntax*

33 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

**[SWS\_Gpt\_00068]** ⌈The function Gpt\_Init shall only initialize the configured resources. Resources that are not configured in the configuration file shall not be

The following rules regarding initialization of controller registers shall apply to this

 **[SWS\_Gpt\_00352]** ⌈If the hardware allows for only one usage of the register, the driver module implementing that functionality is responsible for initializing

**[SWS\_Gpt\_00353]** ⌈If the register can affect several hardware modules and if it

**[SWS\_Gpt\_00354]** ⌈If the register can affect several hardware modules and if it

**[SWS\_Gpt\_00355]** ⌈One-time writable registers that require initialization directly

**[SWS\_Gpt\_00356]** ⌈All other registers shall be initialized by the startup code. ⌋

**[SWS\_Gpt\_00307]** ⌈If development error detection is enabled for the GPT module: If the GPT driver is not in operation mode "uninitialized", the function Gpt\_Init shall

**[SWS\_Gpt\_00258]** ⌈The function Gpt\_Init shall disable all wakeup interrupts,

**[SWS\_Gpt\_00339]** ⌈The function Gpt\_Init shall set the operation mode of the GPT driver to "normal mode". This leads to a behavior like Gpt\_SetMode is called

**[SWS\_Gpt\_00309]** ⌈A re-initialization of the GPT driver by executing the Gpt\_Init

<span id="page-32-0"></span>**[SWS\_Gpt\_00390]** ⌈The function Gpt\_Init shall start all enabled GPT Predef

function requires a de-initialization before by executing a Gpt\_DeInit. ⌋ ( )

after reset shall be initialized by the startup code. ⌋ (SRS\_SPAL\_12461)

is not an I/O register it shall be initialized by the MCU driver. ⌋

is an I/O register it shall be initialized by the PORT driver. ⌋ (SRS\_SPAL\_12461)

touched. ⌋ (SRS\_SPAL\_12125)

(SRS\_SPAL\_12461)

(SRS\_SPAL\_12461)

controlled by the GPT driver. ⌋ ( )

with parameter GPT\_MODE\_NORMAL. ⌋ ( )

Timers at value "0". ⌋ (SRS\_Gpt\_13607)

the register. ⌋ (SRS\_SPAL\_12461)

raise the error GPT\_E\_ALREADY\_INITIALIZED. ⌋ ( )

driver implementation:

34 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

**[SWS\_Gpt\_00194]** ⌈The function Gpt\_DeInit shall be pre compile time

configurable On/Off by the configuration parameter: GptDeInitApi. ⌋

<span id="page-33-0"></span>**8.3.3 Gpt\_DeInit**

**[SWS\_Gpt\_00281]**⌈

*Syntax*

*Service Name* Gpt\_DeInit

*Service ID [hex]* 0x02

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Gpt.h

Gpt\_Init. ⌋ (SRS\_Gpt\_12116)

(SRS\_BSW\_00171)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Description* Deinitializes the GPT driver.

⌋**(SRS\_BSW\_00336, SRS\_SPAL\_12163, SRS\_Gpt\_12116)**

(SRS\_BSW\_00336**,** SRS\_SPAL\_12163, SRS\_Gpt\_12116)

and wakeup interrupts, controlled by the GPT driver. ⌋ ( )

design that the state does not lead to undefined activities in the µC. ⌋

which are allocated by the static configuration. ⌋ (SRS\_Gpt\_12116)

void Gpt\_DeInit (

 void )

**[SWS\_Gpt\_00008]** ⌈The function Gpt\_DeInit shall deinitialize the hardware used by the GPT driver (depending on configuration) to the power on reset state. Values of registers which are not writeable are excluded. It's the responsibility of the hardware

**[SWS\_Gpt\_00105]** ⌈The function Gpt\_DeInit shall disable all interrupt notifications

**[SWS\_Gpt\_00162]** ⌈The function Gpt\_DeInit shall influence only the peripherals,

**[SWS\_Gpt\_00308]** ⌈If a postbuild multiple selectable configuration variant was used, the function Gpt\_DeInit shall further influence only the peripherals, which are allocated by the runtime configuration set passed by the previous call of the function

35 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

**[SWS\_Gpt\_00010]** ⌈The function Gpt\_GetTimeElapsed shall return the time already elapsed. When the channel is in mode "one-shot mode", this is the value

relative to the point in time, the channel has been started. ⌋ (SRS\_Gpt\_12117)

**[SWS\_Gpt\_00363]** ⌈The function Gpt\_DeInit shall set the operation mode of the

**[SWS\_Gpt\_00220]** ⌈If development error detection is enabled for the GPT module:

<span id="page-34-1"></span>**[SWS\_Gpt\_00391]** ⌈The function Gpt\_DeInit shall stop all enabled GPT Predef

Gpt\_ValueType Gpt\_GetTimeElapsed (

Gpt\_ChannelType Channel

*Parameters (in)* Channel Numeric identifier of the GPT channel.

*Return value* Gpt\_ValueType Elapsed timer value (in number of ticks)

**[SWS\_Gpt\_00234]** ⌈If any timer channel is in state "running", the function

If the driver is not initialized, the function Gpt\_DeInit shall raise the error

Gpt\_DeInit shall raise the runtime error GPT\_E\_BUSY. ⌋ ( )

GPT driver to "uninitialized". ⌋ ( )

GPT\_E\_UNINIT. ⌋ (SRS\_BSW\_00406)

*Service Name* Gpt\_GetTimeElapsed

)

*Description* Returns the time already elapsed.

Timers. ⌋ (SRS\_Gpt\_13607)

<span id="page-34-0"></span>**8.3.4 Gpt\_GetTimeElapsed**

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Gpt.h

⌋**(SRS\_Gpt\_12117)**

*Sync/Async* Synchronous

*Reentrancy* Reentrant

**[SWS\_Gpt\_00282]**⌈

*Syntax*

*(if enabled)*

36 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

**[SWS\_Gpt\_00361]** ⌈When the channel is in mode "continuous mode", the return value of Gpt\_GetTimeElapsed is the value relative to the last recurrence (target

**[SWS\_Gpt\_00295]** ⌈If the function Gpt\_GetTimeElapsed is called on a timer channel in state "initialized" (channel started never before), the function shall return

**[SWS\_Gpt\_00297]** ⌈If the function Gpt\_GetTimeElapsed is called on a timer channel in state "stopped", the function shall return the time value at the moment of

**[SWS\_Gpt\_00299]** ⌈If the function Gpt\_GetTimeElapsed is called on a channel configured for "one-shot mode" in state "expired" (timer has reached the target time),

**[SWS\_Gpt\_00113]** ⌈The function Gpt\_GetTimeElapsed shall be fully reentrant,

**[SWS\_Gpt\_00195]** ⌈The function Gpt\_GetTimeElapsed shall be pre compile time

configurable On/Off by the configuration parameter: GptTimeElapsedApi. ⌋

If the driver is not initialized, the function Gpt\_GetTimeElapsed shall raise the error

**[SWS\_Gpt\_00222]** ⌈If development error detection is enabled for GPT module:

**[SWS\_Gpt\_00210]** ⌈If development error detection is enabled for GPT module:

If the parameter Channel is invalid (not within the range specified by configuration), the function Gpt\_GetTimeElapsed shall raise the error GPT\_E\_PARAM\_CHANNEL. ⌋

*Circumstance Timer channel state Return value Development error*

initialized 0 -

running elapsed time -

expired target time -

moment of stopping -

Driver uninitialized - 0 GPT\_E\_UNINIT

stopped elapsed time at

time reached) or to the start of the channel before the first recurrence occurs. ⌋ ( )

the value "0". ⌋ ( )

stopping. ⌋ ( )

(SRS\_BSW\_00171)

*State /*

Driver initialized

( )

the function shall return the target time. ⌋ ( )

GPT\_E\_UNINIT. ⌋ (SRS\_BSW\_00406)

this means even for the same timer channel. ⌋ ( )

37 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

(only one-shot mode)

"Channel" all <sup>0</sup> GPT\_E\_PARAM\_CHANNEL

**Table 3: Summary: Return values and DET errors of Gpt\_GetTimeElapsed**

Gpt\_ValueType Gpt\_GetTimeRemaining (

Gpt\_ChannelType Channel

*Parameters (in)* Channel Numeric identifier of the GPT channel.

*Return value* Gpt\_ValueType Remaining timer value (in number of ticks)

**[SWS\_Gpt\_00083]** ⌈The function Gpt\_GetTimeRemaining shall return the timer value remaining until the target time will be reached next time. The remaining time is

**[SWS\_Gpt\_00301]** ⌈If the function Gpt\_GetTimeRemaining is called on a timer channel in state "initialized" (channel started never before), the function shall return

**[SWS\_Gpt\_00303]** ⌈If the function Gpt\_GetTimeRemaining is called on a timer channel in state "stopped", the function shall return the remaining time value at the

**[SWS\_Gpt\_00305]** ⌈If the function Gpt\_GetTimeRemaining is called on a channel configured for "one-shot mode" in state "expired" (timer has reached the target time),

*Description* Returns the time remaining until the target time is reached.

the "target time" minus the time already elapsed. ⌋ (SRS\_Gpt\_12117)

Invalid parameter

**[SWS\_Gpt\_00283]**⌈

*Syntax*

<span id="page-36-0"></span>**8.3.5 Gpt\_GetTimeRemaining**

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Gpt.h

⌋**(SRS\_Gpt\_12117)**

the value "0". ⌋ ( )

moment of stopping. ⌋ ( )

the function shall return the value "0". ⌋ ( )

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* Gpt\_GetTimeRemaining

)

*(if enabled)*

38 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

**[SWS\_Gpt\_00114]** ⌈The function Gpt\_GetTimeRemaining shall be fully reentrant,

**[SWS\_Gpt\_00196]** ⌈The function Gpt\_GetTimeRemaining shall be pre compile time

configurable On/Off by the configuration parameter: GptTimeRemainingApi. ⌋

**[SWS\_Gpt\_00223]** ⌈If development error detection is enabled for GPT module: If the driver is not initialized, the function Gpt\_GetTimeRemaining shall raise the

**[SWS\_Gpt\_00211]** ⌈If development error detection is enabled for GPT module:

If the parameter Channel is invalid (not within the range specified by configuration),

*Circumstance Timer channel state Return value Development error*

initialized 0 running remaining time -

(only one-shot mode) <sup>0</sup> -

"Channel" all <sup>0</sup> GPT\_E\_PARAM\_CHANNEL

**Table 4: Summary: Return values and DET errors of Gpt\_GetTimeRemaining**

void Gpt\_StartTimer ( Gpt\_ChannelType Channel, Gpt\_ValueType Value

moment of stopping -

Driver uninitialized - 0 GPT\_E\_UNINIT

stopped remaining time at

this means even for the same timer channel. ⌋ ( )

error GPT\_E\_UNINIT. ⌋ (SRS\_BSW\_00406)

GPT\_E\_PARAM\_CHANNEL. ⌋ ( )

*State /*

Driver initialized

Invalid parameter

<span id="page-37-0"></span>**8.3.6 Gpt\_StartTimer**

*Service Name* Gpt\_StartTimer

*Service ID [hex]* 0x05

*Sync/Async* Synchronous

**[SWS\_Gpt\_00284]**⌈

*Syntax*

the function Gpt\_GetTimeRemaining shall raise the error

expired

)

*Reentrancy* Reentrant (but not for the same timer channel)

(SRS\_BSW\_00171)

Channel Numeric identifier of the GPT channel.

Value Target time in number of ticks.

**[SWS\_Gpt\_00274]** ⌈The function Gpt\_StartTimer shall start the selected timer

**[SWS\_Gpt\_00275]** ⌈If configured and enabled, an interrupt notification or a wakeup

**[SWS\_Gpt\_00115]** ⌈The function Gpt\_StartTimer shall be reentrant, if the timer

**[SWS\_Gpt\_00364]** ⌈The state of the selected timer channel shall be changed to

**[SWS\_Gpt\_00212]** ⌈If development error detection is enabled for GPT module:

**[SWS\_Gpt\_00218]** ⌈If development error detection is enabled for GPT module: The function Gpt\_StartTimer shall raise the error GPT\_E\_PARAM\_VALUE if the parameter Value is "0" or not within the allowed range (exceeding the maximum

**[SWS\_Gpt\_00224]** ⌈If development error detection is enabled for GPT module: If the driver is not initialized, the function Gpt\_StartTimer shall raise the error

"running", the function shall raise the runtime error GPT\_E\_BUSY. ⌋ ( )

If the parameter Channel is invalid (not within the range specified by configuration), the function Gpt\_StartTimer shall raise the error GPT\_E\_PARAM\_CHANNEL. ⌋ ( )

interrupt occurs, when the target time is reached. ⌋ (SRS\_Gpt\_12128)

39 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

**[SWS\_Gpt\_00084]** ⌈If the function Gpt\_StartTimer is called on a channel in state

*Parameters (in)*

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Gpt.h

⌋**(SRS\_Gpt\_12128)**

*Description* Starts a timer channel.

channel with a defined target time. ⌋ (SRS\_Gpt\_12128)

channels used in concurrent calls are different. ⌋ ( )

"running" if Gpt\_StartTimer is called. ⌋ ( )

timer resolution). ⌋ (SRS\_BSW\_00323)

GPT\_E\_UNINIT. ⌋ (SRS\_BSW\_00406)

40 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

If the parameter Channel is invalid (not within the range specified by configuration),

**[SWS\_Gpt\_00213]** ⌈If development error detection is enabled for GPT module:

the function Gpt\_StopTimer shall raise the error GPT\_E\_PARAM\_CHANNEL. ⌋ ( )

<span id="page-39-0"></span>**8.3.7 Gpt\_StopTimer**

*Service Name* Gpt\_StopTimer

*Sync/Async* Synchronous

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Gpt.h

channel. ⌋ (SRS\_Gpt\_12119)

change of the channel state). ⌋ ( )

channels used in concurrent calls are different. ⌋ ( )

⌋**(SRS\_Gpt\_12119)**

*Description* Stops a timer channel.

"stopped" if Gpt\_StopTimer is called. ⌋ ( )

)

*Reentrancy* Reentrant (but not for the same timer channel)

*Parameters (in)* Channel Numeric identifier of the GPT channel.

**[SWS\_Gpt\_00013]** ⌈The function Gpt\_StopTimer shall stop the selected timer

**[SWS\_Gpt\_00099]** ⌈If development error detection is enabled for GPT module:

or "expired", the function shall not raise a development error. ⌋ ( )

**[SWS\_Gpt\_00343]** ⌈The state of the selected timer channel shall be changed to

If the function Gpt\_StopTimer is called on a channel in state "initialized", "stopped"

**[SWS\_Gpt\_00344]** ⌈If the function Gpt\_StopTimer is called on a channel in state "initialized", "stopped" or "expired", the function shall leave without any action (no

**[SWS\_Gpt\_00116]** ⌈The function Gpt\_StopTimer shall be reentrant, if the timer

void Gpt\_StopTimer ( Gpt\_ChannelType Channel

**[SWS\_Gpt\_00285]**⌈

*Syntax*

41 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

**[SWS\_Gpt\_00225]** ⌈If development error detection is enabled for GPT module: If the driver is not initialized, the function Gpt\_StopTimer shall raise the error

> void Gpt\_EnableNotification ( Gpt\_ChannelType Channel

*Reentrancy* Reentrant (but not for the same timer channel)

*Parameters (in)* Channel Numeric identifier of the GPT channel.

*Description* Enables the interrupt notification for a channel (relevant in normal mode).

**[SWS\_Gpt\_00014]** ⌈The function Gpt\_EnableNotification shall enable the interrupt notification of the referenced channel configured for notification (see also [SWS\\_Gpt\\_00233\)](#page-51-0). The function shall save an attribute like "notification enabled" of

Comment: This attribute affects the interrupt notification always when the driver is in

**[SWS\_Gpt\_00117]** ⌈The function Gpt\_EnableNotification shall be reentrant, if

**[SWS\_Gpt\_00199]** ⌈The function Gpt\_EnableNotification shall be pre compile

the channel. ⌋ (SRS\_SPAL\_00157, SRS\_SPAL\_12067, SRS\_Gpt\_12121)

"normal mode". In "sleep mode" the attribute has no influence.

the timer channels used in concurrent calls are different. ⌋ ( )

time configurable On/Off by the configuration parameter:

GptEnableDisableNotificationApi. ⌋ (SRS\_BSW\_00171)

<span id="page-40-0"></span>GPT\_E\_UNINIT. ⌋ (SRS\_BSW\_00406)

*Service Name* Gpt\_EnableNotification

)

**8.3.8 Gpt\_EnableNotification**

**[SWS\_Gpt\_00286]**⌈

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Gpt.h

⌋**(SRS\_Gpt\_12121)**

*Sync/Async* Synchronous

*Syntax*

42 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

Comment: This attribute affects the interrupt notification always when the driver is in

*Description* Disables the interrupt notification for a channel (relevant in normal mode).

**[SWS\_Gpt\_00015]** ⌈The function Gpt\_DisableNotification shall disable the interrupt notification of the referenced channel configured for notification (see also [SWS\\_Gpt\\_00233\)](#page-51-0). The function shall save an attribute like "notification disabled" of

the channel. ⌋ (SRS\_SPAL\_00157, SRS\_Gpt\_12122, SRS\_SPAL\_12067)

"normal mode". In "sleep mode" the attribute has no influence.

**[SWS\_Gpt\_00226]** ⌈If development error detection is enabled for GPT module:

**[SWS\_Gpt\_00214]** ⌈If development error detection is enabled for GPT module:

configuration), the function Gpt\_EnableNotification shall raise the error

**[SWS\_Gpt\_00377]** ⌈If development error detection is enabled for GPT module:

<span id="page-41-0"></span>Gpt\_EnableNotification shall raise the error GPT\_E\_PARAM\_CHANNEL. ⌋ ( )

If no valid notification function is configured (GptNotification), the function

void Gpt\_DisableNotification ( Gpt\_ChannelType Channel

*Reentrancy* Reentrant (but not for the same timer channel)

*Parameters (in)* Channel Numeric identifier of the GPT channel.

If the parameter Channel is invalid (not within the range specified by

error GPT\_E\_UNINIT. ⌋ (SRS\_BSW\_00406)

GPT\_E\_PARAM\_CHANNEL. ⌋ ( )

**8.3.9 Gpt\_DisableNotification**

*Service Name* Gpt\_DisableNotification

)

**[SWS\_Gpt\_00287]**⌈

*Service ID [hex]* 0x08

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Gpt.h

⌋**(SRS\_Gpt\_12122)**

*Sync/Async* Synchronous

*Syntax*

If the driver is not initialized, the function Gpt\_EnableNotification shall raise the

43 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

GPT\_MODE\_NORMAL: Normal operation mode of the GPT driver. GPT\_MODE\_SLEEP: Sleep mode of the GPT driver (wakeup

**[SWS\_Gpt\_00118]** ⌈The function Gpt\_DisableNotification shall be reentrant,

**[SWS\_Gpt\_00200]** ⌈The function Gpt\_DisableNotification shall be pre

**[SWS\_Gpt\_00227]** ⌈If development error detection is enabled for GPT module: If the driver is not initialized, the function Gpt\_DisableNotification shall raise

**[SWS\_Gpt\_00217]** ⌈If development error detection is enabled for GPT module:

**[SWS\_Gpt\_00379]** ⌈If development error detection is enabled for GPT module:

<span id="page-42-0"></span>Gpt\_DisableNotification shall raise the error GPT\_E\_PARAM\_CHANNEL. ⌋ ( )

If no valid notification function is configured (GptNotification), the function

If the parameter Channel is invalid (not within the range specified by configuration),

if the timer channels used in concurrent calls are different. ⌋ ( )

the error GPT\_E\_UNINIT. ⌋ (SRS\_BSW\_00406)

GPT\_E\_PARAM\_CHANNEL. ⌋ ( )

**8.3.10 Gpt\_SetMode**

**[SWS\_Gpt\_00288]**⌈

*Service ID [hex]* 0x09

*Parameters (in)* Mode

*(inout)* None

*Parameters (out)* None

*Return value* None

*Parameters* 

*Syntax*

*Service Name* Gpt\_SetMode

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

compile time configurable On/Off by the configuration parameter: GptEnableDisableNotificationApi. ⌋ (SRS\_BSW\_00171)

the function Gpt\_DisableNotification shall raise the error

void Gpt\_SetMode ( Gpt\_ModeType Mode

capable).

*Description* Sets the operation mode of the GPT.

See also Gpt\_ModeType.

44 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

*Available via* Gpt.h

⌋**(SRS\_SPAL\_12169, SRS\_Gpt\_13603)**

shall be disabled. ⌋ (SRS\_Gpt\_13603)

been stopped by entering the sleep mode. ⌋ ( )

GPT\_E\_UNINIT. ⌋ (SRS\_BSW\_00406)

Gpt\_SetMode with parameter GPT\_MODE\_SLEEP. ⌋ ( )

(SRS\_Gpt\_13603)

⌋ ( )

parameter GptReportWakeupSource is enabled. ⌋ ( )

**[SWS\_Gpt\_00151]** ⌈The function Gpt\_SetMode shall set the operation mode of the

**[SWS\_Gpt\_00255]** ⌈The function Gpt\_SetMode is only available if the configuration

The function Gpt\_SetMode shall enable the interrupt notification for all channels which are configured for notification and the notification is enabled (stored attribute) via the function Gpt\_EnableNotification prior. All other interrupt notifications

The function Gpt\_SetMode shall enable the wakeup interrupts for all channels which are configured for wakeup and the wakeup is enabled (stored attribute) via the function Gpt\_EnableWakeup prior. All other wakeup interrupts shall be disabled. ⌋

**[SWS\_Gpt\_00164]** ⌈If the function Gpt\_SetMode is called with parameter Mode has the value GPT\_MODE\_SLEEP: All timer channels in state "running" which are not configured for wakeup or not enabled for wakeup interruption (stored attribute) via Gpt\_EnableWakeup shall be stopped and their state shall be changed to "stopped".

**[SWS\_Gpt\_00165]** ⌈If the parameter Mode has the value GPT\_MODE\_NORMAL, the function Gpt\_SetMode shall not restart automatically the timer channels which have

**[SWS\_Gpt\_00341]** ⌈If the parameter has the value GPT\_MODE\_SLEEP the function Gpt\_SetMode shall not start a wakeup timer automatically. First, the user shall call

**[SWS\_Gpt\_00228]** ⌈If development error detection is enabled for GPT module: If the driver is not initialized, the function Gpt\_SetMode shall raise the error

Gpt\_StartTimer to start a wakeup timer, after this the user shall call

GPT driver to the given mode parameter. ⌋ (SRS\_SPAL\_12169, SRS\_Gpt\_13603)

**[SWS\_Gpt\_00152]** ⌈If the parameter Mode has the value GPT\_MODE\_NORMAL:

**[SWS\_Gpt\_00153]** ⌈If the parameter Mode has the value GPT\_MODE\_SLEEP:

45 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

**[SWS\_Gpt\_00159]** ⌈The function Gpt\_DisableWakeup shall disable the wakeup interrupt of the referenced channel configured for wakeup. The function shall save an

*Description* Disables the wakeup interrupt of a channel (relevant in sleep mode).

**[SWS\_Gpt\_00231]** ⌈If development error detection is enabled for GPT module: The function Gpt\_SetMode shall raise the error GPT\_E\_PARAM\_MODE if the

**[SWS\_Gpt\_00201]** ⌈The function Gpt\_SetMode shall be pre compile time

<span id="page-44-1"></span>**[SWS\_Gpt\_00392]** ⌈If the parameter Mode has the value GPT\_MODE\_NORMAL: If the driver is in "sleep mode", the function Gpt\_SetMode shall restart all enabled

<span id="page-44-2"></span>**[SWS\_Gpt\_00393]** ⌈If the parameter Mode has the value GPT\_MODE\_SLEEP:

The function Gpt\_SetMode shall stop all enabled GPT Predef Timers. ⌋

void Gpt\_DisableWakeup ( Gpt\_ChannelType Channel

*Reentrancy* Reentrant (but not for the same timer channel)

*Parameters (in)* Channel Numeric identifier of the GPT channel.

configurable On/Off by the configuration parameter:

GPT Predef Timers at value "0". ⌋ (SRS\_Gpt\_13607)

GptWakeupFunctionalityApi. ⌋ (SRS\_BSW\_00171)

parameter Mode is invalid. ⌋ ( )

<span id="page-44-0"></span>(SRS\_Gpt\_13607)

**[SWS\_Gpt\_00289]**⌈

*Syntax*

**8.3.11 Gpt\_DisableWakeup**

*Service ID [hex]* 0x0a

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Gpt.h

⌋**(SRS\_Gpt\_13602)**

*Sync/Async* Synchronous

*Service Name* Gpt\_DisableWakeup

)

attribute like "wakeup disabled" of the channel.

46 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

*Description* Enables the wakeup interrupt of a channel (relevant in sleep mode).

Comment: This attribute affects the wakeup interrupt always when the driver is in "sleep mode". In "normal mode" the attribute has no influence. ⌋ (SRS\_Gpt\_13602)

**[SWS\_Gpt\_00157]** ⌈The function Gpt\_DisableWakeup is only feasible, if

**[SWS\_Gpt\_00155]** ⌈The function Gpt\_DisableWakeup shall be reentrant, if the

**[SWS\_Gpt\_00202]** ⌈The function Gpt\_DisableWakeup shall be pre compile time configurable On/Off by the configuration parameter:

**[SWS\_Gpt\_00215]** ⌈If development error detection is enabled for GPT module:

**[SWS\_Gpt\_00229]** ⌈If development error detection is enabled for GPT module:

If the driver is not initialized, the function Gpt\_DisableWakeup shall raise the error

Gpt\_DisableWakeup shall raise the error GPT\_E\_PARAM\_CHANNEL. ⌋ ( )

void Gpt\_EnableWakeup ( Gpt\_ChannelType Channel

*Reentrancy* Reentrant (but not for the same timer channel)

*Parameters (in)* Channel Numeric identifier of the GPT channel.

If the parameter Channel is invalid (not within the range specified by configuration) or channel wakeup is not enabled by configuration (GptEnableWakeup), the function

GptReportWakeupSource is statically configured available. ⌋ ( )

timer channels used in concurrent calls are different. ⌋ ( )

GptWakeupFunctionalityApi. ⌋ (SRS\_BSW\_00171)

<span id="page-45-0"></span>GPT\_E\_UNINIT. ⌋ (SRS\_BSW\_00406)

*Service Name* Gpt\_EnableWakeup

)

**8.3.12 Gpt\_EnableWakeup**

*Service ID [hex]* 0x0b

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Sync/Async* Synchronous

**[SWS\_Gpt\_00290]**⌈

*Syntax*

47 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

**[SWS\_Gpt\_00160]** ⌈The function Gpt\_EnableWakeup shall enable the wakeup interrupt of the referenced channel configured for wakeup. The function shall save an

Comment: This attribute affects the wakeup interrupt always when the driver is in

**[SWS\_Gpt\_00158]** ⌈The function Gpt\_EnableWakeup is only feasible, if

**[SWS\_Gpt\_00156]** ⌈The function Gpt\_EnableWakeup shall be reentrant, if the

**[SWS\_Gpt\_00203]** ⌈The function Gpt\_EnableWakeup shall be pre compile time configurable On/Off by the configuration parameter:

**[SWS\_Gpt\_00230]** ⌈If development error detection is enabled for GPT module:

**[SWS\_Gpt\_00216]** ⌈If development error detection is enabled for GPT module:

Gpt\_EnableWakeup shall raise the error GPT\_E\_PARAM\_CHANNEL. ⌋ ( )

EcuM\_WakeupSourceType WakeupSource

If the driver is not initialized, the function Gpt\_EnableWakeup shall raise the error

If the parameter Channel is invalid (not within the range specified by configuration) or channel wakeup is not enabled by configuration (GptEnableWakeup), the function

attribute like "wakeup enabled" of the channel. ⌋ (SRS\_Gpt\_13602)

"sleep mode". In "normal mode" the attribute has no influence.

GptReportWakeupSource is statically configured available. ⌋ ( )

timer channels used in concurrent calls are different. ⌋ ( )

GptWakeupFunctionalityApi. ⌋ (SRS\_BSW\_00171)

void Gpt\_CheckWakeup (

GPT\_E\_UNINIT. ⌋ (SRS\_BSW\_00406)

<span id="page-46-0"></span>**8.3.13 Gpt\_CheckWakeup**

*Service Name* Gpt\_CheckWakeup

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

**[SWS\_Gpt\_00328]**⌈

*Syntax*

*Service ID [hex]* 0x0c

*Available via* Gpt.h

⌋**(SRS\_Gpt\_13602)**

Information on wakeup source to be checked. The associated GPT

channel can be determined from configuration data.

Checks if a wakeup capable GPT channel is the source for a wakeup event and calls the ECU state manager service EcuM\_SetWakeupEvent in case of a valid

**[SWS\_Gpt\_00321]** ⌈The function Gpt\_CheckWakeup shall check if a wakeup capable GPT channel is the source for a wakeup event and call EcuM\_SetWakeupEvent to indicate a valid timer wakeup event to the ECU State

**[SWS\_Gpt\_00322]** ⌈The function Gpt\_CheckWakeup is only feasible, if

**[SWS\_Gpt\_00323]** ⌈The function Gpt\_CheckWakeup shall be reentrant, by reason

**[SWS\_Gpt\_00324]** ⌈The function Gpt\_CheckWakeup shall be pre compile time

**[SWS\_Gpt\_00325]** ⌈If development error detection is enabled for GPT module: If the driver is not initialized, the function Gpt\_CheckWakeup shall raise the error

GptReportWakeupSource is statically configured available. ⌋ ( )

of possible usage in concurrent interrupt service routines. ⌋ ( )

configurable On/Off by the configuration parameter:

GptWakeupFunctionalityApi. ⌋ ( )

GPT\_E\_UNINIT. ⌋ (SRS\_BSW\_00406)

*Service Name* Gpt\_GetPredefTimerValue

)

<span id="page-47-0"></span>**8.3.14 Gpt\_GetPredefTimerValue**

**[SWS\_Gpt\_00394]**⌈

*Syntax*

48 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

Gpt\_PredefTimerType PredefTimer,

uint32\* TimeValuePtr

Std\_ReturnType Gpt\_GetPredefTimerValue (

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* Gpt.h

Manager [\[8\].](#page-9-5) ⌋ ( )

Wakeup Source

GPT channel wakeup event.

*(in)*

49 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

*Service ID [hex]* 0x0d

*Parameters (inout)* None

*Available via* Gpt.h

⌋(SRS\_Gpt\_13608)

(SRS\_Gpt\_13608)

return E\_NOT\_OK. ⌋ (SRS\_BSW\_00406)

Note:

be used.

Note:

*Sync/Async* Synchronous

*Parameters (in)* PredefTimer GPT Predef Timer

*Parameters (out)* TimeValuePtr Pointer to time value destination data in RAM

*Description* Delivers the current value of the desired GPT Predef Timer.

It is strongly recommended to check the return value of the function

Gpt\_GetPredefTimerValue on user software level. When E\_NOT\_OK is

returned the time value - pointed by TimeValuePtr - may be invalid and must not

**[SWS\_Gpt\_00395]** ⌈The function Gpt\_GetPredefTimerValue shall return the

current value of the GPT Predef Timer passed by PredefTimer. ⌋

**[SWS\_Gpt\_00396]** ⌈If the timer value of the function Gpt\_GetPredefTimerValue

is less than 32 bit (16bit or 24bit timer), the upper bits shall be filled with zero. ⌋ ( )

**[SWS\_Gpt\_00397]** ⌈The function Gpt\_GetPredefTimerValue shall be fully

reentrant, this means even for the same GPT Predef Timer. ⌋ (SRS\_Gpt\_13608)

**[SWS\_Gpt\_00402]** ⌈If the GPT driver is not initialized, in "sleep mode" or the GPT Predef Timer is not enabled, the function Gpt\_GetPredefTimerValue shall

This is to inform user software if the hardware timer is not running, independent of development error detection is enabled for GPT module enabled/disabled for the GPT module. The function Gpt\_GetPredefTimerValue is used by the Time Service module which is part of the Services Layer. The user of the Time Service

module shall have a chance to cope with missed timer support.

*Return value* Std\_ReturnType E\_OK: no error has been detected

E\_NOT\_OK: aborted due to errors

*Reentrancy* Reentrant

50 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

This chapter defines all interfaces, which are required to fulfill the core functionality of

<span id="page-49-3"></span>In this chapter all interfaces required from other modules are listed.

**[SWS\_Gpt\_00398]** ⌈If development error detection is enabled for GPT module: If the driver is not initialized, the function Gpt\_GetPredefTimerValue shall raise the

**[SWS\_Gpt\_00399]** ⌈If development error detection is enabled for GPT module: If the parameter PredefTimer is invalid, the function Gpt\_GetPredefTimerValue

**[SWS\_Gpt\_00400]** ⌈If development error detection is enabled for GPT module: If the

GPT Predef Timer passed by the parameter PredefTimer is not enabled, the function Gpt\_GetPredefTimerValue shall raise the development error

Gpt\_GetPredefTimerValue shall raise the runtime error GPT\_E\_MODE.⌋ ( )

Gpt\_GetPredefTimerValue shall raise the error GPT\_E\_PARAM\_POINTER.⌋

**[SWS\_Gpt\_00403]** ⌈If development error detection is enabled for GPT module: If the

Since the GPT is a driver module it doesn't provide any callback functions for lower

shall raise the development error GPT\_E\_PARAM\_PREDEF\_TIMER. ⌋

**[SWS\_Gpt\_00401]** ⌈If the driver is in "sleep mode", the function

parameter TimeValuePtr is a null pointer, the function

error GPT\_E\_UNINIT. ⌋ (SRS\_BSW\_00406)

GPT\_E\_PARAM\_PREDEF\_TIMER. ⌋ ( )

(SRS\_BSW\_00369, SRS\_BSW\_00323)

<span id="page-49-0"></span>**8.4 Call-back Notifications**

**8.5 Scheduled functions**

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

<span id="page-49-1"></span>layer modules.

<span id="page-49-2"></span>None.

the module.

(SRS\_BSW\_00323)

51 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

**[SWS\_Gpt\_00326]** ⌈EcuM\_CheckWakeup shall be called within the Interrupt Service

Routine, servicing the GPT channel wakeup event on wakeup-capable channels. ⌋ ( )

**[SWS\_Gpt\_00327]** ⌈The ISR´s, providing the wakeup events, shall be responsible

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The names of these kinds of

for resetting the interrupt flags (if needed by hardware). ⌋ (SRS\_SPAL\_12129)

[SWS\_Gpt\_00405]⌈

**8.6.2 Optional Interfaces**

functionality of the module.

*Header* 

EcuM.h

⌋()⌋(SRS\_SPAL\_00157)

<span id="page-50-1"></span>**8.6.3 Configurable Interfaces**

**8.6.3.1 GPT Notification**

**[SWS\_Gpt\_00292]**⌈

*File Description*

Error Det.h Service to report development errors.

EcuM.h Sets the wakeup event.

interfaces is not fixed because they are configurable.

[SWS\_Gpt\_00406]⌈**[]**⌈

*API Function*

Det\_Report-

EcuM\_- Check-Wakeup

EcuM\_Set-Wakeup-Event

*API function Description*

<span id="page-50-0"></span>⌋(**SRS\_SPAL\_00157 ,** SRS\_SPAL\_12064)

Det\_ReportRuntimeError Service to report runtime errors.

This chapter defines all interfaces, which are required to fulfill an optional

This function can be called to check the given wakeup sources. It will pass the argument to the integrator function EcuM\_CheckWakeupHook. It can also be called by the ISR of a wakeup source to set up the PLL and check

other wakeup sources that may be connected to the same interrupt.

52 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

**[SWS\_Gpt\_00362]** ⌈For all available channels, callback functions have to be

*Service Name* Gpt\_Notification\_<channel>

*Sync/Async* Synchronous

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Gpt.h

⌋**(SRS\_BSW\_00375, SRS\_SPAL\_12069)**

(SRS\_BSW\_00375, SRS\_SPAL\_12069)

notification function. ⌋ (SRS\_SPAL\_12129)

declared by the configuration tool. ⌋ ( )

callback function and shall be implemented by the user.

*Description* --

structure. ⌋ ( )

 void )

*Reentrancy* GPT user implementation dependant.

void Gpt\_Notification\_<channel> (

The notification prototype Gpt\_Notification\_<channel> is for the notification

The GPT module's environment shall declare a separate notification for each channel

**[SWS\_Gpt\_00086]** ⌈The callback notifications Gpt\_Notification\_<channel> shall be configurable as pointers to user defined functions within the configuration

**[SWS\_Gpt\_00209]** ⌈Each channel shall provide its own notification if configured. ⌋

<span id="page-51-0"></span>**[SWS\_Gpt\_00233]** ⌈The GPT Driver shall invoke a notification whenever the defined

**[SWS\_Gpt\_00206]** ⌈The ISR´s, providing the timer events, shall be responsible for resetting the interrupt flags (if needed by hardware) and calling the according

**[SWS\_Gpt\_00093]** ⌈When disabled, the GPT Driver will send no notification. ⌋ ( )

target time of the channel is reached. ⌋ (SRS\_SPAL\_12067, SRS\_Gpt\_12120)

to avoid parameters in notification services and to improve run time efficiency.

*Syntax*

53 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

<span id="page-52-0"></span>**8.7 Error detection** 

**[SWS\_Gpt\_00332]** ⌈If the GptDevErrorDetect switch is enabled:

When a development error occurs the corresponding GPT function shall skip the desired functionality (leave service without any action). ⌋ (SRS\_SPAL\_12448)

«module» Gpt

54 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

All functions except Gpt\_Init, Gpt\_DeInit, Gpt\_GetVersionInfo and

Gpt\_Init()

**Figure 6: Sequence Diagram - Gpt\_Init**

The ECU State Manager (EcuM) is responsible for calling the init function.

Gpt\_Init(const Gpt\_ConfigType\*)

<span id="page-53-0"></span>**9 Sequence diagrams**

**9.1 Gpt\_Init**

<span id="page-53-1"></span>Gpt\_SetMode are synchronous and re-entrant.

«module» EcuM

> «Peripheral» GPT Hardware

Timer has reached target time (set by Gpt\_StartTimer) and continuous running.

Timer has reached target time (set by Gpt\_StartTimer) and continuous running.

Timer has reached target time (set by Gpt\_StartTimer) and continuous running.

Description:

Timer is stopped by the user.

stop Channel2

target time reached 2nd time

target time reached 3rd time

target time reached 1st time

read Channel2

start Channel2

«module» Gpt

55 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

**Figure 7: Sequence Diagram - GPT continuous mode**

<span id="page-54-0"></span>**9.2 GPT continuous mode**

Gpt User

Channel 2 is configured as "Continuous Mode"

Gpt\_ValueType)

Gpt\_EnableNotification(Gpt\_ChannelType)

Gpt\_EnableNotification()

Gpt\_StartTimer()

Gpt\_StartTimer(Gpt\_ChannelType,

Gpt\_Notification\_Channel2()

Gpt\_Notification\_Channel2()

Gpt\_GetTimeElapsed()

Gpt\_GetTimeElapsed(Gpt\_ValueType, Gpt\_ChannelType): Gpt\_ValueType

Gpt\_Notification\_Channel2()

Gpt\_Notification\_Channel2()

Gpt\_Notification\_Channel2()

Gpt\_StopTimer(Gpt\_ChannelType)

Gpt\_Notification\_Channel2()

Gpt\_StopTimer()

> «Peripheral» GPT Hardware

Timer has reached target time (set by Gpt\_StartTimer)

«module» Gpt

Description:

Timer is stopped by the user before the timer has expired

timer expired

start Channel1

read Channel1

stop Channel1

start Channel1

56 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

**Figure 8: Sequence Diagram - GPT one-shot mode**

<span id="page-55-0"></span>**9.3 GPT one-shot mode**

Gpt User

Note:

Notification can be used to start the timer again

Gpt\_ValueType)

Channel 1 is configured for "One-shot Mode"

Gpt\_StartTimer(Gpt\_ChannelType,

Gpt\_EnableNotification(Gpt\_ChannelType)

Gpt\_EnableNotification()

Gpt\_StartTimer()

Gpt\_GetTimeRemaining()

Gpt\_StopTimer(Gpt\_ChannelType)

Gpt\_GetTimeRemaining(Gpt\_ValueType, Gpt\_ChannelType): Gpt\_ValueType

Gpt\_StartTimer(Gpt\_ChannelType,

Gpt\_StopTimer()

Gpt\_DeInit()

Gpt\_DeInit()

Gpt\_StartTimer()

Gpt\_Notification\_Channel1()

Gpt\_Notification\_Channel1()

Gpt\_ValueType)

> «Peripheral» GPT Hardware

Timer has reached target time (set by Gpt\_StartTimer) and continuous running.

Timer has reached target time (set by Gpt\_StartTimer) and continuous running.

Timer has reached target time (set by Gpt\_StartTimer) and continuous running.

57 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

**Figure 9: Sequence Diagram - Disable/Enable Notifications**

Description: Notification is re-enabled. Notification for period 3 will be

Gpt\_Notification\_<channel>()

Gpt\_Notification\_<channel>()

Gpt\_DisableNotification()

Gpt\_EnableNotification(Gpt\_ChannelType) Gpt\_EnableNotification()

Gpt\_DisableNotification(Gpt\_ChannelType)

Gpt\_Notification\_<channel>()

Gpt\_Notification\_<channel>()

performed.

<span id="page-56-0"></span>**9.4 Disable/Enable Notifications**

Gpt User

target time the 2nd time (period 2).

enabled.

Description: Notification is disabled, no notification is performed.

Description:

Notification for period 2 is discarded.

The sequence diagram shown in this chapter explains the behavior of the driver, when the notification is disabled, while the timer is still running in continuous mode. If the notification is disabled, the user will not be informed, when the timer reaches the

This notification is discarded and not made up again, when the notification is re-

Gpt\_EnableNotification()

Gpt\_EnableNotification(Gpt\_ChannelType)

Gpt\_StartTimer(Gpt\_ChannelType,

Gpt\_ValueType)

Gpt\_StartTimer()

«module» Gpt

start Channel

target time reached 1st time (period 1)

target time reached 2nd time (period 2)

target time reached 3rd time (period 3)

58 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

Note: Sequence charts on timer wakeup can be found in the ECU state manager

<span id="page-57-0"></span>**9.5 Wakeup**

specification [\[8\].](#page-9-5)

59 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

<span id="page-58-0"></span>**10 Configuration specification**

**10.1 How to read this chapter**

comprehension.

*SWS\_BSWGeneral.*

GPT

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-58-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter [10.1](#page-58-1) in the specification to guarantee

Chapter [10.2](#page-59-0) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

<span id="page-58-1"></span>Chapter [10.3](#page-68-1) specifies published information of the module GPT

This container is the base of a Configuration Set which contains the configured GPT channels. This way, different configuration sets can be defined for post-build

<sup>1</sup>This container contains all configuration switches for configuring optional API services of the GPT driver.

(parameters) of the GPT Driver

60 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

<span id="page-59-0"></span>**10.2Containers and configuration parameters**

meanings of the parameters describe Chapter [7](#page-21-0) and Chapter [8.](#page-28-0)

<span id="page-59-1"></span>mappings which are not supported by the implementation.⌋()

*Module Description* Configuration of the Gpt (General Purpose Timer) module.

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

GPT Driver

*SWS Item* **ECUC\_Gpt\_00336 :** 

**10.2.1 Gpt**

*Included Containers* 

s

*Module Name Gpt*

*Post-Build Variant Support* true

GptConfigurationOfOptApiService

*Parent Container* Gpt

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

GptChannelConfigSet 1

<span id="page-59-2"></span>**10.2.2 GptDriverConfiguration**

*SWS Item* **ECUC\_Gpt\_00183 :**  *Container Name* GptDriverConfiguration

*SWS Item* **ECUC\_Gpt\_00321 :**  *Name* GptDevErrorDetect *Parent Container* GptDriverConfiguration

*Type* EcucBooleanParamDef

The following chapters summarize all configuration parameters. The detailed

[SWS\_Gpt\_00407] ⌈The GPT module shall reject configurations with partition

process.

GptDriverConfiguration 1 This container contains the module-wide configuration

*Description* This container contains the module-wide configuration (parameters) of the

 true: detection and notification is enabled. false: detection and notification is disabled.

*Description* Switches the development error detection and notification on or off.

61 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

*Description* Maps the GPT driver to zero or multiple ECUC partitions to make the driver

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables/disables the GPT Predef Timer 100µs32bit.

*Value Configuration Class Pre-compile time* X All Variants

GPT\_PREDEF\_TIMER\_1US\_16\_-

*Description* Enables/Disables wakeup source reporting.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

GPT\_PREDEF\_TIMER\_1US\_16\_24\_-

GPT\_PREDEF\_TIMER\_1US\_DISABLED disabled

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Gpt\_00334 :** 

*Parent Container* GptDriverConfiguration

*Type* EcucEnumerationParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope /* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Configuration* 

*Dependency* 

*Value* 

*Class* 

*SWS Item* **ECUC\_Gpt\_00335 :** 

*Parent Container* GptDriverConfiguration

*Type* EcucBooleanParamDef

*Name* GptPredefTimer1usEnablingGrade

*Range* GPT\_PREDEF\_TIMER\_1US\_16BIT\_- ENABLED

24BIT\_ENABLED

32BIT\_ENABLED

scope: ECU

*SWS Item* **ECUC\_Gpt\_00322 :**  *Name* GptReportWakeupSource *Parent Container* GptDriverConfiguration

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Gpt\_00337 :**  *Name* GptEcucPartitionRef *Parent Container* GptDriverConfiguration

*Name* GptPredefTimer100us32bitEnable

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Specifies the grade of enabling the GPT Predef Timers with 1µs tick duration.

16bit timer enabled

16 and 24bit timers enabled

16, 24 and 32bit timers enabled

API available in the according partition. Depending on the addressed timer

a) In case of partition local timer resources (n:1 mapping) the API operates

b) In case of global timer resources (1:m mapping) the API operates on the global timer resource either by protected access to the resource or by

kernel to a certain core. The ECUC partition referenced is a subset of the

This container contains a parameter, which represents a reference to a container of the type McuClockReferencePoint

Note: The kernel reference shall not be set in case the GPT driver is implemented without a kernel (refer to definition of GptEcucPartitionRef).

as an independent instance in the according ECUC partition.

resource the interfaces operate as follows:

*Pre-compile time* X All Variants

*Description* Maps the GPT kernel to zero or one ECUC partitions to assign the driver

*Pre-compile time* X All Variants

(defined in module MCU).

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

ECUC partitions where the GPT driver is mapped to.

implementing an according kernel.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 0..\*

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Scope / Dependency* scope: ECU

GptClockReferencePoint 1..\*

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Included Containers* 

*SWS Item* **ECUC\_Gpt\_00338 :**  *Name* GptKernelEcucPartitionRef *Parent Container* GptDriverConfiguration

*Type* Reference to [ EcucPartition ]

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Class* 

*Type* Reference to [ EcucPartition ]

62 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

63 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

**Figure 10: Scope of the GPT Driver configuration**

[SWS\_Gpt\_CONSTR\_00001] ⌈ The ECUC partitions referenced by

GptKernelEcucPartitionRef shall be a subset of the ECUC partitions referenced by

[SWS\_Gpt\_CONSTR\_00003] ⌈ If GptEcucPartitionRef references one or more

ECUC partitions, GptKernelEcucPartitionRef shall have a multiplicity of one and

[SWS\_Gpt\_CONSTR\_00005] ⌈ In case of partition local timer resources, the module

will operate as an independent instance in each of the partitions, means the called

**GPT HW GPT**

Init

**Module1 HW**

I/O Hardware

Abstraction OS

Ticks

*Configuration of GPT resources*

1 Tick x s

**Module2 HW**

**Prescaler**

MCU Driver GPT Driver

**µC**

GptEcucPartitionRef.⌋()

**PLL**

HW

Description Configurator

Prescaler value

**Prescaler**

reference one of these ECUC partitions as well.⌋()

API will only target the partition it is called in.⌋()

*Configuration of shared resources*

This container contains a parameter, which represents a reference to a container of the type McuClockReferencePoint (defined in module MCU). A container is needed to support multiple clock references (hardware

The configuration editor for the GPT module can support the integrator by only allowing a selection of those clock reference points that can be

The desired frequency (desired by GPT) has to be the same as the selected and provided frequency of the MCU configuration. This has to be

This container is the base of a Configuration Set which contains the configured GPT channels. This way, different configuration sets can be

*Description* Reference to a container of the type McuClockReferencePoint, to select an

connected physically to the GPT hardware peripheral.

64 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

GptChannelConfiguration 1..\* This container contains the channel specific configuration of the GPT Driver.

<span id="page-63-0"></span>**10.2.3 GptClockReferencePoint**

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-63-1"></span>**10.2.4 GptChannelConfigSet**

*Parent Container* Gpt

*Configuration Parameters* 

*Included Containers* 

*Description* 

*SWS Item* **ECUC\_Gpt\_00269 :**  *Container Name* GptChannelConfigSet

<span id="page-63-2"></span>**10.2.5 GptChannelConfiguration**

*SWS Item* **ECUC\_Gpt\_00184 :**  *Container Name* GptChannelConfiguration

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_Gpt\_00329 :**  *Container Name* GptClockReferencePoint *Parent Container* GptDriverConfiguration

*SWS Item* **ECUC\_Gpt\_00330 :**  *Name* GptClockReference *Parent Container* GptClockReferencePoint

dependent).

input clock.

*Type* Reference to [ McuClockReferencePoint ]

*Value Configuration Class Pre-compile time* X All Variants

checked automatically.

*Link time* -- *Post-build time* --

defined for post-build process.

continues running with the value "zero"

stops automatically (timer expired).

65 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

*Description* Maximum value in ticks, the timer channel is able to count. With the next

*Parent Container* GptChannelConfigSet

*SWS Item* **ECUC\_Gpt\_00308 :** 

*Parent Container* GptChannelConfiguration

*Name* GptChannelId

*Range* 0 .. 4294967295

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Gpt\_00309 :**  *Name* GptChannelMode

*Parent Container* GptChannelConfiguration

*Type* EcucEnumerationParamDef

scope: ECU

*SWS Item* **ECUC\_Gpt\_00331 :**  *Name* GptChannelTickFrequency *Parent Container* GptChannelConfiguration

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Gpt\_00332 :**  *Name* GptChannelTickValueMax *Parent Container* GptChannelConfiguration

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope /* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* [0 .. INF]

*Scope / Dependency* scope: ECU

*Configuration* 

*Dependency* 

*Value* 

*Class* 

*Description* Configuration of an individual GPT channel.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Channel Id of the GPT channel. This value will be assigned to the symbolic

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Description* Specifies the behavior of the timer channel after the target time is reached.

*Link time* --

*Description* Specifies the tick frequency of the timer channel in Hz.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Range* GPT\_CH\_MODE\_CONTINUOUS After reaching the target time, the timer

name derived of the GptChannelConfiguration container short name.

again.

GPT\_CH\_MODE\_ONESHOT After reaching the target time, the timer

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

66 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

tick, the timer rolls over to zero.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Function pointer to callback function (for non-wakeup notification)

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Reference to the GptClockReferencePoint from which the channel

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

clock is derived.

*Type* Reference to [ GptClockReferencePoint ]

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

18446744073709551615

*Description* Enables wakeup capability of MCU for a channel.

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 1

*Post-Build Variant Value* true

*SWS Item* **ECUC\_Gpt\_00333 :**  *Name* GptChannelClkSrcRef *Parent Container* GptChannelConfiguration

*SWS Item* **ECUC\_Gpt\_00311 :**  *Name* GptEnableWakeup *Parent Container* GptChannelConfiguration

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Gpt\_00312 :**  *Name* GptNotification

*Parent Container* GptChannelConfiguration

*Type* EcucFunctionNameDef

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Type* EcucIntegerParamDef

*Post-build time* X VARIANT-POST-BUILD

access to this channel group. The ECUC partitions referenced are a subset of the ECUC partitions where the GPT driver is mapped to.

*Description* Maps a GPT channel to zero or multiple ECUC partitions to limit the

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

GptWakeupConfiguration 0..1 Function pointer to callback function (for non-wakeup notification).

[SWS\_Gpt\_CONSTR\_00002] ⌈The ECUC partitions referenced by

GptGroupEcucPartitionRef shall be a subset of the ECUC partitions referenced by

[SWS\_Gpt\_CONSTR\_00004] ⌈If GptEcucPartitionRef references one or more ECUC

partitions, GptKernelEcucPartitionRef shall have a multiplicity of greater than zero

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-66-0"></span>and reference one or several of these ECUC partitions as well.⌋()

State Manager.

*Description* Function pointer to callback function (for wakeup notification).

*Container Name Multiplicity Scope / Dependency* 

*Scope / Dependency* scope: local

*Multiplicity* 0..\*

*Scope / Dependency* scope: ECU

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Included Containers* 

GptEcucPartitionRef.⌋()

*Configuration Parameters* 

*Multiplicity* 1

**10.2.6 GptWakeupConfiguration**

*SWS Item* **ECUC\_Gpt\_00235 :**  *Container Name* GptWakeupConfiguration *Parent Container* GptChannelConfiguration

*SWS Item* **ECUC\_Gpt\_00313 :**  *Name* GptWakeupSourceRef *Parent Container* GptWakeupConfiguration

*Class* 

*SWS Item* **ECUC\_Gpt\_00339 :** 

*Name* GptChannelEcucPartitionRef *Parent Container* GptChannelConfiguration

*Type* Reference to [ EcucPartition ]

67 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

*Description* In case the wakeup-capability is true this value is transmitted to the Ecu

Implementation Type: reference to EcuM\_WakeupSourceType

68 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

*Type* Symbolic name reference to [ EcuMWakeupSource ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This container contains all configuration switches for configuring optional

API services of the GPT driver.

*Description* Adds / removes the service Gpt\_DeInit() from the code.

*Link time* -- *Post-build time* --

*Description* Adds / removes the services Gpt\_EnableNotification() and

*Link time* -- *Post-build time* --

*Description* Adds / removes the service Gpt\_GetTimeElapsed() from the code

Gpt\_DisableNotification from the code.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Post-build time* X VARIANT-POST-BUILD

*Post-Build Variant Value* true

*No Included Containers* 

*Parent Container* Gpt

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-67-0"></span>**10.2.7 GptConfigurationOfOptApiServices**

*Container Name* GptConfigurationOfOptApiServices

*Parent Container* GptConfigurationOfOptApiServices

*SWS Item* **ECUC\_Gpt\_00193 :** 

*SWS Item* **ECUC\_Gpt\_00314 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Gpt\_00315 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Gpt\_00317 :**  *Name* GptTimeElapsedApi

*Type* EcucBooleanParamDef

*Parent Container* GptConfigurationOfOptApiServices

*Name* GptEnableDisableNotificationApi *Parent Container* GptConfigurationOfOptApiServices

*Name* GptDeinitApi

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

69 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

**[SWS\_Gpt\_00380]** ⌈The standardized common published parameters as required by SRS\_BSW\_00402 in the SRS General on Basic Software Modules [\[3\]](#page-9-6) shall be published within the header file of this module and need to be provided in the BSW

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

<span id="page-68-1"></span><span id="page-68-0"></span>**10.3 Published Information**

*SWS Item* **ECUC\_Gpt\_00318 :**  *Name* GptTimeRemainingApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Gpt\_00319 :**  *Name* GptVersionInfoApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Gpt\_00320 :**  *Name* GptWakeupFunctionalityApi

*Type* EcucBooleanParamDef

*Parent Container* GptConfigurationOfOptApiServices

*Parent Container* GptConfigurationOfOptApiServices

*Parent Container* GptConfigurationOfOptApiServices

*Link time* -- *Post-build time* --

*Description* Adds / removes the service Gpt\_GetTimeRemaining() from the code.

*Link time* -- *Post-build time* --

*Description* Adds / removes the service Gpt\_GetVersionInfo() from the code.

*Link time* -- *Post-build time* --

*Description* Adds / removes the services Gpt\_SetMode(), Gpt\_EnableWakeup()

*Link time* -- *Post-build time* --

Gpt\_DisableWakeup() and Gpt\_CheckWakeup() from the code.

70 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

Module Description. The according module abbreviation can be found in the List of

Additional module-specific published parameters are listed below if applicable.

Basic Software Modules [\[1\].](#page-9-7) ⌋ ( )

71 of 71 Document ID 30: AUTOSAR\_SWS\_GPTDriver

<span id="page-70-0"></span>**11 Not applicable requirements**

SRS\_SPAL\_12265)

**[SWS\_Gpt\_00381]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00344, SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_00170, SRS\_BSW\_00398, SRS\_BSW\_00416, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00325, SRS\_BSW\_00342, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00373, SRS\_BSW\_00335, SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00328, SRS\_BSW\_00006, SRS\_BSW\_00439, SRS\_BSW\_00357, SRS\_BSW\_00377, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00440, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00009, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_BSW\_00334, SRS\_SPAL\_12462, SRS\_SPAL\_12463, SRS\_SPAL\_12068, SRS\_SPAL\_12075, SRS\_SPAL\_12064, SRS\_SPAL\_12077, SRS\_SPAL\_12078, SRS\_SPAL\_12092,