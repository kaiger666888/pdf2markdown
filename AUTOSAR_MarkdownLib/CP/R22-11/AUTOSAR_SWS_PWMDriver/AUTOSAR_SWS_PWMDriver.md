1 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**Document Change History**

**Document Title** Specification of PWM Driver

Changed ID

anymore

Classification

Distribution

Final to published

Header File Cleanup

SWS\_Pwm\_20120

error

from SWS\_Pwm\_00153 to SWS\_Pwm\_NA\_00153

 Runtime error added on SWS\_Pwm\_00200

 SWS\_Pwm\_00061 removed as <Modul>\_ConfigTypes are introduced as implementation specific and therefore additional requirements did not make sense

Minor corrections in section Error

Changed Document Status from

 Incporporated concept MCAL Multicore Distribution (Draft) Removal of obsolete elements

Fixed document structure for

automated document processing

Added classification for Runtime

 Removed SWS\_Pwm\_20069, SWS\_Pwm\_10120 and

Introduced MCAL Multicore

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2022-11-24 R22-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 37

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

 Updated Pwm\_GetOutputState return value requirement SWS\_Pwm\_30051 and its

Updated Configuration Class for

Removed definition of Configuration

Removed Unresolved References of

Removed requirements with respect

Updated trace reference for code

file structure requirement

McuClockReferencePoint

Updated requirements related to

Updated Scheduled Functions

Removed chapter(s) on change

 Added ECU degradation concept Adapted to new SWS BSW General

Re-formulated SWS\_Pwm\_00045

Split memory map header

PwmPowerStateAsynchTransitionM

references

variants

diagram

Introduction of

Editorial changes

Editorial changes

documentation

ode

chapter

PwmChannelID

BSW requirements

to NULL\_PTR check DET has been renamed

Updated Header file structure

2 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

Administration

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

PWM\_E\_PARAM\_POINTER, shall

explained in case of an input value

 Added the chapter Debug Support Splitted some requirements so each

 Tables generated from UML-models and UML-diagrams linked to UML-

requirements in preparation of CT-

Reactivation concept for IDLE PWM

already initialized module added

Development error in case of

Document meta information

Small layout adaptations made

Pwm\_GetVersionInfo service is called with a NULL parameter Updated the chapter Version Check

Maintenance in phrasing and

 The behavior of the function Pwm\_SetPeriodAndDuty is

3 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**Document Change History**

New Error symbol:

be reported if API

explaining

of zero period.

ID is unique.

model

development

extended

channels adapted

Legal disclaimer revised

Legal disclaimer revised

General improvements of

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

 Updated file include structure Added configuration macros ON/OFF for PWM APIs

RIOD to

figure

Template.

channel

module

Initial Release

Renamed configuration parameter

PwmPeriodUpdatedEndperiod Updated PWM signal description

 Document structure adapted to common Release 2.0 SWS

Modify abstraction level of PWM

 Notifications are configurable Update the configuration of the

 Legal disclaimer revised "Advice for users" revised "Revision Information" added

PWM\_PERIOD\_UPDATED\_ENDPE

4 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

5 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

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

8 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**Figure 1: PWM signal description**

<span id="page-7-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module PWM driver.

period time.

This specification specifies the functionality, API and the configuration of the

microcontroller. The type of the PWM signal (for example center Align, left Align, Etc..

Each PWM channel is linked to a hardware PWM which belongs to the

) is not defined within this specification and is left up to the implementation.

The driver provides functions for initialization and control of the microcontroller internal PWM stage (pulse width modulation). The PWM module generates pulses with variable pulse width. It allows the selection of the duty cycle and the signal

9 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

*Acronym: Description:*

*Abbreviation: Description:*

PWM Output

State

AUTOSAR glossary. These must appear in a local glossary.

PWM Channel Numeric identifier linked to a hardware PWM.

Pwm\_SetOutputToIdle or Pwm\_DeInit PWM Polarity Defines the starting output state of each PWM channel

 High. Low.

PWM period Defines the period of the PWM signal.

period.

PWM Pulse Width Modulation. DEM Diagnostic Event Manager. DET Default Error Tracer. MCU Microcontroller Unit. PLL Phase Locked Loop. ISR Interrupt Service Routine.

Acronyms and abbreviations that have a local scope are not contained in the

Defines the output state for a PWM signal. It could be:

PWM Idle State The idle state represents the output state of the PWM channel after the call of

PWM Duty cycle Defines a percentage of the starting level (could be high or low) related to the

10 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

AUTOSAR provides a General Specification on Basic Software modules [\[9\]](#page-9-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-9-0"></span>**3 Related documentation**

**[1]** Layered Software Architecture

**[2]** General Requirements on SPAL

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

**[4]** Specification of Default Error Tracer

AUTOSAR\_SWS\_MCUDriver.pdf

**[6]** Specification of ECU Configuration,

**[8]** List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList

<span id="page-9-2"></span>**3.2 Related specification**

required specification for PWM Driver.

**[5]** Specification of MCU Driver

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

**[7]** Basic Software Module Description Template,

<span id="page-9-3"></span>**[9]** General Specification of Basic Software Modules

BSW General), which is also valid for PWM Driver.

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

**[3]** General Requirements on Basic Software Modules

<span id="page-9-1"></span>**3.1 Input documents** 

11 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

<span id="page-10-0"></span>**4 Constraints and assumptions**

**[SWS\_Pwm\_00001]** ⌈The Pwm SWS does not cover PWM emulation on general

 Power State Control APIs are implementable only if the MCAL driver owns the complete underlying HW peripheral i.e. the HW peripheral is not accessed by

<span id="page-10-1"></span>**4.1 Limitations**

No restrictions.

purpose I/O.⌋ (SRS\_Pwm\_12386)

other MCAL modules.

<span id="page-10-2"></span>**4.2 Applicability to car domains**

12 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

<span id="page-11-0"></span>**5 Dependencies to other modules**

The PWM Driver depends on the following modules:

signals to peripherals.

<span id="page-11-1"></span>**5.1 File structure**

<span id="page-11-2"></span>**5.1.1 Code file structure**

(SRS\_BSW\_00346, SRS\_BSW\_00314)

<span id="page-11-3"></span>**5.1.2 Header file structure**

The PWM depends on the system clock. Thus, changes of the system clock (e.g.

PLL on PLL off) also affect the clock settings of the PWM hardware.

 MCU Driver: To set prescaler, system clock and PLL. **PWM142** DET: Default Error Tracer in Development mode. **PWM143**

The document 087\_AUTOSAR\_ECU\_Configuration contains a chapter 4.6 -

**[SWS\_Pwm\_00065]** ⌈The Pwm SWS shall not define the code file structure.⌋

 **[SWS\_Pwm\_50075]** ⌈Pwm.c shall include Pwm.h, Det.h and .⌋ ()

**[SWS\_Pwm\_70075]** ⌈Pwm\_Irq.c shall include Pwm.h.⌋ ()

*Clock Tree Configuration*, which details the mechanism to deliver reference clock

PORT Driver: To set the port pin functionality. **PWM141**

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_00007

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

13 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

<span id="page-12-0"></span>**6 Requirements traceability**

SRS\_BSW\_00003 All software modules shall provide

information

SRS\_BSW\_00006 The source code of software

dependent.

SRS\_BSW\_00009 All Basic SW Modules shall be

SRS\_BSW\_00010 The memory consumption of all

platforms.

SRS\_BSW\_00159 All modules of the AUTOSAR

SRS\_BSW\_00160 Configuration files of AUTOSAR

SRS\_BSW\_00161 The AUTOSAR Basic Software

software layers

abstraction layer

drivers or modules

Modules shall provide configuration rules and

SRS\_BSW\_00162 The AUTOSAR Basic Software

SRS\_BSW\_00164 The Implementation of interrupt

SRS\_BSW\_00167 All AUTOSAR Basic Software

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

Basic SW module shall be readable for human beings

shall provide a hardware

service routines shall be done by the Operating System, complex

shall provide a microcontroller abstraction layer which provides a standardized interface to higher

hardware in a separate initialization function

common standard.

Layer (MCAL) may not have hard coded horizontal interfaces

**Requirement Description Satisfied by**

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_10080, SWS\_Pwm\_10082, SWS\_Pwm\_10083, SWS\_Pwm\_10084, SWS\_Pwm\_10085, SWS\_Pwm\_20080, SWS\_Pwm\_20082, SWS\_Pwm\_20083, SWS\_Pwm\_20084, SWS\_Pwm\_20085

14 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

constraints to enable plausibility

shall provide information about their dependency from faults, signal qualities, driver demands

by a function defined in a common API in the Basis-SW

SW component that is not required in the ECU shall be configurable at pre-compile-time

built inside the Basic Software Modules shall be compatible with the strategy used in the system

Modules shall be identified by an

Modules shall only import the

checks

SRS\_BSW\_00168 SW components shall be tested

SRS\_BSW\_00170 The AUTOSAR SW Components

SRS\_BSW\_00171 Optional functionality of a Basic-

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

SRS\_BSW\_00310 API naming convention SWS\_Pwm\_NA\_00153 SRS\_BSW\_00312 Shared code shall be reentrant SWS\_Pwm\_NA\_00153

SRS\_BSW\_00305 Data types naming convention SWS\_Pwm\_NA\_00153

SWS\_Pwm\_00045, SWS\_Pwm\_00047, SWS\_Pwm\_00117, SWS\_Pwm\_10051, SWS\_Pwm\_20051, SWS\_Pwm\_30051

SWS\_Pwm\_00065

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_00010

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_00070

SWS\_Pwm\_00065

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_20002, SWS\_Pwm\_30002, SWS\_Pwm\_40002, SWS\_Pwm\_50002

15 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

SRS\_BSW\_00314 All internal driver modules shall

SRS\_BSW\_00323 All AUTOSAR Basic Software

SRS\_BSW\_00325 The runtime of interrupt service

be kept short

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

in place

physical time unit

critical

separate the interrupt frame definition from the service routine

parameters for validity

Modules shall avoid the duplication of code

Modules shall check passed API

routines and functions that are running in interrupt context shall

SRS\_BSW\_00327 Error values naming convention SWS\_Pwm\_NA\_00153

instead of functions where source code is used and runtime is

strictly separate error and status

be specified if it is called from

provide an XML file that contains

contains all needed informations

AUTOSAR ECU out of modules provided as source code and modules provided as object code,

and configuration of Basic SW modules shall be preferably in

Modules shall provide at least a

instances of BSW drivers shall be

constants shall be placed and

basic set of module files

SRS\_BSW\_00335 Status values naming convention SWS\_Pwm\_NA\_00153

interrupt context or not

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_00117

SWS\_Pwm\_40002, SWS\_Pwm\_50002

SWS\_Pwm\_00045, SWS\_Pwm\_00047, SWS\_Pwm\_00117, SWS\_Pwm\_10051, SWS\_Pwm\_20002, SWS\_Pwm\_20051, SWS\_Pwm\_30002, SWS\_Pwm\_30051, SWS\_Pwm\_40002, SWS\_Pwm\_50002

16 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

SRS\_BSW\_00385 List possible error notifications SWS\_Pwm\_20002, SWS\_Pwm\_30002,

organized in a standard type

target and compiler specific scope shall be placed and organized in a

a standard return type shall be

implemented by AUTOSAR Basic Software Modules shall be void

Modules callback functions shall avoid return types other than void

Modules callback functions are allowed to have parameters

each AUTOSAR Basic Software Module shall be named according

the defined convention

report wake-up reasons

return a module specific types

specifications shall specify which other configuration files from other modules they use at least in the

configuration and conditions for

a BSW module is initialized shall be initialized with value 0 before

instances of configuration parameters shall be available

Modules shall allow the enabling/disabling of detection and reporting of development

header file SRS\_BSW\_00350 All AUTOSAR Basic Software

errors.

SRS\_BSW\_00353 All integer type definitions of

single type header

SRS\_BSW\_00357 For success/failure of an API call

SRS\_BSW\_00358 The return type of init() functions

SRS\_BSW\_00359 All AUTOSAR Basic Software

if possible

SRS\_BSW\_00373 The main processing function of

SRS\_BSW\_00375 Basic Software Modules shall

SRS\_BSW\_00377 A Basic Software Module can

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type

SRS\_BSW\_00383 The Basic Software Module

description

detecting an error

SRS\_BSW\_00386 The BSW shall specify the

SRS\_BSW\_00401 Documentation of multiple

SRS\_BSW\_00406 A static status variable denoting if

SRS\_BSW\_00360 AUTOSAR Basic Software

defined

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

17 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

any APIs of the BSW module is

Modules configuration parameters shall be named according to a

instances of BSW modules shall

to a configuration structure as

exclusively for one module shall be separated into a dedicated

initialized shall be configurable

SW-C shall report error events only after the Dem is fully

parameter is implemented as const it should be placed into a

interfaces shall be describable with the means of the SW-C

functions shall not be allowed to

template shall provide means to model the defined trigger

conditions of schedulable objects

documented in the BSW module

main processing function(s) has to be executed in a specific order

SRS\_BSW\_00429 Access to OS is restricted SWS\_Pwm\_NA\_00153

consistency of data which is shared between BSW modules

specific naming rule

called SRS\_BSW\_00408 All AUTOSAR Basic Software

SRS\_BSW\_00410 Compiler switches shall have defined values

be done

SRS\_BSW\_00415 Interfaces which are provided

header file

SRS\_BSW\_00416 The sequence of modules to be

SRS\_BSW\_00417 Software which is not part of the

operational.

SRS\_BSW\_00419 If a pre-compile time configuration

separate c-file

SRS\_BSW\_00423 BSW modules with AUTOSAR

Template

SRS\_BSW\_00424 BSW module main processing

SRS\_BSW\_00425 The BSW module description

SRS\_BSW\_00426 BSW Modules shall ensure data

SRS\_BSW\_00427 ISR functions shall be defined and

SRS\_BSW\_00428 A BSW module shall state if its

or sequence

description template

enter a wait state

SRS\_BSW\_00413 An index-based accessing of the

SRS\_BSW\_00414 Init functions shall have a pointer

single parameter

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_00197

SWS\_Pwm\_00013

SWS\_Pwm\_00019

SWS\_Pwm\_00021

SWS\_Pwm\_00197

SWS\_Pwm\_00010

SWS\_Pwm\_00017

SWS\_Pwm\_00058

SWS\_Pwm\_00022

SWS\_Pwm\_00001

SWS\_Pwm\_00041

SWS\_Pwm\_00059

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_00023, SWS\_Pwm\_00024

SWS\_Pwm\_00023, SWS\_Pwm\_00024,

18 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

SRS\_BSW\_00432 Modules should have separate

data path

SRS\_BSW\_00433 Main processing functions are

Scheduler

SRS\_Pwm\_12293 The PWM driver shall allow the

SRS\_Pwm\_12295 The PWM driver shall provide a

SRS\_Pwm\_12297 The PWM driver shall provide a

SRS\_Pwm\_12299 The PWM driver shall allow to

SRS\_Pwm\_12358 The PWM driver shall be capable

immediately

SRS\_Pwm\_12378 The PWM driver shall be able to

SRS\_Pwm\_12379 All PWM Channels which work

SRS\_Pwm\_12381 By de-initializing the PWM driver,

SRS\_Pwm\_12382 The PWM Driver shall wait to the

SRS\_Pwm\_12383 The PWM driver shall provide a

SRS\_Pwm\_12385 The PWM driver shall provide a

channel output

SRS\_Pwm\_12386 The PWM driver shall not cover a

purpose I/O

SRS\_Pwm\_12389 The PWM driver shall allow only

channels

SRS\_Pwm\_12459 The PWM Driver shall provide a

cycle

of the PWM-signal

selected channel

channel properties

of a selected channel

main processing functions for read/receive and write/transmit

only allowed to be called from task bodies provided by the BSW

static configuration of PWM

service for setting the duty cycle

service for setting the period of a

enable/disable the PWM edges notification during runtime

to set the output of selected channel to a given state

assign notification to each edges

with the same MCU Timer shall have either the same frequency or

all PWM-channels shall be stop

16 bit interface to set the duty

service to get the state of a PWM

PWM emulation on general

static configuration of the frequency for some PWM

scaling scheme for duty cycle

end of the signal period to update the duty cycle of a PWM signal

independent frequencies

SWS\_Pwm\_00007, SWS\_Pwm\_00052, SWS\_Pwm\_00062, SWS\_Pwm\_10009, SWS\_Pwm\_20009, SWS\_Pwm\_30009

SWS\_Pwm\_00025

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_00062

SWS\_Pwm\_00026

SWS\_Pwm\_00012

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_00010, SWS\_Pwm\_00011,

19 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

SRS\_SPAL\_00157 All drivers and handlers of the

handlers

SRS\_SPAL\_12057 All driver modules shall implement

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

SRS\_SPAL\_12129 The ISRs shall be responsible for

SRS\_SPAL\_12163 All driver modules shall implement

SRS\_SPAL\_12169 All driver modules that provide

selection

SRS\_SPAL\_12267 Wakeup sources shall be

SRS\_SPAL\_12461 Specific rules regarding

SRS\_SPAL\_12265 Configuration data shall be kept constant

the MCU driver

AUTOSAR Basic Software shall

implement notification mechanisms of drivers and

an interface for initialization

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

an interface for de-initialization

different operation modes shall provide a service for mode

initialized by MCAL drivers and/or

initialization of controller registers

SWS\_Pwm\_NA\_00153

SWS\_Pwm\_NA\_00153

20 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

shall apply to all driver implementations SRS\_SPAL\_12462 The register initialization settings shall be published

shall be combined and forwarded

SRS\_SPAL\_12463 The register initialization settings

21 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

The PWM Driver offers power state control APIs and a background elaboration mechanism to handle asynchronous power state change processes (i.e. power state

<span id="page-20-0"></span>**7 Functional specification**

must be performed by the module. ⌋ ()

**[SWS\_Pwm\_00088]** ⌈All functions from the PWM module except Pwm\_Init, Pwm\_DeInit and Pwm\_GetVersionInfo shall be re-entrant for different PWM

In order to keep a simple module implementation, no check of SWS\_Pwm\_00088

**[SWS\_Pwm\_00089]** ⌈The Pwm module's user shall ensure the integrity if several function calls are made during run time in different tasks or ISRs for the same PWM

To get times out of register values it is necessary to know the oscillator frequency, prescalers and so on. Since these settings are made in MCU and/or in other modules

**[SWS\_Pwm\_00070]** ⌈All time units used within the API services of the PWM module

Some PWM HW Module allow to be set in some operation modes which reduce the

performance or eventually complete unavailability. Each PWM module could support one or more low power operation modes, considering the Full Power Mode as always

power consumption, eventually at the cost of a slower reaction time, a lower

Hence the conversions between time and ticks shall be part of an upper layer.

<span id="page-20-5"></span>**7.3 Support and management of HW low power states**

<span id="page-20-1"></span>**7.1 General behavior**

channel numbers.

channel.⌋()

<span id="page-20-2"></span>**7.2 Time Unit Ticks**

<span id="page-20-4"></span>**7.2.2 Requirements**

<span id="page-20-6"></span>**7.3.1 Background**

<span id="page-20-3"></span>**7.2.1 Background & Rationale**

it is not possible to calculate such times.

shall be of the unit ticks. ⌋(SRS\_BSW\_00343)

present and set per default at startup.

22 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

changes which are not immediately complete as the they are requested, but need

avoid requesting a different power state before the previous request is still being processed or activating a power state when no preparation for the same has been

The PWM module shall support power control capabilities as an optional function. This module neither mandates to use only power control enabled MCUs nor to configure the same. Rather it proposes a way to handle power states if this is

**[SWS\_Pwm\_00154]** ⌈The PwmDriver shall support power state changes and its

**[SWS\_Pwm\_00155]** ⌈If the parameter PwmLowPowerStatesSupport is enabled

Pwm\_GetCurrentPowerState shall be respectively used to gather information on

**[SWS\_Pwm\_00157]** ⌈The API Pwm\_PreparePowerState shall be used to start a

(**[SWS\_Pwm\_00157]**) then the API Pwm\_SetPowerState shall be used to achieve

(Pwm\_SetPowerState, Pwm\_PreparePowerState) have to be called in a given sequence, otherwise an error (if DET tracing is enabled) is stored and the action is

then the APIs Pwm\_PreparePowerState, Pwm\_SetPowerState,

**[SWS\_Pwm\_00156]** ⌈The APIs Pwm\_GetTargetPowerState and

**[SWS\_Pwm\_00158]** ⌈After preparation for a power state is achieved by

In order to avoid incoherent power state conditions, some APIs

interrupted. The Pwm Driver keeps track of the call sequence.⌋()

Pwm\_GetCurrentPowerState, Pwm\_GetTargetPowerState shall be generated and shall be used to manage and get informations on power state

It is assumed that all constraints deriving from ECU and SW architecture are already satisfied by the upper layers (Application, Mode Management in the service layer, IoHwAbstraction components dealing with peripheral control), thus the scope

A check on the operation sequence is executed by the PWM Driver in order to

some longer operations).

supported by the suppliers.

<span id="page-21-0"></span>**7.3.2 Requirements**

transitions.⌋()

power state transition. ⌋()

requested.

of control is limited to the PWM HW peripheral.

APIs when the corresponding configuration parameter

PwmLowPowerStatesSupport is set to TRUE.⌋()

the requested and the target Pwm power states.⌋()

the requested power state of the Pwm module.

23 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**[SWS\_Pwm\_00159]** ⌈The Pwm Driver shall keep track of the call order of the APIs Pwm\_SetPowerState and Pwm\_PreparePowerState. In case the first one is called before the second one is called, a DET entry shall be stored and the action

**[SWS\_Pwm\_00160]** ⌈The Pwm Module shall keep track of the current and of the

target powerstate if the parameter PwmLowPowerStatesSupport is set to TRUE⌋

**[SWS\_Pwm\_00161]** ⌈After the Initiliazation the power state of the module shall be

asynchronous power state transitions, depending on the value of the configuration

PwmPowerStateAsynchTransitionMode is set to FALSE, the preparation process and the setting process shall be considered concluded as soon as the respective APIs

PwmPowerStateAsynchTransitionMode is set to TRUE, the preparation process shall

continue in background after the relative API returns and its completion shall be

<span id="page-22-1"></span>**[SWS\_Pwm\_00058]** ⌈The width of the duty cycle parameter is 16 Bits. ⌋

As an implementation guide, the following source code example is given:

((uint32)AbsolutePeriodTime \* RelativeDutyCycle) >> 15;

<span id="page-22-2"></span>**[SWS\_Pwm\_00059]** ⌈The Pwm module shall comply with the following scaling

0x8000 means 100%. 0x8000 gives the highest resolution while allowing 100%

always FULL POWER if the PwmLowPowerStatesSupport is set to TRUE.⌋()

**[SWS\_Pwm\_00162]** ⌈The Pwm Driver shall support synchronuous and

parameter PwmPowerStateAsynchTransitionMode. ⌋()

**[SWS\_Pwm\_00163]** ⌈In case the configuration parameter

**[SWS\_Pwm\_00164]** ⌈In case the configuration parameter

notified by means of the configured callback.⌋()

<span id="page-22-0"></span>**7.4 Duty Cycle Resolution and scaling**

duty cycle to be represented with a 16 bit value.

shall not be executed.⌋()

().

return. ⌋()

(SRS\_Pwm\_12383)

scheme for the duty cycle: 0x0000 means 0%.

AbsoluteDutyCycle =

⌋(SRS\_Pwm\_12459)

*value*

24 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

<span id="page-23-0"></span>**7.5 Version check**

<span id="page-23-1"></span>**7.6 Error classification**

<span id="page-23-2"></span>**7.6.1 Development Errors**

Usage of unauthorized PWM service on PWM channel

API Pwm\_Init service called while the PWM driver has

API Pwm\_GetVersionInfo is called with a NULL

The requested power state is not supported by the

The requested power state is not reachable from the

API Pwm\_SetPowerState has been called without having called the API Pwm\_PreparePowerState before.

(SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00386)

**[SWS\_Pwm\_00201]**⌈

configured a fixed period

already been initialised

PWM module.

current one

⌋()

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

*Type of error Related error code Error* 

API Pwm\_Init service called with wrong parameter PWM\_E\_INIT\_FAILED 0x10

API service used without module initialization PWM\_E\_UNINIT 0x11

API service used with an invalid channel Identifier PWM\_E\_PARAM\_CHANNEL 0x12

parameter. PWM\_E\_PARAM\_POINTER 0x15

**[SWS\_Pwm\_20002]** ⌈The PWM Driver module shall report the development error "PWM\_E\_UNINIT (0x11)", when API service is used without module initialization. ⌋

**[SWS\_Pwm\_30002]** ⌈The PWM Driver module shall report the development error "PWM\_E\_PARAM\_CHANNEL (0x12)", when API service is used with an invalid

**[SWS\_Pwm\_40002]** ⌈The PWM Driver module shall report the development error "PWM\_E\_PERIOD\_UNCHANGEABLE (0x13)", on usage of unauthorized PWM

channel Identifier. ⌋ (SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00386)

PWM\_E\_PERIOD\_

PWM\_E\_ALREADY\_

PWM\_E\_POWER\_STATE\_

PWM\_E\_TRANSITION\_NOT\_

PWM\_E\_PERIPHERAL\_NOT\_

UNCHANGEABLE 0x13

INITIALIZED 0x14

NOT\_SUPPORTED 0x17

POSSIBLE 0x18

PREPARED 0x19

*value*

25 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

⌈The API shall report the runtime error **PWM\_E\_NOT\_DISENGAGED** in case this API is called when one or more HW channels (where applicable) are in a state

service on PWM channel configured a fixed period. ⌋ (SRS\_BSW\_00337,

**[SWS\_Pwm\_50002]** ⌈The PWM Driver module shall report the development error "PWM\_E\_ALREADY\_INITIALIZED(0x14)", when API Pwm\_Init service is called while

the PWM driver has already been initialized. ⌋ (SRS\_BSW\_00337, SRS\_BSW\_00385,

**PWM\_E\_POWER\_STATE\_NOT\_SUPPORTED** in case this API is called with an unsupported power state or the peripheral does not support low power states at all.⌋

**PWM\_E\_TRANSITION\_NOT\_POSSIBLE** in case the requested power state cannot

**PWM\_E\_PERIPHERAL\_NOT\_PREPARED** in case the HW unit has not been

To get more details concerning error detection, refer to chapter [API parameter](#page-48-0) 

*Type of error Related error code Error* 

PWM\_E\_NOT\_

DISENGAGED 0x16

previously prepared for the target power state by use of the API

SRS\_BSW\_00385, SRS\_BSW\_00386)

⌈The API shall report the development error

⌈The API shall report the development error

⌈The API shall report the development error

be directly reached from the current power state.⌋()

API Pwm\_SetPowerState is called while the PWM module

SRS\_BSW\_00386)

()

**[SWS\_Pwm\_00174]**

**[SWS\_Pwm\_00175]**

**[SWS\_Pwm\_00176]**

<span id="page-24-0"></span>**7.6.2 Runtime Errors**

**[SWS\_Pwm\_00202]**⌈

**[SWS\_Pwm\_00200]**

is still in use.

⌋()

[checking.](#page-48-0)

Pwm\_PreparePowerState(). ⌋()

26 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

different than IDLE (or similar non-operational states) and/or there are still notification

registered for the HW module channels.⌋()

<span id="page-25-0"></span>**7.6.3 Transient Faults**

There are no transient faults.

There are no production errors.

<span id="page-25-2"></span>**7.6.5 Extended Production Errors**

There are no extended production errors.

<span id="page-25-1"></span>**7.6.4 Production Errors**

27 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

<span id="page-26-0"></span>**8 API specification**

This chapter lists all types included from other modules.

*Module Header File Imported Type*

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

This is implementation specific but not all values may be valid within the type. This type shall be chosen in order to have the most efficient

Implementation specific. This type shall be chosen in order to have the most efficient implementation on a specific microcontroller platform.

implementation on a specific microcontroller platform.

<span id="page-26-1"></span>**8.1 Imported types**

**[SWS\_Pwm\_00094]**⌈

<span id="page-26-2"></span>**8.2 Type definitions**

<span id="page-26-3"></span>**8.2.1 Pwm\_ChannelType**

*Name* Pwm\_ChannelType

bit

- -

*Description* Numeric identifier of a PWM channel.

**[SWS\_Pwm\_00106]**⌈

*Kind* Type

*from* uint

*Range* 8..32

*via* Pwm.h

**[SWS\_Pwm\_00107]**⌈

*Kind* Type

*from* uint

*Range* 8..32

*via* Pwm.h

*Derived* 

*Available* 

<span id="page-26-4"></span>**8.2.2 Pwm\_PeriodType**

*Name* Pwm\_PeriodType

bit

- -

*Description* Definition of the period of a PWM channel.

*Derived* 

*Available* 

⌋()

Std

⌋()

28 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

PWM\_HIGH 0x00 The PWM channel is in high state.

PWM\_LOW 0x01 The PWM channel is in low state.

EDGE 0x00 Notification will be called when a rising edge occurs on the

EDGE 0x01 Notification will be called when a falling edge occurs on the PWM output signal.

EDGES 0x02 Notification will be called when either a rising edge or

PERIOD 0x00 The PWM channel has a variable period. The duty

PERIOD 0x01 The PWM channel has a fixed period. Only the duty cycle can be changed.

cycle and the period can be changed.

falling edge occur on the PWM output signal.

PWM output signal.

⌋()

*Range*

*Range*

*Available* 

*Range*

⌋()

*via* Pwm.h

**[SWS\_Pwm\_00110]**⌈

*Kind* Enumeration

<span id="page-27-2"></span>**8.2.5 Pwm\_ChannelClassType**

*Name* Pwm\_ChannelClassType

PWM\_VARIABLE\_

PWM\_FIXED\_

⌋()

<span id="page-27-0"></span>**8.2.3 Pwm\_OutputStateType**

*Kind* Enumeration

*Available via* Pwm.h

**[SWS\_Pwm\_00109]**⌈

*Kind* Enumeration

<span id="page-27-1"></span>**8.2.4 Pwm\_EdgeNotificationType**

*Name* Pwm\_EdgeNotificationType

PWM\_RISING\_

PWM\_FALLING\_

*Description* Definition of the type of edge notification of a PWM channel.

PWM\_BOTH\_

*Name* Pwm\_OutputStateType

*Description* Output state of a PWM channel.

**[SWS\_Pwm\_00108]**⌈

The PWM channel has a fixed shifted period. Impossible to change it ( only if supported by

hardware)

*Comment* The contents of the initialization data structure are hardware specific.

*Description* This is the type of data structure containing the initialization data for the PWM driver.

ACCEPTED 0x00 Power state change executed.

PWM\_NOT\_INIT 0x01 PWM Module not initialized.

ERROR 0x02 Wrong API call sequence.

PWM\_HW\_FAILURE 0x03 The HW module has a failure which prevents it to

STATE\_NOT\_SUPP 0x04 PWM Module does not support the requested power

enter the required power state.

the HW peripheral is still busy.

PWM Module cannot transition directly from the current power state to the requested power state or

29 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

state.

PWM\_FIXED\_

*Available* 

*Elements*

⌋()

*Range*

⌋()

*via* Pwm.h

**[SWS\_Pwm\_00111]**⌈

*Kind* Structure

*Available via* Pwm.h

**[SWS\_Pwm\_00165]**⌈

*Kind* Enumeration

<span id="page-28-0"></span>**8.2.6 Pwm\_ConfigType**

*Name* Pwm\_ConfigType

*Description* Defines the class of a PWM channel

PERIOD\_SHIFTED 0x02

Hardware dependent structure.

*Type* --

<span id="page-28-1"></span>**8.2.7 Pwm\_PowerStateRequestResultType**

*Name* Pwm\_PowerStateRequestResultType

PWM\_SERVICE\_

PWM\_SEQUENCE\_

PWM\_POWER\_

PWM\_TRANS\_NOT\_ POSSIBLE 0x05

*Description* Result of the requests related to power state transitions.

30 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

const Pwm\_ConfigType\* ConfigPtr

void Pwm\_Init (

)

1..255 -- power modes with decreasing power consumptions.

*Available* 

*Range*

⌋()

*via* Pwm.h

**[SWS\_Pwm\_00197]**⌈

*Available via* Pwm.h

Mandatory parameters:

Channel class:

 Assigned HW channel Default value for period Default value for duty cycle

 Polarity ( high or low ) Idle state high or low

Channel phase shift

<span id="page-29-1"></span>**8.3 Function definitions**

<span id="page-29-2"></span>**8.3.1 Pwm\_Init**

*Syntax*

**[SWS\_Pwm\_00095]**⌈

- Fixed period

- Variable period

*Service Name* Pwm\_Init

*Service ID [hex]* 0x00

*Sync/Async* Synchronous

Optional parameters (if supported by hardware):

Microcontroller specific channel properties

Reference channel for phase shift

<span id="page-29-0"></span>**8.2.8 Pwm\_PowerStateType**

*Kind* Enumeration

*Name* Pwm\_PowerStateType

⌋(SRS\_Pwm\_12293, SRS\_Pwm\_12378)

PWM\_FULL\_POWER 0x00 Full Power

- Fixed period, shifted (if supported by hardware)

*Description* Power state currently active or set as target power state.

31 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

*Reentrancy* Non Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Pwm.h

⌋()

*Parameters (in)* ConfigPtr Pointer to configuration set

**[SWS\_Pwm\_00007]** ⌈The function Pwm\_Init shall initialize all internals variables and the used PWM structure of the microcontroller according to the parameters specified

**[SWS\_Pwm\_00062]** ⌈The function Pwm\_Init shall only initialize the configured

resources and shall not touch resources that are not configured in the configuration

**[SWS\_Pwm\_10009]** ⌈The function Pwm\_Init shall start all PWM channels with the

**[SWS\_Pwm\_00052]** ⌈The function Pwm\_Init shall disable all notifications. ⌋

The reason is that the users of these notifications may not be ready. They can call

**[SWS\_Pwm\_00116]** ⌈The Pwm module's environment shall not call any function of

**[SWS\_Pwm\_00118]** ⌈If development error detection is enabled, calling the routine Pwm\_Init while the PWM driver and hardware are already initialized will cause a

**[SWS\_Pwm\_00093]** ⌈The users of the Pwm module shall not call the function

 **[SWS\_Pwm\_20009]** ⌈0% or 100% : Then the PWM output signal shall be in the state according to the configured polarity parameter⌋ (SRS\_SPAL\_12057) **[SWS\_Pwm\_30009]** ⌈>0% and <100%: Then the PWM output signal shall be modulated according to parameters period, duty cycle and configured polarity.

*Description* Service for PWM initialization.

in ConfigPtr.⌋( SRS\_BSW\_00101, SRS\_SPAL\_12057)

file. ⌋ (SRS\_SPAL\_12057, SRS\_SPAL\_12125)

If the duty cycle parameter equals:

⌋ (SRS\_SPAL\_12057)

(SRS\_SPAL\_12057)

configured default values. ⌋ (SRS\_SPAL\_12057)

Pwm\_EnableNotification to start notifications.

the Pwm module before having called Pwm\_Init. .⌋ ()

Pwm\_Init during a running operation. ⌋ ()

32 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**[SWS\_Pwm\_00010]** ⌈The function Pwm\_DeInit shall de-initialize the PWM module. ⌋

**[SWS\_Pwm\_00011]** ⌈The function Pwm\_DeInit shall set the state of the PWM output

**[SWS\_Pwm\_00012]** ⌈The function Pwm\_DeInit shall disable PWM interrupts and

**[SWS\_Pwm\_10080]** ⌈The function Pwm\_DeInit shall be pre compile time

configurable On/Off by the configuration parameter: PwmDeInitApi. ⌋

development error PWM\_E\_ALREADY\_INITIALIZED. The desired functionality shall

Pwm\_Init() function requires a de-initialization before by executing a Pwm\_DeInit().⌋

void Pwm\_DeInit (

void

)

*Description* Service for PWM De-Initialization.

**[SWS\_Pwm\_00121]** ⌈A re-initialization of the Pwm driver by executing the

Regarding error detection, the requirement SWS\_Pwm\_10051 and

SWS\_Pwm\_20051 are applicable to the function Pwm\_Init.

*Service Name* Pwm\_DeInit

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x01

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Pwm.h

signals to the idle state. ⌋ (SRS\_SPAL\_12163)

(SRS\_BSW\_00336, SRS\_SPAL\_12163, SRS\_Pwm\_12381)

PWM signal edge notifications. ⌋ (SRS\_SPAL\_12163)

be left without any action. ⌋ ()

<span id="page-31-0"></span>**8.3.2 Pwm\_DeInit**

**[SWS\_Pwm\_00096]**⌈

*Syntax*

⌋()

(SRS\_BSW\_00171)

()

33 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**[SWS\_Pwm\_00013]** ⌈The function Pwm\_SetDutyCycle shall set the duty cycle of the

PWM\_LOW, with regard to both the configured polarity parameter and the requested

Thus for 0% requested Duty Cycle the output will be the inverse of the configured

**[SWS\_Pwm\_00014]** ⌈When the requested duty cycle is either 0% or 100%, the

Pwm\_SetDutyCycle shall set the PWM output state to either PWM\_HIGH or

polarity parameter, and for 100% Duty Cycle the output will be equal to the

**[SWS\_Pwm\_20080]** ⌈The function Pwm\_DeInit shall be configurable On/Off by the

Regarding error detection, the requirements [SWS\\_Pwm\\_00117,](#page-49-0) SWS\_Pwm\_10051,

void Pwm\_SetDutyCycle (

uint16 DutyCycle

Pwm\_ChannelType ChannelNumber,

ChannelNumber Numeric identifier of the PWM

DutyCycle Min=0x0000 Max=0x8000

configuration parameter PwmDeInitApi {PWM\_DE\_INIT\_API}.

(SRS\_BSW\_00171)

<span id="page-32-0"></span>**8.3.3 Pwm\_SetDutyCycle**

*Service ID [hex]* 0x02

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Pwm.h

PWM channel. ⌋ (SRS\_Pwm\_12295)

configured polarity parameter. ⌋ ()

*Sync/Async* Asynchronous

*Service Name* Pwm\_SetDutyCycle

)

*Reentrancy* Reentrant for different channel numbers

*Description* Service sets the duty cycle of the PWM channel.

**[SWS\_Pwm\_91000]**⌈

*Syntax*

*Parameters (in)*

⌋()

function

duty cycle.

and SWS\_Pwm\_20051 are applicable to the function Pwm\_DeInit. ⌋

34 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

ChannelNumber Numeric identifier of the PWM

Period Period of the PWM signal

DutyCycle Min=0x0000 Max=0x8000

**[SWS\_Pwm\_00016]** ⌈The function Pwm\_SetDutyCycle shall modulate the PWM output signal according to parameters period, duty cycle and configured polarity,

**[SWS\_Pwm\_00017]** ⌈The function Pwm\_SetDutyCycle shall update the duty cycle always at the end of the period if supported by the implementation and configured

**[SWS\_Pwm\_00018]** ⌈The driver shall forbid the spike on the PWM output signal. ⌋ ()

Regarding error detection, the requirements [SWS\\_Pwm\\_00117,](#page-49-0) [SWS\\_Pwm\\_00047,](#page-49-1)

**[SWS\_Pwm\_10082]** ⌈The function Pwm\_SetDutyCycle shall be pre compile time

**[SWS\_Pwm\_20082]** ⌈The function Pwm\_SetDutyCycle shall be configurable On/Off

void Pwm\_SetPeriodAndDuty (

Pwm\_PeriodType Period,

uint16 DutyCycle

Pwm\_ChannelType ChannelNumber,

when the duty cycle > 0 % and < 100%.⌋ ()

Pwm\_SetDutyCycle.

(SRS\_BSW\_00171)

**[SWS\_Pwm\_91001]**⌈

*Syntax*

*Parameters (in)*

with PwmDutycycleUpdatedEndperiod. ⌋ (SRS\_Pwm\_12382)

Regarding format definition of duty cycle parameter, the requirement [SWS\\_Pwm\\_00058](#page-22-1) is applicable to the function Pwm\_SetDutyCycle.

Regarding scaling definition of duty cycle parameter, the requirement [SWS\\_Pwm\\_00059](#page-22-2) is applicable to the function Pwm\_SetDutyCycle.

SWS\_Pwm\_10051 and SWS\_Pwm\_20051 are applicable to the function

configurable On/Off by the configuration parameter: PwmSetDutyCycle. .⌋

by the configuration parameter: PwmSetDutyCycle {PWM\_SET\_DUTY\_CYCLE\_API}.⌋ (SRS\_BSW\_00171)

*Service Name* Pwm\_SetPeriodAndDuty

)

*Reentrancy* Reentrant for different channel numbers

<span id="page-33-0"></span>**8.3.4 Pwm\_SetPeriodAndDuty**

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Sync/Async* Asynchronous

35 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

*Parameters (out)* None

*Return value* None

*Available via* Pwm.h

the duty cycle of a PWM channel. ⌋ (SRS\_Pwm\_12297)

configured with PwmPeriodUpdatedEndperiod. ⌋ ()

repress any spikes on the PWM output signal. ⌋ ()

function Pwm\_SetPeriodAndDuty.

<span id="page-34-0"></span>**8.3.5 Pwm\_SetOutputToIdle**

*Service Name* Pwm\_SetOutputToIdle

**[SWS\_Pwm\_91002]**⌈

(SRS\_Pwm\_12389)

(SRS\_BSW\_00171)

know the scaling and format definition of duty cycle parameter

period only for the PWM channel declared as variable period type. ⌋

On/Off by the configuration parameter: PwmSetPeriodAndDuty {PWM\_SET\_PERIOD\_AND\_DUTY\_API}.⌋ (SRS\_BSW\_00171)

⌋()

*Description* Service sets the period and the duty cycle of a PWM channel

**[SWS\_Pwm\_00019]** ⌈The function Pwm\_SetPeriodAndDuty shall set the period and

**[SWS\_Pwm\_00076]** ⌈The function Pwm\_SetPeriodAndDuty shall update the period

always at the end of the current period if supported by the implementation and

**[SWS\_Pwm\_00020]** ⌈When updating the PWM period and duty, the driver shall

The PWM duty cycle parameter is necessary to maintain the consistency between frequency and duty cycle. Refer to [SWS\\_Pwm\\_00058](#page-22-1) and [SWS\\_Pwm\\_00059](#page-22-2) to

Regarding error detection, the requirements [SWS\\_Pwm\\_00117,](#page-49-0) [SWS\\_Pwm\\_00045,](#page-49-2) [SWS\\_Pwm\\_00047,](#page-49-1) SWS\_Pwm\_10051 and SWS\_Pwm\_20051 are applicable to the

**[SWS\_Pwm\_00041]** ⌈The function Pwm\_SetPeriodAndDuty shall allow changing the

**[SWS\_Pwm\_10083]** ⌈The function Pwm\_SetPeriodAndDuty shall be pre compile time configurable On/Off by the configuration parameter: PwmSetPeriodAndDuty. ⌋

**[SWS\_Pwm\_20083]** ⌈The function Pwm\_SetPeriodAndDuty shall be configurable

**[SWS\_Pwm\_00150]** ⌈If the period is set to zero the setting of the duty-cycle is not

relevant. In this case the output shall be zero (zero percent duty-cycle). ⌋ ()

36 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

period type channels shall be reactivated using only the API Pwm\_SetDutyCycle() to

void Pwm\_SetOutputToIdle (

*Parameters (in)* ChannelNumber Numeric identifier of the PWM

*Description* Service sets the PWM output to the configured Idle state.

SWS\_Pwm\_10051 and SWS\_Pwm\_20051 are applicable to the function

configurable On/Off by the configuration parameter: PwmSetOutputToIdle. ⌋

**[SWS\_Pwm\_20084]** ⌈The function Pwm\_SetOutputToIdle shall be configurable

**[SWS\_Pwm\_10086]** ⌈After the call of the function Pwm\_SetOutputToIdle, variable period type channels shall be reactivated using the Api Pwm\_SetPeriodAndDuty( ) to

**[SWS\_Pwm\_20086]** ⌈After the call of the function Pwm\_SetOutputToIdle, channels shall be reactivated using the Api Pwm\_SetDutyCycle( ) to activate the PWM channel

**[SWS\_Pwm\_00119]** ⌈After the call of the function Pwm\_SetOutputToIdle, fixed

**[SWS\_Pwm\_00021]** ⌈The function Pwm\_SetOutputToIdle shall set immediately the

Regarding error detection, the requirements [SWS\\_Pwm\\_00117,](#page-49-0) [SWS\\_Pwm\\_00047,](#page-49-1)

**[SWS\_Pwm\_10084]** ⌈The function Pwm\_SetOutputToIdle shall be pre compile time

)

*Reentrancy* Reentrant for different channel numbers

PWM output to the configured Idle state. ⌋ (SRS\_Pwm\_12358)

On/Off by the configuration parameter: PwmSetOutputToIdle {PWM\_SET\_OUTPUT\_TO\_IDLE\_API}.⌋ (SRS\_BSW\_00171)

activate the PWM channel with the new passed period. ⌋ ()

activate the PWM channel with the old period. ⌋()

*Service ID [hex]* 0x04

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Pwm.h

Pwm\_SetOutputToIdle.

(SRS\_BSW\_00171)

with the old period.⌋()

*Sync/Async* Asynchronous

Pwm\_ChannelType ChannelNumber

*Syntax*

⌋()

PWM\_LOW The PWM output state is low

37 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

<span id="page-36-0"></span>**8.3.6 Pwm\_GetOutputState**

*Service ID [hex]* 0x05

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Pwm.h

Pwm\_GetOutputState. ⌋ (SRS\_Pwm\_12385)

(SRS\_BSW\_00171)

*Sync/Async* Synchronous

*Service Name* Pwm\_GetOutputState

)

*Reentrancy* Reentrant for different channel numbers

Pwm\_OutputStateType Pwm\_GetOutputState (

Pwm\_ChannelType ChannelNumber

*Return value* Pwm\_OutputStateType PWM\_HIGH The PWM output state is high

**[SWS\_Pwm\_00022]** ⌈The function Pwm\_GetOutputState shall read the internal state

Value to read PWM Port pin

Microcontroller

Regarding error detection, the requirements [SWS\\_Pwm\\_00117,](#page-49-0) [SWS\\_Pwm\\_00047,](#page-49-1)

**[SWS\_Pwm\_10085]** ⌈The function Pwm\_GetOutputState shall be pre compile time

configurable On/Off using the configuration parameter: PwmGetOutputState. ⌋

SWS\_Pwm\_10051 and SWS\_Pwm\_20051 are applicable to the function

PWM Unit Port Logic

*Parameters (in)* ChannelNumber Numeric identifier of the PWM

*Description* Service to read the internal state of the PWM output signal.

of the PWM output signal and return it as defined in the diagram below

**[SWS\_Pwm\_00100]**⌈

*Syntax*

⌋()

38 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**[SWS\_Pwm\_00023]** ⌈The function Pwm\_DisableNotification shall disable the PWM

**[SWS\_Pwm\_10112]** ⌈The function Pwm\_DisableNotification shall be pre compile

**[SWS\_Pwm\_20112]** ⌈The function Pwm\_DisableNotification shall be configurable

**[SWS\_Pwm\_20085]** ⌈The function Pwm\_GetOutputState shall be configurable

Due to real time constraint and setting of the PWM channel (project dependant), the output state can be modified just after the call of the service Pwm\_GetOutputState. ⌋

**[SWS\_Pwm\_30051]** ⌈If Pwm\_GetOutputState is called before module initialization,

void Pwm\_DisableNotification ( Pwm\_ChannelType ChannelNumber

or with an invalid channel, it shall return PWM\_LOW.⌋ (SRS\_BSW\_00323,

On/Off by the configuration parameter: PwmGetOutputState

{PWM\_GET\_OUTPUT\_STATE\_API}.

<span id="page-37-0"></span>**8.3.7 Pwm\_DisableNotification**

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Pwm.h

PwmNotificationSupported. ⌋ ()

{PWM\_NOTIFICATION\_SUPPORTED}.

*Sync/Async* Asynchronous

*Service Name* Pwm\_DisableNotification

)

*Reentrancy* Reentrant for different channel numbers

signal edge notification. ⌋ (SRS\_Pwm\_12378, SRS\_Pwm\_12299)

time configurable On/Off using the configuration parameter:

On/Off by the configuration parameter: PwmNotificationSupported

*Parameters (in)* ChannelNumber Numeric identifier of the PWM

*Description* Service to disable the PWM signal edge notification.

(SRS\_BSW\_00171)

SRS\_BSW\_00386)

*Syntax*

⌋()

**[SWS\_Pwm\_91003]**⌈

39 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

Regarding error detection, the requirements [SWS\\_Pwm\\_00117,](#page-49-0) [SWS\\_Pwm\\_00047,](#page-49-1)

Pwm\_EdgeNotificationType Notification

Number Numeric identifier of the PWM

Notification Type of notification PWM\_RISING\_EDGE or PWM\_FALLING\_

EDGE or PWM\_BOTH\_EDGES

*Description* Service to enable the PWM signal edge notification according to notification

**[SWS\_Pwm\_00024]** ⌈The function Pwm\_EnableNotification shall enable the PWM

**[SWS\_Pwm\_00081]** ⌈The function Pwm\_EnableNotification shall cancel pending

**[SWS\_Pwm\_10113]** ⌈The function Pwm\_EnableNotification shall be pre compile

time configurable On/Off using the configuration parameter:

signal edge notification according to notification parameter. ⌋ (SRS\_Pwm\_12378,

SWS\_Pwm\_10051 and SWS\_Pwm\_20051 are applicable to the function

void Pwm\_EnableNotification ( Pwm\_ChannelType ChannelNumber,

Pwm\_DisableNotification. ⌋ ()

**[SWS\_Pwm\_91004]**⌈

*Service ID [hex]* 0x07

*Parameters (in)*

*Parameters* 

*Parameters* 

SRS\_Pwm\_12299)

interrupts. ⌋ ()

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* Pwm.h

PwmNotificationSupported. ⌋ ()

*Syntax*

<span id="page-38-0"></span>**8.3.8 Pwm\_EnableNotification**

*Service Name* Pwm\_EnableNotification

)

*Reentrancy* Reentrant for different channel numbers

Channel

parameter.

*Sync/Async* Asynchronous

40 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

⌈The API configures the HW in order to enter the given Power State. All preliminary

actions to enable this transition (e.g. setting all channels in IDLE status, deregistering of all notifications and so on) must already have been taken by the

**[SWS\_Pwm\_20113]** ⌈The function Pwm\_EnableNotification shall be configurable

Regarding error detection, the requirements [SWS\\_Pwm\\_00117,](#page-49-0) [SWS\\_Pwm\\_00047,](#page-49-1)

On/Off by the configuration parameter: PwmNotificationSupported

SWS\_Pwm\_10051 and SWS\_Pwm\_20051 are applicable to the function

Std\_ReturnType Pwm\_SetPowerState (

change executed.

enter the required power state.

E\_OK: Power Mode changed E\_NOT\_OK: request rejected

*Description* This API configures the Pwm module so that it enters the already prepared power state, chosen between a predefined set of configured ones.

Pwm\_PowerStateRequestResultType\* Result

If the API returns E\_OK: PWM\_SERVICE\_ACCEPTED:Power state

If the API returns E\_NOT\_OK: PWM\_NOT\_INIT: PWM Module not initialized. PWM\_SEQUENCE\_ERROR: wrong API call sequence. PWM\_HW\_FAILURE: the HW module has a failure which prevents it to

{PWM\_NOTIFICATION\_SUPPORTED}.

Pwm\_EnableNotification. ⌋ ()

<span id="page-39-0"></span>**8.3.9 Pwm\_SetPowerState**

*Name* Pwm\_SetPowerState

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**[SWS\_Pwm\_00166]**⌈

*[hex]* 0x09

*(in)* None

*(inout)* None

*(out)* Result

*Available via* Pwm.h

**[SWS\_Pwm\_00167]**

Std\_- Return-Type

responsible SWCs (e.g. IoHwAbs).

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

⌋()

41 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**PWM\_E\_POWER\_STATE\_NOT\_SUPPORTED** in case this API is called with an unsupported power state or the peripheral does not support low power states at all.

The API shall not execute preliminary, implicit power state changes (i.e. if a

power state change shall be executed and the request shall be rejected)⌋()

and the API returns immediately with an E\_OK result.⌋()

during the init phase and during a power state change.⌋()

In case development error reporting is activated:

called before having initialized the HW unit.⌋()

registered for the HW module channels.⌋()

⌈The API shall report the development error

parameters contained in the same containers used by Pwm\_Init.

strictly related to the power state transition shall not take place.⌋()

**[SWS\_Pwm\_00168]**

**[SWS\_Pwm\_00169]**

**[SWS\_Pwm\_00170]**

**[SWS\_Pwm\_00171]**

**[SWS\_Pwm\_00172]**

**[SWS\_Pwm\_00173]**

**[SWS\_Pwm\_00194]**

⌋()

requested power state is not reachable starting from the current one, no intermediate

⌈In case the target power state is the same as the current one, no action is executed

⌈In case the normal Power State is requested, the API shall refer to the necessary

No separate container or hard coded data shall be used for the normal (i.e. full) power mode, in order to avoid misalignments between initialization parameters used

⌈For the other power states, only power state transition specific reconfigurations shall

⌈The API shall refer to the configuration container related to the required Power State

in order to derive some specific features of the state (e.g support of Power States).⌋()

⌈The API shall report the development error **PWM\_E\_UNINIT** in case this API is

⌈The API shall report the runtime error **PWM\_E\_NOT\_DISENGAGED** in case this API is called when one or more HW channels (where applicable) are in a state

different than IDLE (or similar non-operational states) and/or there are still notification

be executed in the context of this API (i.e. the API cannot be used to apply a completely new configuration to the Pwm module). Any other re-configuration not

42 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**[SWS\_Pwm\_00195]**

**[SWS\_Pwm\_00196]**

**[SWS\_Pwm\_00177]**⌈

*Service ID [hex]* 0x0a

*Parameters (in)* None

*(inout)* None

*Return value* Std\_Return-

*Available via* Pwm.h

**[SWS\_Pwm\_00178]**

*Parameters* 

*Parameters* 

*(out)*

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

Pwm\_PreparePowerState(). ⌋()

<span id="page-41-0"></span>**8.3.10 Pwm\_GetCurrentPowerState**

)

⌈The API shall report the development error

⌈The API shall report the development error

*Service Name* Pwm\_GetCurrentPowerState

CurrentPower

State

Result

Type

⌈The API returns the power state of the HW unit.

be directly reached from the current power state.⌋()

**PWM\_E\_TRANSITION\_NOT\_POSSIBLE** in case the requested power state cannot

**PWM\_E\_PERIPHERAL\_NOT\_PREPARED** in case the HW unit has not been

Std\_ReturnType Pwm\_GetCurrentPowerState ( Pwm\_PowerStateType\* CurrentPowerState, Pwm\_PowerStateRequestResultType\* Result

parameter

not initialized.

*Description* This API returns the current power state of the PWM HW unit.

power mode was returned.

E\_OK: Mode could be read E\_NOT\_OK: Service is rejected

The current power mode of the PWM HW Unit is returned in this

If the API returns E\_OK: PWM\_SERVICE\_ACCEPTED: Current

If the API returns E\_NOT\_OK: PWM\_NOT\_INIT: PWM Module

previously prepared for the target power state by use of the API

43 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

⌈The API returns the requested power state of the HW unit. This shall coincide with

In case development error reporting is activated:⌋()

called before having initialized the HW unit.⌋()

*Service Name* Pwm\_GetTargetPowerState

TargetPower

State

Result

Type

the current power state if no transition is ongoing.

<span id="page-42-0"></span>**8.3.11 Pwm\_GetTargetPowerState**

)

⌈The API shall report the development error **PWM\_E\_UNINIT** in case this API is

Std\_ReturnType Pwm\_GetTargetPowerState ( Pwm\_PowerStateType\* TargetPowerState, Pwm\_PowerStateRequestResultType\* Result

parameter

not initialized.

*Description* This API returns the Target power state of the PWM HW unit.

The API is considered to always succeed except in case of HW failures.

power mode was returned.

E\_OK: Mode could be read E\_NOT\_OK: Service is rejected

The Target power mode of the PWM HW Unit is returned in this

If the API returns E\_OK: PWM\_SERVICE\_ACCEPTED:Target

If the API returns E\_NOT\_OK: PWM\_NOT\_INIT: PWM Module

**[SWS\_Pwm\_00179]**

**[SWS\_Pwm\_00180]**⌈

*Service ID [hex]* 0x0b

*Parameters (in)* None

*(inout)* None

*Return value* Std\_Return-

*Available via* Pwm.h

**[SWS\_Pwm\_00181]**

*Parameters* 

*Parameters* 

*(out)*

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

44 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

⌈This API initiates all actions needed to enable a HW module to enter the target

In case development error reporting is activated:⌋()

called before having initialized the HW unit.⌋()

<span id="page-43-0"></span>**8.3.12 Pwm\_PreparePowerState**

*Name* Pwm\_PreparePowerState

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Power

Std\_- Return-Type

requested power state.

⌈The API shall report the development error **PWM\_E\_UNINIT** in case this API is

Std\_ReturnType Pwm\_PreparePowerState ( Pwm\_PowerStateType PowerState,

Pwm\_PowerStateRequestResultType\* Result

State The target power state intended to be attained

power state preparation was started.

E\_OK: Preparation process started E\_NOT\_OK: Service is rejected

*Description* This API starts the needed process to allow the PWM HW module to enter the

peripheral is still busy.

If the API returns E\_OK: PWM\_SERVICE\_ACCEPTED: PWM Module

If the API returns E\_NOT\_OK: PWM\_NOT\_INIT: PWM Module not initialized. PWM\_SEQUENCE\_ERROR: wrong API call sequence (Current Power State = Target Power State). PWM\_POWER\_STATE\_ NOT\_SUPP: PWM Module does not support the requested power state. PWM\_TRANS\_NOT\_POSSIBLE: PWM Module cannot transition directly from the current power state to the requested power state or the HW

**[SWS\_Pwm\_00182]**

**[SWS\_Pwm\_00183]**⌈

**[**

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

⌋()

*(inout)* None

*(out)* Result

*Available via* Pwm.h

**[SWS\_Pwm\_00184]**

power state.

*(in)*

*[hex]* 0x0c

45 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

Std\_VersionInfoType\* versioninfo

The possibility to operate the periphery depends on the power state and the HW features. These properties should be known to the integrator and the decision

⌈In case the target power state is the same as the current one, no action is executed

⌈The API shall report the development error **PWM\_E\_UNINIT** in case this API is

**PWM\_E\_POWER\_STATE\_NOT\_SUPPORTED** in case this API is called with an unsupported power state is requested or the peripheral does not support low power

**PWM\_E\_TRANSITION\_NOT\_POSSIBLE** in case the requested power state cannot

All asynchronous operation needed to reach the target power state can be executed

in background in the context of Pwm\_Main\_PowerTransitionManager.⌋()

void Pwm\_GetVersionInfo (

whether to use the periphery or not is in his responsibility.⌋()

The responsibility of the preconditions is left to the environment.

and the API returns immediately with an E\_OK result.

In case development error reporting is activated.⌋()

called before having initialized the HW unit.⌋()

⌈The API shall report the development error

⌈The API shall report the development error

be directly reached from the current power state.

**[SWS\_Pwm\_00185]**

**[SWS\_Pwm\_00186]**

**[SWS\_Pwm\_00187]**

**[SWS\_Pwm\_00188]**

<span id="page-44-0"></span>**8.3.13 Pwm\_GetVersionInfo**

*Service Name* Pwm\_GetVersionInfo

)

**[SWS\_Pwm\_00103]**⌈

*Service ID [hex]* 0x08

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

states at all.⌋()

46 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

This API is cyclically called and supervises the power state transitions, checking for the readiness of the module and issuing the callbacks IoHwAb\_Pwm\_NotifyReady

ForPowerState<Mode> (see PwmPowerStateReadyCbkRef configuration

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

Since the PWM Driver is a module on the lowest architectural layer it doesn't provide

All services offered by the PWM Driver are of synchronous nature, with the exception

In case the synchronous power transition management is configured, no scheduled

*Description* Service returns the version information of this module.

of the asynchronous power transition management, if so configured.

void Pwm\_Main\_PowerTransitionManager (

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* Pwm.h

<span id="page-45-0"></span>**8.4 Callback notifications**

<span id="page-45-1"></span>**8.5 Scheduled functions**

API is generated.

*Service* 

*Syntax*

*Service ID* 

*Description*

⌋()

*[hex]* 0x0d

**[SWS\_Pwm\_00190]**

**[SWS\_Pwm\_00189]**⌈

any call-back functions for lower layer modules.

<span id="page-45-2"></span>**8.5.1 Pwm\_Main\_PowerTransitionManager**

*Name* Pwm\_Main\_PowerTransitionManager

void

parameter).

)

*Available via* SchM\_Pwm.h

⌋()

47 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

This chapter defines all interfaces which are required to fulfill an optional functionality

⌈This API executes any non-immediate action needed to finalize a power state

⌈The rate of scheduling shall be defined by Pwm MainSchedulePeriod and shall be

variable, as the function only needs to be called if a transition has been requested.⌋()

⌈This API shall also issue callback notifications to the eventually registered users

⌈In case the PWM module is not initialized, this function shall simply return without any further elaboration. This is needed to avoid to elaborate uninitialized variables. No development error shall be entered, because this condition can easily be verified

during the startup phase (tasks started before the initialization is complete).

Although the transition state monitoring functionality is mandatory, the

In this chapter all interfaces required from other modules are listed.

registers and therefore doesn't need any lower interfaces.

Rationale: during the startup phase it can happen that the OS already schedules tasks, which call main functions, while some modules are not initialised yet. This is no real error condition, although need handling, i.e. returning without execution.

implementation of this API is optional, meaning that if the HW allows for other ways

This chapter defines all interfaces which are required to fulfill the core functionality of

As this module is part of the MCAL layer, it access directly to the microcontroller

to deliver notification and watch the transition state the implementation of this

(IoHwAbs) as configured, only in case the asynch mode is chosen.⌋()

transition requested by Pwm\_PreparePowerState().⌋()

**[SWS\_Pwm\_00191]**

**[SWS\_Pwm\_00192]**

**[SWS\_Pwm\_00193]**

function can be skipped.⌋()

<span id="page-46-0"></span>**8.6 Expected Interfaces**

<span id="page-46-1"></span>**8.6.1 Mandatory Interfaces**

<span id="page-46-2"></span>**8.6.2 Optional Interfaces**

the module.

of the module.

**[SWS\_Pwm\_00104]**⌈

48 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

*Description* The Pwm module shall call the function Pwm\_Notification\_<#Channel> accordingly to the last call of Pwm\_EnableNotification for channel <#Channel>.

Pwm\_Notification\_<#Channel> accordingly to the last call of Pwm\_EnableNotification

**[SWS\_Pwm\_00026]** ⌈The Pwm module shall reset the interrupt flag associated to

and Pwm\_DisableNotification for channel <#Channel>.⌋ (SRS\_SPAL\_00157)

**[SWS\_Pwm\_10115]** ⌈The Pwm module shall provide the functionality of

*API Function Header File Description*

interfaces are not fixed because they are configurable.

*Service Name* Pwm\_Notification\_<#Channel>

void

*Reentrancy* PWM user implementation dependant

**[SWS\_Pwm\_00025]** ⌈The Pwm module shall call the function

the notification Pwm\_Notification\_<#Channel>⌋ (SRS\_SPAL\_12129)

Pwm\_EnableNotification only when the configuration parameter

)

*Sync/Async* Synchronous

<span id="page-47-0"></span>**8.6.3 Configurable interfaces**

**[SWS\_Pwm\_00105]**⌈

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* Pwm\_Externals.h

PwmNotificationSupported is ON. ⌋ ()

⌋()

Det\_ReportError Det.h Service to report development errors.

void Pwm\_Notification\_<#Channel> (

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The names of these kinds of

49 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**[SWS\_Pwm\_20051]** ⌈If development error detection for the Pwm module is enabled, and a development error occurs, then the corresponding PWM function shall skip the

**[SWS\_Pwm\_10051]** ⌈If development error detection for the Pwm module is enabled, and a development error occurs, then the corresponding PWM function shall report

**[SWS\_Pwm\_20115]** ⌈The Pwm module shall provide the functionality of

**[SWS\_Pwm\_30115]** ⌈The Pwm module shall reset the interrupt flag associated to the notification only when the configuration parameter PwmNotificationSupported is

void IoHwAb\_Pwm\_NotifyReadyForPowerState<#Mode> (

*Description* The API shall be invoked by the PWM Driver when the requested power state

⌈In case the PWM Driver is configured to support power state management with asynchronous transitions, this API shall be called to signal completion of the power

This is a callback, this API is to be implemented in the IoHwAbs component.⌋()

the error to the Default Error Tracer. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00386)

preparation for mode <#Mode> is completed.

Pwm\_DisableNotification only when the configuration parameter

*Service Name* IoHwAb\_Pwm\_NotifyReadyForPowerState<#Mode>

PwmNotificationSupported is ON. ⌋ ()

void

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Parameters (in)* None

*(inout)* None

*(out)* None

*Return value* None

**[SWS\_Pwm\_00199]**

*Available via* IoHwAb\_Pwm.h

<span id="page-48-0"></span>**8.7 API parameter checking**

transition preparation phase to the IoHwAbs module.

*Parameters* 

*Parameters* 

⌋()

ON. ⌋ ()

*Syntax*

**[SWS\_Pwm\_91005]**⌈

50 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

desired functionality in order to avoid any corruptions of data or hardware registers

<span id="page-49-0"></span>**[SWS\_Pwm\_00117]** ⌈If development error detection for the Pwm module is enabled:

channel is of the channel class type PWM\_VARIABLE\_PERIOD. If this is not the case

<span id="page-49-1"></span>**[SWS\_Pwm\_00047]** ⌈If development error detection for the Pwm module is enabled:

development error PWM\_E\_PARAM\_CHANNEL if the parameter ChannelNumber is

if any function (except Pwm\_Init) is called before Pwm\_Init has been called, the called function shall raise development error PWM\_E\_UNINIT. ⌋ (SRS\_BSW\_00406,

<span id="page-49-2"></span>**[SWS\_Pwm\_00045]** ⌈If development error detection for the Pwm module is enabled: The API Pwm\_SetPeriodAndDuty() shall check if the given PWM

the development error PWM\_E\_PERIOD\_UNCHANGEABLE shall be called. ⌋

the PWM functions shall check the parameter ChannelNumber and raise

SRS\_BSW\_00323, SRS\_BSW\_00386)

(SRS\_BSW\_00323, SRS\_BSW\_00386)

invalid. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00386)

leaving the function without any actions. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00386)

«module» Pwm

> «module» Pwm

51 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**Figure 3: Pwm de-initialization**

The PWM output channels are in the state defined by configuration.

Pwm\_DeInit()

Pwm\_DeInit()

Status: proposed by DB as per SWS Pwm Driver 1.0.9

Description:

Pwm User

Comments:

PWM Driver De-Initialization

**Figure 2: Pwm initialization**

The PWM output signals are either in low state, in high state or in modulation state depending on the

Pwm\_Init()

If configured, no notification occurs until the first call of Pwm\_EnableNotification

Pwm\_Init(const Pwm\_ConfigType\*)

<span id="page-50-0"></span>**9 Sequence diagrams**

Status: proposed by DB as per SWS Pwm Driver 1.0.9

Pwm User

<span id="page-50-1"></span>**9.1 Initialization**

<span id="page-50-2"></span>**9.2 De-initialization**

Description:

Comments:

PWM Driver Initialization

configuration parameters.

> «module» Pwm

> > «module» Pwm

52 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**Figure 5: Setting period and duty cycle**

The PWM period is changed at the end of the current period if configured.

Pwm\_SetPeriodAndDuty()

Pwm\_SetPeriodAndDuty(Pwm\_ChannelType, Pwm\_PeriodType, uint16)

**Figure 4: Setting the duty cycle**

The PWM duty cycle will be changed either at the end of the current period if supported

Pwm\_SetDutyCycle(Pwm\_ChannelType, uint16)

Pwm\_SetDutyCycle()

<span id="page-51-0"></span>**9.3 Setting the duty cycle**

Pwm User

Description:

Comments:

Set PWM Driver Set Duty Cycle

<span id="page-51-1"></span>**9.4 Setting the period and the duty**

Pwm User

Description: Set PWM signal period

Comments:

Status: proposed by DB as per SWS Pwm Driver 1.0.9

or directly if not supported by the implementation.

Status: proposed by DB as per SWS Pwm Driver 1.0.9

Description:

Description:

PWM Driver can call

have a defined period

«module» Pwm

The PWM output signal state is settled according to the given parameter

If the PWM signal needs to be activated again, then the user of the

Pwm\_SetPeriodAndDuty if necessary to

«module» Pwm

53 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**Figure 7: Getting Pwm output state**

Pwm\_GetOutputState=PWM\_HIGH or PWM\_LOW()

Status: proposed by DB as per SWS Pwm Driver 1.0.9

Pwm\_GetOutputState(Pwm\_OutputStateType, Pwm\_ChannelType): Pwm\_OutputStateType

**Figure 6: Setting Pwm output to idle**

<span id="page-52-0"></span>**9.5 Setting the PWM output to idle**

Pwm User

<span id="page-52-1"></span>**9.6 Getting the PWM Output state**

Pwm User

Description:

Comments:

Getting the PWM Output State The PWM channel state is read.

Description: Set PWM signal Comments:

Status: proposed by DB as per SWS Pwm Driver 1.0.9

Pwm\_SetOutputToIdle()

Pwm\_SetOutputToIdle(Pwm\_ChannelType)

Pwm\_SetPeriodAndDuty(Pwm\_ChannelType, Pwm\_PeriodType, uint16)

Pwm\_SetPeriodAndDuty()

> «module» Pwm

54 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**Figure 8: Using Pwm notifications**

The PWM channel is autostarted (Modulation starts during the call of Pwm\_Init() ).

No notifications occur until the first call of Pwm\_EnableNotification(...). Pwm\_Notification<#Channel> represents the

Pwm\_Notification\_<#Channel>()

Pwm\_EnableNotification()

Pwm\_Init()

Pwm\_EnableNotification(Pwm\_ChannelType, Pwm\_EdgeNotificationType)

Pwm\_Notification\_<#Channel>()

Pwm\_DisableNotification()

Pwm\_DisableNotification(Pwm\_ChannelType)

Pwm\_Init(const Pwm\_ConfigType\*)

Status: proposed by DB as per SWS Pwm Driver 1.0.9

Using PWM Enable/Disable notification

configured callback function for a channel.

Description:

Comments:

<span id="page-53-0"></span>**9.7 Using the PWM notifications**

Falling Edge notification

Rising Edge notification

No notifications will occur

Pwm User

55 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

This container contains the configuration parameters and

sub containers of the AUTOSAR Pwm module.

<span id="page-54-0"></span>**10 Configuration specification**

<span id="page-54-1"></span>**10.1How to read this chapter**

comprehension.

PWM Driver.

*SWS\_BSWGeneral.*

[API specification.](#page-26-0)

**10.2.1 Pwm**

**Included Containers**

PwmChannelConfigSet 1

PwmConfigurationOfOpt-

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

**[SWS\_Pwm\_00203]** ⌈The PWM module shall reject configurations with partition

**Description** Configuration of Pwm (Pulse Width Modulation) module.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

meanings of the parameters describe Chapters [Functional specification](#page-20-0) and Chapter

containers. In order to support the specification Chapter 10.1 describes

Chapter 10.3 specifies published information of the module PWM Driver.

<span id="page-54-2"></span>**10.2Containers and configuration parameters**

mappings which are not supported by the implementation.⌋()

<span id="page-54-3"></span>**SWS Item** [ECUC\_Pwm\_00148]

**Container Name Multiplicity Scope / Dependency**

**Module Name** Pwm

**Post-Build Variant Support** true

ApiServices <sup>1</sup> --

Switches the development error detection and notification on or off.

true: detection and notification is enabled.

false: detection and notification is disabled.

**Pre-compile time** X All Variants

Switch for enabling the update of the duty cycle parameter at the end of the current period. TRUE: update of duty cycle is done at the end of period of currently generated waveform (current waveform is finished). FALSE: update of duty cycle is done immediately (just after service call, current waveform is cut).

**Link time** --

**Post-build time** --

56 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

PwmGeneral 1 --

<span id="page-55-0"></span>**SWS Item** [ECUC\_Pwm\_00004]

**Container Name** PwmGeneral

**Parent Container** Pwm

**SWS Item** [ECUC\_Pwm\_00131]

**Parameter Name** PwmDevErrorDetect

**Type** EcucBooleanParamDef

**Parent Container** PwmGeneral

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Pwm\_00132]

**Type** EcucBooleanParamDef

**Container** PwmGeneral

**Name** PwmDutycycleUpdatedEndperiod

**Value Configuration Class**

**Description** --

**10.2.2 PwmGeneral**

**Configuration Parameters**

**Description**

**Parameter** 

**Description**

**Multiplicity** 1

**Parent** 

57 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

HW offers low power state management.

**Pre-compile time** X All Variants

**Description** Specifies the InstanceId of this module instance. If only one instance is

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

Adds / removes all power state management related APIs (PWM\_SetPower State, PWM\_GetCurrentPowerState, PWM\_GetTargetPowerState, PWM\_ PreparePowerState, PWM\_Main\_PowerTransitionManager), indicating if the

**Link time** --

**Post-build time** --

present it shall have the Id 0.

**Default value** --

**Variant Value** false

**Dependency** scope: local

**Parameter Name** PwmIndex

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**Parent Container** PwmGeneral

**Multiplicity** 0..1

**Default value** false

**SWS Item** [ECUC\_Pwm\_00142]

**Type** EcucBooleanParamDef

**Parameter Name** PwmLowPowerStatesSupport

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Description**

**Parent Container** PwmGeneral

**SWS Item** [ECUC\_Pwm\_00139]

**Type** EcucIntegerParamDef

**Range** 0 .. 4294967295

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

58 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Switch to indicate that the notifications are supported

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

Switch for enabling the update of the period parameter at the end of the current period. TRUE: update of period/duty cycle is done at the end of period of currently generated waveform (current waveform is finished). FALSE: update of

**Post-Build Variant Multiplicity**

**Post-Build** 

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Variant Value** false

**Dependency** scope: local

**SWS Item** [ECUC\_Pwm\_00133]

**Parent Container** PwmGeneral

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Parameter** 

**Description**

**Parent** 

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Name** PwmPeriodUpdatedEndperiod

**SWS Item** [ECUC\_Pwm\_00134]

**Container** PwmGeneral

**Parameter Name** PwmNotificationSupported

**Type** EcucBooleanParamDef

false

period/duty cycle is done immediately (just after service call, current waveform is

**Pre-compile time** X All Variants

**Description** Enables / disables support of the PWM Driver to the asynchronous power

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This parameter shall only be configured if the parameter

**Link time** --

**Post-build time** --

cut).

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** --

**Variant Value** false

**Dependency** scope: local

**Multiplicity** 0..1

**Default value** false

**Multiplicity** false

**Value** false

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency**

**Multiplicity** 

**Class**

**SWS Item** [ECUC\_Pwm\_00143]

**Type** EcucBooleanParamDef

**Parent Container** PwmGeneral

**Parameter Name** PwmPowerStateAsynchTransitionMode

state transition.

scope: local

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

59 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

PwmLowPowerStatesSupport is set to true.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

60 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**SWS Item** [ECUC\_Pwm\_00149]

**Parameter Name** PwmEcucPartitionRef

**Type** Reference to EcucPartition

**Description** Maps the PWM driver to zero or multiple ECUC partitions to make the driver API available in the according partition.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

ECUC partitions where the PWM driver is mapped to.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Maps the PWM kernel to zero or one ECUC partitions to assign the driver kernel to a certain core. The ECUC partition referenced is a subset of the

**Parent Container** PwmGeneral

**Multiplicity** 0..\*

**Multiplicity** true

**Value** true

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: ECU

**Parent Container** PwmGeneral

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration** 

**Class**

**SWS Item** [ECUC\_Pwm\_00150]

**Parameter Name** PwmKernelEcucPartitionRef

**Type** Reference to EcucPartition

**Multiplicity** 

**Class**

**Description**

61 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

Each instance of this parameter describes a different power state supported by

the PWM HW. It should be defined by the HW supplier and used by the PWMDriver to reference specific HW configurations which set the PWM HW

At least the power mode corresponding to full power state shall be always

**Link time** --

**Post-build time** --

StateConfig 0..\* Each instance of this parameter defines a power state and the

PwmKernelEcucPartitionRef shall be a subset of the ECUC partitions referenced by

[**SWS\_Pwm\_CONSTR\_00002**]⌈ If PwmEcucPartitionRef references one or more ECUC partitions, PwmKernelEcucPartitionRef shall have a multiplicity of one and

**Description** Each instance of this parameter defines a power state and the callback to be called

**[SWS\_Pwm\_CONSTR\_00001]** ⌈ The ECUC partitions referenced by

callback to be called when this power state is reached.

**Value** 

**Class**

**Scope /** 

**Container** 

PwmPower-

**Container** 

**Parameter** 

**Description**

**Parent** 

**Parent** 

**Configuration** 

**Included Containers**

PwmEcucPartitionRef.⌋()

**Dependency** scope: ECU

**Name Multiplicity Scope / Dependency**

reference one of these ECUC partitions as well.⌋()

when this power state is reached.

module in the referenced power state.

<span id="page-60-0"></span>**10.2.3 PwmPowerStateConfig SWS Item** [ECUC\_Pwm\_00144]

**Name** PwmPowerStateConfig

**SWS Item** [ECUC\_Pwm\_00146]

**Container** PwmPowerStateConfig

configured.

**Name** PwmPowerState

**Container** PwmGeneral

**Configuration Parameters**

62 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**Multiplicity** 1

**Default value** --

**Variant Value** false

**Multiplicity** 1

**Default value** --

**Regular Expression** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**No Included Containers**

**Class**

**Scope / Dependency**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Range** 0 .. 18446744073709551615

scope: local

**SWS Item** [ECUC\_Pwm\_00145]

**Parent Container** PwmPowerStateConfig

**Type** EcucFunctionNameDef

scope: local

**Parameter Name** PwmPowerStateReadyCbkRef

PowerStatesSupport is set to true.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Description** Each instance of this parameter contains a reference to a power mode callback defined in a CDD or IoHwAbs component.

**Link time** --

**Post-build time** --

LowPowerStatesSupport is set to true.

**Pre-compile time** X All Variants

dependency: This parameter shall only be configured if the parameter Pwm

**Pre-compile time** X All Variants

dependency: This parameter shall only be configured if the parameter PwmLow

63 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**10.2.4 PwmChannel**

**Configuration Parameters**

**Multiplicity** 0..1

**Range**

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: local

**Parameter Name** PwmChannelId

**Parent Container** PwmChannel

**SWS Item** [ECUC\_Pwm\_00137]

**Multiplicity** 

**Class**

**Multiplicity** true

**Value** true

<span id="page-62-0"></span>**SWS Item** [ECUC\_Pwm\_00027]

**Parent Container** PwmChannelConfigSet

**Description** Configuration of an individual PWM channel.

ImplementationType: Pwm\_ChannelClassType

PERIOD Only the duty cycle can be changed.

PERIOD Duty Cycle and period can be changed.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

Only the duty cycle can be changed. The period is

shifted (only if supported by hardware)

**Container Name** PwmChannel

**SWS Item** [ECUC\_Pwm\_00136]

**Description** Class of PWM Channel.

**Type** EcucEnumerationParamDef

PWM\_FIXED\_

PWM\_FIXED\_ PERIOD\_SHIFTED

PWM\_VARIABLE\_

**Link time** --

**Link time** --

**Parameter Name** PwmChannelClass

**Parent Container** PwmChannel

64 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**Description** The parameter PWM\_IDLE\_STATE represents the output state of the PWM

after the signal is stopped (e.g. call of Pwm\_SetOutputToIdle).

**Description** Channel Id of the PWM channel. This value will be assigned to the symbolic name derived of the PwmChannel container short name.

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Description** Value of duty cycle used for Initialization 0, represents 0% 0x8000

**Link time** --

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

represents 100%

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Range** 0 .. 4294967295

**Dependency** scope: local

**SWS Item** [ECUC\_Pwm\_00138]

**Parameter Name** PwmDutycycleDefault

**Type** EcucIntegerParamDef

**Parent Container** PwmChannel

**Range** 0 .. 32768

**Scope / Dependency** scope: local

**Parameter Name** PwmIdleState

**Parent Container** PwmChannel

**SWS Item** [ECUC\_Pwm\_00122]

**Multiplicity** 1

**Default value** --

**Value** true

**Post-Build Variant** 

**Value Configuration** 

**Class**

PWM\_HIGH The PWM channel output will be set to high ( 3 or 5 V ) in idle state.

PWM\_LOW The PWM channel output will be set to low ( 0 V ) in idle state.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** --

**Description** Definition of the Callback function.

**SWS Item** [ECUC\_Pwm\_00123]

**Type** EcucFunctionNameDef

**Parameter Name** PwmNotification

**Parent Container** PwmChannel

**Multiplicity** 0..1

**Default value** "NULL"

**Regular Expression** --

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Pwm\_00124]

**Parameter Name** PwmPeriodDefault

**Multiplicity Configuration Class**

**Value Configuration Class**

65 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**Link time** --

**Link time** --

**Multiplicity** 1

**Post-Build Variant Value** true

**Range**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: local

**Type** EcucEnumerationParamDef

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

PWM\_HIGH The PWM channel output is high at the beginning of the cycle and then goes low when the duty count is reached.

PWM\_LOW The PWM channel output is low at the beginning of the cycle and then goes high when the duty count is reached.

66 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**time** <sup>X</sup> VARIANT-PRE-COMPILE

**time** <sup>X</sup> VARIANT-POST-BUILD

**Parent Container** PwmChannel

**Type** EcucFloatParamDef

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** true

**Range** [0 .. INF]

**Scope / Dependency** scope: local

**Type** EcucEnumerationParamDef

**Pre-compile** 

**Post-build** 

**Link time** --

**Description** Defines the starting polarity of each PWM channel.

**SWS Item** [ECUC\_Pwm\_00125]

**Parameter Name** PwmPolarity

**Parent Container** PwmChannel

**Multiplicity** 1

**Post-Build Variant Value** true

**Range**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: local

**Parent Container** PwmChannel

**SWS Item** [ECUC\_Pwm\_00151]

**Parameter Name** PwmChannelEcucPartitionRef

**Description** Value of period used for Initialization.(in seconds).

**Link time** --

Maps a PWM channel to zero or multiple ECUC partitions to limit the access to this channe. The ECUC partitions referenced are a subset of the ECUC

partitions where the PWM driver is mapped to.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** This parameter contains reference to the McuClockReferencePoint

**Link time** --

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

67 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

[**SWS\_Pwm\_CONSTR\_00003]** ⌈If PwmEcucPartitionRef references one or more ECUC partitions, PwmChannelEcucPartitionRef shall have a multiplicity of greater

than zero and reference one or several of these ECUC partitions as well.⌋()

**Description**

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: ECU

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**No Included Containers**

**SWS Item** [ECUC\_Pwm\_00147]

**Parent Container** PwmChannel

**Parameter Name** PwmMcuClockReferencePoint

**Type** Reference to McuClockReferencePoint

**Type** Reference to EcucPartition

68 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Description** This container contains the configuration parameters and sub containers of the

<span id="page-67-1"></span>PwmChannel 1..\* Configuration of an individual PWM channel.

<span id="page-67-0"></span>**10.2.5 PwmChannelConfigSet SWS Item** [ECUC\_Pwm\_00140]

**Name** PwmChannelConfigSet

AUTOSAR Pwm module.

**Container Name Multiplicity Scope / Dependency**

**Container Name** PwmConfigurationOfOptApiServices

**Parent Container** PwmConfigurationOfOptApiServices

**Description** Adds / removes the service Pwm\_DeInit() from the code.

**10.2.6 PwmConfigurationOfOptApiServices SWS Item** [ECUC\_Pwm\_00126]

**SWS Item** [ECUC\_Pwm\_00141]

**Type** EcucBooleanParamDef

**Parameter Name** PwmDeInitApi

**Parent Container** Pwm

**Description** --

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Configuration Parameters**

**Container** 

**Container** Pwm

**Configuration Parameters**

**Included Containers**

**Parent** 

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

69 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**SWS Item** [ECUC\_Pwm\_00127]

**Parameter Name** PwmGetOutputState

**Type** EcucBooleanParamDef

**Description** --

**Multiplicity** 1

**Default value** --

**Description** --

**Multiplicity** 1

**Default value** --

**Description** --

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Pwm\_00129]

**Parameter Name** PwmSetOutputToIdle

**Type** EcucBooleanParamDef

**Parent Container** PwmConfigurationOfOptApiServices

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Pwm\_00128]

**Type** EcucBooleanParamDef

**Parent Container** PwmConfigurationOfOptApiServices

**Parameter Name** PwmSetDutyCycle

**Parent Container** PwmConfigurationOfOptApiServices

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

70 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

**Link time** --

**Post-build time** --

**Description** Switch to indicate that the Pwm\_ GetVersionInfo is supported

**Default value** --

**Description** --

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Pwm\_00135]

**Parameter Name** PwmVersionInfoApi

**Type** EcucBooleanParamDef

**Parent Container** PwmConfigurationOfOptApiServices

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Pwm\_00130]

**Parameter Name** PwmSetPeriodAndDuty

**Type** EcucBooleanParamDef

**Parent Container** PwmConfigurationOfOptApiServices

71 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

**No Included Containers**

<span id="page-70-0"></span>**10.3 Published Information**

72 of 72 Document ID 37: AUTOSAR\_SWS\_PWMDriver

<span id="page-71-0"></span>**11 Not applicable requirements**

SRS\_SPAL\_12092, SRS\_SPAL\_12265, SRS\_Pwm\_12379)

**[SWS\_Pwm\_NA\_00153]** ⌈These requirements are not applicable to this

specification.⌋ (SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_00170, SRS\_BSW\_00419, SRS\_BSW\_00383, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00342, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_BSW\_00300, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00305, SRS\_BSW\_00307, SRS\_BSW\_00310, SRS\_BSW\_00373, SRS\_BSW\_00327, SRS\_BSW\_00335, SRS\_BSW\_00350, SRS\_BSW\_00408, SRS\_BSW\_00410, SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00357, SRS\_BSW\_00377, SRS\_BSW\_00304, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00358, SRS\_BSW\_00414, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00003, SRS\_BSW\_00341, SRS\_BSW\_00334, SRS\_SPAL\_12267, SRS\_SPAL\_12461, SRS\_SPAL\_12462, SRS\_SPAL\_12463, SRS\_SPAL\_12068, SRS\_SPAL\_12069, SRS\_SPAL\_12169, SRS\_SPAL\_12075, SRS\_SPAL\_12064, SRS\_SPAL\_12067, SRS\_SPAL\_12077, SRS\_SPAL\_12078,