Changed SWS\_Icu\_00380 to

Correct sequence diagrams in

 Removed "7.y Error Detection" Moved SWS\_Icu\_00022 to new

 Incorporation of validation results Changed Document Status from

MCAL Multicore Distribution (Draft)

requirement number in "8.3 Function

Error table cleanup in Error

 Clean up of ICU\_ConfigType related requirements regarding the data

SWS\_Icu\_NA\_00380

structure.

chapter 9.4.

classification

definitions"

Final to published

Header File Cleanup

1 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**Document Change History**

**Document Title** Specification of ICU Driver

**Date Release Changed by Change Description**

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

**Document Identification No** 23

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

Removed SWS\_Icu\_00116 and

 Renamed "default error" to "development error"

 Added SRS\_BSW\_00450 to the list of non applicable requirements

Icu\_StartTimestamp: Parameter (IN): Icu\_ValueType\* BufferPtr changed to Parameters (out) type Changed ICU\_E\_NOT\_STARTED from development error to runtime

 Removed chapter "10.2.1 Variants" Changed upper multiplicity of the

ICU\_EcuModuleDef to 1 in figure of

IcuIndex(ECUC\_Icu\_00221) from IcuGeneral section 10.2.3 and in

Requirement ID SWS\_Icu\_00383

 DET renamed from "Development Error Tracer" to "Default Error

SWS\_Icu\_00048 removed from the

"EcuM\_WakeupSourceType shall be imported from EcuM\_Types.h"

SWS\_Icu\_00190

SWS\_Icu\_00201:

Editorial Changes

section 10.2.2

Removed config parameter

figure of section 10.2.3

given to additional test

 Removed requirement SWS\_Icu\_00346 Editorial changes

All references to obsolete

Editorial changes

Tracer".

document

error

2 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

postBuildVariantValue set to false SWS IDs with respect to NULL\_PTR

ICU\_E\_INIT\_FAILED added to Error

"This is done by the hardware." from

ICU\_ACTIVE\_TIME from the range

Icu\_SignalMeasurementPropertyTy

Removed chapter(s) on change

Reworked according to the new

parameters from ECU/Module to

check for Icu\_Init() removed ICU\_E\_PARAM\_POINTER and

ICU\_E\_PARAM\_CONFIG and

 ICU00354 - Check for a valid notification interval rephrased ICU078 - Removed the sentence

ICU\_E\_PARAM\_BUFFER\_PTR removed from Error classification

3 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**Document Change History**

IcuChannelId:

classification

the note.

pe

local

ICU295 - Removed

of enumeration

Editorial changes

documentation

Modified the scope of the

SWS\_BSWGeneral Changed MemMap.h to

Icu\_MemMap.h

Icu\_IndexType

 Corrected Type errors Updated description of

**Date Release Changed by Change Description**

Release Management

Release Management

Administration

Administration

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

'Icu\_DisableEdgeDetection' and 'Icu\_EnableEdgeDetection' were

'IcuWakeupFunctionalityApi' has

Definition of 'duty cycle' has been

 Corrected values of the parameter 'Icu\_SignalMeasurementPropertyTy

The code file structure of the module

SWS\_Icu\_00220, SWS\_Icu\_00221,

The flow charts related to the ECU

SWS document of the ECU State

 Configuration parameters 'IcuEdgeDetectApi'and

Legal disclaimer revised

was completely reworked. The following requirements were added: SWS\_Icu\_00088,

SWS\_Icu\_00228 and SWS\_Icu\_00229.

Wake-Up moved to the

Document meta information

Small layout adaptations made

Manager.

extended

4 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**Document Change History**

Services

added.

been added.

corrected.

pe'

**Date Release Changed by Change Description**

Administration

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

Default start edge is now used for

 Enable and Disable Notification can now be used for Timestamp

 Edge detection functionality is now pre compile time configurable

edge configuration

 Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

Added the following services

- Icu\_SetActivationCondition

- Icu\_StartTimeStamp - Icu\_StopTimeStamp - Icu\_GetTimestampIndex - Icu\_ResetEdgeCount - Icu\_EnableEdgeCount - Icu\_DisableEdgeCount - Icu\_GetEdgeNumbers - Icu\_GetTimeElapsed - Icu\_GetDutyCycleValues

- Icu\_GetVersionInfo

Initial Release

functionality.

On/Off

5 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2007-12-21 3.0.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

6 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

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

10 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

<span id="page-9-0"></span>**1 Introduction and functional overview**

Basic Software module ICU driver.

The ICU driver provides services for

Signal edge notification

Edge counting

 Controlling wakeup interrupts Periodic signal time measurement

simple interrupts and also wakeup interrupts.

This specification specifies the functionality, API and configuration of the AUTOSAR

The ICU driver is a module using the input capture unit (ICU) for demodulation of a PWM signal, counting pulses, measuring of frequency and duty cycle, generating

Edge time stamping, usable for the acquisition of non-periodic signals

11 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

<span id="page-10-0"></span>**2 Acronyms and abbreviations**

DEM Diagnostic Event Manager

detected.

and enums.

be done by an upper layer.

ICU Input Capture Unit (not Intensive Care Unit)

ICU State Logical input state of an ICU Channel.

DET Default Error Tracer EcuM ECU State Manager

**Description:**

Active Time This depends on the starting edge of the signal to be captured. Start edge = falling edge => Active Time = Low Time Start edge = rising edge => Active Time = High Time

Enumeration This can be in "C" programming language an enum or a #define.

ICU Channel Represents a logical ICU entity bound to one input signal and the

It can be ICU\_ACTIVE or ICU\_IDLE.

ICU\_ACTIVE Input state of an ICU Channel, an activation edge has been

ICU\_IDLE Input state of an ICU Channel, no activation edge has been

found within the configuration structure.

Wakeup event A wakeup event is understood as a pattern of edges, which will

hardware resources for the configured measurement mode.

detected since the last call of Icu\_GetInputState() or Icu\_Init().

In "C" programming language this can be realized e.g. by #defines

whether a pattern is valid or not isn't done by this driver. This shall

A symbolic name is a substitution of a handle with a name. With this handle each channel and its related properties can be

lead to the wake up of this driver. Nevertheless the decision

 Start edge = both edges => Active Time = High Time (if rising edge occurs initially) Start edge = both edges => Active Time = Low Time (if falling edge occurs initially)

**Abbreviation / Acronym:**

Symbolic name for a channel

12 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

AUTOSAR provides a General Specification on Basic Software modules [\[12\]](#page-11-4) (SWS

<span id="page-11-0"></span>**3 Related documentation**

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_SWS\_StandardTypes.pdf

AUTOSAR\_TR\_BSWModuleList.pdf

[6] Specification of Default Error Tracer,

AUTOSAR\_SRS\_ICUDriver.pdf

[8] Specification of ECU Configuration,

[9] Layered Software Architecture,

[7] Requirements on ICU Driver,

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

<span id="page-11-5"></span>[10] Specification of ECU State Manager, AUTOSAR\_SWS\_ECUStateManager.pdf

[11] Basic Software Module Description Template,

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-11-2"></span>**3.2 Related standards and norms**

<span id="page-11-3"></span>**3.3 Related specification**

<span id="page-11-4"></span>[12] General Specification of Basic Software Modules

[13] IEC 7498-1 The Basic Model, IEC Norm, 1994

BSW General), which is also valid for ICU Driver.

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

[2] General Requirements on SPAL,

[3] Specification of Standard Types,

[4] List of Basic Software Modules,

[1] General Requirements on Basic Software Modules,

[5] Specification of Diagnostics Event Manager (DEM), AUTOSAR\_SWS\_DiagnosticEventManager.pdf

<span id="page-11-1"></span>**3.1 Input documents**

13 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

Thus, the specification SWS BSW General shall be considered as additional and

required specification for ICU Driver.

14 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

<span id="page-13-0"></span>**4 Constraints and assumptions**

<span id="page-13-2"></span>**4.2 Applicability to car domains**

<span id="page-13-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

15 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**[SWS\_Icu\_00244]** ⌈The ICU driver will do the reporting of wakeup interrupts to the EcuM.⌋

<span id="page-14-0"></span>**5 Dependencies to other modules**

<span id="page-14-1"></span>**5.1 Module DET (Default Error Tracer)**

chapter [8.](#page-28-0)⌋ ()

<span id="page-14-2"></span>**5.2 Module MCU**

<span id="page-14-3"></span>prescalers and so on.

<span id="page-14-4"></span>the Operating System.

**5.4 Module PORT**

**5.5 Module EcuM**

()

**5.3 OS (Operating System)**

The detailed description of the detected errors can be found in chapter [7.2](#page-26-3) and

The ICU driver depends on the system clock, prescaler(s) and PLL. Hence the length

The ICU driver will not take care of setting the registers which configure the global clock, global prescaler(s) and PLL in its Init function. This has to be done by the MCU module. The ICU driver only configures local (ICU peripheral specific) clocks,

The ICU driver uses interrupts and therefore there is a dependency on the OS which

The ICU driver will not take care of setting the registers for interrupt association in its Init function. The overall assignment and activation of the interrupt system is done by

The configuration of port pins used for the ICU as inputs is done by the PORT driver. Hence the PORT driver has to be initialized prior to the use of ICU functions.

configures the interrupt sources. It will provide the call-back functions only.

<span id="page-14-5"></span>Otherwise ICU functions will exhibit undefined behaviour.

of an ICU timer tick depends on the clock settings made in the module MCU.

16 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

<span id="page-15-0"></span>**6 Requirements traceability**

SRS\_BSW\_00006 The source code of software

SRS\_BSW\_00005 Modules of the \mu C

SRS\_BSW\_00007 All Basic SW Modules

**Requirement Description Satisfied by**

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_00006

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

Abstraction Layer (MCAL) may not have hard coded horizontal interfaces

modules above the \mu C Abstraction Layer (MCAL) shall not be processor and compiler dependent.

written in C language shall conform to the MISRA C

be documented according to

all Basic SW Modules shall be documented for a defined

2012 Standard.

a common standard.

configuration for all supported platforms.

shall be able to initialize variables and hardware in a separate initialization

AUTOSAR Basic SW module shall be readable for

Software shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

Software shall provide a hardware abstraction layer

interrupt service routines shall be done by the

Software Modules shall provide configuration rules and constraints to enable

drivers or modules

plausibility checks

Operating System, complex

SRS\_BSW\_00168 SW components shall be SWS\_Icu\_NA\_00380

human beings

SRS\_BSW\_00009 All Basic SW Modules shall

SRS\_BSW\_00010 The memory consumption of

SRS\_BSW\_00101 The Basic Software Module

function

SRS\_BSW\_00160 Configuration files of

SRS\_BSW\_00161 The AUTOSAR Basic

SRS\_BSW\_00162 The AUTOSAR Basic

SRS\_BSW\_00164 The Implementation of

SRS\_BSW\_00167 All AUTOSAR Basic

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_00092, SWS\_Icu\_00095, SWS\_Icu\_00096, SWS\_Icu\_00097, SWS\_Icu\_00098, SWS\_Icu\_00099, SWS\_Icu\_00100, SWS\_Icu\_00101, SWS\_Icu\_00102, SWS\_Icu\_00103, SWS\_Icu\_00104, SWS\_Icu\_00105, SWS\_Icu\_00106, SWS\_Icu\_00122,

17 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

tested by a function defined in a common API in the

Components shall provide information about their dependency from faults, signal qualities, driver

Basic-SW component that is not required in the ECU shall be configurable at pre-

is built inside the Basic Software Modules shall be compatible with the strategy

Software Modules shall be

Software Modules shall only import the necessary

Software Modules shall only export information needed by

Software Modules shall use only AUTOSAR data types instead of native C data

Modules shall be compiler and platform independent

Modules shall not define global data in their header files, but in the C file

Software Modules shall indicate all global data with

used in the system

identified by an unambiguous name

information

other modules

Basis-SW

demands

compile-time

SRS\_BSW\_00172 The scheduling strategy that

SRS\_BSW\_00300 All AUTOSAR Basic

SRS\_BSW\_00301 All AUTOSAR Basic

SRS\_BSW\_00302 All AUTOSAR Basic

SRS\_BSW\_00304 All AUTOSAR Basic

SRS\_BSW\_00305 Data types naming

types

SRS\_BSW\_00306 AUTOSAR Basic Software

SRS\_BSW\_00307 Global variables naming convention

SRS\_BSW\_00308 AUTOSAR Basic Software

SRS\_BSW\_00309 All AUTOSAR Basic

convention

SRS\_BSW\_00171 Optional functionality of a

SRS\_BSW\_00170 The AUTOSAR SW

18 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

read-only purposes by explicitly assigning the const

SRS\_BSW\_00310 API naming convention SWS\_Icu\_NA\_00380

shall separate the interrupt frame definition from the

Software Module file shall provide version numbers in

AUTOSAR Basic Software

Software Modules shall check passed API parameters for validity

service routines and

Software Modules shall avoid the duplication of code

macros instead of functions where source code is used and runtime is critical

shall strictly separate error and status information

shall be specified if it is called from interrupt context

SRS\_BSW\_00334 All Basic Software Modules SWS\_Icu\_NA\_00380

functions that are running in interrupt context shall be

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_00404

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_00024, SWS\_Icu\_00043, SWS\_Icu\_00125, SWS\_Icu\_00385, SWS\_Icu\_00386, SWS\_Icu\_00387, SWS\_Icu\_00388, SWS\_Icu\_00389, SWS\_Icu\_00390, SWS\_Icu\_00391, SWS\_Icu\_00392, SWS\_Icu\_00393, SWS\_Icu\_00394, SWS\_Icu\_00395, SWS\_Icu\_00396, SWS\_Icu\_00397, SWS\_Icu\_00398, SWS\_Icu\_00399, SWS\_Icu\_00400, SWS\_Icu\_00401, SWS\_Icu\_00402, SWS\_Icu\_00403,

keyword

reentrant

service routine

the header file

Modules shall be enumerated according

specific rules

SRS\_BSW\_00314 All internal driver modules

SRS\_BSW\_00318 Each AUTOSAR Basic

SRS\_BSW\_00321 The version numbers of

SRS\_BSW\_00323 All AUTOSAR Basic

SRS\_BSW\_00325 The runtime of interrupt

SRS\_BSW\_00327 Error values naming

SRS\_BSW\_00328 All AUTOSAR Basic

SRS\_BSW\_00330 It shall be allowed to use

SRS\_BSW\_00331 All Basic Software Modules

SRS\_BSW\_00333 For each callback function it

or not

kept short

convention

SRS\_BSW\_00312 Shared code shall be

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_00006

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_00187

SWS\_Icu\_NA\_00380

SWS\_Icu\_00049

SWS\_Icu\_00037

19 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

shall provide an XML file that contains the meta data

SRS\_BSW\_00335 Status values naming

convention

able to shutdown

contains all needed

an AUTOSAR ECU out of modules provided as source code and modules provided as object code, even mixed

link-time configuration

different instances of BSW drivers shall be in place

types and constants shall be placed and organized in a standard type header file

Software Modules shall allow the enabling/disabling of detection and reporting of development errors.

target and compiler specific scope shall be placed and organized in a single type

call a standard return type

functions implemented by AUTOSAR Basic Software Modules shall be void

Software Modules callback functions shall avoid return types other than void if

Modules callback functions

Software Modules shall not return specific development

are allowed to have

SRS\_BSW\_00336 Basic SW module shall be

SRS\_BSW\_00341 Module documentation shall

SRS\_BSW\_00342 It shall be possible to create

SRS\_BSW\_00344 BSW Modules shall support

SRS\_BSW\_00347 A Naming seperation of

SRS\_BSW\_00348 All AUTOSAR standard

SRS\_BSW\_00350 All AUTOSAR Basic

SRS\_BSW\_00353 All integer type definitions of

header

SRS\_BSW\_00358 The return type of init()

SRS\_BSW\_00359 All AUTOSAR Basic

SRS\_BSW\_00369 All AUTOSAR Basic

possible

parameters

SRS\_BSW\_00360 AUTOSAR Basic Software

SRS\_BSW\_00357 For success/failure of an API

shall be defined

informations

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_00131

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_00006

SWS\_Icu\_00006

SWS\_Icu\_00385, SWS\_Icu\_00386, SWS\_Icu\_00387, SWS\_Icu\_00388, SWS\_Icu\_00389, SWS\_Icu\_00390, SWS\_Icu\_00391, SWS\_Icu\_00392,

20 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

error codes via the API

function of each AUTOSAR Basic Software Module shall be named according the defined convention

can return a module specific

provide a module identifier in the header file and in the module XML description file.

specifications shall specify which other configuration files from other modules they use at least in the description

specifications shall specify at least in the description which other modules they require

specifications shall list all configuration parameter

parameters in pre-compile time are fixed before compilation starts

achieved on object code basis in the stage after compiling and before linking

located in a separate

from multiple sets of parameters after code has been loaded and started

post-build configuration

multiple configuration sets

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs

after the code

SRS\_BSW\_00400 Parameter shall be selected

SRS\_BSW\_00404 BSW Modules shall support

SRS\_BSW\_00405 BSW Modules shall support

SRS\_BSW\_00406 A static status variable

segment and shall be loaded

SRS\_BSW\_00373 The main processing

SRS\_BSW\_00377 A Basic Software Module

types

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type

SRS\_BSW\_00379 All software modules shall

SRS\_BSW\_00383 The Basic Software Module

SRS\_BSW\_00384 The Basic Software Module

SRS\_BSW\_00395 The Basic Software Module

SRS\_BSW\_00398 The link-time configuration is

SRS\_BSW\_00399 Parameter-sets shall be

SRS\_BSW\_00397 The configuration

dependencies

of the BSW module is called SWS\_Icu\_00393, SWS\_Icu\_00394,

SRS\_BSW\_00408 All AUTOSAR Basic

SRS\_BSW\_00409 All production code error ID

SRS\_BSW\_00410 Compiler switches shall have defined values

SRS\_BSW\_00413 An index-based accessing of

SRS\_BSW\_00414 Init functions shall have a

SRS\_BSW\_00416 The sequence of modules to

SRS\_BSW\_00417 Software which is not part of

SRS\_BSW\_00422 Pre-de-bouncing of error

SRS\_BSW\_00423 BSW modules with

SRS\_BSW\_00424 BSW module main

configurable

fully operational.

within the Dem

Template

wait state

SRS\_BSW\_00415 Interfaces which are

the instances of BSW modules shall be done

pointer to a configuration structure as single parameter

provided exclusively for one module shall be separated into a dedicated header file

the SW-C shall report error events only after the Dem is

status information is done

AUTOSAR interfaces shall be describable with the means of the SW-C

processing functions shall not be allowed to enter a

be initialized shall be

Software Modules configuration parameters shall be named according to a specific naming rule

modules from Dem configuration

symbols are defined by the Dem module and shall be retrieved by the other BSW SWS\_Icu\_00395, SWS\_Icu\_00396, SWS\_Icu\_00397, SWS\_Icu\_00398, SWS\_Icu\_00399, SWS\_Icu\_00400, SWS\_Icu\_00401, SWS\_Icu\_00402, SWS\_Icu\_00403, SWS\_Icu\_00404

SWS\_Icu\_00055, SWS\_Icu\_00063, SWS\_Icu\_00090, SWS\_Icu\_00092, SWS\_Icu\_00095, SWS\_Icu\_00096, SWS\_Icu\_00097, SWS\_Icu\_00099, SWS\_Icu\_00100, SWS\_Icu\_00101, SWS\_Icu\_00102, SWS\_Icu\_00103, SWS\_Icu\_00104, SWS\_Icu\_00105, SWS\_Icu\_00106, SWS\_Icu\_00122

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

21 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_00021

SWS\_Icu\_00009, SWS\_Icu\_00010, SWS\_Icu\_00042, SWS\_Icu\_00044

22 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

SRS\_BSW\_00425 The BSW module description

SRS\_BSW\_00426 BSW Modules shall ensure

template

SRS\_BSW\_00428 A BSW module shall state if

or sequence

SRS\_BSW\_00427 ISR functions shall be

SRS\_BSW\_00432 Modules should have

SRS\_BSW\_00433 Main processing functions

SRS\_BSW\_00437 Memory mapping shall

SRS\_BSW\_00439 Enable BSW modules to

SRS\_BSW\_00440 The callback function

API

SRS\_BSW\_00450 A Main function of a un-

SRS\_BSW\_00441 Naming convention for type,

immediately

SRS\_Icu\_12305 The ICU driver shall allow to

SRS\_Icu\_12369 The ICU driver shall provide

signal edge

BSW modules

template shall provide means to model the defined

data consistency of data which is shared between

defined and documented in the BSW module description

SRS\_BSW\_00429 Access to OS is restricted SWS\_Icu\_NA\_00380

separate main processing functions for read/receive and write/transmit data path

are only allowed to be called from task bodies provided by

the BSW Scheduler

during startup

handle interrupts

invocation by the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call

macro and function

enable/disable the notification for an ICU channel at runtime

notification for an ICU Channel at the configured

initialized module shall return

provide the possibility to define RAM segments which are not to be initialized

its main processing function(s) has to be executed in a specific order

trigger conditions of schedulable objects

23 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

SRS\_Icu\_12439 Edges of a signal shall be SWS\_Icu\_00072, SWS\_Icu\_00073,

SRS\_Icu\_12370 The ICU driver shall provide

SRS\_Icu\_12371 The ICU driver shall provide

input

SRS\_Icu\_12407 After initialization of the ICU

SRS\_Icu\_12408 The ICU driver shall provide

channels

SRS\_Icu\_12425 For each ICU Channel the

SRS\_Icu\_12429 The ICU Driver shall provide

SRS\_Icu\_12430 The ICU driver shall provide

channel

SRS\_Icu\_12431 The ICU driver shall provide

channel

SRS\_Icu\_12432 Edge counting service shall

channel

SRS\_Icu\_12433 Edge counting service on a

disabled

SRS\_Icu\_12434 Edge counting read service

SRS\_Icu\_12435 The elapsed Signal High

SRS\_Icu\_12436 The High time and Period

SRS\_Icu\_12438 The ICU driver shall provide

be disabled

sleep mode

a service for selecting the

a synchronous service that returns the status of the ICU

driver all notifications shall

a service for enabling / disabling the wake-up capability of single ICU

'property' that could be measured shall be configurable

the functionality to

deinitialize ICU channels to their power on reset state

an asynchronous service for starting the timestamp measurement on an ICU

a synchronous service for canceling the timestamp measurement on an ICU

be available on an ICU

ICU channel shall be

Time for each ICU Channel

Time of an ICU Channel

the functionality to capture timer values on configurable edges to an external buffer

shall be available

shall be provided

shall be provided

SWS\_Icu\_00008

SWS\_Icu\_00032

SWS\_Icu\_00088

SWS\_Icu\_00036

SWS\_Icu\_00067

SWS\_Icu\_00078

SWS\_Icu\_00079

SWS\_Icu\_00080

SWS\_Icu\_00082

SWS\_Icu\_00084

SWS\_Icu\_00063

SWS\_Icu\_00030, SWS\_Icu\_00031,

SWS\_Icu\_00040, SWS\_Icu\_00061

SWS\_Icu\_00013, SWS\_Icu\_00014

SWS\_Icu\_00063, SWS\_Icu\_00066

24 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

counted by the ICU SWS\_Icu\_00074

SWS\_Icu\_00081

SWS\_Icu\_00083

SWS\_Icu\_00215

SWS\_Icu\_00071

SWS\_Icu\_00065

SWS\_Icu\_00072

SWS\_Icu\_00018

SWS\_Icu\_00133

SWS\_Icu\_00012

SWS\_Icu\_00057

SWS\_Icu\_NA\_00380

SWS\_Icu\_00021, SWS\_Icu\_00030

SWS\_Icu\_00006, SWS\_Icu\_00040, SWS\_Icu\_00060, SWS\_Icu\_00061

SWS\_Icu\_00063, SWS\_Icu\_00081, SWS\_Icu\_00082, SWS\_Icu\_00083

SWS\_Icu\_00008, SWS\_Icu\_00011,

SWS\_Icu\_00055, SWS\_Icu\_00056,

Time for each ICU Channel

an ICU Channel shall be

a notification if the number of requested timestamps are

service shall be provided by

configured, the driver shall stop capturing timer values, when the end of the buffer is

counted edges of an ICU channel shall be available

the static configuration of notification mechanism

implement an interface for

support raw value mode

an error if the change of the operation mode leads to degradation of running

their wake-up conditions depending on the selected

shall be initialized in a defined sequence

wake up from a wake-up interrupt shall report the

SRS\_SPAL\_12075 All drivers with random SWS\_Icu\_00063

the AUTOSAR Basic Software shall implement notification mechanisms of drivers and handlers

shall be provided

SRS\_Icu\_12442 The elapsed Signal Low

SRS\_Icu\_12443 The elapsed Period Time for

provided

SRS\_Icu\_12444 The ICU driver shall provide

acquired

SRS\_Icu\_12453 The Timestamp index

ICU

SRS\_Icu\_12456 If linear buffer handling is

reached

SRS\_SPAL\_00157 All drivers and handlers of

SRS\_SPAL\_12056 All driver modules shall allow

initialization

SRS\_SPAL\_12063 All driver modules shall only

SRS\_SPAL\_12064 All driver modules shall raise

operations

operation mode

wake-up reason

SRS\_SPAL\_12067 All driver modules shall set

SRS\_SPAL\_12068 The modules of the MCAL

SRS\_SPAL\_12069 All drivers of the SPAL that

SRS\_SPAL\_12057 All driver modules shall

SRS\_Icu\_13100 Reseting the value of

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_00054

SWS\_Icu\_00119

SWS\_Icu\_00008

SWS\_Icu\_NA\_00380

SWS\_Icu\_NA\_00380

SWS\_Icu\_00108

SWS\_Icu\_00036, SWS\_Icu\_00037

SWS\_Icu\_00049, SWS\_Icu\_00107,

SWS\_Icu\_00006, SWS\_Icu\_00051, SWS\_Icu\_00052, SWS\_Icu\_00053, SWS\_Icu\_00128, SWS\_Icu\_00129

25 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

streaming capabilities shall use application buffers

non blocking implementation

accessed by its handler or

initialize the configured

according notification

responsible for resetting the interrupt flags and calling the

implement an interface for

provide different operation modes shall provide a service for mode selection

a specific behavior after a development error detection

initialization of controller registers shall apply to all driver implementations

settings shall be combined

SRS\_SPAL\_12077 All drivers shall provide a

SRS\_SPAL\_12092 The driver's API shall be

manager

SRS\_SPAL\_12125 All driver modules shall only

resources

function

de-initialization

SRS\_SPAL\_12163 All driver modules shall

SRS\_SPAL\_12169 All driver modules that

SRS\_SPAL\_12265 Configuration data shall be kept constant

SRS\_SPAL\_12448 All driver modules shall have

SRS\_SPAL\_12461 Specific rules regarding

SRS\_SPAL\_12463 The register initialization

and forwarded

SRS\_SPAL\_12129 The ISRs shall be

26 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

configured as wakeup capable, enabled via Icu\_EnableWakeup() after

**[SWS\_Icu\_00012]** ⌈only those wakeup events are available which are

Icu\_Init() and which are not disabled via service

Icu\_DisableWakeup()⌋ (SRS\_SPAL\_12067)

<span id="page-25-0"></span>**7 Functional specification**

<span id="page-25-1"></span>**7.1 General behavior**

**7.1.2 Requirements**

re-entrant, except for: Icu\_Init() Icu\_DeInit() Icu\_SetMode()

<span id="page-25-2"></span>**7.1.1 Background & Rationale**

Icu\_GetVersionInfo()⌋ ()

 ICU\_MODE\_NORMAL ICU\_MODE\_SLEEP

(SRS\_SPAL\_12067)

Icu\_SetMode().⌋ ()

In ICU\_MODE\_SLEEP mode

⌋ ()

**[SWS\_Icu\_00258]** ⌈The Icu module has 2 modes:

In ICU\_MODE\_NORMAL mode all notifications are available as

**[SWS\_Icu\_00011]** ⌈configured by service

<span id="page-25-3"></span>To ensure data consistency re-entrant code shall be provided.

**[SWS\_Icu\_00050]** ⌈The Icu module functions for different channel numbers shall be

**[SWS\_Icu\_00149]** ⌈The Icu module's environment shall check the integrity if several calls for the same ICU channel are used during runtime in different tasks or ISRs.⌋ ()

**[SWS\_Icu\_00150]** ⌈The Icu module shall not check the integrity if several calls for

Icu\_SetActivationCondition() or IcuDefaultStartEdge. ⌋

 **[SWS\_Icu\_00259]** ⌈selected by the Icu\_DisableNotification() and Icu\_EnableNotification() services before or after the call of

the same ICU channel are used during runtime in different tasks or ISRs. ⌋ ()

*value*

POINTER 0x0A

CHANNEL 0x0B

ACTIVATION 0x0C

ICU\_E\_PARAM\_

27 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

 **[SWS\_Icu\_00260]** ⌈all other interrupts handled by this module are disabled and must not lead to an exit from the reduced power mode state (e.g. idle,

**[SWS\_Icu\_00088]** ⌈The module Icu shall allow the configuration per channel of the

To get times out of register values it is necessary to know the oscillator frequency, prescalers and so on. Since these settings are made in the MCU module and/or in

Section 7.x "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

Based on this foundation, the following section specifies particular errors arranged in

*Type of error Related error code Error* 

API IS called with invalid pointer. ICU\_E\_PARAM\_

API service used with an invalid or not feasible activation. ICU\_E\_PARAM\_

API service used with an invalid channel identifier or channel was not configured for the functionality of the calling API.

Hence the conversions between time and ticks shall be part of an upper layer.

All time units used within the API services of the ICU driver are unit ticks.

o which were explicitly enabled by the call of Icu\_EnableWakeup.⌋ ()

 **[SWS\_Icu\_00261]** ⌈All channels are stopped except those channels o which have been configured as wakeup capable and

halt) of the MCU if the event occurs. ⌋ ()

**7.1.3 Time Unit Ticks**

<span id="page-26-2"></span>**7.1.3.2 Requirements**

<span id="page-26-3"></span>**7.2 Error classification**

may occur in BSW modules.

**7.2.1 Development Errors**

**[SWS\_Icu\_00382]**⌈

<span id="page-26-4"></span>the respective subsections below.:

<span id="page-26-1"></span>**7.1.3.1 Background & Rationale**

<span id="page-26-0"></span>definition on which edge the period starts.⌋ (SRS\_Icu\_12425)

other modules it is not possible to calculate such times.

BUFFER\_SIZE 0x0E

OPERATION 0x16

INITIALIZED 0x17

NOTIFY\_INTERVAL 0x18

*Error value*

ICU\_E\_ALREADY\_

ICU\_E\_PARAM\_

*code*

ICU\_E\_NOT\_

STARTED 0x15

28 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

Init function failed. ICU\_E\_INIT\_FAILED 0x0D

API service Icu\_SetMode used with an invalid mode. ICU\_E\_PARAM\_MODE 0x0F

API service used without module initialization. ICU\_E\_UNINIT 0x14

versioninfo is is invalid ( e.g. NULL ) ICU\_E\_PARAM\_VINFO 0x19

API service used with an invalid buffer size. ICU\_E\_PARAM\_

API service Icu\_SetMode is called while a running operation. ICU\_E\_BUSY\_

*Type of error Related error* 

API Icu\_Init service is called and when the ICU driver and the

API Icu\_StartTimeStamp is called and the parameter Notify

API service Icu\_StopTimestamp called on a channel which was

API Icu\_GetVersionInfo is called and the parameter

Hardware are already initialized.

**7.2.2 Runtime Errors**

not started or already stopped

**7.2.3 Transient Faults**

<span id="page-27-2"></span>There are no transient faults.

**7.2.4 Production Errors**

<span id="page-27-3"></span>There are no production errors.

**7.2.5 Extended Production Errors**

There are no extended production errors.

**[SWS\_Icu\_91004]**⌈

<span id="page-27-0"></span>⌋()

<span id="page-27-1"></span>⌋()

Interval is invalid (e.g."0", NotifyInterval < 1)

29 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

NORMAL 0x00 Normal operation, all used interrupts are enabled according to the notification requests.

> Reduced power operation. In sleep mode only those notifications are available which are configured as wakeup

<span id="page-28-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

capable.

*Description* Allow enabling / disabling of all interrupts which are not required for the ECU wakeup.

*Module Header File Imported Type*

EcuM EcuM.h EcuM\_WakeupSourceType

<span id="page-28-1"></span>**8.1 Imported types** 

<span id="page-28-2"></span>**8.2 Type definitions**

<span id="page-28-3"></span>**8.2.1 Icu\_ModeType**

*Name* Icu\_ModeType

ICU\_MODE\_

ICU\_MODE\_

SLEEP 0x01

*Kind* Enumeration

**[SWS\_Icu\_00277]**⌈

*Range*

*Available* 

<span id="page-28-4"></span>⌋()

*via* Icu.h

**8.2.2 Icu\_ChannelType**

*Name* Icu\_ChannelType

**[SWS\_Icu\_00278]**⌈

*Kind* Type

*Derived* uint

**[SWS\_Icu\_00276]**⌈

Std

⌋()

This is implementation specific but not all values may be valid within the type. This type shall be chosen in order to have the most efficient implementation on

a specific microcontroller platform.

ACTIVE 0x00 An activation edge has been detected

GetInputState() or Icu\_Init().

ICU\_IDLE 0x01 No activation edge has been detected since the last call of Icu\_

*Comment* Hardware and implementation dependent structure. The contents of the initialization data structure are microcontroller specific.

*Description* Numeric identifier of an ICU channel

30 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

*from*

*Available* 

⌋()

*Range*

*Available* 

*Elements*

*Available* 

*via* Icu.h

<span id="page-29-1"></span>⌋()

*via* Icu.h

**8.2.4 Icu\_ConfigType**

*Name* Icu\_ConfigType

--

*Type* --

*Description* This type contains initialization data.

**[SWS\_Icu\_00280]**⌈

*Kind* Structure

*Range* -- --

*via* Icu.h

**[SWS\_Icu\_00279]**⌈

<span id="page-29-0"></span>**8.2.3 Icu\_InputStateType**

*Name* Icu\_InputStateType

ICU\_

*Description* Input state of an ICU channel

*Kind* Enumeration

31 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

microcontroller platform.

*Description* Width of the buffer for timestamp ticks and measured elapsed timeticks.

**[SWS\_Icu\_00287]** ⌈If in the definition for each Channel within the Icu\_ConfigType the channel is configured as wakeup capable then the function called for validation of

> EDGE 0x00 An appropriate action shall be executed when a rising edge occurs on the ICU input signal.

> EDGE 0x01 An appropriate action shall be executed when a falling edge occurs on the ICU input signal.

> EDGES 0x02 An appropriate action shall be executed when either a rising

or falling edge occur on the ICU input signal.

Implementation specific. This type shall be chosen in order to

have the most efficient implementation on a specific

<span id="page-30-0"></span>wakeup reason shall be EcuM\_CheckWakeup.⌋ ()

**8.2.5 Icu\_ActivationType**

*Name* Icu\_ActivationType

ICU\_RISING\_

ICU\_FALLING\_

*Description* Definition of the type of activation of an ICU channel.

ICU\_BOTH\_

*Kind* Enumeration

**[SWS\_Icu\_00289]**⌈

*Range*

*Available* 

<span id="page-30-1"></span>⌋()

*via* Icu.h

**8.2.6 Icu\_ValueType**

*Name* Icu\_ValueType

*Range* 0 ... <width of the

timer register> --

**[SWS\_Icu\_00290]**⌈

*Kind* Type

*from* uint

*via* Icu.h

*Derived* 

*Available* 

⌋()

⌋()

32 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

<span id="page-31-0"></span>**8.2.7 Icu\_DutyCycleType**

*Name* Icu\_DutyCycleType

ActiveTime

PeriodTime

*Type* Icu\_ValueType

*Type* Icu\_ValueType

may be implemented to have values 1..xyz.

*Comment* This shall be the coherent active-time measured on a channel

*Comment* This shall be the coherent period-time measured on a channel

Implementation specific. This type shall be chosen in order to have the most

efficient implementation on a specific microcontroller platform.

Type, to abstract the return value of the service Icu\_GetTimestampIndex().Since circular buffer handling is supported and Icu\_GetTimestampIndex can return '0' as a legally true value ( not as an error according to ICU107 and ICU135), Icu\_IndexType

*Description* Type which shall contain the values, needed for calculating duty cycles.

**[SWS\_Icu\_00291]**⌈

*Elements*

<span id="page-31-1"></span>⌋()

*Kind* Structure

*Available via* Icu.h

**8.2.8 Icu\_IndexType**

*Name* Icu\_IndexType

**[SWS\_Icu\_00292]**⌈

*Kind* Type

*from* uint

*Range* -- --

*via* Icu.h

**[SWS\_Icu\_00293]**⌈

*Kind* Type

**8.2.9 Icu\_EdgeNumberType**

*Name* Icu\_EdgeNumberType

*Derived* 

*Description*

*Available* 

<span id="page-31-2"></span>⌋()

Implementation specific. This type shall be chosen in order to have the most

efficient implementation on a specific microcontroller platform.

*Description* Type, to abstract the return value of the service Icu\_GetEdgeNumbers().

DETECT 0x00 Mode for detecting edges

MEASUREMENT 0x01 Mode for measuring different times between

COUNTER 0x03 Mode for counting edges on configurable edges

ICU\_MODE\_TIMESTAMP 0x02 Mode for capturing timer values on

various configurable edges

configurable edges

33 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

Time

Time

Period Time

TIME 0x00 The channel is configured for reading the elapsed Signal Low

TIME 0x01 The channel is configured for reading the elapsed Signal High

PERIOD\_ 0x02 The channel is configured for reading the elapsed Signal

*Derived* 

*Available* 

<span id="page-32-0"></span>⌋()

*Range*

*Available* 

<span id="page-32-1"></span>⌋()

*Range*

*via* Icu.h

**[SWS\_Icu\_00295]**⌈

*Kind* Enumeration

*from* uint

*Range* -- --

*via* Icu.h

**[SWS\_Icu\_00294]**⌈

*Kind* Enumeration

**8.2.10 Icu\_MeasurementModeType**

*Name* Icu\_MeasurementModeType

ICU\_MODE\_SIGNAL\_EDGE\_

ICU\_MODE\_SIGNAL\_

ICU\_MODE\_EDGE\_

*Description* Definition of the measurement mode type

**8.2.11 Icu\_SignalMeasurementPropertyType**

*Name* Icu\_SignalMeasurementPropertyType

ICU\_LOW\_

ICU\_HIGH\_

ICU\_

The channel is configured to read values which are needed for calculating the duty cycle (coherent Active and Period

34 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

*Parameters (in)* ConfigPtr Pointer to a selected configuration structure

const Icu\_ConfigType\* ConfigPtr

TIME

*Available* 

<span id="page-33-0"></span>⌋()

*Range*

*Available* 

⌋()

*via* Icu.h

**8.3.1 Icu\_Init**

*Syntax*

**[SWS\_Icu\_00191]**⌈

<span id="page-33-1"></span>**8.3 Function definitions**

*Service Name* Icu\_Init

*Service ID [hex]* 0x00

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*via* Icu.h

**[SWS\_Icu\_00296]**⌈

*Kind* Enumeration

ICU\_DUTY\_

**8.2.12 Icu\_TimestampBufferType**

*Name* Icu\_TimestampBufferType

ICU\_LINEAR\_

ICU\_CIRCULAR\_

*Description* Definition of the timestamp measurement property type

<span id="page-33-2"></span>This is a list of functions provided for upper layer modules.

void Icu\_Init (

)

CYCLE 0x03

*Description* Definition of the measurement property type

Time).

BUFFER 0x00 The buffer will just be filled once

BUFFER 0x01 After reaching the end of the buffer, the driver restarts at the beginning of the buffer

35 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Icu.h

SRS\_SPAL\_12057, SRS\_SPAL\_12461)

register.⌋ (SRS\_SPAL\_12461)

driver implementation:

(SRS\_SPAL\_12461)

channels.⌋ ()

(SRS\_SPAL\_12057, SRS\_Icu\_12407)

⌋()

*Description* This function initializes the driver.

**[SWS\_Icu\_00297]** ⌈The function Icu\_Init shall be non re-entrant.⌋ ()

**[SWS\_Icu\_00006]** ⌈The function Icu\_Init shall initialize all relevant registers of the configured hardware with the values of the structure referenced by the parameter ConfigPtr. ⌋ (SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00101,

The following rules regarding initialization of controller registers shall apply to this

 **[SWS\_Icu\_00051]** ⌈If the hardware allows for only one usage of the register, the driver module implementing that functionality is responsible for initializing the

**[SWS\_Icu\_00052]** ⌈If the register can affect several hardware modules and if it is

 **[SWS\_Icu\_00053]** ⌈If the register can affect several hardware modules and if it is not an I/O register it shall be initialized by the MCU driver.⌋ (SRS\_SPAL\_12461)

**[SWS\_Icu\_00128]** ⌈One-time writable registers that require initialization directly

**[SWS\_Icu\_00129]** ⌈All other registers shall be initialized by the startup code.⌋

**[SWS\_Icu\_00061]** ⌈The function Icu\_Init shall disable all notifications.⌋

**[SWS\_Icu\_00121]** ⌈The function Icu\_Init shall disable the wakeup-capability of all

after reset shall be initialized by the start-up code.⌋ (SRS\_SPAL\_12461)

an I/O register it shall be initialized by the PORT driver.⌋ (SRS\_SPAL\_12461)

**[SWS\_Icu\_00298]** ⌈The function Icu\_Init initializes the driver.⌋ ()

36 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**[SWS\_Icu\_00040]** ⌈The function Icu\_Init shall set all used ICU channels to status

**[SWS\_Icu\_00060]** ⌈The function Icu\_Init shall set the module mode to

The Icu module's environment shall not call Icu\_Init during a running operation (e.

**[SWS\_Icu\_00220]** ⌈If development error detection for the ICU module is enabled and the function Icu\_Init is called when the ICU driver and hardware are already

**[SWS\_Icu\_00138]** ⌈The initialization function of this module shall always have a pointer as a parameter, even though for Variant PC no configuration set shall be

given. Instead a NULL pointer shall be passed to the initialization function.⌋ ()

void Icu\_DeInit (

void

*Description* This function de-initializes the ICU module.

)

<span id="page-35-0"></span>Note: Parameter checking for the initialization function is specified within BSW General.

**[SWS\_Icu\_00054]** ⌈The function Icu\_Init shall only set the resources that are configured in the configuration file (including clearing of pending interrupt flags).

g. timestamp measurement or edge counting).⌋ (SRS\_SPAL\_12125)

initialized, the function Icu\_Init shall raise development error

ICU\_E\_ALREADY\_INITIALIZED and return without any action.⌋ ()

ICU\_IDLE.⌋ (SRS\_SPAL\_12057, SRS\_Icu\_12407)

ICU\_MODE\_NORMAL.⌋ (SRS\_SPAL\_12057)

**8.3.2 Icu\_DeInit**

**[SWS\_Icu\_00193]**⌈

*Syntax*

*Service Name* Icu\_DeInit

*Service ID [hex]* 0x01

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

37 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**[SWS\_Icu\_00036]** ⌈The function Icu\_DeInit shall set the state of the peripherals

**[SWS\_Icu\_00300]** ⌈Values of registers which are not writeable are excluded from

**[SWS\_Icu\_00091]** ⌈The function Icu\_DeInit shall influence only the peripherals which are allocated by static configuration and/or the runtime configuration set

**[SWS\_Icu\_00037]** ⌈The function Icu\_DeInit shall disable all used interrupts and

**[SWS\_Icu\_00152]** ⌈The Icu module's environment shall not call Icu\_DeInit during

a running operation (e. g. timestamp measurement or edge counting)⌋ ()

**[SWS\_Icu\_00092]** ⌈The function Icu\_DeInit shall be pre compile time configurable by configuration parameter IcuDeInitApi.⌋ (SRS\_BSW\_00410,

**[SWS\_Icu\_00221]** ⌈A re-initialization of the ICU module by executing the Icu\_Init() function requires a de-initialization before by executing the

**[SWS\_Icu\_00299]** ⌈Icu\_DeInit operation is Non re-entrant.⌋ ()

Icu\_Init has not been called. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00406)

**[SWS\_Icu\_00301]** ⌈The function Icu\_DeInit shall be configurable ON/OFF by

**[SWS\_Icu\_00385]** ⌈If development error detection for the Icu module is enabled: This function shall raise development error ICU\_E\_UNINIT when the function

used by configuration as the same after power on reset.⌋ (SRS\_SPAL\_12163,

*Available via* Icu.h

setting the state by the function Icu\_DeInit.⌋ ()

passed by the previous call of Icu\_Init().⌋ ()

notifications.⌋ (SRS\_BSW\_00336, SRS\_SPAL\_12163)

configuration parameter IcuDeInitApi.⌋ ()

Icu\_DeInit() function.⌋ ()

⌋()

SRS\_Icu\_12429)

SRS\_BSW\_00171)

38 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**[SWS\_Icu\_00008]** ⌈The function Icu\_SetMode shall set the operation mode to the given mode parameter. The function Icu\_SetMode shall set the operation mode to the given mode parameter. This function influences the functionality of the ICU channels. Therefore the mode switching of the module shall be compatible to the

overall state of the ECU.⌋ (SRS\_SPAL\_12067, SRS\_SPAL\_12169, SRS\_Icu\_12370)

This function influences the functionality of the ICU channels. Therefore the mode

configurable by the configuration parameter IcuSetModeApi.⌋ (SRS\_BSW\_00410,

switching of the module shall be compatible to the overall state of the ECU.⌋ ()

**[SWS\_Icu\_00095]** ⌈The function Icu\_SetMode shall be pre-compile time

**[SWS\_Icu\_00302]** ⌈The function Icu\_SetMode shall be non re-entrant.

ICU\_MODE\_NORMAL: Normal operation, all used interrupts are enabled according to the notification requests. ICU\_MODE\_SLEEP: Reduced power mode. In sleep mode only those notifications are available which are

<span id="page-37-0"></span>**8.3.3 Icu\_SetMode**

**[SWS\_Icu\_00194]**⌈

*[hex]* 0x02

*(in)* Mode

*(inout)* None

*(out)* None

*Return value* None

*Available via* Icu.h

SRS\_BSW\_00171)

*Description* This function sets the ICU mode.

*Name* Icu\_SetMode

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

void Icu\_SetMode ( Icu\_ModeType Mode

configured as wakeup capable.

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

39 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**[SWS\_Icu\_00013]** ⌈The function Icu\_DisableWakeup shall disable the wakeup

*Description* This function disables the wakeup capability of a single ICU channel.

**[SWS\_Icu\_00303]** ⌈The function Icu\_SetMode shall be configurable ON/OFF by

**[SWS\_Icu\_00125]** ⌈If development error detection is enabled for the module Icu the function Icu\_SetMode shall check the parameter Mode and shall raise the error ICU\_E\_PARAM\_MODE if the parameter Mode is not within the allowed range set in

**[SWS\_Icu\_00133]** ⌈This service can be called during running operations. If so, an ongoing operation that generates interrupts on a wakeup capable channel like e.g. time stamping or edge counting might lead to the ICU module not being able to properly enter sleep mode. This is then a system or ECU configuration issue not a

**[SWS\_Icu\_00386]** ⌈If development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](file:///D:/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/AUTOSAR_SWS_ICUDriver.doc#ICU_E_UNINIT) when the function

<span id="page-38-0"></span>Icu\_Init has not been called. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00406)

void Icu\_DisableWakeup ( Icu\_ChannelType Channel

*Parameters (in)* Channel Numeric identifier of the ICU channel

the configuration parameter IcuSetModeApi.⌋ ()

problem of this specification.⌋ (SRS\_SPAL\_12064)

the configuration.⌋ (SRS\_BSW\_00323)

**8.3.4 Icu\_DisableWakeup**

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Icu.h

*Sync/Async* Synchronous

*Service Name* Icu\_DisableWakeup

)

*Reentrancy* Reentrant (limited according to ICU050)

capability of a single ICU channel.⌋ (SRS\_Icu\_12408)

**[SWS\_Icu\_00195]**⌈

*Syntax*

⌋()

40 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**[SWS\_Icu\_00305]** ⌈The function Icu\_DisableWakeup shall disable the wakeup capability of a single ICU channel only for ICU channels configured statically as

**[SWS\_Icu\_00304]** ⌈The function Icu\_DisableWakeup shall be re-entrant.⌋ ()

**[SWS\_Icu\_00306]** ⌈The function Icu\_DisableWakeup shall be configurable

**[SWS\_Icu\_00024]** ⌈If development error detection is enabled: The function Icu\_DisableWakeup shall check the parameter Channel and shall raise

**[SWS\_Icu\_00059]** ⌈If development error detection is enabled: The function Icu\_DisableWakeup shall check the parameter Channel. The function

The settings done by this function are only relevant after the ICU\_MODE\_SLEEP is

development error ICU\_E\_PARAM\_CHANNEL if Channel is not within the allowed

Icu\_DisableWakeup shall raise development error ICU\_E\_PARAM\_CHANNEL if Channel is indexing an ICU channel statically not configured as wakeup capable.

**[SWS\_Icu\_00387]** ⌈If development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](file:///D:/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/AUTOSAR_SWS_ICUDriver.doc#ICU_E_UNINIT) when the function

<span id="page-39-0"></span>Icu\_Init has not been called. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00406)

void Icu\_EnableWakeup ( Icu\_ChannelType Channel

configurable by the configuration parameter IcuDisableWakeupApi.⌋

ON/OFF by the configuration parameter IcuDisableWakeupApi.

range set in the configuration.⌋ (SRS\_BSW\_00323)

**[SWS\_Icu\_00096]** ⌈The function Icu\_DisableWakeup shall be pre compile time

wakeup capable true.⌋ ()

set.⌋ ()

⌋ ()

**8.3.5 Icu\_EnableWakeup**

*Service ID [hex]* 0x04

*Sync/Async* Synchronous

*Service Name* Icu\_EnableWakeup

)

*Reentrancy* Reentrant (limited according to ICU050)

**[SWS\_Icu\_00196]**⌈

*Syntax*

(SRS\_BSW\_00410, SRS\_BSW\_00171)

41 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

*Parameters (in)* Channel Numeric identifier of the ICU channel

*Description* This function (re-)enables the wakeup capability of the given ICU channel.

**[SWS\_Icu\_00307]** ⌈The function Icu\_EnableWakeup shall be re-entrant.⌋ ()

**[SWS\_Icu\_00014]** ⌈The function Icu\_EnableWakeup shall re-enable the wakeup capability of a single ICU channel for the following ICU mode selection(s). This service is only feasible for ICU channels configured as wakeup capable true.

To make the selection effective a call of the function Icu\_SetMode, requesting the

**[SWS\_Icu\_00097]** ⌈The function Icu\_EnableWakeup shall be pre compile time configurable by configuration parameter IcuEnableWakeupApi.⌋

**[SWS\_Icu\_00308]** ⌈The function Icu\_EnableWakeup shall be configurable

Icu\_EnableWakeup shall check the parameter Channel and shall raise the error

Icu\_EnableWakeup shall raise the error ICU\_E\_PARAM\_CHANNEL if Channel is

**[SWS\_Icu\_00388]** ⌈If development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](file:///D:/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/AUTOSAR_SWS_ICUDriver.doc#ICU_E_UNINIT) when the function

mode ICU\_MODE\_SLEEP is required.⌋ (SRS\_Icu\_12408)

ON/OFF by configuration parameter IcuEnableWakeupApi.⌋ ()

ICU\_E\_PARAM\_CHANNEL if Channel is invalid.⌋ ()

**[SWS\_Icu\_00155]** ⌈If development error detection is enabled: The function

**[SWS\_Icu\_00156]** ⌈If development error detection is enabled: The function Icu\_EnableWakeup shall check the parameter Channel. The function

indexing an ICU channel statically not configured as wakeup capable.

<span id="page-40-0"></span>Icu\_Init has not been called. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00406)

(SRS\_BSW\_00410, SRS\_BSW\_00171)

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Icu.h

⌋()

⌋ ()

**8.3.6 Icu\_CheckWakeup**

42 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

function Icu\_CheckWakeup shall raise the development error ICU\_E\_UNINIT⌋ ()

**[SWS\_Icu\_00363]** ⌈If development error detection for the ICU module is enabled: if the function Icu\_CheckWakeup is called before the ICU module was initialized, the

**[SWS\_Icu\_00358]**⌈

*[hex]* 0x15

*(inout)* None

*(out)* None

*Return value* None

*Available via* Icu.h

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

Manager.⌋ ()

⌋()

*(in)*

*Service Name* Icu\_CheckWakeup

)

void Icu\_CheckWakeup (

*Reentrancy* Reentrant (limited according to ICU050)

channel wakeup event.

Wakeup Source

EcuM\_WakeupSourceType WakeupSource

Informatin on wakeup source to be checked. The associated ICU

channel can be determined from configuration data.

Checks if a wakeup capable ICU channel is the source for a wakeup event and calls the ECU state manager service EcuM\_SetWakeupEvent in case of a valid ICU

**[SWS\_Icu\_00359]** ⌈The function Icu\_CheckWakeup shall check if a wakeup

EcuM\_SetWakeupEvent to indicate a valid timer wakeup event to the ECU State

**[SWS\_Icu\_00360]** ⌈The function Icu\_CheckWakeup is only feasible, if

**[SWS\_Icu\_00361]** ⌈The ICU module's environment shall only use the re-entrant capability of the function Icu\_CheckWakeup if the ICU module's environment takes

**[SWS\_Icu\_00362]** ⌈The function Icu\_CheckWakeup shall be pre compile time configurable On/Off by the configuration parameter:

capable ICU channel is the source for a wakeup event and call

IcuReportWakeupSource is statically configured available.⌋ ()

care that there is no simultaneous usage of the same channel.⌋ ()

IcuWakeupFunctionalityApi⌋ ()

43 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**[SWS\_Icu\_00139]** ⌈The function Icu\_SetActivationCondition shall reset the

<span id="page-42-0"></span>**8.3.7 Icu\_SetActivationCondition**

*Service Name* Icu\_SetActivationCondition

)

*Reentrancy* Reentrant (limited according to ICU050)

Activation

*Description* This function sets the activation-edge for the given channel.

shall support channels which are configured for the following

IcuMeasurementMode (for details refer to [8.2.10\)](#page-32-0)

ICU\_MODE\_EDGE\_COUNTER⌋ (SRS\_BSW\_00410)

state for the given channel to ICU\_IDLE.⌋ ()

ICU\_MODE\_SIGNAL\_EDGE\_DETECT

**[SWS\_Icu\_00090]** ⌈The function Icu\_SetActivationCondition shall set the activation-edge according to Activation parameter for the given channel. This service

void Icu\_SetActivationCondition ( Icu\_ChannelType Channel, Icu\_ActivationType Activation

Channel Numeric identifier of the ICU channel

Type of activation (if supported by hardware)

ICU\_RISING\_EDGE

ICU\_FALLING\_EDGE

ICU\_BOTH\_EDGES

**[SWS\_Icu\_00197]**⌈

*Service ID [hex]* 0x05

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Icu.h

ICU\_MODE\_TIMESTAMP

*Sync/Async* Synchronous

*Syntax*

*Parameters (in)*

⌋()

44 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**[SWS\_Icu\_00009]** ⌈The function Icu\_DisableNotification shall disable the

**[SWS\_Icu\_00309]** ⌈The function Icu\_SetActivationCondition shall be re-

Icu\_SetActivationCondition shall check the parameter Channel and shall raise the error ICU\_E\_PARAM\_CHANNEL if Channel is not within the range set in the

Icu\_SetActivationCondition shall check the parameter Activation. The

ICU\_E\_PARAM\_ACTIVATION if Activation is invalid but only for the requested ICU

void Icu\_DisableNotification ( Icu\_ChannelType Channel

**[SWS\_Icu\_00159]** ⌈If development error detection is enabled the function

**[SWS\_Icu\_00043]** ⌈If development error detection is enabled the function

function Icu\_SetActivationCondition shall raise the error

entrant.⌋ ()

configuration.⌋ ()

channel.⌋ (SRS\_BSW\_00323)

<span id="page-43-0"></span>**8.3.8 Icu\_DisableNotification**

*Service ID [hex]* 0x06

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Icu.h

*Sync/Async* Synchronous

*Service Name* Icu\_DisableNotification

)

notification on the given channel.⌋ (SRS\_Icu\_12305)

*Reentrancy* Reentrant (limited according to ICU050)

*Parameters (in)* Channel Numeric identifier of the ICU channel

*Description* This function disables the notification of a channel.

**[SWS\_Icu\_00198]**⌈

*Syntax*

⌋()

45 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**[SWS\_Icu\_00311]** ⌈The function Icu\_EnableNotification shall be re-entrant.⌋

**[SWS\_Icu\_00310]** ⌈The function Icu\_DisableNotification shall be re-

**[SWS\_Icu\_00160]** ⌈If development error detection is enabled the function

ICU\_E\_PARAM\_CHANNEL if Channel is invalid (invalid identifier).⌋ ()

Icu\_Init has not been called. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00406)

Icu\_DisableNotification shall check the parameter Channel and shall raise the error

**[SWS\_Icu\_00389]** ⌈If development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](file:///D:/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/AUTOSAR_SWS_ICUDriver.doc#ICU_E_UNINIT) when the function

> void Icu\_EnableNotification ( Icu\_ChannelType Channel

entrant.⌋ ()

<span id="page-44-0"></span>**8.3.9 Icu\_EnableNotification**

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Icu.h

*Sync/Async* Synchronous

*Service Name* Icu\_EnableNotification

)

*Reentrancy* Reentrant (limited according to ICU050)

notification on the given channel.⌋ (SRS\_Icu\_12305)

*Parameters (in)* Channel Numeric identifier of the ICU channel

*Description* This function enables the notification on the given channel.

**[SWS\_Icu\_00010]** ⌈The function Icu\_EnableNotification shall enable the

**[SWS\_Icu\_00199]**⌈

*Syntax*

⌋()

()

46 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**[SWS\_Icu\_00030]** ⌈The function Icu\_GetInputState shall return the status of the

**[SWS\_Icu\_00313]** ⌈Icu\_GetInputState shall return Icu\_InputStateType which will have value ICU\_IDLE when no activation edge has been detected since

ICU\_ACTIVE: An activation edge has been detected

call of Icu\_GetInputState() or Icu\_Init().

ICU\_IDLE: No activation edge has been detected since the last

**[SWS\_Icu\_00161]** ⌈If development error detection is enabled the function

Icu\_Init has not been called. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00406)

<span id="page-45-0"></span>**8.3.10 Icu\_GetInputState**

*Service Name* Icu\_GetInputState

)

**[SWS\_Icu\_00200]**⌈

*[hex]* 0x08

*(inout)* None

*(out)* None

*Available via* Icu.h

*Return value* Icu\_Input-

StateType

IcuMeasurementMode shall be supported: ICU\_MODE\_SIGNAL\_EDGE\_DETECT

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

⌋()

the error ICU\_E\_PARAM\_CHANNEL if Channel is invalid (invalid identifier).⌋()

Icu\_InputStateType Icu\_GetInputState (

Icu\_ChannelType Channel

*Parameters (in)* Channel Numeric identifier of the ICU channel

*Description* This function returns the status of the ICU input.

the last call of Icu\_GetInputState() or Icu\_Init().⌋ ()

ICU input. Only channels which are configured for the following

*Reentrancy* Reentrant (limited according to ICU050)

Icu\_EnableNotification shall check the parameter Channel and shall raise

**[SWS\_Icu\_00390]** ⌈If development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](file:///D:/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/AUTOSAR_SWS_ICUDriver.doc#ICU_E_UNINIT) when the function

47 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

ICU\_MODE\_SIGNAL\_MEASUREMENT⌋ (SRS\_SPAL\_00157, SRS\_Icu\_12371)

**[SWS\_Icu\_00312]** ⌈The function Icu\_GetInputState shall be re-entrant.⌋ ()

Icu\_GetInputState shall return ICU\_ACTIVE for Edge Detection channels.⌋

ICU\_ACTIVE not until this measurement has completed and the driver is able to

**[SWS\_Icu\_00032]** ⌈Once the function Icu\_GetInputState has returned the status ICU\_ACTIVE, the function Icu\_GetInputState shall set the stored status

**[SWS\_Icu\_00122]** ⌈The function Icu\_GetInputState shall be pre compile time

**[SWS\_Icu\_00315]** ⌈The function Icu\_GetInputState shall be configurable

Icu\_GetInputState shall check the parameter Channel and shall raise the error

ICU\_E\_PARAM\_CHANNEL if Channel is invalid (invalid identifier or channel not

**[SWS\_Icu\_00391]** ⌈If development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](file:///D:/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/AUTOSAR_SWS_ICUDriver.doc#ICU_E_UNINIT) when the function

**[SWS\_Icu\_00031]** ⌈If an activation edge has been detected the function

**[SWS\_Icu\_00314]** ⌈For Signal Measurement a channel should be set to

configurable by the configuration parameter IcuGetInputStateApi.⌋

ON/OFF by the configuration parameter IcuGetInputStateApi.⌋ ()

configured for modes ICU\_MODE\_SIGNAL\_EDGE\_DETECT or

**[SWS\_Icu\_00162]** ⌈If development error detection is enabled the function

**[SWS\_Icu\_00049]** ⌈If development error detection is enabled the function

Icu\_GetInputState shall return ICU\_IDLE if an error is detected.

Icu\_Init has not been called. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00406)

to ICU\_IDLE until the next edge is detected.⌋ (SRS\_Icu\_12371)

provide useful information on the input signal.⌋ ()

(SRS\_BSW\_00410, SRS\_BSW\_00171)

ICU\_MODE\_SIGNAL\_MEASUREMENT)⌋ ()

⌋ (SRS\_SPAL\_12448, SRS\_BSW\_00369)

<span id="page-46-0"></span>**8.3.11 Icu\_StartTimestamp**

*Service Name* Icu\_StartTimestamp

**[SWS\_Icu\_00201]**⌈

(SRS\_Icu\_12371)

48 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

*Syntax*

void Icu\_StartTimestamp ( Icu\_ChannelType Channel, Icu\_ValueType\* BufferPtr,

Channel Numeric identifier of the ICU channel

BufferSize Size of the external buffer (number of entries)

checked in a reasonable way.

*(out)* BufferPtr Pointer to the buffer-array where the timestamp values shall be

**[SWS\_Icu\_00317]** ⌈The function Icu\_StartTimestamp shall start the capturing of

timer values on the edges to an external buffer, at the beginning of the buffer. ⌋ ()

placed.

*Description* This function starts the capturing of timer values on the edges.

Notification interval (number of events). This parameter can not be

uint16 BufferSize, uint16 NotifyInterval

*Reentrancy* Reentrant (limited according to ICU050)

)

Notify Interval

*Sync/Async* Asynchronous

*Service ID [hex]* 0x09

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*Return value* None

*Available via* Icu.h

49 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

Icu\_StartTimestamp shall check the parameter Channel and shall raise the error

**[SWS\_Icu\_00063]** ⌈The function Icu\_StartTimestamp shall start the capturing of

(rising / falling / both edges)⌋ (SRS\_BSW\_00410, SRS\_SPAL\_12063,

**[SWS\_Icu\_00316]** ⌈The function Icu\_StartTimestamp shall be re-entrant.⌋ ()

**[SWS\_Icu\_00065]** ⌈If linear buffer handling is configured, when the capture

**[SWS\_Icu\_00134]** ⌈The Icu module shall only call a notification function if a

**[SWS\_Icu\_00318]** ⌈The Icu module shall only call a notification function if the notification has been enabled by the call of Icu\_EnableNotification().⌋ ()

**[SWS\_Icu\_00320]** ⌈The Icu module shall only call a notification function if the

**[SWS\_Icu\_00066]** ⌈The function Icu\_StartTimeStamp shall only be available in

**[SWS\_Icu\_00098]** ⌈The function Icu\_StartTimestamp shall be pre-compile time

**[SWS\_Icu\_00321]** ⌈The function Icu\_StartTimestamp shall be configurable

ICU\_E\_PARAM\_CHANNEL if Channel is invalid (invalid identifier or channel not

**[SWS\_Icu\_00319]** ⌈The Icu module shall only call a notification function if

number of events specified by NotifyInterval has been captured. ⌋ ()

Measurement Mode "ICU\_MODE\_TIMESTAMP".⌋ (SRS\_Icu\_12430)

configurable by the configuration parameter: ICU\_TIMESTAMP\_API.⌋

ON/OFF by the configuration parameter: ICU\_TIMESTAMP\_API.⌋ ()

configured for mode ICU\_MODE\_TIMESTAMP).⌋ ()

**[SWS\_Icu\_00163]** ⌈If development error detection is enabled the function

**[SWS\_Icu\_00064]** ⌈If circular buffer handling is configured (for the given channel), when the capture functionality reaches the end of the buffer, the Icu module shall

functionality reaches the end of the buffer, the Icu module shall stop capturing timer

activated by the service [Icu\\_SetActivationCondition](#page-42-0)()

SRS\_SPAL\_12075, SRS\_Icu\_12430, SRS\_Icu\_12438)

timer values on the edges

values.⌋ (SRS\_Icu\_12456)

(SRS\_BSW\_00171)

start at the beginning of the buffer.⌋ ()

notification function is configured.⌋ ()

NotifyInterval is greater than "0".⌋ ()

50 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

*Description* This function stops the timestamp measurement of the given channel.

**[SWS\_Icu\_00067]** ⌈The function Icu\_StopTimestamp shall stop the timestamp

**[SWS\_Icu\_00354]** ⌈If development error detection is enabled and a notification

Icu\_StartTimestamp shall check the parameter NotifyInterval for validity

Icu\_StartTimestamp shall check the parameter BufferSize (check that size >

**[SWS\_Icu\_00392]** ⌈If development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](file:///D:/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/AUTOSAR_SWS_ICUDriver.doc#ICU_E_UNINIT) when the function

function has been configured for the addressed channel, the function

NotifyInterval is "0".⌋ ()

**8.3.12 Icu\_StopTimestamp**

*Service ID [hex]* 0x0a

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Icu.h

*Sync/Async* Synchronous

*Service Name* Icu\_StopTimestamp

)

*Reentrancy* Reentrant (limited according to ICU050)

measurement of the given channel.⌋ (SRS\_Icu\_12431)

**[SWS\_Icu\_00202]**⌈

*Syntax*

⌋()

⌋ (SRS\_SPAL\_12448)

and raise the error ICU\_E\_PARAM\_NOTIFY\_INTERVAL if the parameter

**[SWS\_Icu\_00108]** ⌈If development error detection is enabled the function

0). The function Icu\_StartTimestamp shall raise the error ICU\_E\_PARAM\_BUFFER\_SIZE if BufferSize is invalid (e.g. "0").

<span id="page-49-0"></span>Icu\_Init has not been called. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00406)

void Icu\_StopTimestamp ( Icu\_ChannelType Channel

*Parameters (in)* Channel Numeric identifier of the ICU channel

**[SWS\_Icu\_00322]** ⌈Icu\_StopTimestamp operation is Re-entrant.

51 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

Icu\_IndexType Icu\_GetTimestampIndex (

Icu\_ChannelType Channel

*Parameters (in)* Channel Numeric identifier of the ICU channel

In production mode the function Icu\_StopTimestamp shall not return an error

**[SWS\_Icu\_00165]** ⌈The function Icu\_StopTimestamp shall only be available in

**[SWS\_Icu\_00099]** ⌈The function Icu\_StopTimestamp shall be pre-compile time configurable by the configuration parameter: IcuTimestampApi (see also chapter

10.2.4. Configuration of optional API services)⌋ (SRS\_BSW\_00410, SRS\_BSW\_00171)

development error ICU\_E\_PARAM\_CHANNEL if Channel is invalid (invalid identifier or

**[SWS\_Icu\_00323]** ⌈The function Icu\_StopTimestamp shall be configurable

**[SWS\_Icu\_00166]** ⌈The function Icu\_StopTimestamp shall raise runtime error ICU\_E\_NOT\_STARTED if Channel is not active (has not started or is already

**[SWS\_Icu\_00393]** ⌈If development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](file:///D:/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/AUTOSAR_SWS_ICUDriver.doc#ICU_E_UNINIT) when the function

**[SWS\_Icu\_00164]** ⌈If development error detection is enabled the function Icu\_StopTimestamp shall check the parameter Channel and shall raise

channel not configured for mode ICU\_MODE\_TIMESTAMP)⌋ ()

ON/OFF by the configuration parameter: IcuTimestampApi.⌋ ()

Icu\_Init has not been called. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00406)

when the Channel is not active (has not started or has already stopped).⌋ ()

Measurement Mode: ICU\_MODE\_TIMESTAMP.⌋ ()

stopped).⌋()

<span id="page-50-0"></span>**8.3.13 Icu\_GetTimestampIndex**

*Service Name* Icu\_GetTimestampIndex

)

*Reentrancy* Reentrant (limited according to ICU050)

**[SWS\_Icu\_00203]**⌈

*Service ID [hex]* 0x0b

*Parameters (inout)* None

*Sync/Async* Synchronous

*Syntax*

52 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**[SWS\_Icu\_00394]** ⌈If development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](file:///D:/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/AUTOSAR_SWS_ICUDriver.doc#ICU_E_UNINIT) when the function

*Return value* Icu\_IndexType Abstract return type to cover different microcontrollers.

*Description* This function reads the timestamp index of the given channel.

**[SWS\_Icu\_00071]** ⌈The function Icu\_GetTimestampIndex shall read the

**[SWS\_Icu\_00324]** ⌈The function Icu\_GetTimestampIndex shall be re-entrant.⌋ ()

**[SWS\_Icu\_00135]** ⌈The function Icu\_GetTimestampIndex shall return "0" in case the service is called before Icu\_StartTimestamp() (no buffer is defined in this

**[SWS\_Icu\_00170]** ⌈The function Icu\_GetTimestampIndex shall only be available

**[SWS\_Icu\_00100]** ⌈The function Icu\_GetTimestampIndex shall be pre compile

**[SWS\_Icu\_00325]** ⌈The function Icu\_GetTimestampIndex shall be configurable

time configurable by the configuration parameter: IcuTimestampApi⌋

**[SWS\_Icu\_00169]** ⌈If development error detection is enabled the function

**[SWS\_Icu\_00107]** ⌈If development error detection is enabled the function

Icu\_GetTimestampIndex shall return "0" if an error is detected.

Icu\_Init has not been called. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00406)

Icu\_GetTimestampIndex shall check the parameter Channel. If Channel is

ICU\_MODE\_TIMESTAMP), the function Icu\_GetTimestampIndex shall raise

ON/OFF by the configuration parameter: IcuTimestampApi.⌋ ()

invalid (invalid identifier or channel not configured for mode

development error ICU\_E\_PARAM\_CHANNEL.⌋ ()

timestamp index of the given channel, which is the next to be written.⌋

in Measurement Mode ICU\_MODE\_TIMESTAMP.⌋ ()

(SRS\_BSW\_00410, SRS\_BSW\_00171)

⌋ (SRS\_SPAL\_12448)

*Parameters (out)* None

*Available via* Icu.h

(SRS\_Icu\_12453)

case). ⌋ ()

⌋()

53 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**[SWS\_Icu\_00395]** ⌈If development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](file:///D:/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/AUTOSAR_SWS_ICUDriver.doc#ICU_E_UNINIT) when the function

<span id="page-52-0"></span>**8.3.14 Icu\_ResetEdgeCount**

*Service ID [hex]* 0x0c

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Icu.h

(SRS\_BSW\_00410, SRS\_BSW\_00171)

ICU\_E\_PARAM\_CHANNEL.⌋ ()

*Sync/Async* Synchronous

*Service Name* Icu\_ResetEdgeCount

)

*Reentrancy* Reentrant (limited according to ICU050)

counted edges to zero.⌋ (SRS\_Icu\_12439, SRS\_Icu\_13100)

*Parameters (in)* Channel Numeric identifier of the ICU channel

*Description* This function resets the value of the counted edges to zero.

**[SWS\_Icu\_00072]** ⌈The function Icu\_ResetEdgeCount shall reset the value of the

**[SWS\_Icu\_00326]** ⌈The function Icu\_ResetEdgeCount shall be re-entrant.⌋ ()

**[SWS\_Icu\_00327]** ⌈The function Icu\_ResetEdgeCount shall be configurable

Icu\_ResetEdgeCount shall check the parameter Channel. If Channel is invalid (invalid identifier or channel not configured for mode ICU\_MODE\_EDGE\_COUNTER),

configurable by the configuration parameter ICU\_EDGE\_COUNT\_API.⌋

ON/OFF by the configuration parameter: ICU\_EDGE\_COUNT\_API.⌋ ()

Icu\_Init has not been called. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00406)

then Icu\_ResetEdgeCount shall raise development error

**[SWS\_Icu\_00171]** ⌈If development error detection is enabled the function

**[SWS\_Icu\_00101]** ⌈The function Icu\_ResetEdgeCount shall be pre-compile time

void Icu\_ResetEdgeCount ( Icu\_ChannelType Channel

**[SWS\_Icu\_00204]**⌈

*Syntax*

⌋()

54 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

<span id="page-53-0"></span>**8.3.15 Icu\_EnableEdgeCount**

*Service ID [hex]* 0x0d

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Icu.h

(SRS\_BSW\_00410, SRS\_BSW\_00171)

*Sync/Async* Synchronous

*Service Name* Icu\_EnableEdgeCount

)

of edges of the given channel.⌋ (SRS\_Icu\_12432)

*Note: This service does not do the real counting itself.*

*Reentrancy* Reentrant (limited according to ICU050)

*Parameters (in)* Channel Numeric identifier of the ICU channel

*Description* This function enables the counting of edges of the given channel.

**[SWS\_Icu\_00078]** ⌈The function Icu\_EnableEdgeCount shall enable the counting

**[SWS\_Icu\_00073]** ⌈The function Icu\_EnableEdgeCount shall only count the

**[SWS\_Icu\_00074]** ⌈The function Icu\_EnableEdgeCount shall be available for

**[SWS\_Icu\_00328]** ⌈The function Icu\_EnableEdgeCount shall be re-entrant.⌋ ()

**[SWS\_Icu\_00329]** ⌈The function Icu\_EnableEdgeCount shall be configurable

**[SWS\_Icu\_00102]** ⌈The function Icu\_EnableEdgeCount shall be pre-compile time

configured<sup>1</sup> edges (rising edge / falling edge / both edges).⌋ (SRS\_Icu\_12439)

each ICU channel in Measurement Mode "Edge Counter".⌋ (SRS\_Icu\_12439)

configurable by the configuration parameter ICU\_EDGE\_COUNT\_API⌋

On/Off by the configuration parameter: ICU\_EDGE\_COUNT\_API.⌋ ()

<sup>1</sup> Configured edge after the call of [Icu\\_Init\(](#page-33-2)) (default-edge) or [Icu\\_SetActivationCondition\(](#page-42-0)).

void Icu\_EnableEdgeCount ( Icu\_ChannelType Channel

**[SWS\_Icu\_00205]**⌈

*Syntax*

⌋()

55 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

*Description* This function enables / re-enables the detection of edges of the given channel.

**[SWS\_Icu\_00365]** ⌈The function Icu\_EnableEdgeDetection shall enable the

**[SWS\_Icu\_00366]** ⌈The function Icu\_EnableEdgeDetection shall only detect the

**[SWS\_Icu\_00367]** ⌈The function Icu\_EnableEdgeDetection shall be available

**[SWS\_Icu\_00172]** ⌈If development error detection is enabled, the function

then the function Icu\_EnableEdgeCount shall raise development error

Icu\_Init has not been called. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00406)

void Icu\_EnableEdgeDetection ( Icu\_ChannelType Channel

ICU\_E\_PARAM\_CHANNEL.⌋ ()

<span id="page-54-0"></span>**8.3.16 Icu\_EnableEdgeDetection**

*Service Name* Icu\_EnableEdgeDetection

)

detection of edges for the given channel.⌋ ()

configured edges (rising edge / falling edge / both edges).⌋ ()

for each ICU Channel in Measurement Mode "Edge Detection".⌋ ()

*Reentrancy* Reentrant (limited according to ICU050)

*Parameters (in)* Channel Numeric identifier of the ICU channel

**[SWS\_Icu\_00364]**⌈

*Service ID [hex]* 0x16

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Icu.h

*Sync/Async* Synchronous

*Syntax*

⌋()

Icu\_EnableEdgeCount shall check the parameter Channel. If Channel is invalid (invalid identifier or channel not configured for mode ICU\_MODE\_EDGE\_COUNTER),

**[SWS\_Icu\_00396]** ⌈If development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](file:///D:/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/AUTOSAR_SWS_ICUDriver.doc#ICU_E_UNINIT) when the function

56 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

*Description* This function disables the detection of edges of the given channel.

**[SWS\_Icu\_00368]** ⌈The function Icu\_EnableEdgeDetection shall be re-

**[SWS\_Icu\_00369]** ⌈The function Icu\_EnableEdgeDetection shall be pre-

configurable ON/OFF by the configuration parameter: IcuEdgeDetectApi.⌋ ()

Icu\_EnableEdgeDetection shall check the parameter Channel. If Channel is

**[SWS\_Icu\_00397]** ⌈If development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](file:///D:/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/AUTOSAR_SWS_ICUDriver.doc#ICU_E_UNINIT) when the function

> void Icu\_DisableEdgeDetection ( Icu\_ChannelType Channel

**[SWS\_Icu\_00370]** ⌈The function Icu\_EnableEdgeDetection shall be

**[SWS\_Icu\_00371]** ⌈If development error detection is enabled; the function

invalid (invalid identifier or channel not configured for mode ICU\_MODE\_SIGNAL\_EDGE\_DETECT), then the function Icu\_EnableEdgeDetection shall raise development error

Icu\_Init has not been called. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00406)

ICU\_E\_PARAM\_CHANNEL.⌋ ()

<span id="page-55-0"></span>**8.3.17 Icu\_DisableEdgeDetection**

*Service Name* Icu\_DisableEdgeDetection

)

*Reentrancy* Reentrant (limited according to ICU050)

*Parameters (in)* Channel Numeric identifier of the ICU channel

**[SWS\_Icu\_00377]**⌈

*Service ID [hex]* 0x17

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Icu.h

*Sync/Async* Synchronous

*Syntax*

compile time configurable by the configuration parameter IcuEdgeDetectApi.⌋ ()

entrant.⌋ ()

57 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**[SWS\_Icu\_00372]** ⌈The function Icu\_DisableEdgeDetection shall disable the

**[SWS\_Icu\_00373]** ⌈The function Icu\_DisableEdgeDetection shall be re-

**[SWS\_Icu\_00374]** ⌈The function Icu\_DisableEdgeDetection shall be pre-

**[SWS\_Icu\_00375]** ⌈The function Icu\_DisableEdgeDetection shall be

**[SWS\_Icu\_00376]** ⌈If development error detection is enabled the function

invalid (invalid identifier or channel not configured for mode

shall raise development error ICU\_E\_PARAM\_CHANNEL.⌋ ()

**8.3.18 Icu\_DisableEdgeCount**

*Service Name* Icu\_DisableEdgeCount

)

*Reentrancy* Reentrant (limited according to ICU050)

*Parameters (in)* Channel Numeric identifier of the ICU channel

**[SWS\_Icu\_00206]**⌈

*Service ID [hex]* 0x0e

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Sync/Async* Synchronous

*Syntax*

<span id="page-56-0"></span>Icu\_Init has not been called. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00406)

void Icu\_DisableEdgeCount ( Icu\_ChannelType Channel

configurable ON/OFF by the configuration parameter IcuEdgeDetectApi⌋ ()

Icu\_DisableEdgeDetection shall check the parameter Channel. If Channel is

ICU\_MODE\_SIGNAL\_EDGE\_DETECT), the function Icu\_DisableEdgeDetection

**[SWS\_Icu\_00398]** ⌈If development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](file:///D:/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/AUTOSAR_SWS_ICUDriver.doc#ICU_E_UNINIT) when the function

compile time configurable by the configuration parameter IcuEdgeDetectApi⌋ ()

detection of edges of the given channel⌋ ()

⌋()

entrant.⌋ ()

58 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

*Description* This function disables the counting of edges of the given channel.

**[SWS\_Icu\_00079]** ⌈The function Icu\_DisableEdgeCount shall disable the

**[SWS\_Icu\_00330]** ⌈The function Icu\_DisableEdgeCount shall be re-entrant. To reset the edge counter, the service Icu\_ResetEdgeCount() is available.⌋ ()

**[SWS\_Icu\_00103]** ⌈The function Icu\_DisableEdgeCount shall be pre-compile

**[SWS\_Icu\_00331]** ⌈The function Icu\_DisableEdgeCount shall be configurable

ICU\_MODE\_EDGE\_COUNTER), the function Icu\_DisableEdgeCount shall raise

**[SWS\_Icu\_00399]** ⌈If development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](file:///D:/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/AUTOSAR_SWS_ICUDriver.doc#ICU_E_UNINIT) when the function

Icu\_EdgeNumberType Icu\_GetEdgeNumbers (

time configurable by the configuration parameter IcuEdgeCountApi.⌋

**[SWS\_Icu\_00173]** ⌈If development error detection is enabled the function Icu\_DisableEdgeCount shall check the parameter Channel. If Channel is

ON/OFF by the configuration parameter IcuEdgeCountApi.⌋ ()

invalid (invalid identifier or channel not configured for mode

Icu\_Init has not been called. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00406)

Icu\_ChannelType Channel

*Parameters (in)* Channel Numeric identifier of the ICU channel

development error ICU\_E\_PARAM\_CHANNEL.⌋ ()

counting of edges of the given channel.⌋ (SRS\_Icu\_12433)

*Available via* Icu.h

(SRS\_BSW\_00410, SRS\_BSW\_00171)

<span id="page-57-0"></span>**8.3.19 Icu\_GetEdgeNumbers**

*Service Name* Icu\_GetEdgeNumbers

)

*Reentrancy* Reentrant (limited according to ICU050)

**[SWS\_Icu\_00207]**⌈

*Service ID [hex]* 0x0f

*Parameters (inout)* None

*Sync/Async* Synchronous

*Syntax*

⌋()

Abstract return type to cover different

microcontrollers.

**[SWS\_Icu\_00080]** ⌈The function Icu\_GetEdgeNumbers shall read the number of

counted edges after the last call of Icu\_ResetEdgeCount().⌋ (SRS\_Icu\_12434)

**[SWS\_Icu\_00332]** ⌈The function Icu\_GetEdgeNumbers shall be re-entrant.⌋ ()

**[SWS\_Icu\_00333]** ⌈The function Icu\_GetEdgeNumbers shall be configurable

Icu\_GetEdgeNumbers shall check the parameter Channel. If Channel is invalid (invalid identifier or channel not configured for mode ICU\_MODE\_EDGE\_COUNTER),

configurable by the configuration parameter: ICU\_EDGE\_COUNT\_API⌋

ON/OFF by the configuration parameter: ICU\_EDGE\_COUNT\_API.⌋ ()

the function Icu\_GetEdgeNumbers shall raise development error

Icu\_GetEdgeNumbers shall return "0" if an error is detected.⌋()

Icu\_Init has not been called. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00406)

**[SWS\_Icu\_00174]** ⌈If development error detection is enabled, the function

**[SWS\_Icu\_00175]** ⌈If development error detection is enabled the function

**[SWS\_Icu\_00400]** ⌈If development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](file:///D:/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/AUTOSAR_SWS_ICUDriver.doc#ICU_E_UNINIT) when the function

**[SWS\_Icu\_00104]** ⌈The function Icu\_GetEdgeNumbers shall be pre compile time

59 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

Icu\_ChannelType Channel

void Icu\_StartSignalMeasurement (

*Parameters (out)* None

*Available via* Icu.h

⌋()

*Return value* Icu\_EdgeNumber-

(SRS\_BSW\_00410, SRS\_BSW\_00171)

ICU\_E\_PARAM\_CHANNEL.⌋ ()

<span id="page-58-0"></span>**8.3.20 Icu\_StartSignalMeasurement**

*Service Name* Icu\_StartSignalMeasurement

)

**[SWS\_Icu\_00208]**⌈

*Syntax*

Type

*Description* This function reads the number of counted edges.

60 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

Icu\_StartSignalMeasurement shall check the parameter Channel. If Channel

*Service ID [hex]* 0x13

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Icu.h

occurs first after the call of this service.⌋ ()

state for the given channel to ICU\_IDLE.⌋ ()

IcuSignalMeasurementApi⌋ ()

IcuSignalMeasurementApi.⌋ ()

ICU\_E\_PARAM\_CHANNEL.⌋ ()

compile time configurable by the configuration parameter

configurable ON/OFF by the configuration parameter

ICU\_MODE\_SIGNAL\_MEASUREMENT), the function

is invalid (invalid identifier or channel not configured for mode

Icu\_StartSignalMeasurement shall raise development error

⌋()

entrant.⌋ ()

*Sync/Async* Asynchronous

*Reentrancy* Reentrant (limited according to ICU050)

*Parameters (in)* Channel Numeric identifier of the ICU channel

*Description* This function starts the measurement of signals.

**[SWS\_Icu\_00334]** ⌈The function Icu\_StartSignalMeasurement shall be re-

**[SWS\_Icu\_00140]** ⌈The function Icu\_StartSignalMeasurement shall start the measurement of signals beginning with the configured default start edge which

**[SWS\_Icu\_00141]** ⌈The function Icu\_StartSignalMeasurement shall only be

**[SWS\_Icu\_00146]** ⌈The function Icu\_StartSignalMeasurement shall reset the

**[SWS\_Icu\_00142]** ⌈The function Icu\_StartSignalMeasurement shall be pre-

**[SWS\_Icu\_00335]** ⌈The function Icu\_StartSignalMeasurement shall be

**[SWS\_Icu\_00176]** ⌈If development error detection is enabled, the function

available in Measurement Mode "ICU\_MODE\_SIGNAL\_MEASUREMENT".⌋ ()

61 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**[SWS\_Icu\_00401]** ⌈If development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](file:///D:/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/AUTOSAR_SWS_ICUDriver.doc#ICU_E_UNINIT) when the function

> void Icu\_StopSignalMeasurement ( Icu\_ChannelType Channel

*Description* This function stops the measurement of signals of the given channel.

**[SWS\_Icu\_00336]** ⌈The function Icu\_StopSignalMeasurement shall be Re-

**[SWS\_Icu\_00143]** ⌈The function Icu\_StopSignalMeasurement shall stop the

**[SWS\_Icu\_00144]** ⌈The function Icu\_StopSignalMeasurement shall only be

**[SWS\_Icu\_00145]** ⌈The function Icu\_StopSignalMeasurement shall be pre

available in Measurement Mode"ICU\_MODE\_SIGNAL\_MEASUREMENT"⌋ ()

Icu\_Init has not been called. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00406)

<span id="page-60-0"></span>**8.3.21 Icu\_StopSignalMeasurement**

*Service Name* Icu\_StopSignalMeasurement

)

*Reentrancy* Reentrant (limited according to ICU050)

measurement of signals of the given channel.⌋ ()

IcuSignalMeasurementApi⌋ ()

compile time configurable by the configuration parameter

*Parameters (in)* Channel Numeric identifier of the ICU channel

**[SWS\_Icu\_00209]**⌈

*Service ID [hex]* 0x14

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Icu.h

*Sync/Async* Synchronous

*Syntax*

⌋()

entrant.⌋ ()

62 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**[SWS\_Icu\_00337]** ⌈The function Icu\_StopSignalMeasurement shall be

**[SWS\_Icu\_00177]** ⌈If development error detection is enabled the function

is invalid (invalid identifier or channel not configured for mode

Icu\_Init has not been called. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00406)

shall raise development error ICU\_E\_PARAM\_CHANNEL.⌋ ()

Icu\_StopSignalMeasurement shall check the parameter Channel. If Channel

ICU\_MODE\_SIGNAL\_MEASUREMENT), the function Icu\_StopSignalMeasurement

**[SWS\_Icu\_00402]** ⌈If development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](file:///D:/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/AUTOSAR_SWS_ICUDriver.doc#ICU_E_UNINIT) when the function

Icu\_ValueType Icu\_GetTimeElapsed (

Icu\_ChannelType Channel

*Parameters (in)* Channel Numeric identifier of the ICU channel

*Description* This function reads the elapsed Signal Low Time for the given channel.

configurable ON/OFF by the configuration parameter

IcuSignalMeasurementApi.⌋ ()

<span id="page-61-0"></span>**8.3.22 Icu\_GetTimeElapsed**

*Service Name* Icu\_GetTimeElapsed

)

*Reentrancy* Reentrant (limited according to ICU050)

*Return value* Icu\_ValueType see Description

**[SWS\_Icu\_00210]**⌈

*Service ID [hex]* 0x10

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Icu.h

*Sync/Async* Synchronous

*Syntax*

63 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

Channel shall be checked by this service. If Channel is invalid (invalid identifier or channel not configured for mode ICU\_MODE\_SIGNAL\_MEASUREMENT), then the error

**[SWS\_Icu\_00338]** ⌈The function Icu\_GetTimeElapsed shall be re-entrant.⌋ ()

**[SWS\_Icu\_00081]** ⌈The function Icu\_GetTimeElapsed shall read the elapsed Signal Low Time for the given channel that is configured in Measurement Mode "Signal Measurement, Signal Low Time". The elapsed time is measured between a

falling edge and the consecutive rising edge of the channel.⌋ (SRS\_SPAL\_12063,

**[SWS\_Icu\_00082]** ⌈The function Icu\_GetTimeElapsed shall read the elapsed Signal High Time for the given channel that is configured in Measurement Mode "Signal Measurement, Signal High Time". The elapsed time is measured between a rising edge and the consecutive falling edge of the channel.⌋ (SRS\_SPAL\_12063,

**[SWS\_Icu\_00083]** ⌈The function Icu\_GetTimeElapsed shall read the elapsed Signal Period Time for the given channel that is configured in Measurement Mode "Signal Measurement, Signal Period Time". The elapsed time is measured between

**[SWS\_Icu\_00136]** ⌈The function Icu\_GetTimeElapsed shall return "0" in case no

**[SWS\_Icu\_00339]** ⌈The function Icu\_GetTimeElapsed shall return "0" in case the

**[SWS\_Icu\_00340]** ⌈The function Icu\_GetTimeElapsed shall return "0" in case a captured time was already returned once by this service and this service is called again (see

**[SWS\_Icu\_00105]** ⌈The function Icu\_GetTimeElapsed shall be pre compile time

**[SWS\_Icu\_00341]** ⌈The function Icu\_GetTimeElapsed shall be configurable

**[SWS\_Icu\_00178]** ⌈If development error detection is enabled, the parameter

ICU\_E\_PARAM\_CHANNEL shall be reported to the Default Error Tracer.⌋ ()

configurable by the configuration parameter IcuGetTimeElapsedApi.⌋

ON/OFF by the configuration parameter IcuGetTimeElapsedApi.⌋ ()

capturing of a requested time is ongoing and not finished (see [Figure 9.19](#page-89-0), letter "B")⌋ ()

consecutive rising (or falling) edges of the channel. The period start edge is

configurable.⌋ (SRS\_SPAL\_12063, SRS\_Icu\_12443)

requested time has been captured (see [Figure 9.19](#page-89-0), letter "A").⌋ ()

⌋()

SRS\_Icu\_12442)

SRS\_Icu\_12435)

[Figure 9.19](#page-89-0), letter "D")⌋ ()

(SRS\_BSW\_00410, SRS\_BSW\_00171)

64 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**[SWS\_Icu\_00137]** ⌈The function Icu\_GetDutyCycleValues shall return "0" in case no coherent active- and period time has been captured (similar to [Figure 9.19](#page-89-0), letter

**[SWS\_Icu\_00179]** ⌈If development error detection is enabled and an error is

<span id="page-63-0"></span>Icu\_Init has not been called. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00406)

void Icu\_GetDutyCycleValues ( Icu\_ChannelType Channel,

Icu\_DutyCycleType\* DutyCycleValues

shall be placed.

*Description* This function reads the coherent active time and period time for the given ICU

**[SWS\_Icu\_00342]** ⌈The function Icu\_GetDutyCycleValues shall be re-entrant. ⌋

coherent active time and period time for the given ICU Channel, if it is configured in Measurement Mode "Signal Measurement, Duty Cycle Values".⌋ (SRS\_Icu\_12436)

**[SWS\_Icu\_00084]** ⌈The function Icu\_GetDutyCycleValues shall read the

Pointer to a buffer where the results (high time and period time)

**[SWS\_Icu\_00403]** ⌈If development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](file:///D:/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/AUTOSAR_SWS_ICUDriver.doc#ICU_E_UNINIT) when the function

detected this service shall return "0".⌋ ()

**8.3.23 Icu\_GetDutyCycleValues**

*Service Name* Icu\_GetDutyCycleValues

)

*Reentrancy* Reentrant (limited according to ICU050)

*Parameters (in)* Channel Numeric identifier of the ICU channel

**[SWS\_Icu\_00211]**⌈

*Service ID [hex]* 0x11

*(inout)* None

*Return value* None

*Available via* Icu.h

*Parameters (out)* DutyCycle

Values

Channel.

*Sync/Async* Synchronous

*Syntax*

*Parameters* 

⌋()

()

"A").⌋ ()

65 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

Std\_VersionInfoType\* versioninfo

**[SWS\_Icu\_00343]** ⌈The function Icu\_GetDutyCycleValues shall return "0" in case the capturing of a requested high- and period time is ongoing and not finished (meant: the function shall return "0" until the first valid value has been captured and the captured value shall be stored until a new value is captured) (similar to [Figure](#page-89-0) 

**[SWS\_Icu\_00344]** ⌈The function Icu\_GetDutyCycleValues shall return "0" in case captured duty cycle values were already returned once by this service and this

**[SWS\_Icu\_00106]** ⌈The function Icu\_GetDutyCycleValues shall be pre compile time configurable by the configuration parameter IcuGetDutyCycleValuesApi.⌋

**[SWS\_Icu\_00345]** ⌈The function Icu\_GetDutyCycleValues shall be configurable

ON/OFF by the configuration parameter IcuGetDutyCycleValuesApi.⌋ ()

**[SWS\_Icu\_00180]** ⌈If development error detection is enabled: the function

**[SWS\_Icu\_00181]** ⌈If development error detection is enabled, the function

<span id="page-64-0"></span>Icu\_Init has not been called. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00406)

void Icu\_GetVersionInfo (

Icu\_GetDutyCycleValues shall check the parameter DutyCycleValues. If DutyCycleValues is invalid, the function Icu\_GetDutyCycleValues shall raise

**[SWS\_Icu\_00404]** ⌈If development error detection for the Icu module is enabled: This function shall raise development error [ICU\\_E\\_UNINIT](file:///D:/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SWS_ICUDriver_023/SVN/work/26_Standards/01_Sources/SVN/work/26_Standards/01_Sources/AUTOSAR_SWS_ICUDriver.doc#ICU_E_UNINIT) when the function

ICU\_MODE\_SIGNAL\_MEASUREMENT, Duty Cycle Values), the function

Icu\_GetDutyCycleValues shall check the parameter Channel. If Channel is

service is called again (similar to [Figure 9.19](#page-89-0), letter "D")⌋ ()

invalid (invalid identifier or channel not configured for mode

Icu\_GetDutyCycleValues shall raise development error

development error ICU\_E\_PARAM\_POINTER.⌋ ()

[9.19](#page-89-0), letter "B").⌋ ()

(SRS\_BSW\_00410, SRS\_BSW\_00171)

ICU\_E\_PARAM\_CHANNEL.⌋ ()

**8.3.24 Icu\_GetVersionInfo**

*Service Name* Icu\_GetVersionInfo

)

**[SWS\_Icu\_00212]**⌈

*Service ID [hex]* 0x12

*Sync/Async* Synchronous

*Syntax*

66 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_Icu\_00356]** ⌈If development error detection for the Icu module is enabled: The function Icu\_GetVersionInfo shall check the parameter versioninfo for not being NULL and shall raise the development error code ICU\_E\_PARAM\_VINFO if the

void Icu\_DisableNotificationAsync (

Icu\_ChannelType Channel

*Description* This function returns the version information of this module.

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* Icu.h

<span id="page-65-0"></span>**8.3.25 Icu\_DisableNotificationAsync**

*Service ID [hex]* 0x18

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Icu.h

*Sync/Async* Asynchronous

*Service Name* Icu\_DisableNotificationAsync

)

*Reentrancy* Reentrant (limited according to ICU050)

*Parameters (in)* Channel Numeric identifier of the ICU channel.

*Description* This function disables the notification of a channel.

⌋()

check fails.⌋ ()

**[SWS\_Icu\_91002]**⌈

*Syntax*

⌋()

67 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

This chapter defines all interfaces, which are required, in order to fulfill the core

<span id="page-66-0"></span>**8.3.26 Icu\_EnableNotificationAsync**

*Service Name* Icu\_EnableNotificationAsync

)

void Icu\_EnableNotificationAsync (

Icu\_ChannelType Channel

*Reentrancy* Non Reentrant Reentrant (limited according to ICU050)

*Parameters (in)* Channel Numeric identifier of the ICU channel.

*Description* This function enables the notification on the given channel.

<span id="page-66-4"></span>In this chapter, all interfaces required from other modules are listed.

Since the ICU is a driver module, it doesn't provide any callback functions for lower

**[SWS\_Icu\_91003]**⌈

*Service ID [hex]* 0x19

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Icu.h

<span id="page-66-1"></span>**8.4 Callback notifications**

<span id="page-66-2"></span>**8.5 Scheduled functions**

<span id="page-66-3"></span>**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

*API Function Header Description*

functionality of the module.

**[SWS\_Icu\_91001]**⌈

*Sync/Async* Asynchronous

*Syntax*

⌋()

layer modules.

None.

68 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**[SWS\_Icu\_00057]** ⌈A wakeup event occurs on a wakeup capable ICU channel.⌋

**[SWS\_Icu\_00228]** ⌈EcuM\_CheckWakeup shall be called within the Interrupt Service

Routine servicing the ICU channel wakeup event on wakeup-capable channel.⌋ ()

**[SWS\_Icu\_00229]** ⌈The ISR's, providing the wakeup events, shall be responsible

*File*

**8.6.2 Optional Interfaces**

*Header* 

EcuM.h

SRS\_BSW\_00410)

(SRS\_SPAL\_12069)

(SRS\_SPAL\_12069)

*File Description*

Error Det.h Service to report development errors.

EcuM.h Sets the wakeup event.

**[SWS\_Icu\_00055]** ⌈The static configuration parameter

for resetting the interrupt flags if required by hardware.⌋ ()

The service EcuM\_CheckWakeup will be called if all of the following are true:

IcuReportWakeupSource is set to "ON" ⌋ (SRS\_SPAL\_12069,

**[SWS\_Icu\_00056]** ⌈The module is in mode ICU\_MODE\_SLEEP⌋

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then this callout shall be called.

This chapter defines all interfaces which are required to fulfil an optional functionality

This function can be called to check the given wakeup sources. It will pass the argument to the integrator function EcuM\_CheckWakeupHook. It can also be called by the ISR of a wakeup source to set up the PLL and check other wakeup sources that may be connected to the same interrupt.

Det\_Report-

of the module.

Det\_Report-

EcuM\_- Check-Wakeup

EcuM\_Set-Wakeup-Event

⌋()

*API Function*

**[SWS\_Icu\_00213]**⌈

<span id="page-67-0"></span>⌋()

69 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

Icu\_SignalNotification\_<Channel> is not relevant for this module (In general

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The names of these kinds of

**[SWS\_Icu\_00119]** ⌈The ISRs shall reset the interrupt flags (if needed by hardware)

**[SWS\_Icu\_00018]** ⌈The Icu notification functions shall be configurable as function pointers within the initialization data structure (Icu\_ConfigType).⌋

**[SWS\_Icu\_00187]** ⌈The Icu module's notification functions shall have no parameters

*Reentrancy* Reentrancy of interface not relevant for this module. (in general it is in this case not

According to the last call of Icu\_EnableNotification, this notification function to be called if the requested signal edge (rising / falling / both edges) occurs (once per

void Icu\_SignalNotification\_<Channel> (

and call the corresponding notification functions.⌋ (SRS\_SPAL\_12129)

<span id="page-68-0"></span>**8.6.3 Configurable interfaces**

(SRS\_SPAL\_12056)

**[SWS\_Icu\_00214]**⌈

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

and no return value.⌋ (SRS\_BSW\_00359)

*Service Name* Icu\_SignalNotification\_<Channel>

void

reentrant).

edge).

it is in this case not re-entrant).⌋ ()

**[SWS\_Icu\_00348]** ⌈Re-entrancy of operation

*Available via* Icu\_Externals.h

)

*Sync/Async* Synchronous

interfaces are not fixed because they are configurable.

70 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

Icu\_TimestampNotification\_<Channel> is not relevant for this module (in

timestamps (Notification interval > 0) are acquired and if the notification has been

Icu\_TimestampNotification\_<Channel> if the number of requested

**[SWS\_Icu\_00021]** ⌈According to the last call of Icu\_EnableNotification(), the Icu module shall call the notification function Icu\_SignalNotification\_<Channel> if the

requested signal edge (rising / falling / both edges) occurs (once per edge).⌋

**[SWS\_Icu\_00044]** ⌈Only those edge notifications shall be provided, which are

the notification function Icu\_SignalNotification\_<Channel>.⌋ (SRS\_Icu\_12305)

void Icu\_TimestampNotification\_<Channel> (

*Reentrancy* Reentrancy of interface not relevant for this module. (in general it is in this case not

This notification to be called if the number of requested timestamps (Notification interval > 0) are acquired and if the notification has been enabled by the call of Icu\_

**[SWS\_Icu\_00042]** ⌈After a call of [Icu\\_DisableNotification](#page-43-0) , the Icu module shall not call

(SRS\_SPAL\_00157, SRS\_Icu\_12369)

**[SWS\_Icu\_00215]**⌈

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

⌋(SRS\_Icu\_12444)

*Available via* Icu\_Externals.h

supported by hardware.⌋ (SRS\_Icu\_12305)

*Service Name* Icu\_TimestampNotification\_<Channel>

void

reentrant).

EnableNotification().

**[SWS\_Icu\_00349]** ⌈Re-entrancy of the

general it is in this case not re-entrant).⌋ ()

**[SWS\_Icu\_00216]** ⌈The Icu module shall call the notification

enabled by the call of Icu\_EnableNotification().⌋ ()

)

*Sync/Async* Synchronous

71 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**[SWS\_Icu\_00217]** ⌈After a call of [Icu\\_DisableNotification](#page-43-0) the Icu module shall NOT

Icu\_TimestampNotification\_<Channel> depends on pre-processor switch

call the notification Icu\_TimestampNotification\_<Channel>.⌋ ()

**[SWS\_Icu\_00218]** ⌈The Icu module's notification

IcuTimestampApi⌋ ()

ICU Driver

ICU Driver

72 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

Used HW is configured according to referenced

Icu\_DeInit()

return()

configuration structure.

Figure 9.2: De-Initialization of the ICU driver

<span id="page-71-3"></span>**9.3 Check Wakeup Events**

a) All notifications are disabled. b) All used interrupts are disabled.

<span id="page-71-0"></span>**9 Sequence diagrams**

EcuM

Module operates in ICU\_MODE\_NORMAL

configuration structure.

Figure 9.1: Initialization of the ICU driver

<span id="page-71-2"></span>**9.2 Icu\_DeInit**

EcuM

a) All notifications are disabled. b) All used interrupts are disabled.

Used HW is configured according to referenced

return()

Icu\_Int(ConfigPtr)

<span id="page-71-1"></span>**9.1 Icu\_Init**

73 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

Note: The Sequence charts for the ICU can be found in the ECU State Manager

specification [\[10\]](#page-11-5)

EcuM Icu User (e.g. SW-C) Icu Driver

return()

Icu\_Init(ConfigPtr)

Module operates in Sleep mode Icu input signal #1 and #2 are on low level.

No notification for Channel #1 is called because of sleep mode.

Icu\_SetActivationCondition(Channel #1, ICU\_FALLING\_EDGE)

Icu\_SetActivationCondition(Channel #2, ICU\_RISING\_EDGE)

Icu\_EnableWakeup(Channel #2)

Icu\_EnableNotification(Channel #1)

Icu\_EnableNotification(Channel #2)

Icu\_SignalNotification\_Channel1(void)

Icu\_SignalNotification\_Channel2(void)

74 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

Figure 9.3: Enabled notifications in SLEEP mode

EcuM\_SetWakeupEvent(Channel #2)

EcuM\_SetWakeupEvent(Channel #2)

Icu\_CheckWakeup(Channel #2)

EcuM\_CheckWakeup(Channel #2)

Icu\_SetMode()

Icu\_SetMode(Mode:= ICU\_MODE\_NORMAL)

Icu\_CheckWakeup(Channel #2)

EcuM\_CheckWakeup(Channel #2)

Icu\_SetMode(ICU\_MODE\_SLEEP)

**Channel #2 Channel #1**

**Channel #2 Channel #1**

<span id="page-73-0"></span>**9.4 Icu\_SetMode**

ICU driver is initialized:

Falling edge notification

Rising edge notification

Wakeup event detected

b) Notifications are disabled c ) Channel #1, not wake up capable d) Channel #2, wake up capable e) ICU\_REPORT\_WAKEUP\_SOURCE = ON

a) Module operates in Mode ICU\_MODE\_NORMAL

75 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**Channel #2 Channel #1**

Figure 9.4: Disabled reporting of wakeup sources in SLEEP mode

ICU driver is initialized:

Falling edge notification

Rising edge notification

Rising edge notification

b) Notifications are disabled c ) Channel #1, not wake up capable d) Channel #2, wake up capable e) ICU\_REPORT\_WAKEUP\_SOURCE = OFF

a) Module operates in Mode ICU\_MODE\_NORMAL

**Channel #2 Channel #1**

ICU\_REPORT\_WAKEUP\_SOURCE == OFF

(void)

Module operates in Sleep mode

No notification for Channel #1 is called because of sleep mode.

Icu\_SignalNotification\_Channel1

Icu\_EnableNotification(Channel

Icu\_EnableNotification(Channel

Icu\_SignalNotification\_Channel2

EcuM\_CheckWakeup is not called because preprocessor switch

Icu\_SignalNotification\_Channel2

EcuM ICU User (e.g. SW-C) Icu Driver

Icu\_Init(ConfigPtr)

Icu input signal #1 and #2 are on low level.

Icu\_EnableWakeup(Channel #2)

Icu\_SetActivationCondition(Channel #2,

Icu\_SetActivationCondition(Channel #1,

ICU\_RISING\_EDGE)

ICU\_FALLING\_EDGE)

(void)

#2)

#1)

(void)

Icu\_SetMode(ICU\_MODE\_SLEEP)

76 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

Figure 9.5: Disabled edge notification in SLEEP mode

**Channel #2 Channel #1**

ICU driver is initialized:

Falling edge notification

Rising edge notification

Valid wakeup event detected

b) Notifications are disabled c ) Channel #1, not wake up capable d) Channel #2, wake up capable e) ICU\_REPORT\_WAKEUP\_SOURCE = ON

a) Module operates in Mode ICU\_MODE\_NORMAL

**Channel #2 Channel #1**

No rising-edge-notification for Channel #2 is called because this notification was disabled.

EcuM\_SetWakeupEvent(Channel#2)

EcuM\_SetWakeupEvent(Channel#2)

EcuM\_CheckWakeup(Channel#2)

Icu\_CheckWakeup(Channel#2)

Icu\_CheckWakeup(Channel#2)

EcuM\_CheckWakeup(Channel#2)

No notification for Channel #1 is called because of sleep mode.

Icu\_EnableNotification(Channel #2)

Icu\_EnableNotification(Channel #1)

Icu\_SetActivationCondition(Channel #1, ICU\_FALLING\_EDGE)

Icu\_SetActivationCondition(Channel #2, ICU\_RISING\_EDGE)

Icu\_EnableWakeup(Channel #2)

Icu\_SignalNotification\_Channel1(void)

Icu\_SignalNotification\_Channel2(void)

Icu\_DisableNotification(Channel #2)

Module operates in Sleep mode.

Icu\_SetMode(ICU\_MODE\_SLEEP)

EcuM ICU User (e.g. SW-C) Icu Driver

return()

Icu\_Init(ConfigPtr)

Icu input signal #1 and #2 are on low level.

77 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

Figure 9.6: Un-Enabled reporting of notifications in SLEEP mode

No rising-edge-notification for Channel #2 is called because this notification was NOT enabled.

EcuM\_SetWakeupEvent(Channel#2)

EcuM\_SetWakeupEvent(Channel#2)

Icu\_CheckWakeup(Channel#2)

EcuM\_CheckWakeup(Channel#2)

Icu\_SetMode(ICU\_MODE\_SLEEP)

Icu\_CheckWakeup(Channel#2)

EcuM\_CheckWakeup(Channel#2)

**Channel #2 Channel #1**

ICU driver is initialized:

Falling edge notification

Valid wakeup event detected

b) Notifications are disabled c ) Channel #1, not wake up capable d) Channel #2, wake up capable e) ICU\_REPORT\_WAKEUP\_SOURCE = ON

a) Module operates in Mode ICU\_MODE\_NORMAL

**Channel #2 Channel #1**

Module operates in Sleep mode

No notification for Channel #1 is called because of sleep mode.

EcuM ICU User Icu Driver

return()

Icu\_Init(&configPtr)

Icu input signal #1 and #2 are on low level.

Icu\_SetActivationCondition(Channel #1, ICU\_FALLING\_EDGE)

Icu\_SetActivationCondition(Channel #2, ICU\_RISING\_EDGE)

Icu\_EnableWakeup(Channel #2)

Icu\_SignalNotification\_Channel1(void)

Icu\_EnableWakeup(Channel #2)

Icu\_EnableNotification(Channel #1)

ICU User ICU Driver

Icu\_Init(ConfigPtr)

return()

Icu input signal #1 and #2 are on low level.

Icu\_EnableWakeup(Channel #1)

Icu\_EnableNotification(Channel

Icu\_EnableNotification(Channel

because of disabled wakeup for Channel #1: \* no wakeup-notification is called and also \* no rising edge notification is called

Icu\_SignalNotification\_Channel2

(void)

EcuM\_CheckWakeup(WakeupSource)

Module operates in Sleep mode.

Icu\_DisableWakeup(Channel #1)

Icu\_SetMode(ICU\_MODE\_SLEEP)

#2)

#1)

78 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**Channel #1**

**Channel #2**

<span id="page-77-0"></span>**9.5 Icu\_DisableWakeup**

a) Module operates in Mode ICU\_MODE\_NORMAL

d) Channel #1 notification in wake-up = disabled e) Channel #2 notification in wake-up = disabled f) ICU\_NOTIFY\_WAKEUP\_REASON = ON

Request for disableing the wake-up capability of ICU

Wakeup capability of ICU channel #1 will be disabled.

Figure 9.7: Disabling of wakeup-capabilities

b) Channel #1, wake up capable, default start edge = ICU\_RISING\_EDGE c ) Channel #2, wake up capable, default start edge = ICU\_RISING\_EDGE

ICU driver is initialized:

channel #1 is stored

Wake-up notification is called.

Rising edge notification

Ecu State Manager

ICU User ICU Driver

Icu input signal #1 and #2 are on low level.

Icu\_EnableNotification(Channel #1)

Icu\_EnableNotification(Channel #2)

because of disabled wakeup for Channel #1: \* no wakeup-notification is called and also \* no rising edge notification is called

the driver works a certain time in mode ICU\_MODE\_NORMAL

Icu\_SignalNotification\_Channel2

Icu\_SignalNotification\_Channel1

Module operates in Sleep mode.

After the previous valid wakeup,

(void)

Icu\_EnableWakeup(Channel #1)

Icu\_SetMode(ICU\_MODE\_SLEEP)

EcuM\_CheckWakeup(WakeupSource)

(void)

EcuM\_CheckWakeup(WakeupSource)

Icu\_EnableWakeup(Channel #2)

Icu\_SetMode(ICU\_MODE\_SLEEP)

Icu\_Init(ConfigPtr)

return()

79 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**Channel #1**

**Channel #1**

**Channel #2**

<span id="page-78-0"></span>**9.6 Icu\_EnableWakeup**

a) Module operates in Mode ICU\_MODE\_NORMAL

d) Channel #1 notification in wake-up = disabled e) Channel #2 notification in wake-up = disabled f) ICU\_NOTIFY\_WAKEUP\_REASON = ON

Request for enabling the wake-up capability of ICU

Wakeup capability of ICU channel #1 will be disabled.

b) Channel #1, wake up capable, default start edge = ICU\_RISING\_EDGE c ) Channel #2, wake up capable, default start edge = ICU\_RISING\_EDGE

ICU driver is initialized:

channel #2 is stored

Wake-up notification is called.

Wakeup notification is called.

Rising edge notification

Re-enable the wake-up capability of Channel #1.

Figure 9.8: Enabling of wakeup-capabilities

Rising edge notification

Ecu State Manager

80 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**Channel #1**

**Channel #1**

Figure 9.9: Setting up the activation condition for a channel

**Channel #1**

EcuM ICU User Icu Driver

return()

Icu\_Init(ConfigPtr)

Icu\_SignalNotification\_Channel1

Icu\_SignalNotification\_Channel1

Icu\_SignalNotification\_Channel1

Icu\_EnableNotification(Channel

Icu\_SignalNotification\_Channel1

(void)

(void)

ICU\_FALLING\_EDGE)

Icu\_SetActivationCondition(Channel #1,

(void)

#1)

()

ICU\_RISING\_EDGE)

Icu\_SetActivationCondition(Channel #1,

<span id="page-79-0"></span>**9.7 Icu\_SetActivationCondition**

ICU driver is initialized: Channel #1, wake up capable, default start edge = ICU\_BOTH\_EDGES

Rising edge notification

Falling edge notification

Falling edge notification

Rising edge notification

81 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**C hannel #1**

Figure 9.10: Disabling of the notification for a channel

**Channel #1 Channel #1**

EcuM ICU User ICU Driver ICU driver is initialized: Channel #1, wake up capable, default start edge = ICU\_BOTH\_EDGES

return()

Icu\_Init(ConfigPtr)

No Notifications are called.

Icu\_DisableNotification(Channel #1)

Icu\_SignalNotification\_Channel1()

Icu\_SignalNotification\_Channel1()

Icu\_EnableNotification(Channel #1)

<span id="page-80-0"></span>**9.8 Icu\_DisableNotification**

Falling Edge Notification

Rising Edge Notification

Disables all notifications for

this channel

EcuM ICU User ICU Driver Used HW is configured according to

return()

Icu\_Init(ConfigPtr)

ICU\_BOTH\_EDGES)

Icu\_SetActivationCondition(Channel,

(Channel)

Icu\_EnableNotification

Icu\_SetActivationCondition(Channel,

Icu\_SignalNotification\_<Channel>

Icu\_SignalNotification\_<Channel>

Icu\_SignalNotification\_<Channel>

Icu\_SignalNotification\_<Channel>

ICU\_RISING\_EDGE)

(void)

(void)

ICU\_FALLING\_EDGE)

Icu\_SetActivationCondition(Channel,

(void)

(void)

referenced configuration structure. All notifications are disabled.

82 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

Figure 9.11: Enabling of the edge-notification for a channel

<span id="page-81-0"></span>**9.9 Icu\_EnableNotification**

Falling Edge Notification

Rising Edge Notification

Rising Edge Notification

Falling Edge notification

EcuM ICU User ICU Driver

Icu\_SetActivationCondition(Channel,

(Channel)

Icu\_Init(ConfigPtr)

return()

ICU\_BOTH\_EDGES)

**When disabled, the user will not be informed about the 2 occured edges. This notification is discarded and not made up again, when the notification is re-enabled.**

Icu\_EnableNotification

Icu\_SignalNotification\_<Channel>

Icu\_SignalNotification\_<Channel>

(Channel)

Icu\_SignalNotification\_<Channel>

Icu\_SignalNotification\_<Channel>

Icu\_EnableNotification

Icu\_DisableNotification

(Channel)

(void)

(void)

Used HW is configured according to referenced configuration structure. All notifications are disabled.

Falling Edge Notification

Rising Edge Notification

Re-enabling of the edgenotification....

Falling Edge notification

Rising Edge Notification

83 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

(void)

(void)

No notification is called because of NULL-pointer

configuration.

84 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

Figure 9.12: Re-enabling of the notification for a channel

EcuM ICU User ICU Driver ICU driver is initialized:

Icu\_Init(ConfigPtr)

return()

Icu\_SetActivationCondition(Channel,

ICU\_FALLING\_EDGE)

a) Module operates in Mode ICU\_MODE\_NORMAL b) Notification function is configured as NULL-Pointer.

Icu input signal is on high level

Icu\_EnableNotification (Channel)

Icu\_GetInputState(Channel)

return(ICU\_ACTIVE)

Icu\_GetInputState(Channel)

return(ICU\_IDLE)

<span id="page-83-0"></span>**9.10Icu\_GetInputState**

Figure 9.13: Polling of the channel status

**C hannel #1**

**<sup>C</sup> hannel #1 Channel #1**

85 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

The following figure shall show the interactions between the different timestamp API-

**ISR**

capture value()

capture value()

capture value()

**ISR**

Interrupt()

Interrupt()

Interrupt()

**ISR**

EcuM ICU User Application Buffer ICU Driver :Hardware

Icu input signal is on high level ICU driver is initialized:

Icu\_StartTimestamp(Channel #1, \*BufferPtr, BufferSize,

NotifyInterval)

Icu\_Init(ConfigPtr)

return()

Icu\_SetActivationCondition(Channel #1, ICU\_FALLING\_EDGE)

Icu\_StopTimestamp(Channel #1)

Icu\_GetTimestampIndex(Channel #1)

return(3)

Figure 9.14: Overview of the timestamping functionality of the ICU driver

<span id="page-84-0"></span>**9.11Icu Timestamping**

services.

a) all notifications are disabled. b) all used interrupts are disabled.

t

t

86 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

The Timestamping in general is shown in the following figure:

0xFFFF

H igh

0

Low

Tim estam p Tim er

Figure 9.15: Timestamping overview

**Tim estam p Tim er**

> **Input Signal**

Input Signal Level

> H igh Low H igh Low H igh Low H igh Low

**C hannel #1**

**<sup>C</sup> hannel #1 Channel #1**

87 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

<span id="page-86-0"></span>**9.12Icu Edge Counting**

ICU driver is initialized: a) all notifications are disabled. b) all used interrupts are disabled.

Counter hasn't been reseted.

EcuM ICU User Global buffer ICU Driver :Hardware

Icu\_SetActivationCondition(Channel #1, ICU\_RISING\_EDGE)

Icu\_Init(ConfigPtr)

return()

Icu\_EnableEdgeCount(Channel #1)

return (3)

Icu\_GetEdgeNumbers(Channel #1)

Icu\_ResetEdgeCount(Channel #1)

return(0)

Figure 9.16: Inquire the number of counted edges

Icu\_GetEdgeNumbers(Channel #1)

Icu\_GetEdgeNumbers(Channel #1)

return(3)

Icu\_DisableEdgeCount(Channel #1)

Icu input signal is on high level

**ISR**

**ISR**

count edge()

count edge()

count edge()

**ISR**

Interrupt()

Interrupt()

Interrupt()

88 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**C hannel #1**

a) Measurement Mode within driver configuration = SignalMeasurement

Signal on Channel #1 is still on low level

Icu\_GetTimeElapsed(Channel #1)

return(0)

return(150)

Icu\_GetTimeElapsed(Channel #1)

Channel #1 has the following configuration:

b) Signal Measurement Property = LowTime

ICU driver is initialized.

EcuM ICU User ICU Driver

return()

Icu\_Init(ConfigPtr)

**150 ticks**

<span id="page-87-0"></span>**9.13Icu\_GetTimeElapsed**

Read the elapsed low time

Read again the elapsed low time

Figure 9.17: Inquire the elapsed level-time of a channel

Returns "0" because a) the signal is still low-level and b) there was no following rising

edge detected

**Channel #1**

**210 ticks**

**100 ticks**

**C hannel #1**

Icu\_GetTimeElapsed(Channel #1)

return(100)

return(210)

Icu\_GetTimeElapsed(Channel #1)

a) Measurement Mode within driver configuration = SignalMeasurement

EcuM ICU User ICU Driver

Channel #1 has the following configuration:

b) Signal Measurement Property = PeriodTime c ) Default Period Start edge = ICU\_FALLING\_EDGE

return()

Icu\_Init(ConfigPtr)

ICU driver is initialized.

Read the period time, started with a falling edge

Read the period time, started with a falling edge

Figure 9.18: Inquire the elapsed period time of a channel

89 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

90 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

The following example shows the exemplary behaviour before, while and after

**The shown behaviour is also appropriate for the service Icu\_GetDutyCycleValues().**

EcuM ICU User ICU Driver

Icu\_Init(ConfigPtr)

return()

No valid "high time" has been captured

**return(0)**

Icu\_GetTimeElapsed(Channel

No valid "high time" has been captured

**return(0)**

Icu\_GetTimeElapsed(Channel

#1)

#1)

#1)

#1)

**No "new" high time has been captured**

**return(0)**

Icu\_GetTimeElapsed(Channel

Icu\_GetTimeElapsed(Channel

**return(200)**

capturing the "high time" of a signal.

**200**

**ticks**

ICU driver is initialized.

Channel #1 has the following configuration:

b) Signal Measurement Property = HighTime

**A**

start

a) Measurement Mode within driver configuration = SignalMeasurement

**B**

**C**

**D**

<span id="page-89-0"></span>Figure 9.19: Inquire the elapsed high time of a channel

**40**

**110 ticks**

91 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

Figure 9.20: Measure the values needed for calculation of duty cycles

**Channel #1**

**C hannel #1**

a) Measurement Mode within driver configuration = SignalMeasurement

Icu\_Init(ConfigPtr)

Channel #1 has the following configuration:

b) Signal Measurement Property = DutyCycle c ) Default Period Start edge = ICU\_RISING\_EDGE

ICU driver is initialized.

EcuM DCValueBuffer ICU User ICU Driver

Icu\_Init(ConfigPtr)

**60**

Icu\_GetDutyCycleValues(Channel #1,

Icu\_GetDutyCycleValues(Channel #1,

write to buffer(ActiveTime = 50, PeriodTime = 110)

DCValueBuffer\_p)

write to buffer(ActiveTime = 40, PeriodTime = 110)

DCValueBuffer\_p)

**110 ticks**

<span id="page-90-0"></span>**9.14Icu\_GetDutyCycleValues**

Read the values needed for duty cycle calculation to an application buffer.

Read the values needed for duty cycle calculation to an application buffer.

92 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**C hannel #1**

Figure 9.21: Disabling of the notification for a channel

<span id="page-91-1"></span>**9.16Icu\_SignalNotification and Icu\_GetInputState**

**Channel #1 Channel #1**

EcuM ICU User ICU Driver ICU driver is initialized: Channel #1, wake up capable, default start edge = ICU\_BOTH\_EDGES

return()

Icu\_Init(ConfigPtr)

No Notifications are called.

Icu\_SignalNotification\_Channel1()

Icu\_DisableNotificationAsync(Channel #1)

Icu\_SignalNotification\_Channel1()

Icu\_EnableNotification(Channel #1)

<span id="page-91-0"></span>**9.15Icu\_DisableNotificationAsync**

Falling Edge Notification

Rising Edge Notification

Disables all notifications for this channel

Hardware

Icu input signal turns to low level

**Channel #1**

93 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

User: Icu User Icu: Icu Hardware: ICU

Used HW is configured according to referenced configuration structure.

Icu\_Init()

Icu\_Init(ConfigPtr)

Icu\_EnableNotification

Icu\_SetActivationCondition(Channel,

(Channel)

Activation)

()

()

()

1 1

Set Flag()

Check and (reset) Flag

check and reset Flag()

0 0

0 0

Icu\_GetInputState=ICU\_IDLE()

Figure 9.22: Cooperative usage of notification and polling mechanism

Icu\_GetInputState(return, Channel)

Icu\_GetInputState=ICU\_ACTIVE()

Icu\_GetInputState(return, Channel)

Icu\_SignalNotification\_<Channel>

Icu\_SignalNotification\_Channel1

Icu\_EnableNotification()

Icu\_SignalNotification\_<Channel>

Icu input signal is on high level

ISR

return from ISR()

Interrupt()

EcuM ICU User ICU Driver Used HW is configured according to

return()

Icu\_Init(ConfigPtr)

referenced configuration structure. All notifications are disabled.

Icu\_SignalNotification\_<Channel>(void)

Icu\_SetActivationCondition(Channel, ICU\_FALLING\_EDGE)

Icu\_SignalNotification\_<Channel>(void)

Icu\_SignalNotification\_<Channel>(void)

Icu\_SignalNotification\_<Channel>(void)

Icu\_SetActivationCondition(Channel, ICU\_RISING\_EDGE)

Icu\_EnableNotificationAsync(Channel)

Icu\_SetActivationCondition(Channel, ICU\_BOTH\_EDGES)

94 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

Figure 9.23: Enabling of the edge-notification for a channel via asynchronous API

<span id="page-93-0"></span>**9.17Icu\_EnableNotificationAsync**

Falling Edge Notification

Rising Edge Notification

Rising Edge Notification

Falling Edge notification

95 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

<span id="page-94-0"></span>**10 Configuration specification**

Chapter 10.2 specifies the structure (containers)

Chapter 10.3 specifies published information of the module ICU.

and the parameters of the module ICU.

<span id="page-94-1"></span>**10.1 How to read this chapter**

comprehension.

*SWS\_BSWGeneral.*

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification, Chapter [10.1](#page-94-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter [10.1](#page-94-1) in the specification to guarantee

For details refer to the chapter 10.1 "Introduction to configuration specification" in

96 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

+container

<span id="page-95-0"></span>**10.2Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-25-0) and Chapter [8.](#page-28-0)

<span id="page-95-1"></span>mappings which are not supported by the implementation. ⌋()

**SWS Item** [ECUC\_Icu\_00357]

**Name Multiplicity Scope / Dependency**

IcuGeneral 1 Configuration of general ICU parameters.

**Module Name** Icu

**Post-Build Variant Support** true

Icu: EcucModuleDef

upperMultiplicity = 1 lowerMultiplicity = 0

**10.2.1 Icu**

**Included Containers**

IcuConfigSet 1

**Container** 

IcuOptional-Apis <sup>1</sup>

The following chapters summarize all configuration parameters. The detailed

**[SWS\_Icu\_00384]** ⌈ The Icu module shall reject configurations with partition

**Description** Configuration of the Icu (Input Capture Unit) module.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

This container contains the configuration parameters and sub

This container contains all configuration switches for configuring

IcuGeneral: EcucParamConfContainerDef

IcuOptionalApis: EcucParamConfContainerDef

IcuConfigSet: EcucParamConfContainerDef

containers of the AUTOSAR Icu module.

optional API services of the ICU driver.

+container

+container

Switches the development error detection and notification on or off.

true: detection and notification is enabled.

false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

97 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**Description** Switch for enabling Wakeup source reporting. true: Report Wakeup source.

false: Do not report Wakeup source.

<span id="page-96-0"></span>**10.2.2 IcuGeneral**

**Configuration Parameters**

**Description**

**SWS Item** [ECUC\_Icu\_00026]

**SWS Item** [ECUC\_Icu\_00232]

**Parameter Name** IcuDevErrorDetect

**Type** EcucBooleanParamDef

**Parent Container** IcuGeneral

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Icu\_00233]

**Parent Container** IcuGeneral

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Parameter Name** IcuReportWakeupSource

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Description** Configuration of general ICU parameters.

**Container Name** IcuGeneral

**Parent Container** Icu

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Maps the ICU driver to zero or multiple ECUC partitions to make the driver API available in the according partition.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Maps the ICU kernel to zero or one ECUC partitions to assign the driver kernel to a certain core. The ECUC partition referenced is a subset of the

98 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

ECUC partitions where the ICU driver is mapped to.

**Value Configuration** 

**Scope / Dependency** scope: local

**Parent Container** IcuGeneral

**Multiplicity** 0..\*

**Multiplicity** true

**Value** true

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Icu\_00359]

**Parent Container** IcuGeneral

**Multiplicity** 0..1

**Post-Build Variant** true

**Post-Build Variant Multiplicity** true

**Parameter Name** IcuKernelEcucPartitionRef

**Type** Reference to EcucPartition

**Multiplicity** 

**Class**

**Description**

**SWS Item** [ECUC\_Icu\_00358]

**Parameter Name** IcuEcucPartitionRef

**Type** Reference to EcucPartition

**Class**

> EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

99 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

IcuReportWakeupSource: EcucBooleanParamDef

IcuEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+reference +destination

IcuKernelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination

IcuDevErrorDetect: EcucBooleanParamDef defaultValue = false

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

+parameter

+reference

IcuKernelEcucPartitionRef shall be a subset of the ECUC partitions referenced by

**[SWS\_Icu\_CONSTR\_00003]** ⌈ If IcuEcucPartitionRef references one or more ECUC partitions, IcuKernelEcucPartitionRef shall have a multiplicity of one and reference

**[SWS\_Icu\_CONSTR\_00001]** ⌈ The ECUC partitions referenced by

+parameter

IcuGeneral: EcucParamConfContainerDef

**Value**

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: ECU

+container

**No Included Containers**

IcuEcucPartitionRef.⌋()

**Container** 

**Parent** Icu

<span id="page-98-0"></span>one of these ECUC partitions as well.⌋()

**10.2.3 IcuOptionalApis**

**Name** IcuOptionalApis

**SWS Item** [ECUC\_Icu\_00114]

Icu: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

**Multiplicity Configuration** 

100 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Description** This container contains all configuration switches for configuring optional API

**Description** Adds / removes the service Icu\_DeInit() from the code. true: Icu\_DeInit() can

**Pre-compile time** X All Variants

be used. false: Icu\_DeInit() can not be used.

**Link time** --

**Post-build time** --

**Description** Adds / removes the service Icu\_DisableWakeup() from the code. true: Icu\_

DisableWakeup() can be used. false: Icu\_DisableWakeup() can not be used.

services of the ICU driver.

**Container**

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Icu\_00235]

**Parent Container** IcuOptionalApis

**Parameter Name** IcuDisableWakeupApi

**Type** EcucBooleanParamDef

**Post-Build Variant** 

**Value Configuration** 

**Multiplicity** 1

**Default value** --

**Dependency** scope: local

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Class**

**SWS Item** [ECUC\_Icu\_00234]

**Parameter Name** IcuDeInitApi

**Parent Container** IcuOptionalApis

**Type** EcucBooleanParamDef

Adds / removes all services related to the edge counting functionality as listed below, from the code: Icu\_ResetEdgeCount(), Icu\_EnableEdgeCount(), Icu\_ DisableEdgeCount(), Icu\_GetEdgeNumbers(). true: The services listed above

Adds / removes the services related to the edge detection functionality, from the code: Icu\_EnableEdgeDetection() and Icu\_DisableEdgeDetection(). true: These services can be used. false: These services can not be used.

can be used. false: The services listed above can not be used.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

101 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**SWS Item** [ECUC\_Icu\_00124]

**Name** IcuEdgeCountApi

**Container** IcuOptionalApis

**Type** EcucBooleanParamDef

**Parameter** 

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Description**

**Multiplicity** 1

**Default value** --

**Dependency** scope: local

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Multiplicity** 1

**Default value** --

**Variant Value** false

**Dependency** scope: local

**SWS Item** [ECUC\_Icu\_00356]

**Parameter Name** IcuEdgeDetectApi

**Type** EcucBooleanParamDef

**Parent Container** IcuOptionalApis

**Parent** 

102 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**Pre-compile time** X All Variants

dependency: If IcuSignalMeasurementApi==false this switch shall also be set

**Link time** --

**Post-build time** --

**SWS Item** [ECUC\_Icu\_00236]

**Parent Container** IcuOptionalApis

**Multiplicity** 1

**Default value** --

**Dependency** scope: local

**SWS Item** [ECUC\_Icu\_00237]

**Parent Container** IcuOptionalApis

**Parameter Name** IcuGetDutyCycleValuesApi

**Type** EcucBooleanParamDef

not be used.

scope: local

to false.

**SWS Item** [ECUC\_Icu\_00238]

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Description**

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**Configuration** 

**Parameter Name** IcuEnableWakeupApi

**Type** EcucBooleanParamDef

**Description** Adds / removes the service Icu\_EnableWakeup() from the code. true: Icu\_

**Pre-compile time** X All Variants

Adds / removes the service Icu\_GetDutyCycleValues() from the code. true: Icu\_GetDutyCycleValues() can be used. false: Icu\_GetDutyCycleValues() can

**Link time** --

**Post-build time** --

EnableWakeup() can be used. false: Icu\_EnableWakeup() can not be used.

103 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**Description** Adds / removes the service Icu\_GetInputState() from the code. true: Icu\_Get

InputState() can be used. false: Icu\_GetInputState() can not be used.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Adds / removes the service Icu\_GetTimeElapsed() from the code. true: Icu\_

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

GetTimeElapsed() can be used. false: Icu\_GetTimeElapsed() can not be used.

dependency: If IcuSignalMeasurementApi==false this switch shall also be set

**Parameter Name** IcuGetInputStateApi

**Type** EcucBooleanParamDef

**Parent Container** IcuOptionalApis

**Multiplicity** 1

**Default value** --

**Dependency** scope: local

**SWS Item** [ECUC\_Icu\_00239]

**Parent Container** IcuOptionalApis

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope / Dependency**

**Configuration** 

**Parameter Name** IcuGetTimeElapsedApi

**Type** EcucBooleanParamDef

scope: local

to false.

**SWS Item** [ECUC\_Icu\_00240]

**Parameter Name** IcuGetVersionInfoApi

**Parent Container** IcuOptionalApis

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Configuration** 

104 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**Description** Adds / removes the services Icu\_StartSignalMeasurement() and Icu\_StopSignal

Measurement() from the code. true: Icu\_StartSignalMeasurement() and Icu\_Stop

**Description** Adds / removes the service Icu\_GetVersionInfo() from the code. true: Icu\_Get

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Adds / removes the service Icu\_SetMode() from the code. true: Icu\_Set

**Link time** --

**Post-build time** --

Mode() can be used. false: Icu\_SetMode() can not be used.

**Pre-compile time** X All Variants

**Multiplicity** 1

**Default value** false

**Dependency** scope: local

**SWS Item** [ECUC\_Icu\_00241]

**Parameter Name** IcuSetModeApi

**Parent Container** IcuOptionalApis

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** --

**Value** false

**Dependency** scope: local

**SWS Item** [ECUC\_Icu\_00242]

**Container** IcuOptionalApis

**Name** IcuSignalMeasurementApi

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Scope /** 

**Parameter** 

**Parent** 

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Type** EcucBooleanParamDef

VersionInfo() can be used. false: Icu\_GetVersionInfo() can not be used.

SignalMeasurement() can be used. false: Icu\_StartSignalMeasurement() and

Adds / removes all services related to the timestamping functionality as listed below from the code: Icu\_StartTimestamp(), Icu\_StopTimestamp(), Icu\_Get TimestampIndex(). true: The services listed above can be used. false: The

**Pre-compile time** X All Variants

Icu\_StopSignalMeasurement() can not be used.

**Link time** --

**Post-build time** --

services listed above can not be used.

**Link time** --

**Post-build time** --

**Multiplicity** 1

**Default value** --

**Variant Value** false

**Dependency** scope: local

**SWS Item** [ECUC\_Icu\_00123]

**Parameter Name** IcuTimestampApi

**Container** IcuOptionalApis

**Type** EcucBooleanParamDef

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Parent** 

**Description**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Multiplicity** 1

**Default value** --

**Variant Value** false

**Dependency** scope: local

**SWS Item** [ECUC\_Icu\_00355]

**Parent Container** IcuOptionalApis

**Parameter Name** IcuWakeupFunctionalityApi

**Type** EcucBooleanParamDef

105 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**Description** Adds / removes the service Icu\_CheckWakeup() from the code. true: Icu\_

**Pre-compile time** X All Variants

> IcuDeInitApi: EcucBooleanParamDef

> IcuSetModeApi: EcucBooleanParamDef

> IcuDisableWakeupApi: EcucBooleanParamDef

> IcuEnableWakeupApi: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

IcuTimestampApi: EcucBooleanParamDef

IcuWakeupFunctionalityApi: EcucBooleanParamDef

IcuEdgeDetectApi: EcucBooleanParamDef

CheckWakeup() can be used. false: Icu\_CheckWakeup() cannot be used.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

Icu: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

IcuOptionalApis: EcucParamConfContainerDef

+container

+parameter +parameter

+parameter +parameter

**Multiplicity** 1

**Default value** --

**Dependency** scope: local

**No Included Containers**

IcuGetInputStateApi: EcucBooleanParamDef +parameter

+parameter

+parameter

+parameter

IcuGetTimeElapsedApi: EcucBooleanParamDef

IcuSignalMeasurementApi: EcucBooleanParamDef

IcuGetDutyCycleValuesApi: EcucBooleanParamDef

IcuGetVersionInfoApi: EcucBooleanParamDef defaultValue = false

IcuEdgeCountApi: EcucBooleanParamDef

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Type** EcucBooleanParamDef

106 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

107 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

Implementation Type: Icu\_ActivationType

<span id="page-106-0"></span>**10.2.4 IcuChannel**

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Scope /** 

**Description**

**Multiplicity** 1

**SWS Item** [ECUC\_Icu\_00027]

**Description** Configuration of an individual ICU channel.

**Description** Channel Id of the ICU channel. This value will be assigned to the symbolic name derived of the IcuChannel container short name.

**Pre-compile time** X All Variants

Configures the default-activation-edge which shall be used for this channel if there was no activation-edge configured by the call of service Icu\_SetActivation

In case the Measurement Mode is "IcuSignalMeasurement" and the properties "DutyCycle" or "Period" are set, the edge configured here is used as Default

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Container Name** IcuChannel

**Parent Container** IcuConfigSet

**SWS Item** [ECUC\_Icu\_00354]

**Parameter Name** IcuChannelId

**Parent Container** IcuChannel

**Range** 0 .. 65535

**Dependency** scope: ECU

**Parent Container** IcuChannel

**SWS Item** [ECUC\_Icu\_00222]

**Parameter Name** IcuDefaultStartEdge

Condition().

**Type** EcucEnumerationParamDef

Period Start Edge.

ICU\_BOTH\_EDGES As default, both edges are used.

ICU\_FALLING\_EDGE As default, falling edge is the used.

ICU\_RISING\_EDGE As default, rising edge is the used.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

The channnel is used to count the edges which are configured by the call of the service Icu\_SetActivation Condition(). The following API services support this

This mode can only be configured if IcuEdgeVountApi is

The channel is used for detecting the edges which are configured by the call of the service Icu\_SetActivation Condition(). The following API services support this

Icu\_EnableEdgeCount()

Icu\_DisableEdgeCount()

Icu\_GetEdgeNumbers()

Icu\_ResetEdgeCount()

Icu\_EnableNotification()

Icu\_DisableNotification()

Icu\_GetInputState()

ICU\_MODE\_ The channel is used to measure different times between

**Link time** --

**Description** Configures the measurement mode of this channel.

Implementation Type: Icu\_MeasurementModeType

mode:

108 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

switched on.

mode:

**Range**

**Value** 

**Class**

**Scope /** 

**Parameter** 

**Parent** 

**Range**

**Post-Build** 

**Configuration** 

**Variant Value** true

**Dependency** scope: local

**Container** IcuChannel

**Multiplicity** 1

**SWS Item** [ECUC\_Icu\_00223]

**Name** IcuMeasurementMode

**Type** EcucEnumerationParamDef

ICU\_MODE\_EDGE\_

COUNTER

ICU\_MODE\_ SIGNAL\_EDGE\_

DETECT

various configurable edges. The configuration of the period-start edges are done by configuration and cannot be changed during runtime. The following API services

This mode can only be configured if at least one of the

The channel is used to capture timer values on the edges which are configured by the call of the service Icu\_Set ActivationCondition(). The following API services support

This mode can only be configured if IcuTimeStampApi is

support this mode:

this mode:

switched on.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** Information about the wakeup-capability of this channel. true: Channel is wakeup capable. false: Channel is not wakeup capable.

processor switches, which enable/disable optional API services.

dependency: The possible measurement modes are depending on the pre-

Icu\_GetTimeElapsed()

Icu\_GetInputState()

following switches are set to "true": IcuGetDutyCycleValuesApi

IcuGetTimeElapsedApi

Icu\_StartTimestamp()

Icu\_StopTimestamp()

Icu\_GetTimestampIndex()

Icu\_GetDutyCycleValues()

109 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

SIGNAL\_

MEASUREMENT

ICU\_MODE\_ TIMESTAMP

**Link time** --

scope: local

**SWS Item** [ECUC\_Icu\_00224]

**Parameter Name** IcuWakeupCapability

**Type** EcucBooleanParamDef

**Parent Container** IcuChannel

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** true

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Variant Value** true

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Maps an ICU channel to zero or multiple ECUC partitions to limit the access to this channel. The ECUC partitions referenced are a subset of the ECUC

**Link time** --

partitions where the ICU driver is mapped to.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

110 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

Detection 0..1 This container contains the configuration (parameters) in case

Measurement 0..1 This container contains the configuration (parameters) in case

Measurement 0..1 This container contains the configuration (parameters) in case

IcuWakeup 0..1 This container contains the configuration (parameters) needed

the measurement mode is "IcuSignalEdgeDetection"

the measurement mode is "IcuSignalMeasurement"

the measurement mode is "IcuTimestamp"

**Value Configuration** 

**Dependency** scope: local

**Parent Container** IcuChannel

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Included Containers**

IcuSignalEdge-

IcuTimestamp-

IcuSignal-

**Dependency** scope: ECU

**Container Name Multiplicity Scope / Dependency**

**SWS Item** [ECUC\_Icu\_00360]

**Parameter Name** IcuChannelEcucPartitionRef

**Type** Reference to EcucPartition

**Class**

**Scope /** 

**Description**

> ICU\_RISING\_EDGE: EcucEnumerationLiteralDef

> ICU\_FALLING\_EDGE: EcucEnumerationLiteralDef

> ICU\_BOTH\_EDGES: EcucEnumerationLiteralDef

> > EcucEnumerationLiteralDef

ICU\_MODE\_SIGNAL\_MEASUREMENT: EcucEnumerationLiteralDef

> ICU\_MODE\_TIMESTAMP: EcucEnumerationLiteralDef

ICU\_MODE\_EDGE\_COUNTER: EcucEnumerationLiteralDef

EcucEnumerationParamDef ICU\_MODE\_SIGNAL\_EDGE\_DETECT:

+literal

+literal

+literal

+literal

+literal

+literal

to configure a wakeup capable channel

+parameter

IcuConfigSet: EcucParamConfContainerDef IcuMaxChannel:

+parameter

+parameter

IcuWakeupCapability: EcucBooleanParamDef

IcuChannelId: EcucIntegerParamDef

min = 0 max = 65535

EcucIntegerParamDef

min = 0 max = 65535 symbolicNameValue = true

IcuDefaultStartEdge: EcucEnumerationParamDef

IcuMeasurementMode:

IcuChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

upperMultiplicity = \* +literal

**[SWS\_Icu\_CONSTR\_00002]** ⌈ The ECUC partitions referenced by

<span id="page-110-0"></span>and reference one or several of these ECUC partitions as well.⌋()

+parameter

IcuChannelEcucPartitionRef shall be a subset of the ECUC partitions referenced by

**[SWS\_Icu\_CONSTR\_00004]** ⌈ If IcuEcucPartitionRef references one or more ECUC partitions, IcuChannelEcucPartitionRef shall have a multiplicity of greater than one

+parameter

Icu: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

IcuSignalEdgeDetection: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

IcuSignalMeasurement: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

IcuTimestampMeasurement: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

IcuWakeup: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+subContainer

+subContainer

+reference

**10.2.5 IcuSignalEdgeDetection**

**SWS Item** [ECUC\_Icu\_00021]

**Container** IcuChannel

**Name** IcuSignalEdgeDetection

+subContainer

+subContainer

+container

IcuChannelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

IcuEcucPartitionRef.⌋()

+destination

**Container** 

**Parent** 

111 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** --

**Link time** --

dependency: IcuMeasurementMode

112 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**Description** This container contains the configuration (parameters) in case the measurement

mode is "IcuSignalMeasurement"

**Description** This container contains the configuration (parameters) in case the measurement

mode is "IcuSignalEdgeDetection"

**SWS Item** [ECUC\_Icu\_00225]

**Parameter Name** IcuSignalNotification

**Multiplicity** 0..1

**Default value** --

**Regular Expression** --

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-111-0"></span>**10.2.6 IcuSignalMeasurement**

**SWS Item** [ECUC\_Icu\_00226]

**Container** IcuChannel

**Name** IcuSignalMeasurement

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Container** 

**Parent** 

**Parent Container** IcuSignalEdgeDetection

**Type** EcucFunctionNameDef

**Description** Notification function for signal notification.

**Configuration Parameters**

Configures the property that could be measured in case the mode is "IcuSignal

Active and Period Time).

ICU\_HIGH\_TIME The channel is configured for reading the elapsed Signal High Time

ICU\_LOW\_TIME The channel is configured for reading the elapsed Signal Low Time

ICU\_PERIOD\_TIME The channel is configured for reading the elapsed Signal Period Time

dependency: IcuMeasurementMode, IcuGetDutyCycleValuesApi, IcuGetTime

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

The channel is configured to read values which are needed for calculating the duty cycle (coherent

Measurement". This property can not be changed during runtime. Implementation Type: Icu\_SignalMeasurementPropertyType

113 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**Configuration Parameters**

**Description**

**Range**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Container** 

**Parent** 

**Variant Value** true

**No Included Containers**

**Multiplicity** 1

**SWS Item** [ECUC\_Icu\_00227]

**Parent Container** IcuSignalMeasurement

**Type** EcucEnumerationParamDef

ICU\_DUTY\_CYCLE

**Link time** --

scope: local

ElapsedApi

<span id="page-112-0"></span>**10.2.7 IcuTimestampMeasurement**

**Name** IcuTimestampMeasurement

**SWS Item** [ECUC\_Icu\_00228]

**Container** IcuChannel

**Parameter Name** IcuSignalMeasurementProperty

After reaching the end of the buffer, the driver

restarts at the beginning of the buffer

114 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**Description** This container contains the configuration (parameters) in case the measurement

**Description** Configures the handling of the buffer in case the mode is "Timestamp" Implementation Type: Icu\_TimestampBufferType

BUFFER The buffer will just be filled once

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Description** Notification function if the number of requested timestamps (Notification

mode is "IcuTimestamp"

**Parameter Name** IcuTimestampMeasurementProperty

**Parent Container** IcuTimestampMeasurement

**Type** EcucEnumerationParamDef

BUFFER

ICU\_CIRCULAR\_

**Link time** --

dependency: IcuMeasurementMode

interval > 0) are acquired.

ICU\_LINEAR\_

scope: local

**SWS Item** [ECUC\_Icu\_00230]

**Multiplicity** 0..1

**Default value** --

**Regular Expression** --

**Multiplicity** true

**Post-Build Variant Value** true

**Post-Build Variant** 

**Parameter Name** IcuTimestampNotification

**Type** EcucFunctionNameDef

**Parent Container** IcuTimestampMeasurement

**Configuration Parameters**

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration** 

**Range**

**Class**

**Scope / Dependency**

**SWS Item** [ECUC\_Icu\_00229]

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Link time** --

**Link time** --

dependency: IcuTimestampApi

**Description** This container contains the configuration (parameters) needed to configure a

If the wakeup-capability is true the wakeup source referenced is

Implementation Type: reference to EcuM\_WakeupSourceType

**Pre-compile time** X VARIANT-PRE-COMPILE

transmitted to the ECU State Manager (EcuM) .

**Type** Symbolic name reference to EcuMWakeupSource

115 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**Link time** --

**Multiplicity** 

**Class**

**Configuration Class**

**Value Configuration** 

**No Included Containers**

<span id="page-114-0"></span>**10.2.8 IcuWakeup**

**Name** IcuWakeup

**Container** IcuChannel

**Configuration Parameters**

**Container** 

**Description**

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Multiplicity** 

**Parent** 

**SWS Item** [ECUC\_Icu\_00126]

wakeup capable channel

**SWS Item** [ECUC\_Icu\_00231]

**Parent Container** IcuWakeup

**Multiplicity** 0..1

**Multiplicity** true

**Value** true

**Parameter Name** IcuChannelWakeupInfo

**Scope / Dependency** scope: local

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

dependency: IcuWakeupCapability and IcuReportWakeupSource

This parameter contains the number of Channels configured. It will be gathered

by tools during the configuration stage. calculationFormula = Number of

**Link time** --

**Description** This container contains the configuration parameters and sub containers of the

**Pre-compile time** X VARIANT-PRE-COMPILE

**Value Configuration** 

**No Included Containers**

<span id="page-115-0"></span>**10.2.9 IcuConfigSet**

**Name** IcuConfigSet

**Container** Icu

**Configuration Parameters**

**SWS Item** [ECUC\_Icu\_00220]

**Type** EcucIntegerParamDef

**Parameter Name** IcuMaxChannel

**Parent Container** IcuConfigSet

**SWS Item** [ECUC\_Icu\_00219]

AUTOSAR Icu module.

configured Icu Channels

Implementation Type: Icu\_ChannelType

**Link time** --

**Scope / Dependency** scope: local

**Class**

**Container** 

**Description**

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** true

**Value** 

**Class**

**Configuration** 

**Range** 0 .. 65535

**Parent** 

116 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

117 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**Scope /** 

**Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

IcuChannel 1..\* Configuration of an individual ICU channel.

**Included Containers**

118 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

**[SWS\_Icu\_00131]** ⌈The ICU driver shall describe which other modules (in which versions)

are required. This description shall be done by the implementer.⌋ (SRS\_BSW\_00384)

<span id="page-117-0"></span>**10.3Published Information**

119 of 119 Document ID 23: AUTOSAR\_SWS\_ICUDriver

<span id="page-118-0"></span>**11 Not applicable requirements**

SRS\_SPAL\_12463, SRS\_BSW\_00450)

**[SWS\_Icu\_NA\_00380]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00300, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00304, SRS\_BSW\_00305, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00310, SRS\_BSW\_00312, SRS\_BSW\_00314, SRS\_BSW\_00318, SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00327, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00333, SRS\_BSW\_00334, SRS\_BSW\_00335, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00347, SRS\_BSW\_00348, SRS\_BSW\_00350, SRS\_BSW\_00353, SRS\_BSW\_00357, SRS\_BSW\_00358, SRS\_BSW\_00360, SRS\_BSW\_00373, SRS\_BSW\_00377, SRS\_BSW\_00378, SRS\_BSW\_00379, SRS\_BSW\_00383, SRS\_BSW\_00395, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00408, SRS\_BSW\_00409, SRS\_BSW\_00413, SRS\_BSW\_00414, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00171, SRS\_BSW\_00172, SRS\_BSW\_00415, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00439, SRS\_BSW\_00440, SRS\_BSW\_00441, SRS\_SPAL\_12068, SRS\_SPAL\_12077, SRS\_SPAL\_12092, SRS\_SPAL\_12265,