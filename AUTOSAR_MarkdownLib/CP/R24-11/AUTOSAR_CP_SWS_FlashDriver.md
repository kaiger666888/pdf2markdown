• Marked the document as obsolete

• Migrated FLS\_E\_BUSY to runtime error

FlsMainFunctionPeriod and moved it from FlsConfigSte to FlsGeneral

• Draft status of ECUC\_Fls\_00323

• Changed Document Status from Final to

• Editorial changes

• Removed uptrace from [\[SWS\\_Fls\\_NA\\_00366\]](#page-89-0) to SRS\_BSW\_00371 and SRS\_BSW\_00361

• Proper implementation of TPS\_STDT\_00042

• Removed SWS\_Fls\_00109

• FlsCallCycle renamed to

• Editorial changes

removed

published

5

1 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

• Added support for

MCALMulticoreDistribution

**Document Title** Specification of Flash Driver

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** obsolete

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 25

• Removed references to HIS

• Introduction of runtime errors

• Updated tracing information

• Error classification reworked

• Reference to DEM removed

FlsUseInterrupts clarified

during Fls\_Init removed

• Minor formatting changes

module's main function

module is not initialized

• Removed chapter(s) on change

• Editorial changes

documentation

5

2 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

BSW requirements

instanciated modules

parameters added

• Configuration of instance ID for

• Internal buffer alignment clarified

• Error handling refined, new configuration

• Debugging support marked as obsolete

• Description for configuration parameter

• Requirements linked to features and

• Requirements for NULL pointer check

• Timing requirement removed from

• Fls\_GetStatus returns MEMIF\_UNINIT if

• Renamed "default error" to "development

4

error"

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013 4.1.2

• Reworked according to the new

• Scope attribute in tables in chapter 10

• Production errors changed to extended

• Reuqirement IDs for type definitions

• References to HW specification erros

• Range of configuration parameters

• Consistency checking reformulated

• Container with SPI reference added

• References to AUTOSAR Standard

• Range of configuration parameters

• Multiplicity of notifaction routines

• Legal disclaimer revised

• Legal disclaimer revised

• Serveral typing and formatting errors

• Check for NULL pointer added

• Configuration parameter FlsDefaultMode

• Module short name changed

SWS\_BSWGeneral

production errors

added

added

corrected

adapted

added

Errors added

restricted

corrected

corrected

Administration • Table formatting corrected

5

3 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

4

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

• NULL pointer check added to

• Restriction removed to allow reinitialization of module

• NULL pointer check detailed (in general)

• Tables in chapters 8 and 10 generated

• Document meta information extended

• small layout adaptations made

• File include structure updated

• Compare Job results adapted

• API towards DEM corrected

• Legal disclaimer revised

• "Advise for users" revised

• "Revision Information" added

Release 2.0 SWS Template

• scalability: functionality can be

• Document structure adapted to common

• new functionality: Read, Compare and

• adapted to new MemHwA architecture

• Release Notes added

SetMode functions

configured (on/off)

• Type usage corrected

Fls\_Compare

from UML model

4

Administration

Administration

Administration

Administration • Initial release

4 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-16-0) 17

[8 API specification](#page-23-0) 24

6 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

[8.1 Imported types](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2 Type definitions](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.1 Fls\\_ConfigType](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.2.2 Fls\\_AddressType](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.3 Fls\\_LengthType](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.3 Function definitions](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 8.3.1 [Fls\\_Init](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 8.3.2 [Fls\\_Erase](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 8.3.3 [Fls\\_Write](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 8.3.4 [Fls\\_Cancel](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 8.3.5 [Fls\\_GetStatus](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . 35 8.3.6 [Fls\\_GetJobResult](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . 36 8.3.7 [Fls\\_Read](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 8.3.8 [Fls\\_Compare](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 8.3.9 [Fls\\_SetMode](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 8.3.10 [Fls\\_GetVersionInfo](#page-42-0) . . . . . . . . . . . . . . . . . . . . . 43

[7.1 General design rules](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2 External flash driver](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.3 Loading, executing and removing the flash access code](#page-17-1) . . . . . . . . . 18 [7.4 Error Classification](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.4.1 Development Errors](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.4.2 Runtime Errors](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.4.3 Production Errors](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.4.4 Extended Production Errors](#page-22-1) . . . . . . . . . . . . . . . . . . . . 23

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 System clock](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.2 Communication or I/O drivers](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

8.3.11 [Fls\\_BlankCheck](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . 44

[8.4 Callback notifications](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [8.5 Scheduled functions](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 8.5.1 [Fls\\_MainFunction](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . 47

[8.6 Expected interfaces](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.6.1 Mandatory interfaces](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . . 52 [8.6.2 Optional interfaces](#page-51-2) . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.6.3 Configurable interfaces](#page-51-3) . . . . . . . . . . . . . . . . . . . . . . 52

[9 Sequence diagrams](#page-55-0) 56

[10 Configuration specification](#page-58-0) 59

[A Not applicable requirements](#page-89-1) 90

[B Change history of AUTOSAR traceable items](#page-90-0) 91

[lease R23-11](#page-90-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 91 [B.1.1 Added Specification Items in R23-11](#page-90-2) . . . . . . . . . . . . . . . 91 [B.1.2 Changed Specification Items in R23-11](#page-90-3) . . . . . . . . . . . . . 91 [B.1.3 Deleted Specification Items in R23-11](#page-90-4) . . . . . . . . . . . . . . 91

[lease R24-11](#page-91-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 92 [B.2.1 Added Specification Items in R24-11](#page-91-1) . . . . . . . . . . . . . . . 92 [B.2.2 Changed Specification Items in R24-11](#page-91-2) . . . . . . . . . . . . . 92 [B.2.3 Deleted Specification Items in R24-11](#page-91-3) . . . . . . . . . . . . . . 92

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-90-1)

[B.2 Traceable item history of this document according to AUTOSAR Re-](#page-91-0)

7 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

[10.1 How to read this chapter](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [10.2 Containers and configuration parameters](#page-58-2) . . . . . . . . . . . . . . . . . . 59 [10.2.1 Fls](#page-58-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [10.2.2 FlsGeneral](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [10.2.3 FlsConfigSet](#page-71-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 72 [10.2.4 FlsExternalDriver](#page-78-0) . . . . . . . . . . . . . . . . . . . . . . . . . 79 [10.2.5 FlsSectorList](#page-79-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 80 [10.2.6 FlsSector](#page-80-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81 [10.3 Published Information](#page-83-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84

[9.1 Initialization](#page-55-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [9.2 Synchronous functions](#page-55-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [9.3 Asynchronous functions](#page-55-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [9.4 Canceling a running job](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 58

<span id="page-7-0"></span>**1 Introduction and functional overview**

TOSAR Basic Software module [\[1\]](#page-9-3) Flash Driver.

the underlying hardware.

scope of AUTOSAR.

<span id="page-7-1"></span>**[SWS\_Fls\_00088]**

located in the ECU Abstraction Layer.

*Upstream requirements:* [SRS\\_Fls\\_12147,](#page-14-0) [SRS\\_Fls\\_12148](#page-14-1)

and external drivers. Hence the API is semantically identical.c

This specification describes the functionality, API and the configuration for the AU-

This specification is applicable to drivers for both internal and external flash memory.

The flash driver provides services for reading, writing and erasing flash memory and a configuration interface for setting / resetting the write / erase protection if supported by

In application mode of the ECU, the flash driver is only to be used by the Flash EEP-ROM emulation module for writing data. It is not intended to write program code to flash memory in application mode. This shall be done in boot mode which is out of

A driver for an internal flash memory accesses the microcontroller hardware directly and is located in the Microcontroller Abstraction Layer. An external flash memory is usually connected via the microcontroller's data / address busses (memory mapped access), the flash driver then uses the handlers / drivers for those busses to access the external flash memory device. The driver for an external flash memory device is

dThe functional requirements [\[2\]](#page-9-4) and the functional scope are the same for both internal

8 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

**Term: Definition:**

module that are not included in the [\[3,](#page-9-5) AUTOSAR glossary].

Further definitions of terms used throughout this document

reported. Fls, FLS Official AUTOSAR abbreviation for the module flash driver

The glossary below includes acronyms and abbreviations relevant to the Flash Driver

(different writing depending on the context, same meaning).

pass. The size of the flash sector depends upon the flash technology and is

one pass. The size of the flash page depends upon the flash technology and is

DET Default Error Tracer - module to which development errors are reported. DEM Diagnostic Event Manager - module to which production relevant errors are

AC (Flash) access code - abbreviation introduced to keep the names of the

configuration parameters reasonably short.

Flash sector A flash sector is the smallest amount of flash memory that can be erased in one

therefore hardware dependent. Flash page A flash page is the smallest amount of flash memory that can be programmed in

therefore hardware dependent. Flash access code Internal flash driver routines called by the main function (job processing function) to erase or write the flash hardware.

9 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-9-0"></span>**3 Related documentation**

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-9-3"></span>[1] General Specification of Basic Software Modules

<span id="page-9-6"></span>[4] Requirements on Memory Hardware Abstraction Layer AUTOSAR\_CP\_RS\_MemoryHWAbstractionLayer

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

AUTOSAR provides a General Specification on Basic Software modules [\[1,](#page-9-3) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_RS\_FlashDriver

AUTOSAR\_FO\_TR\_Glossary

<span id="page-9-7"></span>[5] Specification of SPI Handler/Driver

<span id="page-9-9"></span>[7] Specification of ECU Configuration

General], which is also valid for Flash Driver.

<span id="page-9-8"></span>[6] Layered Software Architecture

<span id="page-9-2"></span>**3.2 Related specification**

quired specification for Flash Driver.

AUTOSAR\_CP\_SWS\_SPIHandlerDriver

AUTOSAR\_CP\_TPS\_ECUConfiguration

<span id="page-9-4"></span>[2] Requirements on Flash Driver

<span id="page-9-5"></span>[3] Glossary

<span id="page-10-0"></span>**4 Constraints and assumptions**

checksums, redundant storage, etc.).

<span id="page-10-2"></span>**4.2 Applicability to car domains**

• The flash driver only erases or programs complete flash sectors respectively flash pages, i.e. it does not offer any kind of re-write strategy since it does not use any

• The flash driver does not provide mechanisms for providing data integrity (e.g.

11 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-10-1"></span>**4.1 Limitations**

No restrictions.

internal buffers.

<span id="page-11-0"></span>**5 Dependencies to other modules**

<span id="page-11-2"></span>**5.2 Communication or I/O drivers**

If the hardware of the internal flash memory depends on the system clock, changes to the system clock (e.g. PLL on PLL off) may also affect the clock settings of the flash

If the flash memory is located in an external device, the access to this device shall be

12 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

enacted via the corresponding communication respectively I/O driver.

<span id="page-11-1"></span>**5.1 System clock**

memory hardware [\[4\]](#page-9-6).

[\[SWS\\_Fls\\_00110\]](#page-52-0) [\[SWS\\_Fls\\_00147\]](#page-33-0) [\[SWS\\_Fls\\_00167\]](#page-52-1) [\[SWS\\_Fls\\_00262\]](#page-52-2) [\[SWS\\_Fls\\_00263\]](#page-53-0) [\[SWS\\_Fls\\_00273\]](#page-41-1) [\[SWS\\_Fls\\_00347\]](#page-53-1) [\[SWS\\_Fls\\_00348\]](#page-53-2)

[\[SWS\\_Fls\\_00272\]](#page-49-0) [\[SWS\\_Fls\\_00359\]](#page-49-1) [\[SWS\\_Fls\\_00360\]](#page-50-0) [\[SWS\\_Fls\\_00361\]](#page-21-0) [\[SWS\\_Fls\\_00362\]](#page-50-1) [\[SWS\\_Fls\\_00371\]](#page-43-1)

[\[SWS\\_Fls\\_00233\]](#page-49-2) [\[SWS\\_Fls\\_00234\]](#page-49-3)

[\[SWS\\_Fls\\_00205\]](#page-16-2) [\[SWS\\_Fls\\_00206\]](#page-16-3)

[\[SWS\\_Fls\\_00014\]](#page-25-2) [\[SWS\\_Fls\\_00086\]](#page-26-0) [\[SWS\\_Fls\\_00191\]](#page-25-3) [\[SWS\\_Fls\\_00249\]](#page-25-4)

[\[SWS\\_Fls\\_00193\]](#page-45-2) [\[SWS\\_Fls\\_00232\]](#page-49-4)

[\[SWS\\_Fls\\_00205\]](#page-16-2) [\[SWS\\_Fls\\_00206\]](#page-16-3)

[\[SWS\\_Fls\\_00183\]](#page-33-1) [\[SWS\\_Fls\\_00184\]](#page-34-1) [\[SWS\\_Fls\\_00185\]](#page-35-1) [\[SWS\\_Fls\\_00186\]](#page-41-2)

[\[SWS\\_Fls\\_00015\]](#page-26-1) [\[SWS\\_Fls\\_00020\]](#page-28-0) [\[SWS\\_Fls\\_00021\]](#page-28-1) [\[SWS\\_Fls\\_00026\]](#page-30-0) [\[SWS\\_Fls\\_00027\]](#page-31-0) [\[SWS\\_Fls\\_00097\]](#page-37-0) [\[SWS\\_Fls\\_00098\]](#page-37-1) [\[SWS\\_Fls\\_00157\]](#page-31-1) [\[SWS\\_Fls\\_00158\]](#page-38-1) [\[SWS\\_Fls\\_00205\]](#page-16-2) [\[SWS\\_Fls\\_00206\]](#page-16-3) [\[SWS\\_Fls\\_00363\]](#page-42-2)

[\[SWS\\_Fls\\_00313\]](#page-21-2) [\[SWS\\_Fls\\_00314\]](#page-21-3) [\[SWS\\_Fls\\_00315\]](#page-21-4) [\[SWS\\_Fls\\_00316\]](#page-21-5) [\[SWS\\_Fls\\_00317\]](#page-21-6) [\[SWS\\_Fls\\_00318\]](#page-22-2)

[\[SWS\\_Fls\\_00187\]](#page-42-1)

[\[SWS\\_Fls\\_00193\]](#page-45-2)

[\[SWS\\_Fls\\_00319\]](#page-22-3)

[\[SWS\\_Fls\\_00349\]](#page-54-0)

[\[SWS\\_Fls\\_00373\]](#page-43-2)

<span id="page-12-0"></span>**6 Requirements Tracing**

<span id="page-12-7"></span>**[RS\_BRF\_01064]** AUTOSAR BSW shall provide

<span id="page-12-5"></span>**[RS\_BRF\_01076]** AUTOSAR basic software shall

<span id="page-12-11"></span>**[RS\_BRF\_01144]** AUTOSAR shall support configuration

runtime

<span id="page-12-6"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

modules

<span id="page-12-8"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

plausibility checks

pre-compile-time

parameters for validity

<span id="page-12-9"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt

<span id="page-12-2"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

<span id="page-12-1"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-12-10"></span>**[SRS\_BSW\_00325]** The runtime of interrupt service

kept short

<span id="page-12-3"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall perform a

that this requirement is not fulfilled by this document.

upper layer modules

to the extent possible

**Requirement Description Satisfied by**

callback functions in order to access

perform module local error recovery

parameters which allow to trade interrupt response time against

pre-processor check of the versions of all imported include files

service routines shall be done by the Operating System, complex drivers or

Modules shall provide configuration rules and constraints to enable

component that is not required in the ECU shall be configurable at

Modules shall check passed API

routines and functions that are running in interrupt context shall be

<span id="page-12-4"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_Fls\\_00310\]](#page-20-2) [\[SWS\\_Fls\\_00312\]](#page-21-1)

5

13 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

able to initialize variables and hardware in a separate initialization

The following tables reference the requirements specified in <CITA-TIONS\_OF\_CONTRIBUTED\_DOCUMENTS> and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means

[\[SWS\\_Fls\\_00310\]](#page-20-2) [\[SWS\\_Fls\\_00312\]](#page-21-1) [\[SWS\\_Fls\\_00313\]](#page-21-2) [\[SWS\\_Fls\\_00314\]](#page-21-3) [\[SWS\\_Fls\\_00315\]](#page-21-4) [\[SWS\\_Fls\\_00316\]](#page-21-5) [\[SWS\\_Fls\\_00317\]](#page-21-6) [\[SWS\\_Fls\\_00318\]](#page-22-2)

[\[SWS\\_Fls\\_00313\]](#page-21-2) [\[SWS\\_Fls\\_00314\]](#page-21-3) [\[SWS\\_Fls\\_00315\]](#page-21-4) [\[SWS\\_Fls\\_00316\]](#page-21-5) [\[SWS\\_Fls\\_00317\]](#page-21-6) [\[SWS\\_Fls\\_00318\]](#page-22-2)

[\[SWS\\_Fls\\_00104\]](#page-47-0) [\[SWS\\_Fls\\_00105\]](#page-47-1) [\[SWS\\_Fls\\_00106\]](#page-47-2) [\[SWS\\_Fls\\_00154\]](#page-47-3)

[\[SWS\\_Fls\\_00105\]](#page-47-1) [\[SWS\\_Fls\\_00106\]](#page-47-2) [\[SWS\\_Fls\\_00154\]](#page-47-3) [\[SWS\\_Fls\\_00310\]](#page-20-2) [\[SWS\\_Fls\\_00312\]](#page-21-1) [\[SWS\\_Fls\\_00313\]](#page-21-2) [\[SWS\\_Fls\\_00314\]](#page-21-3) [\[SWS\\_Fls\\_00315\]](#page-21-4) [\[SWS\\_Fls\\_00316\]](#page-21-5) [\[SWS\\_Fls\\_00317\]](#page-21-6) [\[SWS\\_Fls\\_00318\]](#page-22-2) [\[SWS\\_Fls\\_00319\]](#page-22-3)

[\[SWS\\_Fls\\_00369\]](#page-24-2) [\[SWS\\_Fls\\_00370\]](#page-24-3)

[\[SWS\\_Fls\\_00099\]](#page-38-2) [\[SWS\\_Fls\\_00240\]](#page-38-3) [\[SWS\\_Fls\\_00268\]](#page-26-2) [\[SWS\\_Fls\\_00356\]](#page-33-2) [\[SWS\\_Fls\\_00358\]](#page-35-2) [\[SWS\\_Fls\\_00382\]](#page-45-3)

[\[SWS\\_Fls\\_00352\]](#page-77-0) [\[SWS\\_Fls\\_00353\]](#page-77-1)

[\[SWS\\_Fls\\_00104\]](#page-47-0) [\[SWS\\_Fls\\_00105\]](#page-47-1) [\[SWS\\_Fls\\_00106\]](#page-47-2) [\[SWS\\_Fls\\_00154\]](#page-47-3)

[\[SWS\\_Fls\\_00048\]](#page-26-3) [\[SWS\\_Fls\\_00208\]](#page-16-4) [\[SWS\\_Fls\\_00209\]](#page-17-4) [\[SWS\\_Fls\\_00216\]](#page-24-4)

[\[SWS\\_Fls\\_00319\]](#page-22-3)

[\[SWS\\_Fls\\_00319\]](#page-22-3)

[\[SWS\\_Fls\\_00260\]](#page-51-4)

[\[SWS\\_Fls\\_00352\]](#page-77-0)

[\[SWS\\_Fls\\_00014\]](#page-25-2)

[\[SWS\\_Fls\\_00014\]](#page-25-2)

[\[SWS\\_Fls\\_00383\]](#page-45-4)

[\[SWS\\_Fls\\_00259\]](#page-42-3)

[\[SWS\\_Fls\\_00269\]](#page-45-5)

[\[SWS\\_Fls\\_00355\]](#page-77-2)

[\[SWS\\_Fls\\_00260\]](#page-51-4)

[\[SWS\\_Fls\\_00389\]](#page-17-2)

[\[SWS\\_Fls\\_00144\]](#page-17-3)

[\[SWS\\_Fls\\_00217\]](#page-24-5)

5

14 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

4

**Requirement Description Satisfied by**

strictly separate error and status

configuration parameters that are defined for the same object

post-build configuration

function to read out the version information of a dedicated module

production errors and extended

the configured flash type matches with the hardware flash ID

processing functions for read/receive and write/transmit data path

<span id="page-13-4"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Fls\\_00310\]](#page-20-2) [\[SWS\\_Fls\\_00312\]](#page-21-1)

<span id="page-13-3"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Fls\\_00004\]](#page-20-3) [\[SWS\\_Fls\\_00104\]](#page-47-0)

<span id="page-13-6"></span>**[SRS\_BSW\_00392]** Parameters shall have a type [\[SWS\\_Fls\\_00248\]](#page-23-4) [\[SWS\\_Fls\\_00368\]](#page-23-5)

<span id="page-13-9"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_Fls\\_00065\]](#page-28-2) [\[SWS\\_Fls\\_00066\]](#page-31-2)

<span id="page-13-5"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

information

<span id="page-13-12"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-13-16"></span>**[SRS\_BSW\_00388]** Containers shall be used to group

<span id="page-13-7"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-13-8"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-13-10"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-13-11"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-13-15"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

<span id="page-13-13"></span>**[SRS\_BSW\_00466]** Classification of extended production errors

production errors

alignments internally

<span id="page-13-14"></span>**[SRS\_BSW\_00469]** Fault detection and healing of

<span id="page-13-0"></span>**[SRS\_Fls\_12132]** Flash driver shall be statically

<span id="page-13-1"></span>**[SRS\_BSW\_00483]** BSW Modules shall handle buffer

<span id="page-13-2"></span>**[SRS\_Fls\_12107]** The external flash driver shall check if

configurable

implementation

[\[SWS\\_Fls\\_00001\]](#page-16-5) [\[SWS\\_Fls\\_00035\]](#page-35-3) [\[SWS\\_Fls\\_00097\]](#page-37-0) [\[SWS\\_Fls\\_00098\]](#page-37-1) [\[SWS\\_Fls\\_00236\]](#page-36-1) [\[SWS\\_Fls\\_00238\]](#page-37-2) [\[SWS\\_Fls\\_00239\]](#page-37-3) [\[SWS\\_Fls\\_00254\]](#page-35-4) [\[SWS\\_Fls\\_00256\]](#page-36-2) [\[SWS\\_Fls\\_00337\]](#page-36-3) [\[SWS\\_Fls\\_00338\]](#page-37-4) [\[SWS\\_Fls\\_00339\]](#page-37-5)

[\[SWS\\_Fls\\_00001\]](#page-16-5) [\[SWS\\_Fls\\_00026\]](#page-30-0) [\[SWS\\_Fls\\_00027\]](#page-31-0) [\[SWS\\_Fls\\_00035\]](#page-35-3) [\[SWS\\_Fls\\_00146\]](#page-31-3) [\[SWS\\_Fls\\_00223\]](#page-30-1) [\[SWS\\_Fls\\_00225\]](#page-30-2) [\[SWS\\_Fls\\_00226\]](#page-30-3) [\[SWS\\_Fls\\_00251\]](#page-29-1) [\[SWS\\_Fls\\_00254\]](#page-35-4) [\[SWS\\_Fls\\_00331\]](#page-30-4) [\[SWS\\_Fls\\_00332\]](#page-30-5) [\[SWS\\_Fls\\_00333\]](#page-30-6) [\[SWS\\_Fls\\_00334\]](#page-30-7)

[\[SWS\\_Fls\\_00001\]](#page-16-5) [\[SWS\\_Fls\\_00020\]](#page-28-0) [\[SWS\\_Fls\\_00021\]](#page-28-1) [\[SWS\\_Fls\\_00035\]](#page-35-3) [\[SWS\\_Fls\\_00145\]](#page-29-2) [\[SWS\\_Fls\\_00218\]](#page-27-1) [\[SWS\\_Fls\\_00220\]](#page-28-3) [\[SWS\\_Fls\\_00221\]](#page-28-4) [\[SWS\\_Fls\\_00250\]](#page-27-2) [\[SWS\\_Fls\\_00254\]](#page-35-4) [\[SWS\\_Fls\\_00327\]](#page-27-3) [\[SWS\\_Fls\\_00328\]](#page-27-4) [\[SWS\\_Fls\\_00329\]](#page-27-5) [\[SWS\\_Fls\\_00330\]](#page-28-5)

[\[SWS\\_Fls\\_00033\]](#page-33-3) [\[SWS\\_Fls\\_00035\]](#page-35-3) [\[SWS\\_Fls\\_00183\]](#page-33-1) [\[SWS\\_Fls\\_00229\]](#page-32-1) [\[SWS\\_Fls\\_00230\]](#page-32-2) [\[SWS\\_Fls\\_00252\]](#page-32-3) [\[SWS\\_Fls\\_00254\]](#page-35-4) [\[SWS\\_Fls\\_00335\]](#page-32-4)

[\[SWS\\_Fls\\_00034\]](#page-34-2) [\[SWS\\_Fls\\_00184\]](#page-34-1)

[\[SWS\\_Fls\\_00056\]](#page-48-0) [\[SWS\\_Fls\\_00200\]](#page-47-5)

[\[SWS\\_Fls\\_00002\]](#page-16-6) [\[SWS\\_Fls\\_00003\]](#page-16-7) [\[SWS\\_Fls\\_00023\]](#page-29-3) [\[SWS\\_Fls\\_00030\]](#page-31-4) [\[SWS\\_Fls\\_00033\]](#page-33-3) [\[SWS\\_Fls\\_00036\]](#page-35-5) [\[SWS\\_Fls\\_00100\]](#page-38-4) [\[SWS\\_Fls\\_00323\]](#page-26-4)

[\[SWS\\_Fls\\_00037\]](#page-46-1) [\[SWS\\_Fls\\_00038\]](#page-46-2) [\[SWS\\_Fls\\_00039\]](#page-46-3) [\[SWS\\_Fls\\_00196\]](#page-50-2) [\[SWS\\_Fls\\_00220\]](#page-28-3) [\[SWS\\_Fls\\_00225\]](#page-30-2) [\[SWS\\_Fls\\_00235\]](#page-49-5) [\[SWS\\_Fls\\_00238\]](#page-37-2) [\[SWS\\_Fls\\_00243\]](#page-40-0) [\[SWS\\_Fls\\_00255\]](#page-46-4) [\[SWS\\_Fls\\_00272\]](#page-49-0) [\[SWS\\_Fls\\_00345\]](#page-48-1) [\[SWS\\_Fls\\_00346\]](#page-48-2) [\[SWS\\_Fls\\_00374\]](#page-43-3) [\[SWS\\_Fls\\_00375\]](#page-43-4) [\[SWS\\_Fls\\_00376\]](#page-44-0) [\[SWS\\_Fls\\_00377\]](#page-44-1) [\[SWS\\_Fls\\_00378\]](#page-44-2)

[\[SWS\\_Fls\\_00340\]](#page-37-6)

[\[SWS\\_Fls\\_00385\]](#page-47-4)

[\[SWS\\_Fls\\_00336\]](#page-33-4)

[\[SWS\\_Fls\\_00253\]](#page-34-3)

[\[SWS\\_Fls\\_00324\]](#page-26-5)

[\[SWS\\_Fls\\_00379\]](#page-44-3)

[\[SWS\\_Fls\\_00040\]](#page-46-5)

[\[SWS\\_Fls\\_00088\]](#page-7-1)

[\[SWS\\_Fls\\_00088\]](#page-7-1)

[\[SWS\\_Fls\\_00055\]](#page-48-3)

4

**Requirement Description Satisfied by**

asynchronous read function

asynchronous write function

asynchronous erase function

synchronous cancel function

synchronous status function

function that has to be called for job

flash driver shall process only as much data as the flash hardware can

for an external and internal flash

semantically identical API as an

verify if the addressed memory area

5

15 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-14-2"></span>**[SRS\_Fls\_12134]** The flash driver shall provide an

<span id="page-14-3"></span>**[SRS\_Fls\_12135]** The flash driver shall provide an

<span id="page-14-4"></span>**[SRS\_Fls\_12136]** The flash driver shall provide an

<span id="page-14-7"></span>**[SRS\_Fls\_12137]** The flash driver shall provide a

<span id="page-14-8"></span>**[SRS\_Fls\_12138]** The flash driver shall provide a

<span id="page-14-6"></span>**[SRS\_Fls\_12144]** The flash driver shall provide a

<span id="page-14-9"></span>**[SRS\_Fls\_12145]** The job processing function of the

handle

<span id="page-14-0"></span>**[SRS\_Fls\_12147]** The same requirements shall apply

driver

<span id="page-14-1"></span>**[SRS\_Fls\_12148]** The external flash driver shall have a

<span id="page-14-11"></span>**[SRS\_Fls\_12158]** Before writing, the flash driver shall

internal flash driver

has been erased

<span id="page-14-10"></span>**[SRS\_Fls\_12141]** The flash driver shall verify written data

<span id="page-14-5"></span>**[SRS\_Fls\_12143]** The flash driver shall handle only one job at one time

processing

[\[SWS\\_Fls\\_00020\]](#page-28-0) [\[SWS\\_Fls\\_00021\]](#page-28-1) [\[SWS\\_Fls\\_00026\]](#page-30-0) [\[SWS\\_Fls\\_00027\]](#page-31-0) [\[SWS\\_Fls\\_00097\]](#page-37-0) [\[SWS\\_Fls\\_00098\]](#page-37-1) [\[SWS\\_Fls\\_00380\]](#page-44-4) [\[SWS\\_Fls\\_00381\]](#page-44-5)

[\[SWS\\_Fls\\_00137\]](#page-18-0) [\[SWS\\_Fls\\_00140\]](#page-18-1) [\[SWS\\_Fls\\_00141\]](#page-18-2) [\[SWS\\_Fls\\_00214\]](#page-19-1)

[\[SWS\\_Fls\\_00211\]](#page-18-3) [\[SWS\\_Fls\\_00212\]](#page-18-4) [\[SWS\\_Fls\\_00213\]](#page-19-2) [\[SWS\\_Fls\\_00215\]](#page-18-5)

[\[SWS\\_Fls\\_00001\]](#page-16-5) [\[SWS\\_Fls\\_00150\]](#page-40-1) [\[SWS\\_Fls\\_00151\]](#page-40-2) [\[SWS\\_Fls\\_00152\]](#page-40-3) [\[SWS\\_Fls\\_00153\]](#page-40-4) [\[SWS\\_Fls\\_00186\]](#page-41-2) [\[SWS\\_Fls\\_00241\]](#page-39-0) [\[SWS\\_Fls\\_00243\]](#page-40-0) [\[SWS\\_Fls\\_00244\]](#page-40-5) [\[SWS\\_Fls\\_00257\]](#page-38-5) [\[SWS\\_Fls\\_00341\]](#page-39-1) [\[SWS\\_Fls\\_00342\]](#page-39-2) [\[SWS\\_Fls\\_00343\]](#page-39-3) [\[SWS\\_Fls\\_00344\]](#page-39-4)

[\[SWS\\_Fls\\_00155\]](#page-41-3) [\[SWS\\_Fls\\_00156\]](#page-42-4) [\[SWS\\_Fls\\_00187\]](#page-42-1) [\[SWS\\_Fls\\_00258\]](#page-41-4)

[\[SWS\\_Fls\\_00209\]](#page-17-4) [\[SWS\\_Fls\\_00216\]](#page-24-4)

[\[SWS\\_Fls\\_00385\]](#page-47-4)

[\[SWS\\_Fls\\_00022\]](#page-48-4)

[\[SWS\\_Fls\\_00040\]](#page-46-5)

[\[SWS\\_Fls\\_00143\]](#page-19-3)

[\[SWS\\_Fls\\_00040\]](#page-46-5)

[\[SWS\\_Fls\\_00040\]](#page-46-5)

[\[SWS\\_Fls\\_00217\]](#page-24-5)

[\[SWS\\_Fls\\_00014\]](#page-25-2)

**Table 6.1: Requirements Tracing**

16 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

4

**Requirement Description Satisfied by**

address parameters

Flash driver shall check the passed

flash driver shall verify that the addressed block has been erased

access blocking times to the

code that accesses the flash hardware from RAM

code that accesses the flash hardware from RAM after the current job has been finished or canceled

asynchronous compare function

synchronous selection function

processing function of the flash driver shall limit the block size to the default

processing function of the flash driver shall limit the block size to the maximum block size

The FEE and EA modules shall provide upper layer modules with a virtual 32bit address space

interface for initialization

that accesses the flash hardware to RAM whenever an erase or write job

<span id="page-15-6"></span>**[SRS\_Fls\_12159]** The write and erase functions of the

<span id="page-15-11"></span>**[SRS\_Fls\_12160]** After execution of an erase job, the

<span id="page-15-10"></span>**[SRS\_Fls\_12184]** The flash driver shall limit the read

<span id="page-15-2"></span>**[SRS\_Fls\_12193]** The flash driver shall load the code

is started

<span id="page-15-3"></span>**[SRS\_Fls\_12194]** The flash driver shall execute the

<span id="page-15-4"></span>**[SRS\_Fls\_13300]** The flash driver shall remove the

<span id="page-15-0"></span>**[SRS\_Fls\_13301]** The flash driver shall provide an

<span id="page-15-7"></span>**[SRS\_Fls\_13302]** The flash driver shall provide a

<span id="page-15-8"></span>**[SRS\_Fls\_13303]** In normal mode, one cycle of the job

block size

<span id="page-15-5"></span>**[SRS\_SPAL\_12057]** All driver modules shall implement an

<span id="page-15-9"></span>**[SRS\_Fls\_13304]** In fast mode, one cycle of the job

<span id="page-15-1"></span>**[SRS\_MemHwAb\_-**

**14005]**

completely

configured time

<span id="page-16-0"></span>**7 Functional specification**

*Upstream requirements:* [SRS\\_Fls\\_12134,](#page-14-2) [SRS\\_Fls\\_12135,](#page-14-3) [SRS\\_Fls\\_12136,](#page-14-4) [SRS\\_Fls\\_13301](#page-15-0)

dThe FLS module shall offer asynchronous services for operations on flash memory

dThe FLS module shall not buffer data. The FLS module shall use application data

dThe FLS module shall not ensure data consistency of the given application buffer.c

It is the responsibility of the FLS module's environment to ensure consistency of flash

dThe FLS module shall check static configuration parameters statically (at the latest

dThe FLS module shall validate the version information in the FLS module header and source files for consistency (e.g. by comparing the version information in the module

dThe FLS module shall combine all available flash memory areas into one linear address space (denoted by the parameters [FlsBaseAddress](#page-62-0) and [FlsTotalSize](#page-68-0)).c

17 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-12-1) [SRS\\_BSW\\_00167,](#page-12-2) [SRS\\_BSW\\_00004](#page-12-3)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-12-1) [SRS\\_BSW\\_00167,](#page-12-2) [SRS\\_BSW\\_00004](#page-12-3)

header and source files with a pre-processor macro).c

<span id="page-16-1"></span>**7.1 General design rules**

*Upstream requirements:* [SRS\\_Fls\\_12143](#page-14-5)

*Upstream requirements:* [SRS\\_Fls\\_12143](#page-14-5)

data during a flash read or write operation.

during compile time) for correctness.c

*Upstream requirements:* [SRS\\_Fls\\_12132](#page-13-0)

buffers that are referenced by a pointer passed via the API.c

<span id="page-16-5"></span>**[SWS\_Fls\_00001]**

(read/erase/write).c

<span id="page-16-6"></span>**[SWS\_Fls\_00002]**

<span id="page-16-7"></span>**[SWS\_Fls\_00003]**

<span id="page-16-2"></span>**[SWS\_Fls\_00205]**

<span id="page-16-3"></span>**[SWS\_Fls\_00206]**

<span id="page-16-4"></span>**[SWS\_Fls\_00208]**

<span id="page-17-4"></span>**[SWS\_Fls\_00209]**

<span id="page-17-2"></span>**[SWS\_Fls\_00389]**

configured as 0.c

<span id="page-17-3"></span>**[SWS\_Fls\_00144]**

*Upstream requirements:* [SRS\\_BSW\\_00483](#page-13-1)

pointers as being just byte-aligned.c

<span id="page-17-0"></span>**7.2 External flash driver**

*Upstream requirements:* [SRS\\_Fls\\_12107](#page-13-2)

ule status to [FLS\\_E\\_UNINIT](#page-20-5) and shall not initialize itself.c

area.

*Upstream requirements:* [SRS\\_Fls\\_12132,](#page-13-0) [SRS\\_MemHwAb\\_14005](#page-15-1)

ing to the physical structure of the flash memory areas.c

dThe FLS module shall map the address and length parameters for the read, write, erase and compare functions as "virtual" addresses to the physical addresses accord-

As long as the restrictions regarding the alignment of those addresses are met, it is allowed that a read, write or erase job crosses the boundaries of a physical flash memory

dThe FLS module shall handle data buffer alignment internally. Instead of imposing any requirements on RAM buffers' alignments (as they are uint8\*), it shall handle passed

**[SWS\_Fls\_00390]** dIf more than one instance of the flash driver is used in an ECU, the individual instances have to be given a unique instance ID. This instance ID shall be configured as the parameter [FlsDriverIndex](#page-65-0). If only one instance of the flash driver is used in an ECU, this instance shall have the parameter [FlsDriverIndex](#page-65-0)

dDuring the initialization of the external flash driver, the FLS module shall check the hardware ID of the external flash device against the corresponding published parameter. If a hardware ID mismatch occurs, the FLS module shall report the error code [FLS\\_E\\_UNEXPECTED\\_FLASH\\_ID](#page-20-4) to the Default Error Tracer (DET), set the FLS mod-

A complete list of required parameters is specified in the SPI Handler/Driver Software

Technical background information: Flash technology or flash memory segmentation may require that the routines that access the flash hardware (internal erase and write

18 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

Specification [\[5\]](#page-9-7) (Chapter "Configuration Specification", marked as "SPI User").

<span id="page-17-1"></span>**7.3 Loading, executing and removing the flash access code**

routines) are executed from RAM because reading the flash - for instruction fetch

dThe FLS module's implementer shall place the code of the flash access routines into

dThe FLS module's flash access routines shall only disable interrupts and wait for the completion of the erase / write command if necessary (that is if it has to be ensured

dThe FLS module's implementer shall keep the execution time for the flash access

dThe FLS module's erase routine shall load the flash access code for erasing the flash memory to the location in RAM pointed to by the erase function pointer contained in the flash drivers configuration set if the FLS module is configured to load the flash access

dThe FLS module's write routine shall load the flash access code for writing the flash memory to the location in RAM pointed to by the write function pointer contained in the flash drivers configuration set if the FLS module is configured to load the flash access

dThe FLS module's main processing routine shall execute the flash access code rou-

19 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

needed for code execution - is not allowed while programming the flash.

<span id="page-18-0"></span>**[SWS\_Fls\_00137]**

<span id="page-18-5"></span>**[SWS\_Fls\_00215]**

<span id="page-18-3"></span>**[SWS\_Fls\_00211]**

<span id="page-18-1"></span>**[SWS\_Fls\_00140]**

<span id="page-18-2"></span>**[SWS\_Fls\_00141]**

<span id="page-18-4"></span>**[SWS\_Fls\_00212]**

tines.c

code as short as possible.c

code to RAM on job start.c

code to RAM on job start.c

*Upstream requirements:* [SRS\\_Fls\\_12193](#page-15-2)

*Upstream requirements:* [SRS\\_Fls\\_12194](#page-15-3)

*Upstream requirements:* [SRS\\_Fls\\_12194](#page-15-3)

*Upstream requirements:* [SRS\\_Fls\\_12193](#page-15-2)

*Upstream requirements:* [SRS\\_Fls\\_12193](#page-15-2)

*Upstream requirements:* [SRS\\_Fls\\_12194](#page-15-3)

that no other code is executed in the meantime).c

a separate C-module Fls\_ac.c.c

<span id="page-19-2"></span>**[SWS\_Fls\_00213]**

<span id="page-19-3"></span>**[SWS\_Fls\_00143]**

<span id="page-19-1"></span>**[SWS\_Fls\_00214]**

BSW modules.

ROM.c

*Upstream requirements:* [SRS\\_Fls\\_12194](#page-15-3)

*Upstream requirements:* [SRS\\_Fls\\_13300](#page-15-4)

*Upstream requirements:* [SRS\\_Fls\\_12193](#page-15-2)

be executed out of flash ROM.c

<span id="page-19-0"></span>**7.4 Error Classification**

the respective subsections below.

dThe FLS module's main processing routine shall access the flash access code routines by means of the respective function pointer contained in the FLS module's configuration set (post-compile parameters) regardless whether the flash access code routines have been loaded to RAM or whether they can be executed directly from (flash)

dAfter an erase or write job has been finished or canceled, the FLS module's main processing routine shall unload (i.e. overwrite) the flash access code (internal erase /

dThe FLS module shall only load the access code to the RAM if the access code cannot

Section "Error Handling" of the document [\[1\]](#page-9-3) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

20 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

write routines) from RAM if they have been loaded to RAM by the flash driver.c

<span id="page-20-0"></span>**7.4.1 Development Errors**

d

c

<span id="page-20-2"></span>**[SWS\_Fls\_00310]**

<span id="page-20-1"></span>**7.4.2 Runtime Errors**

Fls\_00144)

c

Expected hardware ID not matched (see SWS\_

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-13-3)

<span id="page-20-19"></span><span id="page-20-18"></span><span id="page-20-9"></span><span id="page-20-8"></span><span id="page-20-7"></span><span id="page-20-6"></span><span id="page-20-5"></span>[00331](#page-13-5)

<span id="page-20-20"></span>**[SWS\_Fls\_91001] Definiton of runtime errors in module Fls** d

[E\\_PARAM\\_LENGTH](#page-20-8), [FLS\\_E\\_PARAM\\_DATA](#page-20-9).c

<span id="page-20-3"></span>**[SWS\_Fls\_00004] Definiton of development errors in module Fls**

*Type of error Related error code Error value* API service called with wrong parameter FLS\_E\_PARAM\_CONFIG 0x01 API service called with wrong parameter FLS\_E\_PARAM\_ADDRESS 0x02 API service called with wrong parameter FLS\_E\_PARAM\_LENGTH 0x03 API service called with wrong parameter FLS\_E\_PARAM\_DATA 0x04 API service called without module initialization FLS\_E\_UNINIT 0x05 API service called with NULL pointer FLS\_E\_PARAM\_POINTER 0x0a – FLS\_E\_ALREADY\_INITIALIZED 0x0b

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-13-4) [SRS\\_BSW\\_00385,](#page-13-3) [SRS\\_BSW\\_00327,](#page-12-4) [SRS\\_BSW\\_-](#page-13-5)

dThe following development error codes shall be reported when an API service is called with a wrong parameter: [FLS\\_E\\_PARAM\\_CONFIG](#page-20-6), [FLS\\_E\\_PARAM\\_ADDRESS](#page-20-7), [FLS\\_-](#page-20-8)

*Type of error Related error code Error value* Flash erase failed (HW) FLS\_E\_ERASE\_FAILED 0x01 Flash write failed (HW) FLS\_E\_WRITE\_FAILED 0x02 Flash read failed (HW) FLS\_E\_READ\_FAILED 0x03 Flash compare failed (HW) FLS\_E\_COMPARE\_FAILED 0x04

API service called while driver still busy FLS\_E\_BUSY 0x06 Erase verification (blank check) failed FLS\_E\_VERIFY\_ERASE\_FAILED 0x07 Write verification (compare) failed FLS\_E\_VERIFY\_WRITE\_FAILED 0x08 Timeout exceeded FLS\_E\_TIMEOUT 0x09

21 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-20-17"></span><span id="page-20-16"></span><span id="page-20-15"></span><span id="page-20-14"></span><span id="page-20-13"></span><span id="page-20-12"></span><span id="page-20-11"></span><span id="page-20-10"></span><span id="page-20-4"></span>FLS\_E\_UNEXPECTED\_FLASH\_ID 0x05

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-13-4) [SRS\\_BSW\\_00385,](#page-13-3) [SRS\\_BSW\\_00327,](#page-12-4) [SRS\\_BSW\\_-](#page-13-5)

dThe runtime error code [FLS\\_E\\_BUSY](#page-20-10) shall be reported when an API service is called

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-13-4) [SRS\\_BSW\\_00385,](#page-13-3) [SRS\\_BSW\\_00327,](#page-12-4) [SRS\\_BSW\\_-](#page-13-5)

dThe runtime error code [FLS\\_E\\_VERIFY\\_ERASE\\_FAILED](#page-20-11) shall be reported when the erase verification function is enabled (by the compile switch [FlsEraseVerifica-](#page-65-1)

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-13-4) [SRS\\_BSW\\_00385,](#page-13-3) [SRS\\_BSW\\_00327,](#page-12-4) [SRS\\_BSW\\_-](#page-13-5)

dThe runtime error code [FLS\\_E\\_VERIFY\\_WRITE\\_FAILED](#page-20-12) shall be reported when the write verification function is enabled (by the compile switch [FlsWriteVerificatio-](#page-70-0)

dThe runtime error code [FLS\\_E\\_TIMEOUT](#page-20-13) shall be reported when the timeout supervision function is enabled (by the compile switch [FlsTimeoutSupervisionEnabled](#page-68-1)) and the timeout supervision of a read, write, erase or compare job (in hardware) failed.c

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-13-4) [SRS\\_BSW\\_00385,](#page-13-3) [SRS\\_BSW\\_00327,](#page-12-4) [SRS\\_BSW\\_-](#page-13-5)

dThe runtime error code [FLS\\_E\\_ERASE\\_FAILED](#page-20-14) shall be reported when the flash

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-13-4) [SRS\\_BSW\\_00385,](#page-13-3) [SRS\\_BSW\\_00327,](#page-12-4) [SRS\\_BSW\\_-](#page-13-5)

dThe runtime error code [FLS\\_E\\_WRITE\\_FAILED](#page-20-15) shall be reported when the flash

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-13-4) [SRS\\_BSW\\_00385,](#page-13-3) [SRS\\_BSW\\_00327,](#page-12-4) [SRS\\_BSW\\_-](#page-13-5)

dThe runtime error code [FLS\\_E\\_READ\\_FAILED](#page-20-16) shall be reported when the flash read

22 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

[tionEnabled](#page-65-1)) and the erase verification function (blankcheck) failed.c

[nEnabled](#page-70-0)) and the write verification function (compare) failed.c

<span id="page-21-1"></span>**[SWS\_Fls\_00312]**

<span id="page-21-2"></span>**[SWS\_Fls\_00313]**

<span id="page-21-3"></span>**[SWS\_Fls\_00314]**

<span id="page-21-0"></span>**[SWS\_Fls\_00361]**

<span id="page-21-4"></span>**[SWS\_Fls\_00315]**

<span id="page-21-5"></span>**[SWS\_Fls\_00316]**

<span id="page-21-6"></span>**[SWS\_Fls\_00317]**

while the module is still busy.c

[00331](#page-13-5)

[00331](#page-13-5)

[00331](#page-13-5)

[00331](#page-13-5)

[00331](#page-13-5)

[00331](#page-13-5)

*Upstream requirements:* [RS\\_BRF\\_01076](#page-12-5)

erase function failed (in hardware).c

write function failed (in hardware).c

function failed (in hardware).c

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-13-4) [SRS\\_BSW\\_00385,](#page-13-3) [SRS\\_BSW\\_00327,](#page-12-4) [SRS\\_BSW\\_-](#page-13-5)

dThe runtime error code [FLS\\_E\\_COMPARE\\_FAILED](#page-20-17) shall be reported when the flash

*Upstream requirements:* [SRS\\_BSW\\_00337,](#page-13-4) [SRS\\_BSW\\_00385,](#page-13-3) [SRS\\_BSW\\_00327,](#page-12-4) [SRS\\_BSW\\_-](#page-13-5)

dThe runtime error code [FLS\\_E\\_UNEXPECTED\\_FLASH\\_ID](#page-20-4) shall be reported when the

23 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-22-2"></span>**[SWS\_Fls\_00318]**

<span id="page-22-3"></span>**[SWS\_Fls\_00319]**

<span id="page-22-0"></span>**7.4.3 Production Errors**

There are no production errors.

<span id="page-22-1"></span>**7.4.4 Extended Production Errors**

There are no extended production errors.

[00331](#page-13-5)

[00331](#page-13-5)

expected flash ID is not matched (see [\[SWS\\_Fls\\_00144\]](#page-17-3)).c

compare function failed (in hardware).c

<span id="page-23-0"></span>**8 API specification**

*Upstream requirements:* [SRS\\_BSW\\_00392](#page-13-6)

*Module Header File Imported Type* MemIf MemIf.h MemIf\_JobResultType

Std Std\_Types.h Std\_ReturnType

<span id="page-23-5"></span>**[SWS\_Fls\_00368] Definition of datatype Fls\_ConfigType**

<span id="page-23-6"></span>Hardware dependend structure *Type* –

the driver and flash memory hardware.

*Comment* Structure to hold the flash driver configuration set. The contents of the

*Description* A pointer to such a structure is provided to the flash driver initialization routine for configuration of

24 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

initialisation data structure are specific to the flash memory hardware.

In this chapter all types included from the following files are listed.

<span id="page-23-4"></span>**[SWS\_Fls\_00248] Definition of imported datatypes of module Fls**

MemIf.h MemIf\_StatusType

Std\_Types.h Std\_VersionInfoType

<span id="page-23-1"></span>**8.1 Imported types**

<span id="page-23-2"></span>**8.2 Type definitions**

*Upstream requirements:* [SRS\\_BSW\\_00392](#page-13-6)

*Name* Fls\_ConfigType *Kind* Structure

*Available via* Fls.h

<span id="page-23-3"></span>**8.2.1 Fls\_ConfigType**

d

c

d

c

*Elements*

and flash device.

AddressType because of arithmetic operations. Size depends on target platform and

flash device.

<span id="page-24-0"></span>**8.2.2 Fls\_AddressType**

d

c

d

*Upstream requirements:* [SRS\\_BSW\\_00392](#page-13-6)

<span id="page-24-6"></span>area.

*Name* Fls\_AddressType

*Kind* Type *Derived from* uint

*Available via* Fls.h

<span id="page-24-4"></span>**[SWS\_Fls\_00216]**

<span id="page-24-5"></span>**[SWS\_Fls\_00217]**

[AddressType](#page-24-6) if necessary.c

*Upstream requirements:* [SRS\\_BSW\\_00392](#page-13-6)

*Name* Fls\_LengthType

*Kind* Type *Derived from* uint

<span id="page-24-1"></span>**8.2.3 Fls\_LengthType**

<span id="page-24-2"></span>**[SWS\_Fls\_00369] Definition of datatype Fls\_AddressType**

*Upstream requirements:* [SRS\\_Fls\\_12132,](#page-13-0) [SRS\\_MemHwAb\\_14005](#page-15-1)

*Upstream requirements:* [SRS\\_Fls\\_12132,](#page-13-0) [SRS\\_MemHwAb\\_14005](#page-15-1)

<span id="page-24-3"></span>**[SWS\_Fls\_00370] Definition of datatype Fls\_LengthType**

*Description* Specifies the number of bytes to read/write/erase/compare.

*Range* 8 / 16 / 32 bits – Size depends on target platform

*Description* Used as address offset from the configured flash base address to access a certain flash memory

dThe type [Fls\\_AddressType](#page-24-6) shall have 0 as lower limit for each flash device.c

dThe FLS module shall add a device specific base address to the address type [Fls\\_-](#page-24-6)

*Range* Same as Fls\_AddressType – Shall be the same type as Fls\_

<span id="page-24-7"></span>5

25 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

4

*Available via* Fls.h

<span id="page-25-1"></span>**8.3.1 [Fls\\_Init](#page-25-5)**

<span id="page-25-0"></span>**8.3 Function definitions**

*Service Name* Fls\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Fls.h

<span id="page-25-2"></span>**[SWS\_Fls\_00014]**

<span id="page-25-3"></span>**[SWS\_Fls\_00191]**

during runtime.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-12-6)

)

*Description* Initializes the Flash Driver.

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-12-6)

[12057](#page-15-5)

*Syntax* void Fls\_Init (

<span id="page-25-4"></span>**[SWS\_Fls\_00249] Definition of API function Fls\_Init**

<span id="page-25-5"></span>[const Fls\\_ConfigType\\*](#page-23-6) ConfigPtr

*Upstream requirements:* [SRS\\_BSW\\_00404,](#page-13-7) [SRS\\_BSW\\_00405,](#page-13-8) [SRS\\_BSW\\_00101,](#page-12-6) [SRS\\_SPAL\\_-](#page-15-5)

dThe function [Fls\\_Init](#page-25-5) shall initialize the FLS module (software) and all flash memory relevant registers (hardware) with parameters provided in the given configuration

dThe function [Fls\\_Init](#page-25-5) shall store the pointer to the given configuration set in a variable in order to allow the FLS module access to the configuration set contents

26 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

*Parameters (in)* ConfigPtr Pointer to flash driver configuration set.

c

d

c

set.c

<span id="page-26-0"></span>**[SWS\_Fls\_00086]**

<span id="page-26-1"></span>**[SWS\_Fls\_00015]**

<span id="page-26-4"></span>**[SWS\_Fls\_00323]**

<span id="page-26-5"></span>**[SWS\_Fls\_00324]**

<span id="page-26-2"></span>**[SWS\_Fls\_00268]**

<span id="page-26-3"></span>**[SWS\_Fls\_00048]**

[FLS\\_E\\_PARAM\\_CONFIG](#page-20-6).c

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-12-6)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-1)

*Upstream requirements:* [SRS\\_Fls\\_12143](#page-14-5)

finished the FLS module initialization.c

*Upstream requirements:* [SRS\\_Fls\\_12143](#page-14-5)

finished the FLS module initialization.c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-9)

*Upstream requirements:* [SRS\\_Fls\\_12132](#page-13-0)

erase/write protection as provided in the configuration set.c

dThe function [Fls\\_Init](#page-25-5) shall initialize all FLS module global variables and those controller registers that are needed for controlling the flash device and that do not influence or depend on other (hardware) modules. Registers that can influence or depend on

dIf development error detection for the module Fls is enabled: the function [Fls\\_Init](#page-25-5) shall check the (hardware specific) contents of the given configuration set for being within the allowed range. If this is not the case, it shall raise the development error

dThe function [Fls\\_Init](#page-25-5) shall set the FLS module state to MEMIF\_IDLE after having

dThe function [Fls\\_Init](#page-25-5) shall set the flash job result to MEMIF\_JOB\_OK after having

dIf runtime error detection for the module Fls is enabled: the function [Fls\\_Init](#page-25-5) shall check module initialization status. If the module has already been initialized, the function [Fls\\_Init](#page-25-5) shall raise the development error [FLS\\_E\\_ALREADY\\_INITIALIZED](#page-20-18).c

dIf supported by hardware, the function [Fls\\_Init](#page-25-5) shall set the flash memory

27 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

other modules shall be initialized by a common system module.c

<span id="page-27-0"></span>**8.3.2 [Fls\\_Erase](#page-27-6)**

d

c

<span id="page-27-2"></span>**[SWS\_Fls\_00250] Definition of API function Fls\_Erase**

<span id="page-27-6"></span>[Fls\\_AddressType](#page-24-6) TargetAddress,

*Return value* Std\_ReturnType E\_OK: erase command has been accepted

<span id="page-27-7"></span>TargetAddress Target address in flash memory. This address offset will be added

Length Number of bytes to erase Min.: 1 Max.: FLS\_SIZE - Target

Address

dThe job of the function [Fls\\_Erase](#page-27-6) shall erase one or more complete flash sectors.c

dThe function [Fls\\_Erase](#page-27-6) shall copy the given parameters to FLS module internal

dAfter initiating the erase job, the function [Fls\\_Erase](#page-27-6) shall set the FLS module status

dAfter initiating the erase job, the function [Fls\\_Erase](#page-27-6) shall set the job result to

28 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

to the flash memory base address. Min.: 0 Max.: FLS\_SIZE - 1

E\_NOT\_OK: erase command has not been accepted

[Fls\\_LengthType](#page-24-7) Length

*Upstream requirements:* [SRS\\_Fls\\_12136](#page-14-4)

*Syntax* Std\_ReturnType Fls\_Erase (

)

*Service Name* Fls\_Erase

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fls.h

<span id="page-27-1"></span>**[SWS\_Fls\_00218]**

<span id="page-27-3"></span>**[SWS\_Fls\_00327]**

<span id="page-27-4"></span>**[SWS\_Fls\_00328]**

to MEMIF\_BUSY.c

<span id="page-27-5"></span>**[SWS\_Fls\_00329]**

MEMIF\_JOB\_PENDING.c

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Description* Erases flash sector(s).

*Upstream requirements:* [SRS\\_Fls\\_12136](#page-14-4)

*Upstream requirements:* [SRS\\_Fls\\_12136](#page-14-4)

*Upstream requirements:* [SRS\\_Fls\\_12136](#page-14-4)

*Upstream requirements:* [SRS\\_Fls\\_12136](#page-14-4)

variables and initiate an erase job.c

<span id="page-28-5"></span>**[SWS\_Fls\_00330]**

<span id="page-28-3"></span>**[SWS\_Fls\_00220]**

<span id="page-28-4"></span>**[SWS\_Fls\_00221]**

<span id="page-28-0"></span>**[SWS\_Fls\_00020]**

return with E\_NOT\_OK.c

return with E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-9)

[E\\_UNINIT](#page-20-5) and return with E\_NOT\_OK.c

<span id="page-28-2"></span>**[SWS\_Fls\_00065]**

<span id="page-28-1"></span>**[SWS\_Fls\_00021]**

*Upstream requirements:* [SRS\\_Fls\\_12136](#page-14-4)

within the FLS module's main function.c

*Upstream requirements:* [SRS\\_Fls\\_12136](#page-14-4)

flash sectors can be erased.c

*Upstream requirements:* [SRS\\_Fls\\_12136,](#page-14-4) [SRS\\_Fls\\_12144](#page-14-6)

dAfter initiating the erase job, the function [Fls\\_Erase](#page-27-6) shall return with E\_OK.c

dThe FLS module shall execute the job of the function [Fls\\_Erase](#page-27-6) asynchronously

dThe job of the function [Fls\\_Erase](#page-27-6) shall erase a flash memory block starting from

Note: Length will be rounded up to the next full sector boundary since only complete

dIf development error detection for the module Fls is enabled: the function [Fls\\_Erase](#page-27-6) shall check that the erase start address (flash memory base address + [TargetAd](#page-27-7)[dress](#page-27-7)) is aligned to a flash sector boundary and that it lies within the specified lower and upper flash address boundaries. If this check fails, the function [Fls\\_Erase](#page-27-6) shall reject the erase request, raise the development error [FLS\\_E\\_PARAM\\_ADDRESS](#page-20-7) and

dIf development error detection for the module Fls is enabled: the function [Fls\\_Erase](#page-27-6) shall check that the erase length is greater than 0 and that the erase end address (erase start address + length) is aligned to a flash sector boundary and that it lies within the specified upper flash address boundary. If this check fails, the function [Fls\\_Erase](#page-27-6) shall reject the erase request, raise the development error [FLS\\_E\\_PARAM\\_LENGTH](#page-20-8) and

dIf development error detection for the module Fls is enabled: the function [Fls\\_-](#page-27-6) [Erase](#page-27-6) shall check that the FLS module has been initialized. If this check fails, the function [Fls\\_Erase](#page-27-6) shall reject the erase request, raise the development error [FLS\\_-](#page-20-5)

29 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

the flash memory base address + [TargetAddress](#page-27-7) of size Length.

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-12-1) [SRS\\_Fls\\_12136,](#page-14-4) [SRS\\_Fls\\_12159](#page-15-6)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-12-1) [SRS\\_Fls\\_12136,](#page-14-4) [SRS\\_Fls\\_12159](#page-15-6)

<span id="page-29-3"></span>**[SWS\_Fls\_00023]**

<span id="page-29-2"></span>**[SWS\_Fls\_00145]**

<span id="page-29-0"></span>**8.3.3 [Fls\\_Write](#page-29-4)**

runtime.c

d

c

return with E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_Fls\\_12143](#page-14-5)

*Upstream requirements:* [SRS\\_Fls\\_12136](#page-14-4)

*Upstream requirements:* [SRS\\_Fls\\_12135](#page-14-3)

*Syntax* Std\_ReturnType Fls\_Write (

)

*Description* Writes one or more complete flash pages.

*Service Name* Fls\_Write

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fls.h

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

<span id="page-29-1"></span>**[SWS\_Fls\_00251] Definition of API function Fls\_Write**

<span id="page-29-4"></span>[Fls\\_AddressType](#page-24-6) TargetAddress, const uint8\* SourceAddressPtr,

SourceAddressPtr Pointer to source data buffer

30 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

*Return value* Std\_ReturnType E\_OK: write command has been accepted

<span id="page-29-6"></span>TargetAddress Target address in flash memory. This address offset will be added

Length Number of bytes to write Min.: 1 Max.: FLS\_SIZE - TargetAddress

<span id="page-29-5"></span>to the flash memory base address. Min.: 0 Max.: FLS\_SIZE - 1

E\_NOT\_OK: write command has not been accepted

[Fls\\_LengthType](#page-24-7) Length

dIf runtime error detection for the module Fls is enabled: the function [Fls\\_Erase](#page-27-6) shall check that the FLS module is currently not busy. If this check fails, the function [Fls\\_-](#page-27-6) [Erase](#page-27-6) shall reject the erase request, raise the development error [FLS\\_E\\_BUSY](#page-20-10) and

dIf possible, e.g. with interrupt controlled implementations, the FLS module shall start the first round of the erase job directly within the function [Fls\\_Erase](#page-27-6) to reduce overall

<span id="page-30-1"></span>**[SWS\_Fls\_00223]**

the flash device.c

<span id="page-30-4"></span>**[SWS\_Fls\_00331]**

<span id="page-30-5"></span>**[SWS\_Fls\_00332]**

to MEMIF\_BUSY.c

<span id="page-30-6"></span>**[SWS\_Fls\_00333]**

JOB\_PENDING.c

<span id="page-30-7"></span>**[SWS\_Fls\_00334]**

<span id="page-30-2"></span>**[SWS\_Fls\_00225]**

<span id="page-30-3"></span>**[SWS\_Fls\_00226]**

<span id="page-30-0"></span>**[SWS\_Fls\_00026]**

*Upstream requirements:* [SRS\\_Fls\\_12135](#page-14-3)

*Upstream requirements:* [SRS\\_Fls\\_12135](#page-14-3)

*Upstream requirements:* [SRS\\_Fls\\_12135](#page-14-3)

*Upstream requirements:* [SRS\\_Fls\\_12135](#page-14-3)

*Upstream requirements:* [SRS\\_Fls\\_12135](#page-14-3)

*Upstream requirements:* [SRS\\_Fls\\_12135](#page-14-3)

[TargetAddress](#page-29-6) of size Length.c

*Upstream requirements:* [SRS\\_Fls\\_12135,](#page-14-3) [SRS\\_Fls\\_12144](#page-14-6)

chronously within the FLS module's main function.c

ables and initiate a write job.c

dThe job of the function [Fls\\_Write](#page-29-4) shall write one or more complete flash pages to

dThe function [Fls\\_Write](#page-29-4) shall copy the given parameters to Fls module internal vari-

dAfter initiating the write job, the function [Fls\\_Write](#page-29-4) shall set the FLS module status

dAfter initiating the write job, the function [Fls\\_Write](#page-29-4) shall set the job result to MEMIF\_

dThe FLS module shall execute the write job of the function [Fls\\_Write](#page-29-4) asyn-

dThe job of the function [Fls\\_Write](#page-29-4) shall program a flash memory block with data provided via [SourceAddressPtr](#page-29-5) starting from the flash memory base address +

dIf development error detection for the module Fls is enabled: the function [Fls\\_Write](#page-29-4) [s](#page-29-6)hall check that the write start address (flash memory base address + [TargetAd-](#page-29-6)

31 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-12-1) [SRS\\_Fls\\_12135,](#page-14-3) [SRS\\_Fls\\_12159](#page-15-6)

dAfter initiating the write job, the function [Fls\\_Write](#page-29-4) shall return with E\_OK.c

[dress](#page-29-6)) is aligned to a flash page boundary and that it lies within the specified lower and upper flash address boundaries. If this check fails, the function [Fls\\_Write](#page-29-4) shall reject the write request, raise the development error [FLS\\_E\\_PARAM\\_ADDRESS](#page-20-7) and re-

dIf development error detection for the module Fls is enabled: the function [Fls\\_Write](#page-29-4) shall check that the write length is greater than 0, that the write end address (write start address + length) is aligned to a flash page boundary and that it lies within the specified upper flash address boundary. If this check fails, the function [Fls\\_Write](#page-29-4) shall reject the write request, raise the development error [FLS\\_E\\_PARAM\\_LENGTH](#page-20-8) and

dIf development error detection for the module Fls is enabled: the function [Fls\\_Write](#page-29-4) shall check that the FLS module has been initialized. If this check fails, the function [Fls\\_Write](#page-29-4) shall reject the write request, raise the development error [FLS\\_E\\_UNINIT](#page-20-5)

dIf runtime error detection for the module Fls is enabled: the function [Fls\\_Write](#page-29-4) shall check that the FLS module is currently not busy. If this check fails, the function [Fls\\_-](#page-29-4) [Write](#page-29-4) shall reject the write request, raise the development error [FLS\\_E\\_BUSY](#page-20-10) and

dIf development error detection for the module Fls is enabled: the function [Fls\\_Write](#page-29-4) shall check the given data buffer pointer for not being a null pointer. If the data buffer pointer is a null pointer, the function [Fls\\_Write](#page-29-4) shall reject the write request, raise

dIf possible, e.g. with interrupt controlled implementations, the FLS module shall start the first round of the write job directly within the function [Fls\\_Write](#page-29-4) to reduce overall

32 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

the development error [FLS\\_E\\_PARAM\\_DATA](#page-20-9) and return with E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-12-1) [SRS\\_Fls\\_12135,](#page-14-3) [SRS\\_Fls\\_12159](#page-15-6)

turn with E\_NOT\_OK.c

return with E\_NOT\_OK.c

and return with E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-9)

*Upstream requirements:* [SRS\\_Fls\\_12143](#page-14-5)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-1)

*Upstream requirements:* [SRS\\_Fls\\_12135](#page-14-3)

<span id="page-31-2"></span>**[SWS\_Fls\_00066]**

<span id="page-31-4"></span>**[SWS\_Fls\_00030]**

<span id="page-31-1"></span>**[SWS\_Fls\_00157]**

<span id="page-31-3"></span>**[SWS\_Fls\_00146]**

runtime.c

return with E\_NOT\_OK.c

<span id="page-31-0"></span>**[SWS\_Fls\_00027]**

<span id="page-32-0"></span>**8.3.4 [Fls\\_Cancel](#page-32-5)**

d

c

<span id="page-32-3"></span>**[SWS\_Fls\_00252] Definition of API function Fls\_Cancel**

*Upstream requirements:* [SRS\\_Fls\\_12137](#page-14-7)

*Syntax* void Fls\_Cancel (

*Description* Cancels an ongoing job.

*Upstream requirements:* [SRS\\_Fls\\_12137](#page-14-7)

*Upstream requirements:* [SRS\\_Fls\\_12137](#page-14-7)

*Upstream requirements:* [SRS\\_Fls\\_12137](#page-14-7)

ables (like address, length and data pointer).c

after returning from this function a new job can be started.c

in the hardware device (hence it's asynchronous w.r.t. the hardware).

dThe function [Fls\\_Cancel](#page-32-5) shall cancel an ongoing flash read, write, erase or com-

dThe function [Fls\\_Cancel](#page-32-5) shall abort a running job synchronously so that directly

Note: The function [Fls\\_Cancel](#page-32-5) is synchronous in its behaviour but at the same time asynchronous w.r.t. the underlying hardware: The job of the [Fls\\_Cancel](#page-32-5) function (i.e. make the module ready for a new job request) is finished when it returns to the caller (hence it's synchronous) but on the other hand e.g. an erase job might still be ongoing

dThe function [Fls\\_Cancel](#page-32-5) shall reset the FLS module's internal job processing vari-

33 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-32-5"></span>void )

*Service Name* Fls\_Cancel

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x03

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Fls.h

<span id="page-32-1"></span>**[SWS\_Fls\_00229]**

<span id="page-32-2"></span>**[SWS\_Fls\_00230]**

<span id="page-32-4"></span>**[SWS\_Fls\_00335]**

pare job.c

<span id="page-33-4"></span>**[SWS\_Fls\_00336]**

<span id="page-33-3"></span>**[SWS\_Fls\_00033]**

<span id="page-33-0"></span>**[SWS\_Fls\_00147]**

<span id="page-33-1"></span>**[SWS\_Fls\_00183]**

<span id="page-33-2"></span>**[SWS\_Fls\_00356]**

*Upstream requirements:* [SRS\\_Fls\\_12137](#page-14-7)

*Upstream requirements:* [RS\\_BRF\\_01064](#page-12-7)

figuration parameter [FlsCancelApi](#page-63-0).c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-9)

*Upstream requirements:* [SRS\\_Fls\\_12137,](#page-14-7) [SRS\\_Fls\\_12143](#page-14-5)

[Fls\\_Cancel](#page-32-5) shall leave the job result unchanged.c

inform the caller about the cancellation of a job.c

an ongoing job with the function [Fls\\_Cancel](#page-32-5).

*Upstream requirements:* [SRS\\_BSW\\_00171,](#page-12-8) [SRS\\_Fls\\_12137](#page-14-7)

dThe function [Fls\\_Cancel](#page-32-5) shall set the FLS module state to MEMIF\_IDLE.c

dThe function [Fls\\_Cancel](#page-32-5) shall set the job result to MEMIF\_JOB\_CANCELED if the job result currently has the value MEMIF\_JOB\_PENDING. Otherwise the function

dIf configured, the function [Fls\\_Cancel](#page-32-5) shall call the error notification function to

Note: The content of the affected flash memory cells will be undefined when canceling

dThe function [Fls\\_Cancel](#page-32-5) shall be pre-compile time configurable On/Off by the con-

dIf development error detection for the module Fls is enabled: the function [Fls\\_-](#page-32-5) [Cancel](#page-32-5) shall check that the FLS module has been initialized. If this check fails, the function [Fls\\_Cancel](#page-32-5) shall raise the development error [FLS\\_E\\_UNINIT](#page-20-5) and return.c

34 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-34-0"></span>**8.3.5 [Fls\\_GetStatus](#page-34-4)**

d

c

*Upstream requirements:* [SRS\\_Fls\\_12138](#page-14-8)

<span id="page-34-4"></span>*Service Name* Fls\_GetStatus

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Service ID [hex]* 0x04

*Available via* Fls.h

<span id="page-34-2"></span>**[SWS\_Fls\_00034]**

<span id="page-34-1"></span>**[SWS\_Fls\_00184]**

<span id="page-34-3"></span>**[SWS\_Fls\_00253] Definition of API function Fls\_GetStatus**

dThe function [Fls\\_GetStatus](#page-34-4) shall return the FLS module state synchronously.c

dThe function [Fls\\_GetStatus](#page-34-4) shall be pre-compile time configurable On/Off by the

Note: The function [Fls\\_GetStatus](#page-34-4) may be called before the module has been ini-

35 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

*Syntax* MemIf\_StatusType Fls\_GetStatus ( void )

*Return value* MemIf\_StatusType – *Description* Returns the driver state.

*Upstream requirements:* [SRS\\_Fls\\_12138](#page-14-8)

*Upstream requirements:* [SRS\\_Fls\\_12138,](#page-14-8) [SRS\\_BSW\\_00171](#page-12-8)

configuration parameter [FlsGetStatusApi](#page-66-0).c

tialized in which case it shall return MEMIF\_UNINIT.

<span id="page-35-0"></span>**8.3.6 [Fls\\_GetJobResult](#page-35-6)**

*Service Name* Fls\_GetJobResult

*Service ID [hex]* 0x05

*Available via* Fls.h

<span id="page-35-3"></span>**[SWS\_Fls\_00035]**

<span id="page-35-5"></span>**[SWS\_Fls\_00036]**

<span id="page-35-1"></span>**[SWS\_Fls\_00185]**

<span id="page-35-2"></span>**[SWS\_Fls\_00358]**

chronouslyc

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

d

c

<span id="page-35-4"></span>**[SWS\_Fls\_00254] Definition of API function Fls\_GetJobResult**

*Syntax* MemIf\_JobResultType Fls\_GetJobResult (

<span id="page-35-6"></span>void )

*Return value* MemIf\_JobResultType – *Description* Returns the result of the last job.

*Upstream requirements:* [SRS\\_Fls\\_12143](#page-14-5)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-12-8)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-9)

the configuration parameter [FlsGetJobResultApi](#page-66-1).c

*Upstream requirements:* [SRS\\_Fls\\_12134,](#page-14-2) [SRS\\_Fls\\_12135,](#page-14-3) [SRS\\_Fls\\_12136,](#page-14-4) [SRS\\_Fls\\_12137](#page-14-7)

*Upstream requirements:* [SRS\\_Fls\\_12134,](#page-14-2) [SRS\\_Fls\\_12135,](#page-14-3) [SRS\\_Fls\\_12136,](#page-14-4) [SRS\\_Fls\\_12137](#page-14-7)

dThe function [Fls\\_GetJobResult](#page-35-6) shall return the result of the last job syn-

dThe erase, write, read and compare functions shall share the same job result, i.e. only the result of the last job can be queried. The FLS module shall overwrite the job result

dThe function [Fls\\_GetJobResult](#page-35-6) shall be pre-compile time configurable On/Off by

dIf development error detection for the module Fls is enabled: the function [Fls\\_-](#page-35-6) [GetJobResult](#page-35-6) shall check that the FLS module has been initialized. If this check

36 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

with MEMIF\_JOB\_PENDING if the FLS module has accepted a new job.c

fails, the function [Fls\\_GetJobResult](#page-35-6) shall raise the development error [FLS\\_E\\_-](#page-20-5)

[UNINIT](#page-20-5) and return with MEMIF\_JOB\_FAILED.c

*Upstream requirements:* [SRS\\_Fls\\_12134](#page-14-2)

*Syntax* Std\_ReturnType Fls\_Read (

)

*Description* Reads from flash memory.

*Upstream requirements:* [SRS\\_Fls\\_12134](#page-14-2)

*Upstream requirements:* [SRS\\_Fls\\_12134](#page-14-2)

ables and initiate a read job.c

*Service Name* Fls\_Read

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Available via* Fls.h

<span id="page-36-1"></span>**[SWS\_Fls\_00236]**

<span id="page-36-3"></span>**[SWS\_Fls\_00337]**

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

<span id="page-36-2"></span>**[SWS\_Fls\_00256] Definition of API function Fls\_Read**

*Parameters (out)* TargetAddressPtr Pointer to target data buffer

dThe function [Fls\\_Read](#page-36-4) shall read from flash memory.c

*Return value* Std\_ReturnType E\_OK: read command has been accepted

<span id="page-36-4"></span>[Fls\\_AddressType](#page-24-6) SourceAddress, uint8\* TargetAddressPtr, [Fls\\_LengthType](#page-24-7) Length

SourceAddress Source address in flash memory. This address offset will be

<span id="page-36-6"></span>Length Number of bytes to read Min.: 1 Max.: FLS\_SIZE - Source

SIZE - 1

<span id="page-36-7"></span>Address

dThe function [Fls\\_Read](#page-36-4) shall copy the given parameters to FLS module internal vari-

37 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-36-5"></span>added to the flash memory base address. Min.: 0 Max.: FLS\_

E\_NOT\_OK: read command has not been accepted

<span id="page-36-0"></span>**8.3.7 [Fls\\_Read](#page-36-4)**

d

c

<span id="page-37-4"></span>**[SWS\_Fls\_00338]**

MEMIF\_BUSY.c

<span id="page-37-5"></span>**[SWS\_Fls\_00339]**

<span id="page-37-6"></span>**[SWS\_Fls\_00340]**

<span id="page-37-2"></span>**[SWS\_Fls\_00238]**

<span id="page-37-3"></span>**[SWS\_Fls\_00239]**

<span id="page-37-0"></span>**[SWS\_Fls\_00097]**

<span id="page-37-1"></span>**[SWS\_Fls\_00098]**

*Upstream requirements:* [SRS\\_Fls\\_12134](#page-14-2)

*Upstream requirements:* [SRS\\_Fls\\_12134](#page-14-2)

*Upstream requirements:* [SRS\\_Fls\\_12134](#page-14-2)

within the FLS module's main function.c

*Upstream requirements:* [SRS\\_Fls\\_12134](#page-14-2)

the buffer pointed to by [TargetAddressPtr](#page-36-7).c

[FLS\\_E\\_PARAM\\_ADDRESS](#page-20-7) and return with E\_NOT\_OK.c

error [FLS\\_E\\_PARAM\\_LENGTH](#page-20-8) and return with E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_Fls\\_12134,](#page-14-2) [SRS\\_Fls\\_12144](#page-14-6)

to MEMIF\_JOB\_PENDING.c

dAfter initiating a read job, the function [Fls\\_Read](#page-36-4) shall set the FLS module status to

dAfter initiating a read job, the function [Fls\\_Read](#page-36-4) shall set the FLS module job result

dThe FLS module shall execute the read job of the function [Fls\\_Read](#page-36-4) asynchronously

dThe read job of the function [Fls\\_Read](#page-36-4) shall copy a continuous flash memory block starting from the flash memory base address + [SourceAddress](#page-36-5) of size [Length](#page-36-6) to

dIf development error detection for the module Fls is enabled: the function [Fls\\_Read](#page-36-4) shall check that the read start address (flash memory base address + [SourceAd](#page-36-5)[dress](#page-36-5)) lies within the specified lower and upper flash address boundaries. If this check fails, the function [Fls\\_Read](#page-36-4) shall reject the read job, raise development error

dIf development error detection for the module Fls is enabled: the function [Fls\\_Read](#page-36-4) shall check that the read length is greater than 0 and that the read end address (read start address + length) lies within the specified upper flash address boundary. If this check fails, the function [Fls\\_Read](#page-36-4) shall reject the read job, raise the development

38 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-12-1) [SRS\\_Fls\\_12134,](#page-14-2) [SRS\\_Fls\\_12159](#page-15-6)

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-12-1) [SRS\\_Fls\\_12134,](#page-14-2) [SRS\\_Fls\\_12159](#page-15-6)

dAfter initiating a read job, the function [Fls\\_Read](#page-36-4) shall return with E\_OK.c

<span id="page-38-2"></span>**[SWS\_Fls\_00099]**

<span id="page-38-4"></span>**[SWS\_Fls\_00100]**

E\_NOT\_OK.c

<span id="page-38-1"></span>**[SWS\_Fls\_00158]**

<span id="page-38-3"></span>**[SWS\_Fls\_00240]**

return with E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-9)

*Upstream requirements:* [SRS\\_Fls\\_12143](#page-14-5)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-1)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-9)

*Upstream requirements:* [SRS\\_Fls\\_13301](#page-15-0)

*Syntax* Std\_ReturnType Fls\_Compare (

)

*Service Name* Fls\_Compare

*Service ID [hex]* 0x08

module has been initialized.c

<span id="page-38-0"></span>**8.3.8 [Fls\\_Compare](#page-38-6)**

d

dIf development error detection for the module Fls is enabled: the function [Fls\\_Read](#page-36-4) shall check that the driver has been initialized. If this check fails, the function [Fls\\_-](#page-36-4) [Read](#page-36-4) shall reject the read request, raise the development error [FLS\\_E\\_UNINIT](#page-20-5) and

dIf runtime error detection for the module Fls is enabled: the function [Fls\\_Read](#page-36-4) shall check that the driver is currently not busy. If this check fails, the function [Fls\\_Read](#page-36-4) shall reject the read request, raise the development error [FLS\\_E\\_BUSY](#page-20-10) and return with

dIf development error detection for the module Fls is enabled: the function [Fls\\_Read](#page-36-4) shall check the given data buffer pointer for not being a null pointer. If the data buffer pointer is a null pointer, the function [Fls\\_Read](#page-36-4) shall reject the read request, raise the

dThe FLS module's environment shall only call the function [Fls\\_Read](#page-36-4) after the FLS

development error [FLS\\_E\\_PARAM\\_DATA](#page-20-9) and return with E\_NOT\_OK.c

<span id="page-38-5"></span>**[SWS\_Fls\_00257] Definition of API function Fls\_Compare**

<span id="page-38-6"></span>[Fls\\_AddressType](#page-24-6) SourceAddress, const uint8\* TargetAddressPtr,

5

39 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

[Fls\\_LengthType](#page-24-7) Length

4

<span id="page-39-7"></span>SIZE - 1

Address

TargetAddressPtr Pointer to target data buffer

*Description* Compares the contents of an area of flash memory with that of an application data buffer.

dThe function [Fls\\_Compare](#page-38-6) shall compare the contents of an area of flash memory

dThe function [Fls\\_Compare](#page-38-6) shall copy the given parameters to Fls module internal

dAfter initiating the compare job, the function [Fls\\_Compare](#page-38-6) shall set the status to

dAfter initiating the compare job, the function [Fls\\_Compare](#page-38-6) shall set the job result to

dAfter initiating the compare job, the function [Fls\\_Compare](#page-38-6) shall return with E\_OK.c

40 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

*Return value* Std\_ReturnType E\_OK: compare command has been accepted

SourceAddress Source address in flash memory. This address offset will be

<span id="page-39-6"></span>Length Number of bytes to compare Min.: 1 Max.: FLS\_SIZE - Source

<span id="page-39-5"></span>added to the flash memory base address. Min.: 0 Max.: FLS\_

E\_NOT\_OK: compare command has not been accepted

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fls\_Com.h

*Upstream requirements:* [SRS\\_Fls\\_13301](#page-15-0)

with that of an application data buffer.c

*Upstream requirements:* [SRS\\_Fls\\_13301](#page-15-0)

variables and initiate a compare job.c

*Upstream requirements:* [SRS\\_Fls\\_13301](#page-15-0)

*Upstream requirements:* [SRS\\_Fls\\_13301](#page-15-0)

*Upstream requirements:* [SRS\\_Fls\\_13301](#page-15-0)

<span id="page-39-0"></span>**[SWS\_Fls\_00241]**

<span id="page-39-1"></span>**[SWS\_Fls\_00341]**

<span id="page-39-2"></span>**[SWS\_Fls\_00342]**

MEMIF\_BUSY.c

<span id="page-39-3"></span>**[SWS\_Fls\_00343]**

<span id="page-39-4"></span>**[SWS\_Fls\_00344]**

MEMIF\_JOB\_PENDING.c

*Parameters (in)*

c

<span id="page-40-0"></span>**[SWS\_Fls\_00243]**

<span id="page-40-5"></span>**[SWS\_Fls\_00244]**

<span id="page-40-1"></span>**[SWS\_Fls\_00150]**

<span id="page-40-2"></span>**[SWS\_Fls\_00151]**

<span id="page-40-3"></span>**[SWS\_Fls\_00152]**

<span id="page-40-4"></span>**[SWS\_Fls\_00153]**

return with E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_Fls\\_13301,](#page-15-0) [SRS\\_Fls\\_12144](#page-14-6)

within the FLS module's main function.c

*Upstream requirements:* [SRS\\_Fls\\_13301](#page-15-0)

*Upstream requirements:* [SRS\\_Fls\\_13301](#page-15-0)

*Upstream requirements:* [SRS\\_Fls\\_13301](#page-15-0)

*Upstream requirements:* [SRS\\_Fls\\_13301](#page-15-0)

[UNINIT](#page-20-5) and return with E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_Fls\\_13301](#page-15-0)

the buffer pointed to by [TargetAddressPtr](#page-39-7).c

dThe FLS module shall execute the job of the function [Fls\\_Compare](#page-38-6) asynchronously

dThe job of the function [Fls\\_Compare](#page-38-6) shall compare a continuous flash memory block starting from the flash memory base address + [SourceAddress](#page-39-5) of size [Length](#page-39-6) with

dIf development error detection for the module Fls is enabled: the function [Fls\\_-](#page-38-6) [Compare](#page-38-6) shall check that the compare start address (flash memory base address + [SourceAddress](#page-39-5)) lies within the specified lower and upper flash address boundaries. If this check fails, the function [Fls\\_Compare](#page-38-6) shall reject the compare job, raise the

dIf If development error detection for the module Fls is enabled: the function [Fls\\_-](#page-38-6) [Compare](#page-38-6) shall check that the given length is greater than 0 and that the compare end address (compare start address + length) lies within the specified upper flash address boundary. If this check fails, the function [Fls\\_Compare](#page-38-6) shall reject the compare job, raise the development error [FLS\\_E\\_PARAM\\_LENGTH](#page-20-8) and return with E\_NOT\_OK.c

dIf development error detection for the module Fls is enabled: the function [Fls\\_-](#page-38-6) [Compare](#page-38-6) shall check that the driver has been initialized. If this check fails, the function [Fls\\_Compare](#page-38-6) shall reject the compare job, raise the development error [FLS\\_E\\_-](#page-20-5)

dIf runtime error detection for the module Fls is enabled: the function [Fls\\_Compare](#page-38-6) shall check that the driver is currently not busy. If this check fails, the function [Fls\\_-](#page-38-6) [Compare](#page-38-6) shall reject the compare job, raise the development error [FLS\\_E\\_BUSY](#page-20-10) and

41 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

development error [FLS\\_E\\_PARAM\\_ADDRESS](#page-20-7) and return with E\_NOT\_OK.c

<span id="page-41-1"></span>**[SWS\_Fls\_00273]**

<span id="page-41-2"></span>**[SWS\_Fls\_00186]**

<span id="page-41-0"></span>**8.3.9 [Fls\\_SetMode](#page-41-5)**

d

c

*Upstream requirements:* [RS\\_BRF\\_01064](#page-12-7)

figuration parameter [FlsCompareApi](#page-64-0).c

*Upstream requirements:* [SRS\\_Fls\\_13302](#page-15-7)

*Syntax* void Fls\_SetMode (

)

*Description* Sets the flash driver's operation mode.

*Upstream requirements:* [SRS\\_Fls\\_13302](#page-15-7)

*Service Name* Fls\_SetMode

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Fls.h

<span id="page-41-3"></span>**[SWS\_Fls\_00155]**

"Mode" parameter.c

*Upstream requirements:* [SRS\\_BSW\\_00171,](#page-12-8) [SRS\\_Fls\\_13301](#page-15-0)

<span id="page-41-4"></span>**[SWS\_Fls\_00258] Definition of API function Fls\_SetMode**

<span id="page-41-5"></span>MemIf\_ModeType Mode

dIf development error detection for the module Fls is enabled: the function [Fls\\_-](#page-38-6) [Compare](#page-38-6) shall check the given data buffer pointer for not being a null pointer. If the data buffer pointer is a null pointer, the function [Fls\\_Compare](#page-38-6) shall reject the request,

dThe function [Fls\\_Compare](#page-38-6) shall be pre-compile time configurable On/Off by the con-

*Parameters (in)* Mode MEMIF\_MODE\_SLOW: Slow read access / normal SPI access.

dThe function [Fls\\_SetMode](#page-41-5) shall set the FLS module's operation mode to the given

42 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

MEMIF\_MODE\_FAST: Fast read access / SPI burst access.

raise the development error [FLS\\_E\\_PARAM\\_DATA](#page-20-9) and return with E\_NOT\_OK.c

<span id="page-42-4"></span>**[SWS\_Fls\_00156]**

[FLS\\_E\\_BUSY](#page-20-10).c

d

c

<span id="page-42-1"></span>**[SWS\_Fls\_00187]**

*Upstream requirements:* [SRS\\_Fls\\_13302](#page-15-7)

figuration parameter [FlsSetModeApi](#page-67-0).c

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-13-10)

*Syntax* void Fls\_GetVersionInfo (

*Description* Returns the version information of this module.

argument is a NULL pointer and return without any action.c

)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-1)

*Service Name* Fls\_GetVersionInfo

*Service ID [hex]* 0x10

*Return value* None

*Available via* Fls.h

<span id="page-42-2"></span>**[SWS\_Fls\_00363]**

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-42-0"></span>**8.3.10 [Fls\\_GetVersionInfo](#page-42-5)**

*Upstream requirements:* [SRS\\_BSW\\_00171,](#page-12-8) [SRS\\_Fls\\_13302](#page-15-7)

<span id="page-42-3"></span>**[SWS\_Fls\_00259] Definition of API function Fls\_GetVersionInfo**

<span id="page-42-5"></span>Std\_VersionInfoType\* VersioninfoPtr

*Parameters (out)* VersioninfoPtr Pointer to where to store the version information of this module.

dIf development error detection for the module Fls is enabled: the function [Fls\\_-](#page-42-5) [GetVersionInfo](#page-42-5) shall raise the development error [FLS\\_E\\_PARAM\\_POINTER](#page-20-19) if the

43 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

dIf runtime error detection for the module Fls is enabled: the function [Fls\\_SetMode](#page-41-5) shall check that the FLS module is currently not busy. If this check fails, the function [Fls\\_SetMode](#page-41-5) shall reject the set mode request and raise the development error code

dThe function [Fls\\_SetMode](#page-41-5) shall be pre-compile time configurable On/Off by the con-

<span id="page-43-0"></span>**8.3.11 [Fls\\_BlankCheck](#page-43-5)**

d

c

*Upstream requirements:* [RS\\_BRF\\_01076](#page-12-5)

*Syntax* Std\_ReturnType Fls\_BlankCheck (

respectively.

*Upstream requirements:* [RS\\_BRF\\_01076](#page-12-5)

erased but not (yet) re-programmed.c

*Upstream requirements:* [SRS\\_Fls\\_12144](#page-14-6)

*Upstream requirements:* [SRS\\_Fls\\_12144](#page-14-6)

module status to MEMIF\_BUSY.c

ternal variables and initiate the verification job.c

)

*Service Name* Fls\_BlankCheck

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fls.h

<span id="page-43-2"></span>**[SWS\_Fls\_00373]**

<span id="page-43-3"></span>**[SWS\_Fls\_00374]**

<span id="page-43-4"></span>**[SWS\_Fls\_00375]**

*Parameters (in)*

<span id="page-43-1"></span>**[SWS\_Fls\_00371] Definition of API function Fls\_BlankCheck**

[Fls\\_LengthType](#page-24-7) Length

<span id="page-43-5"></span>[Fls\\_AddressType](#page-24-6) TargetAddress,

*Return value* Std\_ReturnType E\_OK: request for blank checking has been accepted by the module

the module *Description* The function Fls\_BlankCheck shall verify, whether a given memory area has been erased but

dThe function [Fls\\_BlankCheck](#page-43-5) shall verify, whether a given memory area has been

dThe function [Fls\\_BlankCheck](#page-43-5) shall copy the given parameters to FLS module in-

dAfter initiating the verification job, the function [Fls\\_BlankCheck](#page-43-5) shall set the FLS

44 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-43-6"></span>TargetAddress Address in flash memory from which the blank check should be started. Min.: 0 Max.: FLS\_SIZE - 1

<span id="page-43-7"></span>Length Number of bytes to be checked for erase pattern. Min.: 1 Max.: FLS\_SIZE - TargetAddress

not (yet) programmed. The function shall limit the maximum number of checked flash cells per main function cycle to the configured value FlsMaxReadNormalMode or FlsMaxReadFastMode

E\_NOT\_OK: request for blank checking has not been accepted by

<span id="page-44-0"></span>**[SWS\_Fls\_00376]**

<span id="page-44-1"></span>**[SWS\_Fls\_00377]**

<span id="page-44-2"></span>**[SWS\_Fls\_00378]**

<span id="page-44-3"></span>**[SWS\_Fls\_00379]**

<span id="page-44-4"></span>**[SWS\_Fls\_00380]**

NOT\_OK.c

<span id="page-44-5"></span>**[SWS\_Fls\_00381]**

E\_NOT\_OK.c

of size [Length](#page-43-7) is erased.c

OK.c

*Upstream requirements:* [SRS\\_Fls\\_12144](#page-14-6)

*Upstream requirements:* [SRS\\_Fls\\_12144](#page-14-6)

*Upstream requirements:* [SRS\\_Fls\\_12144](#page-14-6)

*Upstream requirements:* [SRS\\_Fls\\_12144](#page-14-6)

*Upstream requirements:* [SRS\\_Fls\\_12159](#page-15-6)

*Upstream requirements:* [SRS\\_Fls\\_12159](#page-15-6)

asynchronously within the FLS module's main function.c

module job result to MEMIF\_JOB\_PENDING.c

dAfter initiating the verification job, the function [Fls\\_BlankCheck](#page-43-5) shall set the FLS

dAfter initiating the verification job, the function [Fls\\_BlankCheck](#page-43-5) shall return with E\_

dThe FLS module shall execute the verification job of the function [Fls\\_BlankCheck](#page-43-5)

dThe verification job of the function [Fls\\_BlankCheck](#page-43-5) shall check, that the continuous flash memory area starting from the flash memory base address + [TargetAddress](#page-43-6)

dIf development error detection for the module FLS is enabled; the function [Fls\\_-](#page-43-5) [BlankCheck](#page-43-5) shall check that the verification start address (flash memory base address + [TargetAddress](#page-43-6)) lies within the specified lower and upper flash address boundaries. If this check fails, the function [Fls\\_BlankCheck](#page-43-5) shall reject the verification job, raise the development error [FLS\\_E\\_PARAM\\_ADDRESS](#page-20-7) and return with E\_

dIf development error detection for the module FLS is enabled: the function [Fls\\_-](#page-43-5) [BlankCheck](#page-43-5) shall check that the given length is greater than 0 and that the verification end address (verification start address + length) lies within the specified upper flash address boundary. If this check fails, the function [Fls\\_BlankCheck](#page-43-5) shall reject the verification job, raise the development error [FLS\\_E\\_PARAM\\_LENGTH](#page-20-8) and return with

45 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-45-3"></span>**[SWS\_Fls\_00382]**

<span id="page-45-4"></span>**[SWS\_Fls\_00383]**

<span id="page-45-2"></span>**[SWS\_Fls\_00193]**

<span id="page-45-5"></span>**[SWS\_Fls\_00269]**

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-9)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-9)

<span id="page-45-0"></span>**8.4 Callback notifications**

<span id="page-45-1"></span>**8.5 Scheduled functions**

*Upstream requirements:* [SRS\\_BSW\\_00432](#page-13-11)

error [FLS\\_E\\_UNINIT](#page-20-5) and return with E\_NOT\_OK.c

error [FLS\\_E\\_BUSY](#page-20-10) and return with E\_NOT\_OK.c

This is a list of functions provided for other modules.

Driver since this module is at the lowest (software) layer [\[6\]](#page-9-8).

*Upstream requirements:* [SRS\\_BSW\\_00164,](#page-12-9) [SRS\\_BSW\\_00325](#page-12-10)

be propagated upward through several software layers.c

and no paramete. All functions shall be non reentrant.

nizing two scheduled functions would outweigh the benefits.c

dIf development error detection for the module FLS is enabled: the function [Fls\\_-](#page-43-5) [BlankCheck](#page-43-5) shall check that the driver has been initialized. If this check fails, the function [Fls\\_BlankCheck](#page-43-5) shall reject the verification request, raise the development

dIf runtime error detection for the module FLS is enabled: the function [Fls\\_-](#page-43-5) [BlankCheck](#page-43-5) shall check that the driver is currently not busy. If this check fails, the function [Fls\\_BlankCheck](#page-43-5) shall reject the verification request, raise the development

Note: There are no callback functions to lower layer modules provided by the Flash

dDepending on implementation, callback routines provided and/or invoked by the FLS module may be called on interrupt level. The module providing those routines has therefore to make sure that their runtime is reasonably short, i.e. since callbacks may

This chapter lists all functions provided by the Fls module and called directly by the Basic Software Module Scheduler. The following functions shall have no return value

dThe Fls module shall provide only one scheduled function. Reading from / writing to flash memory cannot usually be done simultaneously and the overhead for synchro-

46 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-46-0"></span>**8.5.1 [Fls\\_MainFunction](#page-46-6)**

d

c

*Upstream requirements:* [SRS\\_Fls\\_12144](#page-14-6)

*Syntax* void Fls\_MainFunction ( void )

*Description* Performs the processing of jobs.

*Upstream requirements:* [SRS\\_Fls\\_12144](#page-14-6)

*Upstream requirements:* [SRS\\_Fls\\_12144](#page-14-6)

*Upstream requirements:* [SRS\\_Fls\\_12144](#page-14-6)

FLS module's operating mode (normal, fast).c

[Fls\\_MainFunction](#page-46-6) cyclically until the job is finished.c

write, erase and compare jobs.c

<span id="page-46-6"></span>*Service Name* Fls\_MainFunction

*Service ID [hex]* 0x06

<span id="page-46-1"></span>**[SWS\_Fls\_00037]**

<span id="page-46-2"></span>**[SWS\_Fls\_00038]**

rently pending.

ing.c

<span id="page-46-3"></span>**[SWS\_Fls\_00039]**

<span id="page-46-5"></span>**[SWS\_Fls\_00040]**

*Available via* SchM\_Fls.h

<span id="page-46-4"></span>**[SWS\_Fls\_00255] Definition of scheduled function Fls\_MainFunction**

dThe function [Fls\\_MainFunction](#page-46-6) shall perform the processing of the flash read,

dWhen a job has been initiated, the FLS module's environment shall call the function

Note: The function [Fls\\_MainFunction](#page-46-6) may also be called cyclically if no job is cur-

dThe function [Fls\\_MainFunction](#page-46-6) shall return without any action if no job is pend-

*Upstream requirements:* [SRS\\_Fls\\_13303,](#page-15-8) [SRS\\_Fls\\_13304,](#page-15-9) [SRS\\_Fls\\_12145,](#page-14-9) [SRS\\_Fls\\_12184](#page-15-10)

dThe function [Fls\\_MainFunction](#page-46-6) shall only process as much data in one call cycle as statically configured for the current job type (read, write or compare) and the current

47 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-47-0"></span>**[SWS\_Fls\_00104]**

<span id="page-47-1"></span>**[SWS\_Fls\_00105]**

<span id="page-47-2"></span>**[SWS\_Fls\_00106]**

<span id="page-47-3"></span>**[SWS\_Fls\_00154]**

<span id="page-47-4"></span>**[SWS\_Fls\_00385]**

<span id="page-47-5"></span>**[SWS\_Fls\_00200]**

due to a hardware error.c

due to a hardware error.c

due to a hardware error.c

fails due to a hardware error.c

strictions imposed by the Hardware.c

*Upstream requirements:* [SRS\\_Fls\\_12141](#page-14-10)

*Upstream requirements:* [SRS\\_Fls\\_12135,](#page-14-3) [SRS\\_Fls\\_12159](#page-15-6)

*Upstream requirements:* [SRS\\_BSW\\_00339,](#page-13-12) [SRS\\_BSW\\_00385,](#page-13-3) [SRS\\_BSW\\_00466](#page-13-13)

*Upstream requirements:* [SRS\\_BSW\\_00339,](#page-13-12) [SRS\\_BSW\\_00385,](#page-13-3) [SRS\\_BSW\\_00466](#page-13-13)

*Upstream requirements:* [SRS\\_BSW\\_00339,](#page-13-12) [SRS\\_BSW\\_00385,](#page-13-3) [SRS\\_BSW\\_00466](#page-13-13)

*Upstream requirements:* [SRS\\_BSW\\_00339,](#page-13-12) [SRS\\_BSW\\_00385,](#page-13-3) [SRS\\_BSW\\_00466](#page-13-13)

dThe function [Fls\\_MainFunction](#page-46-6) shall set the job result to MEMIF\_JOB\_FAILED and report the error code [FLS\\_E\\_ERASE\\_FAILED](#page-20-14) to the DET if a flash erase job fails

dThe function [Fls\\_MainFunction](#page-46-6) shall set the job result to MEMIF\_JOB\_FAILED and report the error code [FLS\\_E\\_WRITE\\_FAILED](#page-20-15) to the DET if a flash write job fails

dThe function [Fls\\_MainFunction](#page-46-6) shall set the job result to MEMIF\_JOB\_FAILED and report the error code [FLS\\_E\\_READ\\_FAILED](#page-20-16) to the DET if a flash read job fails

dThe function [Fls\\_MainFunction](#page-46-6) shall set the job result to MEMIF\_JOB\_FAILED and report the error code [FLS\\_E\\_COMPARE\\_FAILED](#page-20-17) to the DET if a flash compare job

dIf the underlying flash technology requires a certain alignment of the read address or length information and if the address and/or length parameter for a read or compare Job are not correctly aligned, the function [Fls\\_MainFunction](#page-46-6) shall internally compensate for this missing alignment, that is the function [Fls\\_MainFunction](#page-46-6) shall provide byte-wise read access to the flash memory, regardless of any alignment re-

dThe function [Fls\\_MainFunction](#page-46-6) shall set the job result to MEMIF\_BLOCK\_INCON-

48 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

SISTENT if the compared data from a flash compare job are not equal.c

<span id="page-48-4"></span>**[SWS\_Fls\_00022]**

<span id="page-48-3"></span>**[SWS\_Fls\_00055]**

<span id="page-48-0"></span>**[SWS\_Fls\_00056]**

[FAILED](#page-20-12).c

<span id="page-48-1"></span>**[SWS\_Fls\_00345]**

<span id="page-48-2"></span>**[SWS\_Fls\_00346]**

*Upstream requirements:* [SRS\\_Fls\\_12160](#page-15-11)

*Upstream requirements:* [SRS\\_Fls\\_12158](#page-14-11)

*Upstream requirements:* [SRS\\_Fls\\_12141](#page-14-10)

*Upstream requirements:* [SRS\\_Fls\\_12144](#page-14-6)

*Upstream requirements:* [SRS\\_Fls\\_12144](#page-14-6)

fication function if configured (see [\[ECUC\\_Fls\\_00307\]](#page-73-0)).c

dIf erase verification is enabled (compile switch [FlsEraseVerificationEnabled](#page-65-1) set to TRUE): After a flash block has been erased, the function [Fls\\_MainFunction](#page-46-6) shall compare the contents of the addressed memory area against the value of an erased flash cell to check that the block has been completely erased. If this check fails, the function [Fls\\_MainFunction](#page-46-6) shall set the FLS module's job result to MEMIF\_

dIf erase verification is enabled (compile switch [FlsEraseVerificationEnabled](#page-65-1) set to TRUE): Before writing a flash block, the function [Fls\\_MainFunction](#page-46-6) shall compare the contents of the addressed memory area against the value of an erased flash cell to check that the block has been completely erased. If this check fails, the function [Fls\\_MainFunction](#page-46-6) shall set the FLS module's job result to MEMIF\_JOB\_

dIf write verification is enabled (compile switch [FlsWriteVerificationEnabled](#page-70-0) set to TRUE): After writing a flash block, the function [Fls\\_MainFunction](#page-46-6) shall compare the contents of the reprogrammed memory area against the contents of the provided application buffer to check that the block has been completely reprogrammed. If this check fails, the function [Fls\\_MainFunction](#page-46-6) shall set the FLS module's job result to MEMIF\_JOB\_FAILED and raise the runtime error [FLS\\_E\\_VERIFY\\_WRITE\\_-](#page-20-12)

dAfter a read, erase, write or compare job has been finished, the function [Fls\\_Main-](#page-46-6)[Function](#page-46-6) shall set the FLS module's job result to MEMIF\_JOB\_OK if it is currently in

dAfter a read, erase, write or compare job has been finished, the function [Fls\\_Main-](#page-46-6)[Function](#page-46-6) shall set the FLS module's state to MEMIF\_IDLE and call the job end noti-

49 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

state MEMIF\_JOB\_PENDING. Otherwise, it shall leave the result unchanged.c

JOB\_FAILED and raise the runtime error [FLS\\_E\\_VERIFY\\_ERASE\\_FAILED](#page-20-11).c

FAILED and raise the runtime error [FLS\\_E\\_VERIFY\\_ERASE\\_FAILED](#page-20-11).c

<span id="page-49-4"></span>**[SWS\_Fls\_00232]**

<span id="page-49-2"></span>**[SWS\_Fls\_00233]**

<span id="page-49-3"></span>**[SWS\_Fls\_00234]**

<span id="page-49-5"></span>**[SWS\_Fls\_00235]**

port (e.g. read jobs).c

compare / erase or write job.c

*Upstream requirements:* [RS\\_BRF\\_01076](#page-12-5)

<span id="page-49-0"></span>**[SWS\_Fls\_00272]**

<span id="page-49-1"></span>**[SWS\_Fls\_00359]**

error [FLS\\_E\\_TIMEOUT](#page-20-13).c

*Upstream requirements:* [SRS\\_BSW\\_00164](#page-12-9)

*Upstream requirements:* [RS\\_BRF\\_01144](#page-12-11)

*Upstream requirements:* [RS\\_BRF\\_01144](#page-12-11)

*Upstream requirements:* [SRS\\_Fls\\_12144](#page-14-6)

*Upstream requirements:* [SRS\\_Fls\\_12144,](#page-14-6) [RS\\_BRF\\_01076](#page-12-5)

if the job is finished or aborted.c

dThe configuration parameter [FlsUseInterrupts](#page-69-0) shall switch between interrupt and polling controlled job processing if this is supported by the flash memory hardware.c

dThe FLS module's implementer shall locate the interrupt service routine in Fls\_Irq.c.c

dIf interrupt controlled job processing is supported and enabled with the configuration parameter FlsUseInterrupts, the interrupt service routine shall reset the interrupt flag, check for errors reported by the underlying hardware, reload the hardware finite state machine for the next round of the pending job or call the appropriate notification routine

dThe function [Fls\\_MainFunction](#page-46-6) shall process jobs without hardware interrupt sup-

dIf timeout supervision is enabled (compile switch [FlsTimeoutSupervisionEn](#page-68-1)[abled](#page-68-1) set to TRUE): the function [Fls\\_MainFunction](#page-46-6) shall provide a timeout monitoring for the currently running job, that is it shall supervise the deadline of the read /

dIf timeout supervision is enabled (compile switch [FlsTimeoutSupervisionEn](#page-68-1)[abled](#page-68-1) set to TRUE): the function [Fls\\_MainFunction](#page-46-6) shall check, whether the configured maximum erase time (see [\[ECUC\\_Fls\\_00298\]](#page-86-0) [FlsEraseTime](#page-86-1)) has been exceeded. If this is the case, the function [Fls\\_MainFunction](#page-46-6) shall raise the runtime

50 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-50-0"></span>**[SWS\_Fls\_00360]**

<span id="page-50-1"></span>**[SWS\_Fls\_00362]**

tioned above)

<span id="page-50-2"></span>**[SWS\_Fls\_00196]**

[\[SWS\\_Fls\\_00272\]](#page-49-0)).

(to the hardware) in each cycle.c

*Upstream requirements:* [SRS\\_Fls\\_12144](#page-14-6)

[TIMEOUT](#page-20-13).c

*Upstream requirements:* [RS\\_BRF\\_01076](#page-12-5)

*Upstream requirements:* [RS\\_BRF\\_01076](#page-12-5)

dIf timeout supervision is enabled (compile switch [FlsTimeoutSupervisionEn](#page-68-1)[abled](#page-68-1) set to TRUE): the function [Fls\\_MainFunction](#page-46-6) shall check, whether the expected maximum write time (see note below) has been exceeded. If this is the case, the function [Fls\\_MainFunction](#page-46-6) shall raise the runtime error [FLS\\_E\\_TIMEOUT](#page-20-13).c

Note: The expected maximum write time depends on the current mode of the Fls module (see [\[SWS\\_Fls\\_00258\]](#page-41-4)), the configured number of bytes to write in this mode (see [\[ECUC\\_Fls\\_00278\]](#page-76-0) and [\[ECUC\\_Fls\\_00277\]](#page-75-0) respectively), the size of a single flash page (see [\[ECUC\\_Fls\\_00281\]](#page-81-0)) and last the maximum time to write one flash page (see [\[ECUC\\_Fls\\_00301\]](#page-87-0)). The number of bytes to write divided by the size of one flash page yields the number of pages to write in one cycle. This multiplied with the maximum write time for one flash page gives you the expected maximum write time.

dIf timeout supervision is enabled (compile switch [FlsTimeoutSupervisionEn](#page-68-1)[abled](#page-68-1) set to TRUE): the function [Fls\\_MainFunction](#page-46-6) shall check, whether the expected maximum read / compare time (see note below) has been exceeded. If this is the case, the function [Fls\\_MainFunction](#page-46-6) shall raise the runtime error [FLS\\_E\\_-](#page-20-13)

Note: There are no published timings for read / compare (these would mostly depend on whether the flash device is internal or external e.g. connected via SPI). The solution would be similar as for write jobs above: the configured number of bytes to read (and to compare) is coupled to the expected read / compare times which should be supervised by the [Fls\\_MainFunction](#page-46-6). If this is not detailed enough there are two possibilities:

• specify expected read / compare times (difficult because of the dependency men-

• leave read / compare jobs out of the timeout supervision (change

dThe function [Fls\\_MainFunction](#page-46-6) shall at the most issue one sector erase command

Note: The requirement above shall ensure that maximum one sector is erased sequentially within one cycle of the driver's main function. If the hardware is capable of erasing

51 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

more than one sector in parallel, this shall not be restricted by this specification.

been configured then this callout shall be called.

<span id="page-51-0"></span>**8.6 Expected interfaces**

<span id="page-51-1"></span>**8.6.1 Mandatory interfaces**

be detailed further in this specification.

<span id="page-51-2"></span>**8.6.2 Optional interfaces**

<span id="page-51-3"></span>**8.6.3 Configurable interfaces**

are not fixed because they are configurable.

of the module.

ality of the module.

d

c

c

In this chapter all interfaces required from other modules are listed.

*Upstream requirements:* [SRS\\_BSW\\_00469,](#page-13-14) [SRS\\_BSW\\_00339](#page-13-12)

*API Function Header File Description*

*API Function Header File Description*

Note: This section defines all interfaces, which are required to fulfill the core function-

<span id="page-51-4"></span>**[SWS\_Fls\_00260] Definition of mandatory interfaces required by module Fls**

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

Note: If the flash device is connected via SPI, also the SPI interfaces [\[5\]](#page-9-7) are required to fulfill the modules core functionality. Which interfaces are needed exactly shall not

This section defines all interfaces, which are required to fulfill an optional functionality

<span id="page-51-5"></span>**[SWS\_Fls\_00261] Definition of optional interfaces requested by module Fls** d

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

52 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

Det\_ReportError Det.h Service to report development errors.

<span id="page-52-0"></span>**[SWS\_Fls\_00110]**

d

c

c

*Upstream requirements:* [RS\\_BRF\\_01064](#page-12-7)

*Upstream requirements:* [RS\\_BRF\\_01064](#page-12-7)

<span id="page-52-3"></span>*Service Name* Fee\_JobEndNotification

*Upstream requirements:* [RS\\_BRF\\_01064](#page-12-7)

• Read job finished & OK

• Write job finished & OK

• Erase job finished & OK

the module has completed a job with a positive result:

• Compare job finished & memory blocks are the same

*Sync/Async* Synchronous *Reentrancy* Don't care *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Fee.h

<span id="page-52-1"></span>**[SWS\_Fls\_00167]**

*Syntax* void Fee\_JobEndNotification ( void )

dThe callback notifications shall have no parameters and no return value.c

<span id="page-52-2"></span>**[SWS\_Fls\_00262] Definition of configurable interface Fee\_JobEndNotification**

*Description* This callback function is called when a job has been completed with a positive result.

dThe FLS module shall call the callback function [Fee\\_JobEndNotification](#page-52-3) when

53 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-53-0"></span>**[SWS\_Fls\_00263] Definition of configurable interface Fee\_JobErrorNotification**

*Description* This callback function is called when a job has been canceled or finished with negative result.

dThe FLS module shall call the callback function [Fee\\_JobErrorNotification](#page-53-3)

dThe FLS module shall call the callback function [Fee\\_JobErrorNotification](#page-53-3)

54 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

*Upstream requirements:* [RS\\_BRF\\_01064](#page-12-7)

<span id="page-53-3"></span>*Service Name* Fee\_JobErrorNotification

*Upstream requirements:* [RS\\_BRF\\_01064](#page-12-7)

*Upstream requirements:* [RS\\_BRF\\_01064](#page-12-7)

when the module has canceled an ongoing job:

when the module has finished a job with a negative result:

*Sync/Async* Synchronous *Reentrancy* Don't care *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Fee.h

<span id="page-53-1"></span>**[SWS\_Fls\_00347]**

• Read job failed

• Write job failed

• Erase job failed

<span id="page-53-2"></span>**[SWS\_Fls\_00348]**

• Compare job failed

• Read job aborted

• Write job aborted

• Erase job aborted

• Compare job aborted

*Syntax* void Fee\_JobErrorNotification ( void )

d

c

c

c

<span id="page-54-0"></span>**[SWS\_Fls\_00349]**

c

*Upstream requirements:* [RS\\_BRF\\_01064](#page-12-7)

dThe FLS module shall call the callback function [Fee\\_JobErrorNotification](#page-53-3)

55 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

when the module has finished a compare job and the memory blocks differ:

• Compare job finished and memory blocks differ

«module» Fls

«module» Fee

Fls\_GetJobResult

Fls\_GetJobResult(MemIf\_JobResultType)

()

<span id="page-55-0"></span>**9 Sequence diagrams**

<span id="page-55-2"></span>**9.2 Synchronous functions**

to the functions [Fls\\_GetStatus](#page-34-4) and [Fls\\_SetMode](#page-41-5).

MemIf\_GetJobResult(MemIf\_JobResultType, uint8)

MemIf\_GetJobResult

()

<span id="page-55-3"></span>**9.3 Asynchronous functions**

be loaded to / unloaded from RAM.

«module» MemIf

«module» EcuM

> Fls\_Init (Fls\_ConfigType\*) Fls\_Init ()

**Figure 9.1: Flash driver initialization sequence**

The following sequence diagram shows the function [Fls\\_GetJobResult](#page-35-6) as an example for the synchronous functions of this module. The same sequence applies also

Fee\_GetJobResult

**Figure 9.2: [Fls\\_GetJobResult](#page-35-6)**

The following sequence diagram shows the flash write function (with the configuration option [FlsAcLoadOnJobStart](#page-62-1) set) as an example for the asynchronous functions of this module. The same sequence applies to the erase, read and compare jobs, with the only difference that for the read and compare jobs no flash access code needs to

56 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

Fee\_GetJobResult(MemIf\_JobResultType)

()

<span id="page-55-1"></span>**9.1 Initialization**

«module» NvM

AUTOSAR CP R24-11

«module» Fls

«module» Fls

BSW Task (OS task or cyclic call)

Fls\_Write(Std\_ReturnType, Fls\_AddressType, const

Fls\_Write ()

uint8\*, Fls\_LengthType)

Fls\_MainFunction

Fls\_MainFunction()

Fls\_MainFunction

()

Fls\_MainFunction()

()

Fee\_JobEndNotification

Fee\_JobEndNotification()

()

**Figure 9.3: Flash write sequence, flash access code loaded on job start**

57 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

«module» Fee

Fee\_Write(Std\_ReturnType, uint16, const

MemIf\_Write loop Fls\_MainFunction

Fee\_Write ()

uint8\*)

«module» MemIf

MemIf\_Write(Std\_ReturnType, uint8, uint16, const uint8\*)

NvM\_JobEndNotification

NvM\_JobEndNotification()

()

«module» NvM

()

AUTOSAR CP R24-11

Load flash access code to RAM()

Unload flash access code from RAM()

<span id="page-57-0"></span>**9.4 Canceling a running job**

MemIf\_Cancel(uint8)

MemIf\_Cancel ()

running [Fls\\_MainFunction](#page-46-6) invocation.

preempted by another task.

«module» MemIf

NvM\_JobErrorNotification

NvM\_JobErrorNotification()

()

«module» Fee

Fee\_Cancel()

Fee\_Cancel ()

**Figure 9.4: Canceling a running flash job**

Note: The FLS module's environment shall not call the function [Fls\\_Cancel](#page-32-5) during a

• Possibility 1: The job functions of the NVRAM manager and the flash driver are

• Possibility 2: The task that calls the [Fls\\_MainFunction](#page-46-6) function can not be

58 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

This can be achieved by one of the following scheduling configurations:

synchronized (e.g. called sequentially within one task)

Fls\_Cancel ()

Fee\_JobErrorNotification

()

Fls\_Cancel()

Fee\_JobErrorNotification()

«module» NvM

AUTOSAR CP R24-11

«module» Fls

<span id="page-58-0"></span>**10 Configuration specification**

<span id="page-58-1"></span>**10.1 How to read this chapter**

SWS\_BSWGeneral [\[1\]](#page-9-3).

<span id="page-58-3"></span>**10.2.1 Fls**

d

*Status:* OBSOLETE

**Module Name** Fls

**Post-Build Variant Support** true

Fls.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-58-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-58-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration [\[7\]](#page-9-9) parameters. The detailed mean-

**Description** Configuration of the Fls (internal or external flash driver) module. Its multiplicity

59 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

multiplicity is 0.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

<span id="page-58-4"></span>describes the number of flash drivers present, so there will be one container for each flash driver in the ECUC template. When no flash driver is present then the

intend to leave Chapter [10.1](#page-58-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-83-0) specifies published information of the module Fls.

<span id="page-58-2"></span>**10.2 Containers and configuration parameters**

ings of the parameters describe Chapter [7](#page-16-0) and Chapter [8.](#page-23-0)

**[ECUC\_Fls\_00001] Definition of EcucModuleDef Fls**

**Included Containers**

c

**Container Name Multiplicity Scope / Dependency**

[FlsConfigSet](#page-71-1) 1 Container for runtime configuration parameters of the flash driver.

[FlsGeneral](#page-61-1) 1 Container for general parameters of the flash driver. These

[FlsPublishedInformation](#page-83-1) 1 Additional published parameters not covered by Common

60 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

Implementation Type: Fls\_ConfigType.

parameters are always pre-compile.

**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

PublishedInformation container.

setting, since they are published information.

Note that these parameters do not have any configuration class

EcucBooleanParamDef defaultValue = false

FlsTotalSize: EcucIntegerParamDef

FlsVersionInfoApi: EcucBooleanParamDef defaultValue = false

FlsCompareApi: EcucBooleanParamDef

FlsGetStatusApi: EcucBooleanParamDef

FlsDriverIndex: EcucIntegerParamDef symbolicNameValue = true

EcucBooleanParamDef defaultValue = false

EcucBooleanParamDef defaultValue = false

FlsMainFunctionPeriod: EcucFloatParamDef

min = 0 max = INF

max = 254 min = 0

defaultValue = false FlsWriteVerificationEnabled:

+parameter

+parameter

+parameter

+parameter

defaultValue = false FlsTimeoutSupervisionEnabled:

+parameter

+parameter

min = 0

FlsDevErrorDetect: EcucBooleanParamDef

FlsBaseAddress: EcucIntegerParamDef

EcucBooleanParamDef defaultValue = false

FlsCancelApi: EcucBooleanParamDef

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

FlsSetModeApi: EcucBooleanParamDef

FlsGetJobResultApi: EcucBooleanParamDef

FlsBlankCheckApi: EcucBooleanParamDef

FlsEraseVerificationEnabled: EcucBooleanParamDef

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

FlsEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination

+reference

**Figure 10.1: Configuration of the Fls**

61 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

+parameter

min = 0 max = 4294967295

defaultValue = false FlsUseInterrupts:

+parameter

FlsAcLoadOnJobStart: max = 4294967295

+parameter

+parameter

Fls: EcucModuleDef upperMultiplicity = \* lowerMultiplicity = 0

FlsGeneral: EcucParamConfContainerDef

FlsConfigSet: EcucParamConfContainerDef

FlsPublishedInformation: EcucParamConfContainerDef

+container

+container

+container

<span id="page-61-0"></span>**10.2.2 FlsGeneral**

*Status:* OBSOLETE

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** FlsGeneral **Parent Container** [Fls](#page-58-4)

d

**[ECUC\_Fls\_00172] Definition of EcucParamConfContainerDef FlsGeneral**

**Description** Container for general parameters of the flash driver. These parameters are always

62 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-61-1"></span>pre-compile.

**Tags:** atp.Status=obsolete

[FlsAcLoadOnJobStart](#page-62-1) 1 [\[ECUC\\_Fls\\_00284\]](#page-62-2) [FlsBaseAddress](#page-62-0) 1 [\[ECUC\\_Fls\\_00169\]](#page-62-3) [FlsBlankCheckApi](#page-63-1) 1 [\[ECUC\\_Fls\\_00319\]](#page-63-2) [FlsCancelApi](#page-63-0) 1 [\[ECUC\\_Fls\\_00285\]](#page-63-3) [FlsCompareApi](#page-64-0) 1 [\[ECUC\\_Fls\\_00286\]](#page-64-1) [FlsDevErrorDetect](#page-64-2) 1 [\[ECUC\\_Fls\\_00287\]](#page-64-3) [FlsDriverIndex](#page-65-0) 1 [\[ECUC\\_Fls\\_00288\]](#page-65-2) [FlsEraseVerificationEnabled](#page-65-1) 1 [\[ECUC\\_Fls\\_00321\]](#page-65-3) [FlsGetJobResultApi](#page-66-1) 1 [\[ECUC\\_Fls\\_00289\]](#page-66-2) [FlsGetStatusApi](#page-66-0) 1 [\[ECUC\\_Fls\\_00290\]](#page-66-3) [FlsMainFunctionPeriod](#page-67-1) 1 [\[ECUC\\_Fls\\_00306\]](#page-67-2) [FlsSetModeApi](#page-67-0) 1 [\[ECUC\\_Fls\\_00291\]](#page-67-3) [FlsTimeoutSupervisionEnabled](#page-68-1) 1 [\[ECUC\\_Fls\\_00322\]](#page-68-2) [FlsTotalSize](#page-68-0) 1 [\[ECUC\\_Fls\\_00170\]](#page-68-3) [FlsUseInterrupts](#page-69-0) 1 [\[ECUC\\_Fls\\_00292\]](#page-69-1) [FlsVersionInfoApi](#page-69-2) 1 [\[ECUC\\_Fls\\_00293\]](#page-69-3) [FlsWriteVerificationEnabled](#page-70-0) 1 [\[ECUC\\_Fls\\_00320\]](#page-70-1) [FlsEcucPartitionRef](#page-70-2) 0..1 [\[ECUC\\_Fls\\_00323\]](#page-70-3)

**Parameter Name Multiplicity ECUC ID**

<span id="page-62-2"></span>**[ECUC\_Fls\_00284] Definition of EcucBooleanParamDef FlsAcLoadOnJobStart**

**Description** The flash driver shall load the flash access code to RAM whenever an erase or write

**Tags:** atp.Status=obsolete

access code not loaded to / unloaded from RAM at all.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-62-3"></span>**[ECUC\_Fls\_00169] Definition of EcucIntegerParamDef FlsBaseAddress**

**Tags:** atp.Status=obsolete

**Description** The flash memory start address (see also SWS\_Fls\_00208 and SWS\_Fls\_00209).

**Link time** –

**Post-build time** –

63 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

**Pre-compile time** X All Variants

<span id="page-62-1"></span>job is started and unload (overwrite) it after that job has been finished or canceled. true: Flash access code loaded on job start / unloaded on job end or error. false: Flash

<span id="page-62-0"></span>This parameter defines the lower boundary for read / write / erase and compare jobs.

*Status:* OBSOLETE

**Parameter Name** FlsAcLoadOnJobStart

**Type** EcucBooleanParamDef

**Parent Container** [FlsGeneral](#page-61-1)

**Multiplicity** 1

**Value Configuration Class**

*Status:* OBSOLETE

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FlsBaseAddress **Parent Container** [FlsGeneral](#page-61-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

d

c

d

c

<span id="page-63-2"></span>**[ECUC\_Fls\_00319] Definition of EcucBooleanParamDef FlsBlankCheckApi**

<span id="page-63-1"></span>true: API supported / function provided. false: API not supported / function not provided

<span id="page-63-0"></span>true: API supported / function provided. false: API not supported / function not provided

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

64 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

**Link time** –

**Post-build time** –

<span id="page-63-3"></span>**[ECUC\_Fls\_00285] Definition of EcucBooleanParamDef FlsCancelApi**

**Description** Compile switch to enable and disable the Fls\_Cancel function.

**Tags:** atp.Status=obsolete

**Description** Compile switch to enable/disable the Fls\_BlankCheck function.

**Tags:** atp.Status=obsolete

*Status:* OBSOLETE

**Multiplicity** 1

**Value Configuration Class**

*Status:* OBSOLETE

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FlsCancelApi **Parent Container** [FlsGeneral](#page-61-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Parameter Name** FlsBlankCheckApi **Parent Container** [FlsGeneral](#page-61-1)

**Type** EcucBooleanParamDef

d

c

d

c

<span id="page-64-1"></span>**[ECUC\_Fls\_00286] Definition of EcucBooleanParamDef FlsCompareApi**

**Description** Compile switch to enable and disable the Fls\_Compare function.

**Tags:** atp.Status=obsolete

<span id="page-64-0"></span>true: API supported / function provided. false: API not supported / function not provided

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-64-3"></span>**[ECUC\_Fls\_00287] Definition of EcucBooleanParamDef FlsDevErrorDetect**

<span id="page-64-2"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

65 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**Tags:** atp.Status=obsolete

*Status:* OBSOLETE

**Parameter Name** FlsCompareApi **Parent Container** [FlsGeneral](#page-61-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FlsDevErrorDetect **Parent Container** [FlsGeneral](#page-61-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

*Status:* OBSOLETE

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

d

c

d

c

<span id="page-65-2"></span>**[ECUC\_Fls\_00288] Definition of EcucIntegerParamDef FlsDriverIndex**

<span id="page-65-0"></span>**Tags:** atp.Status=obsolete

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-65-3"></span>**[ECUC\_Fls\_00321] Definition of EcucBooleanParamDef FlsEraseVerificationEn-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

66 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-65-1"></span>true: memory region is checked to be erased. false: memory region is not checked to

**Pre-compile time** X All Variants

*Status:* OBSOLETE

**Parameter Name** FlsDriverIndex **Parent Container** [FlsGeneral](#page-61-1)

**Multiplicity** 1

**Value Configuration Class**

*Status:* OBSOLETE

**Range** 0 .. 254 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [FlsGeneral](#page-61-1)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FlsEraseVerificationEnabled

**Type** EcucBooleanParamDef

**Description** Compile switch to enable erase verification.

be erased.

**Tags:** atp.Status=obsolete

**Description** Index of the driver, used by FEE.

d

c

d

c

**abled**

<span id="page-66-2"></span>**[ECUC\_Fls\_00289] Definition of EcucBooleanParamDef FlsGetJobResultApi**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

67 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-66-1"></span>true: API supported / function provided. false: API not supported / function not provided

<span id="page-66-0"></span>true: API supported / function provided. false: API not supported / function not provided

**Description** Compile switch to enable and disable the Fls\_GetJobResult function.

**Link time** –

**Post-build time** –

<span id="page-66-3"></span>**[ECUC\_Fls\_00290] Definition of EcucBooleanParamDef FlsGetStatusApi**

**Description** Compile switch to enable and disable the Fls\_GetStatus function.

**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

*Status:* OBSOLETE

**Parameter Name** FlsGetJobResultApi

**Type** EcucBooleanParamDef

**Parent Container** [FlsGeneral](#page-61-1)

**Scope / Dependency** scope: local

**Parameter Name** FlsGetStatusApi **Parent Container** [FlsGeneral](#page-61-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

*Status:* OBSOLETE

d

c

d

c

<span id="page-67-2"></span>**[ECUC\_Fls\_00306] Definition of EcucFloatParamDef FlsMainFunctionPeriod**

<span id="page-67-1"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

68 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

dependency: Only relevant if deadline monitoring for internal functionality has to be

<span id="page-67-0"></span>true: API supported / function provided. false: API not supported / function not provided

**Link time** –

**Post-build time** –

<span id="page-67-3"></span>**[ECUC\_Fls\_00291] Definition of EcucBooleanParamDef FlsSetModeApi**

**Description** Compile switch to enable and disable the Fls\_SetMode function.

**Tags:** atp.Status=obsolete

done in software (e.g. erase / write timings)

**Description** Cycle time of calls of the flash driver's main function (in seconds). **Tags:** atp.Status=obsolete

*Status:* OBSOLETE

**Parameter Name** FlsMainFunctionPeriod

**Type** EcucFloatParamDef

**Parent Container** [FlsGeneral](#page-61-1)

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FlsSetModeApi **Parent Container** [FlsGeneral](#page-61-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity** 1

**Value Configuration Class**

*Status:* OBSOLETE

d

c

d

c

<span id="page-68-2"></span>**[ECUC\_Fls\_00322] Definition of EcucBooleanParamDef FlsTimeoutSupervision**

supervision for read/erase/write/compare jobs disabled.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Description** The total amount of flash memory in bytes (see also SWS\_Fls\_00208 and SWS\_

for read / write / erase and compare jobs.

**Link time** –

**Post-build time** –

69 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

**Pre-compile time** X All Variants

**Tags:** atp.Status=obsolete

<span id="page-68-3"></span>**[ECUC\_Fls\_00170] Definition of EcucIntegerParamDef FlsTotalSize**

<span id="page-68-0"></span>Fls\_00209).

<span id="page-68-1"></span>true: timeout supervision for read/erase/write/compare jobs enabled. false: timeout

This parameter in conjunction with FLS\_BASE\_ADDRESS defines the upper boundary

**Enabled**

d

c

d

c

*Status:* OBSOLETE

**Parameter Name** FlsTimeoutSupervisionEnabled

**Type** EcucBooleanParamDef

**Description** Compile switch to enable timeout supervision.

**Tags:** atp.Status=obsolete

**Parent Container** [FlsGeneral](#page-61-1)

**Multiplicity** 1

**Value Configuration Class**

*Status:* OBSOLETE

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FlsTotalSize **Parent Container** [FlsGeneral](#page-61-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

<span id="page-69-1"></span>**[ECUC\_Fls\_00292] Definition of EcucBooleanParamDef FlsUseInterrupts**

**Description** Job processing triggered by hardware interrupt. true: Job processing triggered by

**Link time** –

**Post-build time** –

<span id="page-69-3"></span>**[ECUC\_Fls\_00293] Definition of EcucBooleanParamDef FlsVersionInfoApi**

**Description** Pre-processor switch to enable / disable the API to read out the modules version

**Link time** –

**Post-build time** –

70 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

true: Version info API enabled. false: Version info API disabled.

**Pre-compile time** X All Variants

<span id="page-69-2"></span>information.

**Tags:** atp.Status=obsolete

**Pre-compile time** X All Variants

dependency: Only available if supported by underlying flash hardware

flash operations.

**Tags:** atp.Status=obsolete

<span id="page-69-0"></span>interrupt (hardware controlled). false: Job processing not triggered by interrupt (software controlled) or the underlying hardware does not support interrupt mode for

*Status:* OBSOLETE

**Parameter Name** FlsUseInterrupts **Parent Container** [FlsGeneral](#page-61-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

*Status:* OBSOLETE

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FlsVersionInfoApi **Parent Container** [FlsGeneral](#page-61-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

d

c

d

c

<span id="page-70-1"></span>**[ECUC\_Fls\_00320] Definition of EcucBooleanParamDef FlsWriteVerificationEn-**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-70-3"></span>**[ECUC\_Fls\_00323] Definition of EcucReferenceDef FlsEcucPartitionRef**

<span id="page-70-2"></span>this partition.

**Tags:** atp.Status=obsolete

**Description** Maps the Flash driver to zero or one ECUC partition to make the driver API available in

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

71 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-70-0"></span>true: written data is compared directly after write. false: written date is not compared

**abled**

d

c

d

c

*Status:* OBSOLETE

**Parameter Name** FlsWriteVerificationEnabled

**Type** EcucBooleanParamDef

**Description** Compile switch to enable write verification.

directly after write.

**Tags:** atp.Status=obsolete

**Parent Container** [FlsGeneral](#page-61-1)

**Multiplicity** 1

**Value Configuration Class**

*Status:* OBSOLETE

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FlsEcucPartitionRef **Parent Container** [FlsGeneral](#page-61-1)

**Type** Reference to EcucPartition

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-71-0"></span>**10.2.3 FlsConfigSet**

*Status:* OBSOLETE

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

**Container Name** FlsConfigSet

**Parent Container** [Fls](#page-58-4)

d

**[ECUC\_Fls\_00174] Definition of EcucParamConfContainerDef FlsConfigSet**

**Description** Container for runtime configuration parameters of the flash driver.

**Tags:** atp.Status=obsolete

[FlsAcErase](#page-72-0) 1 [\[ECUC\\_Fls\\_00270\]](#page-72-1) [FlsAcWrite](#page-72-2) 1 [\[ECUC\\_Fls\\_00305\]](#page-72-3) [FlsDefaultMode](#page-73-1) 1 [\[ECUC\\_Fls\\_00318\]](#page-73-2) [FlsJobEndNotification](#page-73-3) 0..1 [\[ECUC\\_Fls\\_00307\]](#page-73-0) [FlsJobErrorNotification](#page-74-0) 0..1 [\[ECUC\\_Fls\\_00274\]](#page-74-1) [FlsMaxReadFastMode](#page-74-2) 1 [\[ECUC\\_Fls\\_00275\]](#page-74-3) [FlsMaxReadNormalMode](#page-75-1) 1 [\[ECUC\\_Fls\\_00276\]](#page-75-2) [FlsMaxWriteFastMode](#page-75-3) 1 [\[ECUC\\_Fls\\_00277\]](#page-75-0) [FlsMaxWriteNormalMode](#page-76-1) 1 [\[ECUC\\_Fls\\_00278\]](#page-76-0) [FlsProtection](#page-76-2) 1 [\[ECUC\\_Fls\\_00279\]](#page-76-3)

[FlsExternalDriver](#page-79-1) 0..1 This container is present for external Flash drivers only. Internal

72 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

Flash drivers do not use the parameter listed in this container,

hence its multiplicity is 0 for internal drivers.

**Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[FlsSectorList](#page-80-1) 1 List of flashable sectors and pages.

<span id="page-71-1"></span>Implementation Type: Fls\_ConfigType.

<span id="page-72-1"></span>**[ECUC\_Fls\_00270] Definition of EcucIntegerParamDef FlsAcErase**

<span id="page-72-0"></span>**Tags:** atp.Status=obsolete

<span id="page-72-3"></span>**[ECUC\_Fls\_00305] Definition of EcucIntegerParamDef FlsAcWrite**

<span id="page-72-2"></span>**Tags:** atp.Status=obsolete

**Description** Address offset in RAM to which the erase flash access code shall be loaded. Used as function pointer to access the erase flash access code.

**Link time** –

**Description** Address offset in RAM to which the write flash access code shall be loaded. Used as function pointer to access the write flash access code.

**Link time** –

73 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

*Status:* OBSOLETE

**Parameter Name** FlsAcErase **Parent Container** [FlsConfigSet](#page-71-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FlsAcWrite **Parent Container** [FlsConfigSet](#page-71-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

*Status:* OBSOLETE

d

c

d

c

<span id="page-73-2"></span>**[ECUC\_Fls\_00318] Definition of EcucEnumerationParamDef FlsDefaultMode**

**Description** This parameter is the default FLS device mode after initialization. Implementation Type:

MEMIF\_MODE\_FAST The driver is working in fast mode (fast read

MEMIF\_MODE\_SLOW The driver is working in slow mode.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

access / SPI burst access). **Tags:** atp.Status=obsolete

<span id="page-73-4"></span>**Tags:** atp.Status=obsolete

<span id="page-73-1"></span>MemIf\_ModeType.

**Tags:** atp.Status=obsolete

**Link time** –

<span id="page-73-0"></span>**[ECUC\_Fls\_00307] Definition of EcucFunctionNameDef FlsJobEndNotification**

**Description** Mapped to the job end notification routine provided by some upper layer module,

**Link time** –

**Link time** –

5

74 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-73-3"></span>typically the Fee module. **Tags:** atp.Status=obsolete

*Status:* OBSOLETE

**Parameter Name** FlsDefaultMode **Parent Container** [FlsConfigSet](#page-71-1)

**Type** EcucEnumerationParamDef

**Default value** [MEMIF\\_MODE\\_SLOW](#page-73-4)

**Parameter Name** FlsJobEndNotification

**Type** EcucFunctionNameDef

**Parent Container** [FlsConfigSet](#page-71-1)

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

*Status:* OBSOLETE

d

**Range**

c

d

4

<span id="page-74-1"></span>**[ECUC\_Fls\_00274] Definition of EcucFunctionNameDef FlsJobErrorNotification**

**Description** Mapped to the job error notification routine provided by some upper layer module,

**Link time** –

**Link time** –

<span id="page-74-3"></span>**[ECUC\_Fls\_00275] Definition of EcucIntegerParamDef FlsMaxReadFastMode**

**Description** The maximum number of bytes to read or compare in one cycle of the flash driver's job

5

75 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-74-2"></span>processing function in fast mode. **Tags:** atp.Status=obsolete

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE **Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

<span id="page-74-0"></span>typically the Fee module. **Tags:** atp.Status=obsolete

**Scope / Dependency** scope: local

**Parameter Name** FlsJobErrorNotification

**Type** EcucFunctionNameDef

**Parent Container** [FlsConfigSet](#page-71-1)

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Parameter Name** FlsMaxReadFastMode

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parent Container** [FlsConfigSet](#page-71-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

*Status:* OBSOLETE

*Status:* OBSOLETE

c

d

c

d

4

the minimum transfer size on SPI is four bytes.

<span id="page-75-2"></span>**[ECUC\_Fls\_00276] Definition of EcucIntegerParamDef FlsMaxReadNormalMode**

**Description** The maximum number of bytes to read or compare in one cycle of the flash driver's job

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: The minimum number might depend on the underlying flash device or communication driver, e.g. if the access to an external flash device is done via SPI and

<span id="page-75-1"></span>processing function in normal mode.

**Link time** –

the minimum transfer size on SPI is four bytes.

<span id="page-75-0"></span>**[ECUC\_Fls\_00277] Definition of EcucIntegerParamDef FlsMaxWriteFastMode**

**Description** The maximum number of bytes to write in one cycle of the flash driver's job processing

5

76 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-75-3"></span>function in fast mode. **Tags:** atp.Status=obsolete

**Tags:** atp.Status=obsolete

**Scope / Dependency** scope: local

**Parameter Name** FlsMaxReadNormalMode

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parent Container** [FlsConfigSet](#page-71-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FlsMaxWriteFastMode

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parent Container** [FlsConfigSet](#page-71-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

*Status:* OBSOLETE

*Status:* OBSOLETE

c

d

c

d

**Post-build time** X VARIANT-POST-BUILD

dependency: The minimum number might depend on the underlying flash device or communication driver, e.g. if the access to an external flash device is done via SPI and

4

**Link time** –

depends on the underlying flash device.

<span id="page-76-0"></span>**[ECUC\_Fls\_00278] Definition of EcucIntegerParamDef FlsMaxWriteNormalMode**

**Description** The maximum number of bytes to write in one cycle of the flash driver's job processing

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: This value has to correspond to the settings in FLS\_PAGE\_LIST. The minimum number is defined by the size of one flash page and therefore depends on the

<span id="page-76-1"></span>function in normal mode. **Tags:** atp.Status=obsolete

underlying flash device.

<span id="page-76-3"></span>**[ECUC\_Fls\_00279] Definition of EcucIntegerParamDef FlsProtection**

**Description** Erase/write protection settings. Only relevant if supported by hardware. **Tags:** atp.Status=obsolete

<span id="page-76-2"></span>5

77 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

**Value Configuration Class**

*Status:* OBSOLETE

c

d

c

d

**Scope / Dependency** scope: local

**Parameter Name** FlsMaxWriteNormalMode

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parent Container** [FlsConfigSet](#page-71-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FlsProtection **Parent Container** [FlsConfigSet](#page-71-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Value Configuration Class**

*Status:* OBSOLETE

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: FLS182: This value has to correspond to the settings in FLS\_PAGE\_ LIST. The minimum number is defined by the size of one flash page and therefore

4

dependency: Only relevant if supported by hardware.

dThe table above specifies the parameters that shall be located in an external data

dThe organization and location of the data structure [Fls\\_ConfigType](#page-23-6) shall be up to

dHardware or implementation specific parameters can be added to [Fls\\_ConfigType](#page-23-6)

78 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

**Link time** –

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

structure of type [Fls\\_ConfigType](#page-23-6).c

*Upstream requirements:* [SRS\\_BSW\\_00438](#page-13-15)

*Upstream requirements:* [SRS\\_BSW\\_00438](#page-13-15)

*Upstream requirements:* [SRS\\_BSW\\_00438,](#page-13-15) [SRS\\_BSW\\_00388](#page-13-16)

**Value Configuration Class**

<span id="page-77-0"></span>**[SWS\_Fls\_00352]**

<span id="page-77-1"></span>**[SWS\_Fls\_00353]**

the implementer.c

<span id="page-77-2"></span>**[SWS\_Fls\_00355]**

if necessary.c

c

FlsJobErrorNotification: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucIntegerParamDef

min = 0 max = 4294967295

FlsSector: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

FlsSpiReference: EcucReferenceDef lowerMultiplicity = 1 upperMultiplicity = \*

requiresSymbolicNameValue = true

SpiSequence: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+destination

FlsMaxWriteFastMode: EcucIntegerParamDef

FlsMaxReadFastMode: EcucIntegerParamDef

> MEMIF\_MODE\_SLOW: EcucEnumerationLiteralDef

> MEMIF\_MODE\_FAST: EcucEnumerationLiteralDef

min = 0 max = 4294967295

min = 0 max = 4294967295

+literal

+literal

FlsConfigSet: EcucParamConfContainerDef

FlsProtection: EcucIntegerParamDef

FlsMaxWriteNormalMode: EcucIntegerParamDef

FlsMaxReadNormalMode: EcucIntegerParamDef

FlsSectorList: EcucParamConfContainerDef

FlsExternalDriver: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.2: Runtime Configuration Parameters**

**[ECUC\_Fls\_00316] Definition of EcucParamConfContainerDef FlsExternalDriver**

79 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

FlsJobEndNotification: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

max = 4294967295 FlsAcWrite:

+parameter

+parameter

+parameter

+parameter

+subContainer

+reference

FlsAcErase: EcucIntegerParamDef

FlsDefaultMode: EcucEnumerationParamDef defaultValue = MEMIF\_MODE\_SLOW

min = 0

min = 0 max = 4294967295

min = 0 max = 4294967295

min = 0 max = 4294967295

+parameter

+parameter

+parameter

+parameter

+subContainer

<span id="page-78-0"></span>**10.2.4 FlsExternalDriver**

*Status:* OBSOLETE

d

+subContainer

+parameter

+parameter

**Container Name** FlsExternalDriver **Parent Container** [FlsConfigSet](#page-71-1)

**Parameter Name** FlsSpiReference **Parent Container** [FlsExternalDriver](#page-79-1)

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-79-0"></span>**10.2.5 FlsSectorList**

*Status:* OBSOLETE

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

*Status:* OBSOLETE

c

d

c

d

**Description** This container is present for external Flash drivers only. Internal Flash drivers do not

**Tags:** atp.Status=obsolete

[FlsSpiReference](#page-79-2) 1..\* [\[ECUC\\_Fls\\_00317\]](#page-79-3)

<span id="page-79-3"></span>**[ECUC\_Fls\_00317] Definition of EcucReferenceDef FlsSpiReference**

**Description** Reference to SPI sequence (required for external Flash drivers). **Tags:** atp.Status=obsolete

<span id="page-79-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**[ECUC\_Fls\_00201] Definition of EcucParamConfContainerDef FlsSectorList**

80 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

**Type** Symbolic name reference to SpiSequence

**Parameter Name Multiplicity ECUC ID**

<span id="page-79-1"></span>use the parameter listed in this container, hence its multiplicity is 0 for internal drivers.

**Container Name** FlsSectorList **Parent Container** [FlsConfigSet](#page-71-1)

**Configuration Parameters**

**No Included Parameters**

**Included Containers**

<span id="page-80-0"></span>**10.2.6 FlsSector**

*Status:* OBSOLETE

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Container Name** FlsSector **Parent Container** [FlsSectorList](#page-80-1)

c

d

c

**Description** List of flashable sectors and pages.

**Container Name Multiplicity Scope / Dependency**

**Description** Configuration description of a flashable sector

<span id="page-80-2"></span>**Tags:** atp.Status=obsolete

[FlsNumberOfSectors](#page-81-1) 1 [\[ECUC\\_Fls\\_00280\]](#page-81-2) [FlsPageSize](#page-81-3) 1 [\[ECUC\\_Fls\\_00281\]](#page-81-0) [FlsSectorSize](#page-82-0) 1 [\[ECUC\\_Fls\\_00282\]](#page-82-1) [FlsSectorStartaddress](#page-82-2) 1 [\[ECUC\\_Fls\\_00283\]](#page-82-3)

81 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

**Parameter Name Multiplicity ECUC ID**

<span id="page-80-1"></span>**Tags:** atp.Status=obsolete

[FlsSector](#page-80-2) 1..\* Configuration description of a flashable sector

**[ECUC\_Fls\_00202] Definition of EcucParamConfContainerDef FlsSector**

**Tags:** atp.Status=obsolete

<span id="page-81-2"></span>**[ECUC\_Fls\_00280] Definition of EcucIntegerParamDef FlsNumberOfSectors**

**Description** Number of continuous sectors with identical values for FlsSectorSize and FlsPageSize.

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-81-3"></span>Implementation Type: Fls\_LengthType.

**Link time** –

**Post-build time** –

82 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

**Pre-compile time** X All Variants

dependency: The sector size has to be an integer multiple of the page size.

**Tags:** atp.Status=obsolete

<span id="page-81-0"></span>**[ECUC\_Fls\_00281] Definition of EcucIntegerParamDef FlsPageSize**

**Tags:** atp.Status=obsolete

<span id="page-81-1"></span>The parameter FlsSectorStartAddress denotes the start address of the first sector.

*Status:* OBSOLETE

**Parameter Name** FlsNumberOfSectors

**Type** EcucIntegerParamDef

**Parent Container** [FlsSector](#page-80-2)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** FlsPageSize **Parent Container** [FlsSector](#page-80-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Description** Size of one page of this sector.

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

*Status:* OBSOLETE

d

c

d

c

<span id="page-82-1"></span>**[ECUC\_Fls\_00282] Definition of EcucIntegerParamDef FlsSectorSize**

<span id="page-82-0"></span>Implementation Type: Fls\_LengthType.

**Link time** –

**Post-build time** –

<span id="page-82-3"></span>**[ECUC\_Fls\_00283] Definition of EcucIntegerParamDef FlsSectorStartaddress**

<span id="page-82-2"></span>Implementation Type: Fls\_AddressType.

**Link time** –

**Post-build time** –

83 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

**Pre-compile time** X All Variants

**Tags:** atp.Status=obsolete

**Pre-compile time** X All Variants

dependency: The sector size has to be an integer multiple of the page size.

**Tags:** atp.Status=obsolete

*Status:* OBSOLETE

**Parameter Name** FlsSectorSize **Parent Container** [FlsSector](#page-80-2) **Description** Size of this sector.

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FlsSectorStartaddress

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** Start address of this sector.

**Parent Container** [FlsSector](#page-80-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Value Configuration Class**

*Status:* OBSOLETE

d

c

d

c

FlsSectorStartaddress: EcucIntegerParamDef

min = 0 max = 4294967295 FlsSectorSize: EcucIntegerParamDef

min = 0 max = 4294967295 FlsPageSize: EcucIntegerParamDef

min = 0 max = 4294967295 FlsNumberOfSectors: EcucIntegerParamDef

min = 0 max = 65535

Note that these parameters do not have any configuration class setting, since they are

+parameter

**Figure 10.3: Sector Parameters**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral [\[1\]](#page-9-3).

**[ECUC\_Fls\_00178] Definition of EcucParamConfContainerDef FlsPublishedInfor-**

**Description** Additional published parameters not covered by CommonPublishedInformation

+parameter

+parameter

+parameter

FlsSector: EcucParamConfContainerDef

upperMultiplicity = \* lowerMultiplicity = 1

<span id="page-83-0"></span>**10.3 Published Information**

**Container Name** FlsPublishedInformation

<span id="page-83-1"></span>container.

published information. **Tags:** atp.Status=obsolete

**Parameter Name Multiplicity ECUC ID**

[FlsAcLocationErase](#page-84-0) 1 [\[ECUC\\_Fls\\_00294\]](#page-84-1) [FlsAcLocationWrite](#page-84-2) 1 [\[ECUC\\_Fls\\_00295\]](#page-84-3) [FlsAcSizeErase](#page-85-0) 1 [\[ECUC\\_Fls\\_00296\]](#page-85-1) [FlsAcSizeWrite](#page-85-2) 1 [\[ECUC\\_Fls\\_00297\]](#page-85-3) [FlsErasedValue](#page-85-4) 1 [\[ECUC\\_Fls\\_00299\]](#page-85-5) [FlsEraseTime](#page-86-1) 1 [\[ECUC\\_Fls\\_00298\]](#page-86-0) [FlsExpectedHwId](#page-86-2) 1 [\[ECUC\\_Fls\\_00300\]](#page-86-3) [FlsSpecifiedEraseCycles](#page-87-1) 1 [\[ECUC\\_Fls\\_00198\]](#page-87-2) [FlsWriteTime](#page-87-3) 1 [\[ECUC\\_Fls\\_00301\]](#page-87-0)

84 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

**mation**

d

*Status:* OBSOLETE

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Parent Container** [Fls](#page-58-4)

<span id="page-84-1"></span>**[ECUC\_Fls\_00294] Definition of EcucIntegerParamDef FlsAcLocationErase**

**Description** Position in RAM, to which the erase flash access code has to be loaded. Only relevant

**Tags:** atp.Status=obsolete

**Value Configuration Class Published Information** X All Variants

<span id="page-84-3"></span>**[ECUC\_Fls\_00295] Definition of EcucIntegerParamDef FlsAcLocationWrite**

**Description** Position in RAM, to which the write flash access code has to be loaded. Only relevant if

therefore the RAM position can be freely configured.

85 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

**Tags:** atp.Status=obsolete

**Value Configuration Class Published Information** X All Variants

<span id="page-84-2"></span>the write flash access code is not position independent. If this information is not provided it is assumed that the write flash access code is position independent and that

that therefore the RAM position can be freely configured.

<span id="page-84-0"></span>if the erase flash access code is not position independent. If this information is not provided it is assumed that the erase flash access code is position independent and

c

d

c

d

c

*Status:* OBSOLETE

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

*Status:* OBSOLETE

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Parameter Name** FlsAcLocationWrite **Parent Container** [FlsPublishedInformation](#page-83-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parameter Name** FlsAcLocationErase **Parent Container** [FlsPublishedInformation](#page-83-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

<span id="page-85-1"></span>**[ECUC\_Fls\_00296] Definition of EcucIntegerParamDef FlsAcSizeErase**

**Description** Number of bytes in RAM needed for the erase flash access code. **Tags:** atp.Status=obsolete

**Value Configuration Class Published Information** X All Variants

<span id="page-85-3"></span>**[ECUC\_Fls\_00297] Definition of EcucIntegerParamDef FlsAcSizeWrite**

**Description** Number of bytes in RAM needed for the write flash access code. **Tags:** atp.Status=obsolete

**Value Configuration Class Published Information** X All Variants

**Description** The contents of an erased flash memory cell.

<span id="page-85-5"></span>**[ECUC\_Fls\_00299] Definition of EcucIntegerParamDef FlsErasedValue**

**Tags:** atp.Status=obsolete

<span id="page-85-4"></span>5

86 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

*Status:* OBSOLETE

<span id="page-85-0"></span>**Parameter Name** FlsAcSizeErase **Parent Container** [FlsPublishedInformation](#page-83-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

*Status:* OBSOLETE

**Scope / Dependency** scope: local

<span id="page-85-2"></span>**Parameter Name** FlsAcSizeWrite

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

*Status:* OBSOLETE

**Scope / Dependency** scope: local

**Parameter Name** FlsErasedValue **Parent Container** [FlsPublishedInformation](#page-83-1)

**Parent Container** [FlsPublishedInformation](#page-83-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

d

c

d

c

d

4

**Value Configuration Class Published Information** X All Variants

<span id="page-86-0"></span>**[ECUC\_Fls\_00298] Definition of EcucFloatParamDef FlsEraseTime**

<span id="page-86-1"></span>**Tags:** atp.Status=obsolete

**Value Configuration Class Published Information** X All Variants

<span id="page-86-3"></span>**[ECUC\_Fls\_00300] Definition of EcucStringParamDef FlsExpectedHwId**

**Tags:** atp.Status=obsolete

**Value Configuration Class Published Information** X All Variants

**Description** Unique identifier of the hardware device that is expected by this driver (the device for

87 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-86-2"></span>which this driver has been implemented). Only relevant for external flash drivers.

**Description** Maximum time to erase one complete flash sector.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

*Status:* OBSOLETE

*Status:* OBSOLETE

c

d

c

d

c

**Scope / Dependency** scope: local

**Parameter Name** FlsEraseTime

**Multiplicity** 1

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FlsExpectedHwId **Parent Container** [FlsPublishedInformation](#page-83-1)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Parent Container** [FlsPublishedInformation](#page-83-1)

**Type** EcucFloatParamDef

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

<span id="page-87-2"></span>**[ECUC\_Fls\_00198] Definition of EcucIntegerParamDef FlsSpecifiedEraseCycles**

**Description** Number of erase cycles specified for the flash device (usually given in the device data

-40◦C .. +125◦C can be guaranteed shall be given.

If the number of specified erase cycles depends on the operating environment (temperature, voltage, ...) during reprogramming of the flash device, the minimum number for which a data retention of at least 15 years over the temperature range from

Note: If there are different numbers of specified erase cycles for different flash sectors of the device this parameter has to be extended to a parameter list (similar to the sector

*Status:* OBSOLETE

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

*Status:* OBSOLETE

**Scope / Dependency** scope: local

**Parameter Name** FlsWriteTime

**Multiplicity** 1

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FlsPublishedInformation](#page-83-1)

**Type** EcucFloatParamDef

**Parameter Name** FlsSpecifiedEraseCycles **Parent Container** [FlsPublishedInformation](#page-83-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

<span id="page-87-1"></span>sheet).

list above).

**Tags:** atp.Status=obsolete

**Value Configuration Class Published Information** X All Variants

<span id="page-87-0"></span>**[ECUC\_Fls\_00301] Definition of EcucFloatParamDef FlsWriteTime**

<span id="page-87-3"></span>**Tags:** atp.Status=obsolete

**Value Configuration Class Published Information** X All Variants

88 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

**Description** Maximum time to program one complete flash page.

d

c

d

c

EcucFloatParamDef

EcucIntegerParamDef

FlsAcLocationErase: EcucIntegerParamDef

FlsExpectedHwId: EcucStringParamDef

min = 0 max = INF

min = 0

min = 0

FlsPublishedInformation: EcucParamConfContainerDef

FlsErasedValue: EcucIntegerParamDef

FlsWriteTime: EcucFloatParamDef

EcucIntegerParamDef

EcucIntegerParamDef

FlsSpecifiedEraseCycles: EcucIntegerParamDef

**Figure 10.4: Additional Published Parameters**

89 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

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

min = 0 max = 4294967295

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0 max = 4294967295

min = 0 max = 4294967295

<span id="page-89-1"></span>**A Not applicable requirements**

dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00344, SRS\_BSW\_00170, SRS\_BSW\_00398, SRS\_BSW\_-

00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_- 00428, SRS\_BSW\_00429, SRS\_BSW\_00433, SRS\_BSW\_00336, [SRS\\_BSW\\_00339,](#page-13-12) SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_- 00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00342, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_BSW\_- 00300, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00314, SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00302, SRS\_BSW\_- 00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00304, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_- 00309, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00330, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_- 00010, SRS\_BSW\_00333, SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_SPAL\_12267, SRS\_SPAL\_12163, SRS\_SPAL\_12462, SRS\_- SPAL\_12463, SRS\_SPAL\_12069, SRS\_SPAL\_12063, SRS\_SPAL\_-

12064, SRS\_SPAL\_12067, SRS\_SPAL\_12078, SRS\_Fls\_12149

90 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-89-0"></span>**[SWS\_Fls\_NA\_00366]**

<span id="page-90-0"></span>**B Change history of AUTOSAR traceable items**

**TOSAR Release R23-11**

none

<span id="page-90-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-90-3"></span>**B.1.2 Changed Specification Items in R23-11**

[\[SWS\\_Fls\\_00250\]](#page-27-2) Definition of API function Fls\_Erase [\[SWS\\_Fls\\_00251\]](#page-29-1) Definition of API function Fls\_Write [\[SWS\\_Fls\\_00253\]](#page-34-3) Definition of API function Fls\_GetStatus [\[SWS\\_Fls\\_00254\]](#page-35-4) Definition of API function Fls\_GetJobResult

[\[SWS\\_Fls\\_00256\]](#page-36-2) Definition of API function Fls\_Read [\[SWS\\_Fls\\_00257\]](#page-38-5) Definition of API function Fls\_Compare

[\[SWS\\_Fls\\_00368\]](#page-23-5) Definition of datatype Fls\_ConfigType [\[SWS\\_Fls\\_00369\]](#page-24-2) Definition of datatype Fls\_AddressType [\[SWS\\_Fls\\_00370\]](#page-24-3) Definition of datatype Fls\_LengthType [\[SWS\\_Fls\\_00371\]](#page-43-1) Definition of API function Fls\_BlankCheck

<span id="page-90-4"></span>**B.1.3 Deleted Specification Items in R23-11**

[\[SWS\\_Fls\\_00248\]](#page-23-4) Definition of imported datatypes of module Fls

[\[SWS\\_Fls\\_00260\]](#page-51-4) Definition of mandatory interfaces in module Fls [\[SWS\\_Fls\\_00261\]](#page-51-5) Definition of optional interfaces in module Fls

**Number Heading**

[\[SWS\\_Fls\\_NA\\_-](#page-89-0)

[00366\]](#page-89-0)

none

<span id="page-90-1"></span>**B.1 Traceable item history of this document according to AU-**

**Table B.1: Changed Specification Items in R23-11**

91 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-91-0"></span>**B.2 Traceable item history of this document according to AU-**

**Table B.2: Changed Specification Items in R24-11**

**Table B.3: Deleted Specification Items in R24-11**

92 of 92 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

**TOSAR Release R24-11**

none

<span id="page-91-1"></span>**B.2.1 Added Specification Items in R24-11**

<span id="page-91-2"></span>**B.2.2 Changed Specification Items in R24-11**

[\[SWS\\_Fls\\_91001\]](#page-20-20) Definiton of runtime errors in module Fls

[SWS\_Fls\_91002] Definiton of transient faults in module Fls

<span id="page-91-3"></span>**B.2.3 Deleted Specification Items in R24-11**

**Number Heading**

**Number Heading**

[\[SWS\\_Fls\\_00315\]](#page-21-4) [\[SWS\\_Fls\\_00316\]](#page-21-5) [\[SWS\\_Fls\\_00317\]](#page-21-6) [\[SWS\\_Fls\\_00318\]](#page-22-2) [\[SWS\\_Fls\\_00319\]](#page-22-3)