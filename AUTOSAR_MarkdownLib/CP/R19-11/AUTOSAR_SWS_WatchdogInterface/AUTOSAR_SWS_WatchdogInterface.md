1 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Watchdog

Interface

 Corrected error codes Removed the error code

 Corrected uptrace of [SWS\_WdgIf\_00046]

Final to published

 Header File Cleanup Editorial changes

Minor fixes

Editorial changes

Editorial changes

documentation

Artifact path fixed

to development errors.

WDGIF\_E\_INV\_POINTER

 Cleanup diagrams in chapter 10 Changed Document Status from

Renaming – default errors changed

Minor corrections / clarifications /

Removed chapter(s) on change

editorial changes; For details please refer to the ChangeDocumentation

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 41

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

Reworked according to the new

SWS\_BSWGeneral New indexing scheme for

Modification in DeviceIndex

Modifications for windowed

Further maintenance for R4.0

The main bullets summarizing the

Contents generated from AUTOSAR

Tables of chapter 8 has been

Document meta information

Small layout adaptations made

 In chapter 5.1.2 the file include structure has been changed to comply with the SPAL general

 Document structure adapted to common Release 2.0 SWS

watchdog concept

Legal disclaimer revised

Legal disclaimer revised

changes are

replaced with

BSW model

extended

Template

Initial release

include structure. Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

New template with requirements

 Update of module version check, addition of invalid pointer as error code and checking for null pointer

requirements

traceability

2 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

Administration

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

3 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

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

10.2.2 WdgIfGeneral [....................................................................................](#page-25-2) 26 10.2.3 WdgIfDevice [......................................................................................](#page-26-0) 27 10.3 Published parameters [..............................................................................](#page-28-0) 29

11 [Not applicable requirements..............................................................................](#page-29-0) 30

5 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

6 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

<span id="page-5-0"></span>**1 Introduction and functional overview**

AUTOSAR Basic Software module Watchdog Interface.

and functionality of the underlying driver.

This specification describes the functionality, API and the configuration of the

In case of more than one watchdog device and watchdog driver (e.g. both an internal software watchdog and an external hardware watchdog) being used on an ECU, this module allows the watchdog manager (or any other client of the watchdog) to select the correct watchdog driver - and thus the watchdog device - while retaining the API

The Watchdog Interface is part of the Onboard Device Abstraction Layer (see [\[1\]\)](#page-7-4).

⌋ (SRS\_Wdg\_12165, SRS\_Wdg\_12167, SRS\_MemHwAb\_14019)

**[SWS\_WdgIf\_00026]**⌈ The Watchdog Interface provides uniform access to services of the underlying watchdog drivers like mode switching and setting trigger conditions

7 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

<span id="page-6-0"></span>**2 Acronyms and abbreviations**

*Note: For this module there are no local acronyms and abbreviations. All used acronyms and abbreviations should be contained in the AUTOSAR glossary.*

8 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[9\]](#page-7-5) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-7-0"></span>**3 Related documentation**

<span id="page-7-1"></span>**3.1 Input documents** 

<span id="page-7-4"></span>[1] Layered Software Architecture

[3] General Requirements on SPAL

<span id="page-7-6"></span>[5] Specification of Watchdog Driver

[6] Specification of Default Error Tracer

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_SWS\_WatchdogDriver.pdf

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

[7] Basic Software Module Description Template

[8] AUTOSAR Requirements on Watchdog Driver AUTOSAR\_SRS\_WatchdogDriver.pdf

<span id="page-7-5"></span>[9] General Specification of Basic Software Modules

BSW General), which is also valid for Watchdog Interface.

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-7-2"></span>**3.2 Related standards and norms**

required specification for Watchdog Interface.

<span id="page-7-3"></span>**3.3 Related specification**

None

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[4] Requirements on Memory Hardware Abstraction Layer AUTOSAR\_SRS\_MemoryHWAbstractionLayer.pdf

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

[2] General Requirements on Basic Software Modules

9 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

<span id="page-8-0"></span>**4 Constraints and assumptions**

<span id="page-8-2"></span>**4.2 Applicability to car domains**

<span id="page-8-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

10 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

<span id="page-9-0"></span>**5 Dependencies to other modules**

number of watchdog drivers below.

<span id="page-9-1"></span>**5.1 File structure**

<span id="page-9-3"></span>**5.1.2 Version check**

<span id="page-9-2"></span>**5.1.1 Code file structure**

The Watchdog Interface is part of the ECU Abstraction Layer. It allows the upper layer, especially the watchdog manager, to uniformly access one or more watchdog drivers. The implementation of the Watchdog Interface therefore depends on the

For details refer to the chapter 5.1.6 "Code file structure" in *SWS\_BSWGeneral.*

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00041

SWS\_WdgIf\_00013, SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

11 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

<span id="page-10-0"></span>**6 Requirements traceability**

SRS\_BSW\_00005 Modules of the µC Abstraction Layer

SRS\_BSW\_00007 All Basic SW Modules written in C

SRS\_BSW\_00009 All Basic SW Modules shall be

standard.

platforms.

SRS\_BSW\_00159 All modules of the AUTOSAR Basic

configuration

SRS\_BSW\_00161 The AUTOSAR Basic Software shall

SRS\_BSW\_00162 The AUTOSAR Basic Software shall

SRS\_BSW\_00164 The Implementation of interrupt service

SRS\_BSW\_00168 SW components shall be tested by a

Basis-SW

SRS\_BSW\_00170 The AUTOSAR SW Components shall

driver demands

SRS\_BSW\_00300 All AUTOSAR Basic Software Modules

SRS\_BSW\_00301 All AUTOSAR Basic Software Modules

SRS\_BSW\_00304 All AUTOSAR Basic Software Modules

SRS\_BSW\_00306 AUTOSAR Basic Software Modules shall

of native C data types

information

name

horizontal interfaces

2012 Standard.

SRS\_BSW\_00010 The memory consumption of all Basic SW

SRS\_BSW\_00101 The Basic Software Module shall be able

**Requirement Description Satisfied by**

(MCAL) may not have hard coded

language shall conform to the MISRA C

documented according to a common

Modules shall be documented for a defined configuration for all supported

to initialize variables and hardware in a

Software shall support a tool based

provide a hardware abstraction layer

routines shall be done by the Operating System, complex drivers or modules

function defined in a common API in the

dependency from faults, signal qualities,

shall be identified by an unambiguous

shall use the following data types instead

be compiler and platform independent

SRS\_BSW\_00307 Global variables naming convention SWS\_WdgIf\_00999

provide information about their

shall only import the necessary

provide a microcontroller abstraction layer which provides a standardized interface

separate initialization function

to higher software layers

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00028

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

12 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

SRS\_BSW\_00308 AUTOSAR Basic Software Modules shall

but in the C file

SRS\_BSW\_00309 All AUTOSAR Basic Software Modules

const keyword

SRS\_BSW\_00314 All internal driver modules shall separate

service routine

SRS\_BSW\_00321 The version numbers of AUTOSAR Basic

SRS\_BSW\_00323 All AUTOSAR Basic Software Modules

SRS\_BSW\_00325 The runtime of interrupt service routines

SRS\_BSW\_00328 All AUTOSAR Basic Software Modules

SRS\_BSW\_00330 It shall be allowed to use macros instead

SRS\_BSW\_00331 All Basic Software Modules shall strictly

SRS\_BSW\_00333 For each callback function it shall be

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00339 Reporting of production relevant error status

SRS\_BSW\_00343 The unit of time for specification and

SRS\_BSW\_00344 BSW Modules shall support link-time configuration

object code, even mixed

SRS\_BSW\_00342 It shall be possible to create an

context or not

SRS\_BSW\_00334 All Basic Software Modules shall provide

and runtime is critical

validity

according specific rules

context shall be kept short

not define global data in their header files,

shall indicate all global data with readonly purposes by explicitly assigning the

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_WdgIf\_00999

the interrupt frame definition from the

Software Modules shall be enumerated

shall check passed API parameters for

and functions that are running in interrupt

SRS\_BSW\_00327 Error values naming convention SWS\_WdgIf\_00006

of functions where source code is used

separate error and status information

specified if it is called from interrupt

an XML file that contains the meta data

SRS\_BSW\_00335 Status values naming convention SWS\_WdgIf\_00999

SRS\_BSW\_00337 Classification of development errors SWS\_WdgIf\_00006

AUTOSAR ECU out of modules provided as source code and modules provided as

configuration of Basic SW modules shall be preferably in physical time unit

SRS\_BSW\_00347 A Naming seperation of different SWS\_WdgIf\_00999

shall avoid the duplication of code

SWS\_WdgIf\_00046

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00047, SWS\_WdgIf\_00048

SWS\_WdgIf\_00006

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

13 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

instances of BSW drivers shall be in place

callback functions shall avoid return types

callback functions are allowed to have

parameter is forbidden for all AUTOSAR

AUTOSAR Basic Software Module shall

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type SWS\_WdgIf\_00999

memory shall be placed into separate c-

shall specify which other configuration files from other modules they use at least

shall specify at least in the description which other modules they require

SRS\_BSW\_00385 List possible error notifications SWS\_WdgIf\_00006

object code basis in the stage after

separate segment and shall be loaded

sets of parameters after code has been

configuration parameters shall be

SRS\_BSW\_00404 BSW Modules shall support post-build SWS\_WdgIf\_00999

compiling and before linking

be named according the defined

standard return type shall be defined

implemented by AUTOSAR Basic Software Modules shall be void

other than void if possible

Basic Software Modules

SRS\_BSW\_00357 For success/failure of an API call a

SRS\_BSW\_00358 The return type of init() functions

SRS\_BSW\_00359 All AUTOSAR Basic Software Modules

SRS\_BSW\_00360 AUTOSAR Basic Software Modules

parameters

SRS\_BSW\_00371 The passing of function pointers as API

SRS\_BSW\_00373 The main processing function of each

convention

SRS\_BSW\_00375 Basic Software Modules shall report wake-up reasons

SRS\_BSW\_00377 A Basic Software Module can return a

SRS\_BSW\_00380 Configuration parameters being stored in

SRS\_BSW\_00383 The Basic Software Module specifications

in the description

SRS\_BSW\_00384 The Basic Software Module specifications

SRS\_BSW\_00386 The BSW shall specify the configuration for detecting an error

SRS\_BSW\_00398 The link-time configuration is achieved on

SRS\_BSW\_00399 Parameter-sets shall be located in a

after the code

SRS\_BSW\_00401 Documentation of multiple instances of

available

SRS\_BSW\_00400 Parameter shall be selected from multiple

loaded and started

files

module specific types

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00006, SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

14 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

configuration SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets

SRS\_BSW\_00406 A static status variable denoting if a BSW

module is called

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

SRS\_BSW\_00419 If a pre-compile time configuration

SRS\_BSW\_00422 Pre-de-bouncing of error status

dedicated header file

DEM is fully operational.

module is initialized shall be initialized with value 0 before any APIs of the BSW

SRS\_BSW\_00412 - SWS\_WdgIf\_00999

configuration structure as single

instances of BSW modules shall be done

for one module shall be separated into a

shall report error events only after the

parameter is implemented as "const" it should be placed into a separate c-file

shall be describable with the means of the

shall not be allowed to enter a wait state

shall provide means to model the defined trigger conditions of schedulable objects

processing function(s) has to be executed

processing functions for read/receive and

SRS\_BSW\_00429 Access to OS is restricted SWS\_WdgIf\_00999

allowed to be called from task bodies provided by the BSW Scheduler

consistency of data which is shared

documented in the BSW module

in a specific order or sequence

between BSW modules

description template

write/transmit data path

information is done within the DEM

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00999

SWS\_WdgIf\_00006

SWS\_WdgIf\_00017, SWS\_WdgIf\_00026

SWS\_WdgIf\_00018

SWS\_WdgIf\_00019, SWS\_WdgIf\_00020

SWS\_WdgIf\_00003

SWS\_WdgIf\_00028

SWS\_WdgIf\_00003

SWS\_WdgIf\_00028

SWS\_WdgIf\_00016, SWS\_WdgIf\_00042, SWS\_WdgIf\_00057, SWS\_WdgIf\_00061

15 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

SRS\_BSW\_00437 Memory mapping shall provide the

SRS\_BSW\_00438 Configuration data shall be defined in a structure

SRS\_BSW\_00440 The callback function invocation by the

Rte\_Call API

SRS\_BSW\_00441 Naming convention for type, macro and function

SRS\_BSW\_00447 Standardizing Include file structure of

Service

SRS\_BSW\_00449 BSW Service APIs used by Autosar

Std\_ReturnType

SRS\_BSW\_00450 A Main function of a un-initialized module

SRS\_BSW\_00480 NullPointer Errors shall follow a naming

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

abstraction modules

abstraction modules

rule

shall return immediately

possibility to define RAM segments which are not to be initialized during startup

SRS\_BSW\_00439 Enable BSW modules to handle interrupts SWS\_WdgIf\_00999

BSW module shall follow the signature provided by RTE to invoke servers via

BSW Modules Implementing Autosar

Application Software shall return a

provide uniform access to the API services of the underlying memory

allow the selection of an underlying memory abstraction module by using a

allow the pre-compile time configuration of the number of underlying memory

preserve the functionality of the underlying memory abstraction module

used within the interface itself

only check those parameters that are

preserve the timing behavior of the underlying memory abstraction modules

behavior after a development error

service for selecting the watchdog mode

SWS\_WdgIf\_00017, SWS\_WdgIf\_00026

SWS\_WdgIf\_00017, SWS\_WdgIf\_00026

SWS\_WdgIf\_00044

16 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

SRS\_Wdg\_12165 For an external watchdog driver the same

SRS\_Wdg\_12167 The external watchdog driver shall have a

watchdog driver

SRS\_Wdg\_13500 The watchdog driver shall provide a

condition

internal watchdog driver

requirements shall apply like for an

service to set the watchdog trigger

SWS\_BSW\_00212 NULL pointer checking SWS\_WdgIf\_00006

semantically identical API as an internal

17 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

**[SWS\_WdgIf\_00003]**⌈ The Watchdog Interface shall not add functionality to the watchdog drivers. Also the Watchdog Interface does not abstract from watchdog properties like toggle or window mode, timeout periods etc. that is it does not hide any features of the underlying watchdog driver and watchdog hardware. ⌋

<span id="page-16-0"></span>**7 Functional specification**

(SRS\_MemHwAb\_14022, SRS\_MemHwAb\_14024)

**[SWS\_WdgIf\_00006]**⌈ Development Error Types

SRS\_SPAL\_12448, SRS\_MemHwAb\_14023)

*Type or error Related error code Value [hex]*

NULL pointer checking WDGIF\_E\_PARAM\_POINTER 0x03

SRS\_BSW\_00414, SRS\_BSW\_00480, SWS\_BSW\_00212)

WDGIF\_E\_PARAM\_DEVICE 0x01

.⌋ (SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_00327,

**[SWS\_WdgIf\_00028]**⌈ If more than one watchdog driver is configured and the development error detection is enabled for this module, the parameter DeviceIndex shall be checked for being an existing device within the module's services. Detected errors shall be reported to the Default Error Tracer (DET) with the error code WDGIF\_E\_PARAM\_DEVICE and the called service shall not be executed. If the called function has a return value this value shall be set E\_NOT\_OK.⌋ (SRS\_BSW\_00323,

<span id="page-16-1"></span>**7.1 General behavior**

<span id="page-16-2"></span>**7.2 Error classification**

<span id="page-16-3"></span>**7.2.1 Development Errors**

API service called with wrong device index parameter

<span id="page-16-4"></span>**7.2.2 Runtime Errors**

<span id="page-16-5"></span>**7.2.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

18 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

<span id="page-17-0"></span>**7.2.4 Production Errors**

<span id="page-17-1"></span>There are no production errors.

**7.2.5 Extended Production Errors**

There are no extended production errors.

19 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

Note: The hardware specific settings behind these modes are given in the watchdog

**[SWS\_WdgIf\_00016]**⌈ The WdgIf\_ModeType values shall be passed as parameters to the watchdog drivers mode switching function (Wdg\_SetMode).⌋

<span id="page-18-0"></span>**8 API specification**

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

<span id="page-18-1"></span>**8.1 Imported types**

**[SWS\_WdgIf\_00041]**⌈

⌋(SRS\_BSW\_00301)

<span id="page-18-2"></span>**8.2 Type definitions**

<span id="page-18-3"></span>**8.2.1 WdgIf\_ModeType**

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

20 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

**[SWS\_WdgIf\_00017]**⌈ The Watchdog Interface shall map the APIs specified in this chapter to the API of the underlying drivers. For functional behavior refer to the specification of the watchdog driver ⌋ (SRS\_Wdg\_12165, SRS\_Wdg\_12167,

**[SWS\_WdgIf\_00018]** ⌈ The Watchdog Interface shall use the parameter DeviceIndex for selection of watchdog drivers. If only one watchdog driver is configured, the parameter DeviceIndex shall be ignored. ⌋

**[SWS\_WdgIf\_00013]** ⌈ The data type for the watchdog device index shall be uint8.DeviceIndex shall provide a zero-based consecutive index. ⌋

**[SWS\_WdgIf\_00019]**⌈ If only one watchdog driver is configured, the Watchdog Interface shall cause no runtime overhead when mapping the Watchdog Interface API to the API of the corresponding Watchdog Driver.⌋ (SRS\_MemHwAb\_14021)

**[SWS\_WdgIf\_00020]** ⌈ If more than one watchdog driver is configured, the Watchdog Interface shall use efficient mechanisms to map the API calls to the

Implementation hint: One solution is to use tables of pointers to functions where the

Note: The service IDs are related to the service IDs of the watchdog driver

Implementation hint: This could be done by using macros as for example

#define WdgIf\_SetMode(DeviceIndex, WdgMode) \

#define WdgIf\_SetMode(DeviceIndex, WdgMode) \

SetModeFctPtr[DeviceIndex](WdgMode)

<span id="page-19-1"></span>**8.3.1 WdgIf\_SetMode**

**[SWS\_WdgIf\_00042]**⌈

*Service ID [hex]* 0x01

*Sync/Async* Synchronous

*Syntax*

*Service Name* WdgIf\_SetMode

)

appropriate watchdog driver.⌋ (SRS\_MemHwAb\_14021)

parameter DeviceIndex is used as array index, for example

specification (see [\[5\]\)](#page-7-6). For that reason, they may not start with 0.

Std\_ReturnType WdgIf\_SetMode (

uint8 DeviceIndex, WdgIf\_ModeType WdgMode

Wdg\_SetMode(WdgMode)

<span id="page-19-0"></span>**8.3 Function definitions**

SRS\_MemHwAb\_14019)

(SRS\_MemHwAb\_14020)

(SRS\_BSW\_00304)

21 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

*Description* Map the service WdgIf\_SetTriggerCondition to the service Wdg\_SetTrigger Condition of the corresponding Watchdog Driver.

DeviceIndex Identifies the Watchdog Driver instance.

Timeout Timeout value (milliseconds) for setting the trigger counter.

DeviceIndex Identifies the Watchdog Driver instance.

*Description* Map the service WdgIf\_SetMode to the service Wdg\_SetMode of the

**[SWS\_WdgIf\_00057]**⌈ WdgIf\_SetMode shall return the value which it gets from the service Wdg\_SetMode of the corresponding Watchdog Driver.⌋ (SRS\_Wdg\_12018)

Possible content of the return value is specified by the Watchdog Driver, see [\[5\].](#page-7-6)

void WdgIf\_SetTriggerCondition (

uint8 DeviceIndex, uint16 Timeout

corresponding Watchdog Driver.

WdgMode The watchdog driver mode (see Watchdog Driver).

*Reentrancy* Non Reentrant

*Return value* Std\_ReturnType --

<span id="page-20-0"></span>**8.3.2 WdgIf\_SetTriggerCondition**

*Service Name* WdgIf\_SetTriggerCondition

)

*Parameters (in)*

*(inout)* None

*Parameters (out)* None

*Available via* WdgIf.h

⌋(SRS\_Wdg\_12018)

**[SWS\_WdgIf\_00044]**⌈

*[hex]* 0x02

*(inout)* None

*(out)* None

*Return value* None

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service ID* 

*Parameters (in)*

*Parameters* 

*Parameters* 

*Parameters* 

22 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

*Available via* WdgIf.h

<span id="page-21-0"></span>**8.3.3 WdgIf\_GetVersionInfo**

*Service Name* WdgIf\_GetVersionInfo

)

void WdgIf\_GetVersionInfo (

module.

Std\_VersionInfoType\* VersionInfoPtr

Pointer to where to store the version information of this

⌋(SRS\_Wdg\_13500)

**[SWS\_WdgIf\_00046]**⌈

*Service ID [hex]* 0x03

*Parameters (in)* None

*(inout)* None

*Return value* None

*Available via* WdgIf.h

<span id="page-21-1"></span>**8.4 Call-back notifications**

<span id="page-21-2"></span>**8.5 Scheduled functions**

<span id="page-21-3"></span>**8.6 Expected interfaces**

<span id="page-21-4"></span>**8.6.1 Mandatory interfaces**

⌋(SRS\_BSW\_00357)

*Parameters (out)* VersionInfo

Ptr

*Description* Returns the version information.

This module does not provide any callback functions.

This module does not need any scheduled functions.

In this chapter all interfaces required from other modules are listed.

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

23 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

This chapter defines all interfaces which are required to fulfill the core functionality of

Wdg\_SetMode Wdg.h Switches the watchdog into the mode Mode.

Wdg\_SetTriggerCondition Wdg.h Sets the timeout value for the trigger counter.

This chapter defines all interfaces which are required to fulfill an optional functionality

Det\_ReportError Det.h Service to report development errors.

the module.

**[SWS\_WdgIf\_00047]**⌈

⌋(SRS\_BSW\_00384)

**[SWS\_WdgIf\_00048]**⌈

⌋(SRS\_BSW\_00384)

<span id="page-22-1"></span>**8.6.3 Configurable interfaces**

of the module.

<span id="page-22-0"></span>**8.6.2 Optional interfaces**

*API Function Header File Description*

*API Function Header File Description*

There are no configurable interfaces for this module.

24 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

<span id="page-23-0"></span>**9 Sequence diagrams**

Refer to specification of watchdog driver [\[5\].](#page-7-6)

25 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

<span id="page-24-0"></span>**10 Configuration specification**

<span id="page-24-1"></span>**10.1 How to read this chapter**

comprehension.

*SWS\_BSWGeneral.*

WdgIf.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter 10.1 describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

Chapter 10.3 specifies published information of the module WdgIf.

26 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

*Description* This container collects all generic watchdog interface parameters.

<span id="page-25-0"></span>**10.2 Containers and configuration parameters**

meanings of the parameters are described in chapters [7](#page-16-0) and [8.](#page-18-0)

Also [Figure 10-1](#page-25-3) depicts the Watchdog Interface configuration.

WdgIfGeneral: EcucParamConfContainerDef

+container

+container

*SWS Item* **ECUC\_WdgIf\_00033 :** 

*Supported Config Variants* VARIANT-PRE-COMPILE

*SWS Item* **ECUC\_WdgIf\_00001 :** 

*Container Name* WdgIfGeneral

*Parent Container* WdgIf

*Container Name Multiplicity Scope / Dependency* 

*Module Name WdgIf*

*Post-Build Variant Support* false

WdgIfDevice 1..\*

WdgIfDevice: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

WdgIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-25-3"></span><span id="page-25-1"></span>**10.2.1 WdgIf**

*Included Containers* 

<span id="page-25-2"></span>**10.2.2 WdgIfGeneral**

*Configuration Parameters* 

The following chapters summarize all configuration parameters. The detailed

+parameter

+parameter

WdgIfDevErrorDetect: EcucBooleanParamDef defaultValue = false

> min = 0 max = 255

+reference

**Figure 10-1 Watchdog Interface configuration**

*Module Description* Configuration of the WdgIf (Watchdog Interface) module.

connected. WdgIfGeneral 1 This container collects all generic watchdog interface parameters.

+parameter

WdgIfDeviceIndex: EcucIntegerParamDef symbolicNameValue = true

WdgIfDriverRef: EcucReferenceDef requiresSymbolicNameValue = true

It contains the information for the selection of a particular Watchdog device in case multiple Watchdog drivers are

WdgIfVersionInfoApi: EcucBooleanParamDef defaultValue = false

AUTOSAR CP R19-11

WdgGeneral: EcucParamConfContainerDef

WdgIndex: EcucIntegerParamDef symbolicNameValue = true

+parameter

min = 0 max = 255

+destination

27 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

*Link time* --

*Description* It contains the information for the selection of a particular Watchdog device in case multiple Watchdog drivers are connected.

*Description* Represents the watchdog interface ID so that it can be referenced by the

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

watchdog manager.

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_WdgIf\_00005 :**  *Name* WdgIfDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_WdgIf\_00003 :**  *Name* WdgIfVersionInfoApi *Parent Container* WdgIfGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_WdgIf\_00002 :** 

*SWS Item* **ECUC\_WdgIf\_00006 :**  *Name* WdgIfDeviceIndex *Parent Container* WdgIfDevice

*Value Configuration Class Pre-compile time* X All Variants

information.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Pre-processor switch to enable / disable the service returning the version

true: Version information service enabled false: Version information service disabled

*Description* Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

*Parent Container* WdgIfGeneral

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

<span id="page-26-0"></span>**10.2.3 WdgIfDevice**

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Container Name* WdgIfDevice

*Parent Container* WdgIf

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

28 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

*Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to the watchdog drivers that are controlled by the watchdog

*Scope / Dependency* scope: ECU

*Name* WdgIfDriverRef *Parent Container* WdgIfDevice

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_WdgIf\_00007 :** 

interface.

*Type* Symbolic name reference to [ WdgGeneral ]

*Value Configuration Class Pre-compile time* X All Variants

29 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

<span id="page-28-0"></span>**10.3Published parameters**

30 of 30 Document ID 41: AUTOSAR\_SWS\_WatchdogInterface - AUTOSAR confidential -

<span id="page-29-0"></span>**11 Not applicable requirements**

SRS\_BSW\_00333, SRS\_BSW\_00321, SRS\_BSW\_00334)

**[SWS\_WdgIf\_00999]**⌈ These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00159, SRS\_BSW\_00170, SRS\_BSW\_00380, SRS\_BSW\_00419, SRS\_BSW\_00412, SRS\_BSW\_00383, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00438, SRS\_BSW\_00375, SRS\_BSW\_00101, SRS\_BSW\_00416, SRS\_BSW\_00406, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00450, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00007, SRS\_BSW\_00300, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00441, SRS\_BSW\_00307, SRS\_BSW\_00373, SRS\_BSW\_00335, SRS\_BSW\_00314, SRS\_BSW\_00447, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00439, SRS\_BSW\_00449, SRS\_BSW\_00377, SRS\_BSW\_00304, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00371, SRS\_BSW\_00358, SRS\_BSW\_00414, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00440, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00010,