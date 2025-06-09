**Document Title** Specification of Flash Driver

**Document Change History**

• Editorial changes

• Removed uptrace from [\[SWS\\_Fls\\_NA\\_00366\]](#page-66-0) to SRS\_BSW\_00371 and SRS\_BSW\_00361

• Proper implementation of TPS\_STDT\_00042

• Removed SWS\_Fls\_00109

• FlsCallCycle renamed to

• Editorial changes

removed

published

5

1 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

• Added support for

MCALMulticoreDistribution

• Migrated FLS\_E\_BUSY to runtime error

FlsMainFunctionPeriod and moved it from FlsConfigSte to FlsGeneral

• Draft status of ECUC\_Fls\_00323

• Changed Document Status from Final to

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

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

2 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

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

3 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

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

4 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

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

[8 API specification](#page-21-0) 22

6 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

[8.1 Imported types](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2 Type definitions](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.1 Fls\\_ConfigType](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.2 Fls\\_AddressType](#page-21-4) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.3 Fls\\_LengthType](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3 Function definitions](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 8.3.1 [Fls\\_Init](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 8.3.2 [Fls\\_Erase](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 8.3.3 [Fls\\_Write](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 8.3.4 [Fls\\_Cancel](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28 8.3.5 [Fls\\_GetStatus](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . 29 8.3.6 [Fls\\_GetJobResult](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . 30 8.3.7 [Fls\\_Read](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 8.3.8 [Fls\\_Compare](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 8.3.9 [Fls\\_SetMode](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 34

[7.1 General design rules](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.2 External flash driver](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.3 Loading, executing and removing the flash access code](#page-17-1) . . . . . . . . . 18 [7.4 Error Classification](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.4.1 Development Errors](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.4.2 Runtime Errors](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.4.3 Transient Faults](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.4.4 Production Errors](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.4.5 Extended Production Errors](#page-20-1) . . . . . . . . . . . . . . . . . . . . 21

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 System clock](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [5.2 Communication or I/O drivers](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

8.3.10 [Fls\\_GetVersionInfo](#page-34-0) . . . . . . . . . . . . . . . . . . . . . 35 8.3.11 [Fls\\_BlankCheck](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . 35

[8.4 Callback notifications](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.5 Scheduled functions](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 8.5.1 [Fls\\_MainFunction](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . 37

[8.6 Expected interfaces](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.6.1 Mandatory interfaces](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . 41 [8.6.2 Optional interfaces](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.6.3 Configurable interfaces](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . 41

[9 Sequence diagrams](#page-43-0) 44

[10 Configuration specification](#page-46-0) 47

[A Not applicable requirements](#page-66-1) 67

[B Change history of AUTOSAR traceable items](#page-67-0) 68

7 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

[lease R23-11](#page-67-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 68 [B.1.1 Added Specification Items in R23-11](#page-67-2) . . . . . . . . . . . . . . . 68 [B.1.2 Changed Specification Items in R23-11](#page-67-3) . . . . . . . . . . . . . 68 [B.1.3 Deleted Specification Items in R23-11](#page-67-4) . . . . . . . . . . . . . . 68

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-67-1)

[10.1 How to read this chapter](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [10.2 Containers and configuration parameters](#page-46-2) . . . . . . . . . . . . . . . . . . 47 [10.2.1 Fls](#page-46-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [10.2.2 FlsGeneral](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [10.2.3 FlsConfigSet](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [10.2.4 FlsExternalDriver](#page-59-0) . . . . . . . . . . . . . . . . . . . . . . . . . 60 [10.2.5 FlsSectorList](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [10.2.6 FlsSector](#page-60-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [10.3 Published Information](#page-61-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62

[9.1 Initialization](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [9.2 Synchronous functions](#page-43-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [9.3 Asynchronous functions](#page-43-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [9.4 Canceling a running job](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 46

<span id="page-7-0"></span>**1 Introduction and functional overview**

TOSAR Basic Software module [\[1\]](#page-9-3) Flash Driver.

the underlying hardware.

scope of AUTOSAR.

located in the ECU Abstraction Layer.

*[\(SRS\\_Fls\\_12147,](#page-14-0) [SRS\\_Fls\\_12148\)](#page-14-1)*

This specification describes the functionality, API and the configuration for the AU-

This specification is applicable to drivers for both internal and external flash memory.

The flash driver provides services for reading, writing and erasing flash memory and a configuration interface for setting / resetting the write / erase protection if supported by

In application mode of the ECU, the flash driver is only to be used by the Flash EEP-ROM emulation module for writing data. It is not intended to write program code to flash memory in application mode. This shall be done in boot mode which is out of

A driver for an internal flash memory accesses the microcontroller hardware directly and is located in the Microcontroller Abstraction Layer. An external flash memory is usually connected via the microcontroller's data / address busses (memory mapped access), the flash driver then uses the handlers / drivers for those busses to access the external flash memory device. The driver for an external flash memory device is

<span id="page-7-1"></span>**[SWS\_Fls\_00088]** dThe functional requirements [\[2\]](#page-9-4) and the functional scope are the same for both internal and external drivers. Hence the API is semantically identical.c

8 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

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

9 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-9-0"></span>**3 Related documentation**

<span id="page-9-3"></span>[1] List of Basic Software Modules

<span id="page-9-4"></span>[2] Requirements on Flash Driver

<span id="page-9-5"></span>[3] Glossary

AUTOSAR\_CP\_TR\_BSWModuleList

<span id="page-9-6"></span>[4] General Specification of Basic Software Modules

<span id="page-9-7"></span>[5] Requirements on Memory Hardware Abstraction Layer AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

AUTOSAR provides a General Specification on Basic Software modules [\[4,](#page-9-6) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

AUTOSAR\_CP\_SRS\_FlashDriver

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_SPIHandlerDriver

AUTOSAR\_CP\_TPS\_ECUConfiguration

AUTOSAR\_FO\_TR\_Glossary

<span id="page-9-8"></span>[6] Specification of SPI Handler/Driver

<span id="page-9-10"></span>[8] Specification of ECU Configuration

General], which is also valid for Flash Driver.

<span id="page-9-9"></span>[7] Layered Software Architecture

<span id="page-9-2"></span>**3.2 Related specification**

quired specification for Flash Driver.

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-10-0"></span>**4 Constraints and assumptions**

checksums, redundant storage, etc.).

<span id="page-10-2"></span>**4.2 Applicability to car domains**

• The flash driver only erases or programs complete flash sectors respectively flash pages, i.e. it does not offer any kind of re-write strategy since it does not use any

• The flash driver does not provide mechanisms for providing data integrity (e.g.

11 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-10-1"></span>**4.1 Limitations**

No restrictions.

internal buffers.

<span id="page-11-0"></span>**5 Dependencies to other modules**

<span id="page-11-2"></span>**5.2 Communication or I/O drivers**

If the hardware of the internal flash memory depends on the system clock, changes to the system clock (e.g. PLL on PLL off) may also affect the clock settings of the flash

If the flash memory is located in an external device, the access to this device shall be

12 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

enacted via the corresponding communication respectively I/O driver.

<span id="page-11-1"></span>**5.1 System clock**

memory hardware [\[5\]](#page-9-7).

[\[SWS\\_Fls\\_00110\]](#page-40-3) [\[SWS\\_Fls\\_00147\]](#page-28-1) [\[SWS\\_Fls\\_00167\]](#page-41-0) [\[SWS\\_Fls\\_00262\]](#page-40-4) [\[SWS\\_Fls\\_00263\]](#page-41-1) [\[SWS\\_Fls\\_00273\]](#page-32-0) [\[SWS\\_Fls\\_00347\]](#page-41-2) [\[SWS\\_Fls\\_00348\]](#page-41-3)

[\[SWS\\_Fls\\_00272\]](#page-38-0) [\[SWS\\_Fls\\_00359\]](#page-39-1) [\[SWS\\_Fls\\_00360\]](#page-39-2) [\[SWS\\_Fls\\_00361\]](#page-19-2) [\[SWS\\_Fls\\_00362\]](#page-39-3) [\[SWS\\_Fls\\_00371\]](#page-34-2)

[\[SWS\\_Fls\\_00233\]](#page-38-1) [\[SWS\\_Fls\\_00234\]](#page-38-2)

[\[SWS\\_Fls\\_00205\]](#page-16-2) [\[SWS\\_Fls\\_00206\]](#page-16-3)

[\[SWS\\_Fls\\_00014\]](#page-23-0) [\[SWS\\_Fls\\_00086\]](#page-23-1) [\[SWS\\_Fls\\_00191\]](#page-23-2) [\[SWS\\_Fls\\_00249\]](#page-22-3)

[\[SWS\\_Fls\\_00193\]](#page-36-3) [\[SWS\\_Fls\\_00232\]](#page-38-3)

[\[SWS\\_Fls\\_00205\]](#page-16-2) [\[SWS\\_Fls\\_00206\]](#page-16-3)

[\[SWS\\_Fls\\_00183\]](#page-28-2) [\[SWS\\_Fls\\_00184\]](#page-28-3) [\[SWS\\_Fls\\_00185\]](#page-29-2) [\[SWS\\_Fls\\_00186\]](#page-33-1)

[\[SWS\\_Fls\\_00015\]](#page-23-3) [\[SWS\\_Fls\\_00020\]](#page-24-1) [\[SWS\\_Fls\\_00021\]](#page-25-1) [\[SWS\\_Fls\\_00026\]](#page-26-0) [\[SWS\\_Fls\\_00027\]](#page-26-1) [\[SWS\\_Fls\\_00097\]](#page-30-0) [\[SWS\\_Fls\\_00098\]](#page-30-1) [\[SWS\\_Fls\\_00157\]](#page-27-1) [\[SWS\\_Fls\\_00158\]](#page-31-1) [\[SWS\\_Fls\\_00205\]](#page-16-2) [\[SWS\\_Fls\\_00206\]](#page-16-3) [\[SWS\\_Fls\\_00363\]](#page-34-3)

[\[SWS\\_Fls\\_00313\]](#page-19-4) [\[SWS\\_Fls\\_00314\]](#page-19-5) [\[SWS\\_Fls\\_00315\]](#page-20-2) [\[SWS\\_Fls\\_00316\]](#page-20-3) [\[SWS\\_Fls\\_00317\]](#page-20-4) [\[SWS\\_Fls\\_00318\]](#page-20-5)

[\[SWS\\_Fls\\_00187\]](#page-33-2)

[\[SWS\\_Fls\\_00193\]](#page-36-3)

[\[SWS\\_Fls\\_00319\]](#page-20-6)

[\[SWS\\_Fls\\_00349\]](#page-42-0)

[\[SWS\\_Fls\\_00373\]](#page-35-0)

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

<span id="page-12-4"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_Fls\\_00310\]](#page-18-2) [\[SWS\\_Fls\\_00312\]](#page-19-3)

5

13 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

able to initialize variables and hardware in a separate initialization

The following tables reference the requirements specified in <CITA-TIONS\_OF\_CONTRIBUTED\_DOCUMENTS> and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means

[\[SWS\\_Fls\\_00310\]](#page-18-2) [\[SWS\\_Fls\\_00312\]](#page-19-3) [\[SWS\\_Fls\\_00313\]](#page-19-4) [\[SWS\\_Fls\\_00314\]](#page-19-5) [\[SWS\\_Fls\\_00315\]](#page-20-2) [\[SWS\\_Fls\\_00316\]](#page-20-3) [\[SWS\\_Fls\\_00317\]](#page-20-4) [\[SWS\\_Fls\\_00318\]](#page-20-5)

[\[SWS\\_Fls\\_00313\]](#page-19-4) [\[SWS\\_Fls\\_00314\]](#page-19-5) [\[SWS\\_Fls\\_00315\]](#page-20-2) [\[SWS\\_Fls\\_00316\]](#page-20-3) [\[SWS\\_Fls\\_00317\]](#page-20-4) [\[SWS\\_Fls\\_00318\]](#page-20-5)

[\[SWS\\_Fls\\_00104\]](#page-37-0) [\[SWS\\_Fls\\_00105\]](#page-37-1) [\[SWS\\_Fls\\_00106\]](#page-37-2) [\[SWS\\_Fls\\_00154\]](#page-37-3)

[\[SWS\\_Fls\\_00105\]](#page-37-1) [\[SWS\\_Fls\\_00106\]](#page-37-2) [\[SWS\\_Fls\\_00154\]](#page-37-3) [\[SWS\\_Fls\\_00310\]](#page-18-2) [\[SWS\\_Fls\\_00312\]](#page-19-3) [\[SWS\\_Fls\\_00313\]](#page-19-4) [\[SWS\\_Fls\\_00314\]](#page-19-5) [\[SWS\\_Fls\\_00315\]](#page-20-2) [\[SWS\\_Fls\\_00316\]](#page-20-3) [\[SWS\\_Fls\\_00317\]](#page-20-4) [\[SWS\\_Fls\\_00318\]](#page-20-5) [\[SWS\\_Fls\\_00319\]](#page-20-6)

[\[SWS\\_Fls\\_00369\]](#page-21-7) [\[SWS\\_Fls\\_00370\]](#page-22-4)

[\[SWS\\_Fls\\_00065\]](#page-25-2) [\[SWS\\_Fls\\_00066\]](#page-26-2) [\[SWS\\_Fls\\_00099\]](#page-31-2) [\[SWS\\_Fls\\_00240\]](#page-31-3) [\[SWS\\_Fls\\_00268\]](#page-23-4) [\[SWS\\_Fls\\_00356\]](#page-28-4) [\[SWS\\_Fls\\_00358\]](#page-29-3) [\[SWS\\_Fls\\_00382\]](#page-35-1)

[\[SWS\\_Fls\\_00352\]](#page-57-0) [\[SWS\\_Fls\\_00353\]](#page-58-0)

[\[SWS\\_Fls\\_00104\]](#page-37-0) [\[SWS\\_Fls\\_00105\]](#page-37-1) [\[SWS\\_Fls\\_00106\]](#page-37-2) [\[SWS\\_Fls\\_00154\]](#page-37-3)

[\[SWS\\_Fls\\_00048\]](#page-23-5) [\[SWS\\_Fls\\_00208\]](#page-16-5) [\[SWS\\_Fls\\_00209\]](#page-16-6) [\[SWS\\_Fls\\_00216\]](#page-22-5)

[\[SWS\\_Fls\\_00319\]](#page-20-6)

[\[SWS\\_Fls\\_00319\]](#page-20-6)

[\[SWS\\_Fls\\_00260\]](#page-40-5)

[\[SWS\\_Fls\\_00352\]](#page-57-0)

[\[SWS\\_Fls\\_00014\]](#page-23-0)

[\[SWS\\_Fls\\_00014\]](#page-23-0)

[\[SWS\\_Fls\\_00383\]](#page-35-2)

[\[SWS\\_Fls\\_00259\]](#page-34-4)

[\[SWS\\_Fls\\_00269\]](#page-36-4)

[\[SWS\\_Fls\\_00355\]](#page-58-1)

[\[SWS\\_Fls\\_00260\]](#page-40-5)

[\[SWS\\_Fls\\_00389\]](#page-16-4)

[\[SWS\\_Fls\\_00144\]](#page-17-2)

[\[SWS\\_Fls\\_00217\]](#page-22-6)

5

14 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

4

**Requirement Description Satisfied by**

strictly separate error and status

configuration parameters that are defined for the same object

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

function to read out the version information of a dedicated module

production errors and extended

the configured flash type matches with the hardware flash ID

processing functions for read/receive and write/transmit data path

post-build configuration

<span id="page-13-4"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Fls\\_00310\]](#page-18-2) [\[SWS\\_Fls\\_00312\]](#page-19-3)

<span id="page-13-3"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Fls\\_00004\]](#page-18-3) [\[SWS\\_Fls\\_00104\]](#page-37-0)

<span id="page-13-6"></span>**[SRS\_BSW\_00392]** Parameters shall have a type [\[SWS\\_Fls\\_00248\]](#page-21-5) [\[SWS\\_Fls\\_00368\]](#page-21-6)

<span id="page-13-5"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

information

<span id="page-13-12"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-13-16"></span>**[SRS\_BSW\_00388]** Containers shall be used to group

<span id="page-13-7"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-13-8"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-13-9"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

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

[\[SWS\\_Fls\\_00001\]](#page-16-7) [\[SWS\\_Fls\\_00035\]](#page-29-4) [\[SWS\\_Fls\\_00097\]](#page-30-0) [\[SWS\\_Fls\\_00098\]](#page-30-1) [\[SWS\\_Fls\\_00236\]](#page-30-2) [\[SWS\\_Fls\\_00238\]](#page-30-3) [\[SWS\\_Fls\\_00239\]](#page-30-4) [\[SWS\\_Fls\\_00254\]](#page-29-5) [\[SWS\\_Fls\\_00256\]](#page-29-6) [\[SWS\\_Fls\\_00337\]](#page-30-5) [\[SWS\\_Fls\\_00338\]](#page-30-6) [\[SWS\\_Fls\\_00339\]](#page-30-7)

[\[SWS\\_Fls\\_00001\]](#page-16-7) [\[SWS\\_Fls\\_00026\]](#page-26-0) [\[SWS\\_Fls\\_00027\]](#page-26-1) [\[SWS\\_Fls\\_00035\]](#page-29-4) [\[SWS\\_Fls\\_00146\]](#page-27-2) [\[SWS\\_Fls\\_00223\]](#page-26-3) [\[SWS\\_Fls\\_00225\]](#page-26-4) [\[SWS\\_Fls\\_00226\]](#page-26-5) [\[SWS\\_Fls\\_00251\]](#page-25-3) [\[SWS\\_Fls\\_00254\]](#page-29-5) [\[SWS\\_Fls\\_00331\]](#page-26-6) [\[SWS\\_Fls\\_00332\]](#page-26-7) [\[SWS\\_Fls\\_00333\]](#page-26-8) [\[SWS\\_Fls\\_00334\]](#page-26-9)

[\[SWS\\_Fls\\_00001\]](#page-16-7) [\[SWS\\_Fls\\_00020\]](#page-24-1) [\[SWS\\_Fls\\_00021\]](#page-25-1) [\[SWS\\_Fls\\_00035\]](#page-29-4) [\[SWS\\_Fls\\_00145\]](#page-25-4) [\[SWS\\_Fls\\_00218\]](#page-24-2) [\[SWS\\_Fls\\_00220\]](#page-24-3) [\[SWS\\_Fls\\_00221\]](#page-24-4) [\[SWS\\_Fls\\_00250\]](#page-24-5) [\[SWS\\_Fls\\_00254\]](#page-29-5) [\[SWS\\_Fls\\_00327\]](#page-24-6) [\[SWS\\_Fls\\_00328\]](#page-24-7) [\[SWS\\_Fls\\_00329\]](#page-24-8) [\[SWS\\_Fls\\_00330\]](#page-24-9)

[\[SWS\\_Fls\\_00033\]](#page-28-5) [\[SWS\\_Fls\\_00035\]](#page-29-4) [\[SWS\\_Fls\\_00183\]](#page-28-2) [\[SWS\\_Fls\\_00229\]](#page-27-3) [\[SWS\\_Fls\\_00230\]](#page-27-4) [\[SWS\\_Fls\\_00252\]](#page-27-5) [\[SWS\\_Fls\\_00254\]](#page-29-5) [\[SWS\\_Fls\\_00335\]](#page-27-6)

[\[SWS\\_Fls\\_00034\]](#page-28-6) [\[SWS\\_Fls\\_00184\]](#page-28-3)

[\[SWS\\_Fls\\_00056\]](#page-38-4) [\[SWS\\_Fls\\_00200\]](#page-37-5)

[\[SWS\\_Fls\\_00002\]](#page-16-8) [\[SWS\\_Fls\\_00003\]](#page-16-9) [\[SWS\\_Fls\\_00023\]](#page-25-5) [\[SWS\\_Fls\\_00030\]](#page-26-10) [\[SWS\\_Fls\\_00033\]](#page-28-5) [\[SWS\\_Fls\\_00036\]](#page-29-7) [\[SWS\\_Fls\\_00100\]](#page-31-4) [\[SWS\\_Fls\\_00323\]](#page-23-6)

[\[SWS\\_Fls\\_00037\]](#page-36-5) [\[SWS\\_Fls\\_00038\]](#page-37-6) [\[SWS\\_Fls\\_00039\]](#page-37-7) [\[SWS\\_Fls\\_00196\]](#page-39-4) [\[SWS\\_Fls\\_00220\]](#page-24-3) [\[SWS\\_Fls\\_00225\]](#page-26-4) [\[SWS\\_Fls\\_00235\]](#page-38-5) [\[SWS\\_Fls\\_00238\]](#page-30-3) [\[SWS\\_Fls\\_00243\]](#page-32-1) [\[SWS\\_Fls\\_00255\]](#page-36-6) [\[SWS\\_Fls\\_00272\]](#page-38-0) [\[SWS\\_Fls\\_00345\]](#page-38-6) [\[SWS\\_Fls\\_00346\]](#page-38-7) [\[SWS\\_Fls\\_00374\]](#page-35-3) [\[SWS\\_Fls\\_00375\]](#page-35-4) [\[SWS\\_Fls\\_00376\]](#page-35-5) [\[SWS\\_Fls\\_00377\]](#page-35-6) [\[SWS\\_Fls\\_00378\]](#page-35-7)

[\[SWS\\_Fls\\_00340\]](#page-30-8)

[\[SWS\\_Fls\\_00385\]](#page-37-4)

[\[SWS\\_Fls\\_00336\]](#page-27-7)

[\[SWS\\_Fls\\_00253\]](#page-28-7)

[\[SWS\\_Fls\\_00324\]](#page-23-7)

[\[SWS\\_Fls\\_00379\]](#page-35-8)

[\[SWS\\_Fls\\_00040\]](#page-37-8)

[\[SWS\\_Fls\\_00088\]](#page-7-1)

[\[SWS\\_Fls\\_00088\]](#page-7-1)

[\[SWS\\_Fls\\_00055\]](#page-38-8)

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

15 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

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

[\[SWS\\_Fls\\_00020\]](#page-24-1) [\[SWS\\_Fls\\_00021\]](#page-25-1) [\[SWS\\_Fls\\_00026\]](#page-26-0) [\[SWS\\_Fls\\_00027\]](#page-26-1) [\[SWS\\_Fls\\_00097\]](#page-30-0) [\[SWS\\_Fls\\_00098\]](#page-30-1) [\[SWS\\_Fls\\_00380\]](#page-35-9) [\[SWS\\_Fls\\_00381\]](#page-35-10)

[\[SWS\\_Fls\\_00137\]](#page-17-3) [\[SWS\\_Fls\\_00140\]](#page-17-4) [\[SWS\\_Fls\\_00141\]](#page-17-5) [\[SWS\\_Fls\\_00214\]](#page-18-4)

[\[SWS\\_Fls\\_00211\]](#page-17-6) [\[SWS\\_Fls\\_00212\]](#page-17-7) [\[SWS\\_Fls\\_00213\]](#page-17-8) [\[SWS\\_Fls\\_00215\]](#page-17-9)

[\[SWS\\_Fls\\_00001\]](#page-16-7) [\[SWS\\_Fls\\_00150\]](#page-32-2) [\[SWS\\_Fls\\_00151\]](#page-32-3) [\[SWS\\_Fls\\_00152\]](#page-32-4) [\[SWS\\_Fls\\_00153\]](#page-32-5) [\[SWS\\_Fls\\_00186\]](#page-33-1) [\[SWS\\_Fls\\_00241\]](#page-32-6) [\[SWS\\_Fls\\_00243\]](#page-32-1) [\[SWS\\_Fls\\_00244\]](#page-32-7) [\[SWS\\_Fls\\_00257\]](#page-31-5) [\[SWS\\_Fls\\_00341\]](#page-32-8) [\[SWS\\_Fls\\_00342\]](#page-32-9) [\[SWS\\_Fls\\_00343\]](#page-32-10) [\[SWS\\_Fls\\_00344\]](#page-32-11)

[\[SWS\\_Fls\\_00155\]](#page-33-3) [\[SWS\\_Fls\\_00156\]](#page-33-4) [\[SWS\\_Fls\\_00187\]](#page-33-2) [\[SWS\\_Fls\\_00258\]](#page-33-5)

[\[SWS\\_Fls\\_00209\]](#page-16-6) [\[SWS\\_Fls\\_00216\]](#page-22-5)

[\[SWS\\_Fls\\_00385\]](#page-37-4)

[\[SWS\\_Fls\\_00022\]](#page-37-9)

[\[SWS\\_Fls\\_00040\]](#page-37-8)

[\[SWS\\_Fls\\_00143\]](#page-18-5)

[\[SWS\\_Fls\\_00040\]](#page-37-8)

[\[SWS\\_Fls\\_00040\]](#page-37-8)

[\[SWS\\_Fls\\_00217\]](#page-22-6)

[\[SWS\\_Fls\\_00014\]](#page-23-0)

**Table 6.1: RequirementsTracing**

16 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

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

<span id="page-16-7"></span>**[SWS\_Fls\_00001]** dThe FLS module shall offer asynchronous services for operations on flash memory (read/erase/write).c*[\(SRS\\_Fls\\_12134,](#page-14-2) [SRS\\_Fls\\_12135,](#page-14-3) [SRS\\_Fls\\_-](#page-14-4)*

<span id="page-16-8"></span>**[SWS\_Fls\_00002]** dThe FLS module shall not buffer data. The FLS module shall use application data buffers that are referenced by a pointer passed via the API.c*[\(SRS\\_-](#page-14-5)*

<span id="page-16-9"></span>**[SWS\_Fls\_00003]** dThe FLS module shall not ensure data consistency of the given

It is the responsibility of the FLS module's environment to ensure consistency of flash

<span id="page-16-2"></span>**[SWS\_Fls\_00205]** dThe FLS module shall check static configuration parameters statically (at the latest during compile time) for correctness.c*[\(SRS\\_BSW\\_00323,](#page-12-1) [SRS\\_-](#page-12-2)*

<span id="page-16-3"></span>**[SWS\_Fls\_00206]** dThe FLS module shall validate the version information in the FLS module header and source files for consistency (e.g. by comparing the version information in the module header and source files with a pre-processor macro).c*[\(SRS\\_-](#page-12-1)*

<span id="page-16-5"></span>**[SWS\_Fls\_00208]** dThe FLS module shall combine all available flash memory areas into one linear address space (denoted by the parameters [FlsBaseAddress](#page-48-1) and

<span id="page-16-6"></span>**[SWS\_Fls\_00209]** dThe FLS module shall map the address and length parameters for the read, write, erase and compare functions as "virtual" addresses to the physical addresses according to the physical structure of the flash memory areas.c*[\(SRS\\_Fls\\_-](#page-13-0)*

As long as the restrictions regarding the alignment of those addresses are met, it is allowed that a read, write or erase job crosses the boundaries of a physical flash memory

<span id="page-16-4"></span>**[SWS\_Fls\_00389]** dThe FLS module shall handle data buffer alignment internally. Instead of imposing any requirements on RAM buffers' alignments (as they are uint8\*), it

**[SWS\_Fls\_00390]** dIf more than one instance of the flash driver is used in an ECU, the individual instances have to be given a unique instance ID. This instance ID shall be configured as the parameter [FlsDriverIndex](#page-50-0). If only one instance of the flash driver is used in an ECU, this instance shall have the parameter [FlsDriverIndex](#page-50-0)

17 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

shall handle passed pointers as being just byte-aligned.c*[\(SRS\\_BSW\\_00483\)](#page-13-1)*

<span id="page-16-1"></span>**7.1 General design rules**

application buffer.c*[\(SRS\\_Fls\\_12143\)](#page-14-5)*

*[BSW\\_00167,](#page-12-2) [SRS\\_BSW\\_00004\)](#page-12-3)*

[FlsTotalSize](#page-52-0)).c*[\(SRS\\_Fls\\_12132\)](#page-13-0)*

*[12132,](#page-13-0) [SRS\\_MemHwAb\\_14005\)](#page-15-1)*

area.

configured as 0.c*()*

data during a flash read or write operation.

*[BSW\\_00323,](#page-12-1) [SRS\\_BSW\\_00167,](#page-12-2) [SRS\\_BSW\\_00004\)](#page-12-3)*

*[12136,](#page-14-4) [SRS\\_Fls\\_13301\)](#page-15-0)*

*[Fls\\_12143\)](#page-14-5)*

<span id="page-17-0"></span>**7.2 External flash driver**

*[12107\)](#page-13-2)*

<span id="page-17-2"></span>**[SWS\_Fls\_00144]** dDuring the initialization of the external flash driver, the FLS module shall check the hardware ID of the external flash device against the corresponding published parameter. If a hardware ID mismatch occurs, the FLS module shall report the error code [FLS\\_E\\_UNEXPECTED\\_FLASH\\_ID](#page-19-6) to the Default Error Tracer (DET), set the FLS module status to [FLS\\_E\\_UNINIT](#page-18-6) and shall not initialize itself.c*[\(SRS\\_Fls\\_-](#page-13-2)*

A complete list of required parameters is specified in the SPI Handler/Driver Software

Technical background information: Flash technology or flash memory segmentation may require that the routines that access the flash hardware (internal erase and write routines) are executed from RAM because reading the flash - for instruction fetch

<span id="page-17-3"></span>**[SWS\_Fls\_00137]** dThe FLS module's implementer shall place the code of the flash

<span id="page-17-9"></span>**[SWS\_Fls\_00215]** dThe FLS module's flash access routines shall only disable interrupts and wait for the completion of the erase / write command if necessary (that is if it has to be ensured that no other code is executed in the meantime).c*[\(SRS\\_Fls\\_12194\)](#page-15-3)*

<span id="page-17-6"></span>**[SWS\_Fls\_00211]** dThe FLS module's implementer shall keep the execution time for

<span id="page-17-4"></span>**[SWS\_Fls\_00140]** dThe FLS module's erase routine shall load the flash access code for erasing the flash memory to the location in RAM pointed to by the erase function pointer contained in the flash drivers configuration set if the FLS module is configured

<span id="page-17-5"></span>**[SWS\_Fls\_00141]** dThe FLS module's write routine shall load the flash access code for writing the flash memory to the location in RAM pointed to by the write function pointer contained in the flash drivers configuration set if the FLS module is configured

<span id="page-17-7"></span>**[SWS\_Fls\_00212]** dThe FLS module's main processing routine shall execute the flash

<span id="page-17-8"></span>**[SWS\_Fls\_00213]** dThe FLS module's main processing routine shall access the flash access code routines by means of the respective function pointer contained in the FLS module's configuration set (post-compile parameters) regardless whether the flash access code routines have been loaded to RAM or whether they can be executed

18 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

Specification [\[6\]](#page-9-8) (Chapter "Configuration Specification", marked as "SPI User").

<span id="page-17-1"></span>**7.3 Loading, executing and removing the flash access code**

needed for code execution - is not allowed while programming the flash.

access routines into a separate C-module Fls\_ac.c.c*[\(SRS\\_Fls\\_12193\)](#page-15-2)*

the flash access code as short as possible.c*[\(SRS\\_Fls\\_12194\)](#page-15-3)*

to load the flash access code to RAM on job start.c*[\(SRS\\_Fls\\_12193\)](#page-15-2)*

to load the flash access code to RAM on job start.c*[\(SRS\\_Fls\\_12193\)](#page-15-2)*

access code routines.c*[\(SRS\\_Fls\\_12194\)](#page-15-3)*

directly from (flash) ROM.c*[\(SRS\\_Fls\\_12194\)](#page-15-3)*

<span id="page-18-5"></span>**[SWS\_Fls\_00143]** dAfter an erase or write job has been finished or canceled, the FLS module's main processing routine shall unload (i.e. overwrite) the flash access code (internal erase / write routines) from RAM if they have been loaded to RAM by the flash

<span id="page-18-4"></span>**[SWS\_Fls\_00214]** dThe FLS module shall only load the access code to the RAM if the

Section "Error Handling" of the document [\[4\]](#page-9-6) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-18-10"></span><span id="page-18-9"></span><span id="page-18-8"></span><span id="page-18-7"></span><span id="page-18-6"></span>*Type of error Related error code Error value* API service called with wrong parameter FLS\_E\_PARAM\_CONFIG 0x01 API service called with wrong parameter FLS\_E\_PARAM\_ADDRESS 0x02 API service called with wrong parameter FLS\_E\_PARAM\_LENGTH 0x03 API service called with wrong parameter FLS\_E\_PARAM\_DATA 0x04 API service called without module initialization FLS\_E\_UNINIT 0x05 API service called with NULL pointer FLS\_E\_PARAM\_POINTER 0x0a – FLS\_E\_ALREADY\_INITIALIZED 0x0b

<span id="page-18-2"></span>**[SWS\_Fls\_00310]** dThe following development error codes shall be reported when an API service is called with a wrong parameter: [FLS\\_E\\_PARAM\\_CONFIG](#page-18-7), [FLS\\_-](#page-18-8) [E\\_PARAM\\_ADDRESS](#page-18-8), [FLS\\_E\\_PARAM\\_LENGTH](#page-18-9), [FLS\\_E\\_PARAM\\_DATA](#page-18-10).c*[\(SRS\\_BSW\\_-](#page-13-4)*

19 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

access code cannot be executed out of flash ROM.c*[\(SRS\\_Fls\\_12193\)](#page-15-2)*

<span id="page-18-3"></span>**[SWS\_Fls\_00004] Definiton of development errors in module Fls** d

*[00337,](#page-13-4) [SRS\\_BSW\\_00385,](#page-13-3) [SRS\\_BSW\\_00327,](#page-12-4) [SRS\\_BSW\\_00331\)](#page-13-5)*

driver.c*[\(SRS\\_Fls\\_13300\)](#page-15-4)*

<span id="page-18-0"></span>**7.4 Error Classification**

the respective subsections below.

<span id="page-18-1"></span>**7.4.1 Development Errors**

<span id="page-18-12"></span><span id="page-18-11"></span>c*[\(SRS\\_BSW\\_00385\)](#page-13-3)*

BSW modules.

<span id="page-19-0"></span>**7.4.2 Runtime Errors**

*[SRS\\_BSW\\_00331\)](#page-13-5)*

*[BSW\\_00331\)](#page-13-5)*

Fls\_00144)

c*()*

<span id="page-19-1"></span>**7.4.3 Transient Faults**

Expected hardware ID not matched (see SWS\_

c*()*

**[SWS\_Fls\_91001] Definiton of runtime errors in module Fls** d

*[00385,](#page-13-3) [SRS\\_BSW\\_00327,](#page-12-4) [SRS\\_BSW\\_00331\)](#page-13-5)*

job (in hardware) failed.c*[\(RS\\_BRF\\_01076\)](#page-12-5)*

**[SWS\_Fls\_91002] Definiton of transient faults in module Fls** d

<span id="page-19-10"></span><span id="page-19-9"></span><span id="page-19-8"></span><span id="page-19-7"></span>*Type of error Related error code Error value* API service called while driver still busy FLS\_E\_BUSY 0x06 Erase verification (blank check) failed FLS\_E\_VERIFY\_ERASE\_FAILED 0x07 Write verification (compare) failed FLS\_E\_VERIFY\_WRITE\_FAILED 0x08 Timeout exceeded FLS\_E\_TIMEOUT 0x09

<span id="page-19-3"></span>**[SWS\_Fls\_00312]** dThe runtime error code [FLS\\_E\\_BUSY](#page-19-7) shall be reported when an API service is called while the module is still busy.c*[\(SRS\\_BSW\\_00337,](#page-13-4) [SRS\\_BSW\\_-](#page-13-3)*

<span id="page-19-4"></span>**[SWS\_Fls\_00313]** dThe runtime error code [FLS\\_E\\_VERIFY\\_ERASE\\_FAILED](#page-19-8) shall be reported when the erase verification function is enabled (by the compile switch [FlsEraseVerificationEnabled](#page-50-1)) and the erase verification function (blankcheck) failed.c*[\(SRS\\_BSW\\_00337,](#page-13-4) [SRS\\_BSW\\_00385,](#page-13-3) [SRS\\_BSW\\_00327,](#page-12-4)*

<span id="page-19-5"></span>**[SWS\_Fls\_00314]** dThe runtime error code [FLS\\_E\\_VERIFY\\_WRITE\\_FAILED](#page-19-9) shall be reported when the write verification function is enabled (by the compile switch [FlsWriteVerificationEnabled](#page-53-0)) and the write verification function (compare) failed.c*[\(SRS\\_BSW\\_00337,](#page-13-4) [SRS\\_BSW\\_00385,](#page-13-3) [SRS\\_BSW\\_00327,](#page-12-4) [SRS\\_-](#page-13-5)*

<span id="page-19-2"></span>**[SWS\_Fls\_00361]** dThe runtime error code [FLS\\_E\\_TIMEOUT](#page-19-10) shall be reported when the timeout supervision function is enabled (by the compile switch [FlsTimeoutSu](#page-51-0)[pervisionEnabled](#page-51-0)) and the timeout supervision of a read, write, erase or compare

*Type of error Related error code Error value* Flash erase failed (HW) FLS\_E\_ERASE\_FAILED 0x01 Flash write failed (HW) FLS\_E\_WRITE\_FAILED 0x02 Flash read failed (HW) FLS\_E\_READ\_FAILED 0x03 Flash compare failed (HW) FLS\_E\_COMPARE\_FAILED 0x04

20 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-19-14"></span><span id="page-19-13"></span><span id="page-19-12"></span><span id="page-19-11"></span><span id="page-19-6"></span>FLS\_E\_UNEXPECTED\_FLASH\_ID 0x05

<span id="page-20-2"></span>**[SWS\_Fls\_00315]** dThe transient fault code [FLS\\_E\\_ERASE\\_FAILED](#page-19-11) shall be reported when the flash erase function failed (in hardware).c*[\(SRS\\_BSW\\_00337,](#page-13-4) [SRS\\_BSW\\_-](#page-13-3)*

<span id="page-20-3"></span>**[SWS\_Fls\_00316]** dThe transient fault code [FLS\\_E\\_WRITE\\_FAILED](#page-19-12) shall be reported when the flash write function failed (in hardware).c*[\(SRS\\_BSW\\_00337,](#page-13-4) [SRS\\_BSW\\_-](#page-13-3)*

<span id="page-20-4"></span>**[SWS\_Fls\_00317]** dThe transient fault code [FLS\\_E\\_READ\\_FAILED](#page-19-13) shall be reported when the flash read function failed (in hardware).c*[\(SRS\\_BSW\\_00337,](#page-13-4) [SRS\\_BSW\\_-](#page-13-3)*

<span id="page-20-5"></span>**[SWS\_Fls\_00318]** dThe transient fault code [FLS\\_E\\_COMPARE\\_FAILED](#page-19-14) shall be reported when the flash compare function failed (in hardware).c*[\(SRS\\_BSW\\_00337,](#page-13-4)*

<span id="page-20-6"></span>**[SWS\_Fls\_00319]** dThe transient fault code [FLS\\_E\\_UNEXPECTED\\_FLASH\\_ID](#page-19-6) shall be reported when the expected flash ID is not matched (see [\[SWS\\_Fls\\_00144\]](#page-17-2)).c

21 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

*[\(SRS\\_BSW\\_00337,](#page-13-4) [SRS\\_BSW\\_00385,](#page-13-3) [SRS\\_BSW\\_00327,](#page-12-4) [SRS\\_BSW\\_00331\)](#page-13-5)*

*[00385,](#page-13-3) [SRS\\_BSW\\_00327,](#page-12-4) [SRS\\_BSW\\_00331\)](#page-13-5)*

*[00385,](#page-13-3) [SRS\\_BSW\\_00327,](#page-12-4) [SRS\\_BSW\\_00331\)](#page-13-5)*

*[00385,](#page-13-3) [SRS\\_BSW\\_00327,](#page-12-4) [SRS\\_BSW\\_00331\)](#page-13-5)*

<span id="page-20-0"></span>**7.4.4 Production Errors**

There are no production errors.

<span id="page-20-1"></span>**7.4.5 Extended Production Errors**

There are no extended production errors.

*[SRS\\_BSW\\_00385,](#page-13-3) [SRS\\_BSW\\_00327,](#page-12-4) [SRS\\_BSW\\_00331\)](#page-13-5)*

<span id="page-21-0"></span>**8 API specification**

In this chapter all types included from the following files are listed.

*Module Header File Imported Type* MemIf MemIf.h MemIf\_JobResultType

Std Std\_Types.h Std\_ReturnType

<span id="page-21-6"></span>**[SWS\_Fls\_00368] Definition of datatype Fls\_ConfigType** d

<span id="page-21-9"></span>Hardware dependend structure *Type* –

the driver and flash memory hardware.

<span id="page-21-7"></span>**[SWS\_Fls\_00369] Definition of datatype Fls\_AddressType** d

<span id="page-21-5"></span>**[SWS\_Fls\_00248] Definition of imported datatypes of module Fls** d

MemIf.h MemIf\_StatusType

Std\_Types.h Std\_VersionInfoType

*Comment* Structure to hold the flash driver configuration set. The contents of the

*Description* A pointer to such a structure is provided to the flash driver initialization routine for configuration of

*Range* 8 / 16 / 32 bits – Size depends on target platform

<span id="page-21-8"></span>5

22 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

initialisation data structure are specific to the flash memory hardware.

and flash device.

<span id="page-21-1"></span>**8.1 Imported types**

c*[\(SRS\\_BSW\\_00392\)](#page-13-6)*

<span id="page-21-2"></span>**8.2 Type definitions**

*Name* Fls\_ConfigType *Kind* Structure

<span id="page-21-3"></span>**8.2.1 Fls\_ConfigType**

*Available via* Fls.h

<span id="page-21-4"></span>**8.2.2 Fls\_AddressType**

*Kind* Type *Derived from* uint

*Name* Fls\_AddressType

c*[\(SRS\\_BSW\\_00392\)](#page-13-6)*

*Elements*

AddressType because of arithmetic operations. Size depends on target platform and

flash device.

4 *Description* Used as address offset from the configured flash base address to access a certain flash memory

<span id="page-22-5"></span>**[SWS\_Fls\_00216]** dThe type [Fls\\_AddressType](#page-21-8) shall have 0 as lower limit for each

<span id="page-22-6"></span>**[SWS\_Fls\_00217]** dThe FLS module shall add a device specific base address to the address type [Fls\\_AddressType](#page-21-8) if necessary.c*[\(SRS\\_Fls\\_12132,](#page-13-0) [SRS\\_MemHwAb\\_-](#page-15-1)*

*Range* Same as Fls\_AddressType – Shall be the same type as Fls\_

area.

flash device.c*[\(SRS\\_Fls\\_12132,](#page-13-0) [SRS\\_MemHwAb\\_14005\)](#page-15-1)*

<span id="page-22-4"></span>**[SWS\_Fls\_00370] Definition of datatype Fls\_LengthType** d

*Description* Specifies the number of bytes to read/write/erase/compare.

<span id="page-22-3"></span>**[SWS\_Fls\_00249] Definition of API function Fls\_Init** d

<span id="page-22-7"></span>[const Fls\\_ConfigType\\*](#page-21-9) ConfigPtr

5

23 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

*Parameters (in)* ConfigPtr Pointer to flash driver configuration set.

*Available via* Fls.h

<span id="page-22-0"></span>**8.2.3 Fls\_LengthType**

*Kind* Type *Derived from* uint

*Available via* Fls.h

<span id="page-22-1"></span>**8.3 Function definitions**

*Service Name* Fls\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Fls\_Init (

)

c*[\(SRS\\_BSW\\_00392\)](#page-13-6)*

<span id="page-22-2"></span>**8.3.1 [Fls\\_Init](#page-22-7)**

<span id="page-22-8"></span>*Name* Fls\_LengthType

c*[\(SRS\\_BSW\\_00392\)](#page-13-6)*

*[14005\)](#page-15-1)*

4

<span id="page-23-0"></span>**[SWS\_Fls\_00014]** dThe function [Fls\\_Init](#page-22-7) shall initialize the FLS module (software) and all flash memory relevant registers (hardware) with parameters provided in the given configuration set.c*[\(SRS\\_BSW\\_00404,](#page-13-7) [SRS\\_BSW\\_00405,](#page-13-8) [SRS\\_BSW\\_00101,](#page-12-6)*

<span id="page-23-2"></span>**[SWS\_Fls\_00191]** dThe function [Fls\\_Init](#page-22-7) shall store the pointer to the given configuration set in a variable in order to allow the FLS module access to the configuration

<span id="page-23-1"></span>**[SWS\_Fls\_00086]** dThe function [Fls\\_Init](#page-22-7) shall initialize all FLS module global variables and those controller registers that are needed for controlling the flash device and that do not influence or depend on other (hardware) modules. Registers that can influence or depend on other modules shall be initialized by a common system module.c

<span id="page-23-3"></span>**[SWS\_Fls\_00015]** dIf development error detection for the module Fls is enabled: the function [Fls\\_Init](#page-22-7) shall check the (hardware specific) contents of the given configuration set for being within the allowed range. If this is not the case, it shall raise the

<span id="page-23-6"></span>**[SWS\_Fls\_00323]** dThe function [Fls\\_Init](#page-22-7) shall set the FLS module state to MEMIF\_

<span id="page-23-7"></span>**[SWS\_Fls\_00324]** dThe function [Fls\\_Init](#page-22-7) shall set the flash job result to MEMIF\_

<span id="page-23-4"></span>**[SWS\_Fls\_00268]** dIf runtime error detection for the module Fls is enabled: the function [Fls\\_Init](#page-22-7) shall check module initialization status. If the module has already been initialized, the function [Fls\\_Init](#page-22-7) shall raise the development error [FLS\\_E\\_-](#page-18-11)

<span id="page-23-5"></span>**[SWS\_Fls\_00048]** dIf supported by hardware, the function [Fls\\_Init](#page-22-7) shall set the flash memory erase/write protection as provided in the configuration set.c*[\(SRS\\_Fls\\_-](#page-13-0)*

24 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

development error [FLS\\_E\\_PARAM\\_CONFIG](#page-18-7).c*[\(SRS\\_BSW\\_00323\)](#page-12-1)*

IDLE after having finished the FLS module initialization.c*[\(SRS\\_Fls\\_12143\)](#page-14-5)*

JOB\_OK after having finished the FLS module initialization.c*[\(SRS\\_Fls\\_12143\)](#page-14-5)*

*Return value* None

*Available via* Fls.h

c*[\(SRS\\_BSW\\_00101\)](#page-12-6)*

*[SRS\\_SPAL\\_12057\)](#page-15-5)*

*[\(SRS\\_BSW\\_00101\)](#page-12-6)*

*[12132\)](#page-13-0)*

*Description* Initializes the Flash Driver.

set contents during runtime.c*[\(SRS\\_BSW\\_00101\)](#page-12-6)*

[ALREADY\\_INITIALIZED](#page-18-11).c*[\(SRS\\_BSW\\_00406\)](#page-13-9)*

<span id="page-24-0"></span>**8.3.2 [Fls\\_Erase](#page-24-10)**

*Service Name* Fls\_Erase

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fls.h

c*[\(SRS\\_Fls\\_12136\)](#page-14-4)*

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Description* Erases flash sector(s).

plete flash sectors.c*[\(SRS\\_Fls\\_12136\)](#page-14-4)*

with E\_OK.c*[\(SRS\\_Fls\\_12136\)](#page-14-4)*

*[12144\)](#page-14-6)*

<span id="page-24-5"></span>**[SWS\_Fls\_00250] Definition of API function Fls\_Erase** d

<span id="page-24-10"></span>[Fls\\_AddressType](#page-21-8) TargetAddress,

*Return value* Std\_ReturnType E\_OK: erase command has been accepted

module internal variables and initiate an erase job.c*[\(SRS\\_Fls\\_12136\)](#page-14-4)*

FLS module status to MEMIF\_BUSY.c*[\(SRS\\_Fls\\_12136\)](#page-14-4)*

job result to MEMIF\_JOB\_PENDING.c*[\(SRS\\_Fls\\_12136\)](#page-14-4)*

flash sectors can be erased.c*[\(SRS\\_Fls\\_12136\)](#page-14-4)*

<span id="page-24-11"></span>TargetAddress Target address in flash memory. This address offset will be added

Length Number of bytes to erase Min.: 1 Max.: FLS\_SIZE - Target

Address

<span id="page-24-2"></span>**[SWS\_Fls\_00218]** dThe job of the function [Fls\\_Erase](#page-24-10) shall erase one or more com-

<span id="page-24-6"></span>**[SWS\_Fls\_00327]** dThe function [Fls\\_Erase](#page-24-10) shall copy the given parameters to FLS

<span id="page-24-7"></span>**[SWS\_Fls\_00328]** dAfter initiating the erase job, the function [Fls\\_Erase](#page-24-10) shall set the

<span id="page-24-8"></span>**[SWS\_Fls\_00329]** dAfter initiating the erase job, the function [Fls\\_Erase](#page-24-10) shall set the

<span id="page-24-9"></span>**[SWS\_Fls\_00330]** dAfter initiating the erase job, the function [Fls\\_Erase](#page-24-10) shall return

<span id="page-24-3"></span>**[SWS\_Fls\_00220]** dThe FLS module shall execute the job of the function [Fls\\_Erase](#page-24-10) asynchronously within the FLS module's main function.c*[\(SRS\\_Fls\\_12136,](#page-14-4) [SRS\\_Fls\\_-](#page-14-6)*

<span id="page-24-4"></span>**[SWS\_Fls\_00221]** dThe job of the function [Fls\\_Erase](#page-24-10) shall erase a flash memory block starting from the flash memory base address + [TargetAddress](#page-24-11) of size Length.

Note: Length will be rounded up to the next full sector boundary since only complete

<span id="page-24-1"></span>**[SWS\_Fls\_00020]** dIf development error detection for the module Fls is enabled: the function [Fls\\_Erase](#page-24-10) shall check that the erase start address (flash memory base address + [TargetAddress](#page-24-11)) is aligned to a flash sector boundary and that it lies within the specified lower and upper flash address boundaries. If this check fails, the func-

25 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

to the flash memory base address. Min.: 0 Max.: FLS\_SIZE - 1

E\_NOT\_OK: erase command has not been accepted

[Fls\\_LengthType](#page-22-8) Length

*Syntax* Std\_ReturnType Fls\_Erase (

)

tion [Fls\\_Erase](#page-24-10) shall reject the erase request, raise the development error [FLS\\_E\\_-](#page-18-8) [PARAM\\_ADDRESS](#page-18-8) and return with E\_NOT\_OK.c*[\(SRS\\_BSW\\_00323,](#page-12-1) [SRS\\_Fls\\_12136,](#page-14-4)*

<span id="page-25-1"></span>**[SWS\_Fls\_00021]** dIf development error detection for the module Fls is enabled: the function [Fls\\_Erase](#page-24-10) shall check that the erase length is greater than 0 and that the erase end address (erase start address + length) is aligned to a flash sector boundary and that it lies within the specified upper flash address boundary. If this check fails, the function [Fls\\_Erase](#page-24-10) shall reject the erase request, raise the development error [FLS\\_E\\_PARAM\\_LENGTH](#page-18-9) and return with E\_NOT\_OK.c*[\(SRS\\_BSW\\_00323,](#page-12-1) [SRS\\_Fls\\_-](#page-14-4)*

<span id="page-25-2"></span>**[SWS\_Fls\_00065]** dIf development error detection for the module Fls is enabled: the function [Fls\\_Erase](#page-24-10) shall check that the FLS module has been initialized. If this check fails, the function [Fls\\_Erase](#page-24-10) shall reject the erase request, raise the development

<span id="page-25-5"></span>**[SWS\_Fls\_00023]** dIf runtime error detection for the module Fls is enabled: the function [Fls\\_Erase](#page-24-10) shall check that the FLS module is currently not busy. If this check fails, the function [Fls\\_Erase](#page-24-10) shall reject the erase request, raise the development

<span id="page-25-4"></span>**[SWS\_Fls\_00145]** dIf possible, e.g. with interrupt controlled implementations, the FLS module shall start the first round of the erase job directly within the function [Fls\\_-](#page-24-10)

<span id="page-25-8"></span>TargetAddress Target address in flash memory. This address offset will be added

Length Number of bytes to write Min.: 1 Max.: FLS\_SIZE - TargetAddress

<span id="page-25-7"></span>to the flash memory base address. Min.: 0 Max.: FLS\_SIZE - 1

E\_NOT\_OK: write command has not been accepted

error [FLS\\_E\\_UNINIT](#page-18-6) and return with E\_NOT\_OK.c*[\(SRS\\_BSW\\_00406\)](#page-13-9)*

error [FLS\\_E\\_BUSY](#page-19-7) and return with E\_NOT\_OK.c*[\(SRS\\_Fls\\_12143\)](#page-14-5)*

[Erase](#page-24-10) to reduce overall runtime.c*[\(SRS\\_Fls\\_12136\)](#page-14-4)*

*Syntax* Std\_ReturnType Fls\_Write (

)

*Description* Writes one or more complete flash pages.

<span id="page-25-3"></span>**[SWS\_Fls\_00251] Definition of API function Fls\_Write** d

<span id="page-25-6"></span>[Fls\\_AddressType](#page-21-8) TargetAddress, const uint8\* SourceAddressPtr,

SourceAddressPtr Pointer to source data buffer

26 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

*Return value* Std\_ReturnType E\_OK: write command has been accepted

[Fls\\_LengthType](#page-22-8) Length

*[SRS\\_Fls\\_12159\)](#page-15-6)*

*[12136,](#page-14-4) [SRS\\_Fls\\_12159\)](#page-15-6)*

<span id="page-25-0"></span>**8.3.3 [Fls\\_Write](#page-25-6)**

*Service Name* Fls\_Write

*Service ID [hex]* 0x02

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fls.h

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

<span id="page-26-3"></span>**[SWS\_Fls\_00223]** dThe job of the function [Fls\\_Write](#page-25-6) shall write one or more com-

<span id="page-26-6"></span>**[SWS\_Fls\_00331]** dThe function [Fls\\_Write](#page-25-6) shall copy the given parameters to Fls

<span id="page-26-7"></span>**[SWS\_Fls\_00332]** dAfter initiating the write job, the function [Fls\\_Write](#page-25-6) shall set the

<span id="page-26-8"></span>**[SWS\_Fls\_00333]** dAfter initiating the write job, the function [Fls\\_Write](#page-25-6) shall set the

<span id="page-26-9"></span>**[SWS\_Fls\_00334]** dAfter initiating the write job, the function [Fls\\_Write](#page-25-6) shall return

<span id="page-26-4"></span>**[SWS\_Fls\_00225]** dThe FLS module shall execute the write job of the function [Fls\\_Write](#page-25-6) asynchronously within the FLS module's main function.c*[\(SRS\\_Fls\\_12135,](#page-14-3)*

<span id="page-26-5"></span>**[SWS\_Fls\_00226]** dThe job of the function [Fls\\_Write](#page-25-6) shall program a flash memory block with data provided via [SourceAddressPtr](#page-25-7) starting from the flash memory base

<span id="page-26-0"></span>**[SWS\_Fls\_00026]** dIf development error detection for the module Fls is enabled: the function [Fls\\_Write](#page-25-6) shall check that the write start address (flash memory base address + [TargetAddress](#page-25-8)) is aligned to a flash page boundary and that it lies within the specified lower and upper flash address boundaries. If this check fails, the function [Fls\\_Write](#page-25-6) shall reject the write request, raise the development error [FLS\\_E\\_-](#page-18-8) [PARAM\\_ADDRESS](#page-18-8) and return with E\_NOT\_OK.c*[\(SRS\\_BSW\\_00323,](#page-12-1) [SRS\\_Fls\\_12135,](#page-14-3)*

<span id="page-26-1"></span>**[SWS\_Fls\_00027]** dIf development error detection for the module Fls is enabled: the function [Fls\\_Write](#page-25-6) shall check that the write length is greater than 0, that the write end address (write start address + length) is aligned to a flash page boundary and that it lies within the specified upper flash address boundary. If this check fails, the function [Fls\\_Write](#page-25-6) shall reject the write request, raise the development error [FLS\\_E\\_-](#page-18-9) [PARAM\\_LENGTH](#page-18-9) and return with E\_NOT\_OK.c*[\(SRS\\_BSW\\_00323,](#page-12-1) [SRS\\_Fls\\_12135,](#page-14-3)*

<span id="page-26-2"></span>**[SWS\_Fls\_00066]** dIf development error detection for the module Fls is enabled: the function [Fls\\_Write](#page-25-6) shall check that the FLS module has been initialized. If this check fails, the function [Fls\\_Write](#page-25-6) shall reject the write request, raise the development

<span id="page-26-10"></span>**[SWS\_Fls\_00030]** dIf runtime error detection for the module Fls is enabled: the function [Fls\\_Write](#page-25-6) shall check that the FLS module is currently not busy. If this check fails, the function [Fls\\_Write](#page-25-6) shall reject the write request, raise the development

27 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

error [FLS\\_E\\_UNINIT](#page-18-6) and return with E\_NOT\_OK.c*[\(SRS\\_BSW\\_00406\)](#page-13-9)*

error [FLS\\_E\\_BUSY](#page-19-7) and return with E\_NOT\_OK.c*[\(SRS\\_Fls\\_12143\)](#page-14-5)*

plete flash pages to the flash device.c*[\(SRS\\_Fls\\_12135\)](#page-14-3)*

FLS module status to MEMIF\_BUSY.c*[\(SRS\\_Fls\\_12135\)](#page-14-3)*

job result to MEMIF\_JOB\_PENDING.c*[\(SRS\\_Fls\\_12135\)](#page-14-3)*

address + [TargetAddress](#page-25-8) of size Length.c*[\(SRS\\_Fls\\_12135\)](#page-14-3)*

module internal variables and initiate a write job.c*[\(SRS\\_Fls\\_12135\)](#page-14-3)*

c*[\(SRS\\_Fls\\_12135\)](#page-14-3)*

with E\_OK.c*[\(SRS\\_Fls\\_12135\)](#page-14-3)*

*[SRS\\_Fls\\_12144\)](#page-14-6)*

*[SRS\\_Fls\\_12159\)](#page-15-6)*

*[SRS\\_Fls\\_12159\)](#page-15-6)*

<span id="page-27-1"></span>**[SWS\_Fls\_00157]** dIf development error detection for the module Fls is enabled: the function [Fls\\_Write](#page-25-6) shall check the given data buffer pointer for not being a null pointer. If the data buffer pointer is a null pointer, the function [Fls\\_Write](#page-25-6) shall reject the write request, raise the development error [FLS\\_E\\_PARAM\\_DATA](#page-18-10) and return

<span id="page-27-2"></span>**[SWS\_Fls\_00146]** dIf possible, e.g. with interrupt controlled implementations, the FLS module shall start the first round of the write job directly within the function [Fls\\_Write](#page-25-6)

<span id="page-27-3"></span>**[SWS\_Fls\_00229]** dThe function [Fls\\_Cancel](#page-27-8) shall cancel an ongoing flash read,

<span id="page-27-4"></span>**[SWS\_Fls\_00230]** dThe function [Fls\\_Cancel](#page-27-8) shall abort a running job synchronously so that directly after returning from this function a new job can be started.c*[\(SRS\\_Fls\\_-](#page-14-7)*

Note: The function [Fls\\_Cancel](#page-27-8) is synchronous in its behaviour but at the same time asynchronous w.r.t. the underlying hardware: The job of the [Fls\\_Cancel](#page-27-8) function (i.e. make the module ready for a new job request) is finished when it returns to the caller (hence it's synchronous) but on the other hand e.g. an erase job might still be ongoing

<span id="page-27-6"></span>**[SWS\_Fls\_00335]** dThe function [Fls\\_Cancel](#page-27-8) shall reset the FLS module's internal job processing variables (like address, length and data pointer).c*[\(SRS\\_Fls\\_12137\)](#page-14-7)*

<span id="page-27-7"></span>**[SWS\_Fls\_00336]** dThe function [Fls\\_Cancel](#page-27-8) shall set the FLS module state to

28 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

in the hardware device (hence it's asynchronous w.r.t. the hardware).

with E\_NOT\_OK.c*[\(SRS\\_BSW\\_00323\)](#page-12-1)*

<span id="page-27-0"></span>**8.3.4 [Fls\\_Cancel](#page-27-8)**

*Service Name* Fls\_Cancel

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x03

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Fls.h

c*[\(SRS\\_Fls\\_12137\)](#page-14-7)*

*[12137\)](#page-14-7)*

*Syntax* void Fls\_Cancel (

*Description* Cancels an ongoing job.

MEMIF\_IDLE.c*[\(SRS\\_Fls\\_12137\)](#page-14-7)*

write, erase or compare job.c*[\(SRS\\_Fls\\_12137\)](#page-14-7)*

<span id="page-27-8"></span>void )

to reduce overall runtime.c*[\(SRS\\_Fls\\_12135\)](#page-14-3)*

<span id="page-27-5"></span>**[SWS\_Fls\_00252] Definition of API function Fls\_Cancel** d

<span id="page-28-5"></span>**[SWS\_Fls\_00033]** dThe function [Fls\\_Cancel](#page-27-8) shall set the job result to MEMIF\_JOB\_ CANCELED if the job result currently has the value MEMIF\_JOB\_PENDING. Otherwise the function [Fls\\_Cancel](#page-27-8) shall leave the job result unchanged.c*[\(SRS\\_Fls\\_12137,](#page-14-7)*

<span id="page-28-1"></span>**[SWS\_Fls\_00147]** dIf configured, the function [Fls\\_Cancel](#page-27-8) shall call the error notification function to inform the caller about the cancellation of a job.c*[\(RS\\_BRF\\_01064\)](#page-12-7)*

Note: The content of the affected flash memory cells will be undefined when canceling

<span id="page-28-2"></span>**[SWS\_Fls\_00183]** dThe function [Fls\\_Cancel](#page-27-8) shall be pre-compile time configurable On/Off by the configuration parameter [FlsCancelApi](#page-49-0).c*[\(SRS\\_BSW\\_00171,](#page-12-8) [SRS\\_-](#page-14-7)*

<span id="page-28-4"></span>**[SWS\_Fls\_00356]** dIf development error detection for the module Fls is enabled: the function [Fls\\_Cancel](#page-27-8) shall check that the FLS module has been initialized. If this check fails, the function [Fls\\_Cancel](#page-27-8) shall raise the development error [FLS\\_E\\_-](#page-18-6)

<span id="page-28-6"></span>**[SWS\_Fls\_00034]** dThe function [Fls\\_GetStatus](#page-28-8) shall return the FLS module state

<span id="page-28-3"></span>**[SWS\_Fls\_00184]** dThe function [Fls\\_GetStatus](#page-28-8) shall be pre-compile time configurable On/Off by the configuration parameter [FlsGetStatusApi](#page-51-1).c*[\(SRS\\_Fls\\_12138,](#page-14-8)*

Note: The function [Fls\\_GetStatus](#page-28-8) may be called before the module has been ini-

29 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

*[SRS\\_Fls\\_12143\)](#page-14-5)*

*[Fls\\_12137\)](#page-14-7)*

an ongoing job with the function [Fls\\_Cancel](#page-27-8).

[UNINIT](#page-18-6) and return.c*[\(SRS\\_BSW\\_00406\)](#page-13-9)*

<span id="page-28-7"></span>**[SWS\_Fls\_00253] Definition of API function Fls\_GetStatus** d

*Syntax* MemIf\_StatusType Fls\_GetStatus ( void )

*Return value* MemIf\_StatusType – *Description* Returns the driver state.

tialized in which case it shall return MEMIF\_UNINIT.

<span id="page-28-0"></span>**8.3.5 [Fls\\_GetStatus](#page-28-8)**

*Service ID [hex]* 0x04

*Available via* Fls.h

synchronously.c*[\(SRS\\_Fls\\_12138\)](#page-14-8)*

c*[\(SRS\\_Fls\\_12138\)](#page-14-8)*

*[SRS\\_BSW\\_00171\)](#page-12-8)*

<span id="page-28-8"></span>*Service Name* Fls\_GetStatus

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

<span id="page-29-0"></span>**8.3.6 [Fls\\_GetJobResult](#page-29-8)**

*Service ID [hex]* 0x05

*Available via* Fls.h

a new job.c*[\(SRS\\_Fls\\_12143\)](#page-14-5)*

*[Fls\\_12137\)](#page-14-7)*

*[BSW\\_00171\)](#page-12-8)*

<span id="page-29-1"></span>**8.3.7 [Fls\\_Read](#page-29-9)**

*Service Name* Fls\_Read

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Service Name* Fls\_GetJobResult

<span id="page-29-5"></span>**[SWS\_Fls\_00254] Definition of API function Fls\_GetJobResult** d

c*[\(SRS\\_Fls\\_12134,](#page-14-2) [SRS\\_Fls\\_12135,](#page-14-3) [SRS\\_Fls\\_12136,](#page-14-4) [SRS\\_Fls\\_12137\)](#page-14-7)*

<span id="page-29-4"></span>**[SWS\_Fls\_00035]** dThe function [Fls\\_GetJobResult](#page-29-8) shall return the result of the last job synchronouslyc*[\(SRS\\_Fls\\_12134,](#page-14-2) [SRS\\_Fls\\_12135,](#page-14-3) [SRS\\_Fls\\_12136,](#page-14-4) [SRS\\_-](#page-14-7)*

<span id="page-29-7"></span>**[SWS\_Fls\_00036]** dThe erase, write, read and compare functions shall share the same job result, i.e. only the result of the last job can be queried. The FLS module shall overwrite the job result with MEMIF\_JOB\_PENDING if the FLS module has accepted

<span id="page-29-2"></span>**[SWS\_Fls\_00185]** dThe function [Fls\\_GetJobResult](#page-29-8) shall be pre-compile time configurable On/Off by the configuration parameter [FlsGetJobResultApi](#page-50-2).c*[\(SRS\\_-](#page-12-8)*

<span id="page-29-3"></span>**[SWS\_Fls\_00358]** dIf development error detection for the module Fls is enabled: the function [Fls\\_GetJobResult](#page-29-8) shall check that the FLS module has been initialized. If this check fails, the function [Fls\\_GetJobResult](#page-29-8) shall raise the development error

5

30 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

[FLS\\_E\\_UNINIT](#page-18-6) and return with MEMIF\_JOB\_FAILED.c*[\(SRS\\_BSW\\_00406\)](#page-13-9)*

<span id="page-29-9"></span>[Fls\\_AddressType](#page-21-8) SourceAddress, uint8\* TargetAddressPtr, [Fls\\_LengthType](#page-22-8) Length

<span id="page-29-6"></span>**[SWS\_Fls\_00256] Definition of API function Fls\_Read** d

*Syntax* Std\_ReturnType Fls\_Read (

)

*Syntax* MemIf\_JobResultType Fls\_GetJobResult (

<span id="page-29-8"></span>void )

*Return value* MemIf\_JobResultType – *Description* Returns the result of the last job.

4

SIZE - 1

<span id="page-30-11"></span>Address

<span id="page-30-2"></span>**[SWS\_Fls\_00236]** dThe function [Fls\\_Read](#page-29-9) shall read from flash memory.c*[\(SRS\\_-](#page-14-2)*

<span id="page-30-5"></span>**[SWS\_Fls\_00337]** dThe function [Fls\\_Read](#page-29-9) shall copy the given parameters to FLS

<span id="page-30-6"></span>**[SWS\_Fls\_00338]** dAfter initiating a read job, the function [Fls\\_Read](#page-29-9) shall set the FLS

<span id="page-30-7"></span>**[SWS\_Fls\_00339]** dAfter initiating a read job, the function [Fls\\_Read](#page-29-9) shall set the FLS

<span id="page-30-8"></span>**[SWS\_Fls\_00340]** dAfter initiating a read job, the function [Fls\\_Read](#page-29-9) shall return with

<span id="page-30-3"></span>**[SWS\_Fls\_00238]** dThe FLS module shall execute the read job of the function [Fls\\_Read](#page-29-9) asynchronously within the FLS module's main function.c*[\(SRS\\_Fls\\_12134,](#page-14-2)*

<span id="page-30-4"></span>**[SWS\_Fls\_00239]** dThe read job of the function [Fls\\_Read](#page-29-9) shall copy a continuous flash memory block starting from the flash memory base address + [SourceAddress](#page-30-9) of size [Length](#page-30-10) to the buffer pointed to by [TargetAddressPtr](#page-30-11).c*[\(SRS\\_Fls\\_12134\)](#page-14-2)*

<span id="page-30-0"></span>**[SWS\_Fls\_00097]** dIf development error detection for the module Fls is enabled: the function [Fls\\_Read](#page-29-9) shall check that the read start address (flash memory base address + [SourceAddress](#page-30-9)) lies within the specified lower and upper flash address boundaries. If this check fails, the function [Fls\\_Read](#page-29-9) shall reject the read job, raise development error [FLS\\_E\\_PARAM\\_ADDRESS](#page-18-8) and return with E\_NOT\_OK.c*[\(SRS\\_BSW\\_-](#page-12-1)*

<span id="page-30-1"></span>**[SWS\_Fls\_00098]** dIf development error detection for the module Fls is enabled: the function [Fls\\_Read](#page-29-9) shall check that the read length is greater than 0 and that the read end address (read start address + length) lies within the specified upper flash address boundary. If this check fails, the function [Fls\\_Read](#page-29-9) shall reject the read job, raise

31 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

*Parameters (out)* TargetAddressPtr Pointer to target data buffer

*Return value* Std\_ReturnType E\_OK: read command has been accepted

module internal variables and initiate a read job.c*[\(SRS\\_Fls\\_12134\)](#page-14-2)*

module job result to MEMIF\_JOB\_PENDING.c*[\(SRS\\_Fls\\_12134\)](#page-14-2)*

module status to MEMIF\_BUSY.c*[\(SRS\\_Fls\\_12134\)](#page-14-2)*

*[00323,](#page-12-1) [SRS\\_Fls\\_12134,](#page-14-2) [SRS\\_Fls\\_12159\)](#page-15-6)*

SourceAddress Source address in flash memory. This address offset will be

<span id="page-30-10"></span>Length Number of bytes to read Min.: 1 Max.: FLS\_SIZE - Source

<span id="page-30-9"></span>added to the flash memory base address. Min.: 0 Max.: FLS\_

E\_NOT\_OK: read command has not been accepted

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Available via* Fls.h

E\_OK.c*[\(SRS\\_Fls\\_12134\)](#page-14-2)*

*[SRS\\_Fls\\_12144\)](#page-14-6)*

c*[\(SRS\\_Fls\\_12134\)](#page-14-2)*

*[Fls\\_12134\)](#page-14-2)*

*Description* Reads from flash memory.

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

the development error [FLS\\_E\\_PARAM\\_LENGTH](#page-18-9) and return with E\_NOT\_OK.c*[\(SRS\\_-](#page-12-1)*

<span id="page-31-2"></span>**[SWS\_Fls\_00099]** dIf development error detection for the module Fls is enabled: the function [Fls\\_Read](#page-29-9) shall check that the driver has been initialized. If this check fails, the function [Fls\\_Read](#page-29-9) shall reject the read request, raise the development error [FLS\\_-](#page-18-6)

<span id="page-31-4"></span>**[SWS\_Fls\_00100]** dIf runtime error detection for the module Fls is enabled: the function [Fls\\_Read](#page-29-9) shall check that the driver is currently not busy. If this check fails, the function [Fls\\_Read](#page-29-9) shall reject the read request, raise the development error [FLS\\_-](#page-19-7)

<span id="page-31-1"></span>**[SWS\_Fls\_00158]** dIf development error detection for the module Fls is enabled: the function [Fls\\_Read](#page-29-9) shall check the given data buffer pointer for not being a null pointer. If the data buffer pointer is a null pointer, the function [Fls\\_Read](#page-29-9) shall reject the read request, raise the development error [FLS\\_E\\_PARAM\\_DATA](#page-18-10) and return with E\_NOT\_

<span id="page-31-3"></span>**[SWS\_Fls\_00240]** dThe FLS module's environment shall only call the function [Fls\\_-](#page-29-9)

SourceAddress Source address in flash memory. This address offset will be

<span id="page-31-8"></span>Length Number of bytes to compare Min.: 1 Max.: FLS\_SIZE - Source

<span id="page-31-9"></span>SIZE - 1

Address

TargetAddressPtr Pointer to target data buffer

*Description* Compares the contents of an area of flash memory with that of an application data buffer.

32 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

*Return value* Std\_ReturnType E\_OK: compare command has been accepted

<span id="page-31-7"></span>added to the flash memory base address. Min.: 0 Max.: FLS\_

E\_NOT\_OK: compare command has not been accepted

[Read](#page-29-9) after the FLS module has been initialized.c*[\(SRS\\_BSW\\_00406\)](#page-13-9)*

<span id="page-31-6"></span>[Fls\\_AddressType](#page-21-8) SourceAddress, const uint8\* TargetAddressPtr,

<span id="page-31-5"></span>**[SWS\_Fls\_00257] Definition of API function Fls\_Compare** d

[Fls\\_LengthType](#page-22-8) Length

*[BSW\\_00323,](#page-12-1) [SRS\\_Fls\\_12134,](#page-14-2) [SRS\\_Fls\\_12159\)](#page-15-6)*

[E\\_UNINIT](#page-18-6) and return with E\_NOT\_OK.c*[\(SRS\\_BSW\\_00406\)](#page-13-9)*

[E\\_BUSY](#page-19-7) and return with E\_NOT\_OK.c*[\(SRS\\_Fls\\_12143\)](#page-14-5)*

OK.c*[\(SRS\\_BSW\\_00323\)](#page-12-1)*

<span id="page-31-0"></span>**8.3.8 [Fls\\_Compare](#page-31-6)**

*Service Name* Fls\_Compare

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x08

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fls\_Com.h

c*[\(SRS\\_Fls\\_13301\)](#page-15-0)*

*Parameters (in)*

*Syntax* Std\_ReturnType Fls\_Compare (

)

<span id="page-32-6"></span>**[SWS\_Fls\_00241]** dThe function [Fls\\_Compare](#page-31-6) shall compare the contents of an area

<span id="page-32-8"></span>**[SWS\_Fls\_00341]** dThe function [Fls\\_Compare](#page-31-6) shall copy the given parameters to

<span id="page-32-9"></span>**[SWS\_Fls\_00342]** dAfter initiating the compare job, the function [Fls\\_Compare](#page-31-6) shall

<span id="page-32-10"></span>**[SWS\_Fls\_00343]** dAfter initiating the compare job, the function [Fls\\_Compare](#page-31-6) shall

<span id="page-32-11"></span>**[SWS\_Fls\_00344]** dAfter initiating the compare job, the function [Fls\\_Compare](#page-31-6) shall

<span id="page-32-1"></span>**[SWS\_Fls\_00243]** dThe FLS module shall execute the job of the function [Fls\\_-](#page-31-6) [Compare](#page-31-6) asynchronously within the FLS module's main function.c*[\(SRS\\_Fls\\_13301,](#page-15-0)*

<span id="page-32-7"></span>**[SWS\_Fls\_00244]** dThe job of the function [Fls\\_Compare](#page-31-6) shall compare a continuous flash memory block starting from the flash memory base address + [SourceAddress](#page-31-7) of size [Length](#page-31-8) with the buffer pointed to by [TargetAddressPtr](#page-31-9).c*[\(SRS\\_Fls\\_13301\)](#page-15-0)*

<span id="page-32-2"></span>**[SWS\_Fls\_00150]** dIf development error detection for the module Fls is enabled: the function [Fls\\_Compare](#page-31-6) shall check that the compare start address (flash memory base address + [SourceAddress](#page-31-7)) lies within the specified lower and upper flash address boundaries. If this check fails, the function [Fls\\_Compare](#page-31-6) shall reject the compare job, raise the development error [FLS\\_E\\_PARAM\\_ADDRESS](#page-18-8) and return with E\_NOT\_OK.c

<span id="page-32-3"></span>**[SWS\_Fls\_00151]** dIf If development error detection for the module Fls is enabled: the function [Fls\\_Compare](#page-31-6) shall check that the given length is greater than 0 and that the compare end address (compare start address + length) lies within the specified upper flash address boundary. If this check fails, the function [Fls\\_Compare](#page-31-6) shall reject the compare job, raise the development error [FLS\\_E\\_PARAM\\_LENGTH](#page-18-9) and return with E\_

<span id="page-32-4"></span>**[SWS\_Fls\_00152]** dIf development error detection for the module Fls is enabled: the function [Fls\\_Compare](#page-31-6) shall check that the driver has been initialized. If this check fails, the function [Fls\\_Compare](#page-31-6) shall reject the compare job, raise the development

<span id="page-32-5"></span>**[SWS\_Fls\_00153]** dIf runtime error detection for the module Fls is enabled: the function [Fls\\_Compare](#page-31-6) shall check that the driver is currently not busy. If this check fails, the function [Fls\\_Compare](#page-31-6) shall reject the compare job, raise the development error

<span id="page-32-0"></span>**[SWS\_Fls\_00273]** dIf development error detection for the module Fls is enabled: the function [Fls\\_Compare](#page-31-6) shall check the given data buffer pointer for not being a null pointer. If the data buffer pointer is a null pointer, the function [Fls\\_Compare](#page-31-6) shall

33 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

error [FLS\\_E\\_UNINIT](#page-18-6) and return with E\_NOT\_OK.c*[\(SRS\\_Fls\\_13301\)](#page-15-0)*

[FLS\\_E\\_BUSY](#page-19-7) and return with E\_NOT\_OK.c*[\(SRS\\_Fls\\_13301\)](#page-15-0)*

of flash memory with that of an application data buffer.c*[\(SRS\\_Fls\\_13301\)](#page-15-0)*

Fls module internal variables and initiate a compare job.c*[\(SRS\\_Fls\\_13301\)](#page-15-0)*

set the status to MEMIF\_BUSY.c*[\(SRS\\_Fls\\_13301\)](#page-15-0)*

return with E\_OK.c*[\(SRS\\_Fls\\_13301\)](#page-15-0)*

*[SRS\\_Fls\\_12144\)](#page-14-6)*

*[\(SRS\\_Fls\\_13301\)](#page-15-0)*

NOT\_OK.c*[\(SRS\\_Fls\\_13301\)](#page-15-0)*

set the job result to MEMIF\_JOB\_PENDING.c*[\(SRS\\_Fls\\_13301\)](#page-15-0)*

reject the request, raise the development error [FLS\\_E\\_PARAM\\_DATA](#page-18-10) and return with

<span id="page-33-1"></span>**[SWS\_Fls\_00186]** dThe function [Fls\\_Compare](#page-31-6) shall be pre-compile time configurable On/Off by the configuration parameter [FlsCompareApi](#page-49-1).c*[\(SRS\\_BSW\\_00171,](#page-12-8)*

*Parameters (in)* Mode MEMIF\_MODE\_SLOW: Slow read access / normal SPI access.

<span id="page-33-3"></span>**[SWS\_Fls\_00155]** dThe function [Fls\\_SetMode](#page-33-6) shall set the FLS module's operation

<span id="page-33-4"></span>**[SWS\_Fls\_00156]** dIf runtime error detection for the module Fls is enabled: the function [Fls\\_SetMode](#page-33-6) shall check that the FLS module is currently not busy. If this check fails, the function [Fls\\_SetMode](#page-33-6) shall reject the set mode request and raise the devel-

<span id="page-33-2"></span>**[SWS\_Fls\_00187]** dThe function [Fls\\_SetMode](#page-33-6) shall be pre-compile time configurable On/Off by the configuration parameter [FlsSetModeApi](#page-51-2).c*[\(SRS\\_BSW\\_00171,](#page-12-8)*

34 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

MEMIF\_MODE\_FAST: Fast read access / SPI burst access.

<span id="page-33-5"></span>**[SWS\_Fls\_00258] Definition of API function Fls\_SetMode** d

<span id="page-33-6"></span>MemIf\_ModeType Mode

E\_NOT\_OK.c*[\(RS\\_BRF\\_01064\)](#page-12-7)*

*Service Name* Fls\_SetMode

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Fls.h

c*[\(SRS\\_Fls\\_13302\)](#page-15-7)*

*[SRS\\_Fls\\_13302\)](#page-15-7)*

*Syntax* void Fls\_SetMode (

)

*Description* Sets the flash driver's operation mode.

mode to the given "Mode" parameter.c*[\(SRS\\_Fls\\_13302\)](#page-15-7)*

opment error code [FLS\\_E\\_BUSY](#page-19-7).c*[\(SRS\\_Fls\\_13302\)](#page-15-7)*

*[SRS\\_Fls\\_13301\)](#page-15-0)*

<span id="page-33-0"></span>**8.3.9 [Fls\\_SetMode](#page-33-6)**

<span id="page-34-0"></span>**8.3.10 [Fls\\_GetVersionInfo](#page-34-5)**

*Service Name* Fls\_GetVersionInfo

*Service ID [hex]* 0x10

*Return value* None

*Available via* Fls.h

<span id="page-34-1"></span>**8.3.11 [Fls\\_BlankCheck](#page-34-6)**

*Service ID [hex]* 0x0a

*Parameters (inout)* None *Parameters (out)* None

*Service Name* Fls\_BlankCheck

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Fls\_BlankCheck (

)

c*[\(SRS\\_BSW\\_00407\)](#page-13-10)*

*[BSW\\_00323\)](#page-12-1)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void Fls\_GetVersionInfo (

*Description* Returns the version information of this module.

<span id="page-34-2"></span>**[SWS\_Fls\_00371] Definition of API function Fls\_BlankCheck** d

[Fls\\_LengthType](#page-22-8) Length

<span id="page-34-6"></span>[Fls\\_AddressType](#page-21-8) TargetAddress,

*Return value* Std\_ReturnType E\_OK: request for blank checking has been accepted by the module

> the module 5

35 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

)

<span id="page-34-4"></span>**[SWS\_Fls\_00259] Definition of API function Fls\_GetVersionInfo** d

<span id="page-34-5"></span>Std\_VersionInfoType\* VersioninfoPtr

*Parameters (out)* VersioninfoPtr Pointer to where to store the version information of this module.

<span id="page-34-3"></span>**[SWS\_Fls\_00363]** dIf development error detection for the module Fls is enabled: the function [Fls\\_GetVersionInfo](#page-34-5) shall raise the development error [FLS\\_E\\_PARAM\\_-](#page-18-12) [POINTER](#page-18-12) if the argument is a NULL pointer and return without any action.c*[\(SRS\\_-](#page-12-1)*

> <span id="page-34-7"></span>TargetAddress Address in flash memory from which the blank check should be started. Min.: 0 Max.: FLS\_SIZE - 1

> <span id="page-34-8"></span>Length Number of bytes to be checked for erase pattern. Min.: 1 Max.: FLS\_SIZE - TargetAddress

> > E\_NOT\_OK: request for blank checking has not been accepted by

4 *Description* The function Fls\_BlankCheck shall verify, whether a given memory area has been erased but

<span id="page-35-0"></span>**[SWS\_Fls\_00373]** dThe function [Fls\\_BlankCheck](#page-34-6) shall verify, whether a given mem-

<span id="page-35-3"></span>**[SWS\_Fls\_00374]** dThe function [Fls\\_BlankCheck](#page-34-6) shall copy the given parameters to FLS module internal variables and initiate the verification job.c*[\(SRS\\_Fls\\_12144\)](#page-14-6)*

<span id="page-35-4"></span>**[SWS\_Fls\_00375]** dAfter initiating the verification job, the function [Fls\\_BlankCheck](#page-34-6)

<span id="page-35-5"></span>**[SWS\_Fls\_00376]** dAfter initiating the verification job, the function [Fls\\_BlankCheck](#page-34-6) shall set the FLS module job result to MEMIF\_JOB\_PENDING.c*[\(SRS\\_Fls\\_12144\)](#page-14-6)*

<span id="page-35-6"></span>**[SWS\_Fls\_00377]** dAfter initiating the verification job, the function [Fls\\_BlankCheck](#page-34-6)

<span id="page-35-7"></span>**[SWS\_Fls\_00378]** dThe FLS module shall execute the verification job of the function [Fls\\_BlankCheck](#page-34-6) asynchronously within the FLS module's main function.c*[\(SRS\\_-](#page-14-6)*

<span id="page-35-8"></span>**[SWS\_Fls\_00379]** dThe verification job of the function [Fls\\_BlankCheck](#page-34-6) shall check, that the continuous flash memory area starting from the flash memory base address +

<span id="page-35-9"></span>**[SWS\_Fls\_00380]** dIf development error detection for the module FLS is enabled; the function [Fls\\_BlankCheck](#page-34-6) shall check that the verification start address (flash memory base address + [TargetAddress](#page-34-7)) lies within the specified lower and upper flash address boundaries. If this check fails, the function [Fls\\_BlankCheck](#page-34-6) shall reject the verification job, raise the development error [FLS\\_E\\_PARAM\\_ADDRESS](#page-18-8) and return with

<span id="page-35-10"></span>**[SWS\_Fls\_00381]** dIf development error detection for the module FLS is enabled: the function [Fls\\_BlankCheck](#page-34-6) shall check that the given length is greater than 0 and that the verification end address (verification start address + length) lies within the specified upper flash address boundary. If this check fails, the function [Fls\\_BlankCheck](#page-34-6) shall reject the verification job, raise the development error [FLS\\_E\\_PARAM\\_LENGTH](#page-18-9) and

<span id="page-35-1"></span>**[SWS\_Fls\_00382]** dIf development error detection for the module FLS is enabled: the function [Fls\\_BlankCheck](#page-34-6) shall check that the driver has been initialized. If this check fails, the function [Fls\\_BlankCheck](#page-34-6) shall reject the verification request, raise the development error [FLS\\_E\\_UNINIT](#page-18-6) and return with E\_NOT\_OK.c*[\(SRS\\_BSW\\_00406\)](#page-13-9)*

<span id="page-35-2"></span>**[SWS\_Fls\_00383]** dIf runtime error detection for the module FLS is enabled: the function [Fls\\_BlankCheck](#page-34-6) shall check that the driver is currently not busy. If this check

36 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

ory area has been erased but not (yet) re-programmed.c*[\(RS\\_BRF\\_01076\)](#page-12-5)*

shall set the FLS module status to MEMIF\_BUSY.c*[\(SRS\\_Fls\\_12144\)](#page-14-6)*

[TargetAddress](#page-34-7) of size [Length](#page-34-8) is erased.c*[\(SRS\\_Fls\\_12144\)](#page-14-6)*

respectively.

shall return with E\_OK.c*[\(SRS\\_Fls\\_12144\)](#page-14-6)*

E\_NOT\_OK.c*[\(SRS\\_Fls\\_12159\)](#page-15-6)*

return with E\_NOT\_OK.c*[\(SRS\\_Fls\\_12159\)](#page-15-6)*

*Available via* Fls.h

c*[\(RS\\_BRF\\_01076\)](#page-12-5)*

*[Fls\\_12144\)](#page-14-6)*

not (yet) programmed. The function shall limit the maximum number of checked flash cells per main function cycle to the configured value FlsMaxReadNormalMode or FlsMaxReadFastMode

fails, the function [Fls\\_BlankCheck](#page-34-6) shall reject the verification request, raise the de-

Note: There are no callback functions to lower layer modules provided by the Flash

<span id="page-36-3"></span>**[SWS\_Fls\_00193]** dDepending on implementation, callback routines provided and/or invoked by the FLS module may be called on interrupt level. The module providing those routines has therefore to make sure that their runtime is reasonably short, i.e. since callbacks may be propagated upward through several software layers.c*[\(SRS\\_-](#page-12-9)*

This chapter lists all functions provided by the Fls module and called directly by the Basic Software Module Scheduler. The following functions shall have no return value

<span id="page-36-4"></span>**[SWS\_Fls\_00269]** dThe Fls module shall provide only one scheduled function. Reading from / writing to flash memory cannot usually be done simultaneously and the overhead for synchronizing two scheduled functions would outweigh the benefits.c*[\(SRS\\_-](#page-13-11)*

<span id="page-36-5"></span>**[SWS\_Fls\_00037]** dThe function [Fls\\_MainFunction](#page-36-7) shall perform the processing

37 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

of the flash read, write, erase and compare jobs.c*[\(SRS\\_Fls\\_12144\)](#page-14-6)*

<span id="page-36-6"></span>**[SWS\_Fls\_00255] Definition of scheduled function Fls\_MainFunction** d

velopment error [FLS\\_E\\_BUSY](#page-19-7) and return with E\_NOT\_OK.c*[\(SRS\\_BSW\\_00406\)](#page-13-9)*

<span id="page-36-0"></span>**8.4 Callback notifications**

*[BSW\\_00164,](#page-12-9) [SRS\\_BSW\\_00325\)](#page-12-10)*

<span id="page-36-1"></span>**8.5 Scheduled functions**

<span id="page-36-2"></span>**8.5.1 [Fls\\_MainFunction](#page-36-7)**

*Service ID [hex]* 0x06

c*[\(SRS\\_Fls\\_12144\)](#page-14-6)*

*Available via* SchM\_Fls.h

<span id="page-36-7"></span>*Service Name* Fls\_MainFunction

*Syntax* void Fls\_MainFunction ( void )

*Description* Performs the processing of jobs.

*[BSW\\_00432\)](#page-13-11)*

This is a list of functions provided for other modules.

and no paramete. All functions shall be non reentrant.

Driver since this module is at the lowest (software) layer [\[7\]](#page-9-9).

<span id="page-37-6"></span>**[SWS\_Fls\_00038]** dWhen a job has been initiated, the FLS module's environment shall call the function [Fls\\_MainFunction](#page-36-7) cyclically until the job is finished.c*[\(SRS\\_Fls\\_-](#page-14-6)*

Note: The function [Fls\\_MainFunction](#page-36-7) may also be called cyclically if no job is cur-

<span id="page-37-7"></span>**[SWS\_Fls\_00039]** dThe function [Fls\\_MainFunction](#page-36-7) shall return without any action

<span id="page-37-8"></span>**[SWS\_Fls\_00040]** dThe function [Fls\\_MainFunction](#page-36-7) shall only process as much data in one call cycle as statically configured for the current job type (read, write or compare) and the current FLS module's operating mode (normal, fast).c*[\(SRS\\_Fls\\_-](#page-15-8)*

<span id="page-37-0"></span>**[SWS\_Fls\_00104]** dThe function [Fls\\_MainFunction](#page-36-7) shall set the job result to MEMIF\_JOB\_FAILED and report the error code [FLS\\_E\\_ERASE\\_FAILED](#page-19-11) to the DET if a flash erase job fails due to a hardware error.c*[\(SRS\\_BSW\\_00339,](#page-13-12) [SRS\\_BSW\\_00385,](#page-13-3)*

<span id="page-37-1"></span>**[SWS\_Fls\_00105]** dThe function [Fls\\_MainFunction](#page-36-7) shall set the job result to MEMIF\_JOB\_FAILED and report the error code [FLS\\_E\\_WRITE\\_FAILED](#page-19-12) to the DET if a flash write job fails due to a hardware error.c*[\(SRS\\_BSW\\_00339,](#page-13-12) [SRS\\_BSW\\_00385,](#page-13-3)*

<span id="page-37-2"></span>**[SWS\_Fls\_00106]** dThe function [Fls\\_MainFunction](#page-36-7) shall set the job result to MEMIF\_JOB\_FAILED and report the error code [FLS\\_E\\_READ\\_FAILED](#page-19-13) to the DET if a flash read job fails due to a hardware error.c*[\(SRS\\_BSW\\_00339,](#page-13-12) [SRS\\_BSW\\_00385,](#page-13-3)*

<span id="page-37-3"></span>**[SWS\_Fls\_00154]** dThe function [Fls\\_MainFunction](#page-36-7) shall set the job result to MEMIF\_JOB\_FAILED and report the error code [FLS\\_E\\_COMPARE\\_FAILED](#page-19-14) to the DET if a flash compare job fails due to a hardware error.c*[\(SRS\\_BSW\\_00339,](#page-13-12) [SRS\\_BSW\\_-](#page-13-3)*

<span id="page-37-4"></span>**[SWS\_Fls\_00385]** dIf the underlying flash technology requires a certain alignment of the read address or length information and if the address and/or length parameter for a read or compare Job are not correctly aligned, the function [Fls\\_MainFunction](#page-36-7) shall internally compensate for this missing alignment, that is the function [Fls\\_Main-](#page-36-7)[Function](#page-36-7) shall provide byte-wise read access to the flash memory, regardless of any alignment restrictions imposed by the Hardware.c*[\(SRS\\_Fls\\_12135,](#page-14-3) [SRS\\_Fls\\_12159\)](#page-15-6)*

<span id="page-37-5"></span>**[SWS\_Fls\_00200]** dThe function [Fls\\_MainFunction](#page-36-7) shall set the job result to MEMIF\_BLOCK\_INCONSISTENT if the compared data from a flash compare job are

<span id="page-37-9"></span>**[SWS\_Fls\_00022]** dIf erase verification is enabled (compile switch [FlsEraseVer](#page-50-1)[ificationEnabled](#page-50-1) set to TRUE): After a flash block has been erased, the function [Fls\\_MainFunction](#page-36-7) shall compare the contents of the addressed memory area against the value of an erased flash cell to check that the block has been completely erased. If this check fails, the function [Fls\\_MainFunction](#page-36-7) shall set the FLS mod-

38 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

*[12144\)](#page-14-6)*

rently pending.

*[SRS\\_BSW\\_00466\)](#page-13-13)*

*[SRS\\_BSW\\_00466\)](#page-13-13)*

*[SRS\\_BSW\\_00466\)](#page-13-13)*

*[00385,](#page-13-3) [SRS\\_BSW\\_00466\)](#page-13-13)*

not equal.c*[\(SRS\\_Fls\\_12141\)](#page-14-10)*

if no job is pending.c*[\(SRS\\_Fls\\_12144\)](#page-14-6)*

*[13303,](#page-15-8) [SRS\\_Fls\\_13304,](#page-15-9) [SRS\\_Fls\\_12145,](#page-14-9) [SRS\\_Fls\\_12184\)](#page-15-10)*

ule's job result to MEMIF\_JOB\_FAILED and raise the runtime error [FLS\\_E\\_VERIFY\\_-](#page-19-8)

<span id="page-38-8"></span>**[SWS\_Fls\_00055]** dIf erase verification is enabled (compile switch [FlsEraseVer](#page-50-1)[ificationEnabled](#page-50-1) set to TRUE): Before writing a flash block, the function [Fls\\_-](#page-36-7) [MainFunction](#page-36-7) shall compare the contents of the addressed memory area against the value of an erased flash cell to check that the block has been completely erased. If this check fails, the function [Fls\\_MainFunction](#page-36-7) shall set the FLS module's job result to MEMIF\_JOB\_FAILED and raise the runtime error [FLS\\_E\\_VERIFY\\_ERASE\\_FAILED](#page-19-8).c

<span id="page-38-4"></span>**[SWS\_Fls\_00056]** dIf write verification is enabled (compile switch [FlsWriteVerifi](#page-53-0)[cationEnabled](#page-53-0) set to TRUE): After writing a flash block, the function [Fls\\_Main-](#page-36-7)[Function](#page-36-7) shall compare the contents of the reprogrammed memory area against the contents of the provided application buffer to check that the block has been completely reprogrammed. If this check fails, the function [Fls\\_MainFunction](#page-36-7) shall set the FLS module's job result to MEMIF\_JOB\_FAILED and raise the runtime error [FLS\\_E\\_VER-](#page-19-9)

<span id="page-38-6"></span>**[SWS\_Fls\_00345]** dAfter a read, erase, write or compare job has been finished, the function [Fls\\_MainFunction](#page-36-7) shall set the FLS module's job result to MEMIF\_JOB\_ OK if it is currently in state MEMIF\_JOB\_PENDING. Otherwise, it shall leave the result

<span id="page-38-7"></span>**[SWS\_Fls\_00346]** dAfter a read, erase, write or compare job has been finished, the function [Fls\\_MainFunction](#page-36-7) shall set the FLS module's state to MEMIF\_IDLE and call the job end notification function if configured (see [\[ECUC\\_Fls\\_00307\]](#page-55-0)).c*[\(SRS\\_-](#page-14-6)*

<span id="page-38-3"></span>**[SWS\_Fls\_00232]** dThe configuration parameter [FlsUseInterrupts](#page-52-1) shall switch between interrupt and polling controlled job processing if this is supported by the flash

<span id="page-38-1"></span>**[SWS\_Fls\_00233]** dThe FLS module's implementer shall locate the interrupt service

<span id="page-38-2"></span>**[SWS\_Fls\_00234]** dIf interrupt controlled job processing is supported and enabled with the configuration parameter FlsUseInterrupts, the interrupt service routine shall reset the interrupt flag, check for errors reported by the underlying hardware, reload the hardware finite state machine for the next round of the pending job or call the appropriate

<span id="page-38-5"></span>**[SWS\_Fls\_00235]** dThe function [Fls\\_MainFunction](#page-36-7) shall process jobs without

<span id="page-38-0"></span>**[SWS\_Fls\_00272]** dIf timeout supervision is enabled (compile switch [FlsTimeoutSu](#page-51-0)[pervisionEnabled](#page-51-0) set to TRUE): the function [Fls\\_MainFunction](#page-36-7) shall provide a timeout monitoring for the currently running job, that is it shall supervise the deadline

39 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

of the read / compare / erase or write job.c*[\(SRS\\_Fls\\_12144,](#page-14-6) [RS\\_BRF\\_01076\)](#page-12-5)*

notification routine if the job is finished or aborted.c*[\(RS\\_BRF\\_01144\)](#page-12-11)*

hardware interrupt support (e.g. read jobs).c*[\(SRS\\_Fls\\_12144\)](#page-14-6)*

[ERASE\\_FAILED](#page-19-8).c*[\(SRS\\_Fls\\_12160\)](#page-15-11)*

[IFY\\_WRITE\\_FAILED](#page-19-9).c*[\(SRS\\_Fls\\_12141\)](#page-14-10)*

memory hardware.c*[\(SRS\\_BSW\\_00164\)](#page-12-9)*

routine in Fls\_Irq.c.c*[\(RS\\_BRF\\_01144\)](#page-12-11)*

unchanged.c*[\(SRS\\_Fls\\_12144\)](#page-14-6)*

*[Fls\\_12144\)](#page-14-6)*

*[\(SRS\\_Fls\\_12158\)](#page-14-11)*

<span id="page-39-1"></span>**[SWS\_Fls\_00359]** dIf timeout supervision is enabled (compile switch [FlsTimeout-](#page-51-0)[SupervisionEnabled](#page-51-0) set to TRUE): the function [Fls\\_MainFunction](#page-36-7) shall check, whether the configured maximum erase time (see [\[ECUC\\_Fls\\_00298\]](#page-63-0) [FlsErase-](#page-63-1)[Time](#page-63-1)) has been exceeded. If this is the case, the function [Fls\\_MainFunction](#page-36-7) shall

<span id="page-39-2"></span>**[SWS\_Fls\_00360]** dIf timeout supervision is enabled (compile switch [FlsTimeout-](#page-51-0)[SupervisionEnabled](#page-51-0) set to TRUE): the function [Fls\\_MainFunction](#page-36-7) shall check, whether the expected maximum write time (see note below) has been exceeded. If this is the case, the function [Fls\\_MainFunction](#page-36-7) shall raise the runtime error [FLS\\_E\\_-](#page-19-10)

Note: The expected maximum write time depends on the current mode of the Fls module (see [\[SWS\\_Fls\\_00258\]](#page-33-5)), the configured number of bytes to write in this mode (see [\[ECUC\\_Fls\\_00278\]](#page-57-1) and [\[ECUC\\_Fls\\_00277\]](#page-56-0) respectively), the size of a single flash page (see [\[ECUC\\_Fls\\_00281\]](#page-60-1)) and last the maximum time to write one flash page (see [\[ECUC\\_Fls\\_00301\]](#page-64-0)). The number of bytes to write divided by the size of one flash page yields the number of pages to write in one cycle. This multiplied with the maximum write time for one flash page gives you the expected maximum write time.

<span id="page-39-3"></span>**[SWS\_Fls\_00362]** dIf timeout supervision is enabled (compile switch [FlsTimeout-](#page-51-0)[SupervisionEnabled](#page-51-0) set to TRUE): the function [Fls\\_MainFunction](#page-36-7) shall check, whether the expected maximum read / compare time (see note below) has been exceeded. If this is the case, the function [Fls\\_MainFunction](#page-36-7) shall raise the runtime

Note: There are no published timings for read / compare (these would mostly depend on whether the flash device is internal or external e.g. connected via SPI). The solution would be similar as for write jobs above: the configured number of bytes to read (and to compare) is coupled to the expected read / compare times which should be supervised by the [Fls\\_MainFunction](#page-36-7). If this is not detailed enough there are two possibilities:

• specify expected read / compare times (difficult because of the dependency men-

• leave read / compare jobs out of the timeout supervision (change

<span id="page-39-4"></span>**[SWS\_Fls\_00196]** dThe function [Fls\\_MainFunction](#page-36-7) shall at the most issue one

Note: The requirement above shall ensure that maximum one sector is erased sequentially within one cycle of the driver's main function. If the hardware is capable of erasing

40 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

more than one sector in parallel, this shall not be restricted by this specification.

sector erase command (to the hardware) in each cycle.c*[\(SRS\\_Fls\\_12144\)](#page-14-6)*

In this chapter all interfaces required from other modules are listed.

raise the runtime error [FLS\\_E\\_TIMEOUT](#page-19-10).c*[\(RS\\_BRF\\_01076\)](#page-12-5)*

[TIMEOUT](#page-19-10).c*[\(RS\\_BRF\\_01076\)](#page-12-5)*

error [FLS\\_E\\_TIMEOUT](#page-19-10).c*[\(RS\\_BRF\\_01076\)](#page-12-5)*

tioned above)

[\[SWS\\_Fls\\_00272\]](#page-38-0)).

<span id="page-39-0"></span>**8.6 Expected interfaces**

been configured then this callout shall be called.

<span id="page-40-0"></span>**8.6.1 Mandatory interfaces**

<span id="page-40-1"></span>**8.6.2 Optional interfaces**

<span id="page-40-2"></span>**8.6.3 Configurable interfaces**

value.c*[\(RS\\_BRF\\_01064\)](#page-12-7)*

are not fixed because they are configurable.

*Service Name* Fee\_JobEndNotification

*Sync/Async* Synchronous *Reentrancy* Don't care *Parameters (in)* None *Parameters (inout)* None

*Syntax* void Fee\_JobEndNotification ( void )

of the module.

c*()*

ality of the module.

Note: This section defines all interfaces, which are required to fulfill the core function-

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

c*[\(SRS\\_BSW\\_00469,](#page-13-14) [SRS\\_BSW\\_00339\)](#page-13-12)* Note: If the flash device is connected via SPI, also the SPI interfaces [\[6\]](#page-9-8) are required to fulfill the modules core functionality. Which interfaces are needed exactly shall not be detailed further in this specification.

This section defines all interfaces, which are required to fulfill an optional functionality

In this section, all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

<span id="page-40-3"></span>**[SWS\_Fls\_00110]** dThe callback notifications shall have no parameters and no return

<span id="page-40-4"></span>**[SWS\_Fls\_00262] Definition of configurable interface Fee\_JobEndNotification** d

<span id="page-40-6"></span>5

41 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-40-7"></span>**[SWS\_Fls\_00261] Definition of optional interfaces in module Fls** d

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

<span id="page-40-5"></span>**[SWS\_Fls\_00260] Definition of mandatory interfaces in module Fls** d

*API Function Header File Description*

4

<span id="page-41-0"></span>**[SWS\_Fls\_00167]** dThe FLS module shall call the callback function [Fee\\_JobEndNo-](#page-40-6)

<span id="page-41-1"></span>**[SWS\_Fls\_00263] Definition of configurable interface Fee\_JobErrorNotification** d

*Description* This callback function is called when a job has been canceled or finished with negative result.

<span id="page-41-2"></span>**[SWS\_Fls\_00347]** dThe FLS module shall call the callback function [Fee\\_JobEr-](#page-41-4)

<span id="page-41-3"></span>**[SWS\_Fls\_00348]** dThe FLS module shall call the callback function [Fee\\_JobEr-](#page-41-4)

42 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

[rorNotification](#page-41-4) when the module has canceled an ongoing job:

[rorNotification](#page-41-4) when the module has finished a job with a negative result:

*Description* This callback function is called when a job has been completed with a positive result.

[tification](#page-40-6) when the module has completed a job with a positive result:

• Compare job finished & memory blocks are the same

*Parameters (out)* None *Return value* None

*Available via* Fee.h

• Read job finished & OK

• Write job finished & OK

• Erase job finished & OK

<span id="page-41-4"></span>*Service Name* Fee\_JobErrorNotification

*Sync/Async* Synchronous *Reentrancy* Don't care *Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Fee.h

• Read job failed

• Write job failed

• Erase job failed

c*[\(RS\\_BRF\\_01064\)](#page-12-7)*

• Compare job failed

• Read job aborted

c*[\(RS\\_BRF\\_01064\)](#page-12-7)*

*Syntax* void Fee\_JobErrorNotification ( void )

c*[\(RS\\_BRF\\_01064\)](#page-12-7)*

c*[\(RS\\_BRF\\_01064\)](#page-12-7)*

• Write job aborted

• Erase job aborted

c*[\(RS\\_BRF\\_01064\)](#page-12-7)*

c*[\(RS\\_BRF\\_01064\)](#page-12-7)*

blocks differ:

• Compare job aborted

• Compare job finished and memory blocks differ

<span id="page-42-0"></span>**[SWS\_Fls\_00349]** dThe FLS module shall call the callback function [Fee\\_JobEr](#page-41-4)[rorNotification](#page-41-4) when the module has finished a compare job and the memory

43 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

«module» Fls

«module» Fee

Fls\_GetJobResult(MemIf\_JobResultType)

Fls\_GetJobResult

()

<span id="page-43-0"></span>**9 Sequence diagrams**

<span id="page-43-2"></span>**9.2 Synchronous functions**

to the functions [Fls\\_GetStatus](#page-28-8) and [Fls\\_SetMode](#page-33-6).

MemIf\_GetJobResult(MemIf\_JobResultType, uint8)

MemIf\_GetJobResult

()

<span id="page-43-3"></span>**9.3 Asynchronous functions**

be loaded to / unloaded from RAM.

«module» MemIf

«module» EcuM

> Fls\_Init ()

**Figure 9.1: Flash driver initialization sequence**

The following sequence diagram shows the function [Fls\\_GetJobResult](#page-29-8) as an example for the synchronous functions of this module. The same sequence applies also

Fee\_GetJobResult(MemIf\_JobResultType)

Fee\_GetJobResult

**Figure 9.2: [Fls\\_GetJobResult](#page-29-8)**

The following sequence diagram shows the flash write function (with the configuration option [FlsAcLoadOnJobStart](#page-48-2) set) as an example for the asynchronous functions of this module. The same sequence applies to the erase, read and compare jobs, with the only difference that for the read and compare jobs no flash access code needs to

44 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

()

Fls\_Init (Fls\_ConfigType\*)

<span id="page-43-1"></span>**9.1 Initialization**

«module» NvM

AUTOSAR CP R23-11

«module» Fls

«module» Fls

BSW Task (OS task or cyclic call)

Fls\_Write(Std\_ReturnType, Fls\_AddressType, const

loop Fls\_MainFunction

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

45 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

«module» Fee

Fee\_Write(Std\_ReturnType, uint16, const

uint8\*)

Fee\_Write ()

«module» MemIf

MemIf\_Write(Std\_ReturnType, uint8, uint16, const uint8\*)

NvM\_JobEndNotification

NvM\_JobEndNotification()

()

«module» NvM

> MemIf\_Write ()

AUTOSAR CP R23-11

Unload flash access code from RAM()

Load flash access code to RAM()

<span id="page-45-0"></span>**9.4 Canceling a running job**

MemIf\_Cancel(uint8)

MemIf\_Cancel ()

running [Fls\\_MainFunction](#page-36-7) invocation.

preempted by another task.

«module» MemIf

NvM\_JobErrorNotification

NvM\_JobErrorNotification()

()

«module» Fee

Fee\_Cancel()

Fee\_Cancel ()

**Figure 9.4: Canceling a running flash job**

Note: The FLS module's environment shall not call the function [Fls\\_Cancel](#page-27-8) during a

• Possibility 1: The job functions of the NVRAM manager and the flash driver are

• Possibility 2: The task that calls the [Fls\\_MainFunction](#page-36-7) function can not be

46 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

This can be achieved by one of the following scheduling configurations:

synchronized (e.g. called sequentially within one task)

Fls\_Cancel ()

Fee\_JobErrorNotification

Fls\_Cancel()

Fee\_JobErrorNotification()

()

«module» NvM

AUTOSAR CP R23-11

«module» Fls

<span id="page-46-0"></span>**10 Configuration specification**

<span id="page-46-1"></span>**10.1 How to read this chapter**

SWS\_BSWGeneral [\[4\]](#page-9-6).

<span id="page-46-3"></span>**10.2.1 Fls**

**Included Containers**

Fls.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-46-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-46-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration [\[8\]](#page-9-10) parameters. The detailed mean-

**Description** Configuration of the Fls (internal or external flash driver) module. Its multiplicity

[FlsConfigSet](#page-54-1) 1 Container for runtime configuration parameters of the flash driver.

[FlsGeneral](#page-48-3) 1 Container for general parameters of the flash driver. These

[FlsPublishedInformation](#page-62-0) 1 Additional published parameters not covered by Common

47 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

multiplicity is 0.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

<span id="page-46-4"></span>describes the number of flash drivers present, so there will be one container for each flash driver in the ECUC template. When no flash driver is present then the

Implementation Type: Fls\_ConfigType.

parameters are always pre-compile.

setting, since they are published information.

Note that these parameters do not have any configuration class

PublishedInformation container.

intend to leave Chapter [10.1](#page-46-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-61-0) specifies published information of the module Fls.

<span id="page-46-2"></span>**10.2 Containers and configuration parameters**

ings of the parameters describe Chapter [7](#page-16-0) and Chapter [8.](#page-21-0)

**SWS Item [ECUC\_Fls\_00001]**

**Module Name** Fls

**Post-Build Variant Support** true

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

defaultValue = false FlsTimeoutSupervisionEnabled:

+parameter

+parameter

+parameter

min = 0

FlsDevErrorDetect: EcucBooleanParamDef

FlsBaseAddress: EcucIntegerParamDef

EcucBooleanParamDef defaultValue = false

FlsCancelApi: EcucBooleanParamDef

FlsSetModeApi: EcucBooleanParamDef

FlsGetJobResultApi: EcucBooleanParamDef

FlsBlankCheckApi: EcucBooleanParamDef

FlsEraseVerificationEnabled: EcucBooleanParamDef

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

FlsEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+destination

min = 0 max = 4294967295

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

**Figure 10.1: Configuration of the Fls**

48 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

+parameter

defaultValue = false FlsUseInterrupts:

+parameter

FlsAcLoadOnJobStart: max = 4294967295

+parameter

+parameter

+parameter

+parameter

Fls: EcucModuleDef upperMultiplicity = \* lowerMultiplicity = 0

FlsGeneral: EcucParamConfContainerDef

FlsConfigSet: EcucParamConfContainerDef

+container

+container

+container

FlsPublishedInformation: EcucParamConfContainerDef

<span id="page-48-0"></span>**10.2.2 FlsGeneral**

**Configuration Parameters**

**SWS Item [ECUC\_Fls\_00172]**

**SWS Item [ECUC\_Fls\_00284] Parameter Name** FlsAcLoadOnJobStart

**Type** EcucBooleanParamDef

**Description** Container for general parameters of the flash driver. These parameters are always

**Description** The flash driver shall load the flash access code to RAM whenever an erase or write

**Link time** –

**Post-build time** –

**Description** The flash memory start address (see also SWS\_Fls\_00208 and SWS\_Fls\_00209).

**Link time** –

**Post-build time** –

5

49 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

**Description** Compile switch to enable/disable the Fls\_BlankCheck function.

access code not loaded to / unloaded from RAM at all.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-48-2"></span>job is started and unload (overwrite) it after that job has been finished or canceled. true: Flash access code loaded on job start / unloaded on job end or error. false: Flash

<span id="page-48-1"></span>This parameter defines the lower boundary for read / write / erase and compare jobs.

true: API supported / function provided. false: API not supported / function not provided

<span id="page-48-3"></span>pre-compile.

**Container Name** FlsGeneral **Parent Container** [Fls](#page-46-4)

**Parent Container** [FlsGeneral](#page-48-3)

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fls\_00319] Parameter Name** FlsBlankCheckApi **Parent Container** [FlsGeneral](#page-48-3)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fls\_00169] Parameter Name** FlsBaseAddress **Parent Container** [FlsGeneral](#page-48-3)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

4

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

5

50 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

**Description** Compile switch to enable and disable the Fls\_Compare function.

**Description** Compile switch to enable and disable the Fls\_Cancel function.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-49-0"></span>true: API supported / function provided. false: API not supported / function not provided

<span id="page-49-1"></span>true: API supported / function provided. false: API not supported / function not provided

**Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fls\_00287] Parameter Name** FlsDevErrorDetect **Parent Container** [FlsGeneral](#page-48-3)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fls\_00286] Parameter Name** FlsCompareApi **Parent Container** [FlsGeneral](#page-48-3)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fls\_00285] Parameter Name** FlsCancelApi **Parent Container** [FlsGeneral](#page-48-3)

**Type** EcucBooleanParamDef

**Value Configuration Class**

<span id="page-50-0"></span>4

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-50-1"></span>true: memory region is checked to be erased. false: memory region is not checked to

<span id="page-50-2"></span>true: API supported / function provided. false: API not supported / function not provided

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Compile switch to enable and disable the Fls\_GetJobResult function.

**Link time** –

**Post-build time** –

51 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 254 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [FlsGeneral](#page-48-3)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FlsGeneral](#page-48-3)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Fls\_00289] Parameter Name** FlsGetJobResultApi

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_Fls\_00321] Parameter Name** FlsEraseVerificationEnabled

**Type** EcucBooleanParamDef

**Description** Compile switch to enable erase verification.

be erased.

**SWS Item [ECUC\_Fls\_00288] Parameter Name** FlsDriverIndex **Parent Container** [FlsGeneral](#page-48-3)

**Description** Index of the driver, used by FEE.

**SWS Item [ECUC\_Fls\_00290] Parameter Name** FlsGetStatusApi **Parent Container** [FlsGeneral](#page-48-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FlsGeneral](#page-48-3)

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FlsGeneral](#page-48-3)

**SWS Item [ECUC\_Fls\_00322]**

**Parameter Name** FlsTimeoutSupervisionEnabled

**Value Configuration Class**

**SWS Item [ECUC\_Fls\_00291] Parameter Name** FlsSetModeApi **Parent Container** [FlsGeneral](#page-48-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**SWS Item [ECUC\_Fls\_00306] Parameter Name** FlsMainFunctionPeriod

**Type** EcucFloatParamDef

**Value Configuration Class**

**Description** Compile switch to enable and disable the Fls\_GetStatus function.

<span id="page-51-1"></span>true: API supported / function provided. false: API not supported / function not provided

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-51-0"></span>5

52 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

dependency: Only relevant if deadline monitoring for internal functionality has to be

true: API supported / function provided. false: API not supported / function not provided

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Compile switch to enable and disable the Fls\_SetMode function.

<span id="page-51-2"></span>done in software (e.g. erase / write timings)

**Description** Cycle time of calls of the flash driver's main function (in seconds).

4

supervision for read/erase/write/compare jobs disabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Only available if supported by underlying flash hardware

**Link time** –

**Post-build time** –

**Description** The total amount of flash memory in bytes (see also SWS\_Fls\_00208 and SWS\_

for read / write / erase and compare jobs.

**Link time** –

**Post-build time** –

**Description** Job processing triggered by hardware interrupt. true: Job processing triggered by

**Link time** –

**Post-build time** –

53 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

flash operations.

true: timeout supervision for read/erase/write/compare jobs enabled. false: timeout

This parameter in conjunction with FLS\_BASE\_ADDRESS defines the upper boundary

<span id="page-52-1"></span>interrupt (hardware controlled). false: Job processing not triggered by interrupt (software controlled) or the underlying hardware does not support interrupt mode for

**Description** Compile switch to enable timeout supervision.

<span id="page-52-0"></span>Fls\_00209).

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fls\_00292] Parameter Name** FlsUseInterrupts **Parent Container** [FlsGeneral](#page-48-3)

**Type** EcucBooleanParamDef

**Value Configuration Class**

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fls\_00170] Parameter Name** FlsTotalSize **Parent Container** [FlsGeneral](#page-48-3)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_Fls\_00293] Parameter Name** FlsVersionInfoApi **Parent Container** [FlsGeneral](#page-48-3)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FlsGeneral](#page-48-3)

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Fls\_00323] Parameter Name** FlsEcucPartitionRef **Parent Container** [FlsGeneral](#page-48-3)

**Type** Reference to EcucPartition

**SWS Item [ECUC\_Fls\_00320] Parameter Name** FlsWriteVerificationEnabled

**Type** EcucBooleanParamDef

**Description** Compile switch to enable write verification.

directly after write.

this partition.

**Description** Pre-processor switch to enable / disable the API to read out the modules version

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

54 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

**Description** Maps the Flash driver to zero or one ECUC partition to make the driver API available in

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

true: Version info API enabled. false: Version info API disabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-53-0"></span>true: written data is compared directly after write. false: written date is not compared

information.

<span id="page-54-0"></span>**10.2.3 FlsConfigSet**

**Configuration Parameters**

**Parent Container** [Fls](#page-46-4)

**SWS Item [ECUC\_Fls\_00174] Container Name** FlsConfigSet

**SWS Item [ECUC\_Fls\_00270]**

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parameter Name** FlsAcErase **Parent Container** [FlsConfigSet](#page-54-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** FlsAcWrite **Parent Container** [FlsConfigSet](#page-54-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fls\_00318] Parameter Name** FlsDefaultMode **Parent Container** [FlsConfigSet](#page-54-1)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**SWS Item [ECUC\_Fls\_00305]**

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Value Configuration Class**

**Description** Container for runtime configuration parameters of the flash driver.

<span id="page-54-1"></span>Implementation Type: Fls\_ConfigType.

**Description** Address offset in RAM to which the erase flash access code shall be loaded. Used as function pointer to access the erase flash access code.

**Link time** –

**Description** Address offset in RAM to which the write flash access code shall be loaded. Used as function pointer to access the write flash access code.

**Link time** –

**Description** This parameter is the default FLS device mode after initialization. Implementation Type:

**Range** MEMIF\_MODE\_FAST The driver is working in fast mode (fast read

5

55 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

MemIf\_ModeType.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

access / SPI burst access).

<span id="page-55-1"></span>4

**Link time** –

**Description** Mapped to the job end notification routine provided by some upper layer module,

**Link time** –

**Link time** –

**Description** Mapped to the job error notification routine provided by some upper layer module,

**Link time** –

**Link time** –

56 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

typically the Fee module.

typically the Fee module.

**Default value** [MEMIF\\_MODE\\_SLOW](#page-55-1)

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [FlsConfigSet](#page-54-1)

**Scope / Dependency** scope: local

**Parent Container** [FlsConfigSet](#page-54-1)

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Fls\_00274] Parameter Name** FlsJobErrorNotification

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** true **Post-Build Variant Value** true

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Fls\_00307] Parameter Name** FlsJobEndNotification

**Type** EcucFunctionNameDef

**Value Configuration Class**

MEMIF\_MODE\_SLOW The driver is working in slow mode.

**Pre-compile time** X VARIANT-PRE-COMPILE

<span id="page-55-0"></span>**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD **Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**SWS Item [ECUC\_Fls\_00275] Parameter Name** FlsMaxReadFastMode

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** The maximum number of bytes to read or compare in one cycle of the flash driver's job

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: The minimum number might depend on the underlying flash device or communication driver, e.g. if the access to an external flash device is done via SPI and

dependency: The minimum number might depend on the underlying flash device or communication driver, e.g. if the access to an external flash device is done via SPI and

processing function in fast mode.

**Link time** –

the minimum transfer size on SPI is four bytes.

**Description** The maximum number of bytes to read or compare in one cycle of the flash driver's job

processing function in normal mode.

**Link time** –

<span id="page-56-0"></span>the minimum transfer size on SPI is four bytes.

**Description** The maximum number of bytes to write in one cycle of the flash driver's job processing

**Link time** –

5

57 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

function in fast mode.

**Parent Container** [FlsConfigSet](#page-54-1)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fls\_00276] Parameter Name** FlsMaxReadNormalMode

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parent Container** [FlsConfigSet](#page-54-1)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fls\_00277] Parameter Name** FlsMaxWriteFastMode

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parent Container** [FlsConfigSet](#page-54-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Value Configuration Class**

4

**Description** The maximum number of bytes to write in one cycle of the flash driver's job processing

<span id="page-57-1"></span>depends on the underlying flash device.

**Link time** –

function in normal mode.

underlying flash device.

**Description** Erase/write protection settings. Only relevant if supported by hardware.

**Link time** –

dependency: Only relevant if supported by hardware.

[FlsExternalDriver](#page-59-2) 0..1 This container is present for external Flash drivers only. Internal

<span id="page-57-0"></span>**[SWS\_Fls\_00352]** dThe table above specifies the parameters that shall be located in an external data structure of type [Fls\\_ConfigType](#page-21-9).c*[\(SRS\\_BSW\\_00438,](#page-13-15) [SRS\\_-](#page-13-16)*

58 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

dependency: FLS182: This value has to correspond to the settings in FLS\_PAGE\_ LIST. The minimum number is defined by the size of one flash page and therefore

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

Flash drivers do not use the parameter listed in this container,

hence its multiplicity is 0 for internal drivers.

dependency: This value has to correspond to the settings in FLS\_PAGE\_LIST. The minimum number is defined by the size of one flash page and therefore depends on the

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fls\_00278] Parameter Name** FlsMaxWriteNormalMode

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parent Container** [FlsConfigSet](#page-54-1)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fls\_00279] Parameter Name** FlsProtection **Parent Container** [FlsConfigSet](#page-54-1)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

[FlsSectorList](#page-59-3) 1 List of flashable sectors and pages.

**Value Configuration Class**

**Included Containers**

*[BSW\\_00388\)](#page-13-16)*

**Value Configuration Class**

<span id="page-58-0"></span>**[SWS\_Fls\_00353]** dThe organization and location of the data structure [Fls\\_Config-](#page-21-9)

<span id="page-58-1"></span>**[SWS\_Fls\_00355]** dHardware or implementation specific parameters can be added to

FlsProtection: EcucIntegerParamDef

FlsMaxWriteNormalMode: EcucIntegerParamDef

FlsMaxReadNormalMode: EcucIntegerParamDef

FlsSectorList: EcucParamConfContainerDef

FlsExternalDriver: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 10.2: Runtime Configuration Parameters**

59 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

FlsJobEndNotification: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

max = 4294967295 FlsAcWrite:

+subContainer

+reference

+parameter

+parameter

FlsAcErase: EcucIntegerParamDef

FlsDefaultMode: EcucEnumerationParamDef defaultValue = MEMIF\_MODE\_SLOW

min = 0

+parameter

+parameter

+subContainer

+subContainer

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

+parameter

+parameter

min = 0 max = 4294967295

min = 0 max = 4294967295

min = 0 max = 4294967295

[Type](#page-21-9) shall be up to the implementer.c*[\(SRS\\_BSW\\_00438\)](#page-13-15)*

+parameter

+parameter

+parameter

+parameter

[Fls\\_ConfigType](#page-21-9) if necessary.c*[\(SRS\\_BSW\\_00438\)](#page-13-15)*

FlsConfigSet: EcucParamConfContainerDef

<span id="page-59-0"></span>**10.2.4 FlsExternalDriver**

**Configuration Parameters**

**Multiplicity** 1..\*

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fls\_00201] Container Name** FlsSectorList **Parent Container** [FlsConfigSet](#page-54-1)

**Description** List of flashable sectors and pages.

**Container Name Multiplicity Scope / Dependency**

[FlsSector](#page-60-2) 1..\* Configuration description of a flashable sector

60 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

<span id="page-59-1"></span>**10.2.5 FlsSectorList**

**Configuration Parameters**

**Included Containers**

**SWS Item [ECUC\_Fls\_00316] Container Name** FlsExternalDriver **Parent Container** [FlsConfigSet](#page-54-1)

**SWS Item [ECUC\_Fls\_00317] Parameter Name** FlsSpiReference **Parent Container** [FlsExternalDriver](#page-59-2)

**Description** This container is present for external Flash drivers only. Internal Flash drivers do not

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

<span id="page-59-3"></span>**Post-build time** –

**Description** Reference to SPI sequence (required for external Flash drivers).

**Type** Symbolic name reference to SpiSequence

<span id="page-59-2"></span>use the parameter listed in this container, hence its multiplicity is 0 for internal drivers.

<span id="page-60-0"></span>**10.2.6 FlsSector**

**Configuration Parameters**

**SWS Item [ECUC\_Fls\_00202]**

**SWS Item [ECUC\_Fls\_00280] Parameter Name** FlsNumberOfSectors

**Type** EcucIntegerParamDef

**Description** Configuration description of a flashable sector

**Description** Number of continuous sectors with identical values for FlsSectorSize and FlsPageSize.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: The sector size has to be an integer multiple of the page size.

**Link time** –

<span id="page-60-1"></span>**Post-build time** –

Implementation Type: Fls\_LengthType.

**Link time** –

**Post-build time** –

Implementation Type: Fls\_LengthType.

5

61 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-60-2"></span>The parameter FlsSectorStartAddress denotes the start address of the first sector.

**Container Name** FlsSector **Parent Container** [FlsSectorList](#page-59-3)

**Parent Container** [FlsSector](#page-60-2)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fls\_00281] Parameter Name** FlsPageSize **Parent Container** [FlsSector](#page-60-2)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** Size of one page of this sector.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fls\_00282] Parameter Name** FlsSectorSize **Parent Container** [FlsSector](#page-60-2) **Description** Size of this sector.

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Value Configuration Class**

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

Implementation Type: Fls\_AddressType.

**Link time** –

**Post-build time** –

FlsSector: EcucParamConfContainerDef

upperMultiplicity = \* lowerMultiplicity = 1

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

+parameter

+parameter

**Figure 10.3: Sector Parameters**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral [\[4\]](#page-9-6).

62 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

+parameter

+parameter

FlsSectorStartaddress: EcucIntegerParamDef

min = 0 max = 4294967295 FlsSectorSize: EcucIntegerParamDef

min = 0 max = 4294967295 FlsPageSize: EcucIntegerParamDef

min = 0 max = 4294967295 FlsNumberOfSectors: EcucIntegerParamDef

min = 0 max = 65535

dependency: The sector size has to be an integer multiple of the page size.

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FlsSector](#page-60-2)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-61-0"></span>**10.3 Published Information**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Fls\_00283] Parameter Name** FlsSectorStartaddress

**Description** Start address of this sector.

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Value Configuration Class**

**SWS Item [ECUC\_Fls\_00178] Container Name** FlsPublishedInformation

**SWS Item [ECUC\_Fls\_00294] Parameter Name** FlsAcLocationErase **Parent Container** [FlsPublishedInformation](#page-62-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** Additional published parameters not covered by CommonPublishedInformation

**Description** Position in RAM, to which the erase flash access code has to be loaded. Only relevant

**Description** Position in RAM, to which the write flash access code has to be loaded. Only relevant if

therefore the RAM position can be freely configured.

that therefore the RAM position can be freely configured.

Note that these parameters do not have any configuration class setting, since they are

if the erase flash access code is not position independent. If this information is not provided it is assumed that the erase flash access code is position independent and

the write flash access code is not position independent. If this information is not provided it is assumed that the write flash access code is position independent and that

<span id="page-62-0"></span>container.

published information.

**Value Configuration Class Published Information** X All Variants

**Value Configuration Class Published Information** X All Variants

**Description** Number of bytes in RAM needed for the erase flash access code.

**Value Configuration Class Published Information** X All Variants

63 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

**Parent Container** [Fls](#page-46-4)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fls\_00296] Parameter Name** FlsAcSizeErase **Parent Container** [FlsPublishedInformation](#page-62-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fls\_00295] Parameter Name** FlsAcLocationWrite **Parent Container** [FlsPublishedInformation](#page-62-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Configuration Parameters**

**SWS Item [ECUC\_Fls\_00297] Parameter Name** FlsAcSizeWrite

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Regular Expression** – **Post-Build Variant Value** false

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

<span id="page-63-1"></span><span id="page-63-0"></span>**SWS Item [ECUC\_Fls\_00298] Parameter Name** FlsEraseTime

**Type** EcucFloatParamDef

**SWS Item [ECUC\_Fls\_00300] Parameter Name** FlsExpectedHwId **Parent Container** [FlsPublishedInformation](#page-62-0)

**Type** EcucStringParamDef

**Scope / Dependency** scope: local

**Parent Container** [FlsPublishedInformation](#page-62-0)

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fls\_00299] Parameter Name** FlsErasedValue **Parent Container** [FlsPublishedInformation](#page-62-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Parent Container** [FlsPublishedInformation](#page-62-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** Number of bytes in RAM needed for the write flash access code.

**Value Configuration Class Published Information** X All Variants

**Value Configuration Class Published Information** X All Variants

**Description** Maximum time to erase one complete flash sector.

**Value Configuration Class Published Information** X All Variants

**Value Configuration Class Published Information** X All Variants

**Description** Unique identifier of the hardware device that is expected by this driver (the device for

64 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

which this driver has been implemented). Only relevant for external flash drivers.

**Description** The contents of an erased flash memory cell.

**SWS Item [ECUC\_Fls\_00198] Parameter Name** FlsSpecifiedEraseCycles **Parent Container** [FlsPublishedInformation](#page-62-0)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**No Included Containers**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fls\_00301] Parameter Name** FlsWriteTime

**Type** EcucFloatParamDef

**Parent Container** [FlsPublishedInformation](#page-62-0)

sheet).

<span id="page-64-0"></span>list above).

**Value Configuration Class Published Information** X All Variants

**Description** Maximum time to program one complete flash page.

**Value Configuration Class Published Information** X All Variants

65 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

**Description** Number of erase cycles specified for the flash device (usually given in the device data

-40◦C .. +125◦C can be guaranteed shall be given.

If the number of specified erase cycles depends on the operating environment (temperature, voltage, ...) during reprogramming of the flash device, the minimum number for which a data retention of at least 15 years over the temperature range from

Note: If there are different numbers of specified erase cycles for different flash sectors of the device this parameter has to be extended to a parameter list (similar to the sector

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

66 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

max = 4294967295 FlsEraseTime:

+parameter

max = INF FlsAcSizeErase:

FlsAcSizeWrite: max = 4294967295

+parameter

FlsAcLocationWrite: max = 4294967295

+parameter

+parameter

min = 0

+parameter

+parameter

+parameter

+parameter

+parameter

min = 0

min = 0 max = 4294967295

min = 0 max = 4294967295

min = 0 max = 4294967295

<span id="page-66-1"></span>**A Not applicable requirements**

<span id="page-66-0"></span>**[SWS\_Fls\_NA\_00366]** dThese requirements are not applicable to this specification.c*(SRS\_BSW\_00344, SRS\_BSW\_00170, SRS\_BSW\_00398, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_- BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_- BSW\_00433, SRS\_BSW\_00336, [SRS\\_BSW\\_00339,](#page-13-12) SRS\_BSW\_00422, SRS\_- BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_- BSW\_00415, SRS\_BSW\_00342, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_- BSW\_00300, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00314, SRS\_- BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_- BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00304, SRS\_BSW\_00378, SRS\_- BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00359, SRS\_- BSW\_00360, SRS\_BSW\_00330, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_- BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321, SRS\_- BSW\_00341, SRS\_BSW\_00334, SRS\_SPAL\_12267, SRS\_SPAL\_12163, SRS\_- SPAL\_12462, SRS\_SPAL\_12463, SRS\_SPAL\_12069, SRS\_SPAL\_12063, SRS\_-*

*SPAL\_12064, SRS\_SPAL\_12067, SRS\_SPAL\_12078, SRS\_Fls\_12149)*

67 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver

<span id="page-67-0"></span>**B Change history of AUTOSAR traceable items**

**TOSAR Release R23-11**

none

<span id="page-67-2"></span>**B.1.1 Added Specification Items in R23-11**

<span id="page-67-3"></span>**B.1.2 Changed Specification Items in R23-11**

[\[SWS\\_Fls\\_00250\]](#page-24-5) Definition of API function Fls\_Erase [\[SWS\\_Fls\\_00251\]](#page-25-3) Definition of API function Fls\_Write [\[SWS\\_Fls\\_00253\]](#page-28-7) Definition of API function Fls\_GetStatus [\[SWS\\_Fls\\_00254\]](#page-29-5) Definition of API function Fls\_GetJobResult

[\[SWS\\_Fls\\_00256\]](#page-29-6) Definition of API function Fls\_Read [\[SWS\\_Fls\\_00257\]](#page-31-5) Definition of API function Fls\_Compare

[\[SWS\\_Fls\\_00368\]](#page-21-6) Definition of datatype Fls\_ConfigType [\[SWS\\_Fls\\_00369\]](#page-21-7) Definition of datatype Fls\_AddressType [\[SWS\\_Fls\\_00370\]](#page-22-4) Definition of datatype Fls\_LengthType [\[SWS\\_Fls\\_00371\]](#page-34-2) Definition of API function Fls\_BlankCheck

<span id="page-67-4"></span>**B.1.3 Deleted Specification Items in R23-11**

[\[SWS\\_Fls\\_00248\]](#page-21-5) Definition of imported datatypes of module Fls

[\[SWS\\_Fls\\_00260\]](#page-40-5) Definition of mandatory interfaces in module Fls [\[SWS\\_Fls\\_00261\]](#page-40-7) Definition of optional interfaces in module Fls

**Number Heading**

[\[SWS\\_Fls\\_NA\\_-](#page-66-0)

[00366\]](#page-66-0)

none

<span id="page-67-1"></span>**B.1 Traceable item history of this document according to AU-**

**Table B.1: Changed Specification Items in R23-11**

68 of 68 Document ID 25: AUTOSAR\_CP\_SWS\_FlashDriver