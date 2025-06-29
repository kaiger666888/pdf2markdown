minor corrections / clarifications /

 Removed chapter 10.2.1 "Variants" including req SWS\_Wdg\_00157,

 Removed Chapter "7.8 Debugging" In table ECUC\_Wdg\_00073 added row for "Supported Config Variants"

minor corrections / clarifications /

Debugging support marked as

minor corrections / clarifications /

Adapt specification of extended

WDG\_E\_INIT\_FAILED added (error

production errors.

code is referenced by SWS\_BSWGeneral)

Minor editorial changes

obsolete

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

SWS\_Wdg\_00158 SWS\_Wdg\_00159

editorial changes; For details please refer to the ChangeDocumentation

1 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Watchdog

Driver

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

2017-12-08 4.3.1 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 039

**Document Status** Final

**Part of Standard Release** 4.3.1

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

 Shift Dem\_ReportErrorStatus from mandatory to optional interfaces

Removed chapter(s) on change

Add chapter for production errors

Added Subchapter 3.x due to SWS

Reworked according to the new

Reworded SWS\_Wdg\_00018,

SWS\_Wdg\_00052 for debugging

DET-Error for Wdg\_GetVersionInfo

Requirement WDG141/WDG143

Further maintenance for R4.0: see

Modifications for windowed

watchdog concept

Legal disclaimer revised

Legal disclaimer revised

Editorial changes

documentation

General Rollout

SWS\_BSWGeneral

SWS\_Wdg\_00019,

purpose

added

removed

Chapter 11

 Rename MemMap.h to Wdg\_MemMap.h Remove GPT usage

2 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Release Management

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

 Section 5.1.2 the file include structure has been changed.

Dem\_ReportErrorStatus added as

Section 8.6.2

Rephrased the

chapter 9.

extended

the same.

Template

Initial Release

For SWS\_Wdg\_00078 the

the external watchdog

 Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

 Document structure adapted to common Release 2.0 SWS

requirement was changed to add reference to SPI/DIO for accessing

include structure.

optional interfaces.

requirementsWDG019, SWS\_Wdg\_00031, SWS\_Wdg\_00034.

Modified sequence diagrams in

Document meta information

Small layout adaptations made

 In chapter 5.1.2 the file include structure has been changed to comply with the SPAL general

 In chapter WdgDefaultMode has been added as PC variant and WDG003 has been changed to allow passing NULL pointer. For WDG037 the requirement was changed to allow configuration of activation code if the H/W allows for

3 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

Administration

Administration

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

4 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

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

8.6.1 Mandatory interfaces [............................................................................](#page-31-3) 32 8.6.2 Optional interfaces [................................................................................](#page-31-4) 32 8.6.3 Configurable interfaces [.........................................................................](#page-32-0) 33

9 Sequence diagrams [..........................................................................................](#page-33-0) 34

10 Configuration specification [................................................................................](#page-35-0) 36

11 [Not applicable requirements..............................................................................](#page-43-0) 44

10.1 How to read this chapter [..........................................................................](#page-35-1) 36 10.2 [Containers and configuration parameters](#page-36-0) ................................................ 37 10.2.1 Wdg [...................................................................................................](#page-36-1) 37 10.2.2 WdgDemEventParameterRefs [..........................................................](#page-36-2) 37 10.2.3 WdgGeneral [......................................................................................](#page-37-0) 38 10.2.4 [WdgSettingsConfig............................................................................](#page-40-0) 41 10.2.5 WdgSettingsFast [...............................................................................](#page-40-1) 41 10.2.6 WdgSettingsSlow [..............................................................................](#page-41-0) 42 10.2.7 WdgSettingsOff [.................................................................................](#page-41-1) 42 10.2.8 [WdgExternalConfiguration.................................................................](#page-41-2) 42 10.3 [Published information...............................................................................](#page-42-0) 43 10.3.1 [WdgPublishedInformation..................................................................](#page-42-1) 43

9.1 [Watchdog initialization, setting trigger condition and mode.](#page-33-1) ........................ 34 9.2 [Data exchange between watchdog driver and hardware.............................](#page-34-0) 35

6 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

7 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

<span id="page-6-0"></span>**1 Introduction and functional overview**

Basic Software module watchdog driver (Wdg).

setting the trigger condition (timeout).

to access the microcontroller hardware.

This document specifies the functionality, API and the configuration of the AUTOSAR

This module provides services for initialization, changing the operation mode and

The functional requirements and the functional scope are the same for both internal

An internal watchdog driver belongs to the Microcontroller Abstraction Layer (MCAL), whereas an external watchdog driver belongs to the Onboard Device Abstraction Layer. Therefore, an external watchdog driver needs other drivers (in MCAL) in order

and external watchdog drivers. Hence the API is semantically identical.

8 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

**Description:**

DIP Digital Input/Output DET Default Error Tracer

**Definition: Description:**

SPI Serial Peripheral Interface

WDG Watchdog (module specific prefix)

Definitions needed for understanding of the concepts

Off-Mode The watchdog hardware is disabled / shut down.

a timeout period of 5 milliseconds.

resets from a still running external watchdog.

**Abbreviation / Acronym:**

AUTOSAR glossary. These must appear in a local glossary.

Acronyms and abbreviations that have a local scope are not contained in the

This might be necessary in order to shut down the complete ECU and not get cyclic

This mode might not be allowed for safety critical systems. In this case, the Wdg

This mode can e.g. be used during system startup / initialization phase. E.g. the watchdog hardware is configured for toggle mode (no constraints on the point in

This mode can e.g. be used during normal operations of the ECU. E.g. the watchdog hardware is configured for window mode (triggering the watchdog has to occur within certain minimum / maximum boundaries within the timeout period) and

time at which the triggering is done) and a timeout period of 20 milliseconds.

DEM Diagnostic Event Manager – module to handle diagnostic relevant events.

module has to be configured to prevent switching to this mode.

Slow-Mode Triggering the watchdog hardware can be done with a long timeout period.

Fast-Mode Triggering the watchdog hardware has to be done with a short timeout period.

9 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[9\]](#page-8-4) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-5"></span>[1] Layered Software Architecture

<span id="page-8-7"></span>[3] General Requirements on SPAL

[4] Requirements on Watchdog Driver

[5] Specification of Watchdog Interface

AUTOSAR\_SWS\_RTE.pdf

[8] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList

<span id="page-8-3"></span>**3.3 Related specification**

None

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_SRS\_WatchdogDriver.pdf

AUTOSAR\_SWS\_WatchdogInterface.pdf

[6] Basic Software Module Description Template

<span id="page-8-4"></span>[9] General Specification of Basic Software Modules

BSW General), which is also valid for Watchdog Driver.

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-8-2"></span>**3.2 Related standards and norms**

required specification for Watchdog Driver.

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

[7] Specification of RTE Software Specification of Watchdog Driver

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-8-6"></span>[2] General Requirements on Basic Software Modules

<span id="page-8-1"></span>**3.1 Input documents** 

10 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-2"></span>**4.2 Applicability to car domains**

<span id="page-9-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

11 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

<span id="page-10-0"></span>**5 Dependencies to other modules**

Abstraction Layer (see [\[1\]\)](#page-8-5).

<span id="page-10-1"></span>**5.1 File structure**

[SWS\\_Wdg\\_00169\)](#page-10-3):

(SRS\_BSW\_00347)

<span id="page-10-2"></span>**5.1.1 Code file structure**

A Wdg module for an internal (on-chip) watchdog accesses the microcontroller

A Wdg module for an external watchdog uses other modules (e.g. SPI) to access the external watchdog device. Such a Wdg module is located in the Onboard Device

**[SWS\_Wdg\_00055]** ⌈The Wdg module for an external watchdog driver shall have

**[SWS\_Wdg\_00079]** ⌈The code file structure shall not be defined within this specification completely. At this point it shall be pointed out that the code-file structure shall include the following files (as far as required; for name expansion see

- Wdg\_Irq.c – for holding the interrupt frames in case an internal watchdog servicing is implemented as interrupt routine (and not via timer callback) These files shall contain all link time and post-build time configurable parameters.⌋

hardware directly and is located in the Microcontroller Abstraction layer.

source code that is independent of the microcontroller platform.⌋ ()

- Wdg\_Lcfg.c – for link time configurable parameters

- Wdg\_PBcfg.c – for post build time configurable parameters

(SRS\_BSW\_00346, SRS\_BSW\_00158, SRS\_BSW\_00314, SRS\_SPAL\_12263)

Note: These names are required by SRS\_BSW\_00314 and SRS\_BSW\_00346

<span id="page-10-3"></span>**[SWS\_Wdg\_00169]** ⌈If more than one watchdog driver instance exists on an ECU (namely an external and an internal one) the implementer shall provide unique code file names by expanding the names according to SRS\_BSW\_00347.⌋

12 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

⌋ (SRS\_BSW\_00345, SRS\_BSW\_00159, SRS\_BSW\_00381, SRS\_BSW\_00412, SRS\_BSW\_00346,

The possible name expansion for multiple driver modules are indicated as

Since the API names are also to be expanded, the header Wdg<xxx>.h will

**[SWS\_Wdg\_00061]** ⌈The Wdg module shall adhere to the following file structure:

<span id="page-11-0"></span>**5.1.2 Header file structure**

**Figure 1**: File include structure

SRS\_BSW\_00158, SRS\_BSW\_00301)

<xxx> in Figure 1.

become instance specific.

Notes to the figure:

 Wdg<xxx>.h contains the pre-compile configuration macros. It is not expected that, source code is required to implement the pre-compile configuration for the watchdog driver module. This file also contains – if required – references

 Wdg\_<xxx>Cbk.h contains the declaration of callback functions from other modules implemented by the Wdg module (see SRS\_BSW\_00370). This file is

 SchM\_Wdg<xxx>.h is a mandatory include file (see SRS\_BSW\_00335) provided by the RTE generator. Though the Watchdog Driver has no scheduled function, this header is e.g. needed, if the Wdg module defines

 The need to include headers from SPI-, DIO- or other drivers depends on how the watchdog is serviced and the watchdog hardware is accessed, see

**[SWS\_Wdg\_00170]** ⌈If more than one watchdog driver instance exists on an ECU (namely an external and an internal one) the implementer shall provide unique header file names by expanding the names according to SRS\_BSW\_00347.⌋

In case of multiple watchdog driver instances, the Event Id symbols for production errors defined in this specification (see [SWS\\_Wdg\\_00010](#page-21-6) and [ECUC\\_Wdg\\_00148\)](#page-36-3) might be expanded in the configuration of the DEM in order to make them unique.

If the hardware of the internal watchdog depends on the system clock, changes to the system clock (e.g. PLL on PLL off) may also affect the clock settings of the

A Wdg module for an external watchdog device depends on the API and capabilities

of the used onboard communication handlers or drivers (e.g. SPI handler).

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

to the c-data for link-time and/or post-build configuration.

mandatory, even if there are no callback functions required.

critical section.

(SRS\_BSW\_00347)

<span id="page-12-0"></span>**5.1.3 Version check**

<span id="page-12-1"></span>**5.2 System clock**

watchdog hardware.

<span id="page-12-2"></span>**5.3 Onboard communication handlers**

Note:

chapters [7.5](#page-22-2) and [7.6.](#page-23-0)

13 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

SWS\_Wdg\_00086

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00001

SWS\_Wdg\_00061

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00166

SWS\_Wdg\_00086

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00061, SWS\_Wdg\_00079

14 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

<span id="page-13-0"></span>**6 Requirements traceability**

SRS\_BSW\_00004 All Basic SW Modules shall perform a

SRS\_BSW\_00005 Modules of the µC Abstraction Layer

horizontal interfaces

SRS\_BSW\_00006 The source code of software modules

dependent.

SRS\_BSW\_00009 All Basic SW Modules shall be

standard.

platforms.

SRS\_BSW\_00007 All Basic SW Modules written in C

2012 Standard.

SRS\_BSW\_00010 The memory consumption of all Basic

SRS\_BSW\_00101 The Basic Software Module shall be

SRS\_BSW\_00158 All modules of the AUTOSAR Basic

SRS\_BSW\_00159 All modules of the AUTOSAR Basic

SRS\_BSW\_00161 The AUTOSAR Basic Software shall

SRS\_BSW\_00162 The AUTOSAR Basic Software shall

SRS\_BSW\_00164 The Implementation of interrupt service

SRS\_BSW\_00167 All AUTOSAR Basic Software Modules

SRS\_BSW\_00168 SW components shall be tested by a

SRS\_BSW\_00170 The AUTOSAR SW Components shall

Basis-SW

configuration

all imported include files

**Requirement Description Satisfied by**

pre-processor check of the versions of

above the µC Abstraction Layer (MCAL) shall not be processor and compiler

language shall conform to the MISRA C

documented according to a common

SW Modules shall be documented for a defined configuration for all supported

able to initialize variables and hardware in a separate initialization function

Software shall strictly separate configuration from implementation

Software shall support a tool based

provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

provide a hardware abstraction layer

shall provide configuration rules and constraints to enable plausibility checks

provide information about their

function defined in a common API in the

dependency from faults, signal qualities,

routines shall be done by the Operating System, complex drivers or modules

(MCAL) may not have hard coded

SWS\_Wdg\_00175

SWS\_Wdg\_00061

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00079

SWS\_Wdg\_00175

SWS\_Wdg\_00092

SWS\_Wdg\_00166

SWS\_Wdg\_00183

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00183

SWS\_Wdg\_00025, SWS\_Wdg\_00026, SWS\_Wdg\_00090, SWS\_Wdg\_00091,

SWS\_Wdg\_00181, SWS\_Wdg\_00182,

SWS\_Wdg\_00010, SWS\_Wdg\_00180, SWS\_Wdg\_00181, SWS\_Wdg\_00182,

15 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

SRS\_BSW\_00327 Error values naming convention SWS\_Wdg\_00010, SWS\_Wdg\_00180,

driver demands SRS\_BSW\_00172 The scheduling strategy that is built

the system

information

SRS\_BSW\_00301 All AUTOSAR Basic Software Modules

SRS\_BSW\_00302 All AUTOSAR Basic Software Modules

SRS\_BSW\_00304 All AUTOSAR Basic Software Modules

other modules

SRS\_BSW\_00306 AUTOSAR Basic Software Modules

SRS\_BSW\_00308 AUTOSAR Basic Software Modules

SRS\_BSW\_00309 All AUTOSAR Basic Software Modules

from the service routine

const keyword

SRS\_BSW\_00314 All internal driver modules shall

validity

SRS\_BSW\_00321 The version numbers of AUTOSAR

SRS\_BSW\_00323 All AUTOSAR Basic Software Modules

SRS\_BSW\_00325 The runtime of interrupt service routines

SRS\_BSW\_00328 All AUTOSAR Basic Software Modules

SRS\_BSW\_00331 All Basic Software Modules shall strictly

SRS\_BSW\_00330 It shall be allowed to use macros

independent

inside the Basic Software Modules shall be compatible with the strategy used in

shall only export information needed by

SRS\_BSW\_00307 Global variables naming convention SWS\_Wdg\_00175

shall not define global data in their header files, but in the C file

shall indicate all global data with readonly purposes by explicitly assigning the

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_Wdg\_00175

separate the interrupt frame definition

shall check passed API parameters for

Basic Software Modules shall be enumerated according specific rules

and functions that are running in interrupt context shall be kept short

shall avoid the duplication of code

is used and runtime is critical

instead of functions where source code

separate error and status information

SRS\_BSW\_00333 For each callback function it shall be SWS\_Wdg\_00175

shall only import the necessary

shall use the following data types instead of native C data types

shall be compiler and platform

SWS\_Wdg\_00175

SWS\_Wdg\_00019

SWS\_Wdg\_00031

SWS\_Wdg\_00052

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00155

SWS\_Wdg\_00175

SWS\_Wdg\_00061

SWS\_Wdg\_00172

SWS\_Wdg\_00175

SWS\_Wdg\_00010

SWS\_Wdg\_00175

SWS\_Wdg\_00106

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00061, SWS\_Wdg\_00079

SWS\_Wdg\_00169, SWS\_Wdg\_00170,

16 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

specified if it is called from interrupt

provide an XML file that contains the

configuration of Basic SW modules shall be preferably in physical time unit

shall provide at least a basic set of

instances of BSW drivers shall be in

shall allow the enabling/disabling of detection and reporting of development

compiler specific scope shall be placed and organized in a single type header

implemented by AUTOSAR Basic Software Modules shall be void

callback functions shall avoid return types other than void if possible

callback functions are allowed to have

keywords of compiler specific scope shall be placed and organized in a

in a standard type header file

constants shall be placed and organized

SRS\_BSW\_00335 Status values naming convention SWS\_Wdg\_00017, SWS\_Wdg\_00018,

SRS\_BSW\_00337 Classification of development errors SWS\_Wdg\_00010, SWS\_Wdg\_00035,

context or not SRS\_BSW\_00334 All Basic Software Modules shall

meta data

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00339 Reporting of production relevant error

SRS\_BSW\_00341 Module documentation shall contains all needed informations

SRS\_BSW\_00343 The unit of time for specification and

SRS\_BSW\_00344 BSW Modules shall support link-time configuration

SRS\_BSW\_00345 BSW Modules shall support pre-compile configuration

SRS\_BSW\_00346 All AUTOSAR Basic Software Modules

module files

SRS\_BSW\_00347 A Naming seperation of different

SRS\_BSW\_00348 All AUTOSAR standard types and

SRS\_BSW\_00350 All AUTOSAR Basic Software Modules

SRS\_BSW\_00353 All integer type definitions of target and

SRS\_BSW\_00359 All AUTOSAR Basic Software Modules

SRS\_BSW\_00360 AUTOSAR Basic Software Modules

parameters

SRS\_BSW\_00361 All mappings of not standardized

SRS\_BSW\_00358 The return type of init() functions

place

errors.

status

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00061

SWS\_Wdg\_00175

SWS\_Wdg\_00183

SWS\_Wdg\_00001

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00019

SWS\_Wdg\_00175

SWS\_Wdg\_00061

SWS\_Wdg\_00175

SWS\_Wdg\_00106, SWS\_Wdg\_00171

SWS\_Wdg\_00181, SWS\_Wdg\_00182,

17 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

compiler specific type and keyword

parameter is forbidden for all AUTOSAR

AUTOSAR Basic Software Module shall

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type SWS\_Wdg\_00175

be placed into a separate configuration

specifications shall specify which other configuration files from other modules they use at least in the description

multiple sets of parameters after code

has been loaded and started

configuration parameters shall be

BSW module is initialized shall be initialized with value 0 before any APIs

parameters shall be placed into a

instances of BSW modules shall be

configuration structure as single

SRS\_BSW\_00415 Interfaces which are provided SWS\_Wdg\_00175

of the BSW module is called

SRS\_BSW\_00385 List possible error notifications SWS\_Wdg\_00010, SWS\_Wdg\_00180,

be named according the defined

header

SRS\_BSW\_00371 The passing of function pointers as API

SRS\_BSW\_00373 The main processing function of each

SRS\_BSW\_00375 Basic Software Modules shall report wake-up reasons

SRS\_BSW\_00377 A Basic Software Module can return a module specific types

SRS\_BSW\_00381 The pre-compile time parameters shall

header file

SRS\_BSW\_00400 Parameter shall be selected from

available

SRS\_BSW\_00401 Documentation of multiple instances of

SRS\_BSW\_00404 BSW Modules shall support post-build configuration

SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets

SRS\_BSW\_00406 A static status variable denoting if a

SRS\_BSW\_00410 Compiler switches shall have defined

values

done

SRS\_BSW\_00412 References to c-configuration

separate h-file

SRS\_BSW\_00414 Init functions shall have a pointer to a

SRS\_BSW\_00413 An index-based accessing of the

parameter

SRS\_BSW\_00383 The Basic Software Module

convention

Basic Software Modules

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00040

SWS\_Wdg\_00166

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00166

SWS\_Wdg\_00175

SWS\_Wdg\_00175

18 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

exclusively for one module shall be separated into a dedicated header file

shall report error events only after the

parameter is implemented as "const" it should be placed into a separate c-file

interfaces shall be describable with the

shall not be allowed to enter a wait state

shall provide means to model the defined trigger conditions of schedulable

consistency of data which is shared

documented in the BSW module

processing function(s) has to be

executed in a specific order or sequence

SRS\_BSW\_00429 Access to OS is restricted SWS\_Wdg\_00040

processing functions for read/receive

allowed to be called from task bodies provided by the BSW Scheduler

possibility to define RAM segments which are not to be initialized during

BSW module shall follow the signature provided by RTE to invoke servers via

SRS\_BSW\_00447 Standardizing Include file structure of SWS\_Wdg\_00175

and write/transmit data path

information is done within the DEM

means of the SW-C Template

SRS\_BSW\_00424 BSW module main processing functions

SRS\_BSW\_00425 The BSW module description template

between BSW modules

description template

SRS\_BSW\_00428 A BSW module shall state if its main

SRS\_BSW\_00432 Modules should have separate main

SRS\_BSW\_00433 Main processing functions are only

SRS\_BSW\_00437 Memory mapping shall provide the

startup

SRS\_BSW\_00439 Enable BSW modules to handle interrupts

Rte\_Call API

function

SRS\_BSW\_00440 The callback function invocation by the

SRS\_BSW\_00441 Naming convention for type, macro and

initialized shall be configurable

SRS\_BSW\_00416 The sequence of modules to be

SRS\_BSW\_00417 Software which is not part of the SW-C

SRS\_BSW\_00419 If a pre-compile time configuration

SRS\_BSW\_00422 Pre-de-bouncing of error status

SRS\_BSW\_00423 BSW modules with AUTOSAR

objects

SRS\_BSW\_00426 BSW Modules shall ensure data

SRS\_BSW\_00427 ISR functions shall be defined and

DEM is fully operational.

SWS\_Wdg\_00180, SWS\_Wdg\_00181, SWS\_Wdg\_00182, SWS\_Wdg\_00183

SWS\_Wdg\_00100, SWS\_Wdg\_00101

SWS\_Wdg\_00016, SWS\_Wdg\_00017

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00076

SWS\_Wdg\_00166

SWS\_Wdg\_00031

SWS\_Wdg\_00079

SWS\_Wdg\_00100, SWS\_Wdg\_00101

SWS\_Wdg\_00025, SWS\_Wdg\_00026,

19 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

BSW Modules Implementing Autosar

Application Software shall return a

module shall return immediately

AUTOSAR Basic Software shall implement notification mechanisms of

configuration of notification mechanism

the change of the operation mode leads to degradation of running operations

up conditions depending on the selected

from a wake-up interrupt shall report the

capabilities shall use application buffers

is most efficient in terms of memory and

resetting the interrupt flags and calling the according notification function

modules shall allow the configuration of specific module parameter types at link

initialized in a defined sequence

Service

errors

SRS\_SPAL\_00157 All drivers and handlers of the

SRS\_BSW\_00449 BSW Service APIs used by Autosar

Std\_ReturnType

SRS\_BSW\_00466 Classification of extended production

drivers and handlers

SRS\_SPAL\_12056 All driver modules shall allow the static

SRS\_SPAL\_12057 All driver modules shall implement an interface for initialization

value mode

SRS\_SPAL\_12063 All driver modules shall only support raw

SRS\_SPAL\_12064 All driver modules shall raise an error if

SRS\_SPAL\_12067 All driver modules shall set their wake-

operation mode

SRS\_SPAL\_12068 The modules of the MCAL shall be

SRS\_SPAL\_12069 All drivers of the SPAL that wake up

wake-up reason

SRS\_SPAL\_12077 All drivers shall provide a non blocking implementation

SRS\_SPAL\_12078 The drivers shall be coded in a way that

runtime resources

SRS\_SPAL\_12092 The driver's API shall be accessed by its handler or manager

SRS\_SPAL\_12125 All driver modules shall only initialize the configured resources

SRS\_SPAL\_12129 The ISRs shall be responsible for

SRS\_SPAL\_12263 The implementation of all driver

time

SRS\_SPAL\_12163 All driver modules shall implement an

interface for de-initialization

SRS\_SPAL\_12075 All drivers with random streaming

SRS\_BSW\_00450 A Main function of a un-initialized

SWS\_Wdg\_00017, SWS\_Wdg\_00090, SWS\_Wdg\_00091, SWS\_Wdg\_00092

SWS\_Wdg\_00100, SWS\_Wdg\_00101

SWS\_Wdg\_00051, SWS\_Wdg\_00160

SWS\_Wdg\_00093, SWS\_Wdg\_00094, SWS\_Wdg\_00095, SWS\_Wdg\_00134, SWS\_Wdg\_00135, SWS\_Wdg\_00144,

SWS\_Wdg\_00001, SWS\_Wdg\_00100,

SWS\_Wdg\_00025, SWS\_Wdg\_00026

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00175

SWS\_Wdg\_00160

SWS\_Wdg\_00166

SWS\_Wdg\_00101

SWS\_Wdg\_00077

SWS\_Wdg\_00078

SWS\_Wdg\_00175

SWS\_Wdg\_00175

20 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

SRS\_SPAL\_12265 Configuration data shall be kept constant

detection

SRS\_SPAL\_12267 Wakeup sources shall be initialized by

SRS\_SPAL\_12448 All driver modules shall have a specific

SRS\_SPAL\_12461 Specific rules regarding initialization of

SRS\_SPAL\_12462 The register initialization settings shall be published

SRS\_SPAL\_12463 The register initialization settings shall

SRS\_Wdg\_12015 The watchdog driver shall allow the

SRS\_Wdg\_12018 The watchdog driver shall provide a

SRS\_Wdg\_12019 The watchdog driver shall provide a

SRS\_Wdg\_12105 The watchdog driver shall provide an

SRS\_Wdg\_12106 The disabling of the watchdog shall not

be possible

SRS\_Wdg\_12165 For an external watchdog driver the

SRS\_Wdg\_12166 A driver for an external SPI watchdog

SRS\_Wdg\_12167 The external watchdog driver shall have

SRS\_Wdg\_12168 The source code of the external

watchdog trigger routine.

driver implementations

be combined and forwarded

MCAL drivers and/or the MCU driver

behavior after a development error

controller registers shall apply to all

static configuration of watchdog modes

service for selecting the watchdog mode

initialization service that allows the selection of one of the statically configured watchdog modes

same requirements shall apply like for

shall allow the static configuration of the

a semantically identical API as an

watchdog driver shall be independent from the underlying microcontroller

an internal watchdog driver

required SPI parameters

internal watchdog driver

21 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

**[SWS\_Wdg\_00086]** ⌈The Wdg module shall statically check the configuration parameters (at the latest during compile time) for correctness.⌋ (SRS\_BSW\_00167,

**[SWS\_Wdg\_00031]** ⌈The Wdg module shall not implement an interface for deinitialization/shutdown. If the watchdog supports a de-initialization/shutdown and the environment allows the usage of this feature, the de-initialization/shutdown shall be achieved by calling the Wdg\_SetMode routine with OFF mode parameter.⌋

Rationale: Some watchdogs do not support the de-initialization/shutdown functionality and in some environments this feature must not be used (e.g. in safety

**[SWS\_Wdg\_00034]** ⌈The start address of the watchdog trigger routine shall be statically configurable to a fixed memory location by the user. The user needs to take

Configured memory location is valid for the platform on which driver is being implemented on.This configuration parameter shall only be given if supported/needed

Rationale: This allows the watchdog device to identify the correct trigger input if

**[SWS\_Wdg\_00040]** ⌈If interrupts have to be disabled in order to ensure data consistency or correct functionality of this module (e.g. while switching the watchdog mode or during the watchdog trigger routine), this shall be done by using the corresponding BSW Scheduler functionality if possible (this means definition of an exclusive area). The internal watchdog driver (because it belongs to MCAL) may also directly disable interrupts – see SRS\_BSW\_00429.⌋ (SRS\_BSW\_00426,

**[SWS\_Wdg\_00168]** ⌈Depending on a static configuration (see [ECUC\\_Wdg\\_00147\)](#page-39-0),

Motivation: For certain use cases, e.g. for flash programming in bootloader mode, the

Hint: This is more a requirement for the build environment than for the watchdog module itself. However, since it might also influence the implementation of the code,

the code of the Wdg module is executed either from ROM or from RAM.⌋ ()

watchdog module has to be part of an executable which runs in RAM.

it is stated here and a corresponding configuration parameter is given.

<span id="page-20-0"></span>**7 Functional specification**

<span id="page-20-1"></span>**7.1 General design rules**

(SRS\_BSW\_00336, SRS\_SPAL\_12163)

SRS\_BSW\_00004)

critical systems).

by the hardware.⌋ ()

SRS\_BSW\_00429)

supported by the hardware.

care that

> 0x11 0x12

22 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

*Long Description:* Setting a watchdog mode failed (during initialization or mode switch). *Detection Criteria:* Fail Setting watchdog mode failed (see [SWS\\_Wdg\\_00180\)](#page-22-3)

Pass Setting watchdog mode not failed (see [SWS\\_Wdg\\_00181\)](#page-22-4)

<span id="page-21-6"></span>**[SWS\_Wdg\_00010]** ⌈The Wdg module shall detect the following development errors

⌋ (SRS\_BSW\_00337, SRS\_BSW\_00350, SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

WDG\_E\_DRIVER\_STATE 0x10

WDG\_E\_PARAM\_TIMEOUT 0x13

WDG\_E\_PARAM\_POINTER 0x14

WDG\_E\_PARAM\_MODE WDG\_E\_PARAM\_CONFIG

and exceptions depending on its configuration (development/production mode):

*Type or error Related error code Value [hex]*

Invalid configuration set selection WDG\_E\_INIT\_FAILED 0x15

<span id="page-21-0"></span>**7.2 Error classification**

<span id="page-21-1"></span>**7.2.1 Development Errors**

API service used in wrong context (e.g.

API service called with wrong / inconsistent

The passed timeout value is higher than the

API is called with wrong pointer value (e.g.

module not initialized).

maximum timeout value

<span id="page-21-2"></span>**7.2.2 Runtime errors**

There are no runtime errors.

There are no transient errors.

<span id="page-21-4"></span>**7.2.4 Production errors**

[SWS\_Wdg\_00178]⌈

*Secondary Parameters:* N/A *Time Required:* N/A

⌋ ()

There are no production errors.

<span id="page-21-5"></span>**7.2.5 Extended production errors**

*Error Name:* WDG\_E\_MODE\_FAILED *Short Description:* Setting watchdog mode failed

*Monitor Frequency* Depends on upper layer

<span id="page-21-3"></span>**7.2.3 Transient Faults**

parameter(s)

NULL pointer)

23 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

<span id="page-22-3"></span>[SWS\_Wdg\_00180]⌈ The extended production error WDG\_E\_MODE\_FAILED shall

<span id="page-22-4"></span>[SWS\_Wdg\_00181]⌈ The extended production error WDG\_E\_MODE\_FAILED shall

*Long Description:* Initialization or watchdog mode switch failed because it would disable the

[SWS\\_Wdg\\_00183\)](#page-22-6)

WDG\_E\_DISABLE\_REJECTED shall be reported with FAILED when disabling of the

WDG\_E\_DISABLE\_REJECTED shall be reported with PASSED when disabling of the watchdog mode not failed.⌋ (SRS\_BSW\_00327, SRS\_BSW\_00331,SRS\_BSW\_00466,

watchdog mode failed.⌋ (SRS\_BSW\_00327, SRS\_BSW\_00331,SRS\_BSW\_00466,

For details refer to the chapter 7.3 "Error Detection" in *SWS\_BSWGeneral.*

For details refer to the chapter 7.4 "Error notification" in *SWS\_BSWGeneral.*

watchdog though this is not allowed in this configuration

Pass Disabling watchdog mode not failed (see

Fail Disabling watchdog mode failed (see [SWS\\_Wdg\\_00182\)](#page-22-5)

be reported with FAILED when setting of the watchdog mode failed.⌋ (SRS\_BSW\_00327, SRS\_BSW\_00331,SRS\_BSW\_00466, SRS\_BSW\_00385)

(SRS\_BSW\_00327, SRS\_BSW\_00331,SRS\_BSW\_00466, SRS\_BSW\_00385)

*Error Name:* WDG\_E\_DISABLE\_REJECTED *Short Description:* Disabling watchdog mode failed

*Monitor Frequency* Depends on upper layer

<span id="page-22-5"></span>[SWS\_Wdg\_00182]⌈ The extended production error

<span id="page-22-6"></span>[SWS\_Wdg\_00183]⌈ The extended production error

[SWS\_Wdg\_00179]⌈

*Detection Criteria:*

SRS\_BSW\_00385)

SRS\_BSW\_00385)

<span id="page-22-0"></span>**7.3 Error detection**

<span id="page-22-1"></span>**7.4 Error notification**

<span id="page-22-2"></span>**7.5 External watchdog driver**

⌋ ()

*Secondary Parameters:* N/A *Time Required:* N/A

be reported with PASSED when setting of the watchdog mode not failed.⌋

24 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

**[SWS\_Wdg\_00076]** ⌈To access the external watchdog hardware, the corresponding Wdg module instance shall use the functionality and API of the corresponding

<span id="page-23-1"></span>**[SWS\_Wdg\_00162]** ⌈The routine servicing an external watchdog shall be implemented by usage of an own internal hardware timer to be independent from

Hint: An external watchdog driver is part of the Onboard Device Abstraction Layer

**[SWS\_Wdg\_00077]** ⌈A Wdg module for an external watchdog shall satisfy the same functional requirements and offer the same functional scope as a Wdg module for an internal watchdog. Hence their respective APIs are semantically identical.⌋

**[SWS\_Wdg\_00078]** ⌈The Wdg module shall add all parameters required for accessing the external watchdog hardware, e.g. the used SPI channel or DIO port, to the module's published parameters and to the module's configuration parameters.⌋

**[SWS\_Wdg\_00161]** ⌈To access the internal watchdog hardware, the corresponding Wdg module instance shall access the hardware for watchdog servicing directly.⌋ ()

Hint: An internal watchdog driver is part of the Microcontroller Abstraction Layer (see

<span id="page-23-2"></span>**[SWS\_Wdg\_00166]** ⌈The routine servicing an internal watchdog shall be implemented as an interrupt routine driven by a hardware timer⌋ (SRS\_BSW\_00427, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00439, SRS\_SPAL\_12129, SRS\_Wdg\_12019)

If the watchdog servicing routine is implemented as an interrupt routine (i.e. as a cat1 or cat2 interrupt routine and not via the GPT), it shall be described in the Basic Software Module Description and the implementation shall follow the requirements for interrupt handling as given by [\[2\]](#page-8-6) and [\[2\]](#page-8-6) [\[3\]](#page-8-7) (SRS\_BSW\_00427, SRS\_BSW\_00325, SRS\_BSW\_00439, SRS\_BSW\_00314, SRS\_BSW\_00429,

In both cases, the watchdog servicing routine runs in interrupt context.

handler or driver, e.g. the SPI handler or DIO driver.⌋ (SRS\_SPAL\_12092)

This architectural discrepancy will be resolved in an upcoming release.

other peripherals or by using a GPT driver callback ⌋

(see [\[1\]\)](#page-8-5), which excludes direct hardware access.

(SRS\_Wdg\_12165)

(SRS\_Wdg\_12166)

Notes:

SRS\_SPAL\_12129).

<span id="page-23-0"></span>**7.6 Internal watchdog driver**

[\[1\]\)](#page-8-5), which allows direct hardware access.

25 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

<span id="page-24-0"></span>**7.7 Triggering concept to support windowed watchdogs**

changed leading to the requirements explained in this chapter.

the Wdg Driver stops triggering and the watchdog expires.

condition (e.g. during startup / shutdown).⌋ (SRS\_Wdg\_12019)

hardware from the logical control.

a windowed watchdog can be met.

minimum timing jitter.

minimum latencies.

shall remain unchanged.

watchdog.⌋ (SRS\_Wdg\_12019)

(SRS\_Wdg\_12019)

In former versions of this specification, the watchdog servicing routine was called from an upper layer of the software which made it difficult to guarantee timing constraints namely for windowed watchdog conditions. This concept has been

The basic idea of this concept is to decouple the timing for servicing the watchdog

As already stated by [SWS\\_Wdg\\_00162](#page-23-1) and [SWS\\_Wdg\\_00166,](#page-23-2) the time base for triggering the watchdog shall be provided by means of a hardware. This ensures

These two requirements [SWS\\_Wdg\\_00162](#page-23-1) and [SWS\\_Wdg\\_00166](#page-23-2) also imply that servicing of the watchdog hardware is done directly from a timer ISR. This ensures

These two conditions – minimum jitter and latencies - ensure that the time window of

The Wdg Driver expects, that the logical control of the watchdog (whether the watchdog shall be triggered or not) shall be the responsibility of the environment, e.g. the Wdg Manager, so that the basic concepts of the Wdg Manager (alive supervision)

**[SWS\_Wdg\_00144]** ⌈The Wdg Manager (or other entities) shall control the watchdog driver via a so called trigger condition: as long as the trigger condition is valid the Wdg Driver services the watchdog hardware, if the trigger condition becomes invalid

The semantics of the trigger condition can be interpreted as a "permission to service the watchdog for the next n milliseconds". Within this time frame the trigger condition

Handover of the watchdog control logic is simply done by shared usage of the trigger

**[SWS\_Wdg\_00134]** ⌈If the trigger counter is greater than zero, the watchdog servicing routine shall decrement the trigger counter and trigger the hardware

**[SWS\_Wdg\_00135]** ⌈If the trigger counter has reached zero, the watchdog servicing routine shall do nothing (i.e. the watchdog is not triggered and will therefore expire).⌋

**[SWS\_Wdg\_00093]** ⌈If the watchdog hardware requires an activation code which can be configured or changed, the Wdg Driver shall handle the activation code internally. In this case, the Wdg Driver shall pass the correct activation code to the watchdog hardware and the watchdog hardware in turn shall update the Wdg

has to be updated by the controlling entity else the watchdog will expire.

26 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

module's internal variable where the next expected access code is stored.⌋

**[SWS\_Wdg\_00094]** ⌈If the watchdog hardware requires an activation code which can be configured or changed, the trigger cycle of the Wdg Driver shall be defined with a value so that updating the activation code by the watchdog hardware can be

**[SWS\_Wdg\_00095]** ⌈If the watchdog hardware requires an activation code which can be configured or changed and the initial activation code can be configured, the activation code shall be provided in the Wdg Driver's configuration set. If the activation code is fixed for a particular hardware the above requirement can be

**[SWS\_Wdg\_00035]** ⌈When development error detection is enabled for the Wdg Driver module: the watchdog servicing routine shall check whether the Wdg module's state is WDG\_IDLE (meaning the watchdog driver and hardware are initialized and the watchdog is currently not being triggered or switched). If this is not the case, the function shall not trigger the watchdog hardware but raise the development error

**[SWS\_Wdg\_00052]** ⌈When development error detection is enabled for the Wdg Driver module: the watchdog servicing routine shall set the Wdg module's state to WDG\_BUSY during its execution (indicating, that the module is busy) and shall reset the module's state to WDG\_IDLE (indicating, that the module is initialized and not

Note: This specification prescribes the symbols WDG\_IDLE and WDG\_BUSY only, if they are externally visible, e.g. for debugging (see SRS\_BSW\_00335). Choosing the

Hint for the integration: The Wdg module's environment shall make sure that the Wdg

Driver module has been initialized before watchdog servicing routine is called.

(SRS\_Wdg\_12019)

⌋ (SRS\_Wdg\_12019)

guaranteed (see **[Figure 3](#page-34-1)**).

ignored.⌋ (SRS\_Wdg\_12019)

WDG\_E\_DRIVER\_STATE.⌋ (SRS\_BSW\_00337)

busy) as last operation before it returns.⌋ (SRS\_BSW\_00337)

data type for the status variable is up to the implementation.

27 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

const Wdg\_ConfigType\* ConfigPtr

*Parameters (in):* ConfigPtr Pointer to configuration set.

*Description:* Used for pointers to structures holding configuration data provided to the Wdg

module initialization routine for configuration of the module and watchdog

Structure to hold the watchdog driver configuration set.

**[SWS\_Wdg\_00172]** ⌈If more than one watchdog driver instance exits on an ECU (namely an external and an internal one) the API names and instance specific type names specified in this chapter shall be made unique by expansion according to

In this chapter all types included from the following files are listed:

Dem\_EventStatusType

Std\_VersionInfoType

<span id="page-26-0"></span>**8 API specification**

<span id="page-26-1"></span>**8.1 Imported types** 

**[SWS\_Wdg\_00105]** ⌈

⌋ ()

*Module Imported Type* Dem Dem\_EventIdType

Std\_Types Std\_ReturnType

WdgIf WdgIf\_ModeType

*Name:* Wdg\_ConfigType *Type:* Structure *Range:* Hardware

> dependent structure

hardware.

<span id="page-26-2"></span>**8.2 Type definitions**

<span id="page-26-3"></span>**8.2.1 Wdg\_ConfigType**

**[SWS\_Wdg\_00171]** ⌈

⌋ (SRS\_BSW\_00414)

**[SWS\_Wdg\_00106]** ⌈ *Service name:* Wdg\_Init

*Service ID[hex]:* 0x00

*Parameters* None

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-26-5"></span>**8.3.1 Wdg\_Init**

<span id="page-26-4"></span>**8.3 Function definitions**

*Syntax:* void Wdg\_Init(

)

SRS\_BSW\_00347. ⌋ (SRS\_BSW\_00347)

28 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

**[SWS\_Wdg\_00019]** ⌈When development error detection is enabled for the Wdg module: The Wdg\_Init function shall set the Wdg module's internal state from WDG\_UNINIT (the default state indicating a non-initialized module) to WDG\_IDLE if

*(inout):*

Note:

*Parameters (out):* None *Return value:* None

also SRS\_BSW\_00314).

*Description:* Initializes the module.

⌋ (SRS\_BSW\_00358, SRS\_BSW\_00414)

influence/depend on other (hardware) modules.

**[SWS\_Wdg\_00001]** ⌈The Wdg\_Init function shall initialize the Wdg module and the watchdog hardware, i.e. it shall set the default watchdog mode and timeout period as provided in the configuration set.⌋ (SRS\_BSW\_00400, SRS\_BSW\_00101, SRS\_Wdg\_12105)

Via post-build configuration, the user can choose the configuration set to be used with the Wdg\_Init function from a limited number of statically configured sets (see

**[SWS\_Wdg\_00100]** ⌈The Wdg\_Init function shall initialize all global variables of the Wdg module and set the default watchdog mode and initial timeout period⌋

**[SWS\_Wdg\_00101]** ⌈The Wdg\_Init function shall initialize those controller registers that are needed for controlling the watchdog hardware and that do not

Registers that can influence or depend on other modules are initialized by a common system module.⌋ (SRS\_SPAL\_12057, SRS\_SPAL\_12125, SRS\_SPAL\_12461, SRS\_Wdg\_12105)

**[SWS\_Wdg\_00025]** ⌈If disabling the watchdog is not allowed (because pre-compile configuration parameter WdgDisableAllowed==OFF) and if the default mode given in the provided configuration set disables the watchdog, the Wdg\_Init function shall not execute the initialization but raise the extended production error WDG\_E\_DISABLE\_REJECTED.⌋ (SRS\_BSW\_00323, SRS\_SPAL\_12163, SRS\_Wdg\_12106)

**[SWS\_Wdg\_00173]** ⌈If switching the Wdg module and the watchdog hardware into the default mode is not possible, e.g. because of inconsistent mode settings or because some timing constraints have not been met, the Wdg\_Init function shall

**[SWS\_Wdg\_00090]** ⌈When development error detection is enabled for the Wdg module: The Wdg\_Init function shall check that the (hardware specific) contents of the given configuration set is within the allowed boundaries. If this error is detected, the function Wdg\_Init shall not execute the initialization but raise the extended error

(SRS\_SPAL\_12057, SRS\_SPAL\_12125, SRS\_SPAL\_12461, SRS\_Wdg\_12105)

raise the extended production error WDG\_E\_MODE\_FAILED.⌋ ()

WDG\_E\_PARAM\_CONFIG.⌋ (SRS\_BSW\_00323, SRS\_SPAL\_12448)

the initialization was successful.⌋ (SRS\_BSW\_00406, SRS\_BSW\_00335)

29 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

Note: This specification prescribes the symbols WDG\_IDLE and WDG\_UNINIT only, if they are externally visible, e.g. for debugging (see SRS\_BSW\_00335). Choosing

> Mode One of the following statically configured modes: 1. WDGIF\_OFF\_MODE 2. WDGIF\_SLOW\_MODE 3. WDGIF\_FAST\_MODE

**[SWS\_Wdg\_00160]** ⌈The function Wdg\_SetMode shall switch the watchdog driver from the current watchdog mode into the mode given by the argument Mode. This means: By choosing one of a limited number of statically configured settings (e.g. toggle or window watchdog, different timeout periods) the Wdg module and the

**[SWS\_Wdg\_00051]** ⌈The configuration set provided to the Wdg module's initialization routine shall contain the hardware / driver specific parameters to be used

**[SWS\_Wdg\_00145]** ⌈The Wdg\_SetMode function shall reset the watchdog timeout counter based on the new watchdog mode i.e. the timeout frame remaining shall be

**[SWS\_Wdg\_00103]** ⌈The Wdg\_SetMode function shall return E\_OK if the mode switch has been executed completely and successfully, i.e. all parameters of the

**[SWS\_Wdg\_00016]** ⌈If switching the Wdg module and the watchdog hardware into the requested mode is not possible, e.g. because of inconsistent mode settings or because some timing constraints have not been met, the Wdg\_SetMode function

Wdg module and the watchdog hardware have been set to the new values⌋ ()

watchdog hardware are switched to one of the following three different modes:

WDGIF\_FAST\_MODE ⌋ (SRS\_Wdg\_12015, SRS\_Wdg\_12018)

the data type for the status variable is up to the implementation.

WdgIf\_ModeType Mode

<span id="page-28-0"></span>**8.3.2 Wdg\_SetMode**

**[SWS\_Wdg\_00107]** ⌈

*Service ID[hex]:* 0x01

*Parameters (out):* None

 WDGIF\_OFF\_MODE WDGIF\_SLOW\_MODE

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Service name:* Wdg\_SetMode

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

)

None

*Return value:* Std\_ReturnType Std\_ReturnType. *Description:* Switches the watchdog into the mode Mode.

in the different watchdog modes.⌋ (SRS\_Wdg\_12015)

recalculated based on a changed trigger period.⌋ ()

*Syntax:* Std\_ReturnType Wdg\_SetMode(

30 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

shall return the value E\_NOT\_OK and raise the extended production error

**[SWS\_Wdg\_00026]** ⌈If disabling the watchdog is not allowed (e.g. in safety relevant systems, se[eECUC\\_Wdg\\_00115\)](#page-37-1) the Wdg\_SetMode function shall check whether the settings for the requested mode would disable the watchdog. In this case, the function shall not execute the mode switch but raise the extended production error WDG\_E\_DISABLE\_REJECTED and return with the value E\_NOT\_OK.⌋

**[SWS\_Wdg\_00091]** ⌈When development error detection is enabled for the Wdg module: The Wdg\_SetMode function shall check that the parameter Mode is within the allowed range. If this is not the case, the function shall not execute the mode switch but raise development error WDG\_E\_PARAM\_MODE and return with the value

**[SWS\_Wdg\_00092]** ⌈When development error detection is enabled for the Wdg module: The Wdg\_SetMode function shall check that the (hardware specific) settings for the requested mode are within the allowed boundaries. If this is not the case, the function shall not execute the mode switch but raise the development error WDG\_E\_PARAM\_MODE and return with the value E\_NOT\_OK. ⌋ (SRS\_BSW\_00323,

**[SWS\_Wdg\_00017]** ⌈When development error detection is enabled for the Wdg module: The Wdg\_SetMode function shall check that the Wdg module's state is WDG\_IDLE (meaning the Wdg module and the watchdog hardware are initialized and the watchdog is currently not being triggered or switched). If this is not the case, the function shall not execute the mode switch but raise the development error WDG\_E\_DRIVER\_STATE and return with the value E\_NOT\_OK. ⌋ (SRS\_BSW\_00335,

**[SWS\_Wdg\_00018]** ⌈When development error detection is enabled for the Wdg module: The function Wdg\_SetMode shall set the Wdg module's state to WDG\_BUSY during its execution (indicating, that the module is busy) and shall reset the Wdg module's state to WDG\_IDLE as last operation before it returns to the caller. ⌋

Note: This specification prescribes the symbols WDG\_IDLE and WDG\_BUSY only, if they are externally visible, e.g. for debugging (see SRS\_BSW\_00335). Choosing the

data type for the status variable is up to the implementation.

WDG\_E\_MODE\_FAILED.⌋ (SRS\_SPAL\_12064)

(SRS\_BSW\_00323, SRS\_SPAL\_12163, SRS\_Wdg\_12106)

E\_NOT\_OK⌋ (SRS\_BSW\_00323, SRS\_SPAL\_12448)

SRS\_SPAL\_12448)

(SRS\_BSW\_00335)

**[SWS\_Wdg\_00155]** ⌈

SRS\_SPAL\_12064, SRS\_SPAL\_12448)

<span id="page-29-0"></span>**8.3.3 Wdg\_SetTriggerCondition**

*Service name:* Wdg\_SetTriggerCondition

)

*Syntax:* void Wdg\_SetTriggerCondition( uint16 timeout

31 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

Std\_VersionInfoType\* versioninfo

*Service ID[hex]:* 0x03

*Parameters (out):* None *Return value:* None

⌋ (SRS\_BSW\_00343)

internally by the Wdg module.⌋ ()

Wdg\_SetTriggerCondition.⌋ ()

<span id="page-30-0"></span>**8.3.4 Wdg\_GetVersionInfo**

*Service name:* Wdg\_GetVersionInfo

)

None

*Syntax:* void Wdg\_GetVersionInfo(

**[SWS\_Wdg\_00109]** ⌈

*Service ID[hex]:* 0x04

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

None

*Description:* Sets the timeout value for the trigger counter.

*Parameters (in):* timeout Timeout value (milliseconds) for setting the trigger counter.

watchdog timeout counter according to the timeout value passed.⌋ ()

calculating the counter value from the timeout parameter.⌋ ()

error WDG\_E\_PARAM\_TIMEOUT and return to the caller.⌋ ()

**[SWS\_Wdg\_00136]** ⌈The function Wdg\_SetTriggerCondition shall reset the

**[SWS\_Wdg\_00138]** ⌈The timeout value passed shall be interpreted as 'milliseconds'. The conversion from milliseconds to the corresponding counter value shall be done

**[SWS\_Wdg\_00139]** ⌈The current watchdog mode shall be taken into account when

**[SWS\_Wdg\_00140]** ⌈This function shall also allow to set "0" as the time frame for triggering which will result in an (almost) immediate stop of the watchdog triggering and an (almost) instantaneous watchdog reset of the ECU. In case the counter value stored inside watchdog has the value "0", the service Wdg\_SetTriggerCondition shall do nothing, which means it shall ignore the counter passed by the parameter to

**[SWS\_Wdg\_00146]** ⌈When development error detection is enabled for the module: The function Wdg\_SetTriggerCondition shall check that the timeout parameter given is less or equal to the maximum timeout value (WdgMaxTimeout). If this is not the case the function shall not reload the timeout counter but raise the development

32 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

This chapter lists all interfaces which are required to fulfill an optional functionality of

Dem\_SetEventStatus Called by SW-Cs or BSW modules to report monitor status information

ignore the return value.

Det\_ReportError Service to report development errors.

to the Dem. BSW modules calling Dem\_SetEventStatus can safely

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

**[SWS\_Wdg\_00174]** ⌈If development error detection is enabled for the Wdg Driver module, the function Wdg\_GetVersionInfo shall raise WDG\_E\_PARAM\_POINTER, if

This chapter lists all functions provided by the Wdg module to lower layer modules.

This chapter lists all functions provided by the Wdg module and called directly by the

This chapter lists all functions that the Wdg module requires from other modules.

*Description:* Returns the version information of the module.

the argument is a NULL pointer and return without any action.⌋ ()

*Return value:* None

<span id="page-31-0"></span>**8.4 Call-back Notifications**

<span id="page-31-1"></span>**8.5 Scheduled functions**

<span id="page-31-2"></span>**8.6 Expected interfaces**

<span id="page-31-3"></span>**8.6.1 Mandatory interfaces**

<span id="page-31-4"></span>**8.6.2 Optional interfaces**

*API function Description*

**[SWS\_Wdg\_00111]** ⌈

the module.

⌋ ()

Basic Software Module Scheduler.

The Wdg module has no call back notifications

The Wdg module has no scheduled functions.

This module does not require any mandatory interfaces.

⌋ ()

33 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

In addition to the functions listed above, further functions might be used to access the

external watchdog over Dio or Spi.

This module does not require any configurable interfaces.

<span id="page-32-0"></span>**8.6.3 Configurable interfaces**

Wdg\_SetTriggerCondition(uint16)

WdgIf\_ModeType)

Wdg\_SetMode()

«module» Wdg

34 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

<span id="page-33-0"></span>**9 Sequence diagrams**

«module» WdgM

the trigger condition.

«module» EcuM

switching.

<span id="page-33-1"></span>**9.1 Watchdog initialization, setting trigger condition and mode.**

Wdg\_Init(const Wdg\_ConfigType\*) Wdg\_Init()

WdgIf\_SetTriggerCondition(uint8,

WdgIf\_SetMode(Std\_ReturnType, uint8,

WdgIf\_SetMode()

**Figure 2:** Sequence of watchdog initialization, setting trigger condition and mode

uint16)

The diagram shows the sequence to initialize the Wdg module, to set the trigger condition and to change the watchdog mode. Note that this is only an example. Especially, another "client" module than the Watchdog Manager (WdgM) could set

> «module» WdgIf

Wdg\_SetTriggerCondition() WdgIf\_SetTriggerCondition()

WdgIf\_ModeType) Wdg\_SetMode(Std\_ReturnType,

> trigger WDG hardware() update activation code()

> trigger WDG hardware() update activation code()

trigger WDG hardware() update activation code()

«Peripheral» Watchdog Hardware

Hint: Access to external Wdg hardware will be done via peripheral drivers as SPI or DIO.

35 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

<span id="page-34-0"></span>**9.2 Data exchange between watchdog driver and hardware**

accessed directly, but only via drivers of the MCAL layer, like SPI or DIO.

Wdg\_SetTriggerCondition()

Wdg\_SetTriggerCondition()

<span id="page-34-1"></span>**Figure 3**: Data exchange between watchdog driver and hardware

«module» WdgIf

uint16) Wdg\_SetTriggerCondition(uint16)

uint16) Wdg\_SetTriggerCondition(uint16)

WdgIf\_SetTriggerCondition(uint8,

WdgIf\_SetTriggerCondition()

WdgIf\_SetTriggerCondition(uint8,

WdgIf\_SetTriggerCondition()

«module» WdgM

The diagram shows the sequence to trigger the watchdog hardware. Note that this is only an example. For an external watchdog, the watchdog hardware cannot be

> «module» Wdg

Timer Hardware

interrupt()

interrupt()

interrupt()

36 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

<span id="page-35-0"></span>**10 Configuration specification**

<span id="page-35-1"></span>**10.1 How to read this chapter**

comprehension.

*SWS\_BSWGeneral.*

Wdg.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter 10.1 describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

Chapter 10.3 specifies published information of the module Wdg.

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-specific error

Configuration items for the different watchdog settings, including those for external watchdog hardware.

<span id="page-36-3"></span>Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

error "Initialization or mode switch failed because it would disable the

error occurs. The EventId is taken from the referenced

Note: All postbuild parameters are handled via this container.

37 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

*Description* Reference to the DemEventParameter which shall be issued when the

<span id="page-36-0"></span>**10.2 Containers and configuration parameters**

*SWS Item* **ECUC\_Wdg\_00073 :** 

*Container Name Multiplicity Scope / Dependency* 

0..1

*Module Name Wdg*

*Post-Build Variant Support* true

*Included Containers* 

s

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

WdgDemEventParameterRef

WdgSettingsConfig 1

<span id="page-36-2"></span>**10.2.2 WdgDemEventParameterRefs**

*SWS Item* **ECUC\_Wdg\_00148 :** 

*SWS Item* **ECUC\_Wdg\_00150 :** 

*Name* WDG\_E\_DISABLE\_REJECTED *Parent Container* WdgDemEventParameterRefs

*Container Name* WdgDemEventParameterRefs

<span id="page-36-1"></span>**10.2.1 Wdg**

meanings of the parameters describe Chapters [7](#page-20-0) and Chapter [8.](#page-26-0)

*Module Description* Configuration of the Wdg (Watchdog driver) module.

The following chapters summarize all configuration parameters. The detailed

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

references. WdgGeneral 1 All general parameters of the watchdog driver are collected

WdgPublishedInformation 1 Container holding all Wdg specific published information parameters

here.

specific error references.

watchdog" has occurred.

*Type* Symbolic name reference to [ DemEventParameter ]

*Multiplicity Configuration Pre-compile time* X All Variants

38 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

*Class Link time* --

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Container Name* WdgGeneral

*Parent Container* WdgGeneral

*SWS Item* **ECUC\_Wdg\_00114 :** 

*SWS Item* **ECUC\_Wdg\_00115 :**  *Name* WdgDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Wdg\_00116 :**  *Name* WdgDisableAllowed

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Multiplicity Configuration* 

*No Included Containers* 

<span id="page-37-0"></span>**10.2.3 WdgGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* WdgGeneral

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Wdg\_00149 :**  *Name* WDG\_E\_MODE\_FAILED *Parent Container* WdgDemEventParameterRefs

*Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to the DemEventParameter which shall be issued when the

*Pre-compile time* X All Variants

error "Setting a watchdog mode failed (during initialization or mode

*Value Configuration Class Pre-compile time* X All Variants

switch)" has occurred.

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* All general parameters of the watchdog driver are collected here.

*Description* Switches the development error detection and notification on or off.

<span id="page-37-1"></span> true: detection and notification is enabled. false: detection and notification is disabled.

39 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

*Description* The maximum timeout (sec) to which the watchdog trigger condition can

*Description* Compile switch to allow / forbid disabling the watchdog driver during

*Link time* -- *Post-build time* --

*Description* Specifies the InstanceId of this module instance. If only one instance is

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* The initial timeout (sec) for the trigger condition to be initialized during Init

function. It shall be not larger than WdgMaxTimeout.

present it shall have the Id 0.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

be initialized.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

True: Disabling the watchdog driver at runtime is allowed. False: Disabling the watchdog driver at runtime is not allowed.

with the corresponding settings for the watchdog manager.

dependency: Safety relevant compile switch, this has to be in accordance

runtime.

*Value Configuration Class Pre-compile time* X All Variants

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Wdg\_00117 :** 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* WdgIndex *Parent Container* WdgGeneral

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Wdg\_00130 :**  *Name* WdgInitialTimeout *Parent Container* WdgGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Wdg\_00131 :**  *Name* WdgMaxTimeout *Parent Container* WdgGeneral

*Type* EcucFloatParamDef

*Range* [0 .. 65.535]

*Range* [0 .. 65.535]

*Scope / Dependency* scope: local

40 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

*Link time* -- *Post-build time* --

<span id="page-39-0"></span>as required with the particular microcontroller.

*Link time* -- *Post-build time* --

*Description* Location (memory address) of the watchdog trigger routine.

*Link time* -- *Post-build time* --

*Description* Compile switch to enable / disable the version information API

 True: API enabled False: API disabled

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

system.

*Description* Represents the watchdog driver execution area is either from ROM(Flash) or RAM

*Range* RAM Watchdog driver to be executed out of

*Pre-compile time* X All Variants

RAM area

ROM area

dependency: Only relevant if provided by hardware and needed by the

ROM Watchdog driver to be executed out of

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Wdg\_00147 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Wdg\_00118 :**  *Name* WdgTriggerLocation

*Type* EcucFunctionNameDef

*Parent Container* WdgGeneral

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Wdg\_00119 :**  *Name* WdgVersionInfoApi *Parent Container* WdgGeneral

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Name* WdgRunArea *Parent Container* WdgGeneral

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

Configuration items for the different watchdog settings, including those for

Note: All postbuild parameters are handled via this container.

WDGIF\_OFF\_MODE Default watchdog mode is "off" WDGIF\_SLOW\_MODE Default watchdog mode is "slow"

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: "Off" mode only possible if disabling the watchdog driver is allowed.

41 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

*Description* Hardware dependent settings for the watchdog driver's "fast" mode.

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Wdg\_00082 :**  *Container Name* WdgSettingsConfig

external watchdog hardware.

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Included Containers* 

<span id="page-40-1"></span>**10.2.5 WdgSettingsFast**

*Configuration Parameters* 

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

Note:

*SWS Item* **ECUC\_Wdg\_00120 :**  *Name* WdgDefaultMode *Parent Container* WdgSettingsConfig

*Type* EcucEnumerationParamDef

scope: local

*Container Name Multiplicity Scope / Dependency* 

parameters, but these could not be standardized.

*SWS Item* **ECUC\_Wdg\_00121 :**  *Container Name* WdgSettingsFast

*Description* Default mode for watchdog driver initialization.

ImplementationType: WdgIf\_ModeType

*Range* WDGIF\_FAST\_MODE Default watchdog mode is "fast"

WdgExternalConfiguration 0..1 Configuration items for an external watchdog hardware

mode.

mode.

mode.

WdgSettingsFast 1 Hardware dependent settings for the watchdog driver's "fast"

WdgSettingsOff 1 Hardware dependent settings for the watchdog driver's "off"

WdgSettingsSlow 1 Hardware dependent settings for the watchdog driver's "slow"

The three modes are provided as containers for the reason that they might be referred by other modules and hence no parameters are needed. However those containers might be extended by the vendor (resp. hardware) specific configuration

*Description* 

<span id="page-40-0"></span>**10.2.4 WdgSettingsConfig**

42 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

*No Included Containers* 

<span id="page-41-0"></span>**10.2.6 WdgSettingsSlow**

*Configuration Parameters* 

<span id="page-41-1"></span>**10.2.7 WdgSettingsOff**

*Configuration Parameters* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*No Included Containers* 

*No Included Containers* 

*SWS Item* **ECUC\_Wdg\_00123 :**  *Container Name* WdgSettingsSlow

*SWS Item* **ECUC\_Wdg\_00122 :**  *Container Name* WdgSettingsOff

*SWS Item* **ECUC\_Wdg\_00112 :**  *Container Name* WdgExternalConfiguration

*SWS Item* **ECUC\_Wdg\_00113 :**  *Name* WdgExternalContainerRef *Parent Container* WdgExternalConfiguration

*Description* Reference to either

<span id="page-41-2"></span>**10.2.8 WdgExternalConfiguration**

*Description* Hardware dependent settings for the watchdog driver's "slow" mode.

*Description* Hardware dependent settings for the watchdog driver's "off" mode.

connected via DIO pins

hardware is accessed via SPI

a DioChannelGroup container in case the hardware watchdog is

an SpiSequenceConfiguration container in case the watchdog

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Configuration items for an external watchdog hardware

*Type* Choice reference to [ DioChannelGroup , SpiSequence ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

dependency: See DIO resp. SPI SWS

43 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

*Description* Container holding all Wdg specific published information parameters

WDG\_TOGGLE -- WDG\_WINDOW --

*Published Information* X All Variants

WdgTriggerMode is only published for information purposes; this parameter is not used to configure the Watchdog Driver or the modules using the Watchdog Driver.

<span id="page-42-0"></span>**10.3Published information**

<span id="page-42-1"></span>**10.3.1 WdgPublishedInformation**

*SWS Item* **ECUC\_Wdg\_00127 :**  *Name* WdgTriggerMode

*Parent Container* WdgPublishedInformation

*Type* EcucEnumerationParamDef

scope: local

*Description* Watchdog trigger mode (toggle/window/both)

*Range* WDG\_BOTH --

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*No Included Containers* 

*Configuration* 

*Value* 

*Class* 

Note:

*Scope / Dependency* 

*SWS Item* **ECUC\_Wdg\_00074 :**  *Container Name* WdgPublishedInformation

44 of 44 Document ID 039: AUTOSAR\_SWS\_WatchdogDriver - AUTOSAR confidential -

<span id="page-43-0"></span>**11 Not applicable requirements**

SRS\_SPAL\_12265, SRS\_Wdg\_12167, SRS\_Wdg\_12168)

**[SWS\_Wdg\_00175]** ⌈ These requirements are not applicable to this specification**.**⌋ (SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00170, SRS\_BSW\_00419, SRS\_BSW\_00383, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00428, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00450, SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00007, SRS\_BSW\_00413, SRS\_BSW\_00441, SRS\_BSW\_00307, SRS\_BSW\_00373, SRS\_BSW\_00410, SRS\_BSW\_00447, SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00449, SRS\_BSW\_00377, SRS\_BSW\_00304, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00371, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00440, SRS\_BSW\_00330, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_BSW\_00334, SRS\_SPAL\_12056, SRS\_SPAL\_12267, SRS\_SPAL\_12462, SRS\_SPAL\_12463, SRS\_SPAL\_12068, SRS\_SPAL\_12069, SRS\_SPAL\_00157, SRS\_SPAL\_12063, SRS\_SPAL\_12075, SRS\_SPAL\_12067, SRS\_SPAL\_12077, SRS\_SPAL\_12078,