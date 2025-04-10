Incporporated concept MCAL Multicore Distribution (Draft) Removal of obsolete elements

Fixed document structure for

automated document processing

Added classification for Runtime

 Removed SWS\_Pwm\_20069, SWS\_Pwm\_10120 and

 Updated Pwm\_GetOutputState return value requirement SWS\_Pwm\_30051 and its

Updated Configuration Class for

Removed definition of Configuration

Removed Unresolved References of

Removed requirements with respect

Updated trace reference for code file

Header File Cleanup

SWS\_Pwm\_20120

references

variants

diagram

PwmChannelID

BSW requirements

to NULL\_PTR check DET has been renamed

structure requirement

Updated Header file structure

error

1 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of PWM Driver

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

2018-10-31 4.4.0 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 037

**Document Status** Final

**Part of Standard Release** 4.4.0

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

**Document Change History**

Introduction of

Editorial changes

Editorial changes

documentation

New Error symbol:

explaining

of zero period.

ID is unique.

Legal disclaimer revised

Legal disclaimer revised

be reported if API

ode

chapter

McuClockReferencePoint

Updated requirements related to

Updated Scheduled Functions

Removed chapter(s) on change

 Added ECU degradation concept Adapted to new SWS BSW General

Re-formulated SWS\_Pwm\_00045

PWM\_E\_PARAM\_POINTER, shall

explained in case of an input value

 Added the chapter Debug Support Splitted some requirements so each

Pwm\_GetVersionInfo service is called with a NULL parameter Updated the chapter Version Check

Maintenance in phrasing and

 The behavior of the function Pwm\_SetPeriodAndDuty is

Split memory map header

PwmPowerStateAsynchTransitionM

**Date Release Changed by Change Description**

Release Management

Release Management

Administration

Administration

Administration

Administration

Administration

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

 Tables generated from UML-models and UML-diagrams linked to UML-

requirements in preparation of CT-

Reactivation concept for IDLE PWM

already initialized module added

Development error in case of

Document meta information

Small layout adaptations made

 Updated file include structure Added configuration macros ON/OFF for PWM APIs

Renamed configuration parameter

PwmPeriodUpdatedEndperiod Updated PWM signal description

 Document structure adapted to common Release 2.0 SWS

Modify abstraction level of PWM

 Notifications are configurable Update the configuration of the

 Legal disclaimer revised "Advice for users" revised "Revision Information" added

PWM\_PERIOD\_UPDATED\_ENDPE

General improvements of

3 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

**Document Change History**

model

development

extended

RIOD to

figure

Template.

channel

module

Initial Release

channels adapted

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

4 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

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

7 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

**Figure 1: PWM signal description**

<span id="page-6-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module PWM driver.

period time.

This specification specifies the functionality, API and the configuration of the

microcontroller. The type of the PWM signal (for example center Align, left Align, Etc..

Each PWM channel is linked to a hardware PWM which belongs to the

) is not defined within this specification and is left up to the implementation.

The driver provides functions for initialization and control of the microcontroller internal PWM stage (pulse width modulation). The PWM module generates pulses with variable pulse width. It allows the selection of the duty cycle and the signal

8 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

*Acronym: Description:*

*Abbreviation: Description:*

PWM Output

State

AUTOSAR glossary. These must appear in a local glossary.

Pwm\_SetOutputToIdle or Pwm\_DeInit PWM Polarity Defines the starting output state of each PWM channel

PWM Channel Numeric identifier linked to a hardware PWM.

 High. Low.

PWM period Defines the period of the PWM signal.

period.

PWM Pulse Width Modulation. DEM Diagnostic Event Manager. DET Default Error Tracer. MCU Microcontroller Unit. PLL Phase Locked Loop. ISR Interrupt Service Routine.

Acronyms and abbreviations that have a local scope are not contained in the

Defines the output state for a PWM signal. It could be:

PWM Idle State The idle state represents the output state of the PWM channel after the call of

PWM Duty cycle Defines a percentage of the starting level (could be high or low) related to the

9 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[9\]](#page-8-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-8-0"></span>**3 Related documentation**

**[1]** Layered Software Architecture

**[2]** General Requirements on SPAL

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

**[4]** Specification of Default Error Tracer

AUTOSAR\_SWS\_MCUDriver.pdf

**[6]** Specification of ECU Configuration,

**[8]** List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList

<span id="page-8-2"></span>**3.2 Related specification**

required specification for PWM Driver.

**[5]** Specification of MCU Driver

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

**[7]** Basic Software Module Description Template,

<span id="page-8-3"></span>**[9]** General Specification of Basic Software Modules

BSW General), which is also valid for PWM Driver.

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

**[3]** General Requirements on Basic Software Modules

<span id="page-8-1"></span>**3.1 Input documents** 

10 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

<span id="page-9-0"></span>**4 Constraints and assumptions**

**[SWS\_Pwm\_00001]** ⌈The Pwm SWS does not cover PWM emulation on general

 Power State Control APIs are implementable only if the MCAL driver owns the complete underlying HW peripheral i.e. the HW peripheral is not accessed by

<span id="page-9-1"></span>**4.1 Limitations**

No restrictions.

purpose I/O.⌋ (SRS\_Pwm\_12386)

other MCAL modules.

<span id="page-9-2"></span>**4.2 Applicability to car domains**

11 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

<span id="page-10-0"></span>**5 Dependencies to other modules**

The PWM Driver depends on the following modules:

(SRS\_BSW\_00346, SRS\_BSW\_00158, SRS\_BSW\_00314)

signals to peripherals.

<span id="page-10-1"></span>**5.1 File structure**

<span id="page-10-2"></span>**5.1.1 Code file structure**

<span id="page-10-3"></span>**5.1.2 Header file structure**

The PWM depends on the system clock. Thus, changes of the system clock (e.g.

PLL on PLL off) also affect the clock settings of the PWM hardware.

 MCU Driver: To set prescaler, system clock and PLL. **PWM142** DET: Default Error Tracer in Development mode. **PWM143**

The document 087\_AUTOSAR\_ECU\_Configuration contains a chapter 4.6 -

*Clock Tree Configuration*, which details the mechanism to deliver reference clock

**[SWS\_Pwm\_00065]** ⌈The Pwm SWS shall not define the code file structure.⌋

 **[SWS\_Pwm\_50075]** ⌈Pwm.c shall include Pwm.h, Det.h and .⌋ ()

**[SWS\_Pwm\_70075]** ⌈Pwm\_Irq.c shall include Pwm.h.⌋ ()

PORT Driver: To set the port pin functionality. **PWM141**

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00007

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

12 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

<span id="page-11-0"></span>**6 Requirements traceability**

SRS\_BSW\_00003 All software modules shall provide

information

SRS\_BSW\_00005 Modules of the µC Abstraction

SRS\_BSW\_00006 The source code of software

SRS\_BSW\_00007 All Basic SW Modules written in C

SRS\_BSW\_00009 All Basic SW Modules shall be

SRS\_BSW\_00010 The memory consumption of all

platforms.

function

SRS\_BSW\_00101 The Basic Software Module shall

SRS\_BSW\_00159 All modules of the AUTOSAR Basic

configuration

SRS\_BSW\_00160 Configuration files of AUTOSAR

SRS\_BSW\_00161 The AUTOSAR Basic Software

for human beings

software layers

abstraction layer

drivers or modules

plausibility checks

SRS\_BSW\_00162 The AUTOSAR Basic Software

SRS\_BSW\_00164 The Implementation of interrupt

SRS\_BSW\_00167 All AUTOSAR Basic Software

common standard.

version and identification

Layer (MCAL) may not have hard coded horizontal interfaces

modules above the µC Abstraction

processor and compiler dependent.

Layer (MCAL) shall not be

language shall conform to the MISRA C 2012 Standard.

documented according to a

Basic SW Modules shall be documented for a defined configuration for all supported

be able to initialize variables and hardware in a separate initialization

SRS\_BSW\_00158 - SWS\_Pwm\_00065

Software shall support a tool based

Basic SW module shall be readable

shall provide a microcontroller abstraction layer which provides a standardized interface to higher

shall provide a hardware

service routines shall be done by the Operating System, complex

Modules shall provide configuration rules and constraints to enable

**Requirement Description Satisfied by**

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00065

SWS\_Pwm\_00045, SWS\_Pwm\_00047, SWS\_Pwm\_00117, SWS\_Pwm\_10051, SWS\_Pwm\_20051, SWS\_Pwm\_30051

SWS\_Pwm\_10080, SWS\_Pwm\_10082, SWS\_Pwm\_10083, SWS\_Pwm\_10084, SWS\_Pwm\_10085, SWS\_Pwm\_20080, SWS\_Pwm\_20082, SWS\_Pwm\_20083, SWS\_Pwm\_20084, SWS\_Pwm\_20085

13 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

SRS\_BSW\_00168 SW components shall be tested by

in the Basis-SW

SRS\_BSW\_00170 The AUTOSAR SW Components

SRS\_BSW\_00171 Optional functionality of a Basic-

pre-compile-time

SRS\_BSW\_00172 The scheduling strategy that is built

unambiguous name

necessary information

Modules shall only export information needed by other

SRS\_BSW\_00300 All AUTOSAR Basic Software

SRS\_BSW\_00301 All AUTOSAR Basic Software

SRS\_BSW\_00302 All AUTOSAR Basic Software

modules

SRS\_BSW\_00304 All AUTOSAR Basic Software

SRS\_BSW\_00306 AUTOSAR Basic Software Modules

SRS\_BSW\_00308 AUTOSAR Basic Software Modules

independent

SRS\_BSW\_00309 All AUTOSAR Basic Software

keyword

SRS\_BSW\_00314 All internal driver modules shall

SRS\_BSW\_00323 All AUTOSAR Basic Software

types

a function defined in a common API

shall provide information about their dependency from faults, signal qualities, driver demands

SW component that is not required in the ECU shall be configurable at

inside the Basic Software Modules shall be compatible with the strategy used in the system

Modules shall be identified by an

Modules shall only import the

Modules shall use the following data types instead of native C data

shall be compiler and platform

SRS\_BSW\_00305 Data types naming convention SWS\_Pwm\_00153

SRS\_BSW\_00307 Global variables naming convention SWS\_Pwm\_00153

shall not define global data in their header files, but in the C file

Modules shall indicate all global data with read-only purposes by explicitly assigning the const

SRS\_BSW\_00310 API naming convention SWS\_Pwm\_00153 SRS\_BSW\_00312 Shared code shall be reentrant SWS\_Pwm\_00153

> separate the interrupt frame definition from the service routine

parameters for validity

Modules shall check passed API

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00010

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00070

SWS\_Pwm\_00065

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_20002, SWS\_Pwm\_30002, SWS\_Pwm\_40002, SWS\_Pwm\_50002

14 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

SRS\_BSW\_00325 The runtime of interrupt service

kept short

SRS\_BSW\_00328 All AUTOSAR Basic Software

SRS\_BSW\_00330 It shall be allowed to use macros

SRS\_BSW\_00331 All Basic Software Modules shall

information

SRS\_BSW\_00333 For each callback function it shall

SRS\_BSW\_00334 All Basic Software Modules shall

the meta data

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00337 Classification of development errors

SRS\_BSW\_00341 Module documentation shall

SRS\_BSW\_00342 It shall be possible to create an

even mixed

SRS\_BSW\_00343 The unit of time for specification

SRS\_BSW\_00346 All AUTOSAR Basic Software

SRS\_BSW\_00347 A Naming seperation of different

SRS\_BSW\_00348 All AUTOSAR standard types and

header file

SRS\_BSW\_00350 All AUTOSAR Basic Software

in place

physical time unit

of code

routines and functions that are running in interrupt context shall be

SRS\_BSW\_00327 Error values naming convention SWS\_Pwm\_00153

Modules shall avoid the duplication

instead of functions where source code is used and runtime is critical

strictly separate error and status

be specified if it is called from

provide an XML file that contains

SRS\_BSW\_00335 Status values naming convention SWS\_Pwm\_00153

contains all needed informations

AUTOSAR ECU out of modules provided as source code and modules provided as object code,

and configuration of Basic SW modules shall be preferably in

Modules shall provide at least a

instances of BSW drivers shall be

enabling/disabling of detection and reporting of development errors.

SRS\_BSW\_00353 All integer type definitions of target SWS\_Pwm\_00153

constants shall be placed and organized in a standard type

Modules shall allow the

basic set of module files

interrupt context or not

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00117

SWS\_Pwm\_40002, SWS\_Pwm\_50002

SWS\_Pwm\_00045, SWS\_Pwm\_00047, SWS\_Pwm\_00117, SWS\_Pwm\_10051, SWS\_Pwm\_20002, SWS\_Pwm\_20051, SWS\_Pwm\_30002, SWS\_Pwm\_30051, SWS\_Pwm\_40002, SWS\_Pwm\_50002

15 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

SRS\_BSW\_00385 List possible error notifications SWS\_Pwm\_20002, SWS\_Pwm\_30002,

and compiler specific scope shall be placed and organized in a single

standard return type shall be

implemented by AUTOSAR Basic Software Modules shall be void

Modules callback functions shall avoid return types other than void if

callback functions are allowed to

keywords of compiler specific scope shall be placed and organized in a compiler specific type and keyword header

API parameter is forbidden for all AUTOSAR Basic Software Modules

each AUTOSAR Basic Software Module shall be named according

the defined convention

report wake-up reasons

return a module specific types

specifications shall specify which other configuration files from other modules they use at least in the

configuration for detecting an error

BSW module is initialized shall be initialized with value 0 before any

instances of configuration parameters shall be available

type header SRS\_BSW\_00357 For success/failure of an API call a

SRS\_BSW\_00358 The return type of init() functions

SRS\_BSW\_00359 All AUTOSAR Basic Software

possible

SRS\_BSW\_00360 AUTOSAR Basic Software Modules

have parameters

SRS\_BSW\_00361 All mappings of not standardized

SRS\_BSW\_00371 The passing of function pointers as

SRS\_BSW\_00373 The main processing function of

SRS\_BSW\_00375 Basic Software Modules shall

SRS\_BSW\_00377 A Basic Software Module can

type

SRS\_BSW\_00383 The Basic Software Module

description

SRS\_BSW\_00386 The BSW shall specify the

SRS\_BSW\_00401 Documentation of multiple

SRS\_BSW\_00406 A static status variable denoting if a

SRS\_BSW\_00378 AUTOSAR shall provide a boolean

defined

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

16 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

APIs of the BSW module is called

Modules configuration parameters shall be named according to a

instances of BSW modules shall be

a configuration structure as single

exclusively for one module shall be separated into a dedicated header

SW-C shall report error events only after the DEM is fully operational.

interfaces shall be describable with the means of the SW-C Template

functions shall not be allowed to

template shall provide means to model the defined trigger conditions

consistency of data which is shared

documented in the BSW module

main processing function(s) has to be executed in a specific order or

SRS\_BSW\_00429 Access to OS is restricted SWS\_Pwm\_00153

main processing functions for read/receive and write/transmit

initialized shall be configurable

parameter is implemented as "const" it should be placed into a

SRS\_BSW\_00408 All AUTOSAR Basic Software

SRS\_BSW\_00410 Compiler switches shall have defined values

done

SRS\_BSW\_00413 An index-based accessing of the

SRS\_BSW\_00414 Init functions shall have a pointer to

parameter

SRS\_BSW\_00415 Interfaces which are provided

SRS\_BSW\_00416 The sequence of modules to be

SRS\_BSW\_00417 Software which is not part of the

SRS\_BSW\_00419 If a pre-compile time configuration

separate c-file

SRS\_BSW\_00423 BSW modules with AUTOSAR

SRS\_BSW\_00424 BSW module main processing

SRS\_BSW\_00425 The BSW module description

SRS\_BSW\_00426 BSW Modules shall ensure data

SRS\_BSW\_00427 ISR functions shall be defined and

SRS\_BSW\_00428 A BSW module shall state if its

sequence

SRS\_BSW\_00432 Modules should have separate

data path

enter a wait state

of schedulable objects

between BSW modules

description template

file

specific naming rule

SWS\_Pwm\_00153

SWS\_Pwm\_00197

SWS\_Pwm\_00013

SWS\_Pwm\_00019

SWS\_Pwm\_00021

SWS\_Pwm\_00197

SWS\_Pwm\_00153

SWS\_Pwm\_00010

SWS\_Pwm\_00017

SWS\_Pwm\_00058

SWS\_Pwm\_00022

SWS\_Pwm\_00001

SWS\_Pwm\_00041

SWS\_Pwm\_00059

SWS\_Pwm\_00025

SWS\_Pwm\_00007, SWS\_Pwm\_00052, SWS\_Pwm\_00062, SWS\_Pwm\_10009, SWS\_Pwm\_20009, SWS\_Pwm\_30009

SWS\_Pwm\_00023, SWS\_Pwm\_00024

SWS\_Pwm\_00023, SWS\_Pwm\_00024,

17 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

SRS\_BSW\_00433 Main processing functions are only

Scheduler

SRS\_Pwm\_12293 The PWM driver shall allow the

SRS\_Pwm\_12295 The PWM driver shall provide a

SRS\_Pwm\_12297 The PWM driver shall provide a

SRS\_Pwm\_12299 The PWM driver shall allow to

channel properties

a selected channel

selected channel

SRS\_Pwm\_12358 The PWM driver shall be capable to

SRS\_Pwm\_12378 The PWM driver shall be able to

the PWM-signal

SRS\_Pwm\_12379 All PWM Channels which work with

SRS\_Pwm\_12381 By de-initializing the PWM driver,

SRS\_Pwm\_12382 The PWM Driver shall wait to the

SRS\_Pwm\_12383 The PWM driver shall provide a 16

channel output

SRS\_Pwm\_12386 The PWM driver shall not cover a

purpose I/O

SRS\_Pwm\_12389 The PWM driver shall allow only

SRS\_Pwm\_12459 The PWM Driver shall provide a

SRS\_SPAL\_00157 All drivers and handlers of the

SRS\_SPAL\_12057 All driver modules shall implement

SRS\_Pwm\_12385 The PWM driver shall provide a

allowed to be called from task bodies provided by the BSW

static configuration of PWM

service for setting the duty cycle of

service for setting the period of a

enable/disable the PWM edges notification during runtime

set the output of selected channel to a given state immediately

assign notification to each edges of

the same MCU Timer shall have either the same frequency or independent frequencies

all PWM-channels shall be stop

end of the signal period to update the duty cycle of a PWM signal

bit interface to set the duty cycle

service to get the state of a PWM

static configuration of the frequency

PWM emulation on general

for some PWM channels

of drivers and handlers

an interface for initialization

scaling scheme for duty cycle

AUTOSAR Basic Software shall implement notification mechanisms

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00062

SWS\_Pwm\_00026

SWS\_Pwm\_00012

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00153

SWS\_Pwm\_00010, SWS\_Pwm\_00011,

18 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

SRS\_SPAL\_12064 All driver modules shall raise an

SRS\_SPAL\_12067 All driver modules shall set their

SRS\_SPAL\_12068 The modules of the MCAL shall be

SRS\_SPAL\_12069 All drivers of the SPAL that wake

SRS\_SPAL\_12075 All drivers with random streaming

SRS\_SPAL\_12078 The drivers shall be coded in a way

SRS\_SPAL\_12092 The driver's API shall be accessed

SRS\_SPAL\_12129 The ISRs shall be responsible for

SRS\_SPAL\_12163 All driver modules shall implement

SRS\_SPAL\_12169 All driver modules that provide

selection

driver

SRS\_SPAL\_12461 Specific rules regarding

SRS\_SPAL\_12265 Configuration data shall be kept constant

SRS\_SPAL\_12267 Wakeup sources shall be initialized

SRS\_SPAL\_12462 The register initialization settings shall be published

SRS\_SPAL\_12463 The register initialization settings

SRS\_SPAL\_12125 All driver modules shall only

function

buffers

SRS\_SPAL\_12077 All drivers shall provide a non

running operations

error if the change of the operation mode leads to degradation of

wake-up conditions depending on the selected operation mode

initialized in a defined sequence

up from a wake-up interrupt shall report the wake-up reason

capabilities shall use application

that is most efficient in terms of memory and runtime resources

initialize the configured resources

resetting the interrupt flags and calling the according notification

an interface for de-initialization

different operation modes shall provide a service for mode

by MCAL drivers and/or the MCU

initialization of controller registers

shall be combined and forwarded

shall apply to all driver implementations

blocking implementation

by its handler or manager

19 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

The PWM Driver offers power state control APIs and a background elaboration mechanism to handle asynchronous power state change processes (i.e. power state changes which are not immediately complete as the they are requested, but need

<span id="page-18-0"></span>**7 Functional specification**

must be performed by the module. ⌋ ()

**[SWS\_Pwm\_00088]** ⌈All functions from the PWM module except Pwm\_Init, Pwm\_DeInit and Pwm\_GetVersionInfo shall be re-entrant for different PWM

In order to keep a simple module implementation, no check of SWS\_Pwm\_00088

**[SWS\_Pwm\_00089]** ⌈ The Pwm module's user shall ensure the integrity if several function calls are made during run time in different tasks or ISRs for the same PWM

To get times out of register values it is necessary to know the oscillator frequency, prescalers and so on. Since these settings are made in MCU and/or in other modules

Hence the conversions between time and ticks shall be part of an upper layer.

**[SWS\_Pwm\_00070]** ⌈ All time units used within the API services of the PWM

Some PWM HW Module allow to be set in some operation modes which reduce the

performance or eventually complete unavailability. Each PWM module could support one or more low power operation modes, considering the Full Power Mode as always

power consumption, eventually at the cost of a slower reaction time, a lower

<span id="page-18-5"></span>**7.3 Support and management of HW low power states**

<span id="page-18-1"></span>**7.1 General behavior**

channel numbers.

channel.⌋ ()

<span id="page-18-2"></span>**7.2 Time Unit Ticks**

<span id="page-18-4"></span>**7.2.2 Requirements**

<span id="page-18-6"></span>**7.3.1 Background**

some longer operations).

<span id="page-18-3"></span>**7.2.1 Background & Rationale**

it is not possible to calculate such times.

present and set per default at startup.

module shall be of the unit ticks. ⌋ (SRS\_BSW\_00343)

20 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

It is assumed that all constraints deriving from ECU and SW architecture are already satisfied by the upper layers (Application, Mode Management in the service layer, IoHwAbstraction components dealing with peripheral control), thus the scope

A check on the operation sequence is executed by the PWM Driver in order to

avoid requesting a different power state before the previous request is still being processed or activating a power state when no preparation for the same has been

The PWM module shall support power control capabilities as an optional function. This module neither mandates to use only power control enabled MCUs nor to configure the same. Rather it proposes a way to handle power states if this is

**[SWS\_Pwm\_00154]** ⌈ The PwmDriver shall support power state changes and its

**[SWS\_Pwm\_00155]** ⌈ If the parameter PwmLowPowerStatesSupport is enabled

Pwm\_GetCurrentPowerState shall be respectively used to gather information on

**[SWS\_Pwm\_00157]** ⌈ The API Pwm\_PreparePowerState shall be used to start

(**[SWS\_Pwm\_00157]**) then the API Pwm\_SetPowerState shall be used to achieve

(Pwm\_SetPowerState, Pwm\_PreparePowerState) have to be called in a given sequence, otherwise an error (if DET tracing is enabled) is stored and the action is

**[SWS\_Pwm\_00159]** ⌈ The Pwm Driver shall keep track of the call order of the APIs Pwm\_SetPowerState and Pwm\_PreparePowerState. In case the first one is called before the second one is called, a DET entry shall be

then the APIs Pwm\_PreparePowerState, Pwm\_SetPowerState,

**[SWS\_Pwm\_00156]** ⌈ The APIs Pwm\_GetTargetPowerState and

**[SWS\_Pwm\_00158]** ⌈ After preparation for a power state is achieved by

In order to avoid incoherent power state conditions, some APIs

interrupted. The Pwm Driver keeps track of the call sequence.⌋ ()

Pwm\_GetCurrentPowerState, Pwm\_GetTargetPowerState shall be generated and shall be used to manage and get informations on power state

of control is limited to the PWM HW peripheral.

APIs when the corresponding configuration parameter PwmLowPowerStatesSupport is set to TRUE.⌋ ()

the requested and the target Pwm power states.⌋ ()

the requested power state of the Pwm module.

stored and the action shall not be executed.⌋ ()

requested.

supported by the suppliers.

<span id="page-19-0"></span>**7.3.2 Requirements**

transitions.⌋ ()

a power state transition. ⌋ ()

21 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

**[SWS\_Pwm\_00160]** ⌈ The Pwm Module shall keep track of the current and of the

**[SWS\_Pwm\_00161]** ⌈ After the Initiliazation the power state of the module shall be always FULL POWER if the PwmLowPowerStatesSupport is set to TRUE.⌋ ()

asynchronous power state transitions, depending on the value of the configuration

PwmPowerStateAsynchTransitionMode is set to FALSE, the preparation process and the setting process shall be considered concluded as soon as the respective APIs

PwmPowerStateAsynchTransitionMode is set to TRUE, the preparation process shall

continue in background after the relative API returns and its completion shall be

**[SWS\_Pwm\_20002]** ⌈The PWM Driver module shall report the development error "PWM\_E\_UNINIT (0x11)", when API service is used without module initialization. ⌋

**[SWS\_Pwm\_30002]** ⌈The PWM Driver module shall report the development error "PWM\_E\_PARAM\_CHANNEL (0x12)", when API service is used with an invalid

**[SWS\_Pwm\_40002]** ⌈The PWM Driver module shall report the development error "PWM\_E\_PERIOD\_UNCHANGEABLE (0x13)", on usage of unauthorized PWM

**[SWS\_Pwm\_50002]** ⌈The PWM Driver module shall report the development error "PWM\_E\_ALREADY\_INITIALIZED(0x14)", when API Pwm\_Init service is called while

the PWM driver has already been initialized. ⌋ (SRS\_BSW\_00337, SRS\_BSW\_00385,

channel Identifier. ⌋ (SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00386)

service on PWM channel configured a fixed period. ⌋ (SRS\_BSW\_00337,

target powerstate if the parameter PwmLowPowerStatesSupport is set to

**[SWS\_Pwm\_00162]** ⌈ The Pwm Driver shall support synchronuous and

parameter PwmPowerStateAsynchTransitionMode. ⌋ ()

**[SWS\_Pwm\_00163]** ⌈ In case the configuration parameter

**[SWS\_Pwm\_00164]** ⌈ In case the configuration parameter

notified by means of the configured callback.⌋ ()

(SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00386)

<span id="page-20-0"></span>**7.4 Error classification**

SRS\_BSW\_00385, SRS\_BSW\_00386)

SRS\_BSW\_00386)

**[SWS\_Pwm\_00200]**

TRUE⌋ ().

return. ⌋ ()

*[hex]*

0x17

0x18

0x19

22 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

⌈ The API shall report the DET error **PWM\_E\_NOT\_DISENGAGED** in case this API is called when one or more HW channels (where applicable) are in a state different

⌈ The API shall report the DET error **PWM\_E\_POWER\_STATE\_NOT\_SUPPORTED** in case this API is called with an unsupported power state or the peripheral does not

⌈ The API shall report the DET error **PWM\_E\_TRANSITION\_NOT\_POSSIBLE** in case the requested power state cannot be directly reached from the current power

⌈ The API shall report the DET error **PWM\_E\_PERIPHERAL\_NOT\_PREPARED** in case the HW unit has not been previously prepared for the target power state by use

To get more details concerning error detection, refer to chapter [API parameter](#page-45-0) 

*Type or error Relevance Related error code Value* 

Development PWM\_E\_INIT\_FAILED 0x10

Development PWM\_E\_UNINIT 0x11

Development PWM\_E\_PARAM\_CHANNEL 0x12

Development PWM\_E\_PERIOD\_UNCHANGEABLE 0x13

Development PWM\_E\_ALREADY\_INITIALIZED 0x14

Development PWM\_E\_PARAM\_POINTER 0x15

Development PWM\_E\_POWER\_STATE\_NOT\_SUP

Development PWM\_E\_TRANSITION\_NOT\_POSS

Development PWM\_E\_PERIPHERAL\_NOT\_PREP

PORTED

IBLE

ARED

than IDLE (or similar non-operational states) and/or there are still notification

registered for the HW module channels.⌋ ()

of the API Pwm\_PreparePowerState(). ⌋ ()

**[SWS\_Pwm\_00201]** Development Error Types

support low power states at all.⌋ ()

**[SWS\_Pwm\_00174]**

**[SWS\_Pwm\_00175]**

**[SWS\_Pwm\_00176]**

**7.4.1. Development Errors**

API Pwm\_Init service called with

API service used without module

API service used with an invalid

PWM driver has already been

API Pwm\_GetVersionInfo is called with a NULL parameter.

The requested power state is not supported by the PWM module.

The requested power state is not reachable from the current one.

API Pwm\_SetPowerState has been called without having called the API Pwm\_PreparePowerState before.

Usage of unauthorized PWM service on PWM channel configured a fixed

API Pwm\_Init service called while the

wrong parameter

channel Identifier

initialization

period

initialised

state.⌋ ()

<span id="page-21-0"></span>[checking.](#page-45-0)

⌈

externall

y

*[hex]*

23 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

<span id="page-22-6"></span>**[SWS\_Pwm\_00058]** ⌈ The width of the duty cycle parameter is 16 Bits.

-- Production -- Assigned

*Type or error Relevance Related error code Value* 

For details refer to the chapters 7.2 "Error classification" & 7.3 "Error Detection" in

For details refer to the chapters 7.2 "Error classification" & 7.3 "Error Detection" in

Runtime PWM\_E\_NOT\_DISENGAGED 0x16

⌋ ()

<span id="page-22-1"></span>⌋ ( )

<span id="page-22-0"></span>**7.4.2 Runtime Errors**

API Pwm\_SetPowerState is called while the PWM module is still in use.

**7.4.3 Transient Faults**

<span id="page-22-2"></span>There are no transient faults.

**7.4.4 Production Errors**

<span id="page-22-3"></span>**7.5 Error Detection**

<span id="page-22-4"></span>**7.6 Error Notification**

<span id="page-22-5"></span>**7.7 Duty Cycle Resolution and scaling**

*SWS\_BSWGeneral.*

*SWS\_BSWGeneral.*

⌋ (SRS\_Pwm\_12383)

There are no transient faults.

**[SWS\_Pwm\_00202]** Runtime Error Types

24 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

<span id="page-23-1"></span>**[SWS\_Pwm\_00059]** ⌈ The Pwm module shall comply with the following scaling

0x8000 means 100%. 0x8000 gives the highest resolution while allowing 100%

As an implementation guide, the following source code example is given:

((uint32)AbsolutePeriodTime \* RelativeDutyCycle) >> 15;

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

duty cycle to be represented with a 16 bit value.

scheme for the duty cycle: 0x0000 means 0%.

AbsoluteDutyCycle =

⌋ (SRS\_Pwm\_12459)

<span id="page-23-0"></span>**7.8 Version check**

25 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

PWM\_LOW -- The PWM channel is in low state.

<span id="page-24-0"></span>**8 API specification**

This chapter lists all types included from other modules.

*Module Header File Imported Type* Std\_Types StandardTypes.h Std\_ReturnType

StandardTypes.h Std\_VersionInfoType

*Range:* 8..32 bit -- This is implementation specific but not all values may be

*Range:* 8..32 bit -- Implementation specific. This type shall be chosen in order

microcontroller platform.

microcontroller platform.

valid within the type. This type shall be chosen in order to have the most efficient implementation on a specific

to have the most efficient implementation on a specific

<span id="page-24-1"></span>**8.1 Imported types**

**[SWS\_Pwm\_00094]** ⌈

<span id="page-24-2"></span>**8.2 Type definitions**

<span id="page-24-3"></span>**8.2.1 Pwm\_ChannelType**

*Name:* Pwm\_ChannelType

*Description:* Numeric identifier of a PWM channel.

*Description:* Definition of the period of a PWM channel.

*Range:* PWM\_HIGH -- The PWM channel is in high state.

**[SWS\_Pwm\_00106]** ⌈

*Type:* uint

*Available via:* Pwm.h

<span id="page-24-4"></span>**8.2.2 Pwm\_PeriodType**

*Name:* Pwm\_PeriodType

**[SWS\_Pwm\_00107]** ⌈

*Type:* uint

*Available via:* Pwm.h

**[SWS\_Pwm\_00108]** ⌈

*Available via:* Pwm.h

**[SWS\_Pwm\_00109]** ⌈

<span id="page-24-5"></span>**8.2.3 Pwm\_OutputStateType**

*Type:* Enumeration

*Name:* Pwm\_OutputStateType

<span id="page-24-6"></span>**8.2.4 Pwm\_EdgeNotificationType**

*Type:* Enumeration

*Description:* Output state of a PWM channel.

*Name:* Pwm\_EdgeNotificationType

⌋ ()

⌋ ()

⌋ ()

⌋ ()

26 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

PWM\_NOT\_INIT 0x01PWM Module not initialized. PWM\_SEQUENCE\_ERROR 0x02Wrong API call sequence.

PWM\_HW\_FAILURE 0x03 The HW module has a failure which prevents it

PWM\_POWER\_STATE\_NOT\_SUPP 0x04PWM Module does not support the requested power state. PWM\_TRANS\_NOT\_POSSIBLE 0x05PWM Module cannot transition directly from

to enter the required power state.

the current power state to the requested power

*Range:* PWM\_RISING\_EDGE -- Notification will be called when a rising edge occurs on the PWM output signal.

*Description:* Definition of the type of edge notification of a PWM channel.

*Available via:* Pwm.h

**[SWS\_Pwm\_00110]** ⌈

*Available via:* Pwm.h

**[SWS\_Pwm\_00111]** ⌈

*Available via:* Pwm.h

**[SWS\_Pwm\_00165]** ⌈

*Type:* Enumeration

<span id="page-25-1"></span>**8.2.6 Pwm\_ConfigType**

*Name:* Pwm\_ConfigType *Type:* Structure *Range:* Hardware

<span id="page-25-0"></span>**8.2.5 Pwm\_ChannelClassType**

*Type:* Enumeration

*Name:* Pwm\_ChannelClassType

*Description:* Defines the class of a PWM channel

dependent structure.

driver.

initialization data for the PWM driver.⌋ ()

<span id="page-25-2"></span>**8.2.7 Pwm\_PowerStateRequestResultType**

*Name:* Pwm\_PowerStateRequestResultType

⌋ ()

⌋ ()

⌋ ()

PWM output signal.

*Range:* PWM\_VARIABLE\_PERIOD --The PWM channel has a variable period. The duty

specific.

*Description:* This is the type of data structure containing the initialization data for the PWM

**[SWS\_Pwm\_00061]** ⌈ Pwm\_ConfigType is a type of data structure containing the

*Range:* PWM\_SERVICE\_ACCEPTED 0x00Power state change executed.

PWM\_FALLING\_EDGE -- Notification will be called when a falling edge occurs on the

falling edge occur on the PWM output signal.

cycle and the period can be changed.

The contents of the initialization data structure are hardware

Impossible to change it ( only if supported by

duty cycle can be changed.

PWM\_BOTH\_EDGES -- Notification will be called when either a rising edge or

PWM\_FIXED\_PERIOD --The PWM channel has a fixed period. Only the

PWM\_FIXED\_PERIOD\_SHIFTED --The PWM channel has a fixed shifted period.

hardware)

state or the HW peripheral is still busy.

*Description:* Result of the requests related to power state transitions.

PWM\_FULL\_POWER 0x00 Full Power *Description:* Power state currently active or set as target power state.

- Fixed period, shifted (if supported by hardware)

const Pwm\_ConfigType\* ConfigPtr

*Parameters (in):* ConfigPtr Pointer to configuration set

*Range:* 1..255 -- power modes with decreasing power consumptions.

*Available via:* Pwm.h

**[SWS\_Pwm\_00197]** ⌈

*Available via:* Pwm.h

Mandatory parameters:

Channel class:

<span id="page-26-0"></span>**8.2.8 Pwm\_PowerStateType**

*Type:* Enumeration

 Assigned HW channel Default value for period Default value for duty cycle

 Polarity ( high or low ) Idle state high or low

Channel phase shift

<span id="page-26-1"></span>**8.3 Function definitions**

*Syntax:* void Pwm\_Init(

)

None

*Description:* Service for PWM initialization.

<span id="page-26-2"></span>**8.3.1 Pwm\_Init**

**[SWS\_Pwm\_00095]** ⌈ *Service name:* Pwm\_Init

*Service ID[hex]:* 0x00

*Parameters (out):* None *Return value:* None

*Available via:* Pwm.h

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

- Fixed period

- Variable period

Optional parameters (if supported by hardware):

Microcontroller specific channel properties

Reference channel for phase shift

*Name:* Pwm\_PowerStateType

⌋ (SRS\_Pwm\_12293, SRS\_Pwm\_12378)

⌋ ()

27 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

28 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

**[SWS\_Pwm\_00007]** ⌈ The function Pwm\_Init shall initialize all internals variables and the used PWM structure of the microcontroller according to the parameters

**[SWS\_Pwm\_00062]** ⌈ The function Pwm\_Init shall only initialize the configured resources and shall not touch resources that are not configured in the configuration

**[SWS\_Pwm\_10009]** ⌈The function Pwm\_Init shall start all PWM channels with the

**[SWS\_Pwm\_00052]** ⌈The function Pwm\_Init shall disable all notifications. ⌋

The reason is that the users of these notifications may not be ready. They can call

**[SWS\_Pwm\_00116]** ⌈The Pwm module's environment shall not call any function of

**[SWS\_Pwm\_00118]** ⌈If development error detection is enabled, calling the routine Pwm\_Init while the PWM driver and hardware are already initialized will cause a development error PWM\_E\_ALREADY\_INITIALIZED. The desired functionality shall

Pwm\_Init() function requires a de-initialization before by executing a Pwm\_DeInit().⌋

**[SWS\_Pwm\_00121]** ⌈A re-initialization of the Pwm driver by executing the

Regarding error detection, the requirement SWS\_Pwm\_10051 and

SWS\_Pwm\_20051 are applicable to the function Pwm\_Init.

**[SWS\_Pwm\_00093]** ⌈The users of the Pwm module shall not call the function

 **[SWS\_Pwm\_20009]** ⌈0% or 100% : Then the PWM output signal shall be in the state according to the configured polarity parameter⌋ (SRS\_SPAL\_12057) **[SWS\_Pwm\_30009]** ⌈>0% and <100%: Then the PWM output signal shall be modulated according to parameters period, duty cycle and configured polarity.

specified in ConfigPtr.⌋ ( SRS\_BSW\_00101, SRS\_SPAL\_12057)

file. ⌋ (SRS\_SPAL\_12057, SRS\_SPAL\_12125)

If the duty cycle parameter equals:

⌋ (SRS\_SPAL\_12057)

(SRS\_SPAL\_12057)

configured default values. ⌋ (SRS\_SPAL\_12057)

Pwm\_EnableNotification to start notifications.

the Pwm module before having called Pwm\_Init. .⌋ ()

Pwm\_Init during a running operation. ⌋ ()

be left without any action. ⌋ ()

<span id="page-27-0"></span>**8.3.2 Pwm\_DeInit**

**[SWS\_Pwm\_00096]** ⌈

*Service name:* Pwm\_DeInit

*Syntax:* void Pwm\_DeInit(

()

29 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

DutyCycle Min=0x0000 Max=0x8000

**[SWS\_Pwm\_00010]** ⌈The function Pwm\_DeInit shall de-initialize the PWM module. ⌋

**[SWS\_Pwm\_00011]** ⌈The function Pwm\_DeInit shall set the state of the PWM output

**[SWS\_Pwm\_00012]** ⌈The function Pwm\_DeInit shall disable PWM interrupts and

**[SWS\_Pwm\_20080]** ⌈The function Pwm\_DeInit shall be configurable On/Off by the

Regarding error detection, the requirements [SWS\\_Pwm\\_00117,](#page-45-1) SWS\_Pwm\_10051,

**[SWS\_Pwm\_10080]** ⌈The function Pwm\_DeInit shall be pre compile time

configurable On/Off by the configuration parameter: PwmDeInitApi. ⌋

and SWS\_Pwm\_20051 are applicable to the function Pwm\_DeInit. ⌋

Pwm\_ChannelType ChannelNumber,

*Parameters (in):* ChannelNumber Numeric identifier of the PWM

uint16 DutyCycle

*Reentrancy:* Reentrant for different channel numbers

configuration parameter PwmDeInitApi {PWM\_DE\_INIT\_API}.

void

)

None

*Description:* Service for PWM De-Initialization.

(SRS\_BSW\_00336, SRS\_SPAL\_12163, SRS\_Pwm\_12381)

PWM signal edge notifications. ⌋ (SRS\_SPAL\_12163)

signals to the idle state. ⌋ (SRS\_SPAL\_12163)

*Service ID[hex]:* 0x01

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Available via:* Pwm.h

(SRS\_BSW\_00171)

(SRS\_BSW\_00171)

<span id="page-28-0"></span>**8.3.3 Pwm\_SetDutyCycle**

*Service name:* Pwm\_SetDutyCycle (draft) *Syntax:* void Pwm\_SetDutyCycle(

)

None

*Sync/Async:* Asynchronous

**[SWS\_Pwm\_91000]** ⌈

*Service ID[hex]:* 0x02

*Parameters (out):* None

*Parameters (inout):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

30 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

*Return value:* None

*Available via:* Pwm.h

**[SWS\_Pwm\_00097]** ⌈

*Service ID[hex]:* 0x02

*Parameters (out):* None *Return value:* None

*Available via:* Pwm.h

PWM channel. ⌋ (SRS\_Pwm\_12295)

configured polarity parameter. ⌋ ()

when the duty cycle > 0 % and < 100%.⌋ ()

with PwmDutycycleUpdatedEndperiod. ⌋ (SRS\_Pwm\_12382)

*Parameters (inout):*

⌋ ()

function

duty cycle.

*Sync/Async:* Synchronous

⌋ ()

*Description:* Service sets the duty cycle of the PWM channel.

uint16 DutyCycle

*Description:* Service sets the duty cycle of the PWM channel.

atp.Status=obsolete

*Reentrancy:* Reentrant for different channel numbers

Pwm\_ChannelType ChannelNumber,

DutyCycle Min=0x0000 Max=0x8000

The synchronized API was set to obsolete with concept MCAL Multicore Distribution.

**[SWS\_Pwm\_00013]** ⌈The function Pwm\_SetDutyCycle shall set the duty cycle of the

PWM\_LOW, with regard to both the configured polarity parameter and the requested

Thus for 0% requested Duty Cycle the output will be the inverse of the configured

**[SWS\_Pwm\_00016]** ⌈The function Pwm\_SetDutyCycle shall modulate the PWM output signal according to parameters period, duty cycle and configured polarity,

**[SWS\_Pwm\_00017]** ⌈The function Pwm\_SetDutyCycle shall update the duty cycle always at the end of the period if supported by the implementation and configured

**[SWS\_Pwm\_00014]** ⌈When the requested duty cycle is either 0% or 100%, the

Pwm\_SetDutyCycle shall set the PWM output state to either PWM\_HIGH or

polarity parameter, and for 100% Duty Cycle the output will be equal to the

*Parameters (in):* ChannelNumber Numeric identifier of the PWM

**Tags:**

*Service name:* Pwm\_SetDutyCycle (obsolete) *Syntax:* void Pwm\_SetDutyCycle(

)

None

**Tags:**

atp.Status=draft

31 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

Regarding format definition of duty cycle parameter, the requirement [SWS\\_Pwm\\_00058](#page-22-6) is applicable to the function Pwm\_SetDutyCycle.

Regarding scaling definition of duty cycle parameter, the requirement [SWS\\_Pwm\\_00059](#page-23-1) is applicable to the function Pwm\_SetDutyCycle.

SWS\_Pwm\_10051 and SWS\_Pwm\_20051 are applicable to the function

configurable On/Off by the configuration parameter: PwmSetDutyCycle. .⌋

Pwm\_ChannelType ChannelNumber,

Pwm\_PeriodType Period,

*Description:* Service sets the period and the duty cycle of a PWM channel

Pwm\_ChannelType ChannelNumber,

Pwm\_PeriodType Period,

uint16 DutyCycle

uint16 DutyCycle

*Reentrancy:* Reentrant for different channel numbers

by the configuration parameter: PwmSetDutyCycle {PWM\_SET\_DUTY\_CYCLE\_API}.⌋ (SRS\_BSW\_00171)

*Service name:* Pwm\_SetPeriodAndDuty (draft) *Syntax:* void Pwm\_SetPeriodAndDuty(

<span id="page-30-0"></span>**8.3.4 Pwm\_SetPeriodAndDuty**

)

None

**Tags:**

)

atp.Status=draft

*Service name:* Pwm\_SetPeriodAndDuty (obsolete) *Syntax:* void Pwm\_SetPeriodAndDuty(

*Sync/Async:* Asynchronous

**[SWS\_Pwm\_91001]** ⌈

*Service ID[hex]:* 0x03

*Parameters (out):* None *Return value:* None

*Available via:* Pwm.h

**[SWS\_Pwm\_00098]** ⌈

*Parameters (in):*

*Parameters (inout):*

⌋ ()

Pwm\_SetDutyCycle.

(SRS\_BSW\_00171)

**[SWS\_Pwm\_00018]** ⌈The driver shall forbid the spike on the PWM output signal. ⌋ ()

Regarding error detection, the requirements [SWS\\_Pwm\\_00117,](#page-45-1) [SWS\\_Pwm\\_00047,](#page-45-2)

**[SWS\_Pwm\_10082]** ⌈The function Pwm\_SetDutyCycle shall be pre compile time

**[SWS\_Pwm\_20082]** ⌈The function Pwm\_SetDutyCycle shall be configurable On/Off

ChannelNumber Numeric identifier of the PWM Period Period of the PWM signal DutyCycle Min=0x0000 Max=0x8000

32 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

*Service ID[hex]:* 0x03

*Parameters (out):* None *Return value:* None

*Available via:* Pwm.h

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous

*Reentrancy:* Reentrant for different channel numbers

atp.Status=obsolete

the duty cycle of a PWM channel. ⌋ (SRS\_Pwm\_12297)

configured with PwmPeriodUpdatedEndperiod. ⌋ ()

repress any spikes on the PWM output signal. ⌋ ()

function Pwm\_SetPeriodAndDuty.

(SRS\_Pwm\_12389)

(SRS\_BSW\_00171)

know the scaling and format definition of duty cycle parameter

period only for the PWM channel declared as variable period type. ⌋

On/Off by the configuration parameter: PwmSetPeriodAndDuty {PWM\_SET\_PERIOD\_AND\_DUTY\_API}.⌋ (SRS\_BSW\_00171)

None

**Tags:**

ChannelNumber Numeric identifier of the PWM Period Period of the PWM signal DutyCycle Min=0x0000 Max=0x8000

The synchronized API was set to obsolete with concept MCAL Multicore Distribution.

**[SWS\_Pwm\_00019]** ⌈The function Pwm\_SetPeriodAndDuty shall set the period and

**[SWS\_Pwm\_00076]** ⌈The function Pwm\_SetPeriodAndDuty shall update the period

always at the end of the current period if supported by the implementation and

**[SWS\_Pwm\_00020]** ⌈When updating the PWM period and duty, the driver shall

The PWM duty cycle parameter is necessary to maintain the consistency between frequency and duty cycle. Refer to [SWS\\_Pwm\\_00058](#page-22-6) and [SWS\\_Pwm\\_00059](#page-23-1) to

Regarding error detection, the requirements [SWS\\_Pwm\\_00117,](#page-45-1) [SWS\\_Pwm\\_00045,](#page-45-3) [SWS\\_Pwm\\_00047,](#page-45-2) SWS\_Pwm\_10051 and SWS\_Pwm\_20051 are applicable to the

**[SWS\_Pwm\_00041]** ⌈The function Pwm\_SetPeriodAndDuty shall allow changing the

**[SWS\_Pwm\_10083]** ⌈The function Pwm\_SetPeriodAndDuty shall be pre compile time configurable On/Off by the configuration parameter: PwmSetPeriodAndDuty. ⌋

**[SWS\_Pwm\_20083]** ⌈The function Pwm\_SetPeriodAndDuty shall be configurable

*Description:* Service sets the period and the duty cycle of a PWM channel

33 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

The synchronized API was set to obsolete with concept MCAL Multicore Distribution.

**[SWS\_Pwm\_00021]** ⌈The function Pwm\_SetOutputToIdle shall set immediately the

Regarding error detection, the requirements [SWS\\_Pwm\\_00117,](#page-45-1) [SWS\\_Pwm\\_00047,](#page-45-2)

SWS\_Pwm\_10051 and SWS\_Pwm\_20051 are applicable to the function

**[SWS\_Pwm\_00150]** ⌈If the period is set to zero the setting of the duty-cycle is not

relevant. In this case the output shall be zero (zero percent duty-cycle). ⌋ ()

Pwm\_ChannelType ChannelNumber

*Parameters (in):* ChannelNumber Numeric identifier of the PWM

*Description:* Service sets the PWM output to the configured Idle state.

Pwm\_ChannelType ChannelNumber

*Parameters (in):* ChannelNumber Numeric identifier of the PWM

*Description:* Service sets the PWM output to the configured Idle state.

<span id="page-32-0"></span>**8.3.5 Pwm\_SetOutputToIdle**

*Sync/Async:* Asynchronous

*Service name:* Pwm\_SetOutputToIdle (draft) *Syntax:* void Pwm\_SetOutputToIdle(

*Reentrancy:* Reentrant for different channel numbers

atp.Status=draft

*Service name:* Pwm\_SetOutputToIdle (obsolete) *Syntax:* void Pwm\_SetOutputToIdle(

*Reentrancy:* Reentrant for different channel numbers

atp.Status=obsolete

PWM output to the configured Idle state. ⌋ (SRS\_Pwm\_12358)

)

None

**Tags:**

)

None

**Tags:**

**[SWS\_Pwm\_91002]** ⌈

*Service ID[hex]:* 0x04

*Parameters (out):* None *Return value:* None

*Available via:* Pwm.h

**[SWS\_Pwm\_00099]** ⌈

*Service ID[hex]:* 0x04

*Parameters (out):* None *Return value:* None

*Available via:* Pwm.h

Pwm\_SetOutputToIdle.

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous

*Parameters (inout):*

⌋ ()

34 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

**[SWS\_Pwm\_00022]** ⌈The function Pwm\_GetOutputState shall read the internal state

**[SWS\_Pwm\_10084]** ⌈The function Pwm\_SetOutputToIdle shall be pre compile time

configurable On/Off by the configuration parameter: PwmSetOutputToIdle. ⌋

On/Off by the configuration parameter: PwmSetOutputToIdle {PWM\_SET\_OUTPUT\_TO\_IDLE\_API}.⌋ (SRS\_BSW\_00171)

activate the PWM channel with the new passed period. ⌋ ()

activate the PWM channel with the old period. ⌋ ()

*Reentrancy:* Reentrant for different channel numbers

*Syntax:* Pwm\_OutputStateType Pwm\_GetOutputState(

Pwm\_ChannelType ChannelNumber

*Return value:* Pwm\_OutputStateType PWM\_HIGH The PWM output state is high

PWM\_LOW The PWM output state is low

*Parameters (in):* ChannelNumber Numeric identifier of the PWM

*Description:* Service to read the internal state of the PWM output signal.

of the PWM output signal and return it as defined in the diagram below

**[SWS\_Pwm\_20084]** ⌈The function Pwm\_SetOutputToIdle shall be configurable

**[SWS\_Pwm\_10086]** ⌈After the call of the function Pwm\_SetOutputToIdle, variable period type channels shall be reactivated using the Api Pwm\_SetPeriodAndDuty( ) to

**[SWS\_Pwm\_20086]** ⌈ After the call of the function Pwm\_SetOutputToIdle, channels shall be reactivated using the Api Pwm\_SetDutyCycle( ) to activate the PWM channel

**[SWS\_Pwm\_00119]** ⌈ After the call of the function Pwm\_SetOutputToIdle, fixed period type channels shall be reactivated using only the API Pwm\_SetDutyCycle() to

(SRS\_BSW\_00171)

with the old period.⌋ ()

<span id="page-33-0"></span>**8.3.6 Pwm\_GetOutputState**

*Service name:* Pwm\_GetOutputState

)

None

**[SWS\_Pwm\_00100]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None

*Available via:* Pwm.h

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous

35 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

Microcontroller

Regarding error detection, the requirements [SWS\\_Pwm\\_00117,](#page-45-1) [SWS\\_Pwm\\_00047,](#page-45-2)

**[SWS\_Pwm\_10085]** ⌈The function Pwm\_GetOutputState shall be pre compile time

Due to real time constraint and setting of the PWM channel (project dependant), the output state can be modified just after the call of the service Pwm\_GetOutputState. ⌋

**[SWS\_Pwm\_30051]** ⌈If Pwm\_GetOutputState is called before module initialization,

or with an invalid channel, it shall return PWM\_LOW.⌋ (SRS\_BSW\_00323,

Pwm\_ChannelType ChannelNumber

*Parameters (in):* ChannelNumber Numeric identifier of the PWM

*Description:* Service to disable the PWM signal edge notification.

configurable On/Off using the configuration parameter: PwmGetOutputState. ⌋

**[SWS\_Pwm\_20085]** ⌈The function Pwm\_GetOutputState shall be configurable

On/Off by the configuration parameter: PwmGetOutputState

SWS\_Pwm\_10051 and SWS\_Pwm\_20051 are applicable to the function

Pwm\_GetOutputState. ⌋ (SRS\_Pwm\_12385)

{PWM\_GET\_OUTPUT\_STATE\_API}.

<span id="page-34-0"></span>**8.3.7 Pwm\_DisableNotification**

)

None

**Tags:**

*Sync/Async:* Asynchronous

*Service name:* Pwm\_DisableNotification (draft)

*Syntax:* void Pwm\_DisableNotification(

*Reentrancy:* Reentrant for different channel numbers

atp.Status=draft

(SRS\_BSW\_00171)

(SRS\_BSW\_00171)

SRS\_BSW\_00386)

**[SWS\_Pwm\_91003]** ⌈

*Service ID[hex]:* 0x06

*Parameters (out):* None *Return value:* None

*Available via:* Pwm.h

*Parameters (inout):*

PWM Unit Port Logic

Value to read PWM Port pin

36 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

⌋ ()

**[SWS\_Pwm\_00101]** ⌈

*Service ID[hex]:* 0x06

*Parameters (out):* None *Return value:* None

*Available via:* Pwm.h

PwmNotificationSupported. ⌋ ()

Pwm\_DisableNotification. ⌋ ()

**[SWS\_Pwm\_91004]** ⌈

*Service ID[hex]:* 0x07

<span id="page-35-0"></span>**8.3.8 Pwm\_EnableNotification**

)

*Sync/Async:* Asynchronous

*Service name:* Pwm\_EnableNotification (draft) *Syntax:* void Pwm\_EnableNotification(

*Reentrancy:* Reentrant for different channel numbers

{PWM\_NOTIFICATION\_SUPPORTED}.

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous

*Service name:* Pwm\_DisableNotification (obsolete) *Syntax:* void Pwm\_DisableNotification(

*Reentrancy:* Reentrant for different channel numbers

atp.Status=obsolete

)

None

**Tags:**

Pwm\_ChannelType ChannelNumber

The synchronized API was set to obsolete with concept MCAL Multicore Distribution.

**[SWS\_Pwm\_00023]** ⌈The function Pwm\_DisableNotification shall disable the PWM

**[SWS\_Pwm\_10112]** ⌈The function Pwm\_DisableNotification shall be pre compile

**[SWS\_Pwm\_20112]** ⌈The function Pwm\_DisableNotification shall be configurable

Regarding error detection, the requirements [SWS\\_Pwm\\_00117,](#page-45-1) [SWS\\_Pwm\\_00047,](#page-45-2)

*Parameters (in):* ChannelNumber Numeric identifier of the PWM

*Description:* Service to disable the PWM signal edge notification.

signal edge notification. ⌋ (SRS\_Pwm\_12378, SRS\_Pwm\_12299)

time configurable On/Off using the configuration parameter:

On/Off by the configuration parameter: PwmNotificationSupported

SWS\_Pwm\_10051 and SWS\_Pwm\_20051 are applicable to the function

Pwm\_ChannelType ChannelNumber,

*Parameters (in):* ChannelNumber Numeric identifier of the PWM

Pwm\_EdgeNotificationType Notification

37 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

Notification Type of notification

*Description:* Service to enable the PWM signal edge notification according to notification

Pwm\_ChannelType ChannelNumber,

Notification Type of notification

Pwm\_EdgeNotificationType Notification

ChannelNumber Numeric identifier of the PWM

*Description:* Service to enable the PWM signal edge notification according to notification

The synchronized API was set to obsolete with concept MCAL Multicore Distribution.

**[SWS\_Pwm\_00024]** ⌈The function Pwm\_EnableNotification shall enable the PWM

**[SWS\_Pwm\_00081]** ⌈The function Pwm\_EnableNotification shall cancel pending

**[SWS\_Pwm\_10113]** ⌈The function Pwm\_EnableNotification shall be pre compile

time configurable On/Off using the configuration parameter:

signal edge notification according to notification parameter. ⌋ (SRS\_Pwm\_12378,

PWM\_RISING\_EDGE or PWM\_FALLING\_EDGE or PWM\_BOTH\_EDGES

*Parameters (inout):*

⌋ ()

*Parameters (out):* None *Return value:* None

*Available via:* Pwm.h

**[SWS\_Pwm\_00102]** ⌈

*Service ID[hex]:* 0x07

*Parameters (out):* None *Return value:* None

*Available via:* Pwm.h

SRS\_Pwm\_12299)

interrupts. ⌋ ()

PwmNotificationSupported. ⌋ ()

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous

None

parameter. **Tags:**

atp.Status=draft

*Service name:* Pwm\_EnableNotification (obsolete) *Syntax:* void Pwm\_EnableNotification(

*Reentrancy:* Reentrant for different channel numbers

)

None

parameter. **Tags:**

atp.Status=obsolete

PWM\_RISING\_EDGE or PWM\_FALLING\_EDGE or PWM\_BOTH\_EDGES

38 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

**[SWS\_Pwm\_20113]** ⌈The function Pwm\_EnableNotification shall be configurable

Regarding error detection, the requirements [SWS\\_Pwm\\_00117,](#page-45-1) [SWS\\_Pwm\\_00047,](#page-45-2)

Pwm\_PowerStateRequestResultType\* Result

If the API returns E\_NOT\_OK:

E\_NOT\_OK: request rejected *Description:* This API configures the Pwm module so that it enters the already prepared power state, chosen between a predefined set of configured ones.

⌈ The API configures the HW in order to enter the given Power State. All preliminary

requested power state is not reachable starting from the current one, no intermediate

actions to enable this transition (e.g. setting all channels in IDLE status, deregistering of all notifications and so on) must already have been taken by the

The API shall not execute preliminary, implicit power state changes (i.e. if a

power state change shall be executed and the request shall be rejected)⌋ ()

⌈ In case the target power state is the same as the current one, no action is

executed and the API returns immediately with an E\_OK result.⌋ ()

PWM\_NOT\_INIT: PWM Module not initialized.

prevents it to enter the required power state.

PWM\_SERVICE\_ACCEPTED:Power state change executed.

PWM\_SEQUENCE\_ERROR: wrong API call sequence. PWM\_HW\_FAILURE: the HW module has a failure which

On/Off by the configuration parameter: PwmNotificationSupported

SWS\_Pwm\_10051 and SWS\_Pwm\_20051 are applicable to the function

Result If the API returns E\_OK:

{PWM\_NOTIFICATION\_SUPPORTED}.

Pwm\_EnableNotification. ⌋ ()

<span id="page-37-0"></span>**8.3.9 Pwm\_SetPowerState**

*Service name:* Pwm\_SetPowerState

)

None

*Syntax:* Std\_ReturnType Pwm\_SetPowerState(

*Return value:* Std\_ReturnType E\_OK: Power Mode changed

**[SWS\_Pwm\_00166]** ⌈

*Service ID[hex]:* 0x09

*Parameters (in):* None

*Available via:* Pwm.h

responsible SWCs (e.g. IoHwAbs).

**[SWS\_Pwm\_00167]**

**[SWS\_Pwm\_00168]**

**[SWS\_Pwm\_00169]**

⌋ ()

*Parameters (inout):*

*Parameters (out):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

39 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

⌈ In case the normal Power State is requested, the API shall refer to the necessary

No separate container or hard coded data shall be used for the normal (i.e. full) power mode, in order to avoid misalignments between initialization parameters used

⌈ For the other power states, only power state transition specific reconfigurations shall be executed in the context of this API (i.e. the API cannot be used to apply a completely new configuration to the Pwm module). Any other re-configuration not

⌈ The API shall refer to the configuration container related to the required Power State in order to derive some specific features of the state (e.g support of Power

⌈ The API shall report the DET error **PWM\_E\_UNINIT** in case this API is called

than IDLE (or similar non-operational states) and/or there are still notification

⌈ The API shall report the DET error **PWM\_E\_NOT\_DISENGAGED** in case this API is called when one or more HW channels (where applicable) are in a state different

⌈ The API shall report the DET error **PWM\_E\_POWER\_STATE\_NOT\_SUPPORTED** in case this API is called with an unsupported power state or the peripheral does not

⌈ The API shall report the DET error **PWM\_E\_TRANSITION\_NOT\_POSSIBLE** in case the requested power state cannot be directly reached from the current power

⌈ The API shall report the DET error **PWM\_E\_PERIPHERAL\_NOT\_PREPARED** in case the HW unit has not been previously prepared for the target power state by use

parameters contained in the same containers used by Pwm\_Init.

strictly related to the power state transition shall not take place.⌋ ()

during the init phase and during a power state change.⌋ ()

In case development error reporting is activated:

before having initialized the HW unit.⌋ ()

registered for the HW module channels.⌋ ()

of the API Pwm\_PreparePowerState(). ⌋ ()

<span id="page-38-0"></span>**8.3.10Pwm\_GetCurrentPowerState**

**[SWS\_Pwm\_00170]**

**[SWS\_Pwm\_00171]**

**[SWS\_Pwm\_00172]**

**[SWS\_Pwm\_00173]**

**[SWS\_Pwm\_00194]**

**[SWS\_Pwm\_00195]**

**[SWS\_Pwm\_00196]**

**[SWS\_Pwm\_00177]** ⌈

⌋ ()

state.⌋ ()

support low power states at all.

States).⌋ ()

40 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

parameter Result If the API returns E\_OK:

returned.

TargetPowerState The Target power mode of the PWM HW Unit is returned in this

PWM\_SERVICE\_ACCEPTED:Target power mode was

*Service name:* Pwm\_GetCurrentPowerState

)

None

*Service ID[hex]:* 0x0a

*Parameters (in):* None

*Available via:* Pwm.h

**[SWS\_Pwm\_00178]**

**[SWS\_Pwm\_00179]**

**[SWS\_Pwm\_00180]** ⌈

*Service ID[hex]:* 0x0b

*Parameters (in):* None

*Parameters (inout):*

*Parameters (out):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

*Parameters (out):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* Std\_ReturnType Pwm\_GetCurrentPowerState(

 Pwm\_PowerStateType\* CurrentPowerState, Pwm\_PowerStateRequestResultType\* Result

this parameter

⌈ The API shall report the DET error **PWM\_E\_UNINIT** in case this API is called

 Pwm\_PowerStateType\* TargetPowerState, Pwm\_PowerStateRequestResultType\* Result

Result If the API returns E\_OK:

*Description:* This API returns the current power state of the PWM HW unit.

*Return value:* Std\_ReturnType E\_OK: Mode could be read

⌈ The API returns the power state of the HW unit.

In case development error reporting is activated:⌋ ()

*Syntax:* Std\_ReturnType Pwm\_GetTargetPowerState(

before having initialized the HW unit.⌋ ()

*Service name:* Pwm\_GetTargetPowerState

<span id="page-39-0"></span>**8.3.11Pwm\_GetTargetPowerState**

)

None

returned.

CurrentPowerState The current power mode of the PWM HW Unit is returned in

PWM\_NOT\_INIT: PWM Module not initialized.

If the API returns E\_NOT\_OK:

E\_NOT\_OK: Service is rejected

PWM\_SERVICE\_ACCEPTED: Current power mode was

If the API returns E\_NOT\_OK:

E\_NOT\_OK: Service is rejected

⌈ The API returns the requested power state of the HW unit. This shall coincide with

⌈ The API shall report the DET error **PWM\_E\_UNINIT** in case this API is called

*Return value:* Std\_ReturnType E\_OK: Mode could be read

the current power state if no transition is ongoing.

In case development error reporting is activated:⌋ ()

*Syntax:* Std\_ReturnType Pwm\_PreparePowerState(

Pwm\_PowerStateType PowerState,

*Parameters (in):* PowerState The target power state intended to be attained

Result If the API returns E\_OK:

*Return value:* Std\_ReturnType E\_OK: Preparation process started

requested power state.

Pwm\_PowerStateRequestResultType\* Result

preparation was started.

If the API returns E\_NOT\_OK:

Power State = Target Power State).

support the requested power state.

or the HW peripheral is still busy.

E\_NOT\_OK: Service is rejected

PWM\_SERVICE\_ACCEPTED: PWM Module power state

PWM\_SEQUENCE\_ERROR: wrong API call sequence (Current

PWM\_TRANS\_NOT\_POSSIBLE: PWM Module cannot transition directly from the current power state to the requested power state

PWM\_POWER\_STATE\_NOT\_SUPP: PWM Module does not

PWM\_NOT\_INIT: PWM Module not initialized.

before having initialized the HW unit.⌋ ()

*Service name:* Pwm\_PreparePowerState

)

None

<span id="page-40-0"></span>**8.3.12Pwm\_PreparePowerState**

*Available via:* Pwm.h

**[SWS\_Pwm\_00181]**

**[SWS\_Pwm\_00182]**

**[SWS\_Pwm\_00183]** ⌈

*Service ID[hex]:* 0x0c

*Parameters (inout):*

*Parameters (out):*

*Available via:* Pwm.h

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

⌋ ()

**[**

*Description:* This API returns the Target power state of the PWM HW unit.

The API is considered to always succeed except in case of HW failures.

PWM\_NOT\_INIT: PWM Module not initialized.

41 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

*Description:* This API starts the needed process to allow the PWM HW module to enter the

42 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

⌈ This API initiates all actions needed to enable a HW module to enter the target

The possibility to operate the periphery depends on the power state and the HW features. These properties should be known to the integrator and the decision

⌈ In case the target power state is the same as the current one, no action is

⌈ The API shall report the DET error **PWM\_E\_UNINIT** in case this API is called

in case this API is called with an unsupported power state is requested or the

⌈ The API shall report the DET error **PWM\_E\_POWER\_STATE\_NOT\_SUPPORTED**

⌈ The API shall report the DET error **PWM\_E\_TRANSITION\_NOT\_POSSIBLE** in case the requested power state cannot be directly reached from the current power

All asynchronous operation needed to reach the target power state can be executed

in background in the context of Pwm\_Main\_PowerTransitionManager.⌋ ()

Std\_VersionInfoType\* versioninfo

whether to use the periphery or not is in his responsibility.⌋ ()

executed and the API returns immediately with an E\_OK result.

The responsibility of the preconditions is left to the environment.

In case development error reporting is activated.⌋ ()

peripheral does not support low power states at all.⌋ ()

before having initialized the HW unit.⌋ ()

⌋ ()

**[SWS\_Pwm\_00184]**

**[SWS\_Pwm\_00185]**

**[SWS\_Pwm\_00186]**

**[SWS\_Pwm\_00187]**

**[SWS\_Pwm\_00188]**

<span id="page-41-0"></span>**8.3.13 Pwm\_GetVersionInfo**

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

*Service name:* Pwm\_GetVersionInfo

)

None

*Syntax:* void Pwm\_GetVersionInfo(

**[SWS\_Pwm\_00103]** ⌈

*Service ID[hex]:* 0x08

*Return value:* None

*Parameters (inout):*

state.

power state.

43 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

⌈ In case the PWM module is not initialized, this function shall simply return without any further elaboration. This is needed to avoid to elaborate uninitialized variables.

*Description:* Service returns the version information of this module.

Since the PWM Driver is a module on the lowest architectural layer it doesn't provide

All services offered by the PWM Driver are of synchronous nature, with the exception

In case the synchronous power transition management is configured, no scheduled

*Description:* This API is cyclically called and supervises the power state transitions, checking for the readiness of the module and issuing the callbacks IoHwAb\_Pwm\_NotifyReadyForPowerState<Mode> (see PwmPowerStateReadyCbkRef configuration parameter).

⌈ This API executes any non-immediate action needed to finalize a power state

variable, as the function only needs to be called if a transition has been

(IoHwAbs) as configured, only in case the asynch mode is chosen.⌋ ()

⌈ The rate of scheduling shall be defined by Pwm MainSchedulePeriod and shall be

⌈ This API shall also issue callback notifications to the eventually registered users

of the asynchronous power transition management, if so configured.

*Available via:* Pwm.h

<span id="page-42-0"></span>**8.4 Callback notifications**

<span id="page-42-1"></span>**8.5 Scheduled functions**

API is generated.

**[SWS\_Pwm\_00189]** ⌈

*Service ID[hex]:* 0x0d

**[SWS\_Pwm\_00190]**

**[SWS\_Pwm\_00191]**

**[SWS\_Pwm\_00192]**

**[SWS\_Pwm\_00193]**

requested.⌋ ()

⌋ ()

*Available via:* SchM\_Pwm.h

any call-back functions for lower layer modules.

<span id="page-42-2"></span>**8.5.1 Pwm\_Main\_PowerTransitionManager**

void

)

*Service name:* Pwm\_Main\_PowerTransitionManager

*Syntax:* void Pwm\_Main\_PowerTransitionManager(

transition requested by Pwm\_PreparePowerState().⌋ ()

⌋ ()

44 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

No DET error shall be entered, because this condition can easily be verified during

Rationale: during the startup phase it can happen that the OS already schedules tasks, which call main functions, while some modules are not initialised yet. This is no real error condition, although need handling, i.e. returning without execution.

implementation of this API is optional, meaning that if the HW allows for other ways

This chapter defines all interfaces which are required to fulfill the core functionality of

This chapter defines all interfaces which are required to fulfill an optional functionality

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The names of these kinds of

Det\_ReportError Det.h Service to report development errors.

As this module is part of the MCAL layer, it access directly to the microcontroller

to deliver notification and watch the transition state the implementation of this

the startup phase (tasks started before the initialization is complete).

Although the transition state monitoring functionality is mandatory, the

In this chapter all interfaces required from other modules are listed.

registers and therefore doesn't need any lower interfaces.

*API function Header File Description*

interfaces are not fixed because they are configurable.

*Syntax:* void Pwm\_Notification\_<#Channel>(

*Service name:* Pwm\_Notification\_<#Channel>

void

*Reentrancy:* PWM user implementation dependant

)

*Sync/Async:* Synchronous

function can be skipped.⌋ ()

<span id="page-43-0"></span>**8.6 Expected Interfaces**

<span id="page-43-1"></span>**8.6.1 Mandatory Interfaces**

<span id="page-43-2"></span>**8.6.2 Optional Interfaces**

the module.

of the module.

⌋ ()

**[SWS\_Pwm\_00104]** ⌈

**[SWS\_Pwm\_00105]** ⌈

*Parameters (in):* None *Parameters* None

<span id="page-43-3"></span>**8.6.3 Configurable interfaces**

45 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

*Description:* The API shall be invoked by the PWM Driver when the requested power state

⌈ In case the PWM Driver is configured to support power state management with asynchronous transitions, this API shall be called to signal completion of the power

preparation for mode <#Mode> is completed.

*(inout):*

⌋ ()

ON. ⌋ ()

**[SWS\_Pwm\_00198]** ⌈

*Service ID[hex]:* 0x60

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

**[SWS\_Pwm\_00199]**

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Available via:* IoHwAb\_Pwm.h

*Parameters (out):* None *Return value:* None

*Available via:* Pwm\_Externals.h

PwmNotificationSupported is ON. ⌋ ()

PwmNotificationSupported is ON. ⌋ ()

void

)

None

transition preparation phase to the IoHwAbs module.

*Description:* The Pwm module shall call the function Pwm\_Notification\_<#Channel>

and Pwm\_DisableNotification for channel <#Channel>.⌋ (SRS\_SPAL\_00157)

**[SWS\_Pwm\_10115]** ⌈The Pwm module shall provide the functionality of

**[SWS\_Pwm\_20115]** ⌈The Pwm module shall provide the functionality of

*Syntax:* void IoHwAb\_Pwm\_NotifyReadyForPowerState<#Mode>(

Pwm\_Notification\_<#Channel> accordingly to the last call of Pwm\_EnableNotification

**[SWS\_Pwm\_00026]** ⌈The Pwm module shall reset the interrupt flag associated to

**[SWS\_Pwm\_30115]** ⌈The Pwm module shall reset the interrupt flag associated to the notification only when the configuration parameter PwmNotificationSupported is

**[SWS\_Pwm\_00025]** ⌈The Pwm module shall call the function

the notification Pwm\_Notification\_<#Channel>⌋ (SRS\_SPAL\_12129)

Pwm\_EnableNotification only when the configuration parameter

Pwm\_DisableNotification only when the configuration parameter

*Service name:* IoHwAb\_Pwm\_NotifyReadyForPowerState<#Mode>

accordingly to the last call of Pwm\_EnableNotification for channel <#Channel>.

46 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

This is a callback, this API is to be implemented in the IoHwAbs component.⌋ ()

the error to the Default Error Tracer. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00386)

leaving the function without any actions. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00386)

**[SWS\_Pwm\_10051]** ⌈If development error detection for the Pwm module is enabled, and a development error occurs, then the corresponding PWM function shall report

**[SWS\_Pwm\_20051]** ⌈If development error detection for the Pwm module is enabled, and a development error occurs, then the corresponding PWM function shall skip the desired functionality in order to avoid any corruptions of data or hardware registers

<span id="page-45-1"></span>**[SWS\_Pwm\_00117]** ⌈If development error detection for the Pwm module is enabled:

channel is of the channel class type PWM\_VARIABLE\_PERIOD. If this is not the case

<span id="page-45-2"></span>**[SWS\_Pwm\_00047]** ⌈If development error detection for the Pwm module is enabled:

development error PWM\_E\_PARAM\_CHANNEL if the parameter ChannelNumber is

if any function (except Pwm\_Init) is called before Pwm\_Init has been called, the called function shall raise development error PWM\_E\_UNINIT. ⌋ (SRS\_BSW\_00406,

<span id="page-45-3"></span>**[SWS\_Pwm\_00045]** ⌈If development error detection for the Pwm module is enabled: The API Pwm\_SetPeriodAndDuty() shall check if the given PWM

the development error PWM\_E\_PERIOD\_UNCHANGEABLE shall be called. ⌋

the PWM functions shall check the parameter ChannelNumber and raise

<span id="page-45-0"></span>**8.7 API parameter checking**

SRS\_BSW\_00323, SRS\_BSW\_00386)

(SRS\_BSW\_00323, SRS\_BSW\_00386)

invalid. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00386)

«module» Pwm

47 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

<span id="page-46-0"></span>**9 Sequence diagrams**

Status: proposed by DB as per SWS Pwm Driver 1.0.9

Pwm User

The PWM output signals are either in low state, in high state or in modulation state depending on the

**Figure 2: Pwm initialization**

Pwm\_Init()

If configured, no notification occurs until the first call of Pwm\_EnableNotification

Pwm\_Init(const Pwm\_ConfigType\*)

<span id="page-46-1"></span>**9.1 Initialization**

Description:

Comments:

PWM Driver Initialization

configuration parameters.

«module» Pwm

48 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

Status: proposed by DB as per SWS Pwm Driver 1.0.9

The PWM output channels are in the state defined by configuration.

**Figure 3: Pwm de-initialization**

Pwm\_DeInit()

Pwm\_DeInit()

Description:

Pwm User

Comments:

PWM Driver De-Initialization

<span id="page-47-0"></span>**9.2 De-initialization**

> «module» Pwm

49 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

<span id="page-48-0"></span>**9.3 Setting the duty cycle**

Pwm User

Description:

Comments:

Set PWM Driver Set Duty Cycle

Status: proposed by DB as per SWS Pwm Driver 1.0.9

or directly if not supported by the implementation.

The PWM duty cycle will be changed either at the end of the current period if supported

**Figure 4: Setting the duty cycle**

Pwm\_SetDutyCycle(Pwm\_ChannelType, uint16)

Pwm\_SetDutyCycle()

> «module» Pwm

50 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

<span id="page-49-0"></span>**9.4 Setting the period and the duty**

Pwm User

Description: Set PWM signal period

Comments:

Status: proposed by DB as per SWS Pwm Driver 1.0.9

The PWM period is changed at the end of the current period if configured.

**Figure 5: Setting period and duty cycle**

Pwm\_SetPeriodAndDuty()

Pwm\_SetPeriodAndDuty(Pwm\_ChannelType, Pwm\_PeriodType, uint16)

Description:

Description:

The PWM output signal state is settled according to the given parameter

If the PWM signal needs to be activated again, then the user of the

Pwm\_SetPeriodAndDuty if necessary to

PWM Driver can call

have a defined period

«module» Pwm

51 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

**Figure 6: Setting Pwm output to idle**

<span id="page-50-0"></span>**9.5 Setting the PWM output to idle**

Pwm User

Status: proposed by DB as per SWS Pwm Driver 1.0.9

Pwm\_SetOutputToIdle()

Pwm\_SetOutputToIdle(Pwm\_ChannelType)

Pwm\_SetPeriodAndDuty(Pwm\_ChannelType, Pwm\_PeriodType, uint16)

Pwm\_SetPeriodAndDuty()

Description: Set PWM signal Comments:

> «module» Pwm

52 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

<span id="page-51-0"></span>**9.6 Getting the PWM Output state**

Pwm User

Description:

Comments:

Getting the PWM Output State The PWM channel state is read.

Status: proposed by DB as per SWS Pwm Driver 1.0.9

Pwm\_GetOutputState(Pwm\_OutputStateType, Pwm\_ChannelType): Pwm\_OutputStateType

Pwm\_GetOutputState=PWM\_HIGH or PWM\_LOW()

**Figure 7: Getting Pwm output state**

> «module» Pwm

53 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

Status: proposed by DB as per SWS Pwm Driver 1.0.9

The PWM channel is autostarted (Modulation starts during the call of Pwm\_Init() ).

**Figure 8: Using Pwm notifications**

No notifications occur until the first call of Pwm\_EnableNotification(...). Pwm\_Notification<#Channel> represents the

Pwm\_Notification\_<#Channel>()

Pwm\_EnableNotification()

Pwm\_Init()

Pwm\_EnableNotification(Pwm\_ChannelType, Pwm\_EdgeNotificationType)

Pwm\_Notification\_<#Channel>()

Pwm\_DisableNotification()

Pwm\_DisableNotification(Pwm\_ChannelType)

Pwm\_Init(const Pwm\_ConfigType\*)

Using PWM Enable/Disable notification

configured callback function for a channel.

Description:

Comments:

<span id="page-52-0"></span>**9.7 Using the PWM notifications**

Falling Edge notification

Rising Edge notification

No notifications will occur

Pwm User

54 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

PwmChannelConfigSet 1 This container contains the configuration parameters

1 --

and sub containers of the AUTOSAR Pwm module.

<span id="page-53-0"></span>**10 Configuration specification**

<span id="page-53-1"></span>**10.1How to read this chapter**

comprehension.

PWM Driver.

*SWS\_BSWGeneral.*

[API specification.](#page-24-0)

<span id="page-53-3"></span>**10.2.1 Pwm**

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

**[SWS\_Pwm\_00203]** DRAFT ⌈The PWM module shall reject configurations with

partition mappings which are not supported by the implementation.⌋()

*Module Description* Configuration of Pwm (Pulse Width Modulation) module.

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

meanings of the parameters describe Chapters [Functional specification](#page-18-0) and Chapter

containers. In order to support the specification Chapter 10.1 describes

Chapter 10.3 specifies published information of the module PWM Driver.

<span id="page-53-2"></span>**10.2Containers and configuration parameters**

*SWS Item* **ECUC\_Pwm\_00148 :** 

PwmGeneral 1 --

*SWS Item* **ECUC\_Pwm\_00004 :** 

*Container Name* PwmGeneral

*Module Name Pwm*

*Post-Build Variant Support* true

PwmConfigurationOfOptApiService

*Included Containers* 

<span id="page-53-4"></span>**10.2.2 PwmGeneral**

*Description* -- *Configuration Parameters* 

s

55 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

(PWM\_SetPowerState, PWM\_GetCurrentPowerState, PWM\_GetTargetPowerState, PWM\_PreparePowerState,

*SWS Item* **ECUC\_Pwm\_00131 :**  *Name* PwmDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Pwm\_00132 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Pwm\_00139 :** 

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Pwm\_00142 :** 

*Name* PwmLowPowerStatesSupport

*Name* PwmDutycycleUpdatedEndperiod

*Value Configuration Class Pre-compile time* X All Variants

the current period.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

current waveform is cut).

*Link time* -- *Post-build time* --

present it shall have the Id 0.

*Link time* -- *Post-build time* --

*Description* Adds / removes all power state management related APIs

*Description* Specifies the InstanceId of this module instance. If only one instance is

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

*Description* Switch for enabling the update of the duty cycle parameter at the end of

generated waveform (current waveform is finished).

TRUE: update of duty cycle is done at the end of period of currently

FALSE: update of duty cycle is done immediately (just after service call,

true: detection and notification is enabled.

false: detection and notification is disabled.

*Parent Container* PwmGeneral

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* PwmGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* PwmIndex *Parent Container* PwmGeneral

*Scope / Dependency* scope: local

*Parent Container* PwmGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

PWM\_Main\_PowerTransitionManager), indicating if the HW offers low

power state management.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

call, current waveform is cut).

*Link time* -- *Post-build time* --

*Description* Switch for enabling the update of the period parameter at the end of the

generated waveform (current waveform is finished).

TRUE: update of period/duty cycle is done at the end of period of currently

FALSE: update of period/duty cycle is done immediately (just after service

*Value Configuration Class Pre-compile time* X All Variants

*Description* Switch to indicate that the notifications are supported

*Value Configuration Class Pre-compile time* X All Variants

current period.

*Value Configuration Class Pre-compile time* X All Variants

*Name* PwmPowerStateAsynchTransitionMode

state transition.

*Pre-compile time* X All Variants

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* PwmGeneral

*Scope / Dependency* scope: local

*Parent Container* PwmGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* PwmGeneral

*Multiplicity* 0..1

*Default value* false *Post-Build Variant* false

*SWS Item* **ECUC\_Pwm\_00133 :**  *Name* PwmNotificationSupported

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Pwm\_00134 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Pwm\_00143 :** 

*Type* EcucBooleanParamDef

*Name* PwmPeriodUpdatedEndperiod

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Type* EcucBooleanParamDef

56 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

*Description* Enables / disables support of the PWM Driver to the asynchronous power

57 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

PwmPowerStateConfig 0..\* Each instance of this parameter defines a power state and the

*Pre-compile time* X All Variants

PwmLowPowerStatesSupport is set to true.

*Description* Maps the PWM driver to zero or multiple ECUC partitions to make the driver API available in the according partition.

*Pre-compile time* X All Variants

*Description* Maps the PWM kernel to zero or one ECUC partitions to assign the driver

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

ECUC partitions where the PWM driver is mapped to.

kernel to a certain core. The ECUC partition referenced is a subset of the

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

dependency: This parameter shall only be configured if the parameter

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 

*Class* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* PwmGeneral

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Parent Container* PwmGeneral

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Post-Build Variant* 

*Included Containers* 

*Class* 

*SWS Item* **ECUC\_Pwm\_00150 :**  *Name* PwmKernelEcucPartitionRef

**Tags:**

*Type* Reference to [ EcucPartition ]

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Pwm\_00149 :**  *Name* PwmEcucPartitionRef

**Tags:**

*Type* Reference to [ EcucPartition ]

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity Configuration* 

callback to be called when this power state is reached.

supported by the PWM HW. It should be defined by the HW supplier and used by the PWMDriver to reference specific HW configurations which set

At least the power mode corresponding to full power state shall be always

dependency: This parameter shall only be configured if the parameter

dependency: This parameter shall only be configured if the parameter

**[SWS\_Pwm\_CONSTR\_00001]** DRAFT ⌈ The ECUC partitions referenced by PwmKernelEcucPartitionRef shall be a subset of the ECUC partitions referenced by

*Description* Each instance of this parameter defines a power state and the callback to be called when this power state is reached.

the PWM HW module in the referenced power state.

*Description* Each instance of this parameter describes a different power state

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

PwmLowPowerStatesSupport is set to true.

*Description* Each instance of this parameter contains a reference to a power mode

callback defined in a CDD or IoHwAbs component.

18446744073709551615

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

PwmEcucPartitionRef.⌋ ()

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Pwm\_00145 :** 

*Parent Container* PwmPowerStateConfig

*Type* EcucFunctionNameDef

*Name* PwmPowerStateReadyCbkRef

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-57-0"></span>**10.2.3 PwmPowerStateConfig**

*SWS Item* **ECUC\_Pwm\_00144 :**  *Container Name* PwmPowerStateConfig

*SWS Item* **ECUC\_Pwm\_00146 :**  *Name* PwmPowerState *Parent Container* PwmPowerStateConfig

configured.

58 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

PwmLowPowerStatesSupport is set to true.

changed.

changed.

changed. The period is shifted (only if supported by hardware)

59 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

*No Included Containers* 

<span id="page-58-0"></span>**10.2.4 PwmChannel**

*Configuration Parameters* 

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Pwm\_00027 :** 

*Description* Configuration of an individual PWM channel.

ImplementationType: Pwm\_ChannelClassType

*Range* PWM\_FIXED\_PERIOD Only the duty cycle can be

*Link time* --

*Link time* --

*Description* Channel Id of the PWM channel. This value will be assigned to the

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Value of duty cycle used for Initialization

PWM\_FIXED\_PERIOD\_SHIFTED Only the duty cycle can be

PWM\_VARIABLE\_PERIOD Duty Cycle and period can be

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

symbolic name derived of the PwmChannel container short name.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Container Name* PwmChannel

*SWS Item* **ECUC\_Pwm\_00136 :**  *Name* PwmChannelClass *Parent Container* PwmChannel

*Description* Class of PWM Channel.

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Pwm\_00137 :** 

*Name* PwmChannelId *Parent Container* PwmChannel

*Range* 0 .. 4294967295

*Scope / Dependency* scope: local

*Parent Container* PwmChannel

*SWS Item* **ECUC\_Pwm\_00138 :**  *Name* PwmDutycycleDefault

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

high ( 3 or 5 V ) in idle state.

low ( 0 V ) in idle state.

60 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Value of period used for Initialization.(in seconds).

0, represents 0%

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* 0 .. 32768

*Scope / Dependency* scope: local

*Name* PwmIdleState *Parent Container* PwmChannel

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Pwm\_00122 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Pwm\_00123 :**  *Name* PwmNotification *Parent Container* PwmChannel

*Type* EcucFunctionNameDef

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

*Default value* "NULL" *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Pwm\_00124 :**  *Name* PwmPeriodDefault *Parent Container* PwmChannel

*Description* Definition of the Callback function.

*Type* EcucIntegerParamDef

0x8000 represents 100%

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* The parameter PWM\_IDLE\_STATE represents the output state of the PWM after the signal is stopped (e.g. call of Pwm\_SetOutputToIdle).

*Range* PWM\_HIGH The PWM channel output will be set to

*Link time* --

*Post-build time* X VARIANT-POST-BUILD

PWM\_LOW The PWM channel output will be set to

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

beginning of the cycle and then goes low

beginning of the cycle and then goes high when the duty count is reached.

when the duty count is reached.

61 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

*Description* This parameter contains reference to the McuClockReferencePoint

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Name* PwmPolarity *Parent Container* PwmChannel

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_Pwm\_00125 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Pwm\_00151 :** 

*Parent Container* PwmChannel

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Parent Container* PwmChannel

*Multiplicity* 1

*SWS Item* **ECUC\_Pwm\_00147 :** 

*Name* PwmMcuClockReferencePoint

*Post-Build Variant* 

*Class* 

*Name* PwmChannelEcucPartitionRef

*Type* Reference to [ EcucPartition ]

**Tags:**

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucFloatParamDef

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Range* PWM\_HIGH The PWM channel output is high at the

*Link time* --

*Description* Maps a PWM channel to zero or multiple ECUC partitions to limit the

*Description* Defines the starting polarity of each PWM channel.

*Post-build time* X VARIANT-POST-BUILD

PWM\_LOW The PWM channel output is low at the

access to this channe. The ECUC partitions referenced are a subset of the

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

ECUC partitions where the PWM driver is mapped to.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

62 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

*Type* Reference to [ McuClockReferencePoint ]

*Container Name Multiplicity Scope / Dependency* 

*Container Name* PwmConfigurationOfOptApiServices

*Parent Container* PwmConfigurationOfOptApiServices

*Parent Container* PwmConfigurationOfOptApiServices

*Parent Container* PwmConfigurationOfOptApiServices

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

the AUTOSAR Pwm module.

PwmChannel 1..\* Configuration of an individual PWM channel.

*Description* Adds / removes the service Pwm\_DeInit() from the code.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Post-build time* X VARIANT-POST-BUILD

*Description* This container contains the configuration parameters and sub containers of

*Post-Build Variant Value* true

*No Included Containers* 

*Configuration Parameters* 

*Description* -- *Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Description* -- *Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

*Scope / Dependency* scope: ECU

<span id="page-61-0"></span>**10.2.5 PwmChannelConfigSet**

*SWS Item* **ECUC\_Pwm\_00140 :**  *Container Name* PwmChannelConfigSet

<span id="page-61-1"></span>**10.2.6 PwmConfigurationOfOptApiServices** *SWS Item* **ECUC\_Pwm\_00126 :** 

*SWS Item* **ECUC\_Pwm\_00141 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Pwm\_00127 :**  *Name* PwmGetOutputState

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Pwm\_00128 :**  *Name* PwmSetDutyCycle

*Name* PwmDeInitApi

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

63 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

*Description* -- *Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Description* -- *Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Description* -- *Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Pwm\_00129 :**  *Name* PwmSetOutputToIdle

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Pwm\_00130 :**  *Name* PwmSetPeriodAndDuty

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Pwm\_00135 :**  *Name* PwmVersionInfoApi

*Type* EcucBooleanParamDef

*Parent Container* PwmConfigurationOfOptApiServices

*Parent Container* PwmConfigurationOfOptApiServices

*Parent Container* PwmConfigurationOfOptApiServices

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Switch to indicate that the Pwm\_ GetVersionInfo is supported

*Link time* -- *Post-build time* --

64 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

<span id="page-63-0"></span>**10.3Published Information**

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

65 of 65 Document ID 037: AUTOSAR\_SWS\_PWMDriver - AUTOSAR confidential -

<span id="page-64-0"></span>**11 Not applicable requirements**

**[SWS\_Pwm\_00153]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_00170, SRS\_BSW\_00419, SRS\_BSW\_00383, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00342, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_BSW\_00300, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00305, SRS\_BSW\_00307, SRS\_BSW\_00310, SRS\_BSW\_00373, SRS\_BSW\_00327, SRS\_BSW\_00335, SRS\_BSW\_00350, SRS\_BSW\_00408, SRS\_BSW\_00410, SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00357, SRS\_BSW\_00377, SRS\_BSW\_00304, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00371, SRS\_BSW\_00358, SRS\_BSW\_00414, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00003, SRS\_BSW\_00341, SRS\_BSW\_00334, SRS\_SPAL\_12267, SRS\_SPAL\_12461, SRS\_SPAL\_12462, SRS\_SPAL\_12463, SRS\_SPAL\_12068, SRS\_SPAL\_12069, SRS\_SPAL\_12169, SRS\_SPAL\_12075, SRS\_SPAL\_12064, SRS\_SPAL\_12067, SRS\_SPAL\_12077,

SRS\_SPAL\_12078, SRS\_SPAL\_12092, SRS\_SPAL\_12265, SRS\_Pwm\_12379)