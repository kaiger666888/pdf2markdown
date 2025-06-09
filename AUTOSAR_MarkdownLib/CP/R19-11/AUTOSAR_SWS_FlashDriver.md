Draft status of ECUC\_Fls\_00323

Changed Document Status from

MCALMulticoreDistribution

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

configuration parameters added

parameter FlsUseInterrupts clarified

Requirements linked to features and

 Requirements for NULL pointer check during Fls\_Init removed

removed

Final to published

Added support for

1 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Flash Driver

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 25

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

Timing requirement removed from

MEMIF\_UNINIT if module is not

Removed chapter(s) on change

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

module's main function Fls\_GetStatus returns

initialized

10 added

added

corrected

adapted

Editorial changes

documentation

SWS\_BSWGeneral

2 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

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

2008-02-01 3.0.2 AUTOSAR

NULL pointer check added to

NULL pointer check detailed (in

Restriction removed to allow re-

Small layout adaptations made

File include structure updated

 Compare Job results adapted API towards DEM corrected Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

 Document structure adapted to common Release 2.0 SWS

new functionality: Read, Compare

scalability: functionality can be

and SetMode functions

adapted to new MemHwA

configured (on/off)

architecture

Initial release

Type usage corrected

initialization of module Tables in chapters 8 and 10 generated from UML model Document meta information

Fls\_Compare

general)

extended

Template

3 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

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

4 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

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

7 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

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

8 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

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

9 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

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

10 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

 The flash driver only erases or programs complete flash sectors respectively flash pages, i.e. it does not offer any kind of re-write strategy since it does not

The flash driver does not provide mechanisms for providing data integrity (e.g.

<span id="page-9-0"></span>**4 Constraints and assumptions**

use any internal buffers.

<span id="page-9-2"></span>**4.2 Applicability to car domains**

checksums, redundant storage, etc.).

<span id="page-9-1"></span>**4.1 Limitations**

No restrictions.

11 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

<span id="page-10-0"></span>**5 Dependencies to other modules**

<span id="page-10-2"></span>**5.2 Communication or I/O drivers**

If the hardware of the internal flash memory depends on the system clock, changes to the system clock (e.g. PLL on PLL off) may also affect the clock settings of the

If the flash memory is located in an external device, the access to this device shall be

enacted via the corresponding communication respectively I/O driver.

<span id="page-10-1"></span>**5.1 System clock**

flash memory hardware.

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

SWS\_Fls\_00366

SWS\_Fls\_00014, SWS\_Fls\_00086,

SWS\_Fls\_00191, SWS\_Fls\_00249

12 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

<span id="page-11-0"></span>**6 Requirements traceability**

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

SRS\_BSW\_00160 Configuration files of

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

AUTOSAR Basic SW module shall be readable

supported platforms.

initialization function

for human beings

horizontal interfaces

13 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

SRS\_BSW\_00161 The AUTOSAR Basic

SRS\_BSW\_00162 The AUTOSAR Basic

SRS\_BSW\_00164 The Implementation of

SRS\_BSW\_00167 All AUTOSAR Basic

SRS\_BSW\_00168 SW components shall be

SRS\_BSW\_00170 The AUTOSAR SW

SRS\_BSW\_00171 Optional functionality of a

SRS\_BSW\_00172 The scheduling strategy

SRS\_BSW\_00300 All AUTOSAR Basic

SRS\_BSW\_00302 All AUTOSAR Basic

SRS\_BSW\_00304 All AUTOSAR Basic

data types

SRS\_BSW\_00306 AUTOSAR Basic Software SWS\_Fls\_00366

demands

pre-compile-time

modules

Software shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

Software shall provide a hardware abstraction layer

interrupt service routines shall be done by the Operating System, complex drivers or

Software Modules shall provide configuration rules and constraints to enable

tested by a function defined in a common API

Components shall provide information about their dependency from faults, signal qualities, driver

Basic-SW component that is not required in the ECU shall be configurable at

that is built inside the Basic Software Modules shall be compatible with the strategy used in the system

Software Modules shall be identified by an

Software Modules shall only export information needed by other modules

Software Modules shall use the following data types instead of native C

unambiguous name

plausibility checks

in the Basis-SW

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00187

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00193, SWS\_Fls\_00232

SWS\_Fls\_00205, SWS\_Fls\_00206

SWS\_Fls\_00183, SWS\_Fls\_00184, SWS\_Fls\_00185, SWS\_Fls\_00186,

14 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

Modules shall be compiler and platform independent

Modules shall not define global data in their header

Software Modules shall indicate all global data with read-only purposes by explicitly assigning the

shall separate the interrupt frame definition from the

AUTOSAR Basic Software Modules shall be enumerated according

Software Modules shall check passed API parameters for validity

service routines and functions that are running in interrupt context shall be

Software Modules shall avoid the duplication of

macros instead of functions where source code is used and runtime is critical

shall strictly separate error and status information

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

SWS\_Fls\_00193

SWS\_Fls\_00319

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00015, SWS\_Fls\_00020, SWS\_Fls\_00021, SWS\_Fls\_00026, SWS\_Fls\_00027, SWS\_Fls\_00097, SWS\_Fls\_00098, SWS\_Fls\_00157, SWS\_Fls\_00158, SWS\_Fls\_00205,

SWS\_Fls\_00310, SWS\_Fls\_00312, SWS\_Fls\_00313, SWS\_Fls\_00314, SWS\_Fls\_00315, SWS\_Fls\_00316, SWS\_Fls\_00317, SWS\_Fls\_00318,

SWS\_Fls\_00310, SWS\_Fls\_00312, SWS\_Fls\_00313, SWS\_Fls\_00314, SWS\_Fls\_00315, SWS\_Fls\_00316, SWS\_Fls\_00317, SWS\_Fls\_00318,

SWS\_Fls\_00206, SWS\_Fls\_00363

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

code

SRS\_BSW\_00330 It shall be allowed to use

SRS\_BSW\_00331 All Basic Software Modules

kept short

convention

convention

SWS\_Fls\_00310, SWS\_Fls\_00312, SWS\_Fls\_00313, SWS\_Fls\_00314, SWS\_Fls\_00315, SWS\_Fls\_00316, SWS\_Fls\_00317, SWS\_Fls\_00318,

SWS\_Fls\_00104, SWS\_Fls\_00105, SWS\_Fls\_00106, SWS\_Fls\_00154,

SWS\_Fls\_00260, SWS\_Fls\_00366

SWS\_Fls\_00319

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00319

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SRS\_BSW\_00333 For each callback function

SRS\_BSW\_00334 All Basic Software Modules

SRS\_BSW\_00336 Basic SW module shall be

SRS\_BSW\_00337 Classification of

SRS\_BSW\_00339 Reporting of production

SRS\_BSW\_00341 Module documentation

SRS\_BSW\_00342 It shall be possible to

SRS\_BSW\_00344 BSW Modules shall

SRS\_BSW\_00347 A Naming seperation of

SRS\_BSW\_00348 All AUTOSAR standard

SRS\_BSW\_00353 All integer type definitions

SRS\_BSW\_00359 All AUTOSAR Basic

SRS\_BSW\_00360 AUTOSAR Basic Software

possible

parameters

SRS\_BSW\_00361 All mappings of not SWS\_Fls\_00366

informations

even mixed

configuration

context or not

able to shutdown

development errors

relevant error status

shall contains all needed

create an AUTOSAR ECU out of modules provided as source code and modules provided as object code,

support link-time

different instances of BSW drivers shall be in place

types and constants shall be placed and organized in a standard type header file

of target and compiler specific scope shall be placed and organized in a

Software Modules callback functions shall avoid return types other than void if

Modules callback functions are allowed to have

single type header

it shall be specified if it is called from interrupt

shall provide an XML file that contains the meta data

15 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

16 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

standardized keywords of compiler specific scope shall be placed and organized in a compiler specific type and keyword

pointers as API parameter is forbidden for all AUTOSAR Basic Software

shall report wake-up

group configuration parameters that are defined for the same object

is achieved on object code basis in the stage after compiling and before

instances of configuration parameters shall be

support post-build

support multiple

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

provide a function to read out the version information SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00352

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00014

SWS\_Fls\_00014

SWS\_Fls\_00383

SWS\_Fls\_00259

SWS\_Fls\_00004, SWS\_Fls\_00104, SWS\_Fls\_00105, SWS\_Fls\_00106, SWS\_Fls\_00154, SWS\_Fls\_00310, SWS\_Fls\_00312, SWS\_Fls\_00313, SWS\_Fls\_00314, SWS\_Fls\_00315, SWS\_Fls\_00316, SWS\_Fls\_00317,

SWS\_Fls\_00248, SWS\_Fls\_00368,

SWS\_Fls\_00065, SWS\_Fls\_00066, SWS\_Fls\_00099, SWS\_Fls\_00240, SWS\_Fls\_00268, SWS\_Fls\_00356, SWS\_Fls\_00358, SWS\_Fls\_00382,

SWS\_Fls\_00318, SWS\_Fls\_00319

SWS\_Fls\_00369, SWS\_Fls\_00370

header

Modules

reasons

boolean type

notifications

SRS\_BSW\_00371 The passing of function

SRS\_BSW\_00375 Basic Software Modules

SRS\_BSW\_00378 AUTOSAR shall provide a

SRS\_BSW\_00385 List possible error

SRS\_BSW\_00388 Containers shall be used to

SRS\_BSW\_00392 Parameters shall have a type

SRS\_BSW\_00398 The link-time configuration

linking

available

configuration

configuration sets

SRS\_BSW\_00401 Documentation of multiple

SRS\_BSW\_00404 BSW Modules shall

SRS\_BSW\_00405 BSW Modules shall

SRS\_BSW\_00406 A static status variable

SRS\_BSW\_00407 Each BSW module shall

17 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

of a dedicated module

provided exclusively for one module shall be separated into a dedicated

to be initialized shall be

of the SW-C shall report error events only after the DEM is fully operational.

status information is done

AUTOSAR interfaces shall be describable with the means of the SW-C

processing functions shall not be allowed to enter a

data consistency of data which is shared between

defined and documented in the BSW module

if its main processing function(s) has to be executed in a specific order

separate main processing functions for read/receive and write/transmit data

are only allowed to be called from task bodies provided by the BSW

defined in a structure

description template

SRS\_BSW\_00429 Access to OS is restricted SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00269

SWS\_Fls\_00366

SWS\_Fls\_00355

SWS\_Fls\_00352, SWS\_Fls\_00353,

implementation

header file

configurable

within the DEM

SRS\_BSW\_00415 Interfaces which are

SRS\_BSW\_00416 The sequence of modules

SRS\_BSW\_00417 Software which is not part

SRS\_BSW\_00422 Pre-de-bouncing of error

SRS\_BSW\_00423 BSW modules with

SRS\_BSW\_00424 BSW module main

SRS\_BSW\_00426 BSW Modules shall ensure

SRS\_BSW\_00427 ISR functions shall be

SRS\_BSW\_00428 A BSW module shall state

SRS\_BSW\_00432 Modules should have

path

Scheduler

SRS\_BSW\_00433 Main processing functions

SRS\_BSW\_00438 Configuration data shall be

Template

wait state

BSW modules

or sequence

SWS\_Fls\_00104, SWS\_Fls\_00105,

SWS\_Fls\_00048, SWS\_Fls\_00208, SWS\_Fls\_00209, SWS\_Fls\_00216,

SWS\_Fls\_00001, SWS\_Fls\_00035, SWS\_Fls\_00097, SWS\_Fls\_00098, SWS\_Fls\_00236, SWS\_Fls\_00238, SWS\_Fls\_00239, SWS\_Fls\_00254, SWS\_Fls\_00256, SWS\_Fls\_00337, SWS\_Fls\_00338, SWS\_Fls\_00339,

SWS\_Fls\_00001, SWS\_Fls\_00026, SWS\_Fls\_00027, SWS\_Fls\_00035, SWS\_Fls\_00146, SWS\_Fls\_00223, SWS\_Fls\_00225, SWS\_Fls\_00226, SWS\_Fls\_00251, SWS\_Fls\_00254, SWS\_Fls\_00331, SWS\_Fls\_00332, SWS\_Fls\_00333, SWS\_Fls\_00334,

SWS\_Fls\_00001, SWS\_Fls\_00020, SWS\_Fls\_00021, SWS\_Fls\_00035, SWS\_Fls\_00145, SWS\_Fls\_00218, SWS\_Fls\_00220, SWS\_Fls\_00221, SWS\_Fls\_00250, SWS\_Fls\_00254, SWS\_Fls\_00327, SWS\_Fls\_00328,

SWS\_Fls\_00033, SWS\_Fls\_00035, SWS\_Fls\_00183, SWS\_Fls\_00229, SWS\_Fls\_00230, SWS\_Fls\_00252, SWS\_Fls\_00254, SWS\_Fls\_00335,

SWS\_Fls\_00034, SWS\_Fls\_00184,

SWS\_Fls\_00002, SWS\_Fls\_00003, SWS\_Fls\_00023, SWS\_Fls\_00030, SWS\_Fls\_00033, SWS\_Fls\_00036, SWS\_Fls\_00100, SWS\_Fls\_00268,

SWS\_Fls\_00329, SWS\_Fls\_00330

SWS\_Fls\_00056, SWS\_Fls\_00200

SWS\_Fls\_00323, SWS\_Fls\_00324

SWS\_Fls\_00106, SWS\_Fls\_00154

SWS\_Fls\_00260

SWS\_Fls\_00389

SWS\_Fls\_00144

SWS\_Fls\_00217

SWS\_Fls\_00340

SWS\_Fls\_00385

SWS\_Fls\_00336

SWS\_Fls\_00253

18 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

SRS\_Fls\_12144 The flash driver shall SWS\_Fls\_00037, SWS\_Fls\_00038,

SRS\_BSW\_00466 Classification of extended

SRS\_BSW\_00469 Fault detection and healing

SRS\_BSW\_00483 BSW Modules shall handle

SRS\_Fls\_12107 The external flash driver

SRS\_Fls\_12132 Flash driver shall be

SRS\_Fls\_12134 The flash driver shall

SRS\_Fls\_12135 The flash driver shall

SRS\_Fls\_12136 The flash driver shall

SRS\_Fls\_12137 The flash driver shall

SRS\_Fls\_12138 The flash driver shall

SRS\_Fls\_12141 The flash driver shall verify

SRS\_Fls\_12143 The flash driver shall

time

flash ID

read function

write function

erase function

cancel function

status function

written data

production errors

of production errors and extended production errors

buffer alignments internally

shall check if the configured flash type matches with the hardware

provide an asynchronous

provide an asynchronous

provide an asynchronous

provide a synchronous

provide a synchronous

handle only one job at one

statically configurable

SWS\_Fls\_00039, SWS\_Fls\_00196, SWS\_Fls\_00220, SWS\_Fls\_00225, SWS\_Fls\_00235, SWS\_Fls\_00238, SWS\_Fls\_00243, SWS\_Fls\_00255, SWS\_Fls\_00272, SWS\_Fls\_00345, SWS\_Fls\_00346, SWS\_Fls\_00374, SWS\_Fls\_00375, SWS\_Fls\_00376, SWS\_Fls\_00377, SWS\_Fls\_00378,

SWS\_Fls\_00020, SWS\_Fls\_00021, SWS\_Fls\_00026, SWS\_Fls\_00027, SWS\_Fls\_00097, SWS\_Fls\_00098, SWS\_Fls\_00380, SWS\_Fls\_00381,

SWS\_Fls\_00137, SWS\_Fls\_00140,

SWS\_Fls\_00211, SWS\_Fls\_00212,

SWS\_Fls\_00141, SWS\_Fls\_00214

SWS\_Fls\_00213, SWS\_Fls\_00215

SWS\_Fls\_00379

SWS\_Fls\_00040

SWS\_Fls\_00088

SWS\_Fls\_00088

SWS\_Fls\_00366

SWS\_Fls\_00055

SWS\_Fls\_00385

SWS\_Fls\_00022

SWS\_Fls\_00040

SWS\_Fls\_00143

19 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

provide a function that has to be called for job

function of the flash driver shall process only as much data as the flash hardware

shall apply for an external and internal flash driver

shall have a semantically identical API as an internal

external flash driver shall be independent from the underlying microcontroller

driver shall verify if the addressed memory area

functions of the Flash driver shall check the passed address

job, the flash driver shall verify that the addressed block has been erased

the read access blocking times to the configured

the code that accesses the flash hardware to RAM whenever an erase or write

execute the code that accesses the flash

remove the code that

hardware from RAM

has been erased

parameters

completely

job is started

processing

can handle

flash driver

SRS\_Fls\_12145 The job processing

SRS\_Fls\_12147 The same requirements

SRS\_Fls\_12148 The external flash driver

SRS\_Fls\_12149 The source code of the

SRS\_Fls\_12158 Before writing, the flash

SRS\_Fls\_12159 The write and erase

SRS\_Fls\_12160 After execution of an erase

SRS\_Fls\_12184 The flash driver shall limit

time

SRS\_Fls\_12193 The flash driver shall load

SRS\_Fls\_12194 The flash driver shall

SRS\_Fls\_13300 The flash driver shall

SWS\_Fls\_00001, SWS\_Fls\_00150, SWS\_Fls\_00151, SWS\_Fls\_00152, SWS\_Fls\_00153, SWS\_Fls\_00186, SWS\_Fls\_00241, SWS\_Fls\_00243, SWS\_Fls\_00244, SWS\_Fls\_00257, SWS\_Fls\_00341, SWS\_Fls\_00342,

SWS\_Fls\_00155, SWS\_Fls\_00156,

SWS\_Fls\_00209, SWS\_Fls\_00216,

SWS\_Fls\_00343, SWS\_Fls\_00344

SWS\_Fls\_00187, SWS\_Fls\_00258

SWS\_Fls\_00040

SWS\_Fls\_00040

SWS\_Fls\_00217

SWS\_Fls\_00014

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

20 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

accesses the flash hardware from RAM after the current job has been

provide an asynchronous

provide a synchronous

of the job processing function of the flash driver shall limit the block size to the default block size

the job processing function of the flash driver shall limit the block size to the

shall provide upper layers with a virtual 32bit address

implement an interface for

only support raw value

raise an error if the change of the operation mode leads to degradation of

their wake-up conditions depending on the selected

wake up from a wake-up interrupt shall report the

in a way that is most efficient in terms of memory and runtime

running operations

operation mode

wake-up reason

SRS\_SPAL\_12163 All driver modules shall SWS\_Fls\_00366

maximum block size

finished or canceled

compare function

selection function

SRS\_Fls\_13301 The flash driver shall

SRS\_Fls\_13302 The flash driver shall

SRS\_Fls\_13303 In normal mode, one cycle

SRS\_Fls\_13304 In fast mode, one cycle of

SRS\_MemHwAb\_14005 The FEE and EA modules

SRS\_SPAL\_12057 All driver modules shall

SRS\_SPAL\_12063 All driver modules shall

SRS\_SPAL\_12064 All driver modules shall

SRS\_SPAL\_12067 All driver modules shall set

SRS\_SPAL\_12069 All drivers of the SPAL that

SRS\_SPAL\_12078 The drivers shall be coded

resources

mode

space

initialization

21 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

implement an interface for

initialized by MCAL drivers and/or the MCU driver

settings shall be published

settings shall be combined

SWS\_Fls\_00366

SWS\_Fls\_00366

SWS\_Fls\_00366

de-initialization

and forwarded

SRS\_SPAL\_12267 Wakeup sources shall be

SRS\_SPAL\_12462 The register initialization

SRS\_SPAL\_12463 The register initialization

22 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00001]** ⌈The FLS module shall offer asynchronous services for operations on flash memory (read/erase/write). ⌋ (SRS\_Fls\_12134, SRS\_Fls\_12135,

**[SWS\_Fls\_00002]** ⌈The FLS module shall not buffer data. The FLS module shall use application data buffers that are referenced by a pointer passed via the API. ⌋

**[SWS\_Fls\_00003]** ⌈The FLS module shall not ensure data consistency of the given

It is the responsibility of the FLS module's environment to ensure consistency of flash

**[SWS\_Fls\_00205]** ⌈The FLS module shall check static configuration parameters statically (at the latest during compile time) for correctness. ⌋ (SRS\_BSW\_00323,

**[SWS\_Fls\_00206]** ⌈The FLS module shall validate the version information in the FLS module header and source files for consistency (e.g. by comparing the version information in the module header and source files with a pre-processor macro). ⌋

**[SWS\_Fls\_00208]** ⌈The FLS module shall combine all available flash memory areas into one linear address space (denoted by the parameters FlsBaseAddress and

**[SWS\_Fls\_00209]** ⌈The FLS module shall map the address and length parameters for the read, write, erase and compare functions as "virtual" addresses to the physical addresses according to the physical structure of the flash memory areas. ⌋

As long as the restrictions regarding the alignment of those addresses are met, it is allowed that a read, write or erase job crosses the boundaries of a physical flash

<span id="page-21-0"></span>**7 Functional specification**

<span id="page-21-1"></span>**7.1 General design rules**

SRS\_Fls\_12136, SRS\_Fls\_13301)

application buffer. ⌋ (SRS\_Fls\_12143)

data during a flash read or write operation.

SRS\_BSW\_00167, SRS\_BSW\_00004)

FlsTotalSize). ⌋ (SRS\_Fls\_12132)

(SRS\_Fls\_12132, SRS\_MemHwAb\_14005)

memory area.

(SRS\_BSW\_00323, SRS\_BSW\_00167, SRS\_BSW\_00004)

(SRS\_Fls\_12143)

0x01 0x02 0x03 0x04

23 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Type or error Related error code Value [hex]*

Erase verification (blank check) failed FLS\_E\_VERIFY\_ERASE\_FAILED 0x07

**[SWS\_Fls\_00389]**⌈ The FLS module shall handle data buffer alignment internally. Instead of imposing any requirements on RAM buffers' alignments (as they are uint8\*), it shall handle passed pointers as being just byte-aligned. ⌋

**[SWS\_Fls\_00390]**⌈ If more than one instance of the flash driver is used in an ECU, the individual instances have to be given a unique instance ID. This instance ID shall be configured as the parameter FlsDriverIndex. If only one instance of the flash driver is used in an ECU, this instance shall have the parameter FlsDriverIndex configured

The FLS module shall be able to detect the following errors and exceptions

FLS\_E\_PARAM\_CONFIG FLS\_E\_PARAM\_ADDRESS FLS\_E\_PARAM\_LENGTH FLS\_E\_PARAM\_DATA

**[SWS\_Fls\_00310]** ⌈The following development error codes shall be reported when an API service is called with a wrong parameter: FLS\_E\_PARAM\_CONFIG, FLS\_E\_PARAM\_ADDRESS, FLS\_E\_PARAM\_LENGTH, FLS\_E\_PARAM\_DATA. ⌋

**[SWS\_Fls\_00312]** ⌈The development error code FLS\_E\_BUSY shall be reported when an API service is called while the module is still busy. ⌋ (SRS\_BSW\_00337,

FLS\_E\_UNINIT 0x05

FLS\_E\_BUSY 0x06

*Type or error Related error code Value [hex]*

API service called with NULL pointer FLS\_E\_PARAM\_POINTER 0x0a

(SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

(SRS\_BSW\_00483)

**7.2 Error handling**

<span id="page-22-1"></span>depending on its configuration:

**7.2.1 Development errors**

**[SWS\_Fls\_00004]** ⌈

parameter

initialization

busy

API service called with wrong

API service called without module

API service called while driver still

⌋ (SRS\_BSW\_00385)

<span id="page-22-2"></span>**7.2.2 Runtime Errors**

<span id="page-22-0"></span>as 0. ⌋()

24 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

Write verification (compare) failed FLS\_E\_VERIFY\_WRITE\_FAILED 0x08 Timeout exceeded FLS\_E\_TIMEOUT 0x09

failed. ⌋ (SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

failed. ⌋ (SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

*Type or error Related error code Value [hex]*

Flash erase failed (HW) FLS\_E\_ERASE\_FAILED 0x01 Flash write failed (HW) FLS\_E\_WRITE\_FAILED 0x02 Flash read failed (HW) FLS\_E\_READ\_FAILED 0x03 Flash compare failed (HW) FLS\_E\_COMPARE\_FAILED 0x04

erase or compare job (in hardware) failed. ⌋ (RS\_BRF\_01076)

<span id="page-23-0"></span>**7.2.3 Transient Faults**

Expected hardware ID not matched

SRS\_BSW\_00327, SRS\_BSW\_00331)

SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

(see [SWS\\_Fls\\_00144\)](#page-24-3)

**[SWS\_Fls\_00313]** ⌈The runtime error code FLS\_E\_VERIFY\_ERASE\_FAILED shall be reported when the erase verification function is enabled (by the compile switch FlsEraseVerificationEnabled) and the erase verification function (blankcheck)

**[SWS\_Fls\_00314]** ⌈The runtime error code FLS\_E\_VERIFY\_WRITE\_FAILED shall be reported when the write verification function is enabled (by the compile switch FlsWriteVerificationEnabled) and the write verification function (compare)

**[SWS\_Fls\_00361]** ⌈The runtime error code FLS\_E\_TIMEOUT shall be reported when the timeout supervision function is enabled (by the compile switch FlsTimeoutSupervisionEnabled) and the timeout supervision of a read, write,

**[SWS\_Fls\_00315]** ⌈The transient fault code FLS\_E\_ERASE\_FAILED shall be reported when the flash erase function failed (in hardware). ⌋ (SRS\_BSW\_00337,

**[SWS\_Fls\_00316]** ⌈The transient fault code FLS\_E\_WRITE\_FAILED shall be reported when the flash write function failed (in hardware). ⌋ (SRS\_BSW\_00337,

**[SWS\_Fls\_00317]** ⌈The transient fault code FLS\_E\_READ\_FAILED shall be reported when the flash read function failed (in hardware). ⌋ (SRS\_BSW\_00337, SRS\_BSW\_00385,

**[SWS\_Fls\_00318]** ⌈The transient fault code FLS\_E\_COMPARE\_FAILED shall be reported when the flash compare function failed (in hardware). ⌋ (SRS\_BSW\_00337,

FLS\_E\_UNEXPECTED\_FLASH\_ID 0x05

25 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00319]** ⌈The transient fault code FLS\_E\_UNEXPECTED\_FLASH\_ID shall be reported when the expected flash ID is not matched (see [SWS\\_Fls\\_00144\)](#page-24-3). ⌋

<span id="page-24-3"></span>**[SWS\_Fls\_00144]** ⌈During the initialization of the external flash driver, the FLS module shall check the hardware ID of the external flash device against the corresponding published parameter. If a hardware ID mismatch occurs, the FLS module shall report the error code FLS\_E\_UNEXPECTED\_FLASH\_ID to the Default Error Tracer (DET), set the FLS module status to FLS\_E\_UNINIT and shall not initialize

A complete list of required parameters is specified in the SPI Handler/Driver Software

Technical background information: Flash technology or flash memory segmentation may require that the routines that access the flash hardware (internal erase and write routines) are executed from RAM because reading the flash – for instruction fetch

**[SWS\_Fls\_00137]** ⌈The FLS module's implementer shall place the code of the flash

**[SWS\_Fls\_00215]** ⌈The FLS module's flash access routines shall only disable interrupts and wait for the completion of the erase / write command if necessary (that is if it has to be ensured that no other code is executed in the meantime). ⌋

**[SWS\_Fls\_00211]** ⌈The FLS module's implementer shall keep the execution time for

**[SWS\_Fls\_00140]** ⌈The FLS module's erase routine shall load the flash access code for erasing the flash memory to the location in RAM pointed to by the erase function pointer contained in the flash drivers configuration set if the FLS module is configured

<span id="page-24-2"></span>Specification (Chapter "Configuration Specification", marked as "SPI User").

**7.4 Loading, executing and removing the flash access code**

needed for code execution – is not allowed while programming the flash.

access routines into a separate C-module Fls\_ac.c. ⌋ (SRS\_Fls\_12193)

the flash access code as short as possible. ⌋ (SRS\_Fls\_12194)

to load the flash access code to RAM on job start. ⌋ (SRS\_Fls\_12193)

<span id="page-24-0"></span>(SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

**7.2.4 Extended Production Errors and Production Errors**

This module does not specify any production errors.

<span id="page-24-1"></span>**7.3 External flash driver**

itself. ⌋ (SRS\_Fls\_12107)

(SRS\_Fls\_12194)

26 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00141]** ⌈The FLS module's write routine shall load the flash access code for writing the flash memory to the location in RAM pointed to by the write function pointer contained in the flash drivers configuration set if the FLS module is configured

**[SWS\_Fls\_00212]** ⌈The FLS module's main processing routine shall execute the

**[SWS\_Fls\_00213]** ⌈The FLS module's main processing routine shall access the flash access code routines by means of the respective function pointer contained in the FLS module's configuration set (post-compile parameters) regardless whether the flash access code routines have been loaded to RAM or whether they can be

**[SWS\_Fls\_00143]** ⌈After an erase or write job has been finished or canceled, the FLS module's main processing routine shall unload (i.e. overwrite) the flash access code (internal erase / write routines) from RAM if they have been loaded to RAM by

**[SWS\_Fls\_00214]** ⌈The FLS module shall only load the access code to the RAM if

the access code cannot be executed out of flash ROM. ⌋ (SRS\_Fls\_12193)

to load the flash access code to RAM on job start. ⌋ (SRS\_Fls\_12193)

flash access code routines. ⌋ (SRS\_Fls\_12194)

the flash driver. ⌋ (SRS\_Fls\_13300)

executed directly from (flash) ROM. ⌋ (SRS\_Fls\_12194)

27 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Comment* Structure to hold the flash driver configuration set. The contents of the initialisation data structure are specific to the flash memory hardware.

*Description* A pointer to such a structure is provided to the flash driver initialization routine for

configuration of the driver and flash memory hardware.

<span id="page-26-0"></span>**8 API specification**

<span id="page-26-1"></span>**8.1 Imported types** 

*Module Header File Imported Type*

MemIf.h MemIf\_JobResultType

MemIf.h MemIf\_ModeType

MemIf.h MemIf\_StatusType

Std\_Types.h Std\_VersionInfoType

Std\_Types.h Std\_ReturnType

**[SWS\_Fls\_00248]**⌈

<span id="page-26-2"></span>⌋(SRS\_BSW\_00392)

<span id="page-26-3"></span>**8.2 Type definitions**

**8.2.1 Fls\_ConfigType**

*Name* Fls\_ConfigType

Hardware dependend structure

*Type* --

**[SWS\_Fls\_00368]**⌈

*Kind* Structure

*Elements*

*Available* 

*via* Fls.h

<span id="page-26-4"></span>⌋(SRS\_BSW\_00392)

**[SWS\_Fls\_00369]**⌈

**8.2.2 Fls\_AddressType**

*Name* Fls\_AddressType

MemIf

Std

28 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Range* 8 / 16 / 32 bits -- Size depends on target platform and flash device.

*Description* Used as address offset from the configured flash base address to access a certain

**[SWS\_Fls\_00216]** ⌈The type Fls\_AddressType shall have 0 as lower limit for each

**[SWS\_Fls\_00217]** ⌈The FLS module shall add a device specific base address to the address type Fls\_AddressType if necessary. ⌋ (SRS\_Fls\_12132,

flash device.

*Description* Specifies the number of bytes to read/write/erase/compare.

Shall be the same type as Fls\_AddressType because of arithmetic operations. Size depends on target platform and

*Kind* Type

*from* uint

*via* Fls.h

⌋(SRS\_BSW\_00392)

<span id="page-27-0"></span>SRS\_MemHwAb\_14005)

**8.2.3 Fls\_LengthType**

*Name* Fls\_LengthType

*Range* Same as Fls\_

AddressType --

**[SWS\_Fls\_00370]**⌈

*Kind* Type

*from* uint

*via* Fls.h

**8.3.1 Fls\_Init**

**[SWS\_Fls\_00249]**⌈

<span id="page-27-1"></span>⌋(SRS\_BSW\_00392)

<span id="page-27-2"></span>**8.3 Function definitions**

*Derived* 

*Available* 

flash memory area.

flash device. ⌋ (SRS\_Fls\_12132, SRS\_MemHwAb\_14005)

*Derived* 

*Available* 

29 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00324]** ⌈The function Fls\_Init shall set the flash job result to MEMIF\_JOB\_OK after having finished the FLS module initialization. ⌋ (SRS\_Fls\_12143)

*Service Name* Fls\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Fls.h

SRS\_BSW\_00101, SRS\_SPAL\_12057)

system module. ⌋ (SRS\_BSW\_00101)

⌋(SRS\_BSW\_00101)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

void Fls\_Init (

*Parameters (in)* ConfigPtr Pointer to flash driver configuration set.

**[SWS\_Fls\_00014]** ⌈The function Fls\_Init shall initialize the FLS module (software) and all flash memory relevant registers (hardware) with parameters provided in the given configuration set. ⌋ (SRS\_BSW\_00404, SRS\_BSW\_00405,

**[SWS\_Fls\_00191]** ⌈The function Fls\_Init shall store the pointer to the given configuration set in a variable in order to allow the FLS module access to the

**[SWS\_Fls\_00086]** ⌈The function Fls\_Init shall initialize all FLS module global variables and those controller registers that are needed for controlling the flash device and that do not influence or depend on other (hardware) modules. Registers that can influence or depend on other modules shall be initialized by a common

**[SWS\_Fls\_00015]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Init shall check the (hardware specific) contents of the given configuration set for being within the allowed range. If this is not the case, it shall

**[SWS\_Fls\_00323]** ⌈The function Fls\_Init shall set the FLS module state to MEMIF\_IDLE after having finished the FLS module initialization. ⌋ (SRS\_Fls\_12143)

raise the development error FLS\_E\_PARAM\_CONFIG. ⌋ (SRS\_BSW\_00323)

)

*Description* Initializes the Flash Driver.

configuration set contents during runtime. ⌋ (SRS\_BSW\_00101)

const Fls\_ConfigType\* ConfigPtr

*Syntax*

30 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00218]** ⌈The job of the function Fls\_Erase shall erase one or more

**[SWS\_Fls\_00268]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Init shall check that the FLS module is currently not busy (FLS module state is not MEMIF\_BUSY). If this check fails, the function Fls\_Init shall

**[SWS\_Fls\_00048]** ⌈If supported by hardware, the function Fls\_Init shall set the flash memory erase/write protection as provided in the configuration set. ⌋

Target address in flash memory. This address offset will be added to

E\_OK: erase command has been accepted

the flash memory base address. Min.: 0 Max.: FLS\_SIZE - 1

Length Number of bytes to erase Min.: 1 Max.: FLS\_SIZE - TargetAddress

E\_NOT\_OK: erase command has not been accepted

raise the development error FLS\_E\_BUSY. ⌋ (SRS\_Fls\_12143, SRS\_BSW\_00406)

Std\_ReturnType Fls\_Erase (

Fls\_LengthType Length

Fls\_AddressType TargetAddress,

(SRS\_Fls\_12132)

<span id="page-29-0"></span>**8.3.2 Fls\_Erase**

**[SWS\_Fls\_00250]**⌈

*Syntax*

*Service ID [hex]* 0x01

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* Fls.h

⌋(SRS\_Fls\_12136)

*Return value* Std\_Return-

Type

*Description* Erases flash sector(s).

complete flash sectors. ⌋ (SRS\_Fls\_12136)

*(in)*

*Service Name* Fls\_Erase

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

Target Address

31 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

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

32 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00223]** ⌈The job of the function Fls\_Write shall write one or more

**[SWS\_Fls\_00331]** ⌈The function Fls\_Write shall copy the given parameters to Fls

check fails, the function Fls\_Erase shall reject the erase request, raise the

**[SWS\_Fls\_00145]** ⌈If possible, e.g. with interrupt controlled implementations, the FLS module shall start the first round of the erase job directly within the function

> Target address in flash memory. This address offset will be added to the flash memory base address. Min.: 0 Max.: FLS\_SIZE - 1

> E\_OK: write command has been accepted

Length Number of bytes to write Min.: 1 Max.: FLS\_SIZE - TargetAddress

E\_NOT\_OK: write command has not been accepted

development error FLS\_E\_BUSY and return with E\_NOT\_OK. ⌋ (SRS\_Fls\_12143)

<span id="page-31-0"></span>Fls\_Erase to reduce overall runtime. ⌋ (SRS\_Fls\_12136)

Std\_ReturnType Fls\_Write (

Fls\_LengthType Length

Fls\_AddressType TargetAddress, const uint8\* SourceAddressPtr,

AddressPtr Pointer to source data buffer

**8.3.3 Fls\_Write**

**[SWS\_Fls\_00251]**⌈

*Syntax*

*Service ID [hex]* 0x02

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* Fls.h

⌋(SRS\_Fls\_12135)

*Return value* Std\_Return-

Type

*Description* Writes one or more complete flash pages.

complete flash pages to the flash device. ⌋ (SRS\_Fls\_12135)

module internal variables and initiate a write job. ⌋ (SRS\_Fls\_12135)

*(in)*

*Service Name* Fls\_Write

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

Target Address

Source

33 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00157]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Write shall check the given data buffer pointer for not being a null

**[SWS\_Fls\_00332]** ⌈After initiating the write job, the function Fls\_Write shall set

**[SWS\_Fls\_00333]** ⌈After initiating the write job, the function Fls\_Write shall set

**[SWS\_Fls\_00334]** ⌈After initiating the write job, the function Fls\_Write shall return

**[SWS\_Fls\_00225]** ⌈The FLS module shall execute the write job of the function Fls\_Write asynchronously within the FLS module's main function. ⌋ (SRS\_Fls\_12135,

**[SWS\_Fls\_00226]** ⌈The job of the function Fls\_Write shall program a flash memory block with data provided via SourceAddressPtr starting from

**[SWS\_Fls\_00026]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Write shall check that the write start address (FlsBaseAddress + TargetAddress) is aligned to a flash page boundary and that it lies within the specified lower and upper flash address boundaries. If this check fails, the function Fls\_Write shall reject the write request, raise the development error FLS\_E\_PARAM\_ADDRESS and return with E\_NOT\_OK. ⌋ (SRS\_BSW\_00323,

**[SWS\_Fls\_00027]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Write shall check that the write length is greater than 0, that the write end address (write start address + length) is aligned to a flash page boundary and that it lies within the specified upper flash address boundary. If this check fails, the function Fls\_Write shall reject the write request, raise the development error FLS\_E\_PARAM\_LENGTH and return with E\_NOT\_OK. ⌋ (SRS\_BSW\_00323,

**[SWS\_Fls\_00066]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Write shall check that the FLS module has been initialized. If this check fails, the function Fls\_Write shall reject the write request, raise the development error FLS\_E\_UNINIT and return with E\_NOT\_OK. ⌋ (SRS\_BSW\_00406)

**[SWS\_Fls\_00030]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Write shall check that the FLS module is currently not busy. If this check fails, the function Fls\_Write shall reject the write request, raise the

development error FLS\_E\_BUSY and return with E\_NOT\_OK. ⌋ (SRS\_Fls\_12143)

FlsBaseAddress + TargetAddress of size Length. ⌋ (SRS\_Fls\_12135)

the FLS module status to MEMIF\_BUSY. ⌋ (SRS\_Fls\_12135)

the job result to MEMIF\_JOB\_PENDING. ⌋ (SRS\_Fls\_12135)

with E\_OK. ⌋ (SRS\_Fls\_12135)

SRS\_Fls\_12135, SRS\_Fls\_12159)

SRS\_Fls\_12135, SRS\_Fls\_12159)

SRS\_Fls\_12144)

34 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

ongoing in the hardware device (hence it's asynchronous w.r.t. the hardware).

**[SWS\_Fls\_00229]** ⌈The function Fls\_Cancel shall cancel an ongoing flash read,

**[SWS\_Fls\_00230]** ⌈The function Fls\_Cancel shall abort a running job synchronously so that directly after returning from this function a new job can be

Note: The function Fls\_Cancel is synchronous in its behaviour but at the same time asynchronous w.r.t. the underlying hardware: The job of the Fls\_Cancel function (i.e. make the module ready for a new job request) is finished when it returns to the caller (hence it's synchronous) but on the other hand e.g. an erase job might still be

pointer. If the data buffer pointer is a null pointer, the function Fls\_Write shall reject the write request, raise the development error FLS\_E\_PARAM\_DATA and return with

**[SWS\_Fls\_00146]** ⌈If possible, e.g. with interrupt controlled implementations, the FLS module shall start the first round of the write job directly within the function

void Fls\_Cancel (

void

)

<span id="page-33-0"></span>Fls\_Write to reduce overall runtime. ⌋ (SRS\_Fls\_12135)

*Service Name* Fls\_Cancel

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Description* Cancels an ongoing job.

*Service ID [hex]* 0x03

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Fls.h

write, erase or compare job. ⌋ (SRS\_Fls\_12137)

E\_NOT\_OK. ⌋ (SRS\_BSW\_00323)

**8.3.4 Fls\_Cancel**

**[SWS\_Fls\_00252]**⌈

⌋(SRS\_Fls\_12137)

started. ⌋ (SRS\_Fls\_12137)

*Syntax*

35 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00335]** ⌈The function Fls\_Cancel shall reset the FLS module's internal

**[SWS\_Fls\_00336]** ⌈The function Fls\_Cancel shall set the FLS module state to

**[SWS\_Fls\_00033]** ⌈The function Fls\_Cancel shall set the job result to MEMIF\_JOB\_CANCELED if the job result currently has the value MEMIF\_JOB\_PENDING. Otherwise the function Fls\_Cancel shall leave the job

**[SWS\_Fls\_00147]** ⌈If configured, the function Fls\_Cancel shall call the error notification function to inform the caller about the cancellation of a job. ⌋

*Note: The content of the affected flash memory cells will be undefined when* 

**[SWS\_Fls\_00183]** ⌈The function Fls\_Cancel shall be pre-compile time configurable On/Off by the configuration parameter FlsCancelApi. ⌋

**[SWS\_Fls\_00356]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Cancel shall check that the FLS module has been initialized. If this check fails, the function Fls\_Cancel shall raise the development error

MemIf\_StatusType Fls\_GetStatus (

job processing variables (like address, length and data pointer). ⌋ (SRS\_Fls\_12137)

MEMIF\_IDLE. ⌋ (SRS\_Fls\_12137)

(RS\_BRF\_01064)

<span id="page-34-0"></span>**8.3.5 Fls\_GetStatus**

**[SWS\_Fls\_00253]**⌈

*Syntax*

result unchanged. ⌋ (SRS\_Fls\_12137, SRS\_Fls\_12143)

*canceling an ongoing job with the function Fls\_Cancel.*

(SRS\_BSW\_00171, SRS\_Fls\_12137)

FLS\_E\_UNINIT and return. ⌋ (SRS\_BSW\_00406)

*Service Name* Fls\_GetStatus

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service ID [hex]* 0x04

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

void

)

36 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00035]** ⌈The function Fls\_GetJobResult shall return the result of the last job synchronously⌋ (SRS\_Fls\_12134, SRS\_Fls\_12135, SRS\_Fls\_12136,

*Return value* MemIf\_JobResultType --

⌋(SRS\_Fls\_12134, SRS\_Fls\_12135, SRS\_Fls\_12136, SRS\_Fls\_12137)

*Return value* MemIf\_StatusType --

**[SWS\_Fls\_00034]** ⌈The function Fls\_GetStatus shall return the FLS module state

**[SWS\_Fls\_00184]** ⌈The function Fls\_GetStatus shall be pre-compile time configurable On/Off by the configuration parameter FlsGetStatusApi. ⌋

Note: The function Fls\_GetStatus may be called before the module has been

MemIf\_JobResultType Fls\_GetJobResult (

*Description* Returns the driver state.

<span id="page-35-0"></span>initialized in which case it shall return MEMIF\_UNINIT.

void

)

*Description* Returns the result of the last job.

*Available via* Fls.h

synchronously. ⌋ (SRS\_Fls\_12138)

(SRS\_Fls\_12138, SRS\_BSW\_00171)

**8.3.6 Fls\_GetJobResult**

*Service ID [hex]* 0x05

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Fls.h

SRS\_Fls\_12137)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* Fls\_GetJobResult

**[SWS\_Fls\_00254]**⌈

*Syntax*

⌋(SRS\_Fls\_12138)

37 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

Source address in flash memory. This address offset will be added to the flash memory base address. Min.: 0 Max.: FLS\_SIZE - 1

E\_OK: read command has been accepted

Length Number of bytes to read Min.: 1 Max.: FLS\_SIZE - SourceAddress

E\_NOT\_OK: read command has not been accepted

**[SWS\_Fls\_00036]** ⌈The erase, write, read and compare functions shall share the same job result, i.e. only the result of the last job can be queried. The FLS module shall overwrite the job result with MEMIF\_JOB\_PENDING if the FLS module has

**[SWS\_Fls\_00185]** ⌈The function Fls\_GetJobResult shall be pre-compile time configurable On/Off by the configuration parameter FlsGetJobResultApi. ⌋

**[SWS\_Fls\_00358]** ⌈If development error detection for the module Fls is enabled: the function Fls\_GetJobResult shall check that the FLS module has been initialized. If this check fails, the function Fls\_GetJobResult shall raise the development error

FLS\_E\_UNINIT and return with MEMIF\_JOB\_FAILED. ⌋ (SRS\_BSW\_00406)

Std\_ReturnType Fls\_Read (

uint8\* TargetAddressPtr, Fls\_LengthType Length

Fls\_AddressType SourceAddress,

AddressPtr Pointer to target data buffer

accepted a new job. ⌋ (SRS\_Fls\_12143)

(SRS\_BSW\_00171)

<span id="page-36-0"></span>**8.3.7 Fls\_Read**

**[SWS\_Fls\_00256]**⌈

*Syntax*

*Service ID [hex]* 0x07

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*Available via* Fls.h

*Return value* Std\_Return-

*(in)*

*(out)*

*Service Name* Fls\_Read

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

Source Address

Target

Type

*Description* Reads from flash memory.

38 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00236]** ⌈The function Fls\_Read shall read from flash memory. ⌋

**[SWS\_Fls\_00337]** ⌈The function Fls\_Read shall copy the given parameters to FLS

**[SWS\_Fls\_00338]** ⌈After initiating a read job, the function Fls\_Read shall set the

**[SWS\_Fls\_00339]** ⌈After initiating a read job, the function Fls\_Read shall set the

**[SWS\_Fls\_00340]** ⌈After initiating a read job, the function Fls\_Read shall return

**[SWS\_Fls\_00238]** ⌈The FLS module shall execute the read job of the function Fls\_Read asynchronously within the FLS module's main function. ⌋ (SRS\_Fls\_12134,

**[SWS\_Fls\_00239]** ⌈The read job of the function Fls\_Read shall copy a continuous flash memory block starting from FlsBaseAddress + SourceAddress of size

**[SWS\_Fls\_00097]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Read shall check that the read start address (FlsBaseAddress + SourceAddress) lies within the specified lower and upper flash address boundaries. If this check fails, the function Fls\_Read shall reject the read job, raise development error FLS\_E\_PARAM\_ADDRESS and return with E\_NOT\_OK. ⌋

**[SWS\_Fls\_00098]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Read shall check that the read length is greater than 0 and that the read end address (read start address + length) lies within the specified upper flash address boundary. If this check fails, the function Fls\_Read shall reject the read job, raise the development error FLS\_E\_PARAM\_LENGTH and return with E\_NOT\_OK. ⌋

**[SWS\_Fls\_00099]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Read shall check that the driver has been initialized. If this check fails, the function Fls\_Read shall reject the read request, raise the development error

Length to the buffer pointed to by TargetAddressPtr. ⌋ (SRS\_Fls\_12134)

module internal variables and initiate a read job. ⌋ (SRS\_Fls\_12134)

FLS module job result to MEMIF\_JOB\_PENDING. ⌋ (SRS\_Fls\_12134)

FLS module status to MEMIF\_BUSY. ⌋ (SRS\_Fls\_12134)

(SRS\_BSW\_00323, SRS\_Fls\_12134, SRS\_Fls\_12159)

(SRS\_BSW\_00323, SRS\_Fls\_12134, SRS\_Fls\_12159)

FLS\_E\_UNINIT and return with E\_NOT\_OK. ⌋ (SRS\_BSW\_00406)

⌋(SRS\_Fls\_12134)

with E\_OK. ⌋ (SRS\_Fls\_12134)

SRS\_Fls\_12144)

(SRS\_Fls\_12134)

39 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Description* Compares the contents of an area of flash memory with that of an application data

Source address in flash memory. This address offset will be added to the flash memory base address. Min.: 0 Max.: FLS\_SIZE - 1

E\_OK: compare command has been accepted

Length Number of bytes to compare Min.: 1 Max.: FLS\_SIZE - Source

E\_NOT\_OK: compare command has not been accepted

**[SWS\_Fls\_00100]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Read shall check that the driver is currently not busy. If this check fails, the function Fls\_Read shall reject the read request, raise the development error

**[SWS\_Fls\_00158]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Read shall check the given data buffer pointer for not being a null pointer. If the data buffer pointer is a null pointer, the function Fls\_Read shall reject the read request, raise the development error FLS\_E\_PARAM\_DATA and return with

**[SWS\_Fls\_00240]** ⌈The FLS module's environment shall only call the function

<span id="page-38-0"></span>Fls\_Read after the FLS module has been initialized. ⌋ (SRS\_BSW\_00406)

Std\_ReturnType Fls\_Compare (

Fls\_LengthType Length

Fls\_AddressType SourceAddress, const uint8\* TargetAddressPtr,

AddressPtr Pointer to target data buffer

Address

FLS\_E\_BUSY and return with E\_NOT\_OK. ⌋ (SRS\_Fls\_12143)

E\_NOT\_OK. ⌋ (SRS\_BSW\_00323)

**8.3.8 Fls\_Compare**

**[SWS\_Fls\_00257]**⌈

*Syntax*

*Service ID [hex]* 0x08

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

Type

buffer.

*(in)*

*Service Name* Fls\_Compare

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

Source Address

Target

40 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00152]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Compare shall check that the driver has been initialized. If this check fails, the function Fls\_Compare shall reject the compare job, raise the development

**[SWS\_Fls\_00241]** ⌈The function Fls\_Compare shall compare the contents of an

**[SWS\_Fls\_00341]** ⌈The function Fls\_Compare shall copy the given parameters to

**[SWS\_Fls\_00342]** ⌈After initiating the compare job, the function Fls\_Compare shall

**[SWS\_Fls\_00343]** ⌈After initiating the compare job, the function Fls\_Compare shall

**[SWS\_Fls\_00344]** ⌈After initiating the compare job, the function Fls\_Compare shall

**[SWS\_Fls\_00243]** ⌈The FLS module shall execute the job of the function Fls\_Compare asynchronously within the FLS module's main function. ⌋

**[SWS\_Fls\_00244]** ⌈The job of the function Fls\_Compare shall compare a continuous flash memory block starting from FlsBaseAddress + SourceAddress of size Length with the buffer pointed to by TargetAddressPtr. ⌋ (SRS\_Fls\_13301)

**[SWS\_Fls\_00150]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Compare shall check that the compare start address (FlsBaseAddress + SourceAddress) lies within the specified lower and upper flash address boundaries. If this check fails, the function Fls\_Compare shall reject the compare job, raise the development error FLS\_E\_PARAM\_ADDRESS and return

**[SWS\_Fls\_00151]** ⌈If If development error detection for the module Fls is enabled: the function Fls\_Compare shall check that the given length is greater than 0 and that the compare end address (compare start address + length) lies within the specified upper flash address boundary. If this check fails, the function Fls\_Compare shall reject the compare job, raise the development error

FLS\_E\_PARAM\_LENGTH and return with E\_NOT\_OK. ⌋ (SRS\_Fls\_13301)

error FLS\_E\_UNINIT and return with E\_NOT\_OK. ⌋ (SRS\_Fls\_13301)

area of flash memory with that of an application data buffer. ⌋ (SRS\_Fls\_13301)

Fls module internal variables and initiate a compare job. ⌋ (SRS\_Fls\_13301)

set the status to MEMIF\_BUSY. ⌋ (SRS\_Fls\_13301)

return with E\_OK. ⌋ (SRS\_Fls\_13301)

(SRS\_Fls\_13301, SRS\_Fls\_12144)

with E\_NOT\_OK. ⌋ (SRS\_Fls\_13301)

set the job result to MEMIF\_JOB\_PENDING. ⌋ (SRS\_Fls\_13301)

*Available via* Fls\_Com.h

⌋(SRS\_Fls\_13301)

41 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00155]** ⌈The function Fls\_SetMode shall set the FLS module's

*Parameters (in)* Mode MEMIF\_MODE\_SLOW: Slow read access / normal SPI access. MEMIF\_ MODE\_FAST: Fast read access / SPI burst access.

**[SWS\_Fls\_00153]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Compare shall check that the driver is currently not busy. If this check fails, the function Fls\_Compare shall reject the compare job, raise the development

**[SWS\_Fls\_00273]** ⌈If development error detection for the module Fls is enabled: the function Fls\_Compare shall check the given data buffer pointer for not being a null pointer. If the data buffer pointer is a null pointer, the function Fls\_Compare shall reject the request, raise the development error FLS\_E\_PARAM\_DATA and return with

**[SWS\_Fls\_00186]** ⌈The function Fls\_Compare shall be pre-compile time configurable On/Off by the configuration parameter FlsCompareApi. ⌋

error FLS\_E\_BUSY and return with E\_NOT\_OK. ⌋ (SRS\_Fls\_13301)

E\_NOT\_OK. ⌋ (RS\_BRF\_01064)

<span id="page-40-0"></span>(SRS\_BSW\_00171, SRS\_Fls\_13301)

**8.3.9 Fls\_SetMode**

**[SWS\_Fls\_00258]**⌈

*Service ID [hex]* 0x09

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* Fls.h

⌋(SRS\_Fls\_13302)

*Syntax*

*Service Name* Fls\_SetMode

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

void Fls\_SetMode ( MemIf\_ModeType Mode

*Description* Sets the flash driver's operation mode.

operation mode to the given "Mode" parameter. ⌋ (SRS\_Fls\_13302)

42 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00363]**⌈If development error detection for the module Fls is enabled: the function Fls\_GetVersionInfo shall raise the development error FLS\_E\_PARAM\_POINTER if the argument is a NULL pointer and return without any

**[SWS\_Fls\_00156]** ⌈If development error detection for the module Fls is enabled: the function Fls\_SetMode shall check that the FLS module is currently not busy. If this check fails, the function Fls\_SetMode shall reject the set mode request and raise

**[SWS\_Fls\_00187]** ⌈The function Fls\_SetMode shall be pre-compile time configurable On/Off by the configuration parameter FlsSetModeApi. ⌋

Std\_VersionInfoType\* VersioninfoPtr

Pointer to where to store the version information of this

the development error code FLS\_E\_BUSY. ⌋ (SRS\_Fls\_13302)

void Fls\_GetVersionInfo (

module.

*Description* Returns the version information of this module.

<span id="page-41-0"></span>(SRS\_BSW\_00171, SRS\_Fls\_13302)

*Service Name* Fls\_GetVersionInfo

)

**8.3.10 Fls\_GetVersionInfo**

**[SWS\_Fls\_00259]**⌈

*Service ID [hex]* 0x10

*Parameters (in)* None

*(inout)* None

*Return value* None

*Available via* Fls.h

<span id="page-41-1"></span>action. ⌋ (SRS\_BSW\_00323)

**8.3.11 Fls\_BlankCheck**

**[SWS\_Fls\_00371]**⌈

⌋(SRS\_BSW\_00407)

*Parameters (out)* Versioninfo

Ptr

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

43 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

Fls\_BlankCheck shall set the FLS module job result to MEMIF\_JOB\_PENDING.⌋

**[SWS\_Fls\_00376]**⌈ After initiating the verification job, the function

**[SWS\_Fls\_00373]**⌈ The function Fls\_BlankCheck shall verify, whether a given

**[SWS\_Fls\_00374]** ⌈ The function Fls\_BlankCheck shall copy the given parameters to FLS module internal variables and initiate the verification job. ⌋

**[SWS\_Fls\_00375]** ⌈ After initiating the verification job, the function Fls\_BlankCheck shall set the FLS module status to MEMIF\_BUSY. ⌋

memory area has been erased but not (yet) re-programmed.⌋ **(RS\_BRF\_01076)**

*Service* 

*Syntax*

*Service ID [hex]* 0x0a

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*Available via* Fls.h

⌋(RS\_BRF\_01076)

**(SRS\_Fls\_12144)**

**(SRS\_Fls\_12144)**

**(SRS\_Fls\_12144)**

*(inout)* None

*(out)* None

*Return value* Std\_ReturnType

*(in)*

*Name* Fls\_BlankCheck

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

Std\_ReturnType Fls\_BlankCheck ( Fls\_AddressType TargetAddress,

module

by the module

NormalMode or FlsMaxReadFastMode respectively.

TargetAddress Address in flash memory from which the blank check should be

Length Number of bytes to be checked for erase pattern. Min.: 1 Max.:

The function Fls\_BlankCheck shall verify, whether a given memory area has been erased but not (yet) programmed. The function shall limit the maximum number of checked flash cells per main function cycle to the configured value FlsMaxRead

E\_OK: request for blank checking has been accepted by the

E\_NOT\_OK: request for blank checking has not been accepted

started. Min.: 0 Max.: FLS\_SIZE - 1

FLS\_SIZE - TargetAddress

Fls\_LengthType Length

44 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

This chaper lists all functions provided by the Fls module to lower layer modules.

*Driver since this module is at the lowest (software) layer.*

*Note: There are no callback functions to lower layer modules provided by the Flash* 

**[SWS\_Fls\_00377]** ⌈ After initiating the verification job, the function

**[SWS\_Fls\_00378]**⌈ The FLS module shall execute the verification job of the function Fls\_BlankCheck asynchronously within the FLS module's main function. ⌋

**[SWS\_Fls\_00379]**⌈ The verification job of the function Fls\_BlankCheck shall check, that the continuous flash memory area starting from FlsBaseAddress +

**[SWS\_Fls\_00380]**⌈ If development error detection for the module FLS is enabled; the function Fls\_BlankCheck shall check that the verification start address (FlsBaseAddress + TargetAddress) lies within the specified lower and upper flash address boundaries. If this check fails, the function Fls\_BlankCheck shall reject the verification job, raise the development error FLS\_E\_PARAM\_ADDRESS and return

**[SWS\_Fls\_00381]**⌈ If development error detection for the module FLS is enabled: the function Fls\_BlankCheck shall check that the given length is greater than 0 and that the verification end address (verification start address + length) lies within the specified upper flash address boundary. If this check fails, the function Fls\_BlankCheck shall reject the verification job, raise the development error

**[SWS\_Fls\_00382]**⌈ If development error detection for the module FLS is enabled: the function Fls\_BlankCheck shall check that the driver has been initialized. If this check fails, the function Fls\_BlankCheck shall reject the verification request, raise the development error FLS\_E\_UNINIT and return with E\_NOT\_OK. ⌋

**[SWS\_Fls\_00383]**⌈ If development error detection for the module FLS is enabled: the function Fls\_BlankCheck shall check that the driver is currently not busy. If this check fails, the function Fls\_BlankCheck shall reject the verification request, raise the development error FLS\_E\_BUSY and return with E\_NOT\_OK. ⌋

FLS\_E\_PARAM\_LENGTH and return with E\_NOT\_OK.⌋ **(SRS\_Fls\_12159)**

Fls\_BlankCheck shall return with E\_OK.⌋ **(SRS\_Fls\_12144)**

TargetAddress of size Length is erased.⌋ **(SRS\_Fls\_12144)**

**(SRS\_Fls\_12144)**

**(SRS\_BSW\_00406)**

<span id="page-43-0"></span>**(SRS\_BSW\_00406)**

**8.4 Call-back notifications**

with E\_NOT\_OK.⌋ **(SRS\_Fls\_12159)**

45 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00193]** ⌈Depending on implementation, callback routines provided and/or invoked by the FLS module may be called on interrupt level. The module providing those routines has therefore to make sure that their runtime is reasonably short, i.e. since callbacks may be propagated upward through several software layers. ⌋

This chapter lists all functions provided by the Fls module and called directly by the

**[SWS\_Fls\_00269]** ⌈The Fls module shall provide only one scheduled function. Reading from / writing to flash memory cannot usually be done simultaneously and the overhead for synchronizing two scheduled functions would outweigh the benefits.

void Fls\_MainFunction (

**[SWS\_Fls\_00037]** ⌈The function Fls\_MainFunction shall perform the processing

**[SWS\_Fls\_00038]** ⌈When a job has been initiated, the FLS module's environment shall call the function Fls\_MainFunction cyclically until the job is finished. ⌋

Note: The function Fls\_MainFunction may also be called cyclically if no job is

**[SWS\_Fls\_00039]** ⌈The function Fls\_MainFunction shall return without any

void

)

of the flash read, write, erase and compare jobs. ⌋ (SRS\_Fls\_12144)

*Description* Performs the processing of jobs.

<span id="page-44-0"></span>(SRS\_BSW\_00164, SRS\_BSW\_00325)

**8.5 Scheduled functions**

<span id="page-44-1"></span>⌋ (SRS\_BSW\_00432)

**[SWS\_Fls\_00255]**⌈

⌋(SRS\_Fls\_12144)

(SRS\_Fls\_12144)

currently pending.

*Syntax*

**8.5.1 Fls\_MainFunction**

*Service Name* Fls\_MainFunction

*Service ID [hex]* 0x06

*Available via* SchM\_Fls.h

action if no job is pending. ⌋ (SRS\_Fls\_12144)

Basic Software Module Scheduler.

46 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00055]** ⌈If erase verification is enabled (compile switch FlsEraseVerificationEnabled set to TRUE): Before writing a flash block, the

and raise the runtime error FLS\_E\_VERIFY\_ERASE\_FAILED. ⌋ (SRS\_Fls\_12160)

**[SWS\_Fls\_00040]** ⌈The function Fls\_MainFunction shall only process as much data in one call cycle as statically configured for the current job type (read, write or compare) and the current FLS module's operating mode (normal, fast). ⌋

**[SWS\_Fls\_00104]** ⌈The function Fls\_MainFunction shall set the job result to MEMIF\_JOB\_FAILED and report the error code FLS\_E\_ERASE\_FAILED to the DET if a flash erase job fails due to a hardware error. ⌋ (SRS\_BSW\_00339, SRS\_BSW\_00385,

**[SWS\_Fls\_00105]** ⌈The function Fls\_MainFunction shall set the job result to MEMIF\_JOB\_FAILED and report the error code FLS\_E\_WRITE\_FAILED to the DET if a flash write job fails due to a hardware error. ⌋ (SRS\_BSW\_00339, SRS\_BSW\_00385,

**[SWS\_Fls\_00106]** ⌈The function Fls\_MainFunction shall set the job result to MEMIF\_JOB\_FAILED and report the error code FLS\_E\_READ\_FAILED to the DET if a flash read job fails due to a hardware error. ⌋ (SRS\_BSW\_00339, SRS\_BSW\_00385,

**[SWS\_Fls\_00154]** ⌈The function Fls\_MainFunction shall set the job result to MEMIF\_JOB\_FAILED and report the error code FLS\_E\_COMPARE\_FAILED to the DET if a flash compare job fails due to a hardware error. ⌋ (SRS\_BSW\_00339,

[**SWS\_Fls\_00385**]:⌈ If the underlying flash technology requires a certain alignment of the read address or length information and if the address and/or length parameter for a read or compare Job are not correctly aligned, the function Fls\_MainFunction shall internally compensate for this missing alignment, that is the function Fls\_MainFunction shall provide byte-wise read access to the flash memory, regardless of any alignment restrictions imposed by the Hardware.⌋ (SRS\_Fls\_12135,

**[SWS\_Fls\_00200]** ⌈The function Fls\_MainFunction shall set the job result to MEMIF\_BLOCK\_INCONSISTENT if the compared data from a flash compare job are

**[SWS\_Fls\_00022]** ⌈If erase verification is enabled (compile switch FlsEraseVerificationEnabled set to TRUE): After a flash block has been erased, the function Fls\_MainFunction shall compare the contents of the addressed memory area against the value of an erased flash cell to check that the block has been completely erased. If this check fails, the function Fls\_MainFunction shall set the FLS module's job result to MEMIF\_JOB\_FAILED

(SRS\_Fls\_13303, SRS\_Fls\_13304, SRS\_Fls\_12145, SRS\_Fls\_12184)

SRS\_BSW\_00466)

SRS\_BSW\_00466)

SRS\_BSW\_00466)

SRS\_Fls\_12159)

not equal. ⌋ (SRS\_Fls\_12141)

SRS\_BSW\_00385, SRS\_BSW\_00466)

47 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

function Fls\_MainFunction shall compare the contents of the addressed memory area against the value of an erased flash cell to check that the block has been completely erased. If this check fails, the function Fls\_MainFunction shall set the FLS module's job result to MEMIF\_JOB\_FAILED and raise the runtime error

**[SWS\_Fls\_00056]** ⌈ If write verification is enabled (compile switch FlsWriteVerificationEnabled set to TRUE): After writing a flash block, the function Fls\_MainFunction shall compare the contents of the reprogrammed memory area against the contents of the provided application buffer to check that the block has been completely reprogrammed. If this check fails, the function Fls\_MainFunction shall set the FLS module's job result to MEMIF\_JOB\_FAILED

**[SWS\_Fls\_00345]** ⌈After a read, erase, write or compare job has been finished, the function Fls\_MainFunction shall set the FLS module's job result to MEMIF\_JOB\_OK if it is currently in state MEMIF\_JOB\_PENDING. Otherwise, it shall

**[SWS\_Fls\_00346]** ⌈After a read, erase, write or compare job has been finished, the function Fls\_MainFunction shall set the FLS module's state to MEMIF\_IDLE and call the job end notification function if configured (see [ECUC\\_Fls\\_00307\)](#page-62-0). ⌋

**[SWS\_Fls\_00232]** ⌈The configuration parameter FlsUseInterrupts shall switch between interrupt and polling controlled job processing if this is supported by the

**[SWS\_Fls\_00233]** ⌈The FLS module's implementer shall locate the interrupt service

**[SWS\_Fls\_00234]** ⌈If interrupt controlled job processing is supported and enabled with the configuration parameter FlsUseInterrupts, the interrupt service routine shall reset the interrupt flag, check for errors reported by the underlying hardware, reload the hardware finite state machine for the next round of the pending job or call the appropriate notification routine if the job is finished or aborted. ⌋ (RS\_BRF\_01144)

**[SWS\_Fls\_00235]** ⌈The function Fls\_MainFunction shall process jobs without

**[SWS\_Fls\_00272]** ⌈If timeout supervision is enabled (compile switch FlsTimeoutSupervisionEnabled set to TRUE): the function Fls\_MainFunction shall provide a timeout monitoring for the currently running job, that is it shall supervise the deadline of the read / compare / erase or write job. ⌋ (SRS\_Fls\_12144, RS\_BRF\_01076)

hardware interrupt support (e.g. read jobs). ⌋ (SRS\_Fls\_12144)

and raise the runtime error FLS\_E\_VERIFY\_WRITE\_FAILED. ⌋ (SRS\_Fls\_12141)

FLS\_E\_VERIFY\_ERASE\_FAILED. ⌋ (SRS\_Fls\_12158)

leave the result unchanged. ⌋ (SRS\_Fls\_12144)

flash memory hardware. ⌋ (SRS\_BSW\_00164)

routine in Fls\_Irq.c. ⌋ (RS\_BRF\_01144)

(SRS\_Fls\_12144)

48 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00359]** ⌈If timeout supervision is enabled (compile switch FlsTimeoutSupervisionEnabled set to TRUE): the function Fls\_MainFunction shall check, whether the configured maximum erase time (see [ECUC\\_Fls\\_00298](#page-70-0) FlsEraseTime) has been exceeded. If this is the case, the function Fls\_MainFunction shall raise the runtime error FLS\_E\_TIMEOUT. ⌋

**[SWS\_Fls\_00360]** ⌈If timeout supervision is enabled (compile switch FlsTimeoutSupervisionEnabled set to TRUE): the function Fls\_MainFunction shall check, whether the expected maximum write time (see note below) has been exceeded. If this is the case, the function Fls\_MainFunction shall raise the

*Note: The expected maximum write time depends on the current mode of the Fls module (see SWS\_Fls\_00258), the configured number of bytes to write in this mode (see [ECUC\\_Fls\\_00278](#page-64-0) and [ECUC\\_Fls\\_00277](#page-63-0) respectively), the size of a single flash page (see [ECUC\\_Fls\\_00281\)](#page-67-0) and last the maximum time to write one flash page (see [ECUC\\_Fls\\_00301\)](#page-71-0). The number of bytes to write divided by the size of one flash page yields the number of pages to write in one cycle. This multiplied with the maximum write time for one flash page gives you the expected maximum write time.*

**[SWS\_Fls\_00362]** ⌈If timeout supervision is enabled (compile switch FlsTimeoutSupervisionEnabled set to TRUE): the function Fls\_MainFunction shall check, whether the expected maximum read / compare time (see note below) has been exceeded. If this is the case, the function Fls\_MainFunction shall raise the

*Note: There are no published timings for read / compare (these would mostly depend on whether the flash device is internal or external e.g. connected via SPI). The solution would be similar as for write jobs above: the configured number of bytes to read (and to compare) is coupled to the expected read / compare times which should be supervised by the Fls\_MainFunction. If this is not detailed enough there are two* 

- *specify expected read / compare times (difficult because of the dependency* 

- *leave read / compare jobs out of the timeout supervision (change* 

**[SWS\_Fls\_00196]** ⌈The function Fls\_MainFunction shall at the most issue one

Note: The requirement above shall ensure that maximum one sector is erased sequentially within one cycle of the driver's main function. If the hardware is capable of erasing more than one sector in parallel, this shall not be restricted by this

sector erase command (to the hardware) in each cycle. ⌋ (SRS\_Fls\_12144)

(RS\_BRF\_01076)

*possibilities:*

specification.

*mentioned above)*

*SWS\_Fls\_00272).*

runtime error FLS\_E\_TIMEOUT. ⌋ (RS\_BRF\_01076)

runtime error FLS\_E\_TIMEOUT. ⌋ (RS\_BRF\_01076)

49 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00110]** ⌈The callback notifications shall have no parameters and no

In this chapter, all interfaces are listed for which the target function can be configured. The target function is usually a call-back function. The names of these

**[SWS\_Fls\_00109]** ⌈The job processing callback notifications shall be configurable as function pointers within the initialization data structure (Fls\_ConfigType). ⌋

<span id="page-48-0"></span>**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

the module.

Det\_Report-

of the module.

<span id="page-48-3"></span>⌋()

**[SWS\_Fls\_00261]**⌈

(RS\_BRF\_01064 )

**[SWS\_Fls\_00260]**⌈

*API Function Header* 

⌋(SRS\_BSW\_00469, SRS\_BSW\_00339)

*API Function Header File Description*

kind of interfaces is not fixed because they are configurable.

<span id="page-48-2"></span>*detailed further in this specification.*

**8.6.2 Optional Interfaces**

**8.6.3 Configurable interfaces**

return value. ⌋ (RS\_BRF\_01064)

<span id="page-48-1"></span>This chapter lists all functions the Fls module requires from other modules.

*File Description*

This chapter defines all interfaces which are required to fulfill the core functionality of

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then this callout shall be called.

*Note: If the flash device is connected via SPI, also the SPI interfaces are required to fulfill the modules core functionality. Which interfaces are needed exactly shall not be* 

This chapter defines all interfaces which are required to fulfill an optional functionality

Det\_ReportError Det.h Service to report development errors.

50 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Description* This callback function is called when a job has been canceled or finished with

**[SWS\_Fls\_00262]**⌈

*Syntax*

*Parameters* 

*Service Name* Fee\_JobEndNotification

)

result.

*Sync/Async* Synchronous

*Reentrancy* Don't care

*Parameters (in)* None

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Fee.h

 Read job finished & OK Write job finished & OK Erase job finished & OK

*Service Name* Fee\_JobErrorNotification

)

*Sync/Async* Synchronous

*Reentrancy* Don't care

*Parameters (in)* None

*(inout)* None

*Parameters (out)* None

*Return value* None

void

⌋(RS\_BRF\_01064)

**[SWS\_Fls\_00263]**⌈

result:

*Syntax*

*Parameters* 

void

void Fee\_JobEndNotification (

*Description* This callback function is called when a job has been completed with a positive

**[SWS\_Fls\_00167]** ⌈The FLS module shall call the callback function Fee\_JobEndNotification when the module has completed a job with a positive

Compare job finished & memory blocks are the same⌋ (RS\_BRF\_01064)

void Fee\_JobErrorNotification (

51 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

negative result.

Compare job failed⌋ (RS\_BRF\_01064)

Compare job aborted⌋ (RS\_BRF\_01064)

**[SWS\_Fls\_00347]** ⌈The FLS module shall call the callback function Fee\_JobErrorNotification when the module has finished a job with a negative

**[SWS\_Fls\_00348]** ⌈The FLS module shall call the callback function

**[SWS\_Fls\_00349]** ⌈The FLS module shall call the callback function Fee\_JobErrorNotification when the module has finished a compare job and

Compare job finished and memory blocks differ⌋ (RS\_BRF\_01064)

Fee\_JobErrorNotification when the module has canceled an ongoing job:

*Available via* Fee.h

 Read job failed Write job failed Erase job failed

 Read job aborted Write job aborted Erase job aborted

the memory blocks differ:

⌋(RS\_BRF\_01064)

result:

«module» Fls

52 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

<span id="page-51-0"></span>**9 Sequence diagrams**

<span id="page-51-2"></span>**9.2 Synchronous functions**

MemIf\_GetJobResult(MemIf\_JobResultType, uint8)

MemIf\_GetJobResult

()

«module» NvM

«module» EcuM

also to the functions Fls\_GetStatus and Fls\_SetMode.

«module» MemIf

Fls\_Init

(Fls\_ConfigType\*) Fls\_Init ()

**Figure 1: Flash driver initialization sequence**

The following sequence diagram shows the function Fls\_GetJobResult as an example for the synchronous functions of this module. The same sequence applies

Fee\_GetJobResult(MemIf\_JobResultType)

Fee\_GetJobResult

**Figure 2: Fls\_GetJobResult**

()

«module» Fee

Fls\_GetJobResult(MemIf\_JobResultType)

Fls\_GetJobResult

()

<span id="page-51-1"></span>**9.1 Initialization**

AUTOSAR CP R19-11

«module» Fls

«module» Fls

> Load flash access code to RAM()

Unload flash access code from RAM()

53 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**Figure 3: Flash write sequence, flash access code loaded on job start**

The following sequence diagram shows the flash write function (with the configuration option FlsAcLoadOnJobStart set) as an example for the asynchronous functions of this module. The same sequence applies to the erase, read and compare jobs, with the only difference that for the read and compare jobs

> «module» Fee

Fee\_Write(Std\_ReturnType, uint16, const

BSW Task (OS task or cyclic call)

Fls\_Write(Std\_ReturnType, Fls\_AddressType, const

loop Fls\_MainFunction

Fee\_JobEndNotification()

Fee\_JobEndNotification

()

Fls\_Write ()

uint8\*, Fls\_LengthType)

Fls\_MainFunction

Fls\_MainFunction()

Fls\_MainFunction

()

Fls\_MainFunction()

()

no flash access code needs to be loaded to / unloaded from RAM.

uint8\*)

Fee\_Write ()

«module» MemIf

MemIf\_Write(Std\_ReturnType, uint8, uint16, const uint8\*)

NvM\_JobEndNotification()

NvM\_JobEndNotification

()

<span id="page-52-0"></span>**9.3 Asynchronous functions**

MemIf\_Write ()

«module» NvM

Fee\_JobErrorNotification

Fls\_Cancel ()

Fls\_Cancel()

Fee\_JobErrorNotification()

()

54 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

<span id="page-53-0"></span>**9.4 Canceling a running job**

MemIf\_Cancel(uint8)

MemIf\_Cancel ()

*a running Fls\_MainFunction invocation.*

*preempted by another task.*

«module» MemIf

NvM\_JobErrorNotification()

NvM\_JobErrorNotification

()

Fee\_Cancel ()

**Figure 4: Canceling a running flash job**

*Note: The FLS module's environment shall not call the function Fls\_Cancel during* 

*Possibility 1: The job functions of the NVRAM manager and the flash driver* 

*Possibility 2: The task that calls the Fls\_MainFunction function can not be* 

*This can be achieved by one of the following scheduling configurations:*

*are synchronized (e.g. called sequentially within one task)*

Fee\_Cancel()

«module» Fee

«module» NvM

AUTOSAR CP R19-11

«module» Fls

55 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

<span id="page-54-0"></span>**10 Configuration specification**

*SWS Item* **ECUC\_Fls\_00001 :** 

*Module Name Fls*

*Post-Build Variant Support* true

FlsConfigSet 1

FlsPublishedInformation 1

*Module Description* 

*Included Containers* 

**10.1.1 Fls**

<span id="page-54-1"></span>**10.1Containers and configuration parameters**

<span id="page-54-2"></span>The following chapters summarize all configuration parameters.

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

driver.

FlsGeneral 1 Container for general parameters of the flash driver. These

*Container Name Multiplicity Scope / Dependency* 

Configuration of the Fls (internal or external flash driver) module.

Implementation Type: Fls\_ConfigType.

CommonPublishedInformation container.

Additional published parameters not covered by

class setting, since they are published information.

parameters are always pre-compile.

flash driver is present then the multiplicity is 0.

Its multiplicity describes the number of flash drivers present, so there will be one container for each flash driver in the ECUC template. When no

Container for runtime configuration parameters of the flash

Note that these parameters do not have any configuration

FlsDevErrorDetect: EcucBooleanParamDef

FlsBaseAddress: EcucIntegerParamDef

EcucBooleanParamDef defaultValue = false

FlsCancelApi: EcucBooleanParamDef

FlsSetModeApi: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

FlsGetJobResultApi: EcucBooleanParamDef

FlsBlankCheckApi: EcucBooleanParamDef defaultValue = false

EcucBooleanParamDef defaultValue = false

FlsEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

defaultValue = false FlsEraseVerificationEnabled:

+parameter

+parameter

+parameter

min = 0 max = 4294967295

defaultValue = false FlsUseInterrupts:

+parameter

FlsAcLoadOnJobStart: max = 4294967295

+parameter

+parameter

+parameter

+parameter

56 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**Figure 5: Configuration of the Fls**

+reference

FlsConfigSet: EcucParamConfContainerDef

FlsPublishedInformation: EcucParamConfContainerDef

+container

+container

+container

Fls: EcucModuleDef upperMultiplicity = \* lowerMultiplicity = 0

FlsGeneral: EcucParamConfContainerDef AUTOSAR CP R19-11

EcucBooleanParamDef defaultValue = false

FlsTotalSize: EcucIntegerParamDef

FlsVersionInfoApi: EcucBooleanParamDef defaultValue = false

FlsCompareApi: EcucBooleanParamDef

FlsGetStatusApi: EcucBooleanParamDef

FlsDriverIndex: EcucIntegerParamDef symbolicNameValue = true

FlsWriteVerificationEnabled: EcucBooleanParamDef

FlsTimeoutSupervisionEnabled: EcucBooleanParamDef defaultValue = false

max = 254 min = 0

min = 0

57 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

false: API not supported / function not provided

<span id="page-56-0"></span>**10.1.2 FlsGeneral**

*SWS Item* **ECUC\_Fls\_00172 :** 

*SWS Item* **ECUC\_Fls\_00284 :**  *Name* FlsAcLoadOnJobStart

*Type* EcucBooleanParamDef

*Description* Container for general parameters of the flash driver. These parameters are

*Description* The flash driver shall load the flash access code to RAM whenever an

erase or write job is started and unload (overwrite) it after that job has

true: Flash access code loaded on job start / unloaded on job end

false: Flash access code not loaded to / unloaded from RAM at all.

This parameter defines the lower boundary for read / write / erase and

always pre-compile.

been finished or canceled.

*Link time* -- *Post-build time* --

*Description* The flash memory start address (see also SWS\_Fls\_00208 and

*Link time* -- *Post-build time* --

*Description* Compile switch to enable/disable the Fls\_BlankCheck function. true: API supported / function provided.

*Link time* --

or error.

*Value Configuration Class Pre-compile time* X All Variants

SWS\_Fls\_00209).

compare jobs.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* FlsGeneral

*Parent Container* FlsGeneral

*Parent Container* Fls

*Configuration Parameters*

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FlsGeneral

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*SWS Item* **ECUC\_Fls\_00319 :**  *Name* FlsBlankCheckApi

*Type* EcucBooleanParamDef

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fls\_00169 :**  *Name* FlsBaseAddress *Parent Container* FlsGeneral

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

58 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Post-build time* --

*Description* Compile switch to enable and disable the Fls\_Cancel function. true: API supported / function provided.

> *Link time* -- *Post-build time* --

*Description* Compile switch to enable and disable the Fls\_Compare function. true: API supported / function provided.

> *Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

true: detection and notification is enabled.

false: detection and notification is disabled.

false: API not supported / function not provided

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

false: API not supported / function not provided

*Scope / Dependency* scope: local

*Name* FlsCancelApi *Parent Container* FlsGeneral

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fls\_00286 :**  *Name* FlsCompareApi *Parent Container* FlsGeneral

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FlsGeneral

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fls\_00288 :**  *Name* FlsDriverIndex *Parent Container* FlsGeneral

*Description* Index of the driver, used by FEE.

*SWS Item* **ECUC\_Fls\_00287 :**  *Name* FlsDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Fls\_00285 :** 

*Type* EcucBooleanParamDef

59 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Range* 0 .. 254 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* FlsGeneral

*Multiplicity* 1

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

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fls\_00291 :**  *Name* FlsSetModeApi *Parent Container* FlsGeneral

*SWS Item* **ECUC\_Fls\_00289 :**  *Name* FlsGetJobResultApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Fls\_00321 :** 

*Type* EcucBooleanParamDef

*Name* FlsEraseVerificationEnabled

*Value Configuration Class Pre-compile time* X All Variants

*Description* Compile switch to enable erase verification.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Compile switch to enable and disable the Fls\_GetJobResult function. true: API supported / function provided.

> *Link time* -- *Post-build time* --

*Description* Compile switch to enable and disable the Fls\_GetStatus function. true: API supported / function provided.

> *Link time* -- *Post-build time* --

false: API not supported / function not provided

false: API not supported / function not provided

*Link time* -- *Post-build time* --

true: memory region is checked to be erased. false: memory region is not checked to be erased.

60 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Description* Compile switch to enable and disable the Fls\_SetMode function. true: API supported / function provided.

> *Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* Compile switch to enable timeout supervision.

*Value Configuration Class Pre-compile time* X All Variants

SWS\_Fls\_00209).

*Value Configuration Class Pre-compile time* X All Variants

*Description* Job processing triggered by hardware interrupt.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* The total amount of flash memory in bytes (see also SWS\_Fls\_00208 and

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FlsGeneral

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

*Default value* false *Post-Build Variant Value* false

*SWS Item* **ECUC\_Fls\_00170 :** 

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Fls\_00322 :** 

*Type* EcucBooleanParamDef

*Name* FlsTimeoutSupervisionEnabled

*Type* EcucBooleanParamDef

false: API not supported / function not provided

true: timeout supervision for read/erase/write/compare jobs enabled. false: timeout supervision for read/erase/write/compare jobs disabled.

This parameter in conjunction with FLS\_BASE\_ADDRESS defines the

true: Job processing triggered by interrupt (hardware controlled).

false: Job processing not triggered by interrupt (software controlled) or the underlying hardware does not support interrupt mode for flash operations.

upper boundary for read / write / erase and compare jobs.

61 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Link time* -- *Post-build time* --

version information.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Compile switch to enable write verification.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

available in this partition.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

true: Version info API enabled. false: Version info API disabled.

*Link time* -- *Post-build time* --

*Description* Pre-processor switch to enable / disable the API to read out the modules

true: written data is compared directly after write. false: written date is not compared directly after write.

*Description* Maps the Flash driver to zero or one ECUC partition to make the driver API

*Pre-compile time* X All Variants

dependency: Only available if supported by underlying flash hardware

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FlsGeneral

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FlsGeneral

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*No Included Containers* 

*Class* 

*SWS Item* **ECUC\_Fls\_00323 :**  *Name* FlsEcucPartitionRef

*Type* Reference to [ EcucPartition ]

*SWS Item* **ECUC\_Fls\_00320 :** 

*Type* EcucBooleanParamDef

*Name* FlsWriteVerificationEnabled

*SWS Item* **ECUC\_Fls\_00293 :**  *Name* FlsVersionInfoApi *Parent Container* FlsGeneral

*Type* EcucBooleanParamDef

Container for runtime configuration parameters of the flash driver.

Used as function pointer to access the erase flash access code.

*Post-build time* X VARIANT-POST-BUILD

Used as function pointer to access the write flash access code.

*Post-build time* X VARIANT-POST-BUILD

Implementation Type: Fls\_ConfigType.

*Description* Address offset in RAM to which the erase flash access code shall be

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Address offset in RAM to which the write flash access code shall be

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Cycle time of calls of the flash driver's main function (in seconds).

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

62 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

<span id="page-61-0"></span>**10.1.3 FlsConfigSet**

*Description* 

*Parent Container* Fls

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*SWS Item* **ECUC\_Fls\_00174 :**  *Container Name* FlsConfigSet

*SWS Item* **ECUC\_Fls\_00270 :** 

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

loaded.

loaded.

*Name* FlsAcErase *Parent Container* FlsConfigSet

*Scope / Dependency* scope: local

*Name* FlsAcWrite *Parent Container* FlsConfigSet

*Scope / Dependency* scope: local

*Name* FlsCallCycle *Parent Container* FlsConfigSet

*Range* ]0 .. INF[

*SWS Item* **ECUC\_Fls\_00306 :** 

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Fls\_00305 :** 

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

(fast read access / SPI burst access).

*Post-build time* X VARIANT-POST-BUILD

MEMIF\_MODE\_SLOW The driver is working in slow mode.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

has to be done in software (e.g. erase / write timings)

*Description* This parameter is the default FLS device mode after initialization. Implementation Type: MemIf\_ModeType.

*Link time* --

*Range* MEMIF\_MODE\_FAST The driver is working in fast mode

*Description* Mapped to the job end notification routine provided by some upper layer

module, typically the Fee module.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

dependency: Only relevant if deadline monitoring for internal functionality

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fls\_00318 :**  *Name* FlsDefaultMode *Parent Container* FlsConfigSet

*Type* EcucEnumerationParamDef

<span id="page-62-0"></span>scope: local

*SWS Item* **ECUC\_Fls\_00307 :**  *Name* FlsJobEndNotification

*Type* EcucFunctionNameDef

*Parent Container* FlsConfigSet

*Scope / Dependency* scope: local

*Parent Container* FlsConfigSet

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* --

*SWS Item* **ECUC\_Fls\_00274 :**  *Name* FlsJobErrorNotification

*Type* EcucFunctionNameDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Default value* MEMIF\_MODE\_SLOW

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope /* 

*Configuration* 

*Dependency* 

*Value* 

*Class* 

*Class* 

63 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Description* Mapped to the job error notification routine provided by some upper layer

module, typically the Fee module.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

dependency: The minimum number might depend on the underlying flash device or communication driver, e.g. if the access to an external flash device is done via SPI and the minimum transfer size on SPI is four bytes.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* The maximum number of bytes to read or compare in one cycle of the

*Description* The maximum number of bytes to read or compare in one cycle of the

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

flash driver's job processing function in normal mode.

*Post-build time* X VARIANT-POST-BUILD

<span id="page-63-0"></span>dependency: The minimum number might depend on the underlying flash device or communication driver, e.g. if the access to an external flash device is done via SPI and the minimum transfer size on SPI is four bytes.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

flash driver's job processing function in fast mode.

64 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Description* The maximum number of bytes to write in one cycle of the flash driver's job

processing function in fast mode.

*regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* FlsConfigSet

*Scope / Dependency* scope: local

*Parent Container* FlsConfigSet

*Scope / Dependency* scope: local

*Parent Container* FlsConfigSet

*Multiplicity* 1

*SWS Item* **ECUC\_Fls\_00277 :**  *Name* FlsMaxWriteFastMode

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*SWS Item* **ECUC\_Fls\_00276 :**  *Name* FlsMaxReadNormalMode

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*SWS Item* **ECUC\_Fls\_00275 :**  *Name* FlsMaxReadFastMode

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Class* 

65 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

**[SWS\_Fls\_00352]** ⌈The table above specifies the parameters that shall be located in an external data structure of type Fls\_ConfigType. ⌋ (SRS\_BSW\_00438,

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* FlsConfigSet

*Scope / Dependency* scope: local

*Name* FlsProtection *Parent Container* FlsConfigSet

*Scope / Dependency* scope: local

FlsExternalDriver 0..1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Included Containers* 

SRS\_BSW\_00388)

*SWS Item* **ECUC\_Fls\_00279 :** 

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Container Name Multiplicity Scope / Dependency* 

FlsSectorList 1 List of flashable sectors and pages.

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*SWS Item* **ECUC\_Fls\_00278 :**  *Name* FlsMaxWriteNormalMode

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Post-build time* X VARIANT-POST-BUILD

<span id="page-64-0"></span>page and therefore depends on the underlying flash device.

*Post-build time* X VARIANT-POST-BUILD

dependency: This value has to correspond to the settings in

page and therefore depends on the underlying flash device.

*Post-build time* X VARIANT-POST-BUILD

dependency: Only relevant if supported by hardware.

FLS\_PAGE\_LIST. The minimum number is defined by the size of one flash

This container is present for external Flash drivers only. Internal Flash drivers do not use the parameter listed in this container, hence its multiplicity is 0 for internal drivers.

*Description* The maximum number of bytes to write in one cycle of the flash driver's job

processing function in normal mode.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Erase/write protection settings. Only relevant if supported by hardware.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

dependency: FLS182: This value has to correspond to the settings in FLS\_PAGE\_LIST. The minimum number is defined by the size of one flash

66 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

multiplicity is 0 for internal drivers.

**[SWS\_Fls\_00353]** ⌈The organization and location of the data structure

**[SWS\_Fls\_00355]** ⌈Hardware or implementation specific parameters can be added

+parameter

+parameter

+parameter

Fls\_ConfigType shall be up to the implementer. ⌋ (SRS\_BSW\_00438)

to Fls\_ConfigType if necessary. ⌋ (SRS\_BSW\_00438)

EcucIntegerParamDef min = 0 max = 4294967295

FlsMaxWriteNormalMode: EcucIntegerParamDef min = 0 max = 4294967295

FlsMaxReadNormalMode: EcucIntegerParamDef min = 0 max = 4294967295

FlsSectorList: EcucParamConfContainerDef

FlsExternalDriver: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

*SWS Item* **ECUC\_Fls\_00316 :**  *Container Name* FlsExternalDriver *Parent Container* FlsConfigSet

*SWS Item* **ECUC\_Fls\_00317 :**  *Name* FlsSpiReference

<span id="page-65-0"></span>**10.1.4 FlsExternalDriver**

*Configuration Parameters* 

*Description* 

+subContainer

+parameter

+parameter

+parameter

+parameter

FlsJobEndNotification: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

max = 4294967295 FlsAcWrite:

+parameter

+parameter

+subContainer

**Figure 6: Runtime Configuration Parameters**

+literal

+literal

FlsAcErase: EcucIntegerParamDef min = 0

FlsDefaultMode: EcucEnumerationParamDef defaultValue = MEMIF\_MODE\_SLOW

> FlsJobErrorNotification: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucIntegerParamDef min = 0 max = 4294967295

FlsSector: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

FlsSpiReference: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \* requiresSymbolicNameValue = true

This container is present for external Flash drivers only. Internal Flash drivers do not use the parameter listed in this container, hence its

+reference +destination

FlsCallCycle: EcucFloatParamDef min = 0 max = INF

FlsMaxWriteFastMode: EcucIntegerParamDef min = 0 max = 4294967295

FlsMaxReadFastMode: EcucIntegerParamDef min = 0 max = 4294967295

> MEMIF\_MODE\_SLOW: EcucEnumerationLiteralDef MEMIF\_MODE\_FAST: EcucEnumerationLiteralDef

FlsConfigSet: EcucParamConfContainerDef FlsProtection:

+parameter

+parameter

AUTOSAR CP R19-11

SpiSequence: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

67 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Description* Number of continuous sectors with identical values for FlsSectorSize and

FlsPageSize. The parameter FlsSectorStartAddress denotes the start

*Parent Container* FlsExternalDriver

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fls\_00201 :**  *Container Name* FlsSectorList *Parent Container* FlsConfigSet

*SWS Item* **ECUC\_Fls\_00202 :** 

*SWS Item* **ECUC\_Fls\_00280 :**  *Name* FlsNumberOfSectors

*Type* EcucIntegerParamDef

*Container Name* FlsSector *Parent Container* FlsSectorList

*Parent Container* FlsSector

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Description* List of flashable sectors and pages.

*Container Name Multiplicity Scope / Dependency* 

*Description* Configuration description of a flashable sector

address of the first sector.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1..\*

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false *Multiplicity Configuration* 

<span id="page-66-0"></span>*No Included Containers* 

**10.1.5 FlsSectorList**

*Configuration Parameters* 

*Included Containers* 

**10.1.6 FlsSector**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Class* 

*Description* Reference to SPI sequence (required for external Flash drivers).

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

<span id="page-66-1"></span>FlsSector 1..\* Configuration description of a flashable sector

*Pre-compile time* X All Variants

*Type* Symbolic name reference to [ SpiSequence ]

*Value Configuration Class Pre-compile time* X All Variants

68 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*SWS Item* **ECUC\_Fls\_00281 :** 

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Description* Size of one page of this sector.

size.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

size.

<span id="page-67-0"></span>Implementation Type: Fls\_LengthType.

*Link time* -- *Post-build time* --

Implementation Type: Fls\_LengthType.

*Link time* -- *Post-build time* --

Implementation Type: Fls\_AddressType.

*Link time* -- *Post-build time* --

dependency: The sector size has to be an integer multiple of the page

dependency: The sector size has to be an integer multiple of the page

*Name* FlsPageSize *Parent Container* FlsSector

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fls\_00282 :**  *Name* FlsSectorSize *Parent Container* FlsSector

*Description* Size of this sector.

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FlsSector

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

*SWS Item* **ECUC\_Fls\_00283 :**  *Name* FlsSectorStartaddress

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Description* Start address of this sector.

FlsSectorStartaddress: EcucIntegerParamDef

FlsSectorSize: EcucIntegerParamDef

FlsPageSize: EcucIntegerParamDef

FlsNumberOfSectors: EcucIntegerParamDef

max = 4294967295

max = 4294967295

max = 4294967295

min = 0

min = 0

+parameter

+parameter

+parameter

**Figure 7: Sector Parameters**

+parameter

min = 0

min = 0 max = 65535

69 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

FlsSector: EcucParamConfContainerDef

upperMultiplicity = \* lowerMultiplicity = 1

70 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Description* Number of bytes in RAM needed for the erase flash access code.

Additional published parameters not covered by

Note that these parameters do not have any configuration class setting,

Only relevant if the erase flash access code is not position independent. If this information is not provided it is assumed that the erase flash access code is position independent and that therefore the RAM position can be

Only relevant if the write flash access code is not position independent. If this information is not provided it is assumed that the write flash access code is position independent and that therefore the RAM position can be

CommonPublishedInformation container.

*Description* Position in RAM, to which the erase flash access code has to be loaded.

*Description* Position in RAM, to which the write flash access code has to be loaded.

freely configured.

*Value Configuration Class Published Information* X All Variants

freely configured.

*Value Configuration Class Published Information* X All Variants

since they are published information.

<span id="page-69-0"></span>**10.2Published Information**

<span id="page-69-1"></span>**10.2.1 FlsPublishedInformation**

*Parent Container* Fls

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Description* 

*SWS Item* **ECUC\_Fls\_00178 :**  *Container Name* FlsPublishedInformation

*SWS Item* **ECUC\_Fls\_00294 :**  *Name* FlsAcLocationErase *Parent Container* FlsPublishedInformation

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Fls\_00295 :**  *Name* FlsAcLocationWrite *Parent Container* FlsPublishedInformation

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Fls\_00296 :**  *Name* FlsAcSizeErase

*Parent Container* FlsPublishedInformation

71 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Description* Unique identifier of the hardware device that is expected by this driver (the device for which this driver has been implemented).

Only relevant for external flash drivers.

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Fls\_00297 :**  *Name* FlsAcSizeWrite

*Parent Container* FlsPublishedInformation

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Fls\_00299 :**  *Name* FlsErasedValue

*Parent Container* FlsPublishedInformation

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

<span id="page-70-0"></span>*SWS Item* **ECUC\_Fls\_00298 :**  *Name* FlsEraseTime

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Fls\_00300 :**  *Name* FlsExpectedHwId *Parent Container* FlsPublishedInformation

*Type* EcucStringParamDef

*Parent Container* FlsPublishedInformation

*Value Configuration Class Published Information* X All Variants

*Value Configuration Class Published Information* X All Variants

*Description* The contents of an erased flash memory cell.

*Value Configuration Class Published Information* X All Variants

*Description* Maximum time to erase one complete flash sector.

*Value Configuration Class Published Information* X All Variants

*Description* Number of bytes in RAM needed for the write flash access code.

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

72 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

*Value Configuration Class Published Information* X All Variants

device data sheet).

shall be given.

*Value Configuration Class Published Information* X All Variants

*Description* Maximum time to program one complete flash page.

*Value Configuration Class Published Information* X All Variants

*Description* Number of erase cycles specified for the flash device (usually given in the

<span id="page-71-0"></span>parameter list (similar to the sector list above).

If the number of specified erase cycles depends on the operating

environment (temperature, voltage, ...) during reprogramming of the flash device, the minimum number for which a data retention of at least 15 years over the temperature range from -40°C .. +125°C can be guaranteed

Note: If there are different numbers of specified erase cycles for different flash sectors of the device this parameter has to be extended to a

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Name* FlsWriteTime

*SWS Item* **ECUC\_Fls\_00198 :**  *Name* FlsSpecifiedEraseCycles *Parent Container* FlsPublishedInformation

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Fls\_00301 :** 

*Type* EcucFloatParamDef

*Parent Container* FlsPublishedInformation

73 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

FlsErasedValue: EcucIntegerParamDef

FlsWriteTime: EcucFloatParamDef

EcucIntegerParamDef

EcucIntegerParamDef

FlsSpecifiedEraseCycles: EcucIntegerParamDef

max = 4294967295

**Figure 8: Additional Published Parameters**

max = 4294967295

max = 4294967295

max = 4294967295 FlsEraseTime:

+parameter

max = INF FlsAcSizeErase:

FlsAcSizeWrite: max = 4294967295

+parameter

FlsAcLocationWrite: max = 4294967295

+parameter

+parameter

min = 0

min = 0

min = 0

min = 0

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0

FlsPublishedInformation: EcucParamConfContainerDef AUTOSAR CP R19-11

EcucFloatParamDef

EcucIntegerParamDef

FlsAcLocationErase: EcucIntegerParamDef

FlsExpectedHwId: EcucStringParamDef

min = 0 max = INF

min = 0

min = 0

74 of 74 Document ID 25: AUTOSAR\_SWS\_FlashDriver - AUTOSAR confidential -

<span id="page-73-0"></span>**11 Not applicable requirements**

SRS\_SPAL\_12078, SRS\_Fls\_12149)

**[SWS\_Fls\_00366]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00344, SRS\_BSW\_00170, SRS\_BSW\_00398, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00342, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_BSW\_00300, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00314, SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00304, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00371, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00330, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_BSW\_00334, SRS\_SPAL\_12267, SRS\_SPAL\_12163, SRS\_SPAL\_12462, SRS\_SPAL\_12463, SRS\_SPAL\_12069, SRS\_SPAL\_12063, SRS\_SPAL\_12064, SRS\_SPAL\_12067,