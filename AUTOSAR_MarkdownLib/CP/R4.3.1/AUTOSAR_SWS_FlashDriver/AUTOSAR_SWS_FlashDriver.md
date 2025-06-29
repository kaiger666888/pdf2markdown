Removed references to HIS Renamed "default error" to "development error"

 Introduction of runtime errors Configuration of instance ID for

instantiated modules

Updated tracing information

Error handling refined, new

obsolete

Internal buffer alignment clarified

Debugging support marked as

 Error classification reworked Reference to DEM removed Description for configuration

BSW requirements.

Minor formatting changes

module's main function Fls\_GetStatus returns

initialized

Editorial changes

documentation

configuration parameters added

parameter FlsUseInterrupts clarified

Requirements linked to features and

 Requirements for NULL pointer check during Fls\_Init removed

Timing requirement removed from

MEMIF\_UNINIT if module is not

Removed chapter(s) on change

1 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Flash Driver

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2017-12-08 4.3.1 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 025 **Document Status** Final

**Part of Standard Release** 4.3.1

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

Reworked according to the new

 Production errors changed to extended production errors

Scope attribute in tables in chapter

Requirement IDs for type definitions

References to HW specific errors

Range of configuration parameters

Consistency checking reformulated

Container with SPI reference added

References to AUTOSAR Standard

Range of configuration parameters

Multiplicity of notification routines

Several typing and formatting errors

Check for NULL pointer added

Module short name changed

 Configuration parameter FlsDefaultMode added

Errors added

restricted

corrected

corrected

Legal disclaimer revised

Legal disclaimer revised

Table formatting corrected

SWS\_BSWGeneral

10 added

added

corrected

adapted

2 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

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

2008-02-01 3.0.2 AUTOSAR

NULL pointer check added to

NULL pointer check detailed (in

Restriction removed to allow re-

Small layout adaptations made

File include structure updated

 Compare Job results adapted API towards DEM corrected Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

 Document structure adapted to common Release 2.0 SWS

new functionality: Read, Compare

and SetMode functions

adapted to new MemHwA

configured (on/off)

architecture

Initial release

scalability: functionality can be

Type usage corrected

initialization of module Tables in chapters 8 and 10 generated from UML model Document meta information

Fls\_Compare

general)

extended

Template

3 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

4 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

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

7 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

<span id="page-6-0"></span>**1 Introduction and functional overview**

Basic Software module Flash Driver.

located in the ECU Abstraction Layer.

(SRS\_Fls\_12147, SRS\_Fls\_12148)

by the underlying hardware.

scope of AUTOSAR.

This document specifies the functionality, API and the configuration of the AUTOSAR

This specification is applicable to drivers for both internal and external flash memory.

The flash driver provides services for reading, writing and erasing flash memory and a configuration interface for setting / resetting the write / erase protection if supported

In application mode of the ECU, the flash driver is only to be used by the Flash EEPROM emulation module for writing data. It is not intended to write program code to flash memory in application mode. This shall be done in boot mode which is out of

A driver for an internal flash memory accesses the microcontroller hardware directly and is located in the Microcontroller Abstraction Layer. An external flash memory is usually connected via the microcontroller's data / address busses (memory mapped access), the flash driver then uses the handlers / drivers for those busses to access the external flash memory device. The driver for an external flash memory device is

**[SWS\_Fls\_00088]** ⌈The functional requirements and the functional scope are the same for both internal and external drivers. Hence the API is semantically identical.⌋

8 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

*Description:*

reported.

*Term: Definition*

Flash access

code

DET Default Error Tracer – module to which development errors are reported. DEM Diagnostic Event Manager – module to which production relevant errors are

(different writing depending on the context, same meaning). AC (Flash) access code – abbreviation introduced to keep the names of the

Flash sector A flash sector is the smallest amount of flash memory that can be erased in one

Flash page A flash page is the smallest amount of flash memory that can be programmed in

pass. The size of the flash sector depends upon the flash technology and is

one pass. The size of the flash page depends upon the flash technology and is

Internal flash driver routines called by the main function (job processing function) to

Fls, FLS Official AUTOSAR abbreviation for the module flash driver

configuration parameters reasonably short.

Further definitions of terms used throughout this document

therefore hardware dependent.

therefore hardware dependent.

erase or write the flash hardware.

*Abbreviation / Acronym:*

9 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[9\]](#page-8-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-1"></span>**3.1 AUTOSAR deliverables**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

[2] Layered Software Architecture,

AUTOSAR\_SRS\_BSWGeneral.pdf

[4] General Requirements on SPAL, AUTOSAR\_SRS\_SPALGeneral.pdf

[7] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

required specification for Flash Driver.

<span id="page-8-2"></span>**3.2 Related specification**

[5] Requirements on Flash Driver AUTOSAR\_SRS\_FlashDriver.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules,

[6] Requirements on Memory Hardware Abstraction Layer

AUTOSAR\_SRS\_MemoryHWAbstractionLayer.pdf

[8] Basic Software Module Description Template

<span id="page-8-3"></span>[9] General Specification of Basic Software Modules

BSW General), which is also valid for Flash Driver.

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

10 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

 The flash driver only erases or programs complete flash sectors respectively flash pages, i.e. it does not offer any kind of re-write strategy since it does not

The flash driver does not provide mechanisms for providing data integrity (e.g.

<span id="page-9-0"></span>**4 Constraints and assumptions**

use any internal buffers.

<span id="page-9-2"></span>**4.2 Applicability to car domains**

checksums, redundant storage, etc.).

<span id="page-9-1"></span>**4.1 Limitations**

No restrictions.

11 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00309]** ⌈Types and definitions specific for one flash driver shall be given

in the header file Fls.h. ⌋ (SRS\_BSW\_00392, SRS\_BSW\_00415)

**Figure 1: File include structure**

Note: The files shown in grey are optional and might not be present for all implementations and/or configurations of a specific implementation of the Fls module. ⌋ (SRS\_BSW\_00381, SRS\_BSW\_00412, SRS\_BSW\_00409, SRS\_BSW\_00346, SRS\_BSW\_00158,

**[SWS\_Fls\_00308]** ⌈Types and definitions common to several flash driver instances shall be given in the header file MemIf\_Types.h. ⌋ (SRS\_BSW\_00392,

<span id="page-10-0"></span>**5 Dependencies to other modules**

**[SWS\_Fls\_00107]** ⌈The Fls module shall comply with the following file structure:

<span id="page-10-1"></span>**5.1 Header File Structure**

SRS\_BSW\_00301)

SRS\_BSW\_00456)

12 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

If the hardware of the internal flash memory depends on the system clock, changes to the system clock (e.g. PLL on PLL off) may also affect the clock settings of the

If the flash memory is located in an external device, the access to this device shall be

enacted via the corresponding communication respectively I/O driver.

<span id="page-11-0"></span>**5.2 System clock**

flash memory hardware.

<span id="page-11-1"></span>**5.3 Communication or I/O drivers**

SWS\_Fls\_00109, SWS\_Fls\_00110, SWS\_Fls\_00147, SWS\_Fls\_00167, SWS\_Fls\_00262, SWS\_Fls\_00263, SWS\_Fls\_00273, SWS\_Fls\_00347,

SWS\_Fls\_00272, SWS\_Fls\_00359, SWS\_Fls\_00360, SWS\_Fls\_00361, SWS\_Fls\_00362, SWS\_Fls\_00371,

SWS\_Fls\_00348, SWS\_Fls\_00349

SWS\_Fls\_00233, SWS\_Fls\_00234

SWS\_Fls\_00205, SWS\_Fls\_00206

SWS\_Fls\_00373

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00107

SWS\_Fls\_00014, SWS\_Fls\_00086,

SWS\_Fls\_00191, SWS\_Fls\_00249

13 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

<span id="page-12-0"></span>**6 Requirements traceability**

RS\_BRF\_01064 AUTOSAR BSW shall

RS\_BRF\_01076 AUTOSAR basic software

RS\_BRF\_01144 AUTOSAR shall support

SRS\_BSW\_00004 All Basic SW Modules shall

SRS\_BSW\_00005 Modules of the µC

SRS\_BSW\_00006 The source code of

SRS\_BSW\_00007 All Basic SW Modules

SRS\_BSW\_00009 All Basic SW Modules shall

SRS\_BSW\_00010 The memory consumption

SRS\_BSW\_00101 The Basic Software

SRS\_BSW\_00158 All modules of the

dependent.

2012 Standard.

possible

layer modules

against runtime

**Requirement Description Satisfied by**

provide callback functions in order to access upper

shall perform module local error recovery to the extent

configuration parameters which allow to trade interrupt response time

perform a pre-processor check of the versions of all imported include files

Abstraction Layer (MCAL) may not have hard coded

software modules above the µC Abstraction Layer (MCAL) shall not be processor and compiler

written in C language shall conform to the MISRA C

be documented according to a common standard.

of all Basic SW Modules shall be documented for a defined configuration for all

Module shall be able to initialize variables and hardware in a separate

AUTOSAR Basic Software shall strictly separate configuration from

supported platforms.

initialization function

horizontal interfaces

14 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

implementation

for human beings

AUTOSAR Basic SW module shall be readable

Software shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

Software shall provide a hardware abstraction layer

interrupt service routines shall be done by the Operating System, complex drivers or

Software Modules shall provide configuration rules and constraints to enable

tested by a function defined in a common API

Components shall provide information about their dependency from faults, signal qualities, driver

Basic-SW component that is not required in the ECU shall be configurable at

that is built inside the Basic Software Modules shall be compatible with the strategy used in the system

Software Modules shall be identified by an

Software Modules shall only import the necessary

unambiguous name

plausibility checks

in the Basis-SW

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00187

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00107

SWS\_Fls\_00193, SWS\_Fls\_00232

SWS\_Fls\_00205, SWS\_Fls\_00206

SWS\_Fls\_00183, SWS\_Fls\_00184, SWS\_Fls\_00185, SWS\_Fls\_00186,

SRS\_BSW\_00160 Configuration files of

SRS\_BSW\_00161 The AUTOSAR Basic

SRS\_BSW\_00162 The AUTOSAR Basic

SRS\_BSW\_00164 The Implementation of

SRS\_BSW\_00167 All AUTOSAR Basic

SRS\_BSW\_00168 SW components shall be

SRS\_BSW\_00170 The AUTOSAR SW

SRS\_BSW\_00171 Optional functionality of a

SRS\_BSW\_00172 The scheduling strategy

SRS\_BSW\_00300 All AUTOSAR Basic

SRS\_BSW\_00301 All AUTOSAR Basic

information

demands

pre-compile-time

modules

15 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

SRS\_BSW\_00302 All AUTOSAR Basic

SRS\_BSW\_00304 All AUTOSAR Basic

SRS\_BSW\_00306 AUTOSAR Basic Software

SRS\_BSW\_00307 Global variables naming

SRS\_BSW\_00308 AUTOSAR Basic Software

SRS\_BSW\_00309 All AUTOSAR Basic

SRS\_BSW\_00312 Shared code shall be reentrant

SRS\_BSW\_00314 All internal driver modules

SRS\_BSW\_00321 The version numbers of

SRS\_BSW\_00323 All AUTOSAR Basic

SRS\_BSW\_00325 The runtime of interrupt

SRS\_BSW\_00327 Error values naming

SRS\_BSW\_00328 All AUTOSAR Basic

kept short

convention

data types

convention

Software Modules shall only export information needed by other modules

Software Modules shall use the following data types instead of native C

Modules shall be compiler and platform independent

Modules shall not define global data in their header

Software Modules shall indicate all global data with read-only purposes by explicitly assigning the

shall separate the interrupt frame definition from the

AUTOSAR Basic Software Modules shall be enumerated according

Software Modules shall check passed API parameters for validity

service routines and functions that are running in interrupt context shall be

Software Modules shall

files, but in the C file

const keyword

service routine

specific rules

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00193

SWS\_Fls\_00366

SWS\_Fls\_00015, SWS\_Fls\_00020, SWS\_Fls\_00021, SWS\_Fls\_00026, SWS\_Fls\_00027, SWS\_Fls\_00097, SWS\_Fls\_00098, SWS\_Fls\_00157, SWS\_Fls\_00158, SWS\_Fls\_00205,

SWS\_Fls\_00310, SWS\_Fls\_00311, SWS\_Fls\_00312, SWS\_Fls\_00313, SWS\_Fls\_00314, SWS\_Fls\_00315, SWS\_Fls\_00316, SWS\_Fls\_00317,

SWS\_Fls\_00206, SWS\_Fls\_00363

SWS\_Fls\_00318, SWS\_Fls\_00319

SWS\_Fls\_00310, SWS\_Fls\_00311, SWS\_Fls\_00312, SWS\_Fls\_00313, SWS\_Fls\_00314, SWS\_Fls\_00315, SWS\_Fls\_00316, SWS\_Fls\_00317,

SWS\_Fls\_00310, SWS\_Fls\_00311, SWS\_Fls\_00312, SWS\_Fls\_00313, SWS\_Fls\_00314, SWS\_Fls\_00315, SWS\_Fls\_00316, SWS\_Fls\_00317,

SWS\_Fls\_00104, SWS\_Fls\_00105, SWS\_Fls\_00106, SWS\_Fls\_00154,

SWS\_Fls\_00318, SWS\_Fls\_00319

SWS\_Fls\_00318, SWS\_Fls\_00319

SWS\_Fls\_00260, SWS\_Fls\_00366

16 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

avoid the duplication of

macros instead of functions where source code is used and runtime is critical

shall strictly separate error and status information

it shall be specified if it is called from interrupt

shall provide an XML file that contains the meta data

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00171

SWS\_Fls\_00107

SWS\_Fls\_00366

SWS\_Fls\_00366

code SRS\_BSW\_00330 It shall be allowed to use

SRS\_BSW\_00331 All Basic Software Modules

SRS\_BSW\_00333 For each callback function

SRS\_BSW\_00334 All Basic Software Modules

SRS\_BSW\_00336 Basic SW module shall be

SRS\_BSW\_00337 Classification of

SRS\_BSW\_00339 Reporting of production

SRS\_BSW\_00341 Module documentation

SRS\_BSW\_00342 It shall be possible to

SRS\_BSW\_00344 BSW Modules shall

SRS\_BSW\_00345 BSW Modules shall

SRS\_BSW\_00346 All AUTOSAR Basic

SRS\_BSW\_00347 A Naming seperation of

SRS\_BSW\_00348 All AUTOSAR standard

informations

even mixed

configuration

configuration

of module files

context or not

able to shutdown

development errors

relevant error status

shall contains all needed

create an AUTOSAR ECU out of modules provided as source code and modules provided as object code,

support link-time

support pre-compile

Software Modules shall provide at least a basic set

different instances of BSW drivers shall be in place

types and constants shall

17 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

be placed and organized in a standard type header file

of target and compiler specific scope shall be placed and organized in a

Software Modules callback functions shall avoid return types other than void if

Modules callback functions are allowed to have

standardized keywords of compiler specific scope shall be placed and organized in a compiler specific type and keyword

pointers as API parameter is forbidden for all AUTOSAR Basic Software

shall report wake-up

parameters shall be placed into a separate configuration header file

group configuration parameters that are defined for the same object

SRS\_BSW\_00398 The link-time configuration SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00107

SWS\_Fls\_00319

SWS\_Fls\_00352

SWS\_Fls\_00004, SWS\_Fls\_00104, SWS\_Fls\_00105, SWS\_Fls\_00106, SWS\_Fls\_00154, SWS\_Fls\_00310, SWS\_Fls\_00311, SWS\_Fls\_00312, SWS\_Fls\_00313, SWS\_Fls\_00314, SWS\_Fls\_00315, SWS\_Fls\_00316, SWS\_Fls\_00317, SWS\_Fls\_00318,

SWS\_Fls\_00248, SWS\_Fls\_00308, SWS\_Fls\_00309, SWS\_Fls\_00368,

SWS\_Fls\_00369, SWS\_Fls\_00370

single type header

SRS\_BSW\_00353 All integer type definitions

SRS\_BSW\_00359 All AUTOSAR Basic

SRS\_BSW\_00360 AUTOSAR Basic Software

SRS\_BSW\_00361 All mappings of not

header

Modules

reasons

boolean type

notifications

SRS\_BSW\_00371 The passing of function

SRS\_BSW\_00375 Basic Software Modules

SRS\_BSW\_00378 AUTOSAR shall provide a

SRS\_BSW\_00381 The pre-compile time

SRS\_BSW\_00385 List possible error

SRS\_BSW\_00388 Containers shall be used to

SRS\_BSW\_00392 Parameters shall have a type

possible

parameters

SWS\_Fls\_00065, SWS\_Fls\_00066, SWS\_Fls\_00099, SWS\_Fls\_00117, SWS\_Fls\_00240, SWS\_Fls\_00268, SWS\_Fls\_00356, SWS\_Fls\_00358,

SWS\_Fls\_00382, SWS\_Fls\_00383

SWS\_Fls\_00309, SWS\_Fls\_00366

18 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

is achieved on object code basis in the stage after compiling and before

instances of configuration parameters shall be

support post-build

support multiple

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

provide a function to read out the version information of a dedicated module

symbols are defined by the Dem module and shall be retrieved by the other BSW modules from Dem

configuration parameters shall be placed into a

provided exclusively for one module shall be separated into a dedicated

to be initialized shall be

of the SW-C shall report error events only after the DEM is fully operational.

status information is done

AUTOSAR interfaces shall be describable with the SWS\_Fls\_00366

SWS\_Fls\_00014

SWS\_Fls\_00014

SWS\_Fls\_00259

SWS\_Fls\_00107

SWS\_Fls\_00107

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

linking SRS\_BSW\_00401 Documentation of multiple

available

configuration

configuration sets

implementation

configuration

separate h-file

header file

configurable

within the DEM

SRS\_BSW\_00404 BSW Modules shall

SRS\_BSW\_00405 BSW Modules shall

SRS\_BSW\_00406 A static status variable

SRS\_BSW\_00407 Each BSW module shall

SRS\_BSW\_00409 All production code error ID

SRS\_BSW\_00412 References to c-

SRS\_BSW\_00415 Interfaces which are

SRS\_BSW\_00416 The sequence of modules

SRS\_BSW\_00417 Software which is not part

SRS\_BSW\_00422 Pre-de-bouncing of error

SRS\_BSW\_00423 BSW modules with

19 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

means of the SW-C

processing functions shall not be allowed to enter a

data consistency of data which is shared between

defined and documented in the BSW module

if its main processing function(s) has to be executed in a specific order

separate main processing functions for read/receive and write/transmit data

are only allowed to be called from task bodies provided by the BSW

defined in order to harmonize BSW Modules

of production errors and extended production errors

buffer alignments internally

shall check if the configured flash type matches with the hardware

provide an asynchronous

statically configurable

defined in a structure

production errors

description template

SRS\_BSW\_00429 Access to OS is restricted SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00269

SWS\_Fls\_00366

SWS\_Fls\_00308

SWS\_Fls\_00260

SWS\_Fls\_00389

SWS\_Fls\_00144

SWS\_Fls\_00352, SWS\_Fls\_00353,

SWS\_Fls\_00104, SWS\_Fls\_00105,

SWS\_Fls\_00048, SWS\_Fls\_00171, SWS\_Fls\_00208, SWS\_Fls\_00209,

SWS\_Fls\_00001, SWS\_Fls\_00035, SWS\_Fls\_00097, SWS\_Fls\_00098,

SWS\_Fls\_00216, SWS\_Fls\_00217

SWS\_Fls\_00354, SWS\_Fls\_00355

SWS\_Fls\_00106, SWS\_Fls\_00154

Template

wait state

BSW modules

or sequence

SRS\_BSW\_00424 BSW module main

SRS\_BSW\_00426 BSW Modules shall ensure

SRS\_BSW\_00427 ISR functions shall be

SRS\_BSW\_00428 A BSW module shall state

SRS\_BSW\_00432 Modules should have

path

Scheduler

SRS\_BSW\_00433 Main processing functions

SRS\_BSW\_00438 Configuration data shall be

SRS\_BSW\_00456 - A Header file shall be

SRS\_BSW\_00466 Classification of extended

SRS\_BSW\_00469 Fault detection and healing

SRS\_BSW\_00483 BSW Modules shall handle

SRS\_Fls\_12107 The external flash driver

SRS\_Fls\_12132 Flash driver shall be

SRS\_Fls\_12134 The flash driver shall

flash ID

SWS\_Fls\_00239, SWS\_Fls\_00254, SWS\_Fls\_00256, SWS\_Fls\_00337, SWS\_Fls\_00338, SWS\_Fls\_00339,

SWS\_Fls\_00001, SWS\_Fls\_00026, SWS\_Fls\_00027, SWS\_Fls\_00035, SWS\_Fls\_00146, SWS\_Fls\_00223, SWS\_Fls\_00225, SWS\_Fls\_00226, SWS\_Fls\_00251, SWS\_Fls\_00254, SWS\_Fls\_00331, SWS\_Fls\_00332, SWS\_Fls\_00333, SWS\_Fls\_00334,

SWS\_Fls\_00001, SWS\_Fls\_00020, SWS\_Fls\_00021, SWS\_Fls\_00035, SWS\_Fls\_00145, SWS\_Fls\_00218, SWS\_Fls\_00220, SWS\_Fls\_00221, SWS\_Fls\_00250, SWS\_Fls\_00254, SWS\_Fls\_00327, SWS\_Fls\_00328,

SWS\_Fls\_00033, SWS\_Fls\_00035, SWS\_Fls\_00183, SWS\_Fls\_00229, SWS\_Fls\_00230, SWS\_Fls\_00252, SWS\_Fls\_00254, SWS\_Fls\_00335,

SWS\_Fls\_00034, SWS\_Fls\_00184,

SWS\_Fls\_00002, SWS\_Fls\_00003, SWS\_Fls\_00023, SWS\_Fls\_00030, SWS\_Fls\_00033, SWS\_Fls\_00036, SWS\_Fls\_00100, SWS\_Fls\_00268,

SWS\_Fls\_00037, SWS\_Fls\_00038, SWS\_Fls\_00039, SWS\_Fls\_00196, SWS\_Fls\_00220, SWS\_Fls\_00225, SWS\_Fls\_00235, SWS\_Fls\_00238, SWS\_Fls\_00243, SWS\_Fls\_00255, SWS\_Fls\_00272, SWS\_Fls\_00345, SWS\_Fls\_00346, SWS\_Fls\_00374, SWS\_Fls\_00375, SWS\_Fls\_00376, SWS\_Fls\_00377, SWS\_Fls\_00378,

SWS\_Fls\_00329, SWS\_Fls\_00330

SWS\_Fls\_00056, SWS\_Fls\_00200

SWS\_Fls\_00323, SWS\_Fls\_00324

read function SWS\_Fls\_00236, SWS\_Fls\_00238,

SWS\_Fls\_00340

SWS\_Fls\_00385

SWS\_Fls\_00336

SWS\_Fls\_00253

SWS\_Fls\_00379

SWS\_Fls\_00040

SWS\_Fls\_00088

SWS\_Fls\_00088

SRS\_Fls\_12135 The flash driver shall

SRS\_Fls\_12136 The flash driver shall

SRS\_Fls\_12137 The flash driver shall

SRS\_Fls\_12138 The flash driver shall

SRS\_Fls\_12141 The flash driver shall verify

SRS\_Fls\_12143 The flash driver shall

time

SRS\_Fls\_12144 The flash driver shall

SRS\_Fls\_12145 The job processing

SRS\_Fls\_12147 The same requirements

SRS\_Fls\_12148 The external flash driver

write function

erase function

cancel function

status function

written data

processing

can handle

provide an asynchronous

provide an asynchronous

provide a synchronous

provide a synchronous

handle only one job at one

provide a function that has to be called for job

function of the flash driver shall process only as much data as the flash hardware

shall apply for an external and internal flash driver

shall have a semantically

20 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

SWS\_Fls\_00020, SWS\_Fls\_00021, SWS\_Fls\_00026, SWS\_Fls\_00027, SWS\_Fls\_00097, SWS\_Fls\_00098, SWS\_Fls\_00380, SWS\_Fls\_00381,

SWS\_Fls\_00137, SWS\_Fls\_00140,

SWS\_Fls\_00211, SWS\_Fls\_00212,

SWS\_Fls\_00001, SWS\_Fls\_00150, SWS\_Fls\_00151, SWS\_Fls\_00152, SWS\_Fls\_00153, SWS\_Fls\_00186, SWS\_Fls\_00241, SWS\_Fls\_00243, SWS\_Fls\_00244, SWS\_Fls\_00257, SWS\_Fls\_00341, SWS\_Fls\_00342,

SWS\_Fls\_00155, SWS\_Fls\_00156,

SWS\_Fls\_00141, SWS\_Fls\_00214

SWS\_Fls\_00213, SWS\_Fls\_00215

SWS\_Fls\_00343, SWS\_Fls\_00344

SWS\_Fls\_00187, SWS\_Fls\_00258

21 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

identical API as an internal

external flash driver shall be independent from the underlying microcontroller

driver shall verify if the addressed memory area

functions of the Flash driver shall check the passed address

job, the flash driver shall verify that the addressed block has been erased

the read access blocking times to the configured

the code that accesses the flash hardware to RAM whenever an erase or write

execute the code that accesses the flash

remove the code that accesses the flash hardware from RAM after the current job has been

provide an asynchronous

provide a synchronous

of the job processing function of the flash driver shall limit the block size to the default block size

hardware from RAM

finished or canceled

compare function

selection function

has been erased

parameters

completely

job is started

SWS\_Fls\_00366

SWS\_Fls\_00055

SWS\_Fls\_00385

SWS\_Fls\_00022

SWS\_Fls\_00040

SWS\_Fls\_00143

SWS\_Fls\_00040

flash driver

SRS\_Fls\_12149 The source code of the

SRS\_Fls\_12158 Before writing, the flash

SRS\_Fls\_12159 The write and erase

SRS\_Fls\_12160 After execution of an erase

SRS\_Fls\_12184 The flash driver shall limit

time

SRS\_Fls\_12193 The flash driver shall load

SRS\_Fls\_12194 The flash driver shall

SRS\_Fls\_13300 The flash driver shall

SRS\_Fls\_13301 The flash driver shall

SRS\_Fls\_13302 The flash driver shall

SRS\_Fls\_13303 In normal mode, one cycle

SWS\_Fls\_00209, SWS\_Fls\_00216,

22 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

SRS\_Fls\_13304 In fast mode, one cycle of

SRS\_MemHwAb\_14005 The FEE and EA modules

SRS\_SPAL\_12057 All driver modules shall

SRS\_SPAL\_12063 All driver modules shall

SRS\_SPAL\_12064 All driver modules shall

SRS\_SPAL\_12067 All driver modules shall set

SRS\_SPAL\_12069 All drivers of the SPAL that

SRS\_SPAL\_12078 The drivers shall be coded

SRS\_SPAL\_12163 All driver modules shall

SRS\_SPAL\_12267 Wakeup sources shall be

SRS\_SPAL\_12462 The register initialization

SRS\_SPAL\_12463 The register initialization

resources

de-initialization

and forwarded

mode

space

initialization

the job processing function of the flash driver shall limit the block size to the

shall provide upper layers with a virtual 32bit address

implement an interface for

only support raw value

raise an error if the change of the operation mode leads to degradation of

their wake-up conditions depending on the selected

wake up from a wake-up interrupt shall report the

in a way that is most efficient in terms of memory and runtime

implement an interface for

initialized by MCAL drivers and/or the MCU driver

settings shall be published

settings shall be combined

running operations

operation mode

wake-up reason

SWS\_Fls\_00040

SWS\_Fls\_00217

SWS\_Fls\_00014

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

maximum block size

23 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00001]** ⌈The FLS module shall offer asynchronous services for operations on flash memory (read/erase/write). ⌋ (SRS\_Fls\_12134, SRS\_Fls\_12135,

**[SWS\_Fls\_00002]** ⌈The FLS module shall not buffer data. The FLS module shall use application data buffers that are referenced by a pointer passed via the API. ⌋

**[SWS\_Fls\_00003]** ⌈The FLS module shall not ensure data consistency of the given

It is the responsibility of the FLS module's environment to ensure consistency of flash

**[SWS\_Fls\_00205]** ⌈The FLS module shall check static configuration parameters statically (at the latest during compile time) for correctness. ⌋ (SRS\_BSW\_00323,

**[SWS\_Fls\_00206]** ⌈The FLS module shall validate the version information in the FLS module header and source files for consistency (e.g. by comparing the version information in the module header and source files with a pre-processor macro). ⌋

**[SWS\_Fls\_00208]** ⌈The FLS module shall combine all available flash memory areas into one linear address space (denoted by the parameters FlsBaseAddress and

**[SWS\_Fls\_00209]** ⌈The FLS module shall map the address and length parameters for the read, write, erase and compare functions as "virtual" addresses to the physical addresses according to the physical structure of the flash memory areas. ⌋

As long as the restrictions regarding the alignment of those addresses are met, it is allowed that a read, write or erase job crosses the boundaries of a physical flash

<span id="page-22-0"></span>**7 Functional specification**

<span id="page-22-1"></span>**7.1 General design rules**

SRS\_Fls\_12136, SRS\_Fls\_13301)

application buffer. ⌋ (SRS\_Fls\_12143)

data during a flash read or write operation.

SRS\_BSW\_00167, SRS\_BSW\_00004)

FlsTotalSize). ⌋ (SRS\_Fls\_12132)

(SRS\_Fls\_12132, SRS\_MemHwAb\_14005)

memory area.

(SRS\_BSW\_00323, SRS\_BSW\_00167, SRS\_BSW\_00004)

(SRS\_Fls\_12143)

> 0x01 0x02 0x03 0x04

24 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00312]** ⌈The development error code FLS\_E\_BUSY shall be reported when an API service is called while the module is still busy. ⌋ (SRS\_BSW\_00337,

**[SWS\_Fls\_00389]**⌈ The FLS module shall handle data buffer alignment internally. Instead of imposing any requirements on RAM buffers' alignments (as they are uint8\*), it shall handle passed pointers as being just byte-aligned. ⌋

**[SWS\_Fls\_00390]**⌈ If more than one instance of the flash driver is used in an ECU, the individual instances have to be given a unique instance ID. This instance ID shall be configured as the parameter FlsDriverIndex. If only one instance of the flash driver is used in an ECU, this instance shall have the parameter FlsDriverIndex configured

The FLS module shall be able to detect the following errors and exceptions

FLS\_E\_PARAM\_CONFIG FLS\_E\_PARAM\_ADDRESS FLS\_E\_PARAM\_LENGTH FLS\_E\_PARAM\_DATA

**[SWS\_Fls\_00310]** ⌈The following development error codes shall be reported when an API service is called with a wrong parameter: FLS\_E\_PARAM\_CONFIG, FLS\_E\_PARAM\_ADDRESS, FLS\_E\_PARAM\_LENGTH, FLS\_E\_PARAM\_DATA. ⌋

**[SWS\_Fls\_00311]** ⌈The development error code FLS\_E\_UNINIT shall be reported when an API service is called prior to module initialization. Exceptions are the functions Fls\_Init and Fls\_GetVersionInfo. ⌋ (SRS\_BSW\_00337,

FLS\_E\_UNINIT 0x05

FLS\_E\_BUSY 0x06

*Type or error Related error code Value [hex]*

API service called with NULL pointer FLS\_E\_PARAM\_POINTER 0x0a

(SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

(SRS\_BSW\_00483)

**7.2 Error handling**

<span id="page-23-1"></span>depending on its configuration:

**7.2.1 Development errors**

**[SWS\_Fls\_00004]** ⌈

parameter

initialization

busy

API service called with wrong

API service called without module

API service called while driver still

⌋ (SRS\_BSW\_00385)

<span id="page-23-0"></span>as 0. ⌋()

25 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00315]** ⌈The transient fault code FLS\_E\_ERASE\_FAILED shall be reported when the flash erase function failed (in hardware). ⌋ (SRS\_BSW\_00337,

**[SWS\_Fls\_00316]** ⌈The transient fault code FLS\_E\_WRITE\_FAILED shall be reported when the flash write function failed (in hardware). ⌋ (SRS\_BSW\_00337,

**[SWS\_Fls\_00317]** ⌈The transient fault code FLS\_E\_READ\_FAILED shall be reported when the flash read function failed (in hardware). ⌋ (SRS\_BSW\_00337, SRS\_BSW\_00385,

<span id="page-24-0"></span>**7.2.2 Runtime Errors**

<span id="page-24-1"></span>**7.2.3 Transient Faults**

Expected hardware ID not matched

SRS\_BSW\_00327, SRS\_BSW\_00331)

SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

(see [SWS\\_Fls\\_00144\)](#page-25-3)

*Type or error Related error code Value [hex]*

failed. ⌋ (SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

failed. ⌋ (SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

*Type or error Related error code Value [hex]*

Flash erase failed (HW) FLS\_E\_ERASE\_FAILED 0x01 Flash write failed (HW) FLS\_E\_WRITE\_FAILED 0x02 Flash read failed (HW) FLS\_E\_READ\_FAILED 0x03 Flash compare failed (HW) FLS\_E\_COMPARE\_FAILED 0x04

erase or compare job (in hardware) failed. ⌋ (RS\_BRF\_01076)

**[SWS\_Fls\_00313]** ⌈The runtime error code FLS\_E\_VERIFY\_ERASE\_FAILED shall be reported when the erase verification function is enabled (by the compile switch FlsEraseVerificationEnabled) and the erase verification function (blankcheck)

**[SWS\_Fls\_00314]** ⌈The runtime error code FLS\_E\_VERIFY\_WRITE shall be reported when when the write verification function is enabled (by the compile switch FlsWriteVerificationEnabled) and the write verification function (compare)

**[SWS\_Fls\_00361]** ⌈The runtime error code FLS\_E\_TIMEOUT shall be reported when the timeout supervision function is enabled (by the compile switch FlsTimeoutSupervisionEnabled) and the timeout supervision of a read, write,

FLS\_E\_UNEXPECTED\_FLASH\_ID 0x05

Erase verification (blank check) failed FLS\_E\_VERIFY\_ERASE\_FAILED 0x07 Write verification (compare) failed FLS\_E\_VERIFY\_WRITE\_FAILED 0x08 Timeout exceeded FLS\_E\_TIMEOUT 0x09

26 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00211]** ⌈The FLS module's implementer shall keep the execution time for

**[SWS\_Fls\_00318]** ⌈The transient fault code FLS\_E\_COMPARE\_FAILED shall be reported when the flash compare function failed (in hardware). ⌋ (SRS\_BSW\_00337,

**[SWS\_Fls\_00319]** ⌈The transient fault code FLS\_E\_UNEXPECTED\_FLASH\_ID shall be reported when the expected flash ID is not matched (see [SWS\\_Fls\\_00144\)](#page-25-3). ⌋

<span id="page-25-3"></span>**[SWS\_Fls\_00144]** ⌈During the initialization of the external flash driver, the FLS module shall check the hardware ID of the external flash device against the corresponding published parameter. If a hardware ID mismatch occurs, the FLS module shall report the error code FLS\_E\_UNEXPECTED\_FLASH\_ID to the Default Error Tracer (DET), set the FLS module status to FLS\_E\_UNINIT and shall not initialize

A complete list of required parameters is specified in the SPI Handler/Driver Software

Technical background information: Flash technology or flash memory segmentation may require that the routines that access the flash hardware (internal erase and write routines) are executed from RAM because reading the flash – for instruction fetch

**[SWS\_Fls\_00137]** ⌈The FLS module's implementer shall place the code of the flash

**[SWS\_Fls\_00215]** ⌈The FLS module's flash access routines shall only disable interrupts and wait for the completion of the erase / write command if necessary (that is if it has to be ensured that no other code is executed in the meantime). ⌋

<span id="page-25-2"></span>Specification (Chapter "Configuration Specification", marked as "SPI User").

**7.4 Loading, executing and removing the flash access code**

needed for code execution – is not allowed while programming the flash.

access routines into a separate C-module Fls\_ac.c. ⌋ (SRS\_Fls\_12193)

the flash access code as short as possible. ⌋ (SRS\_Fls\_12194)

<span id="page-25-0"></span>(SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

**7.2.4 Extended Production Errors and Production Errors**

This module does not specify any production errors.

<span id="page-25-1"></span>**7.3 External flash driver**

itself. ⌋ (SRS\_Fls\_12107)

(SRS\_Fls\_12194)

SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

27 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00140]** ⌈The FLS module's erase routine shall load the flash access code for erasing the flash memory to the location in RAM pointed to by the erase function pointer contained in the flash drivers configuration set if the FLS module is configured

**[SWS\_Fls\_00141]** ⌈The FLS module's write routine shall load the flash access code for writing the flash memory to the location in RAM pointed to by the write function pointer contained in the flash drivers configuration set if the FLS module is configured

**[SWS\_Fls\_00212]** ⌈The FLS module's main processing routine shall execute the

**[SWS\_Fls\_00213]** ⌈The FLS module's main processing routine shall access the flash access code routines by means of the respective function pointer contained in the FLS module's configuration set (post-compile parameters) regardless whether the flash access code routines have been loaded to RAM or whether they can be

**[SWS\_Fls\_00143]** ⌈After an erase or write job has been finished or canceled, the FLS module's main processing routine shall unload (i.e. overwrite) the flash access code (internal erase / write routines) from RAM if they have been loaded to RAM by

**[SWS\_Fls\_00214]** ⌈The FLS module shall only load the access code to the RAM if

the access code cannot be executed out of flash ROM. ⌋ (SRS\_Fls\_12193)

to load the flash access code to RAM on job start. ⌋ (SRS\_Fls\_12193)

to load the flash access code to RAM on job start. ⌋ (SRS\_Fls\_12193)

flash access code routines. ⌋ (SRS\_Fls\_12194)

the flash driver. ⌋ (SRS\_Fls\_13300)

executed directly from (flash) ROM. ⌋ (SRS\_Fls\_12194)

Structure to hold the flash driver configuration set. The contents of the initialisation data structure are specific to the

-- Size depends on target platform and flash device.

flash memory hardware. *Description:* A pointer to such a structure is provided to the flash driver initialization routine for configuration of the driver and flash memory hardware.

28 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Description:* Used as address offset from the configured flash base address to access a certain

**[SWS\_Fls\_00216]** ⌈The type Fls\_AddressType shall have 0 as lower limit for each

**[SWS\_Fls\_00217]** ⌈The FLS module shall add a device specific base address to the address type Fls\_AddressType if necessary. ⌋ (SRS\_Fls\_12132,

<span id="page-27-0"></span>**8 API specification**

<span id="page-27-1"></span>**8.1 Imported types** 

*Module Imported Type*

Std\_Types Std\_ReturnType

MemIf MemIf\_JobResultType

MemIf\_ModeType MemIf\_StatusType

Std\_VersionInfoType

**[SWS\_Fls\_00248]** ⌈

<span id="page-27-2"></span>⌋ (SRS\_BSW\_00392)

**8.2 Type definitions**

<span id="page-27-3"></span>**8.2.1 Fls\_ConfigType**

*Name:* Fls\_ConfigType *Type:* Structure *Range:* Hardware

> dependend structure

**[SWS\_Fls\_00368]** ⌈

<span id="page-27-4"></span>⌋ (SRS\_BSW\_00392)

**[SWS\_Fls\_00369]** ⌈

**8.2.2 Fls\_AddressType**

*Type:* uint

⌋ (SRS\_BSW\_00392)

SRS\_MemHwAb\_14005)

*Name:* Fls\_AddressType

bits

flash memory area.

flash device. ⌋ (SRS\_Fls\_12132, SRS\_MemHwAb\_14005)

*Range:* 8 / 16 / 32

--Shall be the same type as Fls\_AddressType because of arithmetic operations. Size depends on target platform and

29 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00015]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Init shall check the (hardware specific) contents of the given

<span id="page-28-0"></span>**8.2.3 Fls\_LengthType**

*Type:* uint *Range:* Same as

<span id="page-28-1"></span>⌋ (SRS\_BSW\_00392)

**8.3.1 Fls\_Init**

*Parameters (inout):*

**[SWS\_Fls\_00249]** ⌈ *Service name:* Fls\_Init

*Service ID[hex]:* 0x00

*Parameters (out):* None *Return value:* None

⌋ (SRS\_BSW\_00101)

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-28-2"></span>**8.3 Function definitions**

*Syntax:* void Fls\_Init(

)

None

*Description:* Initializes the Flash Driver.

SRS\_BSW\_00101, SRS\_SPAL\_12057)

system module. ⌋ (SRS\_BSW\_00101)

*Name:* Fls\_LengthType

Fls\_AddressType

*Description:* Specifies the number of bytes to read/write/erase/compare.

flash device.

const Fls\_ConfigType\* ConfigPtr

**[SWS\_Fls\_00014]** ⌈The function Fls\_Init shall initialize the FLS module (software) and all flash memory relevant registers (hardware) with parameters provided in the given configuration set. ⌋ (SRS\_BSW\_00404, SRS\_BSW\_00405,

**[SWS\_Fls\_00191]** ⌈The function Fls\_Init shall store the pointer to the given configuration set in a variable in order to allow the FLS module access to the

**[SWS\_Fls\_00086]** ⌈The function Fls\_Init shall initialize all FLS module global variables and those controller registers that are needed for controlling the flash device and that do not influence or depend on other (hardware) modules. Registers that can influence or depend on other modules shall be initialized by a common

*Parameters (in):* ConfigPtr Pointer to flash driver configuration set.

configuration set contents during runtime. ⌋ (SRS\_BSW\_00101)

**[SWS\_Fls\_00370]** ⌈

30 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00218]** ⌈The job of the function Fls\_Erase shall erase one or more

configuration set for being within the allowed range. If this is not the case, it shall

**[SWS\_Fls\_00323]** ⌈The function Fls\_Init shall set the FLS module state to MEMIF\_IDLE after having finished the FLS module initialization. ⌋ (SRS\_Fls\_12143)

**[SWS\_Fls\_00324]** ⌈The function Fls\_Init shall set the flash job result to MEMIF\_JOB\_OK after having finished the FLS module initialization. ⌋ (SRS\_Fls\_12143)

**[SWS\_Fls\_00268]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Init shall check that the FLS module is currently not busy (FLS module state is not MEMIF\_BUSY). If this check fails, the function Fls\_Init shall

**[SWS\_Fls\_00048]** ⌈If supported by hardware, the function Fls\_Init shall set the flash memory erase/write protection as provided in the configuration set. ⌋

raise the development error FLS\_E\_BUSY. ⌋ (SRS\_Fls\_12143, SRS\_BSW\_00406)

Fls\_AddressType TargetAddress,

Max.: FLS\_SIZE - 1

TargetAddress Target address in flash memory. This address offset will be added to the flash memory base address.

E\_NOT\_OK: erase command has not been accepted

Max.: FLS\_SIZE - TargetAddress

Fls\_LengthType Length

Min.: 0

Length Number of bytes to erase Min.: 1

*Return value:* Std\_ReturnType E\_OK: erase command has been accepted

(SRS\_Fls\_12132)

<span id="page-29-0"></span>**8.3.2 Fls\_Erase**

**[SWS\_Fls\_00250]** ⌈

*Service ID[hex]:* 0x01

*Parameters (out):* None

⌋ (SRS\_Fls\_12136)

*Parameters (in):*

*Parameters (inout):*

*Service name:* Fls\_Erase

*Syntax:* Std\_ReturnType Fls\_Erase(

)

None

*Description:* Erases flash sector(s).

complete flash sectors. ⌋ (SRS\_Fls\_12136)

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

raise the development error FLS\_E\_PARAM\_CONFIG. ⌋ (SRS\_BSW\_00323)

31 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00023]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Erase shall check that the FLS module is currently not busy. If this

**[SWS\_Fls\_00327]** ⌈The function Fls\_Erase shall copy the given parameters to

**[SWS\_Fls\_00328]** ⌈After initiating the erase job, the function Fls\_Erase shall set

**[SWS\_Fls\_00329]** ⌈After initiating the erase job, the function Fls\_Erase shall set

**[SWS\_Fls\_00330]** ⌈After initiating the erase job, the function Fls\_Erase shall

**[SWS\_Fls\_00220]** ⌈The FLS module shall execute the job of the function Fls\_Erase asynchronously within the FLS module's main function. ⌋ (SRS\_Fls\_12136,

**[SWS\_Fls\_00221]** ⌈The job of the function Fls\_Erase shall erase a flash memory

Note: Length will be rounded up to the next full sector boundary since only complete

**[SWS\_Fls\_00020]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Erase shall check that the erase start address (FlsBaseAddress + TargetAddress) is aligned to a flash sector boundary and that it lies within the specified lower and upper flash address boundaries. If this check fails, the function Fls\_Erase shall reject the erase request, raise the development error FLS\_E\_PARAM\_ADDRESS and return with E\_NOT\_OK. ⌋ (SRS\_BSW\_00323,

**[SWS\_Fls\_00021]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Erase shall check that the erase length is greater than 0 and that the erase end address (erase start address + length) is aligned to a flash sector boundary and that it lies within the specified upper flash address boundary. If this check fails, the function Fls\_Erase shall reject the erase request, raise the development error FLS\_E\_PARAM\_LENGTH and return with E\_NOT\_OK. ⌋

**[SWS\_Fls\_00065]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Erase shall check that the FLS module has been initialized. If this check fails, the function Fls\_Erase shall reject the erase request, raise the development error FLS\_E\_UNINIT and return with E\_NOT\_OK. ⌋ (SRS\_BSW\_00406)

block starting from FlsBaseAddress + TargetAddress of size Length.

FLS module internal variables and initiate an erase job. ⌋ (SRS\_Fls\_12136)

the FLS module status to MEMIF\_BUSY. ⌋ (SRS\_Fls\_12136)

the job result to MEMIF\_JOB\_PENDING. ⌋ (SRS\_Fls\_12136)

return with E\_OK. ⌋ (SRS\_Fls\_12136)

flash sectors can be erased. ⌋ (SRS\_Fls\_12136)

(SRS\_BSW\_00323, SRS\_Fls\_12136, SRS\_Fls\_12159)

SRS\_Fls\_12136, SRS\_Fls\_12159)

SRS\_Fls\_12144)

32 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00334]** ⌈After initiating the write job, the function Fls\_Write shall return

check fails, the function Fls\_Erase shall reject the erase request, raise the

**[SWS\_Fls\_00145]** ⌈If possible, e.g. with interrupt controlled implementations, the FLS module shall start the first round of the erase job directly within the function

development error FLS\_E\_BUSY and return with E\_NOT\_OK. ⌋ (SRS\_Fls\_12143)

Fls\_AddressType TargetAddress, const uint8\* SourceAddressPtr,

TargetAddress Target address in flash memory. This address offset will be added to the flash memory base address.

Max.: FLS\_SIZE - TargetAddress

E\_NOT\_OK: write command has not been accepted

Fls\_LengthType Length

Min.: 0

*Return value:* Std\_ReturnType E\_OK: write command has been accepted

*Description:* Writes one or more complete flash pages.

complete flash pages to the flash device. ⌋ (SRS\_Fls\_12135)

the FLS module status to MEMIF\_BUSY. ⌋ (SRS\_Fls\_12135)

the job result to MEMIF\_JOB\_PENDING. ⌋ (SRS\_Fls\_12135)

module internal variables and initiate a write job. ⌋ (SRS\_Fls\_12135)

SourceAddressPtr Pointer to source data buffer Length Number of bytes to write Min.: 1

Max.: FLS\_SIZE - 1

**[SWS\_Fls\_00223]** ⌈The job of the function Fls\_Write shall write one or more

**[SWS\_Fls\_00331]** ⌈The function Fls\_Write shall copy the given parameters to Fls

**[SWS\_Fls\_00332]** ⌈After initiating the write job, the function Fls\_Write shall set

**[SWS\_Fls\_00333]** ⌈After initiating the write job, the function Fls\_Write shall set

<span id="page-31-0"></span>Fls\_Erase to reduce overall runtime. ⌋ (SRS\_Fls\_12136)

*Syntax:* Std\_ReturnType Fls\_Write(

)

None

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

**8.3.3 Fls\_Write**

**[SWS\_Fls\_00251]** ⌈

*Service ID[hex]:* 0x02

*Parameters (out):* None

⌋ (SRS\_Fls\_12135)

with E\_OK. ⌋ (SRS\_Fls\_12135)

*Parameters (in):*

*Parameters (inout):*

*Service name:* Fls\_Write

33 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00146]** ⌈If possible, e.g. with interrupt controlled implementations, the FLS module shall start the first round of the write job directly within the function

Fls\_Write to reduce overall runtime. ⌋ (SRS\_Fls\_12135)

**[SWS\_Fls\_00225]** ⌈The FLS module shall execute the write job of the function Fls\_Write asynchronously within the FLS module's main function. ⌋ (SRS\_Fls\_12135,

**[SWS\_Fls\_00226]** ⌈The job of the function Fls\_Write shall program a flash memory block with data provided via SourceAddressPtr starting from

**[SWS\_Fls\_00026]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Write shall check that the write start address (FlsBaseAddress + TargetAddress) is aligned to a flash page boundary and that it lies within the specified lower and upper flash address boundaries. If this check fails, the function Fls\_Write shall reject the write request, raise the development error FLS\_E\_PARAM\_ADDRESS and return with E\_NOT\_OK. ⌋ (SRS\_BSW\_00323,

**[SWS\_Fls\_00027]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Write shall check that the write length is greater than 0, that the write end address (write start address + length) is aligned to a flash page boundary and that it lies within the specified upper flash address boundary. If this check fails, the function Fls\_Write shall reject the write request, raise the development error FLS\_E\_PARAM\_LENGTH and return with E\_NOT\_OK. ⌋ (SRS\_BSW\_00323,

**[SWS\_Fls\_00066]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Write shall check that the FLS module has been initialized. If this check fails, the function Fls\_Write shall reject the write request, raise the development error FLS\_E\_UNINIT and return with E\_NOT\_OK. ⌋ (SRS\_BSW\_00406)

**[SWS\_Fls\_00030]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Write shall check that the FLS module is currently not busy. If this check fails, the function Fls\_Write shall reject the write request, raise the

**[SWS\_Fls\_00157]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Write shall check the given data buffer pointer for not being a null pointer. If the data buffer pointer is a null pointer, the function Fls\_Write shall reject the write request, raise the development error FLS\_E\_PARAM\_DATA and return with

development error FLS\_E\_BUSY and return with E\_NOT\_OK. ⌋ (SRS\_Fls\_12143)

FlsBaseAddress + TargetAddress of size Length. ⌋ (SRS\_Fls\_12135)

SRS\_Fls\_12144)

SRS\_Fls\_12135, SRS\_Fls\_12159)

SRS\_Fls\_12135, SRS\_Fls\_12159)

E\_NOT\_OK. ⌋ (SRS\_BSW\_00323)

34 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Note: The content of the affected flash memory cells will be undefined when* 

**[SWS\_Fls\_00229]** ⌈The function Fls\_Cancel shall cancel an ongoing flash read,

**[SWS\_Fls\_00230]** ⌈The function Fls\_Cancel shall abort a running job synchronously so that directly after returning from this function a new job can be

Note: The function Fls\_Cancel is synchronous in its behaviour but at the same time asynchronous w.r.t. the underlying hardware: The job of the Fls\_Cancel function (i.e. make the module ready for a new job request) is finished when it returns to the caller (hence it's synchronous) but on the other hand e.g. an erase job might still be

**[SWS\_Fls\_00335]** ⌈The function Fls\_Cancel shall reset the FLS module's internal

**[SWS\_Fls\_00336]** ⌈The function Fls\_Cancel shall set the FLS module state to

**[SWS\_Fls\_00033]** ⌈The function Fls\_Cancel shall set the job result to MEMIF\_JOB\_CANCELED if the job result currently has the value MEMIF\_JOB\_PENDING. Otherwise the function Fls\_Cancel shall leave the job

**[SWS\_Fls\_00147]** ⌈If configured, the function Fls\_Cancel shall call the error notification function to inform the caller about the cancellation of a job. ⌋

ongoing in the hardware device (hence it's asynchronous w.r.t. the hardware).

job processing variables (like address, length and data pointer). ⌋ (SRS\_Fls\_12137)

<span id="page-33-0"></span>**8.3.4 Fls\_Cancel**

**[SWS\_Fls\_00252]** ⌈

*Service ID[hex]:* 0x03

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

started. ⌋ (SRS\_Fls\_12137)

MEMIF\_IDLE. ⌋ (SRS\_Fls\_12137)

(RS\_BRF\_01064)

result unchanged. ⌋ (SRS\_Fls\_12137, SRS\_Fls\_12143)

*canceling an ongoing job with the function Fls\_Cancel.*

⌋ (SRS\_Fls\_12137)

*Parameters (inout):*

*Service name:* Fls\_Cancel

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* void Fls\_Cancel(

)

None

*Description:* Cancels an ongoing job.

write, erase or compare job. ⌋ (SRS\_Fls\_12137)

void

35 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00183]** ⌈The function Fls\_Cancel shall be pre-compile time configurable On/Off by the configuration parameter FlsCancelApi. ⌋

**[SWS\_Fls\_00356]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Cancel shall check that the FLS module has been initialized. If this check fails, the function Fls\_Cancel shall raise the development error

*Return value:* MemIf\_StatusType --

**[SWS\_Fls\_00034]** ⌈The function Fls\_GetStatus shall return the FLS module state

**[SWS\_Fls\_00184]** ⌈The function Fls\_GetStatus shall be pre-compile time configurable On/Off by the configuration parameter FlsGetStatusApi. ⌋

Note: The function Fls\_GetStatus may be called before the module has been

(SRS\_BSW\_00171, SRS\_Fls\_12137)

**8.3.5 Fls\_GetStatus**

**[SWS\_Fls\_00253]** ⌈

*Service ID[hex]:* 0x04

*Parameters (out):* None

⌋ (SRS\_Fls\_12138)

*Parameters (inout):*

*Service name:* Fls\_GetStatus

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

)

None

*Description:* Returns the driver state.

synchronously. ⌋ (SRS\_Fls\_12138)

(SRS\_Fls\_12138, SRS\_BSW\_00171)

**8.3.6 Fls\_GetJobResult**

*Service name:* Fls\_GetJobResult

)

**[SWS\_Fls\_00254]** ⌈

*Service ID[hex]:* 0x05

<span id="page-34-0"></span>FLS\_E\_UNINIT and return. ⌋ (SRS\_BSW\_00406)

*Syntax:* MemIf\_StatusType Fls\_GetStatus( void

<span id="page-34-1"></span>initialized in which case it shall return MEMIF\_UNINIT.

*Syntax:* MemIf\_JobResultType Fls\_GetJobResult(

void

36 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

Max.: FLS\_SIZE - 1

SourceAddress Source address in flash memory. This address offset will be added to the flash memory base address.

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

*Parameters (out):* None

SRS\_Fls\_12137)

(SRS\_BSW\_00171)

<span id="page-35-0"></span>**8.3.7 Fls\_Read**

**[SWS\_Fls\_00256]** ⌈

*Service ID[hex]:* 0x07

*Parameters (in):*

*Service name:* Fls\_Read

*Syntax:* Std\_ReturnType Fls\_Read(

)

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

None

accepted a new job. ⌋ (SRS\_Fls\_12143)

*Description:* Returns the result of the last job.

*Return value:* MemIf\_JobResultType --

**[SWS\_Fls\_00035]** ⌈The function Fls\_GetJobResult shall return the result of the last job synchronously⌋ (SRS\_Fls\_12134, SRS\_Fls\_12135, SRS\_Fls\_12136,

**[SWS\_Fls\_00036]** ⌈The erase, write, read and compare functions shall share the same job result, i.e. only the result of the last job can be queried. The FLS module shall overwrite the job result with MEMIF\_JOB\_PENDING if the FLS module has

**[SWS\_Fls\_00185]** ⌈The function Fls\_GetJobResult shall be pre-compile time configurable On/Off by the configuration parameter FlsGetJobResultApi. ⌋

**[SWS\_Fls\_00358]** ⌈If development error detection for the module Fls is enabled: the function Fls\_GetJobResult shall check that the FLS module has been initialized. If this check fails, the function Fls\_GetJobResult shall raise the development error

FLS\_E\_UNINIT and return with MEMIF\_JOB\_FAILED. ⌋ (SRS\_BSW\_00406)

Fls\_AddressType SourceAddress,

uint8\* TargetAddressPtr, Fls\_LengthType Length

Min.: 0

Length Number of bytes to read Min.: 1

⌋ (SRS\_Fls\_12134, SRS\_Fls\_12135, SRS\_Fls\_12136, SRS\_Fls\_12137)

*Parameters (inout):*

Max.: FLS\_SIZE - SourceAddress

**[SWS\_Fls\_00236]** ⌈The function Fls\_Read shall read from flash memory. ⌋

**[SWS\_Fls\_00337]** ⌈The function Fls\_Read shall copy the given parameters to FLS

**[SWS\_Fls\_00338]** ⌈After initiating a read job, the function Fls\_Read shall set the

**[SWS\_Fls\_00339]** ⌈After initiating a read job, the function Fls\_Read shall set the

**[SWS\_Fls\_00340]** ⌈After initiating a read job, the function Fls\_Read shall return

**[SWS\_Fls\_00238]** ⌈The FLS module shall execute the read job of the function Fls\_Read asynchronously within the FLS module's main function. ⌋ (SRS\_Fls\_12134,

**[SWS\_Fls\_00239]** ⌈The read job of the function Fls\_Read shall copy a continuous flash memory block starting from FlsBaseAddress + SourceAddress of size

**[SWS\_Fls\_00097]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Read shall check that the read start address (FlsBaseAddress + SourceAddress) lies within the specified lower and upper flash address boundaries. If this check fails, the function Fls\_Read shall reject the read job, raise development error FLS\_E\_PARAM\_ADDRESS and return with E\_NOT\_OK. ⌋

**[SWS\_Fls\_00098]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Read shall check that the read length is greater than 0 and that the read end address (read start address + length) lies within the specified upper flash address boundary. If this check fails, the function Fls\_Read shall reject the read job, raise the development error FLS\_E\_PARAM\_LENGTH and return with E\_NOT\_OK. ⌋

Length to the buffer pointed to by TargetAddressPtr. ⌋ (SRS\_Fls\_12134)

E\_NOT\_OK: read command has not been accepted

*Parameters (inout):*

⌋ (SRS\_Fls\_12134)

with E\_OK. ⌋ (SRS\_Fls\_12134)

SRS\_Fls\_12144)

(SRS\_Fls\_12134)

None

*Description:* Reads from flash memory.

*Parameters (out):* TargetAddressPtr Pointer to target data buffer

*Return value:* Std\_ReturnType E\_OK: read command has been accepted

module internal variables and initiate a read job. ⌋ (SRS\_Fls\_12134)

FLS module job result to MEMIF\_JOB\_PENDING. ⌋ (SRS\_Fls\_12134)

FLS module status to MEMIF\_BUSY. ⌋ (SRS\_Fls\_12134)

(SRS\_BSW\_00323, SRS\_Fls\_12134, SRS\_Fls\_12159)

(SRS\_BSW\_00323, SRS\_Fls\_12134, SRS\_Fls\_12159)

37 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00099]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Read shall check that the driver has been initialized. If this check fails,

38 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Description:* Compares the contents of an area of flash memory with that of an application data

**[SWS\_Fls\_00241]** ⌈The function Fls\_Compare shall compare the contents of an

the function Fls\_Read shall reject the read request, raise the development error

**[SWS\_Fls\_00100]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Read shall check that the driver is currently not busy. If this check fails, the function Fls\_Read shall reject the read request, raise the development error

**[SWS\_Fls\_00158]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Read shall check the given data buffer pointer for not being a null pointer. If the data buffer pointer is a null pointer, the function Fls\_Read shall reject the read request, raise the development error FLS\_E\_PARAM\_DATA and return with

**[SWS\_Fls\_00240]** ⌈The FLS module's environment shall only call the function

<span id="page-37-0"></span>Fls\_Read after the FLS module has been initialized. ⌋ (SRS\_BSW\_00406)

Fls\_AddressType SourceAddress, const uint8\* TargetAddressPtr,

SourceAddress Source address in flash memory. This address offset will be added to the flash memory base address.

E\_NOT\_OK: compare command has not been accepted

Max.: FLS\_SIZE - SourceAddress

Fls\_LengthType Length

Min.: 0

TargetAddressPtr Pointer to target data buffer Length Number of bytes to compare Min.: 1

*Return value:* Std\_ReturnType E\_OK: compare command has been accepted

area of flash memory with that of an application data buffer. ⌋ (SRS\_Fls\_13301)

Max.: FLS\_SIZE - 1

FLS\_E\_UNINIT and return with E\_NOT\_OK. ⌋ (SRS\_BSW\_00406)

FLS\_E\_BUSY and return with E\_NOT\_OK. ⌋ (SRS\_Fls\_12143)

E\_NOT\_OK. ⌋ (SRS\_BSW\_00323)

**8.3.8 Fls\_Compare**

**[SWS\_Fls\_00257]** ⌈

*Service ID[hex]:* 0x08

*Parameters (out):* None

⌋ (SRS\_Fls\_13301)

*Parameters (in):*

*Parameters (inout):*

*Service name:* Fls\_Compare

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

)

None

buffer.

*Syntax:* Std\_ReturnType Fls\_Compare(

39 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00341]** ⌈The function Fls\_Compare shall copy the given parameters to

**[SWS\_Fls\_00342]** ⌈After initiating the compare job, the function Fls\_Compare shall

**[SWS\_Fls\_00343]** ⌈After initiating the compare job, the function Fls\_Compare shall

**[SWS\_Fls\_00344]** ⌈After initiating the compare job, the function Fls\_Compare shall

**[SWS\_Fls\_00243]** ⌈The FLS module shall execute the job of the function Fls\_Compare asynchronously within the FLS module's main function. ⌋

**[SWS\_Fls\_00244]** ⌈The job of the function Fls\_Compare shall compare a continuous flash memory block starting from FlsBaseAddress + SourceAddress of size Length with the buffer pointed to by TargetAddressPtr. ⌋ (SRS\_Fls\_13301)

**[SWS\_Fls\_00150]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Compare shall check that the compare start address (FlsBaseAddress + SourceAddress) lies within the specified lower and upper flash address boundaries. If this check fails, the function Fls\_Compare shall reject the compare job, raise the development error FLS\_E\_PARAM\_ADDRESS and return

**[SWS\_Fls\_00151]** ⌈If If development error detection for the module Fls is enabled: the function Fls\_Compare shall check that the given length is greater than 0 and that the compare end address (compare start address + length) lies within the specified upper flash address boundary. If this check fails, the function Fls\_Compare shall reject the compare job, raise the development error

**[SWS\_Fls\_00152]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Compare shall check that the driver has been initialized. If this check fails, the function Fls\_Compare shall reject the compare job, raise the development

**[SWS\_Fls\_00153]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Compare shall check that the driver is currently not busy. If this check fails, the function Fls\_Compare shall reject the compare job, raise the development

FLS\_E\_PARAM\_LENGTH and return with E\_NOT\_OK. ⌋ (SRS\_Fls\_13301)

error FLS\_E\_UNINIT and return with E\_NOT\_OK. ⌋ (SRS\_Fls\_13301)

error FLS\_E\_BUSY and return with E\_NOT\_OK. ⌋ (SRS\_Fls\_13301)

Fls module internal variables and initiate a compare job. ⌋ (SRS\_Fls\_13301)

set the status to MEMIF\_BUSY. ⌋ (SRS\_Fls\_13301)

return with E\_OK. ⌋ (SRS\_Fls\_13301)

(SRS\_Fls\_13301, SRS\_Fls\_12144)

with E\_NOT\_OK. ⌋ (SRS\_Fls\_13301)

set the job result to MEMIF\_JOB\_PENDING. ⌋ (SRS\_Fls\_13301)

40 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00273]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Compare shall check the given data buffer pointer for not being a null pointer. If the data buffer pointer is a null pointer, the function Fls\_Compare shall reject the request, raise the development error FLS\_E\_PARAM\_DATA and return with

**[SWS\_Fls\_00186]** ⌈The function Fls\_Compare shall be pre-compile time configurable On/Off by the configuration parameter FlsCompareApi. ⌋

E\_NOT\_OK. ⌋ (RS\_BRF\_01064)

<span id="page-39-0"></span>(SRS\_BSW\_00171, SRS\_Fls\_13301)

*Service name:* Fls\_SetMode

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

<span id="page-39-1"></span>(SRS\_BSW\_00171, SRS\_Fls\_13302)

*Service name:* Fls\_GetVersionInfo

*Syntax:* void Fls\_GetVersionInfo(

**8.3.10 Fls\_GetVersionInfo**

**[SWS\_Fls\_00259]** ⌈

*Syntax:* void Fls\_SetMode(

)

None

*Description:* Sets the flash driver's operation mode.

MemIf\_ModeType Mode

operation mode to the given "Mode" parameter. ⌋ (SRS\_Fls\_13302)

the development error code FLS\_E\_BUSY. ⌋ (SRS\_Fls\_13302)

*Parameters (in):* Mode MEMIF\_MODE\_SLOW: Slow read access / normal SPI access.

**[SWS\_Fls\_00155]** ⌈The function Fls\_SetMode shall set the FLS module's

**[SWS\_Fls\_00156]** ⌈If development error detection for the module Fls is enabled: the function Fls\_SetMode shall check that the FLS module is currently not busy. If this check fails, the function Fls\_SetMode shall reject the set mode request and raise

**[SWS\_Fls\_00187]** ⌈The function Fls\_SetMode shall be pre-compile time configurable On/Off by the configuration parameter FlsSetModeApi. ⌋

MEMIF\_MODE\_FAST: Fast read access / SPI burst access.

**8.3.9 Fls\_SetMode**

**[SWS\_Fls\_00258]** ⌈

*Service ID[hex]:* 0x09

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Fls\_13302)

*Parameters (inout):*

41 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00373]**⌈ The function Fls\_BlankCheck shall verify, whether a given

memory area has been erased but not (yet) re-programmed.⌋ **(RS\_BRF\_01076)**

Std\_VersionInfoType\* VersioninfoPtr

*Parameters (out):* VersioninfoPtr Pointer to where to store the version information of this module.

**[SWS\_Fls\_00363]**⌈If development error detection for the module Fls is enabled: the function Fls\_GetVersionInfo shall raise the development error FLS\_E\_PARAM\_POINTER if the argument is a NULL pointer and return without any

Fls\_AddressType TargetAddress,

Min.: 0

Min.: 1

the module

*Description:* The function Fls\_BlankCheck shall verify, whether a given memory area has been

checked flash cells per main function cycle to the configured value FlsMaxReadNormalMode or FlsMaxReadFastMode respectively.

TargetAddress Address in flash memory from which the blank check

Max.: FLS\_SIZE - TargetAddress

Std\_ReturnType E\_OK: request for blank checking has been accepted by

erased but not (yet) programmed. The function shall limit the maximum number of

accepted by the module

E\_NOT\_OK: request for blank checking has not been

should be started.

Max.: FLS\_SIZE - 1 Length Number of bytes to be checked for erase pattern.

Fls\_LengthType Length

)

None

*Description:* Returns the version information of this module.

*Syntax:* Std\_ReturnType Fls\_BlankCheck(

*Service ID[hex]:* 0x10

*Return value:* None

⌋ (SRS\_BSW\_00407)

<span id="page-40-0"></span>action. ⌋ (SRS\_BSW\_00323)

*Service name:* Fls\_BlankCheck

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

)

None

**8.3.11 Fls\_BlankCheck**

**[SWS\_Fls\_00371]** ⌈

*Service ID[hex]:* 0x0a

*Parameters (out):* None

⌋ (RS\_BRF\_01076)

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

42 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00383]**⌈ If development error detection for the module FLS is enabled: the function Fls\_BlankCheck shall check that the driver is currently not busy. If this check fails, the function Fls\_BlankCheck shall reject the verification request, raise

**[SWS\_Fls\_00374]** ⌈ The function Fls\_BlankCheck shall copy the given parameters to FLS module internal variables and initiate the verification job. ⌋

**[SWS\_Fls\_00375]** ⌈ After initiating the verification job, the function Fls\_BlankCheck shall set the FLS module status to MEMIF\_BUSY. ⌋

Fls\_BlankCheck shall set the FLS module job result to MEMIF\_JOB\_PENDING.⌋

**[SWS\_Fls\_00377]** ⌈ After initiating the verification job, the function

**[SWS\_Fls\_00378]**⌈ The FLS module shall execute the verification job of the function Fls\_BlankCheck asynchronously within the FLS module's main function. ⌋

**[SWS\_Fls\_00379]**⌈ The verification job of the function Fls\_BlankCheck shall check, that the continuous flash memory area starting from FlsBaseAddress +

**[SWS\_Fls\_00380]**⌈ If development error detection for the module FLS is enabled; the function Fls\_BlankCheck shall check that the verification start address (FlsBaseAddress + TargetAddress) lies within the specified lower and upper flash address boundaries. If this check fails, the function Fls\_BlankCheck shall reject the verification job, raise the development error FLS\_E\_PARAM\_ADDRESS and return

**[SWS\_Fls\_00381]**⌈ If development error detection for the module FLS is enabled: the function Fls\_BlankCheck shall check that the given length is greater than 0 and that the verification end address (verification start address + length) lies within the specified upper flash address boundary. If this check fails, the function Fls\_BlankCheck shall reject the verification job, raise the development error

**[SWS\_Fls\_00382]**⌈ If development error detection for the module FLS is enabled: the function Fls\_BlankCheck shall check that the driver has been initialized. If this check fails, the function Fls\_BlankCheck shall reject the verification request, raise the development error FLS\_E\_UNINIT and return with E\_NOT\_OK. ⌋

FLS\_E\_PARAM\_LENGTH and return with E\_NOT\_OK.⌋ **(SRS\_Fls\_12159)**

**[SWS\_Fls\_00376]**⌈ After initiating the verification job, the function

Fls\_BlankCheck shall return with E\_OK.⌋ **(SRS\_Fls\_12144)**

TargetAddress of size Length is erased.⌋ **(SRS\_Fls\_12144)**

**(SRS\_Fls\_12144)**

**(SRS\_Fls\_12144)**

**(SRS\_Fls\_12144)**

**(SRS\_Fls\_12144)**

**(SRS\_BSW\_00406)**

with E\_NOT\_OK.⌋ **(SRS\_Fls\_12159)**

43 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00037]** ⌈The function Fls\_MainFunction shall perform the processing

**[SWS\_Fls\_00038]** ⌈When a job has been initiated, the FLS module's environment shall call the function Fls\_MainFunction cyclically until the job is finished. ⌋

of the flash read, write, erase and compare jobs. ⌋ (SRS\_Fls\_12144)

the development error FLS\_E\_BUSY and return with E\_NOT\_OK. ⌋

This chaper lists all functions provided by the Fls module to lower layer modules.

*Driver since this module is at the lowest (software) layer.*

*Note: There are no callback functions to lower layer modules provided by the Flash* 

**[SWS\_Fls\_00193]** ⌈Depending on implementation, callback routines provided and/or invoked by the FLS module may be called on interrupt level. The module providing those routines has therefore to make sure that their runtime is reasonably short, i.e. since callbacks may be propagated upward through several software layers. ⌋

This chapter lists all functions provided by the Fls module and called directly by the

**[SWS\_Fls\_00269]** ⌈The Fls module shall provide only one scheduled function. Reading from / writing to flash memory cannot usually be done simultaneously and the overhead for synchronizing two scheduled functions would outweigh the benefits.

<span id="page-42-0"></span>**(SRS\_BSW\_00406)**

**8.4 Call-back notifications**

<span id="page-42-1"></span>(SRS\_BSW\_00164, SRS\_BSW\_00325)

**8.5 Scheduled functions**

<span id="page-42-2"></span>⌋ (SRS\_BSW\_00432)

**[SWS\_Fls\_00255]** ⌈

*Service ID[hex]:* 0x06

⌋ (SRS\_Fls\_12144)

(SRS\_Fls\_12144)

**8.5.1 Fls\_MainFunction**

*Service name:* Fls\_MainFunction

)

*Syntax:* void Fls\_MainFunction( void

*Description:* Performs the processing of jobs.

Basic Software Module Scheduler.

44 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

Note: The function Fls\_MainFunction may also be called cyclically if no job is

**[SWS\_Fls\_00039]** ⌈The function Fls\_MainFunction shall return without any

**[SWS\_Fls\_00040]** ⌈The function Fls\_MainFunction shall only process as much data in one call cycle as statically configured for the current job type (read, write or compare) and the current FLS module's operating mode (normal, fast). ⌋

**[SWS\_Fls\_00104]** ⌈The function Fls\_MainFunction shall set the job result to MEMIF\_JOB\_FAILED and report the error code FLS\_E\_ERASE\_FAILED to the DET if a flash erase job fails due to a hardware error. ⌋ (SRS\_BSW\_00339, SRS\_BSW\_00385,

**[SWS\_Fls\_00105]** ⌈The function Fls\_MainFunction shall set the job result to MEMIF\_JOB\_FAILED and report the error code FLS\_E\_WRITE\_FAILED to the DET if a flash write job fails due to a hardware error. ⌋ (SRS\_BSW\_00339, SRS\_BSW\_00385,

**[SWS\_Fls\_00106]** ⌈The function Fls\_MainFunction shall set the job result to MEMIF\_JOB\_FAILED and report the error code FLS\_E\_READ\_FAILED to the DET if a flash read job fails due to a hardware error. ⌋ (SRS\_BSW\_00339, SRS\_BSW\_00385,

**[SWS\_Fls\_00154]** ⌈The function Fls\_MainFunction shall set the job result to MEMIF\_JOB\_FAILED and report the error code FLS\_E\_COMPARE\_FAILED to the DET if a flash compare job fails due to a hardware error. ⌋ (SRS\_BSW\_00339,

[**SWS\_Fls\_00385**]:⌈ If the underlying flash technology requires a certain alignment of the read address or length information and if the address and/or length parameter for a read or compare Job are not correctly aligned, the function Fls\_MainFunction shall internally compensate for this missing alignment, that is the function Fls\_MainFunction shall provide byte-wise read access to the flash memory, regardless of any alignment restrictions imposed by the Hardware.⌋ (SRS\_Fls\_12135,

**[SWS\_Fls\_00200]** ⌈The function Fls\_MainFunction shall set the job result to MEMIF\_BLOCK\_INCONSISTENT if the compared data from a flash compare job are

**[SWS\_Fls\_00022]** ⌈If erase verification is enabled (compile switch FlsEraseVerificationEnabled set to TRUE): After a flash block has been erased, the function Fls\_MainFunction shall compare the contents of the addressed memory area against the value of an erased flash cell to check that the

currently pending.

SRS\_BSW\_00466)

SRS\_BSW\_00466)

SRS\_BSW\_00466)

SRS\_Fls\_12159)

not equal. ⌋ (SRS\_Fls\_12141)

SRS\_BSW\_00385, SRS\_BSW\_00466)

action if no job is pending. ⌋ (SRS\_Fls\_12144)

(SRS\_Fls\_13303, SRS\_Fls\_13304, SRS\_Fls\_12145, SRS\_Fls\_12184)

45 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00235]** ⌈The function Fls\_MainFunction shall process jobs without

hardware interrupt support (e.g. read jobs). ⌋ (SRS\_Fls\_12144)

block has been completely erased. If this check fails, the function Fls\_MainFunction shall set the FLS module's job result to MEMIF\_JOB\_FAILED

**[SWS\_Fls\_00055]** ⌈If erase verification is enabled (compile switch FlsEraseVerificationEnabled set to TRUE): Before writing a flash block, the function Fls\_MainFunction shall compare the contents of the addressed memory area against the value of an erased flash cell to check that the block has been completely erased. If this check fails, the function Fls\_MainFunction shall set the FLS module's job result to MEMIF\_JOB\_FAILED and raise the runtime error

**[SWS\_Fls\_00056]** ⌈ If write verification is enabled (compile switch FlsWriteVerificationEnabled set to TRUE): After writing a flash block, the function Fls\_MainFunction shall compare the contents of the reprogrammed memory area against the contents of the provided application buffer to check that the block has been completely reprogrammed. If this check fails, the function Fls\_MainFunction shall set the FLS module's job result to MEMIF\_JOB\_FAILED

**[SWS\_Fls\_00345]** ⌈After a read, erase, write or compare job has been finished, the function Fls\_MainFunction shall set the FLS module's job result to MEMIF\_JOB\_OK if it is currently in state MEMIF\_JOB\_PENDING. Otherwise, it shall

**[SWS\_Fls\_00346]** ⌈After a read, erase, write or compare job has been finished, the function Fls\_MainFunction shall set the FLS module's state to MEMIF\_IDLE and call the job end notification function if configured (see [ECUC\\_Fls\\_00307\)](#page-58-0). ⌋

**[SWS\_Fls\_00232]** ⌈The configuration parameter FlsUseInterrupts shall switch between interrupt and polling controlled job processing if this is supported by the

**[SWS\_Fls\_00233]** ⌈The FLS module's implementer shall locate the interrupt service

**[SWS\_Fls\_00234]** ⌈If interrupt controlled job processing is supported and enabled with the configuration parameter FlsUseInterrupts, the interrupt service routine shall reset the interrupt flag, check for errors reported by the underlying hardware, reload the hardware finite state machine for the next round of the pending job or call the appropriate notification routine if the job is finished or aborted. ⌋ (RS\_BRF\_01144)

and raise the runtime error FLS\_E\_VERIFY\_WRITE\_FAILED. ⌋ (SRS\_Fls\_12141)

and raise the runtime error FLS\_E\_VERIFY\_ERASE\_FAILED. ⌋ (SRS\_Fls\_12160)

FLS\_E\_VERIFY\_ERASE\_FAILED. ⌋ (SRS\_Fls\_12158)

leave the result unchanged. ⌋ (SRS\_Fls\_12144)

flash memory hardware. ⌋ (SRS\_BSW\_00164)

routine in Fls\_Irq.c. ⌋ (RS\_BRF\_01144)

(SRS\_Fls\_12144)

46 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00117]** ⌈If development error detection for the module Fls is enabled: the function Fls\_MainFunction shall check that the FLS module has been initialized. If this check fails, the function Fls\_MainFunction shall raise the development error

**[SWS\_Fls\_00272]** ⌈If timeout supervision is enabled (compile switch FlsTimeoutSupervisionEnabled set to TRUE): the function Fls\_MainFunction shall provide a timeout monitoring for the currently running job, that is it shall supervise the deadline of the read / compare / erase or write job. ⌋ (SRS\_Fls\_12144, RS\_BRF\_01076)

**[SWS\_Fls\_00359]** ⌈If timeout supervision is enabled (compile switch FlsTimeoutSupervisionEnabled set to TRUE): the function Fls\_MainFunction shall check, whether the configured maximum erase time (see [ECUC\\_Fls\\_00298](#page-65-0) FlsEraseTime) has been exceeded. If this is the case, the function Fls\_MainFunction shall raise the runtime error FLS\_E\_TIMEOUT. ⌋

**[SWS\_Fls\_00360]** ⌈If timeout supervision is enabled (compile switch FlsTimeoutSupervisionEnabled set to TRUE): the function Fls\_MainFunction shall check, whether the expected maximum write time (see note below) has been exceeded. If this is the case, the function Fls\_MainFunction shall raise the

*Note: The expected maximum write time depends on the current mode of the Fls module (see SWS\_Fls\_00258), the configured number of bytes to write in this mode (see [ECUC\\_Fls\\_00278](#page-60-0) and [ECUC\\_Fls\\_00277](#page-60-1) respectively), the size of a single flash page (see [ECUC\\_Fls\\_00281\)](#page-62-2) and last the maximum time to write one flash page (see [ECUC\\_Fls\\_00301\)](#page-66-0). The number of bytes to write divided by the size of one flash page yields the number of pages to write in one cycle. This multiplied with the maximum write time for one flash page gives you the expected maximum write time.*

**[SWS\_Fls\_00362]** ⌈If timeout supervision is enabled (compile switch FlsTimeoutSupervisionEnabled set to TRUE): the function Fls\_MainFunction shall check, whether the expected maximum read / compare time (see note below) has been exceeded. If this is the case, the function Fls\_MainFunction shall raise the

*Note: There are no published timings for read / compare (these would mostly depend on whether the flash device is internal or external e.g. connected via SPI). The solution would be similar as for write jobs above: the configured number of bytes to read (and to compare) is coupled to the expected read / compare times which should be supervised by the Fls\_MainFunction. If this is not detailed enough there are two* 

- *specify expected read / compare times (difficult because of the dependency* 

- *leave read / compare jobs out of the timeout supervision (change* 

(RS\_BRF\_01076)

*possibilities:*

*mentioned above)*

*SWS\_Fls\_00272).*

FLS\_E\_UNINIT. ⌋ (SRS\_BSW\_00406 )

runtime error FLS\_E\_TIMEOUT. ⌋ (RS\_BRF\_01076)

runtime error FLS\_E\_TIMEOUT. ⌋ (RS\_BRF\_01076)

47 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

In this chapter, all interfaces are listed for which the target function can be configured. The target function is usually a call-back function. The names of these

**[SWS\_Fls\_00196]** ⌈The function Fls\_MainFunction shall at the most issue one

Note: The requirement above shall ensure that maximum one sector is erased sequentially within one cycle of the driver's main function. If the hardware is capable of erasing more than one sector in parallel, this shall not be restricted by this

This chapter defines all interfaces which are required to fulfill the core functionality of

Det\_ReportRuntimeError Service to report runtime errors. If a callout has been configured then

*Note: If the flash device is connected via SPI, also the SPI interfaces are required to fulfill the modules core functionality. Which interfaces are needed exactly shall not be* 

This chapter defines all interfaces which are required to fulfill an optional functionality

this callout shall be called.

sector erase command (to the hardware) in each cycle. ⌋ (SRS\_Fls\_12144)

<span id="page-46-1"></span>This chapter lists all functions the Fls module requires from other modules.

<span id="page-46-0"></span>specification.

the module.

**[SWS\_Fls\_00260]** ⌈

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

*API function Description*

<span id="page-46-2"></span>*detailed further in this specification.*

*API function Description*

**8.6.3 Configurable interfaces**

Det\_ReportError Service to report development errors.

kind of interfaces is not fixed because they are configurable.

**8.6.2 Optional Interfaces**

of the module.

<span id="page-46-3"></span>⌋ ()

**[SWS\_Fls\_00261]** ⌈

⌋ (SRS\_BSW\_00469, SRS\_BSW\_00339)

48 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Description:* This callback function is called when a job has been canceled or finished with

**[SWS\_Fls\_00347]** ⌈The FLS module shall call the callback function Fee\_JobErrorNotification when the module has finished a job with a negative

**[SWS\_Fls\_00109]** ⌈The job processing callback notifications shall be configurable as function pointers within the initialization data structure (Fls\_ConfigType). ⌋

**[SWS\_Fls\_00110]** ⌈The callback notifications shall have no parameters and no

*Description:* This callback function is called when a job has been completed with a positive

**[SWS\_Fls\_00167]** ⌈The FLS module shall call the callback function Fee\_JobEndNotification when the module has completed a job with a positive

Compare job finished & memory blocks are the same⌋ (RS\_BRF\_01064)

(RS\_BRF\_01064 )

**[SWS\_Fls\_00262]** ⌈

*Parameters (inout):*

result:

return value. ⌋ (RS\_BRF\_01064)

*Service name:* Fee\_JobEndNotification

)

None

result.

 Read job finished & OK Write job finished & OK Erase job finished & OK

*Service name:* Fee\_JobErrorNotification

)

None

negative result.

*Sync/Async:* Synchronous *Reentrancy:* Don't care *Parameters (in):* None

*Parameters (out):* None *Return value:* None

⌋ (RS\_BRF\_01064)

 Read job failed Write job failed

*Syntax:* void Fee\_JobErrorNotification( void

*Sync/Async:* Synchronous *Reentrancy:* Don't care *Parameters (in):* None

*Parameters (out):* None *Return value:* None

⌋ (RS\_BRF\_01064)

**[SWS\_Fls\_00263]** ⌈

*Parameters (inout):*

result:

*Syntax:* void Fee\_JobEndNotification( void

49 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

Erase job failed

 Read job aborted Write job aborted Erase job aborted

the memory blocks differ:

Compare job failed⌋ (RS\_BRF\_01064)

Compare job aborted⌋ (RS\_BRF\_01064)

**[SWS\_Fls\_00348]** ⌈The FLS module shall call the callback function

**[SWS\_Fls\_00349]** ⌈The FLS module shall call the callback function Fee\_JobErrorNotification when the module has finished a compare job and

Compare job finished and memory blocks differ⌋ (RS\_BRF\_01064)

Fee\_JobErrorNotification when the module has canceled an ongoing job:

> «module» Fls

> > «module» Fls

50 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**Figure 3: Fls\_GetJobResult**

Fls\_Init(Fls\_ConfigType\*)

Fls\_Init()

**Figure 2: Flash driver initialization sequence**

The following sequence diagram shows the function Fls\_GetJobResult as an example for the synchronous functions of this module. The same sequence applies

Fee\_GetJobResult(MemIf\_JobResultType)

Fee\_GetJobResult()

«module» Fee

> Fls\_GetJobResult(MemIf\_JobResultType) Fls\_GetJobResult()

<span id="page-49-0"></span>**9 Sequence diagrams**

«module» EcuM

<span id="page-49-2"></span>**9.2 Synchronous functions**

MemIf\_GetJobResult(MemIf\_JobResultType, uint8)

MemIf\_GetJobResult()

«module» NvM

also to the functions Fls\_GetStatus and Fls\_SetMode.

«module» MemIf

<span id="page-49-1"></span>**9.1 Initialization**

> «module» Fls

> > code to RAM()

Unload flash access code from RAM()

51 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**Figure 4: Flash write sequence, flash access code loaded on job start**

The following sequence diagram shows the flash write function (with the configuration option FlsAcLoadOnJobStart set) as an example for the asynchronous functions of this module. The same sequence applies to the erase, read and compare jobs, with the only difference that for the read and compare jobs

> «module» Fee

Fee\_Write(Std\_ReturnType, uint16, const

BSW Task (OS task or cyclic call)

Fls\_Write(Std\_ReturnType, Fls\_AddressType, const

uint8\*, Fls\_LengthType) Load flash access

Fls\_MainFunction() Fls\_MainFunction()

Fls\_MainFunction()

Fls\_MainFunction()

loop Fls\_MainFunction

Fls\_Write()

Fee\_JobEndNotification()

Fee\_JobEndNotification()

no flash access code needs to be loaded to / unloaded from RAM.

uint8\*)

Fee\_Write()

«module» MemIf

MemIf\_Write(Std\_ReturnType, uint8, uint16, const uint8\*)

NvM\_JobEndNotification() NvM\_JobEndNotification()

<span id="page-50-0"></span>**9.3 Asynchronous functions**

MemIf\_Write()

«module» NvM

Fls\_Cancel()

Fee\_JobErrorNotification()

Fee\_JobErrorNotification() Fls\_Cancel()

«module» Fls

52 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

<span id="page-51-0"></span>**9.4 Canceling a running job**

MemIf\_Cancel(uint8)

MemIf\_Cancel()

*a running Fls\_MainFunction invocation.*

*preempted by another task.*

«module» MemIf

NvM\_JobErrorNotification() NvM\_JobErrorNotification()

«module» Fee

Fee\_Cancel()

Fee\_Cancel()

**Figure 5: Canceling a running flash job**

*Note: The FLS module's environment shall not call the function Fls\_Cancel during* 

*Possibility 1: The job functions of the NVRAM manager and the flash driver* 

*Possibility 2: The task that calls the Fls\_MainFunction function can not be* 

*This can be achieved by one of the following scheduling configurations:*

*are synchronized (e.g. called sequentially within one task)*

«module» NvM

53 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Description* The flash driver shall load the flash access code to RAM whenever an

*Description* Container for general parameters of the flash driver. These parameters are

always pre-compile.

been finished or canceled.

<span id="page-52-0"></span>**10 Configuration specification**

*SWS Item* **ECUC\_Fls\_00001 :** 

*Module Name Fls*

*Post-Build Variant Support* true

FlsConfigSet 1

FlsPublishedInformation 1

<span id="page-52-3"></span>⌋ (SRS\_BSW\_00345, SRS\_Fls\_12132)

*Container Name* FlsGeneral

*Parent Container* FlsGeneral

*SWS Item* **ECUC\_Fls\_00172 :** 

*SWS Item* **ECUC\_Fls\_00284 :**  *Name* FlsAcLoadOnJobStart

*Module Description* 

*Included Containers* 

**10.1.2 FlsGeneral**

*Configuration Parameters* 

**10.1.1 Fls**

<span id="page-52-1"></span>**10.1Containers and configuration parameters**

<span id="page-52-2"></span>The following chapters summarize all configuration parameters.

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

driver.

FlsGeneral 1 Container for general parameters of the flash driver. These

[SWS\_Fls\_00171⌈The table above specifies parameters that shall be configured during system generation. These parameters shall be located in the file Fls\_Cfg.h. Further hardware or implementation specific parameters can be added if necessary.

*Container Name Multiplicity Scope / Dependency* 

Configuration of the Fls (internal or external flash driver) module.

Implementation Type: Fls\_ConfigType.

CommonPublishedInformation container.

Additional published parameters not covered by

class setting, since they are published information.

erase or write job is started and unload (overwrite) it after that job has

parameters are always pre-compile.

flash driver is present then the multiplicity is 0.

Its multiplicity describes the number of flash drivers present, so there will be one container for each flash driver in the ECUC template. When no

Container for runtime configuration parameters of the flash

Note that these parameters do not have any configuration

true: Flash access code loaded on job start / unloaded on job end

false: Flash access code not loaded to / unloaded from RAM at all.

This parameter defines the lower boundary for read / write / erase and

or error.

*Value Configuration Class Pre-compile time* X All Variants

SWS\_Fls\_00209).

compare jobs.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* The flash memory start address (see also SWS\_Fls\_00208 and

*Link time* -- *Post-build time* --

*Description* Compile switch to enable/disable the Fls\_BlankCheck function. true: API supported / function provided.

> *Link time* -- *Post-build time* --

*Description* Compile switch to enable and disable the Fls\_Cancel function. true: API supported / function provided.

*Link time* --

false: API not supported / function not provided

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FlsGeneral

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* FlsCancelApi *Parent Container* FlsGeneral

*SWS Item* **ECUC\_Fls\_00285 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Fls\_00319 :**  *Name* FlsBlankCheckApi

*Type* EcucBooleanParamDef

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fls\_00169 :**  *Name* FlsBaseAddress *Parent Container* FlsGeneral

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

54 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

false: API not supported / function not provided

55 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

true: memory region is checked to be erased. false: memory region is not checked to be erased.

*Post-build time* --

*Description* Compile switch to enable and disable the Fls\_Compare function. true: API supported / function provided.

> *Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

true: detection and notification is enabled.

false: detection and notification is disabled.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Compile switch to enable erase verification.

false: API not supported / function not provided

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FlsGeneral

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 254 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* FlsGeneral

*Multiplicity* 1

*SWS Item* **ECUC\_Fls\_00321 :** 

*Name* FlsEraseVerificationEnabled

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fls\_00288 :**  *Name* FlsDriverIndex *Parent Container* FlsGeneral

*Description* Index of the driver, used by FEE.

*SWS Item* **ECUC\_Fls\_00287 :**  *Name* FlsDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Fls\_00286 :**  *Name* FlsCompareApi *Parent Container* FlsGeneral

*Type* EcucBooleanParamDef

56 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Compile switch to enable and disable the Fls\_GetJobResult function. true: API supported / function provided.

> *Link time* -- *Post-build time* --

*Description* Compile switch to enable and disable the Fls\_GetStatus function. true: API supported / function provided.

> *Link time* -- *Post-build time* --

*Description* Compile switch to enable and disable the Fls\_SetMode function. true: API supported / function provided.

> *Link time* -- *Post-build time* --

false: API not supported / function not provided

false: API not supported / function not provided

false: API not supported / function not provided

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FlsGeneral

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fls\_00290 :**  *Name* FlsGetStatusApi *Parent Container* FlsGeneral

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FlsGeneral

*SWS Item* **ECUC\_Fls\_00322 :** 

*Name* FlsTimeoutSupervisionEnabled

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fls\_00291 :**  *Name* FlsSetModeApi *Parent Container* FlsGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Fls\_00289 :**  *Name* FlsGetJobResultApi

*Type* EcucBooleanParamDef

true: timeout supervision for read/erase/write/compare jobs enabled. false: timeout supervision for read/erase/write/compare jobs disabled.

This parameter in conjunction with FLS\_BASE\_ADDRESS defines the

true: Job processing triggered by interrupt (hardware controlled).

false: Job processing not triggered by interrupt (software controlled) or the underlying hardware does not support interrupt mode for flash operations.

dependency: Only available if supported by underlying flash hardware

upper boundary for read / write / erase and compare jobs.

57 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Description* Pre-processor switch to enable / disable the API to read out the modules

*Description* Compile switch to enable timeout supervision.

*Value Configuration Class Pre-compile time* X All Variants

SWS\_Fls\_00209).

*Value Configuration Class Pre-compile time* X All Variants

*Description* Job processing triggered by hardware interrupt.

*Value Configuration Class Pre-compile time* X All Variants

version information.

true: Version info API enabled. false: Version info API disabled.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* The total amount of flash memory in bytes (see also SWS\_Fls\_00208 and

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* FlsTotalSize *Parent Container* FlsGeneral

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fls\_00292 :**  *Name* FlsUseInterrupts *Parent Container* FlsGeneral

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* false

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fls\_00293 :**  *Name* FlsVersionInfoApi *Parent Container* FlsGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Fls\_00170 :** 

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Type* EcucBooleanParamDef

58 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Description* Address offset in RAM to which the write flash access code shall be

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FlsGeneral

*Multiplicity* 1

*No Included Containers* 

<span id="page-57-0"></span>**10.1.3 FlsConfigSet**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Description* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fls\_00174 :**  *Container Name* FlsConfigSet

*SWS Item* **ECUC\_Fls\_00270 :** 

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

loaded.

loaded.

*Name* FlsAcErase *Parent Container* FlsConfigSet

*Scope / Dependency* scope: local

*Name* FlsAcWrite *Parent Container* FlsConfigSet

*SWS Item* **ECUC\_Fls\_00305 :** 

*SWS Item* **ECUC\_Fls\_00320 :** 

*Type* EcucBooleanParamDef

*Name* FlsWriteVerificationEnabled

*Value Configuration Class Pre-compile time* X All Variants

*Description* Compile switch to enable write verification.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

Implementation Type: Fls\_ConfigType.

*Description* Address offset in RAM to which the erase flash access code shall be

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Link time* -- *Post-build time* --

true: written data is compared directly after write. false: written date is not compared directly after write.

Container for runtime configuration parameters of the flash driver.

Used as function pointer to access the erase flash access code.

*Post-build time* X VARIANT-POST-BUILD

(fast read access / SPI burst access).

Used as function pointer to access the write flash access code.

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

MEMIF\_MODE\_SLOW The driver is working in slow mode.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

has to be done in software (e.g. erase / write timings)

dependency: Only relevant if deadline monitoring for internal functionality

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Cycle time of calls of the flash driver's main function (in seconds).

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This parameter is the default FLS device mode after initialization. Implementation Type: MemIf\_ModeType.

*Link time* --

*Range* MEMIF\_MODE\_FAST The driver is working in fast mode

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope /* 

*Configuration* 

*Dependency* 

*Value* 

*Class* 

*Scope / Dependency* scope: local

*Name* FlsCallCycle *Parent Container* FlsConfigSet

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fls\_00318 :**  *Name* FlsDefaultMode *Parent Container* FlsConfigSet

*Type* EcucEnumerationParamDef

<span id="page-58-0"></span>scope: local

*SWS Item* **ECUC\_Fls\_00307 :**  *Name* FlsJobEndNotification

*Type* EcucFunctionNameDef

*Parent Container* FlsConfigSet

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* --

*Default value* MEMIF\_MODE\_SLOW

*SWS Item* **ECUC\_Fls\_00306 :** 

*Type* EcucFloatParamDef

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

59 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Description* Mapped to the job end notification routine provided by some upper layer

module, typically the Fee module.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

dependency: The minimum number might depend on the underlying flash device or communication driver, e.g. if the access to an external flash device is done via SPI and the minimum transfer size on SPI is four bytes.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Mapped to the job error notification routine provided by some upper layer

module, typically the Fee module.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* The maximum number of bytes to read or compare in one cycle of the

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

flash driver's job processing function in fast mode.

60 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Description* The maximum number of bytes to read or compare in one cycle of the

*regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* FlsConfigSet

*Scope / Dependency* scope: local

*Parent Container* FlsConfigSet

*Scope / Dependency* scope: local

*Parent Container* FlsConfigSet

*SWS Item* **ECUC\_Fls\_00276 :**  *Name* FlsMaxReadNormalMode

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*SWS Item* **ECUC\_Fls\_00275 :**  *Name* FlsMaxReadFastMode

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*SWS Item* **ECUC\_Fls\_00274 :**  *Name* FlsJobErrorNotification

*Type* EcucFunctionNameDef

*Class* 

*Class* 

flash driver's job processing function in normal mode.

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

<span id="page-60-0"></span>page and therefore depends on the underlying flash device.

*Post-build time* X VARIANT-POST-BUILD

dependency: This value has to correspond to the settings in

page and therefore depends on the underlying flash device.

FLS\_PAGE\_LIST. The minimum number is defined by the size of one flash

*Description* The maximum number of bytes to write in one cycle of the flash driver's job

processing function in normal mode.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

dependency: FLS182: This value has to correspond to the settings in FLS\_PAGE\_LIST. The minimum number is defined by the size of one flash

*Description* The maximum number of bytes to write in one cycle of the flash driver's job

processing function in fast mode.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

<span id="page-60-1"></span>dependency: The minimum number might depend on the underlying flash device or communication driver, e.g. if the access to an external flash device is done via SPI and the minimum transfer size on SPI is four bytes.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* FlsConfigSet

*Scope / Dependency* scope: local

*Parent Container* FlsConfigSet

*Scope / Dependency* scope: local

*Name* FlsProtection *Parent Container* FlsConfigSet

*Multiplicity* 1

*SWS Item* **ECUC\_Fls\_00279 :** 

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*SWS Item* **ECUC\_Fls\_00278 :**  *Name* FlsMaxWriteNormalMode

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*SWS Item* **ECUC\_Fls\_00277 :**  *Name* FlsMaxWriteFastMode

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

61 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Description* Erase/write protection settings. Only relevant if supported by hardware.

62 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Range* 0 .. 4294967295

*Scope / Dependency* scope: local

FlsExternalDriver 0..1

the file Fls.h. ⌋ (SRS\_BSW\_00438)

*SWS Item* **ECUC\_Fls\_00316 :**  *Container Name* FlsExternalDriver

*SWS Item* **ECUC\_Fls\_00317 :**  *Name* FlsSpiReference *Parent Container* FlsExternalDriver

<span id="page-61-0"></span>**10.1.4 FlsExternalDriver**

*Configuration Parameters* 

*Multiplicity* 1..\*

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

*Description* 

*Class* 

*Container Name Multiplicity Scope / Dependency* 

to Fls\_ConfigType if necessary. ⌋ (SRS\_BSW\_00438)

FlsSectorList 1 List of flashable sectors and pages.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Post-build time* X VARIANT-POST-BUILD

This container is present for external Flash drivers only. Internal Flash drivers do not use the parameter listed in this container, hence its multiplicity is 0 for internal drivers.

dependency: Only relevant if supported by hardware.

**[SWS\_Fls\_00352]** ⌈The table above specifies the parameters that shall be located in an external data structure of type Fls\_ConfigType. ⌋ (SRS\_BSW\_00438,

**[SWS\_Fls\_00353]** ⌈The organization and location of the data structure

**[SWS\_Fls\_00354]** ⌈The type declaration for Fls\_ConfigType shall be located in

**[SWS\_Fls\_00355]** ⌈Hardware or implementation specific parameters can be added

multiplicity is 0 for internal drivers.

*Description* Reference to SPI sequence (required for external Flash drivers).

*Link time* -- *Post-build time* --

*Type* Symbolic name reference to [ SpiSequence ]

This container is present for external Flash drivers only. Internal Flash drivers do not use the parameter listed in this container, hence its

Fls\_ConfigType shall be up to the implementer. ⌋ (SRS\_BSW\_00438)

*Default value* -- *Post-Build Variant Value* true

*Included Containers* 

SRS\_BSW\_00388)

63 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

Implementation Type: Fls\_LengthType.

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fls\_00201 :**  *Container Name* FlsSectorList

*SWS Item* **ECUC\_Fls\_00202 :** 

*SWS Item* **ECUC\_Fls\_00280 :**  *Name* FlsNumberOfSectors

*Type* EcucIntegerParamDef

*Container Name* FlsSector

*Parent Container* FlsSector

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Name* FlsPageSize *Parent Container* FlsSector

*SWS Item* **ECUC\_Fls\_00281 :** 

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Description* Size of one page of this sector.

*Description* List of flashable sectors and pages.

*Container Name Multiplicity Scope / Dependency* 

*Description* Configuration description of a flashable sector

address of the first sector.

<span id="page-62-2"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

<span id="page-62-0"></span>*No Included Containers* 

**10.1.5 FlsSectorList**

*Configuration Parameters* 

*Included Containers* 

**10.1.6 FlsSector**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Link time* -- *Post-build time* --

<span id="page-62-1"></span>FlsSector 1..\* Configuration description of a flashable sector

*Description* Number of continuous sectors with identical values for FlsSectorSize and

FlsPageSize. The parameter FlsSectorStartAddress denotes the start

64 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

CommonPublishedInformation container.

since they are published information.

Additional published parameters not covered by

Note that these parameters do not have any configuration class setting,

*Link time* -- *Post-build time* --

Implementation Type: Fls\_LengthType.

*Link time* -- *Post-build time* --

Implementation Type: Fls\_AddressType.

*Link time* -- *Post-build time* --

dependency: The sector size has to be an integer multiple of the page

dependency: The sector size has to be an integer multiple of the page

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fls\_00282 :**  *Name* FlsSectorSize *Parent Container* FlsSector

*Description* Size of this sector.

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FlsSector

*Scope / Dependency* scope: local

<span id="page-63-0"></span>**10.2Published Information**

<span id="page-63-1"></span>**10.2.1 FlsPublishedInformation**

*SWS Item* **ECUC\_Fls\_00178 :**  *Container Name* FlsPublishedInformation

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

*Description* 

*SWS Item* **ECUC\_Fls\_00283 :**  *Name* FlsSectorStartaddress

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Description* Start address of this sector.

size.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

size.

65 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fls\_00294 :**  *Name* FlsAcLocationErase *Parent Container* FlsPublishedInformation

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Fls\_00295 :**  *Name* FlsAcLocationWrite *Parent Container* FlsPublishedInformation

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Fls\_00296 :**  *Name* FlsAcSizeErase

*Parent Container* FlsPublishedInformation

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Fls\_00297 :**  *Name* FlsAcSizeWrite

*Parent Container* FlsPublishedInformation

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Description* Position in RAM, to which the erase flash access code has to be loaded.

*Description* Position in RAM, to which the write flash access code has to be loaded.

*Description* Number of bytes in RAM needed for the erase flash access code.

*Description* Number of bytes in RAM needed for the write flash access code.

freely configured.

*Value Configuration Class Published Information* X All Variants

freely configured.

*Value Configuration Class Published Information* X All Variants

*Value Configuration Class Published Information* X All Variants

*Value Configuration Class Published Information* X All Variants

Only relevant if the erase flash access code is not position independent. If this information is not provided it is assumed that the erase flash access code is position independent and that therefore the RAM position can be

Only relevant if the write flash access code is not position independent. If this information is not provided it is assumed that the write flash access code is position independent and that therefore the RAM position can be

66 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

parameter list (similar to the sector list above).

*Description* Number of erase cycles specified for the flash device (usually given in the

If the number of specified erase cycles depends on the operating

environment (temperature, voltage, ...) during reprogramming of the flash device, the minimum number for which a data retention of at least 15 years over the temperature range from -40°C .. +125°C can be guaranteed

Note: If there are different numbers of specified erase cycles for different flash sectors of the device this parameter has to be extended to a

*Description* Unique identifier of the hardware device that is expected by this driver (the device for which this driver has been implemented).

Only relevant for external flash drivers.

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fls\_00299 :**  *Name* FlsErasedValue

*Parent Container* FlsPublishedInformation

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

<span id="page-65-0"></span>*SWS Item* **ECUC\_Fls\_00298 :**  *Name* FlsEraseTime

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Fls\_00300 :**  *Name* FlsExpectedHwId *Parent Container* FlsPublishedInformation

*Type* EcucStringParamDef

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fls\_00198 :**  *Name* FlsSpecifiedEraseCycles *Parent Container* FlsPublishedInformation

*Parent Container* FlsPublishedInformation

*Description* The contents of an erased flash memory cell.

*Value Configuration Class Published Information* X All Variants

*Description* Maximum time to erase one complete flash sector.

*Value Configuration Class Published Information* X All Variants

*Value Configuration Class Published Information* X All Variants

device data sheet).

shall be given.

67 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Name* FlsWriteTime

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

<span id="page-66-0"></span>*SWS Item* **ECUC\_Fls\_00301 :** 

*Type* EcucFloatParamDef

*Parent Container* FlsPublishedInformation

*Value Configuration Class Published Information* X All Variants

*Description* Maximum time to program one complete flash page.

*Value Configuration Class Published Information* X All Variants

68 of 68 Document ID 025: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

<span id="page-67-0"></span>**11 Not applicable requirements**

SRS\_SPAL\_12078, SRS\_Fls\_12149)

**[SWS\_Fls\_00366]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00344, SRS\_BSW\_00170, SRS\_BSW\_00398, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00342, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_BSW\_00300, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00314, SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00304, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00371, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00330, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_BSW\_00334, SRS\_SPAL\_12267, SRS\_SPAL\_12163, SRS\_SPAL\_12462, SRS\_SPAL\_12463, SRS\_SPAL\_12069, SRS\_SPAL\_12063, SRS\_SPAL\_12064, SRS\_SPAL\_12067,