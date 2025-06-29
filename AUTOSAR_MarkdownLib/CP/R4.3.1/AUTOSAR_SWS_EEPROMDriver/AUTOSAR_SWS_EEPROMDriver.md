Changed EEP\_E\_TIMEOUT and EEP\_E\_BUSY from Development

Obsolete chapter "7.11 Support for

Byte-wise read/write/erase access

Alignment of DataBuffers passed to

additional attributes for extended

 Removed redundant SWS IDs with respect to NULL\_PTR check for

requirements SWS\_Eep\_00102,

 Removed the 'Timing' row from the Eep\_MainFunction API table

Removed chapter(s) on change

 DET renaming and adaptation Chapter 7 adaptation for error

Added pass/fail criteria and

Debugging" and sub chapter "10.2.1

error to Runtime error Changed description of ECUC\_Eep\_00189

Variants" are removed

adaptation

functions

classification

Eep\_Init()

production errors

Corrected formatting of

SWS\_Eep\_00137

Editorial changes

documentation

SWS\_Eep\_00068 and

1 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

**Document Change History**

Document Title Specification of EEPROM

Driver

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

**Document Identification No** 021

**Document Status** Final

**Part of Standard Release** 4.3.1

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

 MemMap.h changed to Eep\_MemMap.h

module abbreviation

EEP\_E\_TIMEOUT

SWS\_Eep\_00003, SWS\_Eep\_00030, SWS\_Eep\_00128

Made hidden text visible in

Clarified optional callback

configuration example

Reworked external SPI EEPROM

 Support VARIANT-POST-BUILD instead of VARIANT-LINK-TIME Clarified synchronous behavior of

 Added support for debugging Added DEM error codes for HW failure, removed SPI error

MEMIF\_BLOCK\_INCONSISTENT

for differing data compare job Replaced Gpt\_Init() with Eep\_Init() Made Dem\_ReportErrorStatus()a

Added DET errors

EEP185

modified

notifications

Eep\_Cancel()

Changed job result to

mandatory interface Legal disclaimer revised

Legal disclaimer revised

Added Extended Production Errors

 Min max values of FloatParamDef parameters added for EEP178 &

Replaced Module short name by

EEP\_E\_PARAM\_POINTER,

Version check section (section 7.10)

2 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

Administration

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

Minor rewording of requirement

Introduction of new requirements

 Updates to SWS\_Eep\_00028 and Figure 4 to correct spelling of MEMIF\_JOB\_CANCELLED Document meta information

Small layout adaptations made

Link-time configuration versus config

Job result for compare jobs is not

 Document structure adapted to common Release 2.0 SWS

 adaptation to the new memory abstraction architecture

 deletion of two specifications elements that could lead to a misinterpretation of the described "write-cycle-reduction" functionality

cancel function now asynchronous

 Constant name correction Limitation of erase cycles

 Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

SWS\_Eep\_00162) for NULL\_PTR

(SWS\_Eep\_00005).

check.

extended

pointer check

specified

Template.

Initial Release

(SWS\_Eep\_00161 and

3 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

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

4 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

5 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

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

8 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-7-0"></span>**1 Introduction and functional overview**

a data block in the memory (e.g. RAM).

It is located in the ECU Abstraction Layer.

drivers. Hence the API is semantically identical.

The behaviour of those services is asynchronous.

This specification describes the functionality and API for an EEPROM driver. This

The EEPROM driver provides services for reading, writing, erasing to/from an EEPROM. It also provides a service for comparing a data block in the EEPROM with

A driver for an internal EEPROM accesses the microcontroller hardware directly and is located in the Microcontroller Abstraction Layer. A driver for an external EEPROM uses handlers (SPI in most cases) or drivers to access the external EEPROM device.

The functional requirements and the functional scope are the same for both types of

specification is applicable to drivers for both internal and external EEPROMs.

9 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

Data blocks are passed with

Example 1: Motorola STAR12

Read/Write/Erase: 1 byte

 Length to the EEPROM driver.

 Address offset in EEPROM Pointer to memory location

Example 2: external SPI EEPROM device

EEPROM Electrically Erasable and Programmable Read Only Memory

NVRAM Non Volatile Random Access Memory NvM Module name of NVRAM Manager EcuM Module name of ECU State Manager DEM Module name of Diagnostic Event Manager DET Module name of Default Error Tracer

like I/O ASICs, external watchdogs etc.

EEPROM cell Smallest physical unit of an EEPROM device that holds the data. Usually 1 byte.

*Acronym: Description:*

Normal mode Burst mode

driver.

operation.

Read: 1 byte Write: 2 bytes Erase: 4 bytes

modes:

*Abbreviation: Description:*

Acronyms and abbreviations which have a local scope and therefore are not

Data block A data block may contain 1..n bytes and is used within the API of the EEPROM

Data unit The smallest data entity in EEPROM. The entities may differ for read/write/erase

Some external SPI EEPROM devices provide the possibility of different access

 Normal mode: The data exchange with the EEPROM device via SPI is performed byte wise. This allows for cooperative SPI usage together with other SPI devices

 Burst mode: The data exchange with the EEPROM device via SPI is performed block wise. The block size depends on the EEPROM properties, an example is 64 bytes. Because large blocks are transferred, the SPI is blocked by the EEPROM access in burst mode. This mode is used during ECU start-up

and shut-down phases where fast reading/writing of data is required.

contained in the AUTOSAR glossary must appear in a local glossary.

10 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-9-0"></span>**3 Related documentation**

[1] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

<span id="page-9-6"></span>[4] Specification of SPI Handler/Driver AUTOSAR\_SWS\_SPIHandlerDriver.pdf

[5] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

[6] Requirements on EEPROM Driver AUTOSAR\_SRS\_EEPROMDriver.pdf

[7] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer.pdf

[9] AUTOSAR Glossary AUTOSAR\_TR\_Glossary.pdf

<span id="page-9-4"></span>[10] Specification of MCU Driver AUTOSAR\_SWS\_MCUDriver.pdf

[12] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-9-2"></span>**3.2 Related specification**

[8] Specification of Diagnostics Event Manager AUTOSAR\_SWS\_DiagnosticEventManager.pdf

[11] Basic Software Module Description Template

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-9-3"></span>[13] General Specification of Basic Software Modules

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] Specification of Memory Abstraction Interface AUTOSAR\_SWS\_MemoryAbstractionInterface.pdf

<span id="page-9-5"></span>[2] General Requirements on Basic Software Modules

<span id="page-9-1"></span>**3.1 Input documents** 

11 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[13\]](#page-9-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

BSW General), which is also valid for EEPROM Driver.

required specification for EEPROM Driver.

12 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-11-0"></span>**4 Constraints and assumptions**

The setting of the EEPROM write protection is not provided.

<span id="page-11-3"></span>**4.3 Applicability to safety related environments**

provides following mechanisms for safety related data:

function of the EEPROM driver can be used

Checking integrity before using data

checksums, redundant storage, etc.).

<span id="page-11-2"></span>**4.2 Applicability to car domains**

Checksum protection

Redundant storage

The EEPROM driver does not provide mechanisms for providing data integrity (e.g.

This module can be used within safety relevant systems if the upper layer software

Verification of data after it has been written to EEPROM. For this, the compare

<span id="page-11-1"></span>**4.1 Limitations**

No restrictions.

13 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-12-0"></span>**5 Dependencies to other modules**

1. EEPROM drivers for onchip EEPROM.

independent of the microcontroller platform.⌋ ()

function. This has to be done by the MCU module [\[10\].](#page-9-4)

types depend on Memory Interface (MemIf) module.

<span id="page-12-1"></span>**5.1 File structure**

structure:

onboard communication handler (e.g. SPI Handler/Driver).

the interrupt service routines shall be placed in Eep\_Irq.c⌋ ()

These are part of the Microcontroller Abstraction Layer.

**[SWS\_Eep\_00082]** ⌈The source code of external EEPROM drivers shall be

The internal EEPROM may depend on the system clock, prescaler(s) and PLL. Thus, changes of the system clock (e.g. PLL on PLL off) may also affect the clock settings of the EEPROM hardware. Module EEPROM Driver do not take care of setting the registers which configure the clock, prescaler(s) and PLL in its init

A driver for an external EEPROM depends on the API and capabilities of the used

EEPROM driver is part of Memory Abstraction Architecture and for this reason some

**[SWS\_Eep\_00228]** ⌈If the module implementation uses custom interrupt processing,

**[SWS\_Eep\_00083]** ⌈The module Eep shall adhere to the following include file

2. EEPROM drivers for external EEPROM devices. These are part of the ECU Abstraction Layer.

There are two classes of EEPROM drivers:

14 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

**Figure 1**

**[SWS\_Eep\_00102]** ⌈ The Eep module shall include Eep.h, Eep\_MemMap.h, Dem.h

**[SWS\_Eep\_00230]** ⌈In case of a driver for an external SPI EEPROM, Eep.h shall

**[SWS\_Eep\_00231]** ⌈If present, Eep\_Irq.c shall include Eep.h and

**[SWS\_Eep\_00232]** ⌈If present, Eep\_Lcfg.c shall include Eep.h and

and SchM\_Eep.h. It shall optionally include Det.h and Eep\_Cbk.h⌋ ()

Eep\_MemMap.h. It shall optionally include Eep\_Cbk.h⌋ ()

**[SWS\_Eep\_00229]** ⌈Eep.h shall include Eep\_Cfg.h and Std\_Types.h⌋ ()

⌋ (SRS\_BSW\_00412, SRS\_BSW\_00415)

include Spi.h⌋ ()

Eep\_MemMap.h⌋ ()

15 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

**[SWS\_Eep\_00233]** ⌈If present, Eep\_PBcfg.c shall include Eep.h and

Eep\_MemMap.h. It shall optionally include Eep\_Cbk.h⌋ ()

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00004

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

16 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-15-0"></span>**6 Requirements traceability**

interfaces

SRS\_BSW\_00005 Modules of the µC Abstraction Layer (MCAL)

SRS\_BSW\_00006 The source code of software modules above

SRS\_BSW\_00007 All Basic SW Modules written in C language

SRS\_BSW\_00009 All Basic SW Modules shall be documented according to a common standard.

SRS\_BSW\_00010 The memory consumption of all Basic SW

SRS\_BSW\_00101 The Basic Software Module shall be able to

SRS\_BSW\_00161 The AUTOSAR Basic Software shall provide

SRS\_BSW\_00162 The AUTOSAR Basic Software shall provide a hardware abstraction layer

SRS\_BSW\_00164 The Implementation of interrupt service

SRS\_BSW\_00168 SW components shall be tested by a function

SRS\_BSW\_00170 The AUTOSAR SW Components shall

SRS\_BSW\_00172 The scheduling strategy that is built inside the

SRS\_BSW\_00301 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00302 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00306 AUTOSAR Basic Software Modules shall be

SRS\_BSW\_00308 AUTOSAR Basic Software Modules shall not

SRS\_BSW\_00309 All AUTOSAR Basic Software Modules shall

modules

the C file

initialization function

software layers

processor and compiler dependent.

**Requirement Description Satisfied by**

may not have hard coded horizontal

the µC Abstraction Layer (MCAL) shall not be

shall conform to the MISRA C 2012 Standard.

Modules shall be documented for a defined configuration for all supported platforms.

initialize variables and hardware in a separate

a microcontroller abstraction layer which provides a standardized interface to higher

routines shall be done by the Operating

provide information about their dependency from faults, signal qualities, driver demands

Basic Software Modules shall be compatible

only export information needed by other

SRS\_BSW\_00307 Global variables naming convention SWS\_Eep\_00241

define global data in their header files, but in

indicate all global data with read-only

System, complex drivers or modules

with the strategy used in the system

only import the necessary information

compiler and platform independent

defined in a common API in the Basis-SW

> SWS\_Eep\_00016, SWS\_Eep\_00017, SWS\_Eep\_00018

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00200, SWS\_Eep\_00201, SWS\_Eep\_00202, SWS\_Eep\_00203

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00138

SWS\_Eep\_00033

SWS\_Eep\_00241

SWS\_Eep\_00138

SWS\_Eep\_00094, SWS\_Eep\_00095

17 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

purposes by explicitly assigning the const

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_Eep\_00241

functions that are running in interrupt context

functions where source code is used and

SRS\_BSW\_00335 Status values naming convention SWS\_Eep\_00138 SRS\_BSW\_00336 Basic SW module shall be able to shutdown SWS\_Eep\_00241 SRS\_BSW\_00337 Classification of development errors SWS\_Eep\_00000,

> ECU out of modules provided as source code and modules provided as object code, even

> configuration of Basic SW modules shall be

not return specific development error codes

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type SWS\_Eep\_00241 SRS\_BSW\_00385 List possible error notifications SWS\_Eep\_00000

check passed API parameters for validity

SRS\_BSW\_00323 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00325 The runtime of interrupt service routines and

SRS\_BSW\_00328 All AUTOSAR Basic Software Modules shall avoid the duplication of code

SRS\_BSW\_00330 It shall be allowed to use macros instead of

SRS\_BSW\_00331 All Basic Software Modules shall strictly

SRS\_BSW\_00334 All Basic Software Modules shall provide an

SRS\_BSW\_00341 Module documentation shall contains all needed informations

SRS\_BSW\_00342 It shall be possible to create an AUTOSAR

SRS\_BSW\_00343 The unit of time for specification and

SRS\_BSW\_00347 A Naming seperation of different instances of BSW drivers shall be in place

SRS\_BSW\_00357 For success/failure of an API call a standard return type shall be defined

SRS\_BSW\_00369 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00375 Basic Software Modules shall report wake-up

SRS\_BSW\_00377 A Basic Software Module can return a module

SRS\_BSW\_00390 Parameter content shall be unique within the

preferably in physical time unit

mixed

via the API

specific types

reasons

module

separate error and status information

XML file that contains the meta data

shall be kept short

runtime is critical

keyword

SWS\_Eep\_00094

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00006, SWS\_Eep\_00033

SWS\_Eep\_00083

SWS\_Eep\_00241

SWS\_Eep\_00083

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

18 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

SRS\_BSW\_00398 The link-time configuration is achieved on

SRS\_BSW\_00399 Parameter-sets shall be located in a separate

SRS\_BSW\_00400 Parameter shall be selected from multiple

SRS\_BSW\_00401 Documentation of multiple instances of

SRS\_BSW\_00406 A static status variable denoting if a BSW

SRS\_BSW\_00412 References to c-configuration parameters

SRS\_BSW\_00413 An index-based accessing of the instances of BSW modules shall be done

SRS\_BSW\_00415 Interfaces which are provided exclusively for

SRS\_BSW\_00416 The sequence of modules to be initialized shall be configurable

SRS\_BSW\_00417 Software which is not part of the SW-C shall

SRS\_BSW\_00422 Pre-de-bouncing of error status information is done within the DEM

SRS\_BSW\_00423 BSW modules with AUTOSAR interfaces shall

SRS\_BSW\_00424 BSW module main processing functions shall

SRS\_BSW\_00426 BSW Modules shall ensure data consistency

SRS\_BSW\_00427 ISR functions shall be defined and

SRS\_BSW\_00428 A BSW module shall state if its main

specific order or sequence

SRS\_BSW\_00432 Modules should have separate main

SRS\_BSW\_00433 Main processing functions are only allowed to

write/transmit data path

BSW Scheduler

not be allowed to enter a wait state

dedicated header file

operational.

Template

modules

template

shall be placed into a separate h-file

and before linking

loaded and started

is called

object code basis in the stage after compiling

segment and shall be loaded after the code

configuration parameters shall be available

SRS\_BSW\_00402 Each module shall provide version information SWS\_Eep\_00095

module is initialized shall be initialized with value 0 before any APIs of the BSW module

one module shall be separated into a

report error events only after the DEM is fully

be describable with the means of the SW-C

of data which is shared between BSW

documented in the BSW module description

processing function(s) has to be executed in a

SRS\_BSW\_00429 Access to OS is restricted SWS\_Eep\_00241

processing functions for read/receive and

be called from task bodies provided by the

sets of parameters after code has been

> SWS\_Eep\_00009, SWS\_Eep\_00013, SWS\_Eep\_00256

> SWS\_Eep\_00014, SWS\_Eep\_00015, SWS\_Eep\_00063, SWS\_Eep\_00090, SWS\_Eep\_00256

> SWS\_Eep\_00019, SWS\_Eep\_00020, SWS\_Eep\_00070, SWS\_Eep\_00072

> SWS\_Eep\_00021, SWS\_Eep\_00027, SWS\_Eep\_00028, SWS\_Eep\_00215, SWS\_Eep\_00216

SWS\_Eep\_00029

SWS\_Eep\_00060, SWS\_Eep\_00064

SWS\_Eep\_00063, SWS\_Eep\_00070, SWS\_Eep\_00072, SWS\_Eep\_00090

SWS\_Eep\_00033, SWS\_Eep\_00036

SWS\_Eep\_00030, SWS\_Eep\_00032

SWS\_Eep\_00051, SWS\_Eep\_00054, SWS\_Eep\_00057, SWS\_Eep\_00069

SWS\_Eep\_00088

SWS\_Eep\_00054, SWS\_Eep\_00055, SWS\_Eep\_00073

SWS\_Eep\_00025, SWS\_Eep\_00026, SWS\_Eep\_00256

SWS\_Eep\_00052, SWS\_Eep\_00053, SWS\_Eep\_00055, SWS\_Eep\_00073

SWS\_Eep\_00042, SWS\_Eep\_00130, SWS\_Eep\_00132

19 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

SRS\_Eep\_00087 The EEPROM driver shall provide an asynchronous read function

SRS\_Eep\_00088 The EEPROM driver shall provide an asynchronous write function

SRS\_Eep\_00089 The EEPROM driver shall provide an asynchronous erase function

SRS\_Eep\_00090 The EEPROM driver shall provide a synchronous cancel function

SRS\_Eep\_00091 The EEPROM driver shall provide a

SRS\_Eep\_00092 The EEPROM driver shall only write data if at

SRS\_Eep\_00094 The EEPROM driver shall handle the EEPROM memory segmentation

SRS\_Eep\_00095 The EEPROM driver shall handle only one job

SRS\_Eep\_12047 The EEPROM driver shall provide a function

SRS\_Eep\_12050 The job processing function of the EEPROM

SRS\_Eep\_12051 The same requirements shall apply for an

SRS\_Eep\_12072 In fast mode, one cycle of the job processing

SRS\_Eep\_12091 The EEPROM driver shall provide an asynchronous compare function

SRS\_Eep\_12124 The EEPROM driver for an external SPI

SRS\_Eep\_12156 The EEPROM driver shall provide a synchronous selection function

configured maximum block size

EEPROM hardware can handle

that has to be called for job processin

external and internal EEPROM driver

driver shall process only as much data as the

function of the EEPROM driver shall limit the block size that is read from EEPROM to the

EEPROM device shall access the SPI depending on the current EEPROM mode

at the same time

processing status

written

synchronous function which returns the job

least one data value of the affected erasable block is different from the data value to be

> SWS\_Eep\_00051, SWS\_Eep\_00052, SWS\_Eep\_00053

> SWS\_Eep\_00024, SWS\_Eep\_00029, SWS\_Eep\_00045, SWS\_Eep\_00046, SWS\_Eep\_00047

> SWS\_Eep\_00047, SWS\_Eep\_00049

SWS\_Eep\_00004

SWS\_Eep\_00241

SWS\_Eep\_00033

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00037

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00241

SWS\_Eep\_00016, SWS\_Eep\_00017, SWS\_Eep\_00018, SWS\_Eep\_00033

20 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

SRS\_Eep\_12157 In normal mode, one cycle of the job

SRS\_SPAL\_00157 All drivers and handlers of the AUTOSAR

SRS\_SPAL\_12056 All driver modules shall allow the static

SRS\_SPAL\_12057 All driver modules shall implement an interface for initialization

SRS\_SPAL\_12063 All driver modules shall only support raw

SRS\_SPAL\_12064 All driver modules shall raise an error if the

SRS\_SPAL\_12067 All driver modules shall set their wake-up

SRS\_SPAL\_12068 The modules of the MCAL shall be initialized in a defined sequence

SRS\_SPAL\_12069 All drivers of the SPAL that wake up from a

SRS\_SPAL\_12075 All drivers with random streaming capabilities shall use application buffers

SRS\_SPAL\_12077 All drivers shall provide a non blocking

SRS\_SPAL\_12078 The drivers shall be coded in a way that is

SRS\_SPAL\_12092 The driver's API shall be accessed by its handler or manager

SRS\_SPAL\_12129 The ISRs shall be responsible for resetting

SRS\_SPAL\_12163 All driver modules shall implement an interface for de-initialization

SRS\_SPAL\_12267 Wakeup sources shall be initialized by MCAL drivers and/or the MCU driver

SRS\_SPAL\_12448 All driver modules shall have a specific

notification function

degradation of running operations

value mode

operation mode

implementation

resources

reason

processing function of the EEPROM driver shall limit the block size that is read from EEPROM to the configured default block size

Basic Software shall implement notification

change of the operation mode leads to

conditions depending on the selected

wake-up interrupt shall report the wake-up

most efficient in terms of memory and runtime

the interrupt flags and calling the according

SRS\_SPAL\_12265 Configuration data shall be kept constant SWS\_Eep\_00241

behavior after a development error detection

mechanisms of drivers and handlers

configuration of notification mechanism

21 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

**[SWS\_Eep\_00000]** ⌈The Eep module shall detect the following errors depending on

**[SWS\_Eep\_00088]** ⌈The Eep SWS shall be valid both for internal and external

The Eep SWS defines asynchronous services for EEPROM operations

**[SWS\_Eep\_00036]** ⌈The Eep module shall not buffer jobs. The Eep module shall accept only one job at a time. During job processing, the Eep module shall accept no

Note: when running in production mode it is assumed that the Eep user will never issue jobs concurrently; therefore error handling for this requirement is restricted to

**[SWS\_Eep\_00037]** ⌈The Eep module shall not buffer data to be read or written. The Eep module shall use application data buffers that are referenced by a pointer

**[SWS\_Eep\_00256]**⌈ Eep driver shall handle data buffer alignment internally. Instead of imposing any requirements on a RAM buffers' alignments (as they are uint8\*) it shall handle passed pointers as being just byte-aligned.⌋ (SRS\_Eep\_00087,

This section describes how the Eep module has to manage the several error classes

The general requirements document of AUTOSAR [\[2\]](#page-9-5) specifies that all basic software modules must distinguish (according to the product life cycle) 3 error types:

development phase. In most cases, these errors are software errors.

production (i.e. series) code, due to software real time

Development errors: These errors should be detected and fixed during

Runtime errors: These errors are software exceptions that may occur in the

 Production errors: These errors are hardware errors and software exceptions that cannot be avoided and are expected to occur in the production (i.e.

<span id="page-20-0"></span>**7 Functional specification**

(read/write/erase/compare). ⌋ (SRS\_Eep\_12051)

<span id="page-20-1"></span>**7.1 General behavior**

other job. ⌋ (SRS\_Eep\_00095)

development, see [SWS\\_Eep\\_00033.](#page-24-2)

passed via the API. ⌋ (SRS\_SPAL\_12075)

that may occur during the life cycle of this basic software.

SRS\_Eep\_00088, SRS\_Eep\_12091)

<span id="page-20-2"></span>**7.2 Error classification**

series) code.

<span id="page-20-3"></span>**7.2.1 Development Errors**

its build options (development/production mode):

EEPROMs.

> 0x10 0x11 0x12 0x13

22 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Long Description:* The Eeprom module reports this error when EEPROM erase

[SWS\\_Eep\\_00255\)](#page-22-0).

[SWS\\_Eep\\_00244\)](#page-22-1).

Fail EEPROM erase job failed (see

Pass EEPROM erase job finished successfully (see

job fails due to a hardware error.

*Type or error Relevance Related error code Value [hex]*

*Type or error Relevance Related error code Value [hex]*

Timeout exceeded Runtime EEP\_E\_TIMEOUT 0x22

Development EEP\_E\_INIT\_FAILED

EEP\_E\_PARAM\_ADDRESS EEP\_E\_PARAM\_DATA EEP\_E\_PARAM\_LENGTH

Development EEP\_E\_PARAM\_POINTER 0x23

Development EEP\_E\_UNINIT 0x20

Runtime EEP\_E\_BUSY 0x21

Invalid configuration set

API service called with a

API service called without

API service called while

<span id="page-21-0"></span>⌋ (SRS\_BSW\_00337, SRS\_BSW\_00385)

selection

NULL pointer

module initialization

**7.2.2 Runtime Errors**

<span id="page-21-1"></span>**7.2.3 Transient Faults**

There are no transient faults.

<span id="page-21-3"></span>There are no production errors.

**7.2.5 Extended Production Errors**

*Error Name:* EEP\_E\_ERASE\_FAILED *Short Description:* EEPROM erase failed (HW)

N/A

*Monitor Frequency* Implementation specific

**7.2.5.1 EEP\_E\_ERASE\_FAILED**

**[SWS\_Eep\_00242]**

*Detection Criteria:*

*Time Required:* N/A

*Secondary Parameters:*

<span id="page-21-2"></span>**7.2.4 Production Errors**

**[SWS\_Eep\_00251]**⌈

driver still busy

⌋ ()

23 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-22-0"></span>**[SWS\_Eep\_00255]** ⌈ The production error code EEP\_E\_ERASE\_FAILED shall be reported with FAILED when the Eeprom erase function failed.⌋ () (SRS\_BSW\_00337,

<span id="page-22-1"></span>**[SWS\_Eep\_00244]** ⌈ The production error code EEP\_E\_ERASE\_FAILED shall be reported with PASSED when the Eeprom erase function was executed successfully.

*Long Description:* The Eeprom module reports this error when EEPROM write

[SWS\\_Eep\\_00249\)](#page-22-2).

[SWS\\_Eep\\_00248\)](#page-22-3).

<span id="page-22-2"></span>**[SWS\_Eep\_00249]** ⌈ The production error code EEP\_E\_ WRITE\_FAILED shall be reported with FAILED when the Eeprom write function failed ⌋ () (SRS\_BSW\_00337,

<span id="page-22-3"></span>**[SWS\_Eep\_00248]** ⌈ The production error code EEP\_E\_WRITE\_FAILED shall be reported with PASSED when the Eeprom write function was executed successfully.

*Long Description:* The Eeprom module reports this error when EEPROM read

[SWS\\_Eep\\_00250\)](#page-23-2).

[SWS\\_Eep\\_00252\)](#page-23-3).

job fails due to a hardware error.

⌋ () (SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

Fail EEPROM write job failed (see

Pass EEPROM write job finished successfully (see

Fail EEPROM read job failed (see

Pass EEPROM read job finished successfully (see

job fails due to a hardware error.

⌋ () (SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

*Error Name:* EEP\_E\_WRITE\_FAILED *Short Description:* EEPROM write failed (HW)

N/A

*Monitor Frequency* Implementation specific

SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

*Error Name:* EEP\_E\_READ\_FAILED *Short Description:* EEPROM read failed (HW)

N/A

*Monitor Frequency* Implementation specific

**7.2.5.2 EEP\_E\_WRITE\_FAILED**

**[SWS\_Eep\_00243]**

*Detection Criteria:*

*Time Required:* N/A

**7.2.5.3 EEP\_E\_READ\_FAILED**

**[SWS\_Eep\_00244]**

*Detection Criteria:*

*Time Required:* N/A

*Secondary Parameters:*

*Secondary Parameters:*

24 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

**[SWS\_Eep\_00017]** ⌈If development error detection for the module Eep is enabled: the functions Eep\_Read(), Eep\_Write(), Eep\_Compare() and Eep\_Erase() shall check that EepromAddress is valid. If EepromAddress is not within the valid

**[SWS\_Eep\_00016]** ⌈If development error detection for the module Eep is enabled: the functions Eep\_Read(), Eep\_Write(), Eep\_Compare() and Eep\_Erase() shall check that DataBufferPtr is not NULL. If DataBufferPtr is NULL, they shall raise development error EEP\_E\_PARAM\_DATA, otherwise (if no development error detection is enabled) it shall return with E\_NOT\_OK. ⌋ (SRS\_BSW\_00323,

<span id="page-23-2"></span>**[SWS\_Eep\_00250]** ⌈ The production error code EEP\_E\_READ\_FAILED shall be reported with FAILED when the Eeprom read function failed.⌋ () (SRS\_BSW\_00337,

<span id="page-23-3"></span>**[SWS\_Eep\_00252]** ⌈ The production error code EEP\_E\_READ\_FAILED shall be reported with PASSED when the Eeprom read function was executed successfully.

*Long Description:* The Eeprom module reports this error when EEPROM compare job fails due to a hardware error.

[SWS\\_Eep\\_00253\)](#page-23-4).

<span id="page-23-4"></span>**[SWS\_Eep\_00253]** ⌈ The production error code EEP\_E\_COMPARE\_FAILED shall be reported with FAILED when the Eeprom compare function failed.⌋ ()

**[SWS\_Eep\_00254]** ⌈ The production error code EEP\_E\_COMPARE\_FAILED shall be reported with PASSED when the Eeprom compare function was executed successfully. ⌋ () (SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

(SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

<span id="page-23-1"></span>For details refer to the chapter 7.3 "Error Detection" in *SWS\_BSWGeneral.*

(see [SWS\\_Eep\\_00254\)](#page-23-3).

Fail EEPROM compare job failed (see

Pass EEPROM compare job finished successfully

⌋ () (SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

*Error Name:* EEP\_E\_COMPARE\_FAILED *Short Description:* EEPROM compare failed (HW)

N/A

*Monitor Frequency* Implementation specific

**7.2.5.4 EEP\_E\_COMPARE\_FAILED**

**[SWS\_Eep\_00245]**

*Detection Criteria:*

*Time Required:* N/A

<span id="page-23-0"></span>**7.3 Error detection**

SRS\_SPAL\_12448)

**7.3.1 API parameter checking**

*Secondary Parameters:*

25 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

EEPROM address range they shall raise development error EEP\_E\_PARAM\_ADDRESS, otherwise (if no development error detection is enabled) it

**[SWS\_Eep\_00018]** ⌈If development error detection for the module Eep is enabled: the functions Eep\_Read(), Eep\_Write(), Eep\_Compare() and Eep\_Erase() shall check that the parameter Length is within the specified minimum and

If the parameter Length is not within the specified minimum and maximum values, they shall raise development error EEP\_E\_PARAM\_LENGTH, otherwise (if no development error detection is enabled) it shall return with E\_NOT\_OK. ⌋

<span id="page-24-2"></span>**[SWS\_Eep\_00033]** ⌈The functions Eep\_SetMode(), Eep\_Read(), Eep\_Write(), Eep\_Compare() and Eep\_Erase() shall check the EEPROM state for being MEMIF\_IDLE. If the EEPROM state is not MEMIF\_IDLE , the called

 raise the development error EEP\_E\_UNINIT if the module has not been initialized yet and if development error detection for the module Eep is enabled

reject the service with E\_NOT\_OK (except Eep\_SetMode()because this

**[SWS\_Eep\_00200]** ⌈The production error code EEP\_E\_ERASE\_FAILED shall be

**[SWS\_Eep\_00201]** ⌈The production error code EEP\_E\_WRITE\_FAILED shall be

**[SWS\_Eep\_00202]** ⌈The production error code EEP\_E\_READ\_FAILED shall be

**[SWS\_Eep\_00203]** ⌈The production error code EEP\_E\_COMPARE\_FAILED shall be

service has no return value) ⌋ (SRS\_BSW\_00406, SRS\_BSW\_00369,

raise the runtime error EEP\_E\_BUSY according to the EEPROM state

SRS\_SPAL\_12064, SRS\_SPAL\_12448, SRS\_Eep\_00095)

reported when the EEPROM erase function failed. ⌋ (SRS\_BSW\_00337)

reported when the EEPROM write function failed. ⌋ (SRS\_BSW\_00337)

reported when the EEPROM read function failed. ⌋ (SRS\_BSW\_00337)

reported when the EEPROM compare function failed. ⌋ (SRS\_BSW\_00337)

<span id="page-24-1"></span>**7.3.3 EEPROM job encounters Hardware Failure**

shall return with E\_NOT\_OK. ⌋ (SRS\_BSW\_00323, SRS\_SPAL\_12448)

Max.: EepSize – EepromAddress

<span id="page-24-0"></span>(SRS\_BSW\_00323, SRS\_SPAL\_12448)

**7.3.2 EEPROM state checking**

maximum values: Min.: 1

function shall

26 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

**[SWS\_Eep\_00234]** ⌈The runtime error code EEP\_E\_TIMEOUT shall be reported when

**[SWS\_Eep\_00128]** ⌈The Eep module shall allow to be configured for interrupt or polling controlled job processing (if this is supported by the EEPROM hardware) through the configuration parameter EepUseInterrupts (see [ECUC\\_Eep\\_00163\)](#page-50-0).

**[SWS\_Eep\_00129]** ⌈If interrupt controlled job processing is supported and enabled, the external interrupt service routine located in Eep\_Irq.c shall call an additional

The function Eep\_MainFunction is still required for processing of jobs without hardware interrupt support (e.g. for read and compare jobs) and for timeout

**[SWS\_Eep\_00246**]⌈ If the underlying EEPROM technology requires a certain alignment of the read address or length information and if the address and/or length parameter for a read or compare Job are not correctly aligned, the function Eep\_MainFunction shall internally compensate for this missing alignment, that is the function Eep\_MainFunction shall provide byte-wise read access to the flash memory,

regardless of any alignment restrictions imposed by the Hardware.⌋ ()

**Additional general requirements only applicable for SPI EEPROM drivers:**

**[SWS\_Eep\_00056]** ⌈For an Eep module driving an external EEPROM through SPI: If the SPI access fails, the Eep module shall behave as specified in [SWS\\_Eep\\_00068.](#page-27-1)

<span id="page-25-3"></span>**[SWS\_Eep\_00052]** ⌈For an Eep module driving an external EEPROM through SPI: In normal EEPROM mode, the Eep module shall access the external EEPROM by usage of SPI channels that are configured for normal access to the SPI EEPROM. ⌋

the timeout supervision of a read, write, erase or compare job failed. ⌋ ()

<span id="page-25-2"></span>**7.5 Processing of jobs – general requirements**

For details refer to the chapter 7.2 "Error classification" in *SWS\_BSWGeneral.*

<span id="page-25-0"></span>**7.3.4 Timeout Supervision**

<span id="page-25-1"></span>**7.4 Error notification**

job processing function. ⌋ ()

(SRS\_Eep\_12157, SRS\_Eep\_12124)

⌋ ()

Hint:

⌋ ()

supervision.

27 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-26-4"></span>**[SWS\_Eep\_00054]** ⌈In fast EEPROM mode, the Eep module shall read within one job processing cycle a number of bytes specified by the parameter

<span id="page-26-5"></span>**[SWS\_Eep\_00053]** ⌈For an Eep module driving an external EEPROM through SPI: The Eep's configuration shall be such that the value of the configuration parameter EepNormalReadBlockSize fits to the number of bytes that are readable in normal

<span id="page-26-6"></span>**[SWS\_Eep\_00055]** ⌈For an Eep module driving an external EEPROM through SPI: In fast EEPROM mode, the Eep module shall access the external EEPROM by usage of SPI channels that are configured for burst access to the SPI EEPROM. ⌋

<span id="page-26-7"></span>**[SWS\_Eep\_00073]** ⌈For an Eep module driving an external EEPROM through SPI: The Eep's configuration shall be such that the value of the configuration parameter EepFastReadBlockSize fits to the number of bytes that are readable in burst SPI

<span id="page-26-1"></span>**[SWS\_Eep\_00130]** ⌈The Eep module shall provide two different read modes:

<span id="page-26-2"></span>**[SWS\_Eep\_00132]** ⌈For an Eep module driving an external EEPROM: in case the external EEPROM does not support the burst mode, the Eep module shall accept a selection of fast read mode, but shall behave the same as in normal mode (don't care

<span id="page-26-3"></span>**[SWS\_Eep\_00051]** ⌈In normal EEPROM mode, the Eep module shall read within one job processing cycle a number of bytes specified by the parameter

EepNormalReadBlockSize. ⌋ (SRS\_Eep\_12157, SRS\_Eep\_12050)

SPI mode. ⌋ (SRS\_Eep\_12157, SRS\_Eep\_12124)

(SRS\_Eep\_12072, SRS\_Eep\_12124)

mode. ⌋ (SRS\_Eep\_12072, SRS\_Eep\_12124)

<span id="page-26-0"></span>**7.6 Processing of read jobs**

fast mode⌋ (SRS\_Eep\_12156)

of mode parameter). ⌋ (SRS\_Eep\_12156)

EepNormalReadBlockSize = 4

Resulting read pattern: 4-4-4-4-4-1

 EepFastReadBlockSize = 32 Number of bytes to read: 110

Required number of job processing cycles: 6

EepFastReadBlockSize. ⌋ (SRS\_Eep\_12072, SRS\_Eep\_12050)

Required number of job processing cycles: 4

Number of bytes to read: 21

normal mode

Example:

Example:

28 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

Resulting read pattern: 32-32-32-14

EepJobErrorNotification.⌋ ()

<span id="page-27-0"></span>**7.7 Processing of write jobs**

one step. ⌋ (SRS\_Eep\_12050)

 normal mode fast mode⌋ ()

mode parameter). ⌋ ()

Example:

EepNormalWriteBlockSize. ⌋ ()

Number of bytes to write: 4

Resulting write pattern: 1-1-1-1

EepNormalWriteBlockSize = 1

Required number of job processing cycles: 4

cycle.

the configuration parameter EepJobEndNotification. ⌋ ()

**[SWS\_Eep\_00058]** ⌈When a read job is finished successfully, the Eep module shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to MEMIF\_JOB\_OK. If configured, the Eep module shall call the notification defined in

<span id="page-27-1"></span>**[SWS\_Eep\_00068]** ⌈ When an error is detected during read job processing, the Eep module shall abort the job, shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to MEMIF\_JOB\_FAILED. If configured, the Eep module shall call the notification defined in the configuration parameter

**[SWS\_Eep\_00057]** ⌈The Eep module shall only write (and erase) as many bytes to the EEPROM as supported by the EEPROM hardware within one job processing

For internal EEPROMs, usually 1 data word can be written per time. Some external EEPROMs provide a RAM buffer (e.g. page buffer) that allows writing many bytes in

**[SWS\_Eep\_00134]** ⌈For the case of an Eep module driving an external EEPROM: if the external EEPROMs does not provide burst mode, the Eep module shall accept a selection of fast mode, but shall behave the same as in normal mode (don't care of

**[SWS\_Eep\_00097]** ⌈In normal EEPROM mode, the Eep module shall write (and erase) within one job processing cycle a number of bytes specified by the parameter

**[SWS\_Eep\_00133]** ⌈The Eep module shall provide two different write modes:

skip the programming of that

29 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

This feature is not mandatory but it depends on the EEPROM hardware manufacturer specification

**[SWS\_Eep\_00098]** ⌈In fast EEPROM mode, the Eep module shall write (and erase) within one job processing cycle a number of bytes specified by the parameter

**[SWS\_Eep\_00060]** ⌈If the value to be written to an EEPROM cell is already

cell if it is configured to do so through the configuration parameter

**[SWS\_Eep\_00059]** ⌈The Eep module shall erase an EEPROM cell before writing to

**[SWS\_Eep\_00063]** ⌈The Eep module shall preserve data of affected EEPROM cells by performing read – modify – write operations, if the number of bytes to be written are smaller than the erasable and/or writeable data units. ⌋ (SRS\_Eep\_00088,

**[SWS\_Eep\_00090]** ⌈The Eep module shall preserve data of affected EEPROM cells by performing read – modify – write operations, if the given parameters (EepromAddress and Length) do not align with the erasable/writeable data units. ⌋

**[SWS\_Eep\_00064]** ⌈The Eep module shall keep the number of read – modify – write

**[SWS\_Eep\_00219]** ⌈When a write job is finished successfully, the Eep module shall

MEMIF\_JOB\_OK. If configured, the Eep module shall call the notification defined in

**[SWS\_Eep\_00222]** ⌈When an error is detected during write job processing, the Eep module shall abort the job, shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to MEMIF\_JOB\_FAILED. If configured, the Eep module shall call the notification defined in the configuration parameter EepJobErrorNotification. ⌋

operations during writing a data block as small as possible. ⌋ (SRS\_Eep\_00092)

set the EEPROM state to MEMIF\_IDLE and shall set the job result to

the configuration parameter EepJobEndNotification. ⌋ ()

EepFastWriteBlockSize. ⌋ ()

EepFastWriteBlockSize = 16

Resulting write pattern: 16-16-16-7

EepWriteCycleReduction. ⌋ (SRS\_Eep\_00092)

Required number of job processing cycles: 4

contained in the EEPROM cell, the Eep module should<sup>1</sup>

it if this is not done automatically by the EEPROM hardware. ⌋ ()

Number of bytes to write: 55

Example:

SRS\_Eep\_00094)

()

 1

(SRS\_Eep\_00088, SRS\_Eep\_00094)

30 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

Note: The verification of data written to EEPROM is not done within the write job processing function. If this is required for a data block, the compare function has to be called after the write job has been finished. This optimizes write speed, because data verification (read back and comparing data after writing) is only done where

**[SWS\_Eep\_00069]** ⌈The Eep module shall erase only as many bytes to the EEPROM as supported by the EEPROM hardware within one job processing cycle. ⌋

**[SWS\_Eep\_00070]** ⌈The Eep module shall use block erase commands if supported by the EEPROM hardware and if the given parameters (EepromAddress and

**[SWS\_Eep\_00072]** ⌈The Eep module shall preserve the contents of affected EEPROM cells by using read – modify – write operations, if the given erase parameters (EepromAddress and Length) do not align with the erasable data

**[SWS\_Eep\_00220]** ⌈When an erase job is finished successfully, the Eep module

MEMIF\_JOB\_OK. If configured, the Eep module shall call the notification defined in

**[SWS\_Eep\_00223]** ⌈When an error is detected during erase job processing, the Eep module shall abort the job, shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to MEMIF\_JOB\_FAILED. If configured, the Eep module shall call the notification defined in the configuration parameter EepJobErrorNotification. ⌋

For processing of compare jobs, the following EEPROM mode related requirements are applicable: [SWS\\_Eep\\_00130,](#page-26-1) [SWS\\_Eep\\_00132,](#page-26-2) [SWS\\_Eep\\_00051,](#page-26-3)

**[SWS\_Eep\_00221]** ⌈When a compare job is finished successfully, the Eep module

MEMIF\_JOB\_OK. If configured, the Eep module shall call the notification defined in

shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to

the configuration parameter EepJobEndNotification. ⌋ ()

shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to

the configuration parameter EepJobEndNotification. ⌋ ()

Length) are aligned to erasable blocks. ⌋ (SRS\_Eep\_00089, SRS\_Eep\_00094)

required.

()

[SWS\\_Eep\\_00054.](#page-26-4)

(SRS\_Eep\_12050)

<span id="page-29-0"></span>**7.8 Processing of erase jobs**

units. ⌋ (SRS\_Eep\_00089, SRS\_Eep\_00094)

<span id="page-29-1"></span>**7.9 Processing of compare jobs**

31 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

**[SWS\_Eep\_00224]** ⌈When an error is detected during compare job processing, the Eep module shall abort the job, shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to MEMIF\_JOB\_FAILED. If configured, the Eep module shall call the notification defined in the configuration parameter

**[SWS\_Eep\_00075]** ⌈When it is detected during compare job processing that the compared data areas are not equal, the EEPROM driver shall abort the job, set the EEPROM state to MEMIF\_IDLE and the job result to MEMIF\_BLOCK\_INCONSISTENT. If configured, the callback function

For processing of compare jobs, the following read job requirements are applicable:

[SWS\\_Eep\\_00052,](#page-25-3) [SWS\\_Eep\\_00053,](#page-26-5) [SWS\\_Eep\\_00055,](#page-26-6) [SWS\\_Eep\\_00073.](#page-26-7)

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

EepJobErrorNotification. ⌋ ()

<span id="page-30-0"></span>**7.10Version check**

Eep\_JobErrorNotification shall be called. ⌋ ()

**Requirements only applicable for SPI EEPROM drivers:**

The contents of the initialization data structure are EEPROM

-- Size depends on target platform and EEPROM device.

32 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-31-0"></span>**8 API specification**

*Module Imported Type* Dem Dem\_EventIdType

Std\_Types Std\_ReturnType

*Name:* Eep\_ConfigType *Type:* Structure

*Range:* Implementation

*Name:* Eep\_AddressType

bits

*Range:* 8 / 16 / 32

Specific

the EEPROM driver.

certain EEPROM memory area.

to the address type Eep\_AddressType if necessary. ⌋ ()

<span id="page-31-3"></span><span id="page-31-2"></span>**8.2 Type definitions**

**8.2.1 Eep\_ConfigType**

**8.2.2 Eep\_AddressType**

**[SWS\_Eep\_00226]** ⌈

EEPROM device. ⌋ ()

*Type:* uint

**[SWS\_Eep\_00225]** ⌈

<span id="page-31-4"></span>⌋ ()

⌋ ()

MemIf MemIf\_JobResultType

In this chapter all types included from the following files are listed:

Dem\_EventStatusType

MemIf\_ModeType MemIf\_StatusType

Std\_VersionInfoType

⌋ (SRS\_BSW\_00335, SRS\_BSW\_00357, SRS\_BSW\_00377)

specific.

*Description:* This is the type of the external data structure containing the initialization data for

*Description:* Used as address offset from the configured EEPROM base address to access a

**[SWS\_Eep\_00113]** ⌈The type Eep\_AddressType shall have 0 as lower limit for each

**[SWS\_Eep\_00217]** ⌈The EEPROM module shall add a device specific base address

<span id="page-31-1"></span>**8.1 Imported types**

**[SWS\_Eep\_00138]** ⌈

-- Is the same type as Eep\_AddressType because of

EEPROM device.

arithmetic operations. Size depends on target platform and

33 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-32-0"></span>**8.2.3 Eep\_LengthType**

*Type:* uint *Range:* Same as

*Name:* Eep\_LengthType

<span id="page-32-2"></span><span id="page-32-1"></span>**8.3 Function definitions**

*Syntax:* void Eep\_Init(

)

None

(SRS\_BSW\_00101, SRS\_SPAL\_12057)

MEMIF\_JOB\_OK. ⌋ (SRS\_BSW\_00406)

configured default mode⌋ ()

<span id="page-32-3"></span>running operation. ⌋ ()

**8.3.2 Eep\_SetMode**

**[SWS\_Eep\_00144]** ⌈

*Service name:* Eep\_SetMode

*Description:* Service for EEPROM initialization.

Eep\_AddressType

*Description:* Specifies the number of bytes to read/write/erase/compare.

const Eep\_ConfigType\* ConfigPtr

**[SWS\_Eep\_00004]** ⌈The function Eep\_Init shall initialize all EEPROM relevant

**[SWS\_Eep\_00006]** ⌈After having finished the module initialization, the function Eep\_Init shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to

registers with the values of the structure referenced by the parameter ConfigPtr. ⌋

**[SWS\_Eep\_00044]** ⌈The function Eep\_Init shall set the EEPROM mode to the

**[SWS\_Eep\_00115]** ⌈The Eep's user shall not call the function Eep\_Init during a

*Parameters (in):* ConfigPtr Pointer to configuration set.

**[SWS\_Eep\_00227]** ⌈

⌋ ()

**8.3.1 Eep\_Init**

**[SWS\_Eep\_00143]** ⌈ *Service name:* Eep\_Init

*Service ID[hex]:* 0x00

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

34 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

**[SWS\_Eep\_00009]** ⌈The function Eep\_Read shall copy the given parameters, initiate

a read job, set the EEPROM status to MEMIF\_BUSY, set the job result to

*Syntax:* void Eep\_SetMode(

)

None

*Service ID[hex]:* 0x01

*Parameters (out):* None *Return value:* None

<span id="page-33-0"></span>a running operation. ⌋ ()

**8.3.3 Eep\_Read**

**[SWS\_Eep\_00145]** ⌈

*Service ID[hex]:* 0x02

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Service name:* Eep\_Read

*Syntax:* Std\_ReturnType Eep\_Read(

)

None

*Description:* Reads from EEPROM.

MEMIF\_JOB\_PENDING and return. ⌋ (SRS\_Eep\_00087)

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Description:* Sets the mode.

mode to the given mode parameter.

[SWS\\_Eep\\_00033.](#page-24-2) ⌋ (SRS\_Eep\_12156)

MemIf\_ModeType Mode

*Parameters (in):* Mode MEMIF\_MODE\_SLOW: Slow read access / normal SPI access.

**[SWS\_Eep\_00042]** ⌈The function Eep\_SetMode shall set the EEPROM operation

The function Eep\_SetMode checks the EEPROM state according to requirement

**[SWS\_Eep\_00116]** ⌈The Eep's user shall not call the function Eep\_SetMode during

EepromAddress Address offset in EEPROM (will be added to the EEPROM base

E\_NOT\_OK: read command has not been accepted

Eep\_AddressType EepromAddress,

address). Min.: 0

Length Number of bytes to read Min.: 1

*Parameters (out):* DataBufferPtr Pointer to destination data buffer in RAM *Return value:* Std\_ReturnType E\_OK: read command has been accepted

Max.: EEP\_SIZE - 1

Max.: EEP\_SIZE - EepromAddress

 uint8\* DataBufferPtr, Eep\_LengthType Length

MEMIF\_MODE\_FAST: Fast read access / SPI burst access.

35 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

**[SWS\_Eep\_00014]** ⌈The function Eep\_Write shall copy the given parameters, initiate

**[SWS\_Eep\_00013]** ⌈The Eep module shall execute the read job asynchronously within the Eep module's job processing function. During job processing the Eep module shall read a data block of size Length from EepromAddress + EEPROM

The function Eep\_Read checks the API parameters according to requirements

The function Eep\_Read checks the EEPROM state according to requirement

**[SWS\_Eep\_00117]** ⌈The Eep's user shall only call Eep\_Read after the Eep module

**[SWS\_Eep\_00118]** ⌈The Eep's user shall not call the function Eep\_Read during a

EepromAddress Address offset in EEPROM (will be added to the EEPROM base

E\_NOT\_OK: write command has not been accepted

This target address will be added to the EEPROM base address.

 Eep\_AddressType EepromAddress, const uint8\* DataBufferPtr,

> address). Min.: 0

DataBufferPtr Pointer to source data Length Number of bytes to write Min.: 1

*Return value:* Std\_ReturnType E\_OK: write command has been accepted

MEMIF\_JOB\_PENDING and return. ⌋ (SRS\_Eep\_00088)

a write job, set the EEPROM status to MEMIF\_BUSY, set the job result to

Max.: EEP\_SIZE - 1

Max.: EEP\_SIZE - EepromAddress

Eep\_LengthType Length

SWS\_Eep\_00016, SWS\_Eep\_00017, SWS\_Eep\_00018.

<span id="page-34-0"></span>running Eep module job (read/write/erase/compare). ⌋ ()

*Syntax:* Std\_ReturnType Eep\_Write(

)

None

*Description:* Writes to EEPROM.

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

base address to \*DataBufferPtr.

[SWS\\_Eep\\_00033.](#page-24-2) ⌋ (SRS\_Eep\_00087)

has been been initialized. ⌋ ()

**8.3.4 Eep\_Write**

**[SWS\_Eep\_00146]** ⌈

*Service ID[hex]:* 0x03

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Parameters (out):* None

*Service name:* Eep\_Write

36 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

**[SWS\_Eep\_00020]** ⌈The Eep module shall execute the erase job asynchronously within the Eep module's job processing function. The Eep module shall erase an

**[SWS\_Eep\_00015]** ⌈The Eep module shall execute the write job asynchronously within the Eep module's job processing function. During job processing the Eep

The function Eep\_Write checks the API parameters according to requirements

SWS\_Eep\_00016, SWS\_Eep\_00017, SWS\_Eep\_00018.

<span id="page-35-0"></span>during a running Eep module job (read/write/erase/compare). ⌋ ()

Eep\_LengthType Length

Eep\_AddressType EepromAddress,

EepromAddress Start address in EEPROM Min.: 0

Length Number of bytes to erase Min.: 1

*Return value:* Std\_ReturnType E\_OK: erase command has been accepted

**[SWS\_Eep\_00019]** ⌈The function Eep\_Erase shall copy the given parameters, initiate an erase job, set the EEPROM status to MEMIF\_BUSY, set the job result to

Max.: EEP\_SIZE - 1

Max.: EEP\_SIZE - EepromAddress

This address will be added to the EEPROM base address.

E\_NOT\_OK: erase command has not been accepted

+ EEPROM base address.

**8.3.5 Eep\_Erase**

**[SWS\_Eep\_00147]** ⌈

*Service ID[hex]:* 0x04

*Parameters (out):* None

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Service name:* Eep\_Erase

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

[SWS\\_Eep\\_00033.](#page-24-2) ⌋ (SRS\_Eep\_00088)

after the Eep module has been initialized. ⌋ ()

*Syntax:* Std\_ReturnType Eep\_Erase(

)

None

*Description:* Service for erasing EEPROM sections.

MEMIF\_JOB\_PENDING and return. ⌋ (SRS\_Eep\_00089)

module shall write a data block of size Length from \*DataBufferPtr to EepromAddress

The function Eep\_Write checks the EEPROM state according to requirement

**[SWS\_Eep\_00119]** ⌈The Eep module's user shall only call the function Eep\_Write

**[SWS\_Eep\_00120]** ⌈The Eep module's user shall not call the function Eep\_Write

37 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

**[SWS\_Eep\_00026]** ⌈The Eep module shall execute the compare job asynchronously

within the Eep module's job processing function. During job processing the Eep

EEPROM block starting from EepromAddress + EEPROM base address of size

The function Eep\_Erase checks the API parameters according to requirements

The function Eep\_Erase checks the EEPROM state according to requirement

**[SWS\_Eep\_00121]** ⌈The Eep module's user shall only call the function Eep\_Erase

**[SWS\_Eep\_00122]** ⌈The Eep module's user shall not call the function Eep\_Erase

EepromAddress Address offset in EEPROM (will be added to the EEPROM base

This target address will be added to the EEPROM base address.

E\_NOT\_OK: compare command has not been accepted

 Eep\_AddressType EepromAddress, const uint8\* DataBufferPtr,

> address). Min.: 0

Length Number of bytes to compare Min.: 1

*Return value:* Std\_ReturnType E\_OK: compare command has been accepted

Max.: EEP\_SIZE - 1

DataBufferPtr Pointer to data buffer (compare data)

*Description:* Compares a data block in EEPROM with an EEPROM block in the memory.

**[SWS\_Eep\_00025]** ⌈The function Eep\_Compare shall copy the given parameters, initiate a compare job, set the EEPROM status to MEMIF\_BUSY, set the job result to

Max.: EEP\_SIZE - EepromAddress

Eep\_LengthType Length

SWS\_Eep\_00016, SWS\_Eep\_00017, SWS\_Eep\_00018.

<span id="page-36-0"></span>during a running Eep job (read/write/erase/compare). ⌋ ()

*Syntax:* Std\_ReturnType Eep\_Compare(

[SWS\\_Eep\\_00033.](#page-24-2) ⌋ (SRS\_Eep\_00089)

**8.3.6 Eep\_Compare**

**[SWS\_Eep\_00148]** ⌈

*Service ID[hex]:* 0x05

*Parameters (in):*

*Parameters (inout):*

⌋ ()

*Parameters (out):* None

*Service name:* Eep\_Compare

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

)

None

MEMIF\_JOB\_PENDING and return. ⌋ (SRS\_Eep\_12091)

after the Eep module has been initialized. ⌋ ()

Length.

38 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

**[SWS\_Eep\_00027]** ⌈The function Eep\_Cancel shall set the EEP module state to

**[SWS\_Eep\_00215]** ⌈The function Eep\_Cancel shall cancel an ongoing EEPROM

**[SWS\_Eep\_00021]** ⌈The function Eep\_Cancel shall abort a running job

synchronously so that directly after returning from this function a new job can be

ongoing in the hardware device (hence it is asynchronous w.r.t. the hardware).

Note: The function Eep\_Cancel is synchronous in its behavior but at the same time asynchronous w.r.t. the underlying hardware. The job of the Eep\_Cancel function (i.e. make the module ready for a new job request) is finished when it returns to the caller (hence it is synchronous), but on the other hand e.g. an erase job might still be

module shall compare the EEPROM data block at EepromAddress + EEPROM base address of size Length with the data block at \*DataBufferPtr of the same length.

The service Eep\_Compare checks the API parameters according to requirements

**[SWS\_Eep\_00123]** ⌈The Eep module's user shall only call the function

The service Eep\_Compare checks the EEPROM state according to requirement

**[SWS\_Eep\_00124]** ⌈The Eep module's user shall not call the function Eep\_Compare

SWS\_Eep\_00016, SWS\_Eep\_00017, SWS\_Eep\_00018.

Eep\_Compare after the Eep module has been initialized. ⌋ ()

<span id="page-37-0"></span>during a running Eep job (read/write/erase/compare). ⌋ ()

[SWS\\_Eep\\_00033.](#page-24-2) ⌋ (SRS\_Eep\_12091)

**8.3.7 Eep\_Cancel**

**[SWS\_Eep\_00149]** ⌈

*Service ID[hex]:* 0x06

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

*Service name:* Eep\_Cancel

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Syntax:* void Eep\_Cancel(

)

None

*Description:* Cancels a running job.

MEMIF\_IDLE. ⌋ (SRS\_Eep\_00090)

read, write, erase or compare job. ⌋ (SRS\_Eep\_00090)

requested by the upper layer. ⌋ (SRS\_Eep\_00090)

void

39 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

**[SWS\_Eep\_00029]** ⌈The function Eep\_GetStatus shall return the EEPROM status

**[SWS\_Eep\_00216]** ⌈If configured, Eep\_Cancel shall call the error notification

the cancelation of a job. ⌋ (SRS\_Eep\_00090)

(SRS\_Eep\_00090)

function defined in EepJobErrorNotification in order to inform the caller about

**[SWS\_Eep\_00028]** ⌈The function Eep\_Cancel shall set the job result to MEMIF\_JOB\_CANCELED if the job result currently has the value MEMIF\_JOB\_PENDING. Otherwise it shall leave the job result unchanged. ⌋

<span id="page-38-1"></span>**[SWS\_Eep\_00136]** ⌈The Eep module's user shall not call the Eep\_Cancel()

[SWS\\_Eep\\_00136](#page-38-1) can be achieved by one of the following scheduling configurations: Possibility 1: the job functions of the NVRAM manager and the EEPROM

Note: The states and data of the affected EEPROM cells will be undefined when

Canceling any job on-going with the service Eep\_Cancel in an external EEPROM

Possibility 2: the task that calls the Eep\_MainFunction function cannot be

driver are synchronized (e.g. called sequentially within one task)

canceling an ongoing write or erase job with the function Eep\_Cancel.

Only the NVRAM Manager is authorized to use the function Eep\_Cancel.

*Return value:* MemIf\_StatusType See document [3]

function during a running Eep\_MainFunction() function.

preempted by another task. ⌋ ()

<span id="page-38-0"></span>device might set this one in a blocking state.

void

*Syntax:* MemIf\_StatusType Eep\_GetStatus(

**8.3.8 Eep\_GetStatus**

**[SWS\_Eep\_00150]** ⌈

*Service ID[hex]:* 0x07

*Parameters (out):* None

*Parameters (inout):*

⌋ ()

*Service name:* Eep\_GetStatus

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

)

None

*Description:* Returns the EEPROM status.

synchronously. ⌋ (SRS\_SPAL\_00157, SRS\_Eep\_00091)

40 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-39-0"></span>**8.3.9 Eep\_GetJobResult**

*Service name:* Eep\_GetJobResult

)

None

void

*Syntax:* MemIf\_JobResultType Eep\_GetJobResult(

*Description:* This service returns the result of the last job.

*Return value:* MemIf\_JobResultType See document [3]

<span id="page-39-1"></span>EEPROM driver overwrites the job result with MEMIF\_JOB\_PENDING.

Std\_VersionInfoType\* versioninfo

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

**[SWS\_Eep\_00239]** ⌈If development error detection for the module Eep is enabled, and if the function Eep\_GetVersionInfo is called with a NULL Pointer, the function Eep\_GetVersionInfo shall raise the development error EEP\_E\_PARAM\_POINTER, otherwise (if no development error detection is enabled) it shall return without any

*Description:* Service to get the version information of this module.

**[SWS\_Eep\_00024]** ⌈The function Eep\_GetJobResult shall synchronously return the result of the last job that has been accepted by the Eep module. ⌋ (SRS\_SPAL\_00157)

The services read/write/compare/erase share the same job status. Only the result of the last accepted job can be queried. Every new job that has been accepted by the

**[SWS\_Eep\_00151]** ⌈

*Service ID[hex]:* 0x08

*Parameters (out):* None

**8.3.10 Eep\_GetVersionInfo**

*Service name:* Eep\_GetVersionInfo

)

None

*Syntax:* void Eep\_GetVersionInfo(

**[SWS\_Eep\_00152]** ⌈

*Service ID[hex]:* 0x0a

*Return value:* None

*Parameters (inout):*

action. ⌋ ()

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

<span id="page-39-2"></span>**8.4 Callback notifications**

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

41 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

This chapter lists all functions provided by the Eep module to lower layer modules.

Sequences that will be used.

<span id="page-40-0"></span>**8.5 Scheduled functions**

**8.5.1 Eep\_MainFunction**

**[SWS\_Eep\_00153]** ⌈

*Service ID[hex]:* 0x09

currently pending.

underlying hardware. ⌋ ()

⌋ ()

<span id="page-40-1"></span>Basic Software Module Scheduler.

*Service name:* Eep\_MainFunction

)

*Syntax:* void Eep\_MainFunction( void

*Description:* Service to perform the processing of the EEPROM jobs (read/write/erase/compare) .

of the EEPROM read, write, erase and compare jobs. ⌋ (SRS\_Eep\_12047)

function Eep\_MainFunction cyclically until the job is finished. ⌋ ()

**SPI Handler/Driver specification requirements.**⌋ **()**

The EEPROM Driver is specified for either an internal microcontroller peripheral or an SPI external device. In the first case, the module belongs to the lowest layer of AUTOSAR Software Architecture hence this module specification has not identified any callback functions. In the second case, the module belongs to the ECU abstraction layer of AUTOSAR Software Architecture hence this module should provide callback notifications according to the SPI Handler/Driver specification requirements but those can not be specified here because they depend on module detailed design. That means, they depend on number of SPI Jobs and SPI

**[SWS\_Eep\_00137]** ⌈ **In case the Eep module support an SPI external device, the Eep module shall provide additional callback notifications according to the** 

This chapter lists all functions provided by the Eep module and called directly by the

**[SWS\_Eep\_00030]** ⌈The function Eep\_MainFunction shall perform the processing

**[SWS\_Eep\_00031]** ⌈When a job has been initiated, the Eep's user shall call the

Note: The function Eep\_MainFunction may also be called cyclically if no job is

**[SWS\_Eep\_00084]** ⌈The configuration parameter EepJobCallCycle (see [ECUC\\_Eep\\_00170\)](#page-52-0) shall be used for internal timing of the EEPROM driver (deadline monitoring, write and erase timing etc.) if needed by the implementation and/or the

42 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

**[SWS\_Eep\_00238]** ⌈The function Eep\_MainFunction shall check whether the expected maximum read / compare time (see note below) has been exceeded. If this

is the case, the function Eep\_MainFunction shall raise the runtime error

**[SWS\_Eep\_00032]** ⌈The function Eep\_MainFunction shall return without action if

**[SWS\_Eep\_00204]** ⌈The function Eep\_MainFunction shall set the job result to MEMIF\_JOB\_FAILED and report the error code EEP\_E\_ERASE\_FAILED to the DEM

**[SWS\_Eep\_00205]** ⌈The function Eep\_MainFunction shall set the job result to MEMIF\_JOB\_FAILED and report the error code EEP\_E\_WRITE\_FAILED to the DEM

**[SWS\_Eep\_00206]** ⌈The function Eep\_MainFunction shall set the job result to MEMIF\_JOB\_FAILED and report the error code EEP\_E\_READ\_FAILED to the DEM if

**[SWS\_Eep\_00207]** ⌈The function Eep\_MainFunction shall set the job result to MEMIF\_JOB\_FAILED and report the error code EEP\_E\_COMPARE\_FAILED to the

**[SWS\_Eep\_00235]** ⌈The function Eep\_MainFunction shall provide a timeout monitoring for the currently running job. That is it shall supervise the deadline of the

**[SWS\_Eep\_00236]** ⌈The function Eep\_MainFunction shall check whether the configured maximum erase time (see [ECUC\\_Eep\\_00178](#page-58-0) EepEraseTime) has been exceeded. If this is the case, the function Eep\_MainFunction shall raise the

**[SWS\_Eep\_00237]** ⌈The function Eep\_MainFunction shall check whether the expected maximum write time (see note below) has been exceeded. If this is the case, the function Eep\_MainFunction shall raise the runtime error

Note: The expected maximum write time depends on the current mode of the Eep module (see SWS\_Eep\_00144), the configured number of bytes to write in this mode

(see [ECUC\\_Eep\\_00174](#page-54-0) and [ECUC\\_Eep\\_00169](#page-52-1) respectively), the size of a EEPROM write data unit (see [ECUC\\_Eep\\_00186\)](#page-60-1) and last the maximum time to write one data unit (see [ECUC\\_Eep\\_00185\)](#page-60-2). The number of bytes to write divided by the size of one EEPROM data unit yields the number of data units to write in one cycle. This multiplied with the maximum write time for one EEPROM data unit gives

no job is pending. ⌋ (SRS\_Eep\_12047)

read / compare / erase or write job. ⌋ ()

runtime error EEP\_E\_TIMEOUT. ⌋ ()

the expected maximum write time.

EEP\_E\_TIMEOUT. ⌋ ()

EEP\_E\_TIMEOUT. ⌋ ()

if an EEPROM erase job fails due to a hardware error. ⌋ ()

if an EEPROM write job fails due to a hardware error. ⌋ ()

an EEPROM read job fails due to a hardware error. ⌋ ()

DEM if an EEPROM compare job fails due to a hardware error. ⌋ ()

43 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

**[SWS\_Eep\_00047]** ⌈If a callback function is being configured at post build time, the initialization data structure Eep\_ConfigType shall contain a corresponding function

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The name of these interfaces is not

Note: There are currently no published parameters standardized for read / compare timings; these are difficult to standardize as they mostly depend on whether the EEPROM device is internal or external e.g. connected via SPI. Depending on the exact configuration being used, the implementation may use vendor-specific parameters similar as described for write jobs above. The configured number of bytes to read (and to compare) is coupled to the expected read / compare times

<span id="page-42-1"></span>This chapter lists all functions the Eep module requires from other modules.

This chapter defines all interfaces which are required to fulfill the core functionality of

Dem\_SetEventStatus Called by SW-Cs or BSW modules to report monitor status information

Det\_ReportRuntimeError Service to report runtime errors. If a callout has been configured then

This chapter defines all interfaces which are required to fulfill an optional functionality

ignore the return value.

this callout shall be called.

to the Dem. BSW modules calling Dem\_SetEventStatus can safely

which should be supervised by the Eep\_MainFunction.

<span id="page-42-0"></span>**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

*API function Description*

the module.

<span id="page-42-2"></span>⌋ ()

<span id="page-42-3"></span>⌋ ()

**[SWS\_Eep\_00154]** ⌈

**8.6.2 Optional Interfaces**

of EEPROM Driver module.

*API function Description*

**8.6.3 Configurable interfaces**

fixed because they are configurable.

pointer. ⌋ (SRS\_SPAL\_12056, SRS\_SPAL\_00157)

Det\_ReportError Service to report development errors.

**[SWS\_Eep\_00155]** ⌈

44 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Description:* This callback function provided by the module user is called when a job has been

**[SWS\_Eep\_00126]** ⌈The callback function defined in the configuration parameter

**[SWS\_Eep\_00046]** ⌈The Eep module shall call the callback function defined in the configuration parameter EepJobErrorNotification when a job has been canceled or

**[SWS\_Eep\_00049]** ⌈Notification callback functions are configurable through their corresponding configuration parameters. If no callback function is configured, there

Note: The EEP implementation needs to be able to cope with the use case that post build configuration does not specify a callback, in case no notification is required. This may internally be realized by setting the callback function pointer in the

**[SWS\_Eep\_00045]** ⌈The Eep module shall call the callback function defined in the configuration parameter EepJobEndNotification when a job has been completed with

Compare finished & data blocks are equal⌋ (SRS\_SPAL\_00157)

shall be no asynchronous notification. ⌋ (SRS\_SPAL\_12056)

initialization data structure to null.

**8.6.3.1 End Job Notification**

 Read finished & OK Write finished & OK Erase finished & OK

*Service name:* Eep\_JobEndNotification

)

None

*Sync/Async:* Synchronous *Reentrancy:* Don't care *Parameters (in):* None

**8.6.3.2 Error Job Notification**

aborted with negative result: Read aborted

> Write aborted or failed Erase aborted or failed

*Parameters (out):* None *Return value:* None

*Syntax:* void Eep\_JobEndNotification( void

completed with a positive result.

EepJobEndNotification shall be callable on interrupt level. ⌋ ()

a positive result:

**[SWS\_Eep\_00157]** ⌈

*Parameters (inout):*

⌋ ()

45 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

Compare aborted or data blocks are not equal. ⌋ (SRS\_SPAL\_00157)

*Description:* This callback function provided by the module user is called when a job has been

**[SWS\_Eep\_00127]** ⌈The callback function defined in the configuration parameter

canceled or finished with negative result.

EepJobErrorNotification shall be callable on interrupt level. ⌋ ()

**[SWS\_Eep\_00158]** ⌈

*Parameters (inout):*

⌋ ()

*Service name:* Eep\_JobErrorNotification

)

None

*Sync/Async:* Synchronous *Reentrancy:* Don't care *Parameters (in):* None

*Parameters (out):* None *Return value:* None

void

*Syntax:* void Eep\_JobErrorNotification(

> «module» Eep

46 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-45-0"></span>**9 Sequence diagrams**

«module» EcuM

<span id="page-45-2"></span>**9.2 Read/write/erase/compare**

may vary.

Eep\_Init(const Eep\_ConfigType\*)

Eep\_Init()

**Figure 2**

The following sequence diagram shows the write function as an example. The sequence for read, compare and erase is the same, only the processed block sizes

<span id="page-45-1"></span>**9.1 Initialization**

Description:

Description:

Description: Writing of data unit n completed. Set EEPROM state to MEMIF\_IDLE. Set job result to MEMIF\_JOB\_OK Call Job End Notification (if

configured)

Check and store job data. Set EEPROM state to MEMIF\_BUSY. Set job result to MEMIF\_JOB\_PENDING

Job processing (writing to EEPROM) is done asynchronously. Data unit by data unit is written to EEPROM (e.g. 1 byte every 10 ms, both depending on EEPROM hardware).

«module» Eep

«module» E a

> Eep\_Write(Std\_ReturnType, Eep\_AddressType, const uint8\*, Eep\_LengthType)

> > Eep\_Write()

Ea\_JobEndNotification()

Ea\_JobEndNotification()

47 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

«module» NvM

uint8\*)

Ea\_Write(Std\_ReturnType, uint16, const

Ea\_Write()

NvM\_JobEndNotification() NvM\_JobEndNotification()

Eep\_MainFunction()

**Figure 3**

Eep\_MainFunction() Eep\_MainFunction() Eep\_MainFunction() Eep\_MainFunction() Eep\_MainFunction() Eep\_MainFunction() Eep\_MainFunction()

BSW Task (OS task or cyclic call)

«module» Eep

Description:

Description:

Description:

The running job is canceled. The canceling is performed synchronously. EEPROM state = MEMIF\_IDLE Job result = MEMIF\_JOB\_CANCELED

A read/write/erase/compare job is running EEPROM state = MEMIF\_BUSY Job result = MEMIF\_JOB\_PENDING

On return from Eep\_Cancel(), a new job (e.g. writing crash data) can be started

48 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-47-0"></span>**9.3 Cancelation of a running job**

Ea\_Cancel()

Ea\_Cancel()

Ea\_Write()

Ea\_Write(Std\_ReturnType, uint16, const

«module» E a

> Eep\_Cancel() Eep\_Cancel()

Eep\_Write(Std\_ReturnType, Eep\_AddressType, const uint8\*, Eep\_LengthType)

Eep\_Write()

**Figure 4**

«module» NvM

uint8\*)

49 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-48-0"></span>**10 Configuration specification**

For details refer to the chapter 10.1 "Introduction to configuration specification" in

<span id="page-48-1"></span>**10.1How to read this chapter**

*SWS\_BSWGeneral.*

50 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Link time* --

<span id="page-49-0"></span>**10.2Containers and configuration parameters**

*SWS Item* **ECUC\_Eep\_00205 :** 

*Module Name Eep*

*Post-Build Variant Support* true

EepInitConfiguration 1

EepPublishedInformation 1

*SWS Item* **ECUC\_Eep\_00085 :** 

*SWS Item* **ECUC\_Eep\_00188 :**  *Name* EepDevErrorDetect

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* EepGeneral

*Parent Container* EepGeneral

**10.2.1 Eep**

*Module Description* 

*Included Containers* 

<span id="page-49-2"></span>**10.2.2 EepGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

The following chapters summarize all configuration parameters. The detailed meanings of the parameters are described in Chapter [7](#page-20-0) and Chapter [8.](#page-31-0) Further

> Configuration of the Eep (internal or external EEPROM driver) module. Its multiplicity describes the number of EEPROM drivers present, so there will be one container for each EEPROM driver in the ECUC template.

> > EEPROM driver. These parameters are always pre-compile.

Note that these parameters do not have any configuration

Container for runtime configuration parameters of the

Additional published parameters not covered by

class setting, since they are published information.

When no EEPROM driver is present then the multiplicity is 0.

Implementation Type: Eep\_ConfigType.

CommonPublishedInformation container.

<span id="page-49-1"></span>hardware / implementation specific parameters can be added if necessary.

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

EepGeneral 1 Container for general configuration parameters of the

EEPROM driver.

*Description* Container for general configuration parameters of the EEPROM driver. These parameters are always pre-compile.

*Description* Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

*Container Name Multiplicity Scope / Dependency* 

51 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Description* Switches to activate or deactivate write cycle reduction (EEPROM value is read and compared before being overwritten).

*Post-build time* --

present it shall have the Id 0.

<span id="page-50-0"></span>*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

peripherals.

version information.

*Value Configuration Class Pre-compile time* X All Variants

true: Version info API enabled. false: Version info API disabled.

*Link time* -- *Post-build time* --

*Description* Specifies the InstanceId of this module instance. If only one instance is

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Switches to activate or deactivate interrupt controlled job processing.

*Link time* -- *Post-build time* --

*Description* Pre-processor switch to enable / disable the API to read out the modules

true: Interrupt controlled job processing enabled. false: Interrupt controlled job processing disabled.

dependency: Usually, this is only supported by some internal EEPROM

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EepGeneral

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 0 .. 254 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Eep\_00163 :**  *Name* EepUseInterrupts *Parent Container* EepGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Eep\_00164 :**  *Name* EepVersionInfoApi *Parent Container* EepGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Eep\_00165 :**  *Name* EepWriteCycleReduction

*SWS Item* **ECUC\_Eep\_00189 :**  *Name* EepDriverIndex *Parent Container* EepGeneral

(fast read access / SPI burst access).

52 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Range* MEMIF\_MODE\_FAST The driver is working in fast mode

true: Write cycle reduction enabled. false: Write cycle reduction disabled.

*Link time* -- *Post-build time* --

Implementation Type: Eep\_ConfigType.

Implementation Type: Eep\_AddressType.

*Post-build time* X VARIANT-POST-BUILD

MEMIF\_MODE\_SLOW The driver is working in slow mode.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Description* This parameter is the EEPROM device base address.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This parameter is the default EEPROM device mode after initialization.

*Link time* --

Implementation Type: MemIf\_ModeType.

<span id="page-51-1"></span>Container for runtime configuration parameters of the EEPROM driver.

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Default value* false *Post-Build Variant Value* false

<span id="page-51-0"></span>**10.2.3 EepInitConfiguration**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eep\_00167 :**  *Name* EepDefaultMode *Parent Container* EepInitConfiguration

*Type* EcucEnumerationParamDef

*Default value* MEMIF\_MODE\_SLOW

*SWS Item* **ECUC\_Eep\_00039 :**  *Container Name* EepInitConfiguration

*SWS Item* **ECUC\_Eep\_00166 :**  *Name* EepBaseAddress *Parent Container* EepInitConfiguration

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

53 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Scope /* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

scope: local

*SWS Item* **ECUC\_Eep\_00168 :**  *Name* EepFastReadBlockSize *Parent Container* EepInitConfiguration

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Eep\_00169 :**  *Name* EepFastWriteBlockSize *Parent Container* EepInitConfiguration

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Eep\_00170 :**  *Name* EepJobCallCycle *Parent Container* EepInitConfiguration

*Type* EcucFloatParamDef

*Description* Number of bytes read within one job processing cycle in fast mode. If the

same value as EepNormalReadBlockSize. Implementation Type: Eep\_LengthType.

*Description* Number of bytes written within one job processing cycle in fast mode. If the

same value as EepNormalWriteBlockSize. Implementation Type: Eep\_LengthType.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Call cycle time of the EEPROM driver's main function. Unit: [s]

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

<span id="page-52-0"></span>mode capability).

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

hardware does not support burst mode this parameter shall be set to the

hardware does not support burst mode this parameter shall be set to the

dependency: This parameter is optional and only available if the hardware allows writing several bytes in one step (e.g. external EEPROMs with burst

<span id="page-52-1"></span>*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Dependency* 

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Description* This parameter is a reference to a callback function for positive job result

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This parameter is a reference to a callback function for negative job result

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* --

*SWS Item* **ECUC\_Eep\_00173 :**  *Name* EepNormalReadBlockSize *Parent Container* EepInitConfiguration

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*SWS Item* **ECUC\_Eep\_00172 :**  *Name* EepJobErrorNotification *Parent Container* EepInitConfiguration

*Type* EcucFunctionNameDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Eep\_00171 :**  *Name* EepJobEndNotification *Parent Container* EepInitConfiguration

*Type* EcucFunctionNameDef

(see EEP045).

(see EEP046).

54 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Description* Number of bytes read within one job processing cycle in normal mode. Implementation Type: Eep\_LengthType.

55 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* EepSize

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Included Containers* 

s

EepDemEventParameterRef

EepExternalDriver 0..1

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eep\_00174 :**  *Name* EepNormalWriteBlockSize *Parent Container* EepInitConfiguration

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Eep\_00175 :** 

*Parent Container* EepInitConfiguration

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Container Name Multiplicity Scope / Dependency* 

0..1

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This parameter is the used size of EEPROM device in bytes.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

references.

Implementation Type: Eep\_LengthType.

allows configuration.

*Description* Number of bytes written within one job processing cycle in normal mode. Implementation Type: Eep\_LengthType.

<span id="page-54-0"></span>*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-specific error

This container is present for external EEPROM drivers only. Internal EEPROM drivers do not use the parameter listed in this container, hence its multiplicity is 0 for internal drivers.

dependency: This parameter is optional and only available if the hardware

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

error occurs. The EventId is taken from the referenced

56 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Description* Reference to the DemEventParameter which shall be issued when the error "EEPROM read failed (HW)" has occurred.

<span id="page-55-0"></span>**10.2.4 EepDemEventParameterRefs**

*Description* 

*Class* 

*Class* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Post-Build Variant* true

*SWS Item* **ECUC\_Eep\_00203 :**  *Name* EEP\_E\_READ\_FAILED *Parent Container* EepDemEventParameterRefs

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*SWS Item* **ECUC\_Eep\_00201 :**  *Name* EEP\_E\_ERASE\_FAILED *Parent Container* EepDemEventParameterRefs

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*SWS Item* **ECUC\_Eep\_00200 :** 

*SWS Item* **ECUC\_Eep\_00204 :** 

*Name* EEP\_E\_COMPARE\_FAILED *Parent Container* EepDemEventParameterRefs

*Container Name* EepDemEventParameterRefs

specific error references.

*Type* Symbolic name reference to [ DemEventParameter ]

*Type* Symbolic name reference to [ DemEventParameter ]

*Type* Symbolic name reference to [ DemEventParameter ]

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Reference to the DemEventParameter which shall be issued when the

error "EEPROM erase failed (HW)" has occurred.

*Description* Reference to the DemEventParameter which shall be issued when the

error "EEPROM compare failed (HW)" has occurred.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

This container is present for external EEPROM drivers only. Internal EEPROM drivers do not use the parameter listed in this container, hence

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Type* Symbolic name reference to [ DemEventParameter ]

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

its multiplicity is 0 for internal drivers.

*Description* Reference to SPI sequence (required for external EEPROM drivers).

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Type* Symbolic name reference to [ SpiSequence ]

*Description* Reference to the DemEventParameter which shall be issued when the

error "EEPROM write failed (HW)" has occurred.

57 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Multiplicity* 

*Class* 

*Class* 

*Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eep\_00190 :**  *Container Name* EepExternalDriver

*SWS Item* **ECUC\_Eep\_00176 :**  *Name* EepSpiReference *Parent Container* EepExternalDriver

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*No Included Containers* 

<span id="page-56-0"></span>**10.2.5 EepExternalDriver**

*Configuration Parameters* 

*Multiplicity* 1..\*

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Description* 

*Class* 

*SWS Item* **ECUC\_Eep\_00202 :**  *Name* EEP\_E\_WRITE\_FAILED *Parent Container* EepDemEventParameterRefs

*Post-build time* X VARIANT-POST-BUILD

**[SWS\_Eep\_00094]** ⌈In case of an external SPI EEPROM device, the following parameters shall also be located or referenced (according to the configuration methodology) in the external data structure of type Eep\_ConfigType (see [ECUC\\_Eep\\_00039](#page-51-1)). They shall be used as API parameters for accessing the SPI Handler/Driver API services. The symbolic names for those parameters are

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

<span id="page-57-5"></span>**[SWS\_Eep\_00095]** ⌈In case of an external SPI EEPROM device, the following parameters shall be published additionally in the module's description file (see

 All SPI channels that are required for EEPROM access (read, write, erase) Those channels shall be linked to construct SPI jobs that are linked with chip

Those jobs shall be assigned to SPI sequences to be scheduled for SPI

A complete list of required parameters is specified in the SPI Handler/Driver Software

selected handling. This depends on the specific EEPROM device.

published in the module's description file (see [SWS\\_Eep\\_00095\)](#page-57-5).

All required SPI jobs ⌋ (SRS\_BSW\_00390, SRS\_BSW\_00398)

*Scope / Dependency* scope: local

<span id="page-57-0"></span>**10.2.6 SPI specific extension**

 All required SPI channels All required SPI sequences

<span id="page-57-2"></span><span id="page-57-1"></span>**10.3Published parameters**

<span id="page-57-3"></span>**10.3.2 SPI specific extension**

**10.3.1 Basic subset**

transfer

<span id="page-57-4"></span>Specification. ⌋ (SRS\_BSW\_00390, SRS\_BSW\_00402)

**10.3.3 EepPublishedInformation**

*SWS Item* **ECUC\_Eep\_00111 :**  *Container Name* EepPublishedInformation

EEP038):

*No Included Containers* 

58 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

Additional published parameters not covered by

Note that these parameters do not have any configuration class setting,

CommonPublishedInformation container.

*Description* Specified maximum number of write cycles under worst case conditions of specific EEPROM hardware (e.g. +90°C)

since they are published information.

59 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Description* 

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eep\_00177 :**  *Name* EepAllowedWriteCycles *Parent Container* EepPublishedInformation

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

<span id="page-58-0"></span>*SWS Item* **ECUC\_Eep\_00178 :**  *Name* EepEraseTime

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Eep\_00179 :**  *Name* EepEraseUnitSize *Parent Container* EepPublishedInformation

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Eep\_00180 :**  *Name* EepEraseValue

*Parent Container* EepPublishedInformation

*Type* EcucIntegerParamDef

*Description* Value of an erased EEPROM cell.

*Parent Container* EepPublishedInformation

*Value Configuration Class Published Information* X All Variants

*Description* Maximum time for erasing one EEPROM data unit.

*Value Configuration Class Published Information* X All Variants

*Value Configuration Class Published Information* X All Variants

*Value Configuration Class Published Information* X All Variants

*Description* Size of smallest erasable EEPROM data unit in bytes.

60 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

Implementation Type: Eep\_LengthType.

*Description* Number of erase cycles specified for the EEP device (usually given in the

*SWS Item* **ECUC\_Eep\_00181 :**  *Name* EepMinimumAddressType *Parent Container* EepPublishedInformation

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Eep\_00182 :**  *Name* EepMinimumLengthType *Parent Container* EepPublishedInformation

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Eep\_00183 :**  *Name* EepReadUnitSize

*Parent Container* EepPublishedInformation

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Eep\_00187 :**  *Name* EepSpecifiedEraseCycles *Parent Container* EepPublishedInformation

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Eep\_00184 :** 

*Parent Container* EepPublishedInformation *Description* Total size of EEPROM in bytes.

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Scope / Dependency* scope: local

*Name* EepTotalSize

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Description* Minimum expected size of Eep\_AddressType.

*Value Configuration Class Published Information* X All Variants

*Description* Minimum expected size of Eep\_LengthType.

*Value Configuration Class Published Information* X All Variants

*Value Configuration Class Published Information* X All Variants

device data sheet).

*Value Configuration Class Published Information* X All Variants

*Description* Size of smallest readable EEPROM data unit in bytes.

61 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

The example assumes a certain fixed format and order of SPI commands to read from the external EEPROM device. The SPI API functions have been chosen for operating this exemplary device in order to demonstrate the basic principles of SPI bus interaction. When implementing a driver for a real-life device, the sequence of operation will most likely differ. The detailed selection of SPI API functions and

*Range* 0 .. 4294967295

*Scope / Dependency* scope: local

<span id="page-60-2"></span>*SWS Item* **ECUC\_Eep\_00185 :**  *Name* EepWriteTime

*Type* EcucFloatParamDef

<span id="page-60-1"></span>*SWS Item* **ECUC\_Eep\_00186 :**  *Name* EepWriteUnitSize

*Parent Container* EepPublishedInformation

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

implementation and configuration example is given:

Configure and perform an SPI read command.

*Parent Container* EepPublishedInformation

*Value Configuration Class Published Information* X All Variants

*Description* Maximum time for writing one EEPROM data unit.

*Value Configuration Class Published Information* X All Variants

*Value Configuration Class Published Information* X All Variants

*Description* Size of smallest writeable EEPROM data unit in bytes.

<span id="page-60-0"></span>**10.4Configuration example—external SPI EEPROM device**

command communication and external buffers (EB) for data.

The following chapter shall provide a better understanding of how and where configuration parameters are defined and used. For the following use case a detailed

Implement and configure a driver for operating an external EEPROM device

Use the AUTOSAR SPI Handler/Driver, utilizing internal buffers (IB) for

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

**Use case**

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

accessed over SPI.

62 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

Once the SPI read sequence has finished, the SPI handler/driver notifies the EEPROM driver by calling Spi\_ SeqEndNotification. The driver can now safely access the EEPROM data through the assigned external buffer and in turn finish the

parameters to be used and configured needs to be derived from studying the

Be aware that the use of the SPI API functions is exemplary; their exact signatures and configuration may change. The valid reference is always the current SPI SWS.

The external EEPROM device is an SPI slave device, the EEPROM driver to be implemented uses the SPI handler/driver module for the SPI master. The external device is addressed by a dedicated Chip Select line which will be asserted by the SPI

The external EEPROM uses serial op-code processing: After the device is selected with its Chip Select line going low, the first byte will be transmitted over the device's SI line. This byte contains an 8-bit Read-operation op-code (0x03), immediately followed by an 8-bit address byte. Upon completion, any data on the SI line will be ignored. The data (D7-D0) at the specified address is then shifted out onto the SO line. If only one byte is to be read, the CS line shall be driven high after the data comes out, otherwise the read sequence will be continued, with the address being

Whenever the EEPROM driver's user wants to read data, the EEPROM driver forwards the read request to the SPI handler/driver via a number of selected SPI API calls. In order to follow the request/response behavior described above, the SPI needs to be configured exactly to fit the expected communication protocol. Therefore, an important development task consists in correctly configuring the SPI driver for communication with the external EEPROM device. Based on this configuration, the actual implementation of the EEPROM driver uses the SPI API functions in combination with the configured handle IDs for assigning jobs to the SPI

The EEPROM driver implementation may use a combination of external and internal

Upon reception of an Eep\_Read() request, the EEPROM driver writes the EEPROM source address in an SPI-channel internal buffer using Spi\_WriteIB(). Next, it sets up an SPI external buffer specifying the requested number of bytes to be read using Spi\_SetupEB(). It then calls Spi\_AsyncTransmit() in order to initiate an SPI sequence *EepReadSequence* configured to match exactly the hardware access protocol

device's data sheet in combination with the SPI handler/driver specification[.\[4\]](#page-9-6)

<span id="page-61-0"></span>**10.4.1 External SPI EEPROM device usage scenario**

master whenever a job operating on the device is being executed.

automatically incremented and data shifted out on consecutive data.

SPI buffers for achieving the communication with the SPI handler:

The following scenario is assumed in this example:

handler/driver:

outlined above.

EEPROM read job.

63 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-62-0"></span>**10.4.2 Configuration of SPI parameters**

DataShiftEdge.

internal buffer.

steps below.

sheet.

device:

containers such that the required functionality is configured.

data constant for the read op-code.

externally (to SPI) provided buffer.

command contains the following steps:

Select line to be used in *EepDevice*.

*a. EepChCommand b. EepChAddress c. EepChReadData*

*EepChReadData*.

In order to use the SPI handler/driver, the EEPROM driver implementer needs to create an SPI configuration, containing a complete set of SPI configuration

Following a top-down view, an SpiSequence *EepReadSequence* configuration container handles one complete read sequence. EepReadSequence in turn uses an SpiJob *EepReadJob* for handling the details of a read job. This includes a reference to an SpiExternalDevice representing the EEPROM device with its specified Chip Select line as well as logic level characteristics like e.g. Baud Rate, Polarity or

*EepReadJob* is further broken down into an ordered list of SpiChannels which when executed in order will perform the required SPI bus communication with the external

1) *EepChCommand* is used for sending the ReadCommand byte, using a default

2) *EepChAddress* is used for sending the device read address utilizing an

3) *EepChReadData* is used for reading the requested EEPROM data into an

Roughly, the work flow of configuring the SPI module for an EEPROM read

1. In the EcuConfiguration for Spi, create a container *EepDriver* of type SpiDriver representing the external EEPROM driver. It will hold sub containers of type SpiExternalDevice, SpiChannel, SpiJob and SpiSequence to be created in the

2. Look up the external device's SPI characteristics in its data sheet and set up a container *EepDevice* of type SpiExternalDevice accordingly. Specify the Chip

3. Look up the details of the SPI read command sequence in the device's data

4. Within *EepDriver*, define one SpiChannel each for transmitting the Read command opcode, the EEPROM source address and for receiving the data

5. Define SPI Channel attributes for each channel based on the communication sequence described in the device data sheet. In particular, configure buffers, i.e *EepChAddress* to use an internal buffer and *EepChReadData* to use an external

6. Define the SpiJob *EepReadJob* and set it up to work on EepDevice. Specify the ordered list of SpiJobs to be executed for performing the read job. In this example, the job consists of the channel list *EepChCommand*, *EepChAddress*,

buffer. For the fixed read-command opcode, SpiDefaultData can be used.

transmitted by the device in response to the request, e.g.

64 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

The rest of the transfer is autonomously handled by the SPI handler/driver. Once the SPI sequence has finished, the SPI handler will notify the EEPROM driver using the callback Spi\_SeqEndNotification. The EEPROM driver main function should ensure that either the sequence has finished successfully and in turn finish up the Eep\_Read() request accordingly by signaling EepJobEndNotification; or upon reception of an error it should trigger an EepJobErrorNotification and report

7. Define the SpiSequence *EepReadSequence* containing the list of SpiJobs required to perform the desired functionality. In this example, *EepReadSequence* contains only one job, *EepReadJob*. Fill in the callback function symbols to be

As part of the SPI configuration described above, each SpiSequence, SpiJob and SpiChannel has been assigned a handle ID. Based on the XML file, an SPI include file will be generated which publishes this information. The EEPROM driver is given access to these parameters by the means of C-defines contained in the configuration

The EEPROM driver should not directly include Spi\_Cfg.h; it should rather include

Upon receiving an Eep\_Read() request, the EEPROM driver first needs to transfer the necessary information for executing the read command to the SPI handler/driver. It uses the Spi\_WriteIB() function to set the device read address in the internal buffer

Next, the external buffer is set up for reading the EEPROM device data to:

Spi\_SetupEB(Spi\_EepChReadData, NULL, buf\_data, length);

Finally, the Read sequence is initiated by calling Spi\_AsyncTransmit:

provided by the EEPROM driver, e.g. *Eep\_ReadSequenceEndNotification.* 8. Publish all defined attributes for SPI usage in the EEPROM driver as an XML

<span id="page-63-0"></span>description file according to SPI SWS.

**10.4.3 Generation of SPI configuration data**

#define Spi\_EepReadSequence 10 #define Spi\_EepReadJob 20 #define Spi\_EepChCommand 31 #define Spi\_EepChAddress 32 #define Spi\_EepChReadData 33

<span id="page-63-1"></span>Spi.h, which in turn includes Spi\_Cfg.

allocated to the *EepChAddress* channel:

Spi\_AsyncTransmit(Spi\_EepReadSequence);

After initiating the transfer, Eep\_Read() returns.

an EEP\_E\_READ\_FAILED production error to the DEM.

Spi\_WriteIB(Spi\_EepChAddress, &EepromAddress);

header file Spi\_cfg.h:

**10.4.4 SPI API usage**

65 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

66 of 66 Document ID 021: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-65-0"></span>**11 Not applicable requirements**

SRS\_SPAL\_12265)

**[SWS\_Eep\_00241]** ⌈ These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00170, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00007, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00341, SRS\_BSW\_00334, SRS\_SPAL\_12267, SRS\_SPAL\_12163, SRS\_SPAL\_12068, SRS\_SPAL\_12069, SRS\_SPAL\_12063, SRS\_SPAL\_12129, SRS\_SPAL\_12067, SRS\_SPAL\_12077, SRS\_SPAL\_12078, SRS\_SPAL\_12092,