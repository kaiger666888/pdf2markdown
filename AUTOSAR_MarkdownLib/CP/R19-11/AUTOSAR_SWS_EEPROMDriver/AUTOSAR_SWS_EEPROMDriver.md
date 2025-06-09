MCAL Multicore Disctribution

concept is changed from draft to

Changed Document Status from

 Changed EEP\_E\_TIMEOUT and EEP\_E\_BUSY from Development

Obsolete chapter "7.11 Support for

Byte-wise read/write/erase access

Alignment of DataBuffers passed to

additional attributes for extended

 Removed redundant SWS IDs with respect to NULL\_PTR check for

 DET renaming and adaptation Chapter 7 adaptation for error

Added pass/fail criteria and

Debugging" and sub chapter "10.2.1

MCAL Multicore Distribution

error to Runtime error Changed description of ECUC\_Eep\_00189

Variants" are removed

adaptation

functions

classification

Eep\_Init()

production errors

Final to published

1 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of EEPROM

Driver

Final

**Date Release Changed by Change Description**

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

**Document Identification No** 21

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

Corrected formatting of

SWS\_Eep\_00137

Editorial changes

documentation

EEP185

modified

 MemMap.h changed to Eep\_MemMap.h

module abbreviation

EEP\_E\_TIMEOUT

Added DET errors

SWS\_Eep\_00068 and

requirements SWS\_Eep\_00102,

 Removed the 'Timing' row from the Eep\_MainFunction API table

Removed chapter(s) on change

Added Extended Production Errors

 Min max values of FloatParamDef parameters added for EEP178 &

Replaced Module short name by

EEP\_E\_PARAM\_POINTER,

Version check section (section 7.10)

2 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Administration

Administration

Administration

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

Made hidden text visible in

Clarified optional callback

configuration example

Reworked external SPI EEPROM

 Support VARIANT-POST-BUILD instead of VARIANT-LINK-TIME Clarified synchronous behavior of

 Added support for debugging Added DEM error codes for HW failure, removed SPI error

MEMIF\_BLOCK\_INCONSISTENT

for differing data compare job Replaced Gpt\_Init() with Eep\_Init() Made Dem\_ReportErrorStatus()a

Minor rewording of requirement

Introduction of new requirements

 Updates to SWS\_Eep\_00028 and Figure 4 to correct spelling of MEMIF\_JOB\_CANCELLED Document meta information

Small layout adaptations made

SWS\_Eep\_00162) for NULL\_PTR

notifications

Eep\_Cancel()

Changed job result to

mandatory interface Legal disclaimer revised

Legal disclaimer revised

(SWS\_Eep\_00005).

check.

extended

(SWS\_Eep\_00161 and

SWS\_Eep\_00003, SWS\_Eep\_00030, SWS\_Eep\_00128

3 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

 Constant name correction Limitation of erase cycles

 Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

pointer check

specified

Template.

Initial Release

Link-time configuration versus config

Job result for compare jobs is not

 Document structure adapted to common Release 2.0 SWS

 adaptation to the new memory abstraction architecture

 deletion of two specifications elements that could lead to a misinterpretation of the described "write-cycle-reduction" functionality

cancel function now asynchronous

4 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

5 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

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

8 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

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

9 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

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

10 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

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

11 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[13\]](#page-9-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

BSW General), which is also valid for EEPROM Driver.

required specification for EEPROM Driver.

12 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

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

13 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-12-0"></span>**5 Dependencies to other modules**

1. EEPROM drivers for onchip EEPROM.

independent of the microcontroller platform.⌋ ()

function. This has to be done by the MCU module [\[10\].](#page-9-4)

types depend on Memory Interface (MemIf) module.

<span id="page-12-1"></span>**5.1 File structure**

onboard communication handler (e.g. SPI Handler/Driver).

the interrupt service routines shall be placed in Eep\_Irq.c⌋ ()

These are part of the Microcontroller Abstraction Layer.

**[SWS\_Eep\_00082]** ⌈The source code of external EEPROM drivers shall be

The internal EEPROM may depend on the system clock, prescaler(s) and PLL. Thus, changes of the system clock (e.g. PLL on PLL off) may also affect the clock settings of the EEPROM hardware. Module EEPROM Driver do not take care of setting the registers which configure the clock, prescaler(s) and PLL in its init

A driver for an external EEPROM depends on the API and capabilities of the used

EEPROM driver is part of Memory Abstraction Architecture and for this reason some

**[SWS\_Eep\_00228]** ⌈If the module implementation uses custom interrupt processing,

2. EEPROM drivers for external EEPROM devices. These are part of the ECU Abstraction Layer.

There are two classes of EEPROM drivers:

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

14 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-13-0"></span>**6 Requirements traceability**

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

SWS\_Eep\_00016, SWS\_Eep\_00017, SWS\_Eep\_00018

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

15 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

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

SWS\_Eep\_00009, SWS\_Eep\_00013, SWS\_Eep\_00256

SWS\_Eep\_00014, SWS\_Eep\_00015,

16 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

SRS\_BSW\_00398 The link-time configuration is achieved on

SRS\_BSW\_00399 Parameter-sets shall be located in a separate

SRS\_BSW\_00400 Parameter shall be selected from multiple

SRS\_BSW\_00401 Documentation of multiple instances of

SRS\_BSW\_00406 A static status variable denoting if a BSW

SRS\_BSW\_00413 An index-based accessing of the instances of BSW modules shall be done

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

SRS\_Eep\_00087 The EEPROM driver shall provide an asynchronous read function

SRS\_Eep\_00088 The EEPROM driver shall provide an asynchronous write function

write/transmit data path

BSW Scheduler

not be allowed to enter a wait state

and before linking

loaded and started

is called

operational.

Template

modules

template

object code basis in the stage after compiling

segment and shall be loaded after the code

configuration parameters shall be available

SRS\_BSW\_00402 Each module shall provide version information SWS\_Eep\_00095

module is initialized shall be initialized with value 0 before any APIs of the BSW module

report error events only after the DEM is fully

be describable with the means of the SW-C

of data which is shared between BSW

documented in the BSW module description

processing function(s) has to be executed in a

SRS\_BSW\_00429 Access to OS is restricted SWS\_Eep\_00241

processing functions for read/receive and

be called from task bodies provided by the

sets of parameters after code has been

SWS\_Eep\_00063, SWS\_Eep\_00090, SWS\_Eep\_00256

SWS\_Eep\_00019, SWS\_Eep\_00020, SWS\_Eep\_00070, SWS\_Eep\_00072

SWS\_Eep\_00021, SWS\_Eep\_00027, SWS\_Eep\_00028, SWS\_Eep\_00215, SWS\_Eep\_00216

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

SWS\_Eep\_00051, SWS\_Eep\_00052, SWS\_Eep\_00053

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

SRS\_Eep\_12157 In normal mode, one cycle of the job

configured maximum block size

EEPROM hardware can handle

that has to be called for job processin

external and internal EEPROM driver

driver shall process only as much data as the

function of the EEPROM driver shall limit the block size that is read from EEPROM to the

EEPROM device shall access the SPI depending on the current EEPROM mode

processing function of the EEPROM driver shall limit the block size that is read from EEPROM to the configured default block size

SRS\_SPAL\_00157 All drivers and handlers of the AUTOSAR SWS\_Eep\_00024,

at the same time

processing status

written

synchronous function which returns the job

least one data value of the affected erasable block is different from the data value to be

17 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

SWS\_Eep\_00029, SWS\_Eep\_00045, SWS\_Eep\_00046, SWS\_Eep\_00047

SWS\_Eep\_00047, SWS\_Eep\_00049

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

18 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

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

19 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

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

<span id="page-18-0"></span>**7 Functional specification**

(read/write/erase/compare). ⌋ (SRS\_Eep\_12051)

<span id="page-18-1"></span>**7.1 General behavior**

other job. ⌋ (SRS\_Eep\_00095)

development, see [SWS\\_Eep\\_00033.](#page-22-2)

passed via the API. ⌋ (SRS\_SPAL\_12075)

that may occur during the life cycle of this basic software.

SRS\_Eep\_00088, SRS\_Eep\_12091)

<span id="page-18-2"></span>**7.2 Error classification**

series) code.

<span id="page-18-3"></span>**7.2.1 Development Errors**

its build options (development/production mode):

EEPROMs.

20 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Long Description:* The Eeprom module reports this error when EEPROM erase

[SWS\\_Eep\\_00255\)](#page-20-0).

[SWS\\_Eep\\_00244\)](#page-20-1).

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

<span id="page-19-0"></span>⌋ (SRS\_BSW\_00337, SRS\_BSW\_00385)

selection

NULL pointer

module initialization

**7.2.2 Runtime Errors**

<span id="page-19-1"></span>**7.2.3 Transient Faults**

There are no transient faults.

<span id="page-19-3"></span>There are no production errors.

**7.2.5 Extended Production Errors**

*Error Name:* EEP\_E\_ERASE\_FAILED *Short Description:* EEPROM erase failed (HW)

N/A

*Monitor Frequency* Implementation specific

**7.2.5.1 EEP\_E\_ERASE\_FAILED**

**[SWS\_Eep\_00242]**

*Detection Criteria:*

*Time Required:* N/A

*Secondary Parameters:*

<span id="page-19-2"></span>**7.2.4 Production Errors**

**[SWS\_Eep\_00251]**⌈

driver still busy

⌋ ()

AUTOSAR CP R19-11

0x10 0x11 0x12 0x13

21 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-20-0"></span>**[SWS\_Eep\_00255]** ⌈ The production error code EEP\_E\_ERASE\_FAILED shall be reported with FAILED when the Eeprom erase function failed.⌋ () (SRS\_BSW\_00337,

<span id="page-20-1"></span>**[SWS\_Eep\_00244]** ⌈ The production error code EEP\_E\_ERASE\_FAILED shall be reported with PASSED when the Eeprom erase function was executed successfully.

*Long Description:* The Eeprom module reports this error when EEPROM write

[SWS\\_Eep\\_00249\)](#page-20-2).

[SWS\\_Eep\\_00248\)](#page-20-3).

<span id="page-20-2"></span>**[SWS\_Eep\_00249]** ⌈ The production error code EEP\_E\_ WRITE\_FAILED shall be reported with FAILED when the Eeprom write function failed ⌋ () (SRS\_BSW\_00337,

<span id="page-20-3"></span>**[SWS\_Eep\_00248]** ⌈ The production error code EEP\_E\_WRITE\_FAILED shall be reported with PASSED when the Eeprom write function was executed successfully.

*Long Description:* The Eeprom module reports this error when EEPROM read

[SWS\\_Eep\\_00250\)](#page-21-2).

[SWS\\_Eep\\_00252\)](#page-21-3).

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

22 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

**[SWS\_Eep\_00017]** ⌈If development error detection for the module Eep is enabled: the functions Eep\_Read(), Eep\_Write(), Eep\_Compare() and Eep\_Erase() shall check that EepromAddress is valid. If EepromAddress is not within the valid

**[SWS\_Eep\_00016]** ⌈If development error detection for the module Eep is enabled: the functions Eep\_Read(), Eep\_Write(), Eep\_Compare() and Eep\_Erase() shall check that DataBufferPtr is not NULL. If DataBufferPtr is NULL, they shall raise development error EEP\_E\_PARAM\_DATA, otherwise (if no development error detection is enabled) it shall return with E\_NOT\_OK. ⌋ (SRS\_BSW\_00323,

<span id="page-21-2"></span>**[SWS\_Eep\_00250]** ⌈ The production error code EEP\_E\_READ\_FAILED shall be reported with FAILED when the Eeprom read function failed.⌋ () (SRS\_BSW\_00337,

<span id="page-21-3"></span>**[SWS\_Eep\_00252]** ⌈ The production error code EEP\_E\_READ\_FAILED shall be reported with PASSED when the Eeprom read function was executed successfully.

*Long Description:* The Eeprom module reports this error when EEPROM compare job fails due to a hardware error.

[SWS\\_Eep\\_00253\)](#page-21-4).

<span id="page-21-4"></span>**[SWS\_Eep\_00253]** ⌈ The production error code EEP\_E\_COMPARE\_FAILED shall be reported with FAILED when the Eeprom compare function failed.⌋ ()

**[SWS\_Eep\_00254]** ⌈ The production error code EEP\_E\_COMPARE\_FAILED shall be reported with PASSED when the Eeprom compare function was executed successfully. ⌋ () (SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

(SRS\_BSW\_00337, SRS\_BSW\_00385, SRS\_BSW\_00327, SRS\_BSW\_00331)

<span id="page-21-1"></span>For details refer to the chapter 7.3 "Error Detection" in *SWS\_BSWGeneral.*

(see [SWS\\_Eep\\_00254\)](#page-21-3).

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

<span id="page-21-0"></span>**7.3 Error detection**

SRS\_SPAL\_12448)

**7.3.1 API parameter checking**

*Secondary Parameters:*

23 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

EEPROM address range they shall raise development error EEP\_E\_PARAM\_ADDRESS, otherwise (if no development error detection is enabled) it

**[SWS\_Eep\_00018]** ⌈If development error detection for the module Eep is enabled: the functions Eep\_Read(), Eep\_Write(), Eep\_Compare() and Eep\_Erase() shall check that the parameter Length is within the specified minimum and

If the parameter Length is not within the specified minimum and maximum values, they shall raise development error EEP\_E\_PARAM\_LENGTH, otherwise (if no development error detection is enabled) it shall return with E\_NOT\_OK. ⌋

<span id="page-22-2"></span>**[SWS\_Eep\_00033]** ⌈The functions Eep\_SetMode(), Eep\_Read(), Eep\_Write(), Eep\_Compare() and Eep\_Erase() shall check the EEPROM state for being MEMIF\_IDLE. If the EEPROM state is not MEMIF\_IDLE , the called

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

<span id="page-22-1"></span>**7.3.3 EEPROM job encounters Hardware Failure**

shall return with E\_NOT\_OK. ⌋ (SRS\_BSW\_00323, SRS\_SPAL\_12448)

Max.: EepSize – EepromAddress

<span id="page-22-0"></span>(SRS\_BSW\_00323, SRS\_SPAL\_12448)

**7.3.2 EEPROM state checking**

maximum values: Min.: 1

function shall

24 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

**[SWS\_Eep\_00234]** ⌈The runtime error code EEP\_E\_TIMEOUT shall be reported when

**[SWS\_Eep\_00128]** ⌈The Eep module shall allow to be configured for interrupt or polling controlled job processing (if this is supported by the EEPROM hardware) through the configuration parameter EepUseInterrupts (see [ECUC\\_Eep\\_00163\)](#page-51-0).

**[SWS\_Eep\_00129]** ⌈If interrupt controlled job processing is supported and enabled, the external interrupt service routine located in Eep\_Irq.c shall call an additional

The function Eep\_MainFunction is still required for processing of jobs without hardware interrupt support (e.g. for read and compare jobs) and for timeout

**[SWS\_Eep\_00246**]⌈ If the underlying EEPROM technology requires a certain alignment of the read address or length information and if the address and/or length parameter for a read or compare Job are not correctly aligned, the function Eep\_MainFunction shall internally compensate for this missing alignment, that is the function Eep\_MainFunction shall provide byte-wise read access to the flash memory,

regardless of any alignment restrictions imposed by the Hardware.⌋ ()

**Additional general requirements only applicable for SPI EEPROM drivers:**

**[SWS\_Eep\_00056]** ⌈For an Eep module driving an external EEPROM through SPI: If the SPI access fails, the Eep module shall behave as specified in [SWS\\_Eep\\_00068.](#page-25-1)

<span id="page-23-3"></span>**[SWS\_Eep\_00052]** ⌈For an Eep module driving an external EEPROM through SPI: In normal EEPROM mode, the Eep module shall access the external EEPROM by usage of SPI channels that are configured for normal access to the SPI EEPROM. ⌋

the timeout supervision of a read, write, erase or compare job failed. ⌋ ()

<span id="page-23-2"></span>**7.5 Processing of jobs – general requirements**

For details refer to the chapter 7.2 "Error classification" in *SWS\_BSWGeneral.*

<span id="page-23-0"></span>**7.3.4 Timeout Supervision**

<span id="page-23-1"></span>**7.4 Error notification**

job processing function. ⌋ ()

(SRS\_Eep\_12157, SRS\_Eep\_12124)

⌋ ()

Hint:

⌋ ()

supervision.

25 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-24-4"></span>**[SWS\_Eep\_00054]** ⌈In fast EEPROM mode, the Eep module shall read within one job processing cycle a number of bytes specified by the parameter

<span id="page-24-5"></span>**[SWS\_Eep\_00053]** ⌈For an Eep module driving an external EEPROM through SPI: The Eep's configuration shall be such that the value of the configuration parameter EepNormalReadBlockSize fits to the number of bytes that are readable in normal

<span id="page-24-6"></span>**[SWS\_Eep\_00055]** ⌈For an Eep module driving an external EEPROM through SPI: In fast EEPROM mode, the Eep module shall access the external EEPROM by usage of SPI channels that are configured for burst access to the SPI EEPROM. ⌋

<span id="page-24-7"></span>**[SWS\_Eep\_00073]** ⌈For an Eep module driving an external EEPROM through SPI: The Eep's configuration shall be such that the value of the configuration parameter EepFastReadBlockSize fits to the number of bytes that are readable in burst SPI

<span id="page-24-1"></span>**[SWS\_Eep\_00130]** ⌈The Eep module shall provide two different read modes:

<span id="page-24-2"></span>**[SWS\_Eep\_00132]** ⌈For an Eep module driving an external EEPROM: in case the external EEPROM does not support the burst mode, the Eep module shall accept a selection of fast read mode, but shall behave the same as in normal mode (don't care

<span id="page-24-3"></span>**[SWS\_Eep\_00051]** ⌈In normal EEPROM mode, the Eep module shall read within one job processing cycle a number of bytes specified by the parameter

EepNormalReadBlockSize. ⌋ (SRS\_Eep\_12157, SRS\_Eep\_12050)

SPI mode. ⌋ (SRS\_Eep\_12157, SRS\_Eep\_12124)

(SRS\_Eep\_12072, SRS\_Eep\_12124)

mode. ⌋ (SRS\_Eep\_12072, SRS\_Eep\_12124)

<span id="page-24-0"></span>**7.6 Processing of read jobs**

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

26 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

Resulting read pattern: 32-32-32-14

EepJobErrorNotification.⌋ ()

<span id="page-25-0"></span>**7.7 Processing of write jobs**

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

<span id="page-25-1"></span>**[SWS\_Eep\_00068]** ⌈ When an error is detected during read job processing, the Eep module shall abort the job, shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to MEMIF\_JOB\_FAILED. If configured, the Eep module shall call the notification defined in the configuration parameter

**[SWS\_Eep\_00057]** ⌈The Eep module shall only write (and erase) as many bytes to the EEPROM as supported by the EEPROM hardware within one job processing

For internal EEPROMs, usually 1 data word can be written per time. Some external EEPROMs provide a RAM buffer (e.g. page buffer) that allows writing many bytes in

**[SWS\_Eep\_00134]** ⌈For the case of an Eep module driving an external EEPROM: if the external EEPROMs does not provide burst mode, the Eep module shall accept a selection of fast mode, but shall behave the same as in normal mode (don't care of

**[SWS\_Eep\_00097]** ⌈In normal EEPROM mode, the Eep module shall write (and erase) within one job processing cycle a number of bytes specified by the parameter

**[SWS\_Eep\_00133]** ⌈The Eep module shall provide two different write modes:

skip the programming of that

27 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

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

28 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

Note: The verification of data written to EEPROM is not done within the write job processing function. If this is required for a data block, the compare function has to be called after the write job has been finished. This optimizes write speed, because data verification (read back and comparing data after writing) is only done where

**[SWS\_Eep\_00069]** ⌈The Eep module shall erase only as many bytes to the EEPROM as supported by the EEPROM hardware within one job processing cycle. ⌋

**[SWS\_Eep\_00070]** ⌈The Eep module shall use block erase commands if supported by the EEPROM hardware and if the given parameters (EepromAddress and

**[SWS\_Eep\_00072]** ⌈The Eep module shall preserve the contents of affected EEPROM cells by using read – modify – write operations, if the given erase parameters (EepromAddress and Length) do not align with the erasable data

**[SWS\_Eep\_00220]** ⌈When an erase job is finished successfully, the Eep module

MEMIF\_JOB\_OK. If configured, the Eep module shall call the notification defined in

**[SWS\_Eep\_00223]** ⌈When an error is detected during erase job processing, the Eep module shall abort the job, shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to MEMIF\_JOB\_FAILED. If configured, the Eep module shall call the notification defined in the configuration parameter EepJobErrorNotification. ⌋

For processing of compare jobs, the following EEPROM mode related requirements are applicable: [SWS\\_Eep\\_00130,](#page-24-1) [SWS\\_Eep\\_00132,](#page-24-2) [SWS\\_Eep\\_00051,](#page-24-3)

**[SWS\_Eep\_00221]** ⌈When a compare job is finished successfully, the Eep module

MEMIF\_JOB\_OK. If configured, the Eep module shall call the notification defined in

shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to

the configuration parameter EepJobEndNotification. ⌋ ()

shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to

the configuration parameter EepJobEndNotification. ⌋ ()

Length) are aligned to erasable blocks. ⌋ (SRS\_Eep\_00089, SRS\_Eep\_00094)

required.

()

[SWS\\_Eep\\_00054.](#page-24-4)

(SRS\_Eep\_12050)

<span id="page-27-0"></span>**7.8 Processing of erase jobs**

units. ⌋ (SRS\_Eep\_00089, SRS\_Eep\_00094)

<span id="page-27-1"></span>**7.9 Processing of compare jobs**

29 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

**[SWS\_Eep\_00224]** ⌈When an error is detected during compare job processing, the Eep module shall abort the job, shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to MEMIF\_JOB\_FAILED. If configured, the Eep module shall call the notification defined in the configuration parameter

**[SWS\_Eep\_00075]** ⌈When it is detected during compare job processing that the compared data areas are not equal, the EEPROM driver shall abort the job, set the EEPROM state to MEMIF\_IDLE and the job result to MEMIF\_BLOCK\_INCONSISTENT. If configured, the callback function

For processing of compare jobs, the following read job requirements are applicable:

[SWS\\_Eep\\_00052,](#page-23-3) [SWS\\_Eep\\_00053,](#page-24-5) [SWS\\_Eep\\_00055,](#page-24-6) [SWS\\_Eep\\_00073.](#page-24-7)

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

EepJobErrorNotification. ⌋ ()

<span id="page-28-0"></span>**7.10Version check**

Eep\_JobErrorNotification shall be called. ⌋ ()

**Requirements only applicable for SPI EEPROM drivers:**

30 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Description* This is the type of the external data structure containing the initialization data for the

*Comment* The contents of the initialization data structure are EEPROM specific.

<span id="page-29-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

Rte\_Dem\_Type.h Dem\_EventIdType

Rte\_Dem\_Type.h Dem\_EventStatusType

MemIf.h MemIf\_JobResultType

MemIf.h MemIf\_ModeType

MemIf.h MemIf\_StatusType

Std\_Types.h Std\_VersionInfoType

Std\_Types.h Std\_ReturnType

*Module Header File Imported Type*

⌋(SRS\_BSW\_00335, SRS\_BSW\_00357, SRS\_BSW\_00377)

<span id="page-29-1"></span>**8.1 Imported types**

**[SWS\_Eep\_00138]**⌈

<span id="page-29-3"></span><span id="page-29-2"></span>**8.2 Type definitions**

**8.2.1 Eep\_ConfigType**

*Name* Eep\_ConfigType

Implementation Specific

*Type* --

EEPROM driver.

**[SWS\_Eep\_00225]**⌈

*Kind* Structure

*Elements*

*Available* 

<span id="page-29-4"></span>⌋()

*via* Eep.h

**8.2.2 Eep\_AddressType**

*Name* Eep\_AddressType

**[SWS\_Eep\_00226]**⌈

Dem

MemIf

Std

31 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Range* 8 / 16 / 32 bits -- Size depends on target platform and EEPROM device.

*Description* Used as address offset from the configured EEPROM base address to access a

**[SWS\_Eep\_00113]** ⌈The type Eep\_AddressType shall have 0 as lower limit for each

**[SWS\_Eep\_00217]** ⌈The EEPROM module shall add a device specific base address

Is the same type as Eep\_AddressType because of arithmetic operations. Size depends on target platform and EEPROM

certain EEPROM memory area.

<span id="page-30-0"></span>to the address type Eep\_AddressType if necessary. ⌋ ()

*Kind* Type

*from* uint

*via* Eep.h

EEPROM device. ⌋ ()

**8.2.3 Eep\_LengthType**

*Name* Eep\_LengthType

*Range* Same as Eep\_

<span id="page-30-2"></span><span id="page-30-1"></span>**8.3 Function definitions**

*Service Name* Eep\_Init

*Syntax* void Eep\_Init (

AddressType --

device.

*Description* Specifies the number of bytes to read/write/erase/compare.

**[SWS\_Eep\_00227]**⌈

*Kind* Type

*from* uint

*via* Eep.h

**8.3.1 Eep\_Init**

**[SWS\_Eep\_00143]**⌈

*Derived* 

*Available* 

⌋()

*Derived* 

*Available* 

⌋()

const Eep\_ConfigType\* ConfigPtr

)

*Description* Service for EEPROM initialization.

*Parameters (in)* ConfigPtr Pointer to configuration set.

**[SWS\_Eep\_00004]** ⌈The function Eep\_Init shall initialize all EEPROM relevant

**[SWS\_Eep\_00006]** ⌈After having finished the module initialization, the function Eep\_Init shall set the EEPROM state to MEMIF\_IDLE and shall set the job result to

registers with the values of the structure referenced by the parameter ConfigPtr. ⌋

**[SWS\_Eep\_00044]** ⌈The function Eep\_Init shall set the EEPROM mode to the

**[SWS\_Eep\_00115]** ⌈The Eep's user shall not call the function Eep\_Init during a

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Eep.h

(SRS\_BSW\_00101, SRS\_SPAL\_12057)

MEMIF\_JOB\_OK. ⌋ (SRS\_BSW\_00406)

configured default mode⌋ ()

<span id="page-31-0"></span>running operation. ⌋ ()

**8.3.2 Eep\_SetMode**

**[SWS\_Eep\_00144]**⌈

*[hex]* 0x01

*Syntax*

*Service ID* 

*Service Name* Eep\_SetMode

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

void Eep\_SetMode ( MemIf\_ModeType Mode

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

32 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Parameters (in)* Mode MEMIF\_MODE\_SLOW: Slow read access / normal SPI access. MEMIF\_

MODE\_FAST: Fast read access / SPI burst access.

**[SWS\_Eep\_00042]** ⌈The function Eep\_SetMode shall set the EEPROM operation

The function Eep\_SetMode checks the EEPROM state according to requirement

**[SWS\_Eep\_00116]** ⌈The Eep's user shall not call the function Eep\_SetMode during

Std\_ReturnType Eep\_Read (

 uint8\* DataBufferPtr, Eep\_LengthType Length

Eep\_AddressType EepromAddress,

Address

*Return value* Std\_Return- E\_OK: read command has been accepted

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* Eep.h

<span id="page-32-0"></span>a running operation. ⌋ ()

**8.3.3 Eep\_Read**

*Syntax*

**[SWS\_Eep\_00145]**⌈

*Service ID [hex]* 0x02

*Parameters (in)*

*Parameters* 

*Parameters* 

*(out)*

*(inout)* None

*Service Name* Eep\_Read

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

Eeprom Address

DataBuffer

*Description* Sets the mode.

mode to the given mode parameter.

[SWS\\_Eep\\_00033.](#page-22-2) ⌋ (SRS\_Eep\_12156)

33 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

Ptr Pointer to destination data buffer in RAM

address). Min.: 0 Max.: EEP\_SIZE - 1

Length Number of bytes to read Min.: 1 Max.: EEP\_SIZE - Eeprom

Address offset in EEPROM (will be added to the EEPROM base

Type E\_NOT\_OK: read command has not been accepted

**[SWS\_Eep\_00009]** ⌈The function Eep\_Read shall copy the given parameters, initiate

**[SWS\_Eep\_00013]** ⌈The Eep module shall execute the read job asynchronously within the Eep module's job processing function. During job processing the Eep module shall read a data block of size Length from EepromAddress + EEPROM

The function Eep\_Read checks the API parameters according to requirements

The function Eep\_Read checks the EEPROM state according to requirement

**[SWS\_Eep\_00117]** ⌈The Eep's user shall only call Eep\_Read after the Eep module

**[SWS\_Eep\_00118]** ⌈The Eep's user shall not call the function Eep\_Read during a

a read job, set the EEPROM status to MEMIF\_BUSY, set the job result to

MEMIF\_JOB\_PENDING and return. ⌋ (SRS\_Eep\_00087)

SWS\_Eep\_00016, SWS\_Eep\_00017, SWS\_Eep\_00018.

<span id="page-33-0"></span>running Eep module job (read/write/erase/compare). ⌋ ()

Std\_ReturnType Eep\_Write (

DataBuffer Pointer to source data

Eep\_LengthType Length

 Eep\_AddressType EepromAddress, const uint8\* DataBufferPtr,

*Description* Reads from EEPROM.

base address to \*DataBufferPtr.

[SWS\\_Eep\\_00033.](#page-22-2) ⌋ (SRS\_Eep\_00087)

has been been initialized. ⌋ ()

**8.3.4 Eep\_Write**

*Syntax*

*Service ID* 

*Parameters (in)*

**[SWS\_Eep\_00146]**⌈

*[hex]* 0x03

*Service Name* Eep\_Write

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

Eeprom Address

*Available via* Eep.h

⌋()

34 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

address). Min.: 0 Max.: EEP\_SIZE - 1

Address offset in EEPROM (will be added to the EEPROM base

This target address will be added to the EEPROM base address.

Length Number of bytes to write Min.: 1 Max.: EEP\_SIZE - Eeprom

E\_OK: write command has been accepted

**[SWS\_Eep\_00014]** ⌈The function Eep\_Write shall copy the given parameters, initiate

**[SWS\_Eep\_00015]** ⌈The Eep module shall execute the write job asynchronously within the Eep module's job processing function. During job processing the Eep

The function Eep\_Write checks the API parameters according to requirements

module shall write a data block of size Length from \*DataBufferPtr to EepromAddress

The function Eep\_Write checks the EEPROM state according to requirement

**[SWS\_Eep\_00119]** ⌈The Eep module's user shall only call the function Eep\_Write

**[SWS\_Eep\_00120]** ⌈The Eep module's user shall not call the function Eep\_Write

a write job, set the EEPROM status to MEMIF\_BUSY, set the job result to

MEMIF\_JOB\_PENDING and return. ⌋ (SRS\_Eep\_00088)

SWS\_Eep\_00016, SWS\_Eep\_00017, SWS\_Eep\_00018.

<span id="page-34-0"></span>during a running Eep module job (read/write/erase/compare). ⌋ ()

Std\_ReturnType Eep\_Erase (

Eep\_LengthType Length

Eep\_AddressType EepromAddress,

E\_NOT\_OK: write command has not been accepted

Address

35 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

Ptr

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Available via* Eep.h

+ EEPROM base address.

**8.3.5 Eep\_Erase**

*Syntax*

**[SWS\_Eep\_00147]**⌈

*Service ID [hex]* 0x04

*Service Name* Eep\_Erase

)

[SWS\\_Eep\\_00033.](#page-22-2) ⌋ (SRS\_Eep\_00088)

after the Eep module has been initialized. ⌋ ()

*Return value* Std\_Return-

Type

*Description* Writes to EEPROM.

Start address in EEPROM Min.: 0 Max.: EEP\_SIZE - 1 This address will be added to the EEPROM base address.

Length Number of bytes to erase Min.: 1 Max.: EEP\_SIZE - Eeprom

E\_OK: erase command has been accepted

E\_NOT\_OK: erase command has not been accepted

Address

**[SWS\_Eep\_00019]** ⌈The function Eep\_Erase shall copy the given parameters, initiate an erase job, set the EEPROM status to MEMIF\_BUSY, set the job result to

**[SWS\_Eep\_00020]** ⌈The Eep module shall execute the erase job asynchronously within the Eep module's job processing function. The Eep module shall erase an EEPROM block starting from EepromAddress + EEPROM base address of size

The function Eep\_Erase checks the API parameters according to requirements

The function Eep\_Erase checks the EEPROM state according to requirement

**[SWS\_Eep\_00121]** ⌈The Eep module's user shall only call the function Eep\_Erase

**[SWS\_Eep\_00122]** ⌈The Eep module's user shall not call the function Eep\_Erase

36 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

Eep\_AddressType EepromAddress,

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

Eeprom Address

*Parameters (in)*

*Parameters* 

⌋()

Length.

*(inout)* None

*Parameters (out)* None

*Available via* Eep.h

*Return value* Std\_Return-

Type

*Description* Service for erasing EEPROM sections.

MEMIF\_JOB\_PENDING and return. ⌋ (SRS\_Eep\_00089)

SWS\_Eep\_00016, SWS\_Eep\_00017, SWS\_Eep\_00018.

<span id="page-35-0"></span>during a running Eep job (read/write/erase/compare). ⌋ ()

[SWS\\_Eep\\_00033.](#page-22-2) ⌋ (SRS\_Eep\_00089)

**8.3.6 Eep\_Compare**

**[SWS\_Eep\_00148]**⌈

*Service Name* Eep\_Compare

after the Eep module has been initialized. ⌋ ()

*Syntax* Std\_ReturnType Eep\_Compare (

Address offset in EEPROM (will be added to the EEPROM base

This target address will be added to the EEPROM base address.

address). Min.: 0 Max.: EEP\_SIZE - 1

Length Number of bytes to compare Min.: 1 Max.: EEP\_SIZE - Eeprom

E\_OK: compare command has been accepted

E\_NOT\_OK: compare command has not been accepted

Ptr Pointer to data buffer (compare data)

*Description* Compares a data block in EEPROM with an EEPROM block in the memory.

**[SWS\_Eep\_00025]** ⌈The function Eep\_Compare shall copy the given parameters, initiate a compare job, set the EEPROM status to MEMIF\_BUSY, set the job result to

**[SWS\_Eep\_00026]** ⌈The Eep module shall execute the compare job asynchronously

within the Eep module's job processing function. During job processing the Eep module shall compare the EEPROM data block at EepromAddress + EEPROM base address of size Length with the data block at \*DataBufferPtr of the same length.

The service Eep\_Compare checks the API parameters according to requirements

**[SWS\_Eep\_00123]** ⌈The Eep module's user shall only call the function

The service Eep\_Compare checks the EEPROM state according to requirement

Address

37 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

const uint8\* DataBufferPtr,

Eep\_LengthType Length

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

Eeprom Address

DataBuffer

*Service ID* 

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Available via* Eep.h

*Return value* Std\_Return-

Type

[SWS\\_Eep\\_00033.](#page-22-2) ⌋ (SRS\_Eep\_12091)

MEMIF\_JOB\_PENDING and return. ⌋ (SRS\_Eep\_12091)

SWS\_Eep\_00016, SWS\_Eep\_00017, SWS\_Eep\_00018.

Eep\_Compare after the Eep module has been initialized. ⌋ ()

*[hex]* 0x05

38 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

function defined in EepJobErrorNotification in order to inform the caller about

**[SWS\_Eep\_00124]** ⌈The Eep module's user shall not call the function Eep\_Compare

 void )

**[SWS\_Eep\_00215]** ⌈The function Eep\_Cancel shall cancel an ongoing EEPROM

**[SWS\_Eep\_00021]** ⌈The function Eep\_Cancel shall abort a running job

synchronously so that directly after returning from this function a new job can be

ongoing in the hardware device (hence it is asynchronous w.r.t. the hardware).

**[SWS\_Eep\_00027]** ⌈The function Eep\_Cancel shall set the EEP module state to

**[SWS\_Eep\_00216]** ⌈If configured, Eep\_Cancel shall call the error notification

Note: The function Eep\_Cancel is synchronous in its behavior but at the same time asynchronous w.r.t. the underlying hardware. The job of the Eep\_Cancel function (i.e. make the module ready for a new job request) is finished when it returns to the caller (hence it is synchronous), but on the other hand e.g. an erase job might still be

void Eep\_Cancel (

<span id="page-37-0"></span>during a running Eep job (read/write/erase/compare). ⌋ ()

*Service Name* Eep\_Cancel

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Description* Cancels a running job.

*Service ID [hex]* 0x06

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Eep.h

read, write, erase or compare job. ⌋ (SRS\_Eep\_00090)

requested by the upper layer. ⌋ (SRS\_Eep\_00090)

MEMIF\_IDLE. ⌋ (SRS\_Eep\_00090)

the cancelation of a job. ⌋ (SRS\_Eep\_00090)

**8.3.7 Eep\_Cancel**

**[SWS\_Eep\_00149]**⌈

*Syntax*

⌋()

39 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Return value* MemIf\_StatusType See document [3]

*Description* Returns the EEPROM status.

**[SWS\_Eep\_00028]** ⌈The function Eep\_Cancel shall set the job result to MEMIF\_JOB\_CANCELED if the job result currently has the value MEMIF\_JOB\_PENDING. Otherwise it shall leave the job result unchanged. ⌋

<span id="page-38-1"></span>**[SWS\_Eep\_00136]** ⌈The Eep module's user shall not call the Eep\_Cancel()

[SWS\\_Eep\\_00136](#page-38-1) can be achieved by one of the following scheduling configurations: Possibility 1: the job functions of the NVRAM manager and the EEPROM

Note: The states and data of the affected EEPROM cells will be undefined when

Canceling any job on-going with the service Eep\_Cancel in an external EEPROM

MemIf\_StatusType Eep\_GetStatus (

Possibility 2: the task that calls the Eep\_MainFunction function cannot be

driver are synchronized (e.g. called sequentially within one task)

canceling an ongoing write or erase job with the function Eep\_Cancel.

Only the NVRAM Manager is authorized to use the function Eep\_Cancel.

 void )

function during a running Eep\_MainFunction() function.

preempted by another task. ⌋ ()

<span id="page-38-0"></span>device might set this one in a blocking state.

*Service Name* Eep\_GetStatus

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service ID [hex]* 0x07

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Eep.h

**8.3.8 Eep\_GetStatus**

**[SWS\_Eep\_00150]**⌈

*Syntax*

⌋()

(SRS\_Eep\_00090)

40 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

**[SWS\_Eep\_00029]** ⌈The function Eep\_GetStatus shall return the EEPROM status

MemIf\_JobResultType Eep\_GetJobResult (

<span id="page-39-0"></span>synchronously. ⌋ (SRS\_SPAL\_00157, SRS\_Eep\_00091)

 void )

*Return value* MemIf\_JobResultType See document [3]

<span id="page-39-1"></span>EEPROM driver overwrites the job result with MEMIF\_JOB\_PENDING.

void Eep\_GetVersionInfo (

Std\_VersionInfoType\* versioninfo

**[SWS\_Eep\_00024]** ⌈The function Eep\_GetJobResult shall synchronously return the result of the last job that has been accepted by the Eep module. ⌋ (SRS\_SPAL\_00157)

The services read/write/compare/erase share the same job status. Only the result of the last accepted job can be queried. Every new job that has been accepted by the

*Description* This service returns the result of the last job.

*Service Name* Eep\_GetJobResult

**8.3.9 Eep\_GetJobResult**

*Service ID [hex]* 0x08

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Eep.h

**8.3.10 Eep\_GetVersionInfo**

*Service Name* Eep\_GetVersionInfo

)

**[SWS\_Eep\_00152]**⌈

*Service ID [hex]* 0x0a

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Sync/Async* Synchronous

*Reentrancy* Reentrant

**[SWS\_Eep\_00151]**⌈

*Syntax*

⌋()

41 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_Eep\_00239]** ⌈If development error detection for the module Eep is enabled, and if the function Eep\_GetVersionInfo is called with a NULL Pointer, the function Eep\_GetVersionInfo shall raise the development error EEP\_E\_PARAM\_POINTER, otherwise (if no development error detection is enabled) it shall return without any

This chapter lists all functions provided by the Eep module to lower layer modules.

The EEPROM Driver is specified for either an internal microcontroller peripheral or an SPI external device. In the first case, the module belongs to the lowest layer of AUTOSAR Software Architecture hence this module specification has not identified any callback functions. In the second case, the module belongs to the ECU abstraction layer of AUTOSAR Software Architecture hence this module should provide callback notifications according to the SPI Handler/Driver specification requirements but those can not be specified here because they depend on module detailed design. That means, they depend on number of SPI Jobs and SPI

**[SWS\_Eep\_00137]** ⌈ **In case the Eep module support an SPI external device, the Eep module shall provide additional callback notifications according to the** 

This chapter lists all functions provided by the Eep module and called directly by the

*Description* Service to get the version information of this module.

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* Eep.h

<span id="page-40-0"></span>**8.4 Callback notifications**

Sequences that will be used.

<span id="page-40-1"></span>**8.5 Scheduled functions**

**8.5.1 Eep\_MainFunction**

**[SWS\_Eep\_00153]**⌈

<span id="page-40-2"></span>Basic Software Module Scheduler.

*Service Name* Eep\_MainFunction

**SPI Handler/Driver specification requirements.**⌋ **()**

⌋()

action. ⌋ ()

42 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Syntax*

⌋()

*Service ID* 

*[hex]* 0x09

currently pending.

underlying hardware. ⌋ ()

no job is pending. ⌋ (SRS\_Eep\_12047)

if an EEPROM erase job fails due to a hardware error. ⌋ ()

if an EEPROM write job fails due to a hardware error. ⌋ ()

an EEPROM read job fails due to a hardware error. ⌋ ()

DEM if an EEPROM compare job fails due to a hardware error. ⌋ ()

*Available via* SchM\_Eep.h

void Eep\_MainFunction (

*Description* Service to perform the processing of the EEPROM jobs (read/write/erase/

of the EEPROM read, write, erase and compare jobs. ⌋ (SRS\_Eep\_12047)

function Eep\_MainFunction cyclically until the job is finished. ⌋ ()

**[SWS\_Eep\_00030]** ⌈The function Eep\_MainFunction shall perform the processing

**[SWS\_Eep\_00031]** ⌈When a job has been initiated, the Eep's user shall call the

Note: The function Eep\_MainFunction may also be called cyclically if no job is

**[SWS\_Eep\_00084]** ⌈The configuration parameter EepJobCallCycle (see [ECUC\\_Eep\\_00170\)](#page-54-0) shall be used for internal timing of the EEPROM driver (deadline monitoring, write and erase timing etc.) if needed by the implementation and/or the

**[SWS\_Eep\_00032]** ⌈The function Eep\_MainFunction shall return without action if

**[SWS\_Eep\_00204]** ⌈The function Eep\_MainFunction shall set the job result to MEMIF\_JOB\_FAILED and report the error code EEP\_E\_ERASE\_FAILED to the DEM

**[SWS\_Eep\_00205]** ⌈The function Eep\_MainFunction shall set the job result to MEMIF\_JOB\_FAILED and report the error code EEP\_E\_WRITE\_FAILED to the DEM

**[SWS\_Eep\_00206]** ⌈The function Eep\_MainFunction shall set the job result to MEMIF\_JOB\_FAILED and report the error code EEP\_E\_READ\_FAILED to the DEM if

**[SWS\_Eep\_00207]** ⌈The function Eep\_MainFunction shall set the job result to MEMIF\_JOB\_FAILED and report the error code EEP\_E\_COMPARE\_FAILED to the

 void )

compare) .

43 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

This chapter defines all interfaces which are required to fulfill the core functionality of

**[SWS\_Eep\_00235]** ⌈The function Eep\_MainFunction shall provide a timeout monitoring for the currently running job. That is it shall supervise the deadline of the

**[SWS\_Eep\_00236]** ⌈The function Eep\_MainFunction shall check whether the configured maximum erase time (see [ECUC\\_Eep\\_00178](#page-59-2) EepEraseTime) has been exceeded. If this is the case, the function Eep\_MainFunction shall raise the

**[SWS\_Eep\_00237]** ⌈The function Eep\_MainFunction shall check whether the expected maximum write time (see note below) has been exceeded. If this is the case, the function Eep\_MainFunction shall raise the runtime error

Note: The expected maximum write time depends on the current mode of the Eep module (see SWS\_Eep\_00144), the configured number of bytes to write in this mode

**[SWS\_Eep\_00238]** ⌈The function Eep\_MainFunction shall check whether the expected maximum read / compare time (see note below) has been exceeded. If this

Note: There are currently no published parameters standardized for read / compare timings; these are difficult to standardize as they mostly depend on whether the EEPROM device is internal or external e.g. connected via SPI. Depending on the exact configuration being used, the implementation may use vendor-specific parameters similar as described for write jobs above. The configured number of bytes to read (and to compare) is coupled to the expected read / compare times

is the case, the function Eep\_MainFunction shall raise the runtime error

<span id="page-42-1"></span>This chapter lists all functions the Eep module requires from other modules.

which should be supervised by the Eep\_MainFunction.

(see [ECUC\\_Eep\\_00174](#page-55-0) and [ECUC\\_Eep\\_00169](#page-53-0) respectively), the size of a EEPROM write data unit (see [ECUC\\_Eep\\_00186\)](#page-61-0) and last the maximum time to write one data unit (see [ECUC\\_Eep\\_00185\)](#page-61-1). The number of bytes to write divided by the size of one EEPROM data unit yields the number of data units to write in one cycle. This multiplied with the maximum write time for one EEPROM data unit gives

read / compare / erase or write job. ⌋ ()

runtime error EEP\_E\_TIMEOUT. ⌋ ()

the expected maximum write time.

EEP\_E\_TIMEOUT. ⌋ ()

EEP\_E\_TIMEOUT. ⌋ ()

<span id="page-42-0"></span>**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

the module.

Called by SW-Cs or BSW modules to report monitor status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely

44 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

**[SWS\_Eep\_00154]**⌈

Dem\_Set-

Det\_Report-

<span id="page-43-0"></span>⌋()

<span id="page-43-1"></span>⌋()

*API Function Header* 

EventStatus Dem.h

**8.6.2 Optional Interfaces**

of EEPROM Driver module.

**8.6.3 Configurable interfaces**

fixed because they are configurable.

initialization data structure to null.

**8.6.3.1 End Job Notification**

pointer. ⌋ (SRS\_SPAL\_12056, SRS\_SPAL\_00157)

shall be no asynchronous notification. ⌋ (SRS\_SPAL\_12056)

**[SWS\_Eep\_00155]**⌈

*File Description*

*API Function Header File Description*

ignore the return value.

this callout shall be called.

Det\_ReportError Det.h Service to report development errors.

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then

This chapter defines all interfaces which are required to fulfill an optional functionality

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The name of these interfaces is not

**[SWS\_Eep\_00047]** ⌈If a callback function is being configured at post build time, the initialization data structure Eep\_ConfigType shall contain a corresponding function

**[SWS\_Eep\_00049]** ⌈Notification callback functions are configurable through their corresponding configuration parameters. If no callback function is configured, there

Note: The EEP implementation needs to be able to cope with the use case that post build configuration does not specify a callback, in case no notification is required. This may internally be realized by setting the callback function pointer in the

45 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

Compare aborted or data blocks are not equal. ⌋ (SRS\_SPAL\_00157)

*Description* This callback function provided by the module user is called when a job has been

**[SWS\_Eep\_00126]** ⌈The callback function defined in the configuration parameter

**[SWS\_Eep\_00046]** ⌈The Eep module shall call the callback function defined in the configuration parameter EepJobErrorNotification when a job has been canceled or

**[SWS\_Eep\_00045]** ⌈The Eep module shall call the callback function defined in the configuration parameter EepJobEndNotification when a job has been completed with

Compare finished & data blocks are equal⌋ (SRS\_SPAL\_00157)

void Eep\_JobEndNotification (

completed with a positive result.

EepJobEndNotification shall be callable on interrupt level. ⌋ ()

a positive result:

**[SWS\_Eep\_00157]**⌈

*Syntax*

 Read finished & OK Write finished & OK Erase finished & OK

*Sync/Async* Synchronous

*Reentrancy* Don't care

*Parameters (in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* Eep.h

**8.6.3.2 Error Job Notification**

aborted with negative result: Read aborted

**[SWS\_Eep\_00158]**⌈

 Write aborted or failed Erase aborted or failed

*Service Name* Eep\_JobErrorNotification

*Parameters* 

*Parameters* 

⌋()

*Service Name* Eep\_JobEndNotification

 void )

46 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Syntax*

void Eep\_JobErrorNotification (

canceled or finished with negative result.

EepJobErrorNotification shall be callable on interrupt level. ⌋ ()

*Description* This callback function provided by the module user is called when a job has been

**[SWS\_Eep\_00127]** ⌈The callback function defined in the configuration parameter

 void )

*Sync/Async* Synchronous

*Reentrancy* Don't care

*Parameters (in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* Eep.h

*Parameters* 

*Parameters* 

⌋()

«module» Eep

47 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

Eep\_Init(const Eep\_ConfigType\*)

Eep\_Init()

**Figure 1**

The following sequence diagram shows the write function as an example. The sequence for read, compare and erase is the same, only the processed block sizes

<span id="page-46-0"></span>**9 Sequence diagrams**

«module» EcuM

<span id="page-46-2"></span>**9.2 Read/write/erase/compare**

<span id="page-46-1"></span>**9.1 Initialization**

may vary.

«module» Eep

«module» E a

> Eep\_Write(Std\_ReturnType, Eep\_AddressType, const uint8\*, Eep\_LengthType)

> > Eep\_Write()

Ea\_JobEndNotification()

NvM\_JobEndNotification()

NvM\_JobEndNotification()

Eep\_MainFunction()

Eep\_MainFunction()

Eep\_MainFunction()

Eep\_MainFunction()

Eep\_MainFunction()

Eep\_MainFunction()

**Figure 2**

Eep\_MainFunction() Eep\_MainFunction()

Ea\_Write(Std\_ReturnType, uint16, const

Ea\_Write()

48 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

«module» NvM

uint8\*)

BSW Task (OS task or cyclic call)

AUTOSAR CP R19-11

Description:

Description:

Description: Writing of data unit n completed. Set EEPROM state to MEMIF\_IDLE. Set job result to MEMIF\_JOB\_OK Call Job End Notification (if

configured) Ea\_JobEndNotification()

Check and store job data. Set EEPROM state to MEMIF\_BUSY. Set job result to MEMIF\_JOB\_PENDING

Job processing (writing to EEPROM) is done asynchronously. Data unit by data unit is written to EEPROM (e.g. 1 byte every 10 ms, both depending on EEPROM hardware).

«module» Eep

Description:

Description:

Description:

Eep\_Write()

**Figure 3**

Eep\_Write(Std\_ReturnType, Eep\_AddressType, const uint8\*, Eep\_LengthType)

Eep\_Cancel()

Eep\_Cancel()

The running job is canceled. The canceling is performed synchronously. EEPROM state = MEMIF\_IDLE Job result = MEMIF\_JOB\_CANCELED

A read/write/erase/compare job is running EEPROM state = MEMIF\_BUSY Job result = MEMIF\_JOB\_PENDING

On return from Eep\_Cancel(), a new job (e.g. writing crash data) can be started

49 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-48-0"></span>**9.3 Cancelation of a running job**

Ea\_Cancel()

Ea\_Cancel()

Ea\_Write()

Ea\_Write(Std\_ReturnType, uint16, const

«module» E a

«module» NvM

uint8\*)

50 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-49-0"></span>**10 Configuration specification**

For details refer to the chapter 10.1 "Introduction to configuration specification" in

<span id="page-49-1"></span>**10.1How to read this chapter**

*SWS\_BSWGeneral.*

51 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-50-0"></span>**10.2Containers and configuration parameters**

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

*Parent Container* Eep

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

**10.2.1 Eep**

*Module Description* 

*Included Containers* 

<span id="page-50-2"></span>**10.2.2 EepGeneral**

The following chapters summarize all configuration parameters. The detailed meanings of the parameters are described in Chapter [7](#page-18-0) and Chapter [8.](#page-29-0) Further

> Configuration of the Eep (internal or external EEPROM driver) module. Its multiplicity describes the number of EEPROM drivers present, so there will be one container for each EEPROM driver in the ECUC template.

> > EEPROM driver. These parameters are always pre-compile.

Note that these parameters do not have any configuration

Container for runtime configuration parameters of the

Additional published parameters not covered by

class setting, since they are published information.

When no EEPROM driver is present then the multiplicity is 0.

Implementation Type: Eep\_ConfigType.

CommonPublishedInformation container.

<span id="page-50-1"></span>hardware / implementation specific parameters can be added if necessary.

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

EepGeneral 1 Container for general configuration parameters of the

EEPROM driver.

*Description* Container for general configuration parameters of the EEPROM driver. These parameters are always pre-compile.

*Description* Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

*Container Name Multiplicity Scope / Dependency* 

52 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Description* Switches to activate or deactivate write cycle reduction (EEPROM value is

*Description* Pre-processor switch to enable / disable the API to read out the modules

*Link time* -- *Post-build time* --

present it shall have the Id 0.

<span id="page-51-0"></span>*Link time* -- *Post-build time* --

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

read and compared before being overwritten).

*Description* Maps the EEP driver to zero or one ECUC partition to make the driver API

*Pre-compile time* X All Variants

<span id="page-52-1"></span>Container for runtime configuration parameters of the EEPROM driver.

true: Write cycle reduction enabled. false: Write cycle reduction disabled.

*Link time* -- *Post-build time* --

available in this partition.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* EepGeneral

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*No Included Containers* 

<span id="page-52-0"></span>**10.2.3 EepInitConfiguration**

*Parent Container* Eep

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Description* 

*SWS Item* **ECUC\_Eep\_00039 :**  *Container Name* EepInitConfiguration

*SWS Item* **ECUC\_Eep\_00166 :**  *Name* EepBaseAddress *Parent Container* EepInitConfiguration

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Class* 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Eep\_00206 :**  *Name* EepEcucPartitionRef

*Type* Reference to [ EcucPartition ]

53 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

Implementation Type: Eep\_AddressType.

Implementation Type: Eep\_ConfigType.

*Description* This parameter is the EEPROM device base address.

(fast read access / SPI burst access).

54 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Number of bytes written within one job processing cycle in fast mode. If the

same value as EepNormalWriteBlockSize. Implementation Type: Eep\_LengthType.

*Link time* --

*Description* This parameter is the default EEPROM device mode after initialization.

*Link time* --

*Range* MEMIF\_MODE\_FAST The driver is working in fast mode

*Description* Number of bytes read within one job processing cycle in fast mode. If the

same value as EepNormalReadBlockSize. Implementation Type: Eep\_LengthType.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

Implementation Type: MemIf\_ModeType.

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eep\_00167 :**  *Name* EepDefaultMode *Parent Container* EepInitConfiguration

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Eep\_00168 :**  *Name* EepFastReadBlockSize *Parent Container* EepInitConfiguration

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Eep\_00169 :**  *Name* EepFastWriteBlockSize *Parent Container* EepInitConfiguration

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Default value* MEMIF\_MODE\_SLOW

*Multiplicity* 1

*Post-Build Variant Value* true

*Scope /* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Configuration* 

*Dependency* 

*Value* 

*Class* 

*Post-build time* X VARIANT-POST-BUILD

MEMIF\_MODE\_SLOW The driver is working in slow mode.

hardware does not support burst mode this parameter shall be set to the

hardware does not support burst mode this parameter shall be set to the

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

<span id="page-53-0"></span>*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

dependency: This parameter is optional and only available if the hardware allows writing several bytes in one step (e.g. external EEPROMs with burst

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

<span id="page-54-0"></span>mode capability).

*Description* Call cycle time of the EEPROM driver's main function. Unit: [s]

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

(see EEP045).

(see EEP046).

*Description* This parameter is a reference to a callback function for positive job result

*SWS Item* **ECUC\_Eep\_00170 :**  *Name* EepJobCallCycle *Parent Container* EepInitConfiguration

*Type* EcucFloatParamDef

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Class* 

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*SWS Item* **ECUC\_Eep\_00172 :**  *Name* EepJobErrorNotification *Parent Container* EepInitConfiguration

*Type* EcucFunctionNameDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*SWS Item* **ECUC\_Eep\_00171 :**  *Name* EepJobEndNotification *Parent Container* EepInitConfiguration

*Type* EcucFunctionNameDef

55 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Description* This parameter is a reference to a callback function for negative job result

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

<span id="page-55-0"></span>*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

dependency: This parameter is optional and only available if the hardware

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Number of bytes read within one job processing cycle in normal mode. Implementation Type: Eep\_LengthType.

*Description* Number of bytes written within one job processing cycle in normal mode. Implementation Type: Eep\_LengthType.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* This parameter is the used size of EEPROM device in bytes.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

Implementation Type: Eep\_LengthType.

allows configuration.

56 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Post-build time* X VARIANT-POST-BUILD

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* EepSize

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eep\_00173 :**  *Name* EepNormalReadBlockSize *Parent Container* EepInitConfiguration

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Eep\_00174 :**  *Name* EepNormalWriteBlockSize *Parent Container* EepInitConfiguration

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Eep\_00175 :** 

*Parent Container* EepInitConfiguration

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Class* 

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-specific error

This container is present for external EEPROM drivers only. Internal EEPROM drivers do not use the parameter listed in this container, hence its multiplicity is 0 for internal drivers.

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

error occurs. The EventId is taken from the referenced

57 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Description* Reference to the DemEventParameter which shall be issued when the

error "EEPROM erase failed (HW)" has occurred.

*Scope / Dependency* scope: local

*Container Name Multiplicity Scope / Dependency* 

0..1

references.

specific error references.

*Type* Symbolic name reference to [ DemEventParameter ]

*Type* Symbolic name reference to [ DemEventParameter ]

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Reference to the DemEventParameter which shall be issued when the

error "EEPROM compare failed (HW)" has occurred.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Included Containers* 

s

*Description* 

*Class* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Post-Build Variant* true

*SWS Item* **ECUC\_Eep\_00201 :**  *Name* EEP\_E\_ERASE\_FAILED *Parent Container* EepDemEventParameterRefs

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

EepDemEventParameterRef

EepExternalDriver 0..1

<span id="page-56-0"></span>**10.2.4 EepDemEventParameterRefs**

*SWS Item* **ECUC\_Eep\_00200 :** 

*Parent Container* EepInitConfiguration

*SWS Item* **ECUC\_Eep\_00204 :** 

*Name* EEP\_E\_COMPARE\_FAILED *Parent Container* EepDemEventParameterRefs

*Container Name* EepDemEventParameterRefs

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Type* Symbolic name reference to [ DemEventParameter ]

*Type* Symbolic name reference to [ DemEventParameter ]

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Reference to the DemEventParameter which shall be issued when the

error "EEPROM write failed (HW)" has occurred.

*Description* Reference to the DemEventParameter which shall be issued when the error "EEPROM read failed (HW)" has occurred.

58 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Multiplicity* 

*Class* 

*Class* 

*Class* 

*Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eep\_00190 :**  *Container Name* EepExternalDriver *Parent Container* EepInitConfiguration

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*No Included Containers* 

<span id="page-57-0"></span>**10.2.5 EepExternalDriver**

*SWS Item* **ECUC\_Eep\_00202 :**  *Name* EEP\_E\_WRITE\_FAILED *Parent Container* EepDemEventParameterRefs

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*SWS Item* **ECUC\_Eep\_00203 :**  *Name* EEP\_E\_READ\_FAILED *Parent Container* EepDemEventParameterRefs

This container is present for external EEPROM drivers only. Internal EEPROM drivers do not use the parameter listed in this container, hence

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

its multiplicity is 0 for internal drivers.

*Description* Reference to SPI sequence (required for external EEPROM drivers).

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

**[SWS\_Eep\_00094]** ⌈In case of an external SPI EEPROM device, the following parameters shall also be located or referenced (according to the configuration methodology) in the external data structure of type Eep\_ConfigType (see [ECUC\\_Eep\\_00039](#page-52-1)). They shall be used as API parameters for accessing the SPI Handler/Driver API services. The symbolic names for those parameters are

published in the module's description file (see [SWS\\_Eep\\_00095\)](#page-59-3).

All required SPI jobs ⌋ (SRS\_BSW\_00390, SRS\_BSW\_00398)

*Type* Symbolic name reference to [ SpiSequence ]

59 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

*Description* 

*Class* 

*Configuration Parameters* 

*Multiplicity* 1..\*

*Scope / Dependency* scope: local

<span id="page-58-0"></span>**10.2.6 SPI specific extension**

 All required SPI channels All required SPI sequences

<span id="page-58-2"></span><span id="page-58-1"></span>**10.3Published parameters**

**10.3.1 Basic subset**

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*No Included Containers* 

*SWS Item* **ECUC\_Eep\_00176 :** *Name* EepSpiReference *Parent Container* EepExternalDriver

60 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-59-3"></span>**[SWS\_Eep\_00095]** ⌈In case of an external SPI EEPROM device, the following parameters shall be published additionally in the module's description file (see

 All SPI channels that are required for EEPROM access (read, write, erase) Those channels shall be linked to construct SPI jobs that are linked with chip

Those jobs shall be assigned to SPI sequences to be scheduled for SPI

Additional published parameters not covered by

Note that these parameters do not have any configuration class setting,

CommonPublishedInformation container.

*Description* Specified maximum number of write cycles under worst case conditions of specific EEPROM hardware (e.g. +90°C)

since they are published information.

A complete list of required parameters is specified in the SPI Handler/Driver Software

selected handling. This depends on the specific EEPROM device.

<span id="page-59-0"></span>**10.3.2 SPI specific extension**

EEP038):

transfer

<span id="page-59-1"></span>Specification. ⌋ (SRS\_BSW\_00390, SRS\_BSW\_00402)

**10.3.3 EepPublishedInformation**

*Parent Container* Eep

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Description* 

*SWS Item* **ECUC\_Eep\_00111 :**  *Container Name* EepPublishedInformation

*SWS Item* **ECUC\_Eep\_00177 :**  *Name* EepAllowedWriteCycles *Parent Container* EepPublishedInformation

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

<span id="page-59-2"></span>*SWS Item* **ECUC\_Eep\_00178 :**  *Name* EepEraseTime

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Eep\_00179 :** 

*Parent Container* EepPublishedInformation

*Value Configuration Class Published Information* X All Variants

*Description* Maximum time for erasing one EEPROM data unit.

*Value Configuration Class Published Information* X All Variants

61 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Name* EepEraseUnitSize *Parent Container* EepPublishedInformation

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Eep\_00180 :**  *Name* EepEraseValue

*Parent Container* EepPublishedInformation

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Eep\_00181 :**  *Name* EepMinimumAddressType *Parent Container* EepPublishedInformation

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Eep\_00182 :**  *Name* EepMinimumLengthType *Parent Container* EepPublishedInformation

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Eep\_00183 :**  *Name* EepReadUnitSize

*Parent Container* EepPublishedInformation

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Description* Value of an erased EEPROM cell.

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* --

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Description* Size of smallest erasable EEPROM data unit in bytes.

*Value Configuration Class Published Information* X All Variants

*Value Configuration Class Published Information* X All Variants

*Description* Minimum expected size of Eep\_AddressType.

*Value Configuration Class Published Information* X All Variants

*Description* Minimum expected size of Eep\_LengthType.

*Value Configuration Class Published Information* X All Variants

*Description* Size of smallest readable EEPROM data unit in bytes.

62 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

*Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Name* EepTotalSize

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Eep\_00187 :**  *Name* EepSpecifiedEraseCycles *Parent Container* EepPublishedInformation

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Eep\_00184 :** 

*Parent Container* EepPublishedInformation *Description* Total size of EEPROM in bytes.

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*SWS Item* **ECUC\_Eep\_00185 :**  *Name* EepWriteTime

*Type* EcucFloatParamDef

<span id="page-61-0"></span>*SWS Item* **ECUC\_Eep\_00186 :**  *Name* EepWriteUnitSize

*Parent Container* EepPublishedInformation

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Parent Container* EepPublishedInformation

*Value Configuration Class Published Information* X All Variants

device data sheet).

*Value Configuration Class Published Information* X All Variants

*Value Configuration Class Published Information* X All Variants

*Description* Maximum time for writing one EEPROM data unit.

*Value Configuration Class Published Information* X All Variants

*Value Configuration Class Published Information* X All Variants

*Description* Size of smallest writeable EEPROM data unit in bytes.

*Description* Number of erase cycles specified for the EEP device (usually given in the

<span id="page-61-1"></span>Implementation Type: Eep\_LengthType.

63 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

Whenever the EEPROM driver's user wants to read data, the EEPROM driver forwards the read request to the SPI handler/driver via a number of selected SPI API calls. In order to follow the request/response behavior described above, the SPI needs to be configured exactly to fit the expected communication protocol. Therefore, an important development task consists in correctly configuring the SPI driver for

<span id="page-62-0"></span>**10.4Configuration example—external SPI EEPROM device**

command communication and external buffers (EB) for data.

device's data sheet in combination with the SPI handler/driver specification[.\[4\]](#page-9-6)

implementation and configuration example is given:

Configure and perform an SPI read command.

**10.4.1 External SPI EEPROM device usage scenario**

master whenever a job operating on the device is being executed.

automatically incremented and data shifted out on consecutive data.

The following scenario is assumed in this example:

accessed over SPI.

**Use case**

The following chapter shall provide a better understanding of how and where configuration parameters are defined and used. For the following use case a detailed

Implement and configure a driver for operating an external EEPROM device

Use the AUTOSAR SPI Handler/Driver, utilizing internal buffers (IB) for

The example assumes a certain fixed format and order of SPI commands to read from the external EEPROM device. The SPI API functions have been chosen for operating this exemplary device in order to demonstrate the basic principles of SPI bus interaction. When implementing a driver for a real-life device, the sequence of operation will most likely differ. The detailed selection of SPI API functions and parameters to be used and configured needs to be derived from studying the

<span id="page-62-1"></span>Be aware that the use of the SPI API functions is exemplary; their exact signatures and configuration may change. The valid reference is always the current SPI SWS.

The external EEPROM device is an SPI slave device, the EEPROM driver to be implemented uses the SPI handler/driver module for the SPI master. The external device is addressed by a dedicated Chip Select line which will be asserted by the SPI

The external EEPROM uses serial op-code processing: After the device is selected with its Chip Select line going low, the first byte will be transmitted over the device's SI line. This byte contains an 8-bit Read-operation op-code (0x03), immediately followed by an 8-bit address byte. Upon completion, any data on the SI line will be ignored. The data (D7-D0) at the specified address is then shifted out onto the SO line. If only one byte is to be read, the CS line shall be driven high after the data comes out, otherwise the read sequence will be continued, with the address being

64 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

communication with the external EEPROM device. Based on this configuration, the actual implementation of the EEPROM driver uses the SPI API functions in combination with the configured handle IDs for assigning jobs to the SPI

The EEPROM driver implementation may use a combination of external and internal

Upon reception of an Eep\_Read() request, the EEPROM driver writes the EEPROM source address in an SPI-channel internal buffer using Spi\_WriteIB(). Next, it sets up an SPI external buffer specifying the requested number of bytes to be read using Spi\_SetupEB(). It then calls Spi\_AsyncTransmit() in order to initiate an SPI sequence *EepReadSequence* configured to match exactly the hardware access protocol

Once the SPI read sequence has finished, the SPI handler/driver notifies the EEPROM driver by calling Spi\_ SeqEndNotification. The driver can now safely access the EEPROM data through the assigned external buffer and in turn finish the

In order to use the SPI handler/driver, the EEPROM driver implementer needs to create an SPI configuration, containing a complete set of SPI configuration

Following a top-down view, an SpiSequence *EepReadSequence* configuration container handles one complete read sequence. EepReadSequence in turn uses an SpiJob *EepReadJob* for handling the details of a read job. This includes a reference to an SpiExternalDevice representing the EEPROM device with its specified Chip Select line as well as logic level characteristics like e.g. Baud Rate, Polarity or

*EepReadJob* is further broken down into an ordered list of SpiChannels which when executed in order will perform the required SPI bus communication with the external

1) *EepChCommand* is used for sending the ReadCommand byte, using a default

2) *EepChAddress* is used for sending the device read address utilizing an

3) *EepChReadData* is used for reading the requested EEPROM data into an

Roughly, the work flow of configuring the SPI module for an EEPROM read

1. In the EcuConfiguration for Spi, create a container *EepDriver* of type SpiDriver representing the external EEPROM driver. It will hold sub containers of type

SPI buffers for achieving the communication with the SPI handler:

handler/driver:

outlined above.

<span id="page-63-0"></span>EEPROM read job.

DataShiftEdge.

internal buffer.

device:

**10.4.2 Configuration of SPI parameters**

containers such that the required functionality is configured.

data constant for the read op-code.

externally (to SPI) provided buffer.

command contains the following steps:

SpiExternalDevice, SpiChannel, SpiJob and SpiSequence to be created in the

2. Look up the external device's SPI characteristics in its data sheet and set up a container *EepDevice* of type SpiExternalDevice accordingly. Specify the Chip

3. Look up the details of the SPI read command sequence in the device's data

4. Within *EepDriver*, define one SpiChannel each for transmitting the Read command opcode, the EEPROM source address and for receiving the data

5. Define SPI Channel attributes for each channel based on the communication sequence described in the device data sheet. In particular, configure buffers, i.e *EepChAddress* to use an internal buffer and *EepChReadData* to use an external

6. Define the SpiJob *EepReadJob* and set it up to work on EepDevice. Specify the ordered list of SpiJobs to be executed for performing the read job. In this example, the job consists of the channel list *EepChCommand*, *EepChAddress*,

7. Define the SpiSequence *EepReadSequence* containing the list of SpiJobs required to perform the desired functionality. In this example, *EepReadSequence* contains only one job, *EepReadJob*. Fill in the callback function symbols to be

As part of the SPI configuration described above, each SpiSequence, SpiJob and SpiChannel has been assigned a handle ID. Based on the XML file, an SPI include

provided by the EEPROM driver, e.g. *Eep\_ReadSequenceEndNotification.* 8. Publish all defined attributes for SPI usage in the EEPROM driver as an XML

buffer. For the fixed read-command opcode, SpiDefaultData can be used.

transmitted by the device in response to the request, e.g.

steps below.

sheet.

Select line to be used in *EepDevice*.

<span id="page-64-0"></span>description file according to SPI SWS.

**10.4.3 Generation of SPI configuration data**

#define Spi\_EepReadSequence 10 #define Spi\_EepReadJob 20 #define Spi\_EepChCommand 31 #define Spi\_EepChAddress 32 #define Spi\_EepChReadData 33

allocated to the *EepChAddress* channel:

Spi\_WriteIB(Spi\_EepChAddress, &EepromAddress);

<span id="page-64-1"></span>**10.4.4 SPI API usage**

file will be generated which publishes this information.

*a. EepChCommand b. EepChAddress c. EepChReadData*

*EepChReadData*.

65 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

Next, the external buffer is set up for reading the EEPROM device data to:

Upon receiving an Eep\_Read() request, the EEPROM driver first needs to transfer the necessary information for executing the read command to the SPI handler/driver. It uses the Spi\_WriteIB() function to set the device read address in the internal buffer

66 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

Spi\_SetupEB(Spi\_EepChReadData, NULL, buf\_data, length);

Spi\_AsyncTransmit(Spi\_EepReadSequence);

After initiating the transfer, Eep\_Read() returns.

an EEP\_E\_READ\_FAILED production error to the DEM.

Finally, the Read sequence is initiated by calling Spi\_AsyncTransmit:

The rest of the transfer is autonomously handled by the SPI handler/driver. Once the SPI sequence has finished, the SPI handler will notify the EEPROM driver using the callback Spi\_SeqEndNotification. The EEPROM driver main function should ensure that either the sequence has finished successfully and in turn finish up the Eep\_Read() request accordingly by signaling EepJobEndNotification; or upon reception of an error it should trigger an EepJobErrorNotification and report

67 of 67 Document ID 21: AUTOSAR\_SWS\_EEPROMDriver - AUTOSAR confidential -

<span id="page-66-0"></span>**11 Not applicable requirements**

SRS\_SPAL\_12265)

**[SWS\_Eep\_00241]** ⌈ These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00170, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00007, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00341, SRS\_BSW\_00334, SRS\_SPAL\_12267, SRS\_SPAL\_12163, SRS\_SPAL\_12068, SRS\_SPAL\_12069, SRS\_SPAL\_12063, SRS\_SPAL\_12129, SRS\_SPAL\_12067, SRS\_SPAL\_12077, SRS\_SPAL\_12078, SRS\_SPAL\_12092,