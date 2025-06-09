InitBlockCallback and ROM block

NVM\_E\_PARAM\_BLOCK\_TYPE

NvM partitioning for multi-core

NVM\_E\_WRITE\_PROTECTED Port Prototypes are generated for

Changed Document Status from

Removed NvM\_GetActiveService

 Remove EcuMfixed completely Changed single and multi block

minor corrections / clarifications /

Correction for write protection and

NvMWriteBlockOnce blocks Clarification regarding implicit recovery of dataset blocks minor corrections / clarifications /

editorial changes; For details please refer to the ChangeDocumentation

editorial changes; For details please refer to the ChangeDocumentation

are mutually exclusive Removal for DET error

Changes related to

block only if needed

Final to published

erase requests for

API

callbacks

1 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**Document Change History**

**Document Title** Specification of NVRAM

Manager

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

2020-11-30 R20-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 33

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

 Added NvM\_FirstInitAll and NvM\_GetActiveService

 NvM\_SetRamBlockStatus works also for explicit synchronization

The interaction between NvM and

restoring default data for blocks and

MEMIF\_BLOCK\_INVALID job result Added additional information related to the block states in chapter 7.2.2.14 and related subchapters

NvM\_ValidateAll function prototypes

Debugging support marked as

Detailed pass/fail conditions for

Updated return values for Init and

 Removed job postpone in case of explicit synchronization failed after

configured number of retries Updated Service Interfaces tables Renamed configuration parameter NvMRamBlockHeaderInclude to

NvMBlockHeaderInclude

Editorial changes

Added the NvM\_ValidateAll

SingleBlock callbacks Other small clarifications

Other small clarifications and

Clarified behavior related to

functionalities

BswM is clarified.

for handling of

Updated NvM\_Init and

production errors

functionality

blocks

updates.

obsolete

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

NvMRamBlockHeaderInclude and

NvMWriteVerificationDataSize and

NvMMainFunctionPeriod configuration parameters

NvMNvramBlockIdentifier

Other small clarifications in

Removed chapter(s) on change

 Added NvM\_ReadPRAMBlock, NvM\_WritePRAMBlock and

 Production Errors and Extended Production Errors classification

synchronization mechanism

 Modeling of Services: introduction of formal descriptions of service

NvmSetRamBlockStatus API, Init callback, handling of redundant blocks,queue sizes and usage of

Reworked according to the new

Clarifications for explicit

NvM\_RestorePRAMBlockDefaults

Corrected bugs for

parameters

requirement Editorial changes

documentation

APIs

interfaces

Changes regarding

MemoryMapping

SWS\_BSWGeneral

NvM\_CancelJobs API,

**Document Change History**

Added

**Date Release Changed by Change Description**

Administration

Release Management

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

3 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

 Added NvM\_CancelJobs behaviour Added NvM and BswM interaction Added NvM\_SetBlockLockStatus API functional description

Corrected inconsistency between C-

Updated configuration parameters

 References to DEM for production errors, new config container NvmDemEventParameterRefs NvMMaxNoOfWriteRetries renamed to NvMMaxNumOfWriteRetries Note in chapter 7.1.4.5 completed Null pointer handling changed Chapter "Version check" updated

NVM\_E\_PARAM\_POINTER

NvMMainFunctionCycleTime

added, some ranges corrected Behavior specified when NVRAM block ID 1 shall be written

 Handling of single-block callbacks during asynchronous multi-block

Some minor changes, typos

moved, NvMSelectBlockForWriteAll

interface and port interface

Updated Include structure

description and range

shutdown

New DET error

Chapter 10 updated,

Chapter 12 updated

specified.

corrected

 Behavior specified to prevent possible loss of data during

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

4 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

The following features had impact

 The following major features were necessary to implement these

buffered read/write-operations

specified more precisely. The NVRAM Manager doesn't

Small layout adaptations made

AUTOSAR service description

Reentrancy of callback functions

 Details regarding memory hardware abstraction addressing scheme

block IDs any longer. Document meta information

Legal disclaimer revised

added in chapter 11

 Legal disclaimer revised "Advice for users" revised "Revision Information" added

extended

specified

added

Improvements are incorporated. Requirement IDs for configuration parameters (chapter 10) added. Management of the RAM block state

support non-sequential NVRAM

Legal disclaimer revised

Technical Office SWS

on this document: Debugging concept Error handler concept Memory related concepts

Static Block Id Check

Write Verification

concepts:

Read Retry

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

5 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

 Document structure adapted to common Release 2.0 SWS

 Major changes in chapter 10 Structure of document changed

Template.

Initial release

partly

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

6 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

7 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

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

9.1.4 NvM\_SetBlockProtection [.......................................................................163](#page-162-1) 9.1.5 [NvM\\_GetErrorStatus..............................................................................163](#page-162-2) 9.1.6 [NvM\\_GetVersionInfo..............................................................................164](#page-163-0) 9.2 Asynchronous calls [................................................................................165](#page-164-0) 9.2.1 [Asynchronous call with polling...............................................................165](#page-164-1) 9.2.2 Asynchronous call with callback [............................................................166](#page-165-0) 9.2.3 [Cancellation of a Multi Block Request](#page-166-0) ...................................................167 9.2.4 BswM Interraction [..................................................................................168](#page-167-0) 10 [Configuration specification](#page-171-0) 172 10.1 [How to read this chapter........................................................................172](#page-171-1) 10.2 [Containers and configuration parameters](#page-171-2) .............................................172 10.2.1 NvM [........................................................................................................173](#page-172-0) 10.2.2 NvMCommon [.........................................................................................173](#page-172-1) 10.2.3 [NvMBlockDescriptor...............................................................................180](#page-179-0) 10.2.4 NvMInitBlockCallback [............................................................................194](#page-193-0) 10.2.5 NvMSingleBlockCallback [.......................................................................194](#page-193-1) 10.2.6 [NvMTargetBlockReference....................................................................195](#page-194-0) 10.2.7 [NvMEaRef..............................................................................................196](#page-195-0) 10.2.8 NvMFeeRef [............................................................................................196](#page-195-1) 10.2.9 [NvmDemEventParameterRefs...............................................................196](#page-195-2) 10.2.10 [NvMBlockCiphering.........................................................................199](#page-198-0) 10.3 Common configuration options [..............................................................201](#page-200-0) 10.4 Published parameters [............................................................................201](#page-200-1) 11 [Not applicable requirements](#page-201-0) 202

9 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

[Figure 1: Memory Structure of Different Block Types](#page-9-1) 10 [Figure 2: Logical Structure of Different Block Types](#page-10-0) 11 [Figure 4: NVRAM Manager interactions overview](#page-24-4) 25 [Figure 5: NV Block layout](#page-26-1) 27 [Figure 6: RAM Block layout](#page-27-0) 28 [Figure 7: ROM block layout](#page-28-0) 29 [Figure 8: NV block layout with Static Block ID enabled](#page-29-0) 30 [Figure 9: Redundant NVRAM Block layout](#page-32-0) 33 [Figure 10: Dataset NVRAM block layout](#page-34-0) 35 [Figure 11: RAM Block States](#page-47-0) 48 [Figure 12: UML sequence diagram NvM\\_Init](#page-161-4) 162 [Figure 13: UML sequence diagram NvM\\_SetDataIndex](#page-161-5) 162 [Figure 14: UML sequence diagram NvM\\_GetDataIndex](#page-162-3) 163 [Figure 15: UML sequence diagram NvM\\_SetBlockProtection](#page-162-4) 163 [Figure 16: UML sequence diagram NvM\\_GetErrorStatus](#page-162-5) 163 [Figure 17: UML sequence diagram NvM\\_GetVersionInfo](#page-163-1) 164 [Figure 18: UML sequence diagram](#page-164-2) for asynchronous call with polling 165 [Figure 19: UML sequence diagram for asynchronous call with callback](#page-165-1) 166 [Figure 20: UML sequence diagram for cancellation of asynchronous call](#page-166-1) 167

**Figures**

10 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

<span id="page-9-0"></span>**1 Introduction and functional overview**

EEPROM and/or a FLASH EEPROM emulation device.

picture:

-

AUTOSAR Basic Software module NVRAM Manager (NvM).

This specification describes the functionality, API and the configuration of the

the management and the maintenance of NV data (init/read/write/control). The relationship between the different blocks can be visualized in the following

The NvM module shall provide services to ensure the data storage and maintenance of NV (non volatile) data according to their individual requirements in an automotive environment. The NvM module shall be able to administrate the NV data of an

The NvM module shall provide the required synchronous/asynchronous services for

<span id="page-9-1"></span>**Figure 1: Memory Structure of Different Block Types**

11 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**NV Block RAM Block ROM Block Administrativ e Block**

<span id="page-10-0"></span>**Figure 2: Logical Structure of Different Block Types**

«realize» «realize» «realize» «realize»

«abstract» **NVRAM Block**

**constraints** {exact composition depends on Management type} {handling depends on Block Management Type}

- Block Management Type:

«user data» **NV Data**

**Basic Storage Object**

**id Component Model**

12 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

<span id="page-11-0"></span>**2 Acronyms and abbreviations**

**Abbreviation/ Acronym: Description:**

Acronyms and abbreviations, which have a local scope and therefore are not

Basic Storage Object A "Basic Storage Object" is the smallest entity of a

NVRAM Block The "NVRAM Block" is the entire structure, which is

RAM Block The "RAM Block" is a "Basic Storage Object". It represents

ROM Block The "ROM Block" is a "Basic Storage Object". It represents

See [\[SWS\\_NvM\\_00126\]](#page-27-1)

Block".[\[SWS\\_NvM\\_00020\]](#page-28-1) NV Block The "NV Block" is a "Basic Storage Object". It represents

Block". [\[SWS\\_NvM\\_00125\]](#page-26-2) NV Block Header Additional information included in the NV Block if the

Administrative Block The "Administrative Block" is a "Basic Storage Object". It

DET Default Error Tracer – module to which development errors

DEM Diagnostic Event Manager – module to which production relevant errors are reported

are reported.

NV Non volatile

FEE Flash EEPROM Emulation

EA EEPROM Abstraction FCFS First come first served

mechanism "Static Block ID" is enabled.

part of a "NVRAM Block". [\[SWS\\_NvM\\_00135\]](#page-29-1)

NV data The data to be stored in Non-Volatile memory. Block Management Type Type of the NVRAM Block. It depends on the

"NVRAM block". Several "Basic Storage Objects" can be used to build a NVRAM Block. A "Basic Storage Object" can reside in different memory locations (RAM/ROM/NV

needed to administrate and to store a block of NV data.

(configurable) individual composition of a NVRAM Block in chunks of different mandatory/optional Basic Storage

Objects and the subsequent handling of this NVRAM block.

the part of a "NVRAM Block" which resides in the RAM.

the part of a "NVRAM Block" which resides in the ROM.

The "ROM Block" is an optional part of a "NVRAM

the part of a "NVRAM Block" which resides in the NV

memory. The "NV Block" is a mandatory part of a "NVRAM

resides in RAM. The "Administrative Block" is a mandatory

contained in the AUTOSAR glossary, must appear in a local glossary.

memory).

13 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

<span id="page-12-0"></span>**3 Related documentation**

[1] List of Basic Software Modules

[2] Layered Software Architecture

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_MemoryServices.pdf

AUTOSAR\_SWS\_EEPROMAbstraction

AUTOSAR\_SWS\_FlashEEPROMEmulation

AUTOSAR\_SWS\_MemoryAbstractionInterface

AUTOSAR\_TPS\_SoftwareComponentTemplate

<span id="page-12-5"></span>[6] Specification of Flash EEPROM Emulation

<span id="page-12-3"></span>[7] Specification of Memory Abstraction Interface

AUTOSAR\_SWS\_MemoryMapping

[4] Requirements on Memory Services

<span id="page-12-4"></span>[5] Specification of EEPROM Abstraction

[8] Specification of Memory Mapping

AUTOSAR\_EXP\_VFB.pdf

[10] Software Component Template

[11] Specification of RTE Software AUTOSAR\_SWS\_RTE.pdf

[14] Specification of CRC Routines AUTOSAR\_SWS\_CRCLibrary

AUTOSAR\_SWS\_BSWGeneral.pdf

[12] Specification of ECU Configuration

AUTOSAR\_TPS\_ECUConfiguration.pdf

[13] Basic Software Module Description Template

<span id="page-12-2"></span>[15] General Specification of Basic Software Modules

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[9] Virtual Functional Bus

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

<span id="page-12-1"></span>**3.1 Input documents** 

14 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

AUTOSAR provides a General Specification on Basic Software modules [\[15\]](#page-12-2) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-13-0"></span>**3.2 Related specification**

BSW General), which is also valid for NVRAM Manager.

required specification for NVRAM Manager.

15 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

<span id="page-14-0"></span>**4 Constraints and assumptions**

<span id="page-14-2"></span>interpreted and handled by the application at least.

**4.2 Applicability to car domains**

called modules are executed; ...)

longer for blocks which need an en/decryption)

Limitations are given mainly by the finite number of "Block Management Types" and their individual treatment of NV data. These limits can be reduced by an enhanced user defined management information, which can be stored as a structured part of the real NV data. In this case the user defined management information has to be

The NvM can be configured to use functionality from other modules or integrator

compression of block data. It is the responsibility of the integrator to ensure that:

 the required **functionality is available** at the time NvM uses it (e.g. the called Csm is already initialized [or not yet de-initialized]; needed main functions in

 the required **time is available** (e.g. cryptographic algorithms may need some time and therefore the read/write functionality of the NvM may take much

code. Examples include the en/decryption of block data using Csm or the

<span id="page-14-1"></span>**4.1 Limitations**

<span id="page-14-3"></span>No restrictions.

**4.3 Conflicts**

16 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

<span id="page-15-0"></span>**5 Dependencies to other modules**

The include file structure shall be as follows:

**5.2 Memory abstraction modules**

<span id="page-15-5"></span>to be provided externally [ref. to ch. [8.1.4.2\]](#page-139-1).

**5.4 Capability of the underlying drivers**

<span id="page-15-4"></span>block device ID which is configured for each NVRAM block.

**5.1 File structure**

**5.3 CRC module**

a configured NVRAM device.

<span id="page-15-2"></span>**5.1.1 Header file structure**

<span id="page-15-1"></span>This section describes the relations to other modules within the basic software.

**[SWS\_NvM\_00554]** ⌈NvM module shall include NvM.h, Dem.h, MemIf.h. ⌋ ( )

<span id="page-15-3"></span>**[SWS\_NvM\_00691]** ⌈Only NvM.h shall be included by the upper layer. ⌋ ( )

The memory abstraction modules abstract the NvM module from the subordinated drivers which are hardware dependent. The memory abstraction modules provide a runtime translation of each block access initiated by the NvM module to select the corresponding driver functions which are unique for all configured EEPROM or FLASH storage devices. The memory abstraction module is chosen via the NVRAM

The NvM module uses CRC generation routines (8/16/32 bit) to check and to

generate CRC for NVRAM blocks as a configurable option. The CRC routines have

A set of underlying driver functions has to be provided for every configured NVRAM device as, for example, internal or external EEPROM or FLASH devices. The unique driver functions inside each set of driver functions are selected during runtime via a memory hardware abstraction module (see chapter 5.2). A set of driver functions has to include all the needed functions to write to, to read from or to maintain (e.g. erase)

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00464

SWS\_NvM\_00399, SWS\_NvM\_00400

17 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

<span id="page-16-0"></span>**6 Requirements traceability**

SRS\_BSW\_00005 Modules of the µC Abstraction

SRS\_BSW\_00006 The source code of software

dependent.

SRS\_BSW\_00009 All Basic SW Modules shall be

SRS\_BSW\_00010 The memory consumption of all

platforms.

SRS\_BSW\_00101 The Basic Software Module shall

SRS\_BSW\_00160 Configuration files of AUTOSAR

SRS\_BSW\_00161 The AUTOSAR Basic Software

software layers

abstraction layer

drivers or modules

API in the Basis-SW

SRS\_BSW\_00162 The AUTOSAR Basic Software

SRS\_BSW\_00164 The Implementation of interrupt

SRS\_BSW\_00168 SW components shall be tested

SRS\_BSW\_00170 The AUTOSAR SW Components

SRS\_BSW\_00172 The scheduling strategy that is

common standard.

SRS\_BSW\_00007 All Basic SW Modules written in C

**Requirement Description Satisfied by**

Layer (MCAL) may not have hard coded horizontal interfaces

modules above the µC Abstraction Layer (MCAL) shall not be processor and compiler

language shall conform to the MISRA C 2012 Standard.

documented according to a

Basic SW Modules shall be documented for a defined configuration for all supported

be able to initialize variables and

hardware in a separate initialization function

Basic SW module shall be readable for human beings

shall provide a hardware

service routines shall be done by the Operating System, complex

by a function defined in a common

shall provide information about their dependency from faults, signal qualities, driver demands

built inside the Basic Software Modules shall be compatible with

shall provide a microcontroller abstraction layer which provides a standardized interface to higher

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00027

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00468

SWS\_NvM\_00027, SWS\_NvM\_91004

18 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

SRS\_BSW\_00327 Error values naming convention SWS\_NvM\_00027, SWS\_NvM\_91004

the strategy used in the system

Modules shall use the following data types instead of native C

Modules shall be compiler and

Modules shall not define global data in their header files, but in

Modules shall indicate all global data with read-only purposes by explicitly assigning the const

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_NvM\_00744

separate the interrupt frame definition from the service routine

AUTOSAR Basic Software Modules shall be enumerated according specific rules

parameters for validity

Modules shall avoid the duplication of code

Modules shall check passed API

routines and functions that are running in interrupt context shall

instead of functions where source code is used and runtime is critical

strictly separate error and status

be specified if it is called from

interrupt context or not

platform independent

Modules shall only export information needed by other

SRS\_BSW\_00302 All AUTOSAR Basic Software

modules

SRS\_BSW\_00304 All AUTOSAR Basic Software

data types

SRS\_BSW\_00306 AUTOSAR Basic Software

SRS\_BSW\_00307 Global variables naming convention

SRS\_BSW\_00308 AUTOSAR Basic Software

the C file

SRS\_BSW\_00309 All AUTOSAR Basic Software

keyword

SRS\_BSW\_00314 All internal driver modules shall

SRS\_BSW\_00323 All AUTOSAR Basic Software

SRS\_BSW\_00325 The runtime of interrupt service

be kept short

SRS\_BSW\_00328 All AUTOSAR Basic Software

SRS\_BSW\_00330 It shall be allowed to use macros

SRS\_BSW\_00331 All Basic Software Modules shall

information

SRS\_BSW\_00333 For each callback function it shall

SRS\_BSW\_00321 The version numbers of

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_91004

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00468

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00464

SWS\_NvM\_00744

19 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

SRS\_BSW\_00334 All Basic Software Modules shall

the meta data

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00337 Classification of development errors

SRS\_BSW\_00341 Module documentation shall

SRS\_BSW\_00342 It shall be possible to create an

even mixed

SRS\_BSW\_00343 The unit of time for specification

SRS\_BSW\_00344 BSW Modules shall support linktime configuration

SRS\_BSW\_00347 A Naming seperation of different

SRS\_BSW\_00348 All AUTOSAR standard types and

single type header

header file

SRS\_BSW\_00353 All integer type definitions of

SRS\_BSW\_00360 AUTOSAR Basic Software

SRS\_BSW\_00361 All mappings of not standardized

SRS\_BSW\_00371 The passing of function pointers

SRS\_BSW\_00373 The main processing function of

SRS\_BSW\_00375 Basic Software Modules shall

Modules

in place

physical time unit

provide an XML file that contains

SRS\_BSW\_00335 Status values naming convention SWS\_NvM\_00744

contains all needed informations

AUTOSAR ECU out of modules provided as source code and modules provided as object code,

and configuration of Basic SW modules shall be preferably in

instances of BSW drivers shall be

target and compiler specific scope shall be placed and organized in a

Modules callback functions are allowed to have parameters

keywords of compiler specific scope shall be placed and organized in a compiler specific type and keyword header

as API parameter is forbidden for all AUTOSAR Basic Software

each AUTOSAR Basic Software Module shall be named according

SRS\_BSW\_00378 AUTOSAR shall provide a SWS\_NvM\_00744

the defined convention

report wake-up reasons

constants shall be placed and organized in a standard type

SWS\_NvM\_00465, SWS\_NvM\_00466

SWS\_NvM\_00465, SWS\_NvM\_00466

SWS\_NvM\_00027, SWS\_NvM\_91004

SWS\_NvM\_00027, SWS\_NvM\_00399, SWS\_NvM\_00400, SWS\_NvM\_91004

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00447

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

20 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

boolean type

specifications shall specify which other configuration files from other modules they use at least in the

specifications shall specify at least in the description which other

configuration for detecting an error

achieved on object code basis in the stage after compiling and

a separate segment and shall be

multiple sets of parameters after code has been loaded and started

a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is

SRS\_BSW\_00412 - SWS\_NvM\_00744

to a configuration structure as

exclusively for one module shall be separated into a dedicated

initialized shall be configurable

SW-C shall report error events only after the DEM is fully

information is done within the

interfaces shall be describable

multiple configuration sets

SRS\_BSW\_00385 List possible error notifications SWS\_NvM\_00027, SWS\_NvM\_91004

SRS\_BSW\_00383 The Basic Software Module

description

modules they require

SRS\_BSW\_00384 The Basic Software Module

SRS\_BSW\_00386 The BSW shall specify the

SRS\_BSW\_00398 The link-time configuration is

before linking

SRS\_BSW\_00399 Parameter-sets shall be located in

SRS\_BSW\_00400 Parameter shall be selected from

SRS\_BSW\_00404 BSW Modules shall support postbuild configuration

SRS\_BSW\_00406 A static status variable denoting if

SRS\_BSW\_00414 Init functions shall have a pointer

SRS\_BSW\_00415 Interfaces which are provided

header file

SRS\_BSW\_00416 The sequence of modules to be

SRS\_BSW\_00417 Software which is not part of the

operational.

SRS\_BSW\_00422 Pre-de-bouncing of error status

SRS\_BSW\_00423 BSW modules with AUTOSAR

DEM

single parameter

SRS\_BSW\_00405 BSW Modules shall support

called

loaded after the code

SWS\_NvM\_00464

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00468

SWS\_NvM\_00461

SWS\_NvM\_00157

SWS\_NvM\_00951

SWS\_NvM\_00162, SWS\_NvM\_00699

SWS\_NvM\_00010, SWS\_NvM\_00051, SWS\_NvM\_00195, SWS\_NvM\_00196, SWS\_NvM\_00629, SWS\_NvM\_00765, SWS\_NvM\_00766, SWS\_NvM\_00825, SWS\_NvM\_00898, SWS\_NvM\_00899

SWS\_NvM\_00051, SWS\_NvM\_00210, SWS\_NvM\_00410, SWS\_NvM\_00622, SWS\_NvM\_00794, SWS\_NvM\_00897, SWS\_NvM\_00900, SWS\_NvM\_00901

SWS\_NvM\_00012, SWS\_NvM\_00051, SWS\_NvM\_00266, SWS\_NvM\_00267, SWS\_NvM\_00435, SWS\_NvM\_00814, SWS\_NvM\_00816, SWS\_NvM\_00817, SWS\_NvM\_00893, SWS\_NvM\_00894, SWS\_NvM\_00902, SWS\_NvM\_00903,

SWS\_NvM\_00890, SWS\_NvM\_00891, SWS\_NvM\_00892, SWS\_NvM\_00949

SWS\_NvM\_00895, SWS\_NvM\_00896

21 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

SRS\_MEM\_00020 - SWS\_NvM\_00888, SWS\_NvM\_00889,

with the means of the SW-C

template shall provide means to model the defined trigger

conditions of schedulable objects

documented in the BSW module

SRS\_BSW\_00429 Access to OS is restricted SWS\_NvM\_00332

main processing functions for read/receive and write/transmit

software components shall be invoked by the Basis SW

SRS\_LIBS\_08533 - SWS\_NvM\_00460

independent from its underlying

provide a mechanism to handle multiple, concurrent read / write

provide functionality to read out data associated with an NVRAM block from the non-volatile

provide functionality to store data associated with an NVRAM block

provide functionality to restore an NVRAM block's associated data

provide functionality to read out the status of read/write operations

in the non-volatile memory

from ROM defaults

SRS\_LIBS\_08535 - SWS\_NvM\_00018, SWS\_NvM\_00253,

consistency of data which is shared between BSW modules

Template SRS\_BSW\_00425 The BSW module description

SRS\_BSW\_00426 BSW Modules shall ensure data

SRS\_BSW\_00427 ISR functions shall be defined and

SRS\_BSW\_00432 Modules should have separate

data path

SRS\_BSW\_00457 Callback functions of Application

SRS\_Mem\_00011 The NVRAM manager shall be

SRS\_Mem\_00013 The NVRAM manager shall

requests

SRS\_Mem\_00016 The NVRAM manager shall

memory

SRS\_Mem\_00017 The NVRAM manager shall

SRS\_Mem\_00018 The NVRAM manager shall

SRS\_Mem\_00020 The NVRAM manager shall

memory hardware.

description template

SWS\_NvM\_00164, SWS\_NvM\_00897

SWS\_NvM\_00748, SWS\_NvM\_00825, SWS\_NvM\_00910, SWS\_NvM\_00911,

SWS\_NvM\_00892, SWS\_NvM\_00949

SWS\_NvM\_00016, SWS\_NvM\_00748

SWS\_NvM\_00165, SWS\_NvM\_00582

SWS\_NvM\_00849, SWS\_NvM\_00850, SWS\_NvM\_00852, SWS\_NvM\_00853, SWS\_NvM\_00854, SWS\_NvM\_00906,

SWS\_NvM\_00855, SWS\_NvM\_00856, SWS\_NvM\_00857, SWS\_NvM\_00858, SWS\_NvM\_00859, SWS\_NvM\_00860, SWS\_NvM\_00861, SWS\_NvM\_00862,

SWS\_NvM\_00051, SWS\_NvM\_00123,

SWS\_NvM\_00325, SWS\_NvM\_00326,

SWS\_NvM\_00171, SWS\_NvM\_00172

SWS\_NvM\_00442

SWS\_NvM\_00162

SWS\_NvM\_00948

SWS\_NvM\_00051

SWS\_NvM\_00463

SWS\_NvM\_00034

SWS\_NvM\_00909

SWS\_NvM\_00863

SWS\_NvM\_00442

SWS\_NvM\_00577

22 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

SRS\_Mem\_00027 The NVRAM manager shall

SRS\_Mem\_00030 The NVRAM manager shall

SRS\_Mem\_00034 Write accesses of the NVRAM

SRS\_Mem\_00038 Treatable errors shall not affect

SRS\_Mem\_00041 Each application shall be enabled

SRS\_Mem\_00125 For each block a notification shall be configurable

SRS\_Mem\_00127 The NVRAM manager shall allow

individually

SRS\_Mem\_00129 The NVRAM manager shall repair

SRS\_Mem\_00135 The NVRAM manager shall have

during runtime

SRS\_Mem\_00136 The NVRAM manager shall

SRS\_Mem\_00137 The NVRAM manager shall

SRS\_Mem\_08000 The NVRAM manager shall be

SRS\_Mem\_08009 The NVRAM Manager shall allow

NVRAM block

SRS\_Mem\_08010 The NVRAM manager shall copy

provide an implicit way of accessing blocks in the NVRAM and in the shared memory (RAM).

implement mechanisms for consistency/integrity checks of

manager to persistent memory shall be executed quasi-parallel to normal operation of the ECU

other software components

requirements at configuration time

protection for each NVRAM block

data in blocks of management type 'NVRAM redundant'

an unique configuration identifier

provide functionality for determining updates of data associated with an NVRAM Block

provide a service for autovalidating NVRAM blocks

able to access multiple nonvolatile memory devices

a static configuration of a default write protection (on/off) for each

the ROM default data to the data area of the corresponding RAM

SRS\_MEM\_00125 - SWS\_NvM\_00890, SWS\_NvM\_00891,

SRS\_MEM\_00136 - SWS\_NvM\_00888, SWS\_NvM\_00889

to declare the memory

enabling/disabling a write

data saved in NVRAM

SWS\_NvM\_00051, SWS\_NvM\_00442

SWS\_NvM\_00019, SWS\_NvM\_00458

SWS\_NvM\_00208, SWS\_NvM\_00472, SWS\_NvM\_00622, SWS\_NvM\_00748,

SWS\_NvM\_00032, SWS\_NvM\_00378,

SWS\_NvM\_00241, SWS\_NvM\_00405, SWS\_NvM\_00906, SWS\_NvM\_00909

SWS\_NvM\_00132, SWS\_NvM\_00164, SWS\_NvM\_00165, SWS\_NvM\_00571

SWS\_NvM\_00629, SWS\_NvM\_00700, SWS\_NvM\_00893, SWS\_NvM\_00894

SWS\_NvM\_00345, SWS\_NvM\_00696, SWS\_NvM\_00906, SWS\_NvM\_00909

SWS\_NvM\_00421

SWS\_NvM\_00397

SWS\_NvM\_00904

SWS\_NvM\_00798

SWS\_NvM\_00564

SWS\_NvM\_00415

SWS\_NvM\_00240

SWS\_NvM\_00171

23 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

block if it can not read data from

provide a service to invalidate a block of data in the non-volatile

a non-continuous RAM block allocation in the global RAM area

data after first initialization

NVRAM shall never be erased nor be replaced with the default ROM

support two classes of RAM data

provide a function for aborting the

guarantee that an accepted write

provide a service to erase the NV block(s) associated with an

provide a service for marking the permanent RAM data block of an

permanent RAM data blocks against data loss due to reset

able to distinguish between explicitly invalidated and

request default data from the

automatically initialize RAM data blocks after a software update

provide a service for marking

provide functionality to

request will be processed

provide a prioritization for job

SRS\_MEM\_08533 - SWS\_NvM\_00888, SWS\_NvM\_00889

SRS\_MEM\_08535 - SWS\_NvM\_00888, SWS\_NvM\_00889

NV into RAM

SRS\_Mem\_08014 The NVRAM manager shall allow

SRS\_Mem\_08011 The NVRAM manager shall

memory

SRS\_Mem\_08015 Some of the NV Blocks in the

SRS\_Mem\_08534 The NVRAM manager shall

blocks

SRS\_Mem\_08540 The NVRAM manager shall

SRS\_Mem\_08541 The NVRAM manager shall

SRS\_Mem\_08542 The NVRAM manager shall

SRS\_Mem\_08544 The NVRAM manager shall

SRS\_Mem\_08545 The NVRAM Manager shall

SRS\_Mem\_08546 It shall be possible to protect

SRS\_Mem\_08547 The NVRAM Manager shall be

SRS\_Mem\_08548 The NVRAM Manager shall

SRS\_Mem\_08549 The NVRAM manager shall

SRS\_Mem\_08550 The NVRAM Manager shall

application

inconsistent data

shutdown process

processing order

NVRAM block

NVRAM block valid

SWS\_NvM\_00213, SWS\_NvM\_00526, SWS\_NvM\_00527, SWS\_NvM\_00529, SWS\_NvM\_00581, SWS\_NvM\_00804, SWS\_NvM\_00897, SWS\_NvM\_00907,

SWS\_NvM\_00523, SWS\_NvM\_00524,

SWS\_NvM\_00527, SWS\_NvM\_00528, SWS\_NvM\_00529, SWS\_NvM\_00897

SWS\_NvM\_00908

SWS\_NvM\_00593

SWS\_NvM\_00458

SWS\_NvM\_00536

SWS\_NvM\_00447

24 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

permanent RAM data blocks as

read and write operations on NVRAM blocks if they have not succeeded up to a configurable

provide mechanisms for static verification of the block identifier when reading an NVRAM block

provide a mechanism to remove all unprocessed requests associated with a NVRAM block

configurable for shared access

SWS\_NvM\_08541 - SWS\_NvM\_00897

provide a mechanism for verification of the written block data by again reading and

modified/unmodified

SRS\_Mem\_08554 The NVRAM manager shall retry

number of times

SRS\_Mem\_08555 The NVRAM manager shall

SRS\_Mem\_08556 The NVRAM manager shall

SRS\_Mem\_08558 The NVRAM manager shall

SRS\_Mem\_08560 Each NVRAM block shall be

SWS\_BSW\_00047 Implement index based API services

comparing it

25 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**Figure 3: NVRAM Manager interactions overview**

MemIf

«communicate»

«communicate»

NVM

RTE

DEM CRC Library

«communicate» «communicate»

«communicate»

EEPROM Emulation and EEPROM Abstraction Layer provide the NvM module with a virtual linear 32bit address space which is composed of a 16bit block number and a

<span id="page-24-4"></span><span id="page-24-3"></span>**7.1.2 Addressing scheme for the memory hardware abstraction**

DET

«communicate»

«communicate»

16bit block address offset.⌋ (SRS\_Mem\_00041, SRS\_Mem\_08000,

<span id="page-24-5"></span>**[SWS\_NvM\_00051]** ⌈The Memory Abstraction Interface, the underlying Flash

SRS\_Mem\_08014, SRS\_Mem\_00016, SRS\_Mem\_00017, SRS\_Mem\_00018)

Hint: According to [\[SWS\\_NvM\\_00051\]](#page-24-5), the NvM module allows for a (theoretical) maximum of 65536 logical blocks, each logical block having a (theoretical) maximum

<span id="page-24-0"></span>**7 Functional specification**

<span id="page-24-2"></span>**7.1.1 Layer structure**

sd NVM Overview

size of 64 Kbytes.

BswM

<span id="page-24-1"></span>**7.1 Basic architecture guidelines**

The figure below shows the communication interaction of module NvM.

AUTOSAR CP R20-11

SchM

**[SWS\_NvM\_00122]** ⌈The NvM module shall further subdivide the 16bit Fee/Ea block

Data index with a bit width of (NVM\_DATASET\_SELECTION\_BITS)

**[SWS\_NvM\_00343]** ⌈Handling/addressing of redundant NVRAM blocks shall be done towards the memory hardware abstraction in the same way like for dataset NVRAM blocks, i.e. the redundant NV blocks shall be managed by usage of the

(NVM\_NV\_BLOCK\_BASE\_NUMBER) shall be located in the most significant bits of

**[SWS\_NvM\_00442]** ⌈The configuration tool shall configure the block identifiers. ⌋

To clarify the previously described addressing scheme which is used for NVRAM manager memory hardware abstraction interaction, the following examples shall

NvMNvBlockBaseNumber, NvMDatasetSelectionBits on NVRAM manager side and EA\_BLOCK\_NUMBER / FEE\_BLOCK\_NUMBER on memory hardware abstraction

FEE/EA\_BLOCK\_NUMBER = (NvMNvBlockBaseNumber << NvMDatasetSelectionBits)

The configuration parameter NvMDatasetSelectionBits is configured to be 2. This leads to the result that 14 bits are available as range for the configuration parameter

Range of FEE\_BLOCK\_NUMBER/EA\_BLOCK\_NUMBER: 0x4..0xFFFB

With this configuration the FEE/EA\_BLOCK\_NUMBER computes using the formula

Range of data index: 0x0..0x3(=2^NvMDatasetSelectionBits-1)

help to understand the correlations between the configuration parameters

**[SWS\_NvM\_00443]** ⌈The NvM module shall not modify the configured block

NV block base number (NVM\_NV\_BLOCK\_BASE\_NUMBER) with a bit width

⌋ (SRS\_Mem\_00041, SRS\_Mem\_08014, SRS\_Mem\_00016, SRS\_Mem\_00017,

number into the following parts:

SRS\_Mem\_00018)

identifiers. ⌋ ( )

+ DataIndex.

Example A:

**7.1.2.1 Examples** 

side [\[ECUC\\_NvM\\_00061\]](../../../_work/___AUTOSAR/August2011/AUTOSAR_SWS_NVRAMManager_old.doc#ECUC_NvM_00061).

NvMNvBlockBaseNumber.

of (16 -NVM\_DATASET\_SELECTION\_BITS)

configuration parameter NvMDatasetSelectionBits. ⌋ ( )

(SRS\_Mem\_08000, SRS\_Mem\_00027, SRS\_Mem\_08014)

For the given examples A and B a simple formula is used:

Range of NvMNvBlockBaseNumber: 0x1..0x3FFE

mentioned before should look like in the examples below:

For a native NVRAM block with NvMNvBlockBaseNumber = 2:

**[SWS\_NvM\_00123]** ⌈The NV block base number

the Fee/Ea block number. ⌋ (SRS\_Mem\_08000)

26 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

NV block is accessed with FEE/EA\_BLOCK\_NUMBER = 8

27 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

For a redundant NVRAM block with NvMNvBlockBaseNumber = 3: 1st NV block with data index 0 is accessed with

2nd NV block with data index 1 is accessed with

NV block #0 with data index 0 is accessed with

NV block #1 with data index 1 is accessed with

NV block #2 with data index 2 is accessed with

For a dataset NVRAM block with NvMNvBlockBaseNumber = 4, NvMNvBlockNum =

The configuration parameter NvMDatasetSelectionBits is configured to be 4. This leads to the result that 12 bits are available as range for the configuration parameter

Range of data index: 0x0..0xF(=2^NvMDatasetSelectionBits-1)

<span id="page-26-2"></span>**[SWS\_NvM\_00125]** ⌈The NV block is a basic storage object and represents a memory area consisting of NV user data and (optionally) a CRC value and

**NV block data**

**NV Block** 

**NV block CRC (optional)**

**Header** 

**NV block CRC (optional)**

**Figure 4: NV Block layout**

<span id="page-26-1"></span>Note: This figure does not show the physical memory layout of an NV block. Only the

FEE/EA\_BLOCK\_NUMBER = 12

FEE/EA\_BLOCK\_NUMBER = 13

FEE/EA\_BLOCK\_NUMBER = 16

FEE/EA\_BLOCK\_NUMBER = 17

FEE/EA\_BLOCK\_NUMBER = 18

Range of NvMNvBlockBaseNumber: 0x1..0xFFE

Range of FEE/EA Block Number: 0x10..0xFFEF

3:

Example B:

NvMNvBlockBaseNumber.

<span id="page-26-0"></span>**7.1.3 Basic storage objects**

(optionally) a NV block header.

logical clustering is shown. ⌋ ( )

**7.1.3.1 NV block**

28 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00370]** ⌈In case of permanently assigned user data, the address of the

**Figure 5: RAM Block layout**

<span id="page-27-0"></span>Note: This figure does not show the physical memory layout of a RAM block. Only

configuration, i.e. the block length could be enlarged by adding padding to meet

As the NvM module doesn't support alignment, this could be managed by

**[SWS\_NvM\_00373]** ⌈The RAM block data shall contain the permanently or

<span id="page-27-1"></span>**[SWS\_NvM\_00126]** ⌈The RAM block is a basic storage object and represents an area in RAM consisting of user data and (optionally) a CRC value and (optionally) a

**[SWS\_NvM\_00127]** ⌈Restrictions on CRC usage on RAM blocks. CRC is only available if the corresponding NV block(s) also have a CRC. CRC has to be of the

same type as that of the corresponding NV block(s). [\[ECUC\\_NvM\\_00061\]](#page-179-1). ⌋ ( )

**[SWS\_NvM\_00130]** ⌈The data area of a RAM block shall be accessible from NVRAM Manager and from the application side (data passing from/to the

> **RAM block data (permanent/ temporary)**

**RAM Block**

**NV block Header (optional)**

> **RAM Block Data Field**

**RAM block**

**Header Field**

**RAM block CRC Field**

**RAM block**

**CRC Field**

**RAM block CRC (optional)**

**RAM block CRC**

**[SWS\_NvM\_00129]** ⌈The user data area of a RAM block can reside in a different RAM address location (global data section) than the state of the RAM block. ⌋ ( )

**7.1.3.2 RAM block**

NV block header. ⌋ ( )

corresponding NV block).

the logical clustering is shown.

alignment requirements. ⌋ ( )

temporarily assigned user data. ⌋ ( )

RAM block data is known during configuration time. ⌋ ( )

29 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00372]** ⌈In case of temporarily assigned user data, the address of the RAM block data is not known during configuration time and will be passed to the NvM

**[SWS\_NvM\_00088]** ⌈It shall be possible to allocate each RAM block without address constraints in the global RAM area. The whole number of configured RAM blocks

<span id="page-28-1"></span>**[SWS\_NvM\_00020]** ⌈The ROM block is a basic storage object, resides in the ROM (FLASH) and is used to provide default data in case of an empty or damaged NV

**ROM Block**

**(default data)**

**Figure 6: ROM block layout**

 **data**

**ROM block**

**[SWS\_NvM\_00134]** ⌈The Administrative block shall be located in RAM and shall

Additionally, attribute/error/status information of the corresponding NVRAM block

**[SWS\_NvM\_00128]** ⌈ The NvM module shall use state information of the permanent RAM block or of the RAM mirror in the NvM module in case of explicit syncronization

(invalid/valid) to determine the validity of the permanent RAM block user data.⌋ ( )

**[SWS\_NvM\_00132]** ⌈The RAM block state "invalid" indicates that the data area of the respective RAM block is invalid. The RAM block state "valid" indicates that the

**[SWS\_NvM\_00133]** ⌈The value of "invalid" shall be represented by all other values

data area of the respective RAM block is valid. ⌋ (SRS\_Mem\_08547)

contain a block index which is used in association with Dataset NV blocks.

needs not be located in a continuous address space. ⌋ ( )

module during runtime. ⌋ ( )

**7.1.3.3 ROM block**

<span id="page-28-2"></span>**7.1.3.4 Administrative block**

shall be contained. ⌋ ( )

except "valid". ⌋ ( )

block.

<span id="page-28-0"></span>⌋ ( )

30 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

<span id="page-29-1"></span>**[SWS\_NvM\_00135]** ⌈The Administrative block shall be invisible for the application and is used exclusively by the NvM module for security and administrative purposes

**[SWS\_NvM\_00054]** ⌈The NvM module shall use an attribute field to manage the NV

**[SWS\_NvM\_00136]** ⌈The NvM module shall use an error/status field to manage the

**[SWS\_NvM\_00522]** ⌈The NV Block header shall be included first in the NV Block, if

**NV Block**

**NV block header**

**NV block data**

**NV block CRC**

**(optional)**

**Figure 7: NV block layout with Static Block ID enabled**

block write protection in order to protect/unprotect a NV block data field. ⌋ ( )

error/status value of the last request [SWS\_NvM\_00083]. ⌋ ( )

of the RAM block and the NVRAM block itself. ⌋ ( )

**7.1.3.5 NV Block Header**

<span id="page-29-0"></span>⌋ ( )

the mechanism Static Block ID is enabled.

31 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00138]** ⌈The NVRAM block shall consist of the mandatory basic storage

<span id="page-30-0"></span>**7.1.4 Block management types**

the NvM module implementation: NVM\_BLOCK\_NATIVE

the following basic storage objects:

Administrative Blocks:1⌋ ( )

Administrative Blocks:1⌋ ( )

of the following basic storage objects: NV Blocks: 1..(m<256)\*

Administrative Blocks:1

**7.1.4.2 NVRAM block structure**

NvMDatasetSelectionBits. ⌋ ( )

consist of the following basic storage objects:

 NV Blocks: 1 RAM Blocks: 1 ROM Blocks: 0..1

 NV Blocks: 2 RAM Blocks: 1 ROM Blocks: 0..1

 RAM Blocks: 1 ROM Blocks: 0..n

 NVM\_BLOCK\_REDUNDANT NVM\_BLOCK\_DATASET⌋ ( )

**7.1.4.1 Block management types overview**

**[SWS\_NvM\_00137]** ⌈The following types of NVRAM storage shall be supported by

**[SWS\_NvM\_00557]** ⌈NVM\_BLOCK\_NATIVE type of NVRAM storage shall consist of

**[SWS\_NvM\_00558]** ⌈NVM\_BLOCK\_REDUNDANT type of NVRAM storage shall

**[SWS\_NvM\_00559]** ⌈NVM\_BLOCK\_DATASET type of NVRAM storage shall consist

\* The number of possible datasets depends on the configuration parameter

**[SWS\_NvM\_00139]** ⌈The basic storage object ROM block is optional. ⌋ ( )

**[SWS\_NvM\_00140]** ⌈The composition of any NVRAM block is fixed during

configuration by the corresponding NVRAM block descriptor. ⌋ ( )

objects NV block, RAM block and Administrative block. ⌋ ( )

32 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00141]** ⌈All address offsets are given relatively to the start addresses of RAM or ROM in the NVRAM block descriptor. The start address is assumed to be

Hint: A device specific base address or offset will be added by the respective device

**[SWS\_NvM\_00069]** ⌈A single NVRAM block to deal with will be selected via the NvM

**[SWS\_NvM\_00143]** ⌈All structures related to the NVRAM block descriptor table and their addresses in ROM (FLASH) have to be generated during configuration of the

The Native NVRAM block is the simplest block management type. It allows storage

<span id="page-31-2"></span>**[SWS\_NvM\_00000]** ⌈The Native NVRAM block consists of a single NV block, RAM

In addition to the Native NVRAM block, the Redundant NVRAM block provides enhanced fault tolerance, reliability and availability. It increases resistance against

<span id="page-31-1"></span>**[SWS\_NvM\_00001]** ⌈The Redundant NVRAM block consists of two NV blocks, a

The following figure reflects the internal structure of a redundant NV block:

For details of the NVRAM block descriptor see chapter [7.1.4.3.](#page-31-0)

module API by providing a subsequently assigned Block ID. ⌋ ( )

to/retrieval from NV memory with a minimum of overhead.

zero.

driver if needed. ⌋ ( )

NvM module. ⌋ ( )

data corruption.

**7.1.4.4 Native NVRAM block**

block and Administrative block. ⌋ ( )

**7.1.4.5 Redundant NVRAM block**

RAM block and an Administrative block.

<span id="page-31-0"></span>**7.1.4.3 NVRAM block descriptor table**

33 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

The Dataset NVRAM block is an array of equally sized data blocks (NV/ROM). The

application can at one time access exactly one of these elements.

**NV block data**

**NV block CRC (optional)**

**NV Block**

**NV block header (optional)**

**NV block data**

**NV block CRC (optional)**

**Figure 8: Redundant NVRAM Block layout**

<span id="page-32-0"></span>Note: This figure does not show the physical NV memory layout of a redundant

<span id="page-32-1"></span>**[SWS\_NvM\_00531]** ⌈In case one NV Block associated with a Redundant NVRAM block is deemed invalid (e.g. during read), an attempt shall be made to recover the

**[SWS\_NvM\_00546]** ⌈In case the recovery fails then this shall be reported to the

Note: "Recovery" denotes the re-establishment of redundancy. This usually means

NVRAM block. Only the logical clustering is shown. ⌋ ( )

NV Block using data from the incorrupt NV Block.⌋()

DEM using the code NVM\_E\_LOSS\_OF\_REDUNDANCY.

writing the recovered data back to the NV Block.⌋()

**7.1.4.6 Dataset NVRAM block**

**NV Block**

**NV block header (optional)**

34 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

<span id="page-33-0"></span>**[SWS\_NvM\_00006]** ⌈The Dataset NVRAM block consists of multiple NV user data,

**[SWS\_NvM\_00144]** ⌈The index position of the dataset is noticed via a separated

**[SWS\_NvM\_00374]** ⌈The NvM module shall be able to read all assigned NV blocks.

**[SWS\_NvM\_00375]** ⌈The NvM module shall only be able to write to all assigned NV

**[SWS\_NvM\_00146]** ⌈If the basic storage object ROM block is selected as optional part, the index range which normally selects a dataset is extended to the ROM to make it possible to select a ROM block instead of a NV block. The index covers all

**[SWS\_NvM\_00376]** ⌈The NvM module shall be able to only read optional ROM

**[SWS\_NvM\_00377]** ⌈The NvM module shall treat a write to a ROM block like a write

<span id="page-33-1"></span>**[SWS\_NvM\_00444]** ⌈The total number of configured datasets (NV+ROM blocks)

<span id="page-33-2"></span>**[SWS\_NvM\_00445]** ⌈In case of optional ROM blocks, data areas with an index from

0 up to NvMNvBlockNum - 1 represent the NV blocks with their CRC in the NV memory. Data areas with an index from NvMNvBlockNum up to NvMNvBlockNum +

NV/ROM blocks which may build up the NVRAM Dataset block. ⌋ ( )

(optionally) CRC areas, (optional) NV block headers, a RAM block and an

field in the corresponding Administrative block. ⌋ ( )

blocks if (and only if) write protection is disabled. ⌋ ( )

Administrative block. ⌋ ( )

blocks (default datasets). ⌋ ( )

to a protected NV block. ⌋ ( )

must be in the range of 1..255. ⌋ ( )

NvMRomBlockNum - 1 represent the ROM blocks.

⌋ ( )

35 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00149]** ⌈To have the possibility to adapt the NvM module to limited hardware resources, three different API configuration classes shall be defined:

 API configuration class 2: An intermediate set of API calls is available. API configuration class 1: Especially for matching systems with very limited hardware resources this API configuration class offers only a minimum set of

API configuration class 3: All specified API calls are available. A maximum of

**Figure 9: Dataset NVRAM block layout**

**NV memory**

**. . .**

**ROM block data area (NVM\_NV\_BLOCK\_NUM+NVM\_RO M\_BLOCK\_NUM-1) (opt)**

**ROM block data area NVM\_NV\_BLOCK\_NUM (opt)**

**ROM**

**NV block data area 0 NV block CRC of data area 0 (opt)**

> **. . .**

**NV block data area (NVM\_NV\_BLOCK\_NUM-1) NV block CRC of data area (NVM\_NV\_BLOCK\_NUM-1) (opt)**

<span id="page-34-0"></span>Note: This figure does not show the physical NV memory layout of a Dataset NVRAM

block. Only the logical clustering is shown. ⌋ ( )

**index NVM\_NV\_BLOCK\_NUM to NVM\_NV\_BLOCK\_NUM+NVM\_ROM\_BLOCK\_NUM-1**

**index 0 to NVM\_NV\_BLOCK\_NUM - 1**

functionality is supported.

**7.1.4.7 NVRAM Manager API configuration classes**

API calls which are required in any case. ⌋ ( )

36 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00561]** ⌈API configuration class 2 shall consist of the following API:

**[SWS\_NvM\_00560]** ⌈API configuration class 3 shall consist of the following API:

Type 1:

Type 2:

Type 3:

Type 4:

Type 1:

Type 2:

Type 3:

 NvM\_SetDataIndex(...) NvM\_GetDataIndex(...)

 NvM\_ReadBlock(...) NvM\_WriteBlock(...)

 NvM\_EraseNvBlock(...) NvM\_InvalidateNvBlock(...)

NvM\_CancelJobs(…)

 NvM\_ReadAll(...) NvM\_WriteAll(...)

NvM\_Init(...)⌋ ( )

 NvM\_CancelWriteAll(...) NvM\_ValidateAll(...) NvM\_FirstInitAll(…)

 NvM\_SetDataIndex(...) NvM\_GetDataIndex(...) NvM\_GetErrorStatus(...) NvM\_SetRamBlockStatus(...) NvM\_SetBlockLockStatus(...)

 NvM\_ReadBlock(...) NvM\_WriteBlock(...)

NvM\_CancelJobs(…)

 NvM\_ReadAll(...) NvM\_WriteAll(...)

NvM\_CancelWriteAll(...)

 NvM\_ReadPRAMBlock(...) NvM\_WritePRAMBlock(...)

NvM\_RestoreBlockDefaults(...)

NvM\_RestorePRAMBlockDefaults(...)

 NvM\_ReadPRAMBlock(...) NvM\_WritePRAMBlock(...)

NvM\_RestorePRAMBlockDefaults(...)

 NvM\_SetBlockProtection(...) NvM\_GetErrorStatus(...) NvM\_SetRamBlockStatus(...) NvM\_SetBlockLockStatus()

NvM\_RestoreBlockDefaults(...)

37 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00562]** ⌈API configuration class 1 shall consist of the following API:

Note: For API configuration class 1 no queues are needed, no immediate data can be written. Furthermore the API call NvM\_SetRamBlockStatus is only available if

**[SWS\_NvM\_00365]** ⌈Within API configuration class 1, the block management type

**[SWS\_NvM\_00150]** ⌈The NvM module shall only contain that code that is needed to

**[SWS\_NvM\_00032]** ⌈The NvM module shall support a priority based job processing.

**[SWS\_NvM\_00378]** ⌈In case of priority based job processing order, the NvM module shall use two queues, one for immediate write jobs (crash data) another for all other

For information regarding the definition of Type 1…4 refer to chapter [8.1.5.](#page-146-0)

**[SWS\_NvM\_00564]** ⌈By configuration parameter NvMJobPrioritization

jobs (including immediate read/erase jobs). ⌋ (SRS\_Mem\_08542)

[\[SWS\\_NvM\\_00028\]](#page-172-1) priority based job processing shall be enabled/disabled. ⌋

NvM\_ValidatedAll(...)

 NvM\_GetErrorStatus(...) NvM\_SetRamBlockStatus(...) NvM\_SetBlockLockStatus(...)

NvM\_CancelWriteAll(...)

configured by NvMSetRamBlockStatusApi. ⌋ ( )

NVM\_BLOCK\_DATASET is not supported. ⌋ ( )

handle the configured block types. ⌋ ( )

<span id="page-36-0"></span>**7.1.5 Scan order / priority scheme**

⌋ (SRS\_Mem\_08542)

(SRS\_Mem\_08542)

NvM\_Init(...)⌋ ( )

 NvM\_ReadAll(...) NvM\_WriteAll(...)

NvM\_Init(...)

Type 4:

Type 1:

Type 2: -- Type 3:

Type 4:

38 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00379]** ⌈If priority based job processing is disabled via configuration, the NvM module shall not support immediate write jobs. In this case, the NvM module

**[SWS\_NvM\_00380]** ⌈The job queue length for multi block requests originating from any of the NvM\_ReadAll, NvM\_ValidateAll, NvM\_FirstInitAll and NvM\_WriteAll APIs

<span id="page-37-0"></span>**[SWS\_NvM\_00381]** ⌈The NvM module shall not interrupt jobs originating from the

Note: The only exception to the rule given in [\[SWS\\_NvM\\_00381,](#page-37-0) [SWS\\_NvM\\_00567\]](#page-37-1) is a write job with immediate priority which shall preempt the running read / write job [ [SWS\\_NvM\\_00182](#page-45-0) ]. The preempted job shall subsequently be resumed / restarted

<span id="page-37-1"></span>**[SWS\_NvM\_00567]** ⌈The NvM module shall not interrupt jobs originating from the

**[SWS\_NvM\_00568]** ⌈The NvM module shall rather queue read jobs that are requested during an ongoing NvM\_ReadAll request and executed them

**[SWS\_NvM\_00569]** ⌈The NvM module shall rather queue write jobs that are requested during an ongoing NvM\_WriteAll request and executed them

**[SWS\_NvM\_00725]** ⌈The NvM module shall rather queue write jobs that are requested during an ongoing NvM\_ReadAll request and executed them

**[SWS\_NvM\_00726]** ⌈The NvM module shall rather queue read jobs that are requested during an ongoing NvM\_WriteAll request and executed them

Note: The NvM\_WriteAll request can be aborted by calling NvM\_CancelWriteAll. In this case, the current block is processed completely but no further blocks are written

Hint: It shall be allowed to dequeue requests, if they became obsolete by completion

**[SWS\_NvM\_00570]** ⌈The preempted job shall subsequently be resumed / restarted by the NvM module. This behavior shall apply for single block requests as well as for

processes all jobs in FCFS order. ⌋ ( )

shall be one (only one multi block job is queued).⌋ ( )

NvM\_ReadAll request by other requests. ⌋ ( )

NvM\_WriteAll request by other requests. ⌋ ( )

by the NvM module.

subsequently. ⌋ ( )

subsequently. ⌋ ( )

subsequently. ⌋ ( )

subsequently. ⌋ ( )

[\[SWS\\_NvM\\_00238\]](#page-125-0).

of the regarding NVRAM block.

multi block requests. ⌋ ( )

39 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00383]** ⌈For each asynchronous request, a notification of the caller after

Hint: The NvM module's environment shall access the non-volatile memory via the NvM module only. It shall not be allowed for any module (except for the NvM module)

**[SWS\_NvM\_00038]** ⌈The NvM module only provides an implicit way of accessing blocks in the NVRAM and in the shared memory (RAM). This means, the NvM module copies one or more blocks from NVRAM to the RAM and the other way

**[SWS\_NvM\_00692]** ⌈The application accesses the RAM data directly, with respect

**[SWS\_NvM\_00385]** ⌈The NvM module shall queue all asynchronous "single block" read/write/control requests if the block with its specific ID is not already queued or

**[SWS\_NvM\_00386]** ⌈The NvM module shall accept multiple asynchronous "single

**[SWS\_NvM\_00155]** ⌈The highest priority request shall be fetched from the queues

<span id="page-38-2"></span>**[SWS\_NvM\_00040]** ⌈The NvM module shall implement implicit mechanisms for

Depending on implementation of the memory stack, callback routines provided

and/or invoked by the NvM module may be called in interrupt context.

consistency / integrity checks of data saved in NV memory [\[SWS\\_NvM\\_00165\]](#page-41-0). ⌋ ( )

Hint: The NvM module providing routines called in interrupt context has therefore to

<span id="page-38-3"></span>**[SWS\_NvM\_00085]** ⌈If there is no default ROM data available at configuration time

or no callback defined by NvMInitBlockCallback then the application shall be

**[SWS\_NvM\_00384]** ⌈The NvM module shall provide a callback interface

to access the non-volatile memory directly. ⌋ (SRS\_Mem\_08541)

<span id="page-38-0"></span>**7.2 General behavior**

[SWS\\_NvM\\_00113.](#page-140-0)

round. ⌋ ( )

<span id="page-38-1"></span>**7.2.1 Functional requirements**

completion of the job shall be a configurable option. ⌋ ( )

to given restrictions (e.g. synchronization). ⌋ ( )

currently in progress (multitasking restrictions). ⌋ ( )

make sure that their runtime is reasonably short.

responsible for providing the default initialization data.

block" requests as long as no queue overflow occurs. ⌋ ( )

by the NvM module and processed in a serialized order. ⌋ ( )

40 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00694]** ⌈Software components which use the NvM module shall be responsible for checking global error/status information resulting from the NvM

In this case, the application has to use NvM\_GetErrorStatus() to be able to distinguish [\[ECUC\\_NvM\\_00061\]](#page-179-1) between first initialization and corrupted data

able to detect corrupted RAM data by performing a checksum calculation.

able to detect invalid RAM data by testing the validity of a data within the

<span id="page-39-1"></span>**[SWS\_NvM\_00387]** ⌈During processing of NvM\_ReadAll, the NvM module shall be

<span id="page-39-2"></span>**[SWS\_NvM\_00226]** ⌈During processing of NvM\_ReadAll, the NvM module shall be

<span id="page-39-3"></span>**[SWS\_NvM\_00388]** ⌈During startup phase and normal operation of NvM\_ReadAll and if the NvM module has detected an unrecoverable error within the NV block, the NvM module shall copy default data (if configured) to the corresponding RAM block.

**[SWS\_NvM\_00332]** ⌈To make use of the OS services, the NvM module shall only use the BSW scheduler instead of directly making use of OS objects and/or related

**[SWS\_NvM\_00693]** ⌈NvM\_Init shall be invoked by the BSW Mode Manager

<span id="page-39-4"></span>**[SWS\_NvM\_00091]** ⌈Due to strong constraints concerning the ECU startup time, the NvM\_Init request shall not contain the initialization of the configured NVRAM blocks.

**[SWS\_NvM\_00157]** ⌈The NvM\_Init request shall not be responsible to trigger the initialization of underlying drivers and memory hardware abstraction. This shall also

**[SWS\_NvM\_00158]** ⌈The initialization of the RAM data blocks shall be done by

be handled by the BSW Mode Manager. ⌋ (SRS\_Mem\_00011)

NvM\_ReadAll shall be called exclusively by BSW Mode Manager.

another request, namely NvM\_ReadAll. ⌋ ( )

[SWS\_NvM\_00083]. ⌋ ( )

[ECUC\_NvM\_00476]. ⌋ ( )

⌋ ( )

administrative block [ECUC\_NvM\_00476]. ⌋ ( )

OS services. ⌋ (SRS\_BSW\_00429)

**7.2.2.1 NVRAM manager startup**

<span id="page-39-0"></span>**7.2.2 Design notes**

exclusively. ⌋ ( )

⌋ ( )

41 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

asynchronous interface using a queuing mechanism. The NvM module shall process

module startup. The BSW Mode Manager shall use polling by using

[\[SWS\\_NvM\\_00281\]](#page-120-0).

time.

NvM\_GetErrorStatus [\[SWS\\_NvM\\_00015\]](#page-83-0) (reserved block ID 0) or callback

of the NVRAM startup procedure shall be detected by the global error/status NVM\_REQ\_OK or NVM\_REQ\_NOT\_OK (during startup NVM\_REQ\_PENDING) [SWS\_NvM\_00083]. If callbacks are chosen for notification, software components shall be notified automatically if an assigned NVRAM block has been processed

notification (configurable option NvM\_MultiBlockCallback [\[SWS\\_NvM\\_00028\]](#page-172-1)) to derive global error/status information resulting from startup. If polling is used, the end

Note 1: If callbacks are configured for each NVRAM block which is processed within NvM\_ReadAll, they can be used by the RTE to start e.g. SW-Cs at an early point of

Note 2: To ensure that the DEM is fully operational at an early point of time, i.e. its NV data is restored to RAM, DEM related NVRAM blocks should be configured to

**[SWS\_NvM\_00160]** ⌈The NvM module shall not store the currently used Dataset

responsible for by using NvM\_GetErrorStatus [\[SWS\\_NvM\\_00015\]](#page-83-0) with specific block

**[SWS\_NvM\_00695]** ⌈For all blocks of the block management type "NVRAM Dataset" [\[SWS\\_NvM\\_00006\]](#page-33-0) the software component shall be responsible to set the proper index position by NvM\_SetDataIndex [\[SWS\\_NvM\\_00014\]](#page-80-0). E.g. the current index position can be stored/maintained by the software component in a unique NVRAM block. To get the current index position of a "Dataset Block", the software component

**[SWS\_NvM\_00092]** ⌈The basic shutdown procedure shall be done by the request

Software components shall check the specific error/status of all blocks they are

have a low ID to be processed first within NvM\_ReadAll. ⌋ ( )

IDs to determine the validity of the corresponding RAM blocks. ⌋ ( )

shall use the NvM\_GetDataIndex [\[SWS\\_NvM\\_00021\]](#page-81-0) API call. ⌋ ( )

Hint: NvM\_WriteAll shall be invoked by the BSW Mode Manager. ⌋ ( )

**[SWS\_NvM\_00162]** ⌈The NvM module shall receive the requests via an

all requests serially depending on their priority. ⌋ (SRS\_Mem\_00013,

**7.2.2.3 (Quasi) parallel write access to the NvM module** 

index automatically in a persistent way.

**7.2.2.2 NVRAM manager shutdown**

NvM\_WriteAll [\[SWS\\_NvM\\_00018\]](#page-122-0).

SRS\_Mem\_00034)

42 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**7.2.2.4 NVRAM block consistency check**

(SRS\_Mem\_08547, SRS\_Mem\_00030)

(SRS\_Mem\_08547, SRS\_Mem\_00129)

their data in a RAM block. ⌋ ( )

**7.2.2.5 Error recovery**

[\[SWS\\_NvM\\_00001\]](#page-31-1). ⌋ ( )

the RAM block with default values.⌋()

used.

**[SWS\_NvM\_00164]** ⌈The NvM module shall provide implicit techniques to check the

**[SWS\_NvM\_00571]** ⌈The data consistency check of a NVRAM block shall be done

<span id="page-41-0"></span>**[SWS\_NvM\_00165]** ⌈The implicit way of a data consistency check shall be provided by configurable options of the internal functions. The implicit consistency check shall be configurable for each NVRAM block and depends on the configurable parameters

by CRC recalculations of its corresponding NV block(s). ⌋ (SRS\_Mem\_08547)

NvMBlockUseCrc and NvMCalcRamBlockCrc [\[ECUC\\_NvM\\_00061\]](#page-179-1). ⌋

write data to the NVRAM block in case of CRC check is failed. ⌋ ( )

**[SWS\_NvM\_00724]** ⌈NvMBlockUseCrc should be enabled for NVRAM blocks where NvMWriteBlockOnce = TRUE. NvMBlockWriteProt should be disabled for NVRAM blocks where NvMWriteBlockOnce = TRUE, to enable the user to

**[SWS\_NvM\_00544]** ⌈Depending on the configurable parameters NvMBlockUseCrc and NvMCalcRamBlockCrc, NvM module shall allocate memory for the largest CRC

Hint: NvM users must not know anything about CRC memory (e.g. size, location) for

**[SWS\_NvM\_00047]** ⌈The NvM module shall provide techniques for error recovery.

**[SWS\_NvM\_00389]** ⌈The NvM module shall provide error recovery on read for every

The error recovery depends on the NVRAM block management type

kind of NVRAM block management type by loading of default values. ⌋ ( )

**[SWS\_NvM\_00390]** ⌈The NvM module shall provide error recovery on read for

**[SWS\_NvM\_00168]** ⌈The NvM module shall provide error recovery on write by

performing write retries regardless of the NVRAM block management type. ⌋()

NVRAM blocks of block management type NVM\_BLOCK\_REDUNDANT by loading

data consistency of NVRAM blocks [ECUC\_NvM\_00476], [\[SWS\\_NvM\\_00040\]](#page-38-2). ⌋

43 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00575]** ⌈The implicit recovery shall be provided during startup (part of NvM\_ReadAll) and by NvM\_ReadBlock or NvM\_ReadPRAMBlock for each NVRAM

**[SWS\_NvM\_00169]** ⌈The NvM module shall provide read error recovery on startup

**[SWS\_NvM\_00171]** ⌈The NvM module shall provide implicit and explicit recovery

[\[SWS\\_NvM\\_00226](#page-39-2)[,SWS\\_NvM\\_00388\]](#page-39-3). ⌋ (SRS\_Mem\_08549, SRS\_Mem\_08010)

**[SWS\_NvM\_00172]** ⌈The data content of the corresponding NV block shall remain

**[SWS\_NvM\_00572]** ⌈The implicit recovery shall not be provided during startup (part of NvM\_ReadAll), neither by NvM\_ReadBlock nor by NvM\_ReadPRAMBlock for

**[SWS\_NvM\_00573]** ⌈The implicit recovery shall not be provided during startup (part of NvM\_ReadAll), neither by NvM\_ReadBlock nor by NvM\_ReadPRAMBlock for

The default data is configured (by the parameter NvMRomBlockDataAddress

module ( in case of explicit synchronization) state is valid and CRC (data) is

The permanent RAM block or the content of the RAM mirror in the NvM

**[SWS\_NvM\_00574]** ⌈The implicit recovery shall not be provided during startup (part of NvM\_ReadAll), neither by NvM\_ReadBlock nor by NvM\_ReadPRAMBlock for

The default data is configured (by the parameter NvMRomBlockDataAddress

module ( in case of explicit synchronization) state is invalid and CRC (data) is

The permanent RAM block or the content of the RAM mirror in the NvM

each NVRAM block when no default data is configured (by the parameter

techniques to restore ROM data to its corresponding RAM block in case of

unrecoverable data inconsistency of a NV block [\[SWS\\_NvM\\_00387](#page-39-1)**,** 

**7.2.2.7 Implicit recovery of a RAM block with ROM default data**

unmodified during the implicit recovery. ⌋ (SRS\_Mem\_08010)

NvMRomBlockDataAddress or NvMInitBlockCallback). ⌋ ( )

each NVRAM block for the following conditions:

each NVRAM block for the following conditions:

Read attempt from NV succeeds. ⌋ ( )

or the parameter NvMInitBlockCallback).

consistent. ⌋ ( )

inconsistent.

block for the following conditions:

or the parameter NvMInitBlockCallback).

for all NVRAM blocks with configured RAM block CRC in case of RAM block

**7.2.2.6 Recovery of a RAM block with ROM data**

revalidation failure. ⌋ ( )

The default data is configured (by the parameter NvMRomBlockDataAddress

 The permanent RAM block state or the content of the RAM mirror in the NvM module ( in case of explicit synchronization) is invalid and CRC (data) is

**[SWS\_NvM\_00951]** ⌈Implicit recovery shall be provided during NvM\_ReadBlock() or NvM\_ReadPRAMBlock() requests for NVRAM blocks of type NVM\_BLOCK\_NATIVE

**[SWS\_NvM\_00391]** ⌈For explicit recovery with ROM block data the NvM module

NvM\_RestorePRAMBlockDefaults [\[SWS\\_NvM\\_00012\]](#page-98-0) to restore ROM data to its

NvM\_RestorePRAMBlockDefaults shall remain unmodified the data content of the

Hint: The function NvM\_RestoreBlockDefaults or NvM\_RestorePRAMBlockDefaults shall be used by the application to restore ROM data to the corresponding RAM

**[SWS\_NvM\_00174]** ⌈The detection of an incomplete write operation to a NV block is

hardware abstraction. The NvM module expects to get information from the memory hardware abstraction if a referenced NV block is invalid or inconsistent and cannot be

SW-Cs may use NvM\_InvalidateNvBlock to prevent lower layers from delivering old

out of scope of the NvM module. This is handled and detected by the memory

or the parameter NvMInitBlockCallback).

and NVM\_BLOCK\_REDUNDANT. ⌋ (SRS\_Mem\_00018)

shall provide functions NvM\_RestoreBlockDefaults and

**7.2.2.10 Termination of a single block request** 

**7.2.2.8 Explicit recovery of a RAM block with ROM default data**

**[SWS\_NvM\_00392]** ⌈The function NvM\_RestoreBlockDefaults and

**7.2.2.9 Detection of an incomplete write operation to a NV block** 

Read attempt from NV fails. ⌋ ( )

inconsistent.

corresponding RAM block. ⌋ ( )

block every time it is needed. ⌋ ( )

corresponding NV block.

read when requested.

data. ⌋ (SRS\_Mem\_08547)

44 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

error/status field of the corresponding Administrative block [\[SWS\\_NvM\\_00000\]](#page-31-2). ⌋ ( )

**[SWS\_NvM\_00175]** ⌈All asynchronous requests provided by the NvM module (except for NvM\_CancelWriteAll) shall indicate their result in the designated

45 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00181]** ⌈Multiple concurrent single block requests shall be queueable. ⌋

<span id="page-44-1"></span>**[SWS\_NvM\_00176]** ⌈The optional configuration parameter NvMSingleBlockCallback configures the notification via callback on the termination of an asynchronous block

Note: In communication with application SW-C, the ECUC configuration parameter

**[SWS\_NvM\_00393]** ⌈The NvM module shall use a separate variable to store the result of an asynchronous multi block request (NvM\_ReadAll, NvM\_WriteAll

**[SWS\_NvM\_00394]** ⌈The function NvM\_GetErrorStatus [\[SWS\\_NvM\\_00015\]](#page-83-0) shall

request (including NvM\_CancelWriteAll) [SWS\_NvM\_00083] in conjunction with a

return the most recent error/status information of an asynchronous multi block

**[SWS\_NvM\_00395]** ⌈The result of a multi block request shall represent only a

**[SWS\_NvM\_00396]** ⌈The multi block requests provided by the NvM module shall indicate their detailed error/status information in the designated error/status field of

<span id="page-44-2"></span>**[SWS\_NvM\_00179]** ⌈The optional configuration parameter NvMMultiBlockCallback configures the notification via callback on the termination of an asynchronous multi

**7.2.2.12 General handling of asynchronous requests/ job processing**

<span id="page-44-0"></span>**[SWS\_NvM\_00180]** ⌈Every time when CRC calculation is processed within a

request, the NvM module shall calculate the CRC in multiple steps if the referenced NVRAM block length exceeds the number of bytes configured by the parameter

**[SWS\_NvM\_00351]** ⌈For CRC calculation, the NvM module shall use initial values

NvMSingleBlockCallback (ECUC\_NvM\_00506) should be configured to the

request (and for NvM\_ReadAll) [ECUC\_NvM\_00061].⌋ ( )

**7.2.2.11 Termination of a multi block request** 

including NvM\_CancelWriteAll, NvM\_ValidateAll). ⌋ ( )

corresponding Rte\_call\_<p>\_<o> API.

reserved block ID value of 0. ⌋ ( )

common error/status information. ⌋ ( )

each affected Administrative block. ⌋ ( )

block request [\[SWS\\_NvM\\_00028\]](#page-172-1). ⌋ ( )

which are published by the CRC module. ⌋ ( )

NvMCrcNumOfBytes. ⌋ ( )

( )

46 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

<span id="page-45-0"></span>**[SWS\_NvM\_00182]** ⌈The NvM module shall interrupt asynchronous request/job

**[SWS\_NvM\_00184]** ⌈If the invocation of an asynchronous function on the NvM

module leads to a job queue overflow, the function shall return with E\_NOT\_OK. ⌋ ( )

**[SWS\_NvM\_00185]** ⌈On successful enqueuing a request, the NvM module shall set the request result of the corresponding NVRAM block to NVM\_REQ\_PENDING. ⌋ ( )

**[SWS\_NvM\_00270]** ⌈If the NvM module has successfully processed a job, it shall

The NvM module shall offer different kinds of write protection which shall be

configurable. Every kind of write protection is only related to the NV part of NVRAM block, i.e. the RAM block data can be modified but not be written to NV memory.

**[SWS\_NvM\_00325]** ⌈Enabling/Disabling of the write protection is allowed using NvM\_SetBlockProtection function when the NvMWriteBlockOnce is FALSE regardless of the value (True/False) configured for NvMBlockWriteProt. ⌋

**[SWS\_NvM\_00577]** ⌈Enabling/Disabling of the write protection is not allowed using NvM\_SetBlockProtection function when the NvMWriteBlockOnce is TRUE regardless

of the value (True/False) configured for NvMBlockWriteProt. ⌋ (SRS\_Mem\_08009)

**[SWS\_NvM\_00326]** ⌈For all NVRAM blocks configured with NvMBlockWriteProt = TRUE, the NvM module shall enable a default write protection. ⌋ (SRS\_Mem\_08009)

**[SWS\_NvM\_00578]** ⌈The NvM module's environment can explicitly disable the write

**[SWS\_NvM\_00397]** ⌈For NVRAM blocks configured with NvMWriteBlockOnce == TRUE [ECUC\_NvM\_00072], the NvM module shall only write once to the associated

**[SWS\_NvM\_00398]** ⌈For NVRAM blocks configured with NvMWriteBlockOnce == TRUE, the NvM module shall not allow disabling the write protection explicitly using

protection using the NvM\_SetBlockProtection function. ⌋ ( )

NV memory, i.e in case of a blank NV device. ⌋ (SRS\_Mem\_08015)

the NvM\_SetBlockProtection function.[SWS\_NvM\_00450] ⌋ ( )

processing in favor of jobs with immediate priority (crash data). ⌋ ( )

return NVM\_REQ\_OK as request result. ⌋ ( )

**7.2.2.13 NVRAM block write protection**

(SRS\_Mem\_08009)

47 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00952]**⌈ For a block configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE), NvM shall reject any Write/Erase/Invalidate request made prior to the first

This chapter shall give summarized information regarding the internal handling of NVRAM Manager status bits. Depending on different API calls, the influence on the status of RAM blocks shall be described in addition to the specification items located in chapter [8.1.3.](#page-78-0) The following figures depict the state transitions of RAM blocks.

Note: In case of a reset, the write protection flag of a block configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE), from the NvM Administrative block, is cleared. In order to reactivate the protection, the block must be read prior to a first Write/Erase/Invalidate request being processed, in order to set the write proctection only for a block that is valid and consistent. The first read request can be done either

as a single block request or as part of NvM\_ReadAll.

**7.2.2.14 Validation and modification of RAM block data**

read request.⌋()

48 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00344]** ⌈ If the API for modifying the RAM block status has been

disabled in configuration (via NvMSetRamBlockStatusApi or

INVALID / UNCHANGED *responsibilities* must not WriteAll

State is preserved until at least one exit condition is

Read/ReadAll for block successful OR Write/WriteAll for block successful

**Figure 10: RAM Block States**

<span id="page-47-0"></span>Since entering and preserving a state can be done based on multiple conditions and

placing them all in the above figure would make it difficult to understand, more detailed explanations are provided in the following subchapters. The INVALID / CHANGED state is not detailed as it can never be reached (as mentioned in the

After the Initialization the RAM Block is in state INVALID/UNCHANGED until it is updated via NvM\_ReadAll, which causes a transition to state VALID/UNCHANGED. In this state WriteAll is not allowed. This state is left, if the NvM\_SetRamBlockStatus is invoked. If there occurs a CRC error the RAM Block changes to state INVALID again, which than can be left via the implicit or explicit error recovery mechanisms. After error recovery the block is in state VALID/CHANGED as the content of the RAM

Write/WriteAll ongoing for block OR Read/ReadAll gives default data OR RestoreBlockDefaults performed OR RamBlockStatus == TRUE

met

UNINITIALIZED

NvM\_Init

Initial

Read/ReadAll for block successful OR Write/WriteAll for block successful

Erase/Invalidate successful OR Read/ReadAll for block not successful OR Write/WriteAll for block not successful OR

RamBlockStatus == FALSE

Power-On Reset

VALID / UNCHANGED *responsibilities*

may ReadAll must not WriteAll *constraints*

{RAM==NV}

figure above).

differs from the NVRAM content.

AUTOSAR CP R20-11

INVALID / CHANGED *constraints* {it can never occur}

VALID / CHANGED *responsibilities* must not ReadAll must WriteAll

*constraints*

{RAM != NV}

Write/WriteAll ongoing for block OR Read/ReadAll gives default data OR RestoreBlockDefaults performed OR RamBlockStatus == TRUE

Erase/Invalidate successful OR Read/ReadAll for block not successful OR Write/WriteAll for block not successful OR

RamBlockStatus == FALSE

49 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

NvMBlockUseSetRamBlockStatus) the NvM module shall treat a RAM block or the RAM mirror in the NvM module (in case of explicit synchronization) as valid and changed when writing data in the corresponding NV block, i.e. during NvM\_WriteAll,

the NvM module shall write each permanent RAM block to NV memory.⌋

disabled in configuration (via NvMSetRamBlockStatusApi or

**7.2.2.14.1 The VALID / UNCHANGED state**

shall copy each NVRAM block to RAM if configured accordingly. ⌋

**[SWS\_NvM\_00345]** ⌈ If the API for modifying the RAM block status has been

NvMBlockUseSetRamBlockStatus) the NvM module shall treat a RAM block as invalid when reading data from NV block, i.e. during NvM\_ReadAll, the NvM module

**[SWS\_NvM\_00696]** ⌈In case of an unsuccessful block read attempt, it is the

responsibility of the application to provide valid data before the next write attempt. ⌋

**[SWS\_NvM\_00472]** ⌈In case a RAM block is successfully copied to NV memory the RAM block state shall be set to "valid/unmodified" afterwards.⌋ (SRS\_Mem\_08541)

This state implies that the contents of the RAM Block are either identical to the

Block - a potential change was not yet indicated. For a DATASET block these conditions apply to he RAM contents of the instance that was last processed. Also, the last block operation was successful and the block was not invalidated by request.

To enter the VALID / UNCHANGED state, at least of the following must occur:

1. NvM\_ReadAll() read successfully the block

4. NvM\_WriteAll() wrote successfully the block

The VALID / UNCHANGED state is preserved while:

default data)

read or write

AND

2. NvM\_ReadBlock finished successfully for the block 3. NvM\_WriteBlock finished successfully for the block

contents of the corresponding NV Block or - if the application has accessed the RAM

the last read or write for a BlockID was successful (no error and no retrieval of

the application has not indicated a potential change of RAM block since last

(SRS\_Mem\_08550)

(SRS\_Mem\_08550)

(SRS\_Mem\_08550)

50 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**7.2.2.14.2 The VALID / CHANGED state**

block state to become VALID / CHANGED.

2. NvM\_WriteBlock is called for the block 3. NvM\_WriteAll will also process the block

The VALID / CHANGED state is preserved while:

**7.2.2.14.3 The INVALID / UNCHANGED state**

OR

OR

OR

OR

block

This state implies that the contents of the RAM Block potentially differ from the

To enter the VALID / CHANGED state, at least one of the following must occur: 1. NvM\_SetRamBlockStatus called with TRUE for the block

4. NvM\_ReadBlock called for the block gives default data

7. NvM\_ValidateAll processed successfully the block

a block owner has indicated a potential change of RAM block

6. NvM\_ReadAll gives default data when processign the block

5. NvM\_RestoreBlockDefaults called for the block finishes successfully

default data was retrieved (implicitly or explicitly) for the block upon last read

This state implies that the NV Block is invalid. For a DATASET block this means that

To enter the INVALID / UNCHANGED state, at least one of the following must occur:

2. NvM\_ReadBlock indicates invalidation by user request for the block 3. NvM\_ReadBlock indicates corrupted data (if CRC configured) for the

4. NvM\_ReadBlock indicates wrong StaticID (if configured) for the block

the block state is unknown at the time (early init, until ReadAll or first operation

the NV Block contents are invalid for the last instance that was processed.

1. NvM\_SetRamBlockStatus called with FALSE for the block

5. NvM\_WriteBlock finished non-successfully for the block

7. NvM\_InvalidateNvBlock finished successfully for the block 8. NvM\_EraseNvBlock finished successfully for the block

6. NvM\_WriteAll non-successful write for the block

the block was detected as corrupted or with wrong StaticID

the last successful operation on the block was an invalidation

The INVALID / UNCHANGED state is preserved while:

requested for a given block)

contents of the corresponding NV Block. For a DATASET block this condition applies to the RAM contents of the instance that was last processed. Also, the last operation for the block was successsful and the block was not invalidated by request. The block owner can signal a potential RAM contents changed for the block causing the

51 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

<span id="page-50-2"></span>**7.2.2.15.2 Read requests (NvM\_ReadBlock or NvM\_ReadPRAMBlock)**

4. An application can use polling to get the status of the request or can be

the current read failed and no default data

**and NVRAM manager**

and a proper synchronization is guaranteed.

operations (details see below).

NvM module

RAM block: The application and the NvM module.

the last successful operation on the block was an erase

<span id="page-50-0"></span>**7.2.2.15 Communication and implicit synchronization between application** 

To minimize locking/unlocking overhead or the use of other synchronization methods, the communication between applications and the NvM module must follow a strict sequence of steps which is described below. This ensures a reliable communication between applications and the NvM module and avoids data corruption in RAM blocks

This access model assumes that two parties are involved in communication with a

**[SWS\_NvM\_00697]** ⌈If several applications are using the same RAM block it is not the job of the NvM module to ensure the data integrity of the RAM block. In this case, the applications have to synchronize their accesses to the RAM block and have to guarantee that no unsuitable accesses to the RAM block take place during NVRAM

Especially if several applications are sharing a NVRAM block by using (different) temporary RAM blocks, synchronization between applications becomes more

<span id="page-50-1"></span>**7.2.2.15.1 Write requests (NvM\_WriteBlock or NvM\_WritePRAMBlock)**

request for implicit synchronization between application and NVRAM manager:

although the request has not been initiated by this application.

All applications have to adhere to the following rules. ⌋ ( )

which transfers control to the NvM module.

contents of the RAM block may be read.

modifications. ⌋ (SRS\_Mem\_00013)

informed via a callback function asynchronously.

complex and this is not handled by the NvM module, too. In case of using callbacks as notification method, it could happen that e.g. an application gets a notification

**[SWS\_NvM\_00698]** ⌈Applications have to adhere to the following rules during write

1. The application fills a RAM block with the data that has to be written by the

2. The application issues the NvM\_WriteBlock or NvM\_WritePRAMBlock request

3. From now on the application must not modify the RAM block until success or failure of the request is signaled or derived via polling. In the meantime the

5. After completion of the NvM module operation, the RAM block is reusable for

OR

52 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00701]** ⌈Applications have to adhere to the following rules during multi block read requests for implicit synchronization between application and NVRAM

**[SWS\_NvM\_00699]** ⌈Applications have to adhere to the following rules during read request for implicit synchronization between application and NVRAM manager:

from the NvM module's side.

informed via a callback function.

from the NvM modules side.

informed via a callback function.

**7.2.2.15.4 Multi block read requests (NvM\_ReadAll)**

**NvM\_RestorePRAMBlockDefaults)**

the NvM module.

manager:

startup.

manager:

module.

1. The application provides a RAM block that has to be filled with NVRAM data

2. The application issues the NvM\_ReadBlock request which transfers control to

5. After completion of the NvM module operation, the RAM block is available with

3. From now on the application must not read or write to the RAM block until success or failure of the request is signaled or derived via polling. 4. An application can use polling to get the status of the request or can be

new data for use by the application. ⌋ (SRS\_Mem\_00013)

2. The application issues the NvM\_RestoreBlockDefaults or

**7.2.2.15.3 Restore default requests (NvM\_RestoreBlockDefaults and** 

**[SWS\_NvM\_00700]** ⌈Applications have to adhere to the following rules during

restore default requests for implicit synchronization between application and NVRAM

1. The application provides a RAM block, which has to be filled with ROM data

3. From now on the application must not read or write to the RAM block until success or failure of the request is signaled or derived via polling. 4. An application can use polling to get the status of the request or can be

the ROM data for use by the application. ⌋ (SRS\_Mem\_08548)

This request may be triggered only by the BSW Mode Manager at system startup. This request fills all configured permanent RAM blocks with necessary data for

If the request fails or the request is handled only partially successful, the NVRAM-Manager signals this condition to the DEM and returns an error to the BSW Mode Manager. The DEM and the BSW Mode Manager have to decide about further measures that have to be taken. These steps are beyond the scope of the NvM module and are handled in the specifications of DEM and BSW Mode Manager.

NvM\_RestorePRAMBlockDefaults request which transfers control to the NvM

5. After completion of the NvM module operation, the RAM block is available with

53 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**7.2.2.16 Normal and extended runtime preparation of NVRAM blocks**

The BSW Mode Manager issues the NvM\_ReadAll.

can be informed via a callback function.

the RTE to start each SW-C individually. ⌋ ( )

**7.2.2.15.5 Multi block write requests (NvM\_WriteAll)**

are handled in the specifications of the BSW Mode Manager.

can be informed via a callback function. ⌋ ( )

**7.2.2.15.6 Cancel Operation (NvM\_CancelWriteAll)**

**7.2.2.15.7 Modification of administrative blocks**

control to the NvM module.

manager:

Mode Manager. ⌋ ( )

NVRAM block (ref. to ch. [7.1.3.4\)](#page-28-2).

until the pending job has finished. ⌋ ( )

1. The BSW Mode Manager can use polling to get the status of the request or

2. During NvM\_ReadAll, a single block callback (if configured) will be invoked after having completely processed a NVRAM block. These callbacks enable

This request must only be triggered by the BSW Mode Manager at shutdown of the system. This request writes the contents of all modified permanent RAM blocks to NV memory. By calling this request only during ECU shutdown, the BSW Mode Manager can ensure that no SW component is able to modify data in the RAM blocks until the end of the operation. These measures are beyond the scope of the NvM module and

**[SWS\_NvM\_00702]** ⌈Applications have to adhere to the following rules during multi block write requests for implicit synchronization between application and NVRAM

1. The BSW Mode Manager issues the NvM\_WriteAll request which transfers

2. The BSW Mode Manager can use polling to get the status of the request or

This request cancels a pending NvM\_WriteAll request. This is an asynchronous

**[SWS\_NvM\_00703]** ⌈NvM\_CancelWriteAll request shall only be used by the BSW

For administrative purposes an administrative block is part of each configured

**[SWS\_NvM\_00704]** ⌈If there is a pending single-block operation for a NVRAM block, the application is not allowed to call any operation that modifies the administrative block, like NvM\_SetDataIndex, NvM\_SetBlockProtection, NvM\_SetRamBlockStatus,

request and can be called to terminate a pending NvM\_WriteAll request.

54 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00512]** ⌈The NvM module must not allocate a RAM mirror if no block is

This subchapter is supposed to provide a short summary of normal and extended runtime preparation of NVRAM blocks. The detailed behavior regarding the handling

Depending on the two configuration parameters NvMDynamicConfiguration and NvMResistantToChangedSw the NVRAM Manager shall behave in different ways

stored configuration ID (see **[SWS\\_NvM\\_00034](#page-200-2)**) and continue with the normal

If NvMDynamicConfiguration is set to FALSE, the NVRAM Manager shall ignore the

runtime preparation of NVRAM blocks. In this case the RAM block shall be checked for its validity. If the RAM block content is detected to be invalid the NV block shall be checked for its validity. A NV block which is detected to be valid shall be copied to its assigned RAM block. If an invalid NV Block is detected default data shall be loaded. If NvMDynamicConfiguration is set to TRUE and a configuration ID mismatch is detected, the extended runtime preparation shall be performed for those NVRAM blocks which are configured with NvMResistantToChangedSw(FALSE). In this case default data shall be loaded independent of the validity of an assigned RAM or NV

**7.2.2.17 Communication and explicit synchronization between application** 

 The advantage is that applications can control their data in a better way. They are responsible for copying consistent data to and from the NvM module's RAM mirror, so they know the point in time. The RAM block is never in an

 The drawbacks are the additional RAM which needs to have the same size as the largest NVRAM block that uses this mechanism and the necessity of an

additional copy between two RAM locations for every operation. This mechanism especially enables the sharing of NVRAM blocks by different applications, if there is a module that synchronizes these applications and is the

**[SWS\_NvM\_00511]** ⌈For every NVRAM block there shall be the possibility to configure the usage of an explicit synchronization mechanism by the parameter

In contrast to the implicit synchronization between the application and the NvM module (see section [7.2.2.15\)](#page-50-0) an optional (i.e. configurable) explicit synchronization mechanism is available. It is realized by a RAM mirror in the NvM module. The data is transferred by the application in both directions via callback routines, called by the

of NVRAM blocks during start-up is specified in chapter [8.1.3.3.1.](#page-114-0)

during start-up, i.e. while processing the request NvM\_ReadAll().

block.

NvM module.

**and NVRAM manager**

Here is a short analysis of this mechanism:

NvMBlockUseSyncMechanism. ⌋ ( )

inconsistent state due to concurrent accesses.

owner of the NVRAM block from the NvM module's perspective.

configured to use the explicit synchronization mechanism. ⌋ ( )

55 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00513]** ⌈The NvM module shall allocate only one RAM mirror if at least one block is configured to use the explicit synchronization mechanism. This RAM mirror must not exceed the size of the longest NVRAM block configured to use the

**[SWS\_NvM\_00514]** ⌈The NvM module shall use the internal mirror as buffer for all

NvMBlockUseSyncMechanism == TRUE. The buffer must not be used for the other

NvMWriteRamBlockToNvCallback in order to copy the data from the RAM block to the mirror for all NVRAM blocks with NvMBlockUseSyncMechanism == TRUE. This

NvMReadRamBlockFromNvCallback in order to copy the data from the mirror to the RAM block for all NVRAM blocks with NvMBlockUseSyncMechanism == TRUE. This

NvMReadRamBlockFromNvCallback return E\_NOT\_OK, then the NvM module shall retry the routine call NvMRepeatMirrorOperations times. Thereafter the single block read job shall set the block specific request result to NVM\_REQ\_NOT\_OK and shall

**[SWS\_NvM\_00839]** ⌈In the case the NvMReadRamBlockFromNvCallback routine returns E\_NOT\_OK, the NvM module shall retry the routine call in the next call of the

NvMWriteRamBlockToNvCallback return E\_NOT\_OK, then the NvM module shall retry the routine call NvMRepeatMirrorOperations times. Thereafter the single block write job shall set the block specific request result to NVM\_REQ\_NOT\_OK and shall

**[SWS\_NvM\_00840]** ⌈In the case the NvMWriteRamBlockToNvCallback routine

**[SWS\_NvM\_00837]** ⌈During a multi block request (NvM\_WriteAll) if the routines NvMWriteRamBlockToNvCallback return E\_NOT\_OK, then the NvM module shall retry the routine call NvMRepeatMirrorOperations times. Thereafter the job of the

returns E\_NOT\_OK, the NvM module shall retry the routine call in the next call of the

operations that read and write the RAM block of those NVRAM blocks with

**[SWS\_NvM\_00515]** ⌈The NvM module shall call the routine

routine must not be used for the other NVRAM blocks. ⌋ ( )

**[SWS\_NvM\_00516]** ⌈The NvM module shall call the routine

routine must not be used for the other NVRAM blocks. ⌋ ( )

report NVM\_E\_REQ\_FAILED to the DEM. ⌋ ( )

report NVM\_E\_REQ\_FAILED to the DEM. ⌋ ( )

**[SWS\_NvM\_00517]** ⌈During a single block request if the routines

**[SWS\_NvM\_00579]** ⌈During a single block request if the routines

explicit synchronization mechanism. ⌋ ( )

NVRAM blocks. ⌋ ( )

NvM\_MainFunction.⌋()

NvM\_MainFunction.⌋()

56 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00706]** ⌈Applications have to adhere to the following rules during read request for explicit synchronization between application and NVRAM manager:

1.The application provides a RAM block that has to be filled with NVRAM data

**7.2.2.17.2 Read requests (NvM\_ReadBlock or NvM\_ReadPRAMBlock)**

function NvM\_WriteAll shall set the block specific request result to

function NvM\_ReadAll shall set the block specific request result to

NVM\_REQ\_NOT\_OK and shall report NVM\_E\_REQ\_FAILED to the DEM.⌋()

**[SWS\_NvM\_00838]** ⌈ During a multi block request (NvM\_ReadAll) if the routines NvMReadRamBlockFromNvCallback return E\_NOT\_OK, then the NvM module shall retry the routine call NvMRepeatMirrorOperations times. Thereafter the job of the

NVM\_REQ\_NOT\_OK and shall report NVM\_E\_REQ\_FAILED to the DEM. ⌋ ()

must not have a permanent RAM image configured. ⌋ (SRS\_Mem\_08534)

The following two sections clarify the differences when using the explicit synchronization mechanism, compare to [7.2.2.15.1](#page-50-1) and [7.2.2.15.2.](#page-50-2)

NvM module.

request.

**7.2.2.17.1 Write requests (NvM\_WriteBlock or NvM\_WritePRAMBlock)**

**[SWS\_NvM\_00705]** ⌈Applications have to adhere to the following rules during write request for explicit synchronization between application and NVRAM manager:

1. The application fills a RAM block with the data that has to be written by the

4. If the routine NvMWriteRamBlockToNvCallback is called by the NvM module, then the application has to provide a consistent copy of the RAM block to the

The application can use the return value E\_NOT\_OK in order to signal that

NvMRepeatMirrorOperations times and then postpones the request and

6. From now on the application can read and write the RAM block again. 7. An application can use polling to get the status of the request or can be

Note: The application may combine several write requests to different positions in one RAM block, if NvM\_WriteBlock or NvM\_WritePRAMBlock was requested, but not yet processed by the NvM module. The request was not processed, if the callback

2. The application issues the NvM\_WriteBlock or NvM\_WritePRAMBlock

NvMWriteRamBlockToNvCallback is called by the NvM module.

3. The application might modify the RAM block until the routine

data was not consistent. The NvM module will accept this

5. Continuation only if data was copied to the NvM module:

informed via a callback routine asynchronously.

routine NvMWriteRamBlockToNvCallback was not called. ⌋ ( )

destination requested by the NvM module.

continues with its next request.

from the NvM module's side.

**[SWS\_NvM\_00904]** ⌈If a block has explicit synchronization configured for it then it

2.The application issues the NvM\_ReadBlock or NvM\_ReadPRAMBlock request.

4.If the routine NvMReadRamBlockFromNvCallback is called by the NvM module, then the application copy the data from the destination given by the NvM

E\_NOT\_OK in order to signal that data was not copied. The NvM module will

NvMReadRamBlockFromNvCallback is called by the NvM module.

module to the RAM block.The application can use the return value

accept this NvMRepeatMirrorOperations times and then postpones the

7.The application can use polling to get the status of the request or can be

Note: The application may combine several read requests to different positions in one NV block, if NvM\_ReadBlock or NvM\_ReadPRAMBlock was requested, but not yet processed by the NvM module. The request was not processed, if the callback

Note: NvM\_RestoreBlockDefaults and NvM\_RestorePRAMBlockDefaults works

This request may be triggered only by the BSW Mode Manager at system startup. This request fills all configured permanent RAM blocks with necessary data for

If the request fails or the request is handled only partially successful, the NVRAM-Manager signals this condition to the DEM and returns an error to the BSW Mode Manager. The DEM and the BSW Mode Manager have to decide about further measures that have to be taken. These steps are beyond the scope of the NvM module and are handled in the specifications of DEM and BSW Mode Manager.

2. The BSW Mode Manager can use polling to get the status of the request or

(NvM\_ReadRamBlockFromNvm) is configured for a block it will be called by the NvM module. In this callback the application shall copy the data from the destination given by the NvM module to the RAM block.The application can use the return value E\_NOT\_OK in order to signal that data was not copied. The NvM module will accept this NvMRepeatMirrorOperations times and then

3.The application might modify the RAM block until the routine

5.Continuation only if data was copied from the NvM module: 6.Now the application finds the NV block values in the RAM block.

request and continues with its next request.

routine NvMReadRamBlockFromNvCallback was not called.

**7.2.2.17.3 Multi block read requests (NvM\_ReadAll)**

1. The BSW Mode Manager issues the NvM\_ReadAll.

3. During NvM\_ReadAll job, if a synchronization callback

can be informed via a callback function.

report the read operation as failed.

informed via a callback routine.

similarly to NvM\_ReadBlock. ⌋ ( )

startup.

Normal operation:

57 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

58 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

Note: NVRAM Manager stores the NV Block Header including the Static Block ID in the NV Block each time the block is written to NV memory. When a block is read, its

Static Block ID is compared to the requested block ID. This permits to detect

4. Now the application finds the NV block values in the RAM block if the read

5. During NvM\_ReadAll, a single block callback (if configured) will be invoked after having completely processed a NVRAM block. These callbacks enable

6. After processing of the last block and calling its single block callback (if configured), the multi block callback (if configured) will be invoked.

This request must only be triggered by the BSW Mode Manager at shutdown of the system. This request writes the contents of all modified permanent RAM blocks to NV memory. By calling this request only during ECU shutdown, the BSW Mode Manager can ensure that no SW component is able to modify data in the RAM blocks until the end of the operation. These measures are beyond the scope of the NvM module and

1. The BSW Mode Manager issues the NvM\_WriteAll request which transfers

(NvM\_WriteRamBlockToNvM) is configured for a block it will be called by the NvM module. In this callback the application has to provide a consistent copy

The application can use the return value E\_NOT\_OK in order to signal that

NvMRepeatMirrorOperations times and then report the write operation as

4. The BSW Mode Manager can use polling to get the status of the request or

of the RAM block to the destination requested by the NvM module.

operation was successful.

Normal operation:

failed.

control to the NvM module.

the RTE to start each SW-C individually.

**7.2.2.17.4 Multi block write requests (NvM\_WriteAll)**

are handled in the specifications of the BSW Mode Manager.

2. During NvM\_WriteAll job, if a synchronization callback

data was not consistent. The NvM module will accept this

3. Now the application can read and write the RAM block again.

can be informed via a callback function.

hardware failures which cause a wrong block to be read.

**7.2.2.18 Static Block ID Check**

**[SWS\_NvM\_00523]** ⌈The NVRAM Manager shall store the Static Block ID field of the

**[SWS\_NvM\_00524]** ⌈The NVRAM Manager shall check the Block Header each time

**[SWS\_NvM\_00580]** ⌈If the Static Block ID check fails then the read error recovery is

Hint: A check shall be made during configuration to ensure that all Static Block IDs

**[SWS\_NvM\_00526]** ⌈If the NVRAM manager detects a failure during a read

**[SWS\_NvM\_00581]** ⌈If the NVRAM manager detects a failure during a read

**[SWS\_NvM\_00582]** ⌈If the NVRAM manager detects a failure during a read

**[SWS\_NvM\_00583]** ⌈If the NVRAM manager detects a failure during a read

before continuing to read the redundant NV Block. ⌋ (SRS\_Mem\_00129)

continuing to read the redundant NV Block. ⌋ (SRS\_Mem\_08554)

continuing to read the ROM Block. ⌋ (SRS\_Mem\_08554)

before continuing to read the ROM Block. ⌋ ( )

enabled by NVM\_WRITE\_VERIFICATION.

**7.2.2.20 Write Verification**

operation from NV memory, a CRC error then one or more additional read attempts shall be made, as configured by NVM\_MAX\_NUM\_OF\_READ\_RETRIES, before

operation from NV memory, a CRC error then one or more additional read attempts shall be made, as configured by NVM\_MAX\_NUM\_OF\_READ\_RETRIES, before

operation from NV memory, a Static Block ID check then one or more additional read attempts shall be made, as configured by NVM\_MAX\_NUM\_OF\_READ\_RETRIES,

operation from NV memory, a Static Block ID check then one or more additional read attempts shall be made, as configured by NVM\_MAX\_NUM\_OF\_READ\_RETRIES,

Block Header each time the block is written to NV memory. ⌋ (SRS\_Mem\_08555)

the block is read from NV memory.⌋( SRS\_Mem\_08555)

NVM\_E\_WRONG\_BLOCK\_ID is reported to DEM. ⌋()

initiated.

are unique. ⌋ ( )

**7.2.2.19 Read Retry**

**[SWS\_NvM\_00525]** ⌈If the Static Block ID check fails then the failure

59 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

When a RAM Block is written to NV memory the NV block shall be immediately read

back and compared with the original content in RAM Block if the behaviour is

60 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00527]** ⌈Comparison between original content in RAM Block and the block read back shall be performed in steps so that the number of bytes read and

**[SWS\_NvM\_00528]** ⌈If the original content in RAM Block is not the same as read back then the production code error NVM\_E\_VERIFY\_FAILED shall be reported to

**[SWS\_NvM\_00529]** ⌈If the original content in RAM Block is not the same as read

**[SWS\_NvM\_00530]** ⌈If the read back operation fails then no read retries shall be

**[SWS\_NvM\_00897]** ⌈If the original content in RAM Block is not the same as read back, for the initial write attempt as well as for all the configured retries, then NvM

SRS\_Mem\_08554, SWS\_NvM\_08541, SRS\_Mem\_00030, SRS\_Mem\_08556)

In order to avoid unnecessary write operations in NV memory, if the NV data of a specific RAM Block was not updated during runtime, the NvM module offers a CRC based compare mechanism which can be applied while processing a write job.

**[SWS\_NvM\_00849]** ⌈The NvM module shall provide an option to skip writing of

**[SWS\_NvM\_00850]** ⌈For every NVRAM Block there shall be the possibility to configure the usage of the CRC based compare mechanism by the parameter NvMBlockUseCRCCompMechanism if the parameter NvMBlockUseCrc is set to

Note: In general, there is a risk that some changed content of an RAM Block leads to the same CRC as the initial content so that an update might be lost if this option is used. Therefore this option should be used only for blocks where this risk can be

unchanged data by implementing a CRC based compare mechanism.⌋

back then write retries shall be performed as specified in this document.⌋(

shall set as request result NVM\_REQ\_NOT\_OK. ⌋ (SRS\_Mem\_00017,

compared is not greater than as specified by the configuration parameter

NVM\_WRITE\_VERIFICATION\_DATA\_SIZE. ⌋ (SRS\_Mem\_08554,

SRS\_Mem\_08556)

performed. ⌋ ( )

(SRS\_Mem\_00136)

true.⌋ (SRS\_Mem\_00136)

tolerated.

DEM.⌋( SRS\_Mem\_08556)

SRS\_Mem\_08554, SRS\_Mem\_08556)

**7.2.2.21 Comparing NV data in NvM**

61 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

as mode, NVM\_REQ\_PENDING. ⌋ (SRS\_MEM\_00125, SRS\_MEM\_00020)

operation, NvM shall inform the BswM when it starts to process the block, as being pending, by calling the BswM\_NvM\_CurrentBlockMode with the related Block ID and,

**7.2.2.22 NvM and BswM interaction**

request state change. ⌋ ( )

SRS\_MEM\_08533)

SRS\_MEM\_00020)

(SRS\_MEM\_00125, SRS\_MEM\_00020)

**[SWS\_NvM\_00745]** ⌈ The NvM shall use the BswM API

shall not call the configured multiblock callback. ⌋ ( )

**[SWS\_NvM\_00746]** ⌈ The NvM shall use the BswM API

block request acceptance (as being pending) and result. ⌋ ( )

BswM\_NvM\_CurrentJobMode() when it needs to inform the BswM about a multiblock

**[SWS\_NvM\_00950]** ⌈ If NvMBswMMultiBlockJobStatusInformation is true, the NvM

BswM\_NvM\_CurrentBlockMode() when it needs to inform the BswM about a single

**[SWS\_NvM\_00888]** ⌈If NvMBswMMultiBlockJobStatusInformation is true, when NvM accepts a multiblock operation the NvM shall inform the BswM about the accepted multiblock operation as being pending, by calling the BswM\_NvM\_CurrentJobMode

with the related multiblock request type and, as mode, NVM\_REQ\_PENDING.⌋ (SRS\_MEM\_00020, SRS\_MEM\_00136, SRS\_MEM\_08535, SRS\_MEM\_08533)

**[SWS\_NvM\_00889]** ⌈If NvMBswMMultiBlockJobStatusInformation is true, when a multiblock operation finishes or is canceled the NvM shall inform the BswM about the result of the multiblock operation, by calling the BswM\_NvM\_CurrentJobMode with the related multiblock request type and, as mode, the outcome of the multiblock

**[SWS\_NvM\_00890]** ⌈If NvMBswMBlockStatusInformation is true, when NvM accepts a single block operation the NvM shall inform the BswM about the accepted single block operation as being pending, by calling the BswM\_NvM\_CurrentBlockMode with

the related Block ID and, as mode, NVM\_REQ\_PENDING.⌋ (SRS\_MEM\_00125,

**[SWS\_NvM\_00891]** ⌈If NvMBswMBlockStatusInformation is true, when a single block operation finishes or is canceled the NvM shall inform the BswM about the result of the single block operation, by calling the BswM\_NvM\_CurrentBlockMode with the related Block ID and, as mode, the outcome of the singleblock operation. ⌋

**[SWS\_NvM\_00892]** ⌈If NvMBswMBlockStatusInformation is true and NvM has a multiblock operation ongoing, for each block processed due to the multiblock

operation. ⌋ (SRS\_MEM\_00020, SRS\_MEM\_00136, SRS\_MEM\_08535,

62 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00949]** ⌈ If NvMBswMBlockStatusInformation is true and NvM has a multiblock operation ongoing, for each block processed due to the multiblock

The NvM\_SetBlockLockStatus API service shall only be usable by BSW

NvM\_WriteBlock, NvM\_WritePRAMBlock, NvM\_InvalidateNvBlock,

Components, it is not published as Service in the SWC-Description. Thus it will not

**[SWS\_NvM\_00751]** ⌈ If the function NvM\_SetBlockLockStatus was called with the parameter BlockLocked as TRUE, the NvM shall guarantee that the NV contents associated to the NVRAM block identified by BlockId, will not be modified by any request. The Block shall be skipped during NvM\_WriteAll, other requests, that are

**[SWS\_NvM\_00752]** ⌈ If the function NvM\_SetBlockLockStatus was called with the parameter BlockLocked as TRUE, the NvM shall guarantee that at next start-up, during processing of NvM\_ReadBlock or NvM\_ReadPRAMBlock, this NVRAM block

**[SWS\_NvM\_00753]** ⌈ If the function NvM\_SetBlockLockStatus was called with the parameter BlockLocked as FALSE, the NvM shall guarantee normal processing of

NvM\_SetBlockLockStatus shall not be changeable by NvM\_SetRamBlockStatus, nor

Save new Data for an NVRAM block via diagnostic services into NV memory. These data shall be made available to the SW-C(s) with next ECU start-up, i.e. they shall neither be overwritten by a request originating from an SW-C, nor be overwritten with

**[SWS\_NvM\_00754]** ⌈ The BlockLocked setting made using the function

permanent RAM block's data during shut-down (NvM\_WriteAll).

(SRS\_MEM\_00125, SRS\_MEM\_00020)

NvM\_EraseNvBlock, shall be rejected.⌋ ( )

shall be loaded from NV memory. ⌋ ( )

by NvM\_SetBlockProtection. ⌋ ( )

**7.2.2.23.2 Usage (by DCM):**

**7.2.2.23.1 Use Case**

this NVRAM block as specified by AUTOSAR. ⌋ ( )

be accessible via RTE.

**7.2.2.23 NvM behaviour in case of Block locked** 

operation, NvM shall inform the BswM about the result of the processing of the block when the block is finished processing, by calling the BswM\_NvM\_CurrentBlockMode with the related Block ID and, as mode, the outcome of the singleblock operation. ⌋

1. DCM requests NvM\_SetBlockLockStatus(<BlockId>, FALSE), in order

3. DCM polls for completion of write request (using NvM\_GetErrorStatus())

to re-enable writing to this block. (It might be locked by executing this

2. DCM requests NvM\_WriteBlock(<blockId>, <DataBuffer>)

The block data is compressed before it is written to NV memory. The type of

The drawback is always a higher runtime for writing or reading the data.

The use-case is for larger data blocks with changes of only smaller junks (like drivecycle logging). The goal is that not the whole block needs to be written to NV memory

The block split would divide the block in multiple sub-blocks and only the changed sub-blocks would be written. Alternatively, only the changed delta could be written.

4. On success (NVM\_REQ\_OK), the DCM issues

NvM\_SetBlockLockStatus(<BlockId>, TRUE).

compression (block split, compression, delta) is vendor-specific.

Anyway, any data compression algorithm could be used.

NvM shall compress the stored data in NV memory. ⌋()

**7.2.2.25 Block Ciphering**

provides the plain data to the user.

to the device.

procedure before).

**7.2.2.24 Block Compression**

to reduce the overall write-cycles.

63 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00966]**⌈ DRAFT In case the NvMBlockUseCompression is set to true, the

For security purposes NvM supports synchronous encryption and decryption via

> Write data: NvM encrypts the plain user data and then forwards the ciphered data

> Read data: NvM reads the ciphered data from device, decrypts the data and finally

To check the integrity of the ciphered data a CRC can be configured (as usual). NvM will then calculate the CRC over encrypted data and recalculate and check the CRC

The user always works with plain data, the NV RAM stores the ciphered data:

CSM module using symmetric 16 byte aligned algorithms, e.g. AES128.

before decryption: the CRC always matches the ciphered data.

64 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

CRYPTO\_E\_OK, the NvM shall continue the read job with the new length given in

**[SWS\_NvM\_00976]** ⌈ In case NvMBlockCipheringRef is given, the NvM shall before forwarding the write request to MemIf encrypt the plain data using Csm\_Encrypt()

**[SWS\_NvM\_00977]** ⌈ In case Csm\_Encrypt() returns a CRYPTO\_E\_BUSY, the NvM shall retry to redo the job. After NvMCsmRetryCounter times of retry the NvM shall abort the write job and set the NvM result to NVM\_REQ\_NOT\_OK and signal an

CRYPTO\_E\_BUSY or CRYPTO\_E\_OK, the NvM shall abort the write job and set the

CRYPTO\_E\_OK, the NvM shall continue the write job (e.g. with the CRC calculation)

**[SWS\_NvM\_00980]** ⌈ In case NvMBlockCipheringRef is given, the NvM shall before

**[SWS\_NvM\_00981]** ⌈ In case Csm\_Decrypt() returns a CRYPTO\_E\_BUSY, the NvM shall retry to redo the job. After NvMCsmRetryCounter times of retry the NvM shall abort the read job and set the NvM result to NVM\_REQ\_NOT\_OK and signal an error

CRYPTO\_E\_BUSY or CRYPTO\_E\_OK, the NvM shall abort the read job and set the

If the CRC does not match, NvM will not decrypt the data but abort the job with

**[SWS\_NvM\_00982]** ⌈ In case Csm\_Decrypt() returns any other error than

NvM result to NVM\_REQ\_NOT\_OK and signal an error via NvM\_JobError

**[SWS\_NvM\_00983]** ⌈ In case Csm\_Decrypt() returns successfully with

The CRC calculation (if configured) shall be done over the encrypted data.

**[SWS\_NvM\_00978]** ⌈ In case Csm\_Encrypt() returns any other error than

NvM result to NVM\_REQ\_NOT\_OK and signal an error via NvM\_JobError

**[SWS\_NvM\_00979]** ⌈ In case Csm\_Encrypt() returns successfully with

NvMNvBlockNVRAMDataLength the development error NVM\_E\_BLOCK\_

forwarding the read request to application decrypt the stored data using Csm\_Decrypt() with the CSM job given in NvMCsmDecryptionJobReference.

The CRC check (if configured) shall be done over the encrypted data.

with the new length given in NvMNvBlockNVRAMDataLength. In case of the returned length in resultLengthPtr is different to the

CHIPHER\_LENGTH\_MISSMATCH shall be triggerd. ⌋ ( )

with the CSM job given in NvMCsmEncryptionJobReference.

error via NvM\_JobErrorNotification().⌋ ( )

NVM\_REQ\_INTEGRITY\_FAILED.

via NvM\_JobErrorNotification() .⌋ ( )

⌋ ( )

⌋ ( )

Notification().⌋ ( )

NvMNvBlockLength.

Notification().⌋ ( )

65 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

⌋(SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_00406, SRS\_BSW\_00337,

In case of the returned length in resultLengthPtr is different to the NvMNvBlockLength the development error NVM\_E\_BLOCK\_

*Type of error Related error code Error* 

API is called with wrong parameter block ID NVM\_E\_PARAM\_

API is called with wrong parameter block data NVM\_E\_PARAM\_

API is called with wrong parameter address NVM\_E\_PARAM\_

API is called with wrong parameter data NVM\_E\_PARAM\_

API is called with wrong parameter pointer NVM\_E\_PARAM\_

Service is not possible with this block configuration NVM\_E\_BLOCK\_

write API is called for a block which RAM block is locked NVM\_E\_BLOCK\_

API is called when NVRAM manager is not initialized yet NVM\_E\_UNINIT 0x14

API is called for a block without defaults when either the NvM\_ RestoreBlockDeafults or NvM\_RestorePRAMBlockDefaults is called for a valid block ID that has no default data and no NvMInit

read/write/control API is called for a block which is already listed

write/erase/invalidate API is called for a block with MVM\_WRITE\_ BLOCK\_ONCE (TRUE) prior to the first read request for that

The length resulting from encryption or decription do not match

BlockCallback configured for the block

with the given length in the configuration.

or in progress

block

CHIPHER\_LENGTH\_MISSMATCH shall be triggerd. ⌋ ( )

<span id="page-64-0"></span>**7.3 Error Classification**

<span id="page-64-1"></span>**7.3.1 Development Errors**

<span id="page-64-2"></span>**[SWS\_NvM\_91004]**⌈

AUTOSAR CP R20-11

*value*

0x11

0x1A

0x1B

BLOCK\_ID 0x0A

BLOCK\_DATA\_IDX 0x0C

ADDRESS 0x0D

DATA 0x0E

POINTER 0x0F

PENDING 0x15

CONFIG 0x18

LOCKED 0x19

NVM\_E\_BLOCK\_ WITHOUT\_ DEFAULTS

NVM\_E\_BLOCK\_

NVM\_E\_WRITE\_ ONCE\_STATUS\_ UNKNOWN

NVM\_E\_BLOCK\_ CHIPHER\_LENGTH\_

MISSMATCH

66 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00608]** ⌈If development error detection is enabled for NvM module, the

SRS\_BSW\_00327, SRS\_BSW\_00331) (SRS\_BSW\_00385, SRS\_BSW\_00386,

**[SWS\_NvM\_00961]**⌈ The development error NVM\_E\_WRITE\_PROTECTED (0x1B) shall be detectable by the NvM module when a write attempt to a NVRAM block with write protection (which write protection can be either configured or set by explicit

**[SWS\_NvM\_00027]** ⌈If development error detection is enabled for NvM module, the function NvM\_SetDataIndex shall report the DET error NVM\_E\_UNINIT when NVM is

**[SWS\_NvM\_00598]** ⌈If development error detection is enabled for NvM module, the function NvM\_SetDataIndex shall report the DET error NVM\_E\_BLOCK\_PENDING

**[SWS\_NvM\_00599]** ⌈If development error detection is enabled for NvM module, the

NVM\_E\_PARAM\_BLOCK\_DATA\_IDX when DataIndex parameter exceeds the total number of configured datasets (Check: **[\[SWS\\_NvM\\_00444,](#page-33-1) [\[SWS\\_NvM\\_00445](#page-33-2)**). ⌋ ( )

**[SWS\_NvM\_00601]** ⌈If development error detection is enabled for NvM module, the function NvM\_SetDataIndex shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

**[SWS\_NvM\_00602]** ⌈If development error detection is enabled for NvM module, the function NvM\_GetDataIndex shall report the DET error NVM\_E\_UNINIT when NVM

**[SWS\_NvM\_00604]** ⌈If development error detection is enabled for NvM module, the function NvM\_GetDataIndex shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

**[SWS\_NvM\_00605]** ⌈If development error detection is enabled for NvM module, the function NvM\_GetDataIndex shall report the DET error NVM\_E\_PARAM\_DATA

**[SWS\_NvM\_00606]** ⌈If development error detection is enabled for NvM module, the function NvM\_SetBlockProtection shall report the DET error NVM\_E\_UNINIT when

**[SWS\_NvM\_00607]** ⌈If development error detection is enabled for NvM module, the

NVM\_E\_BLOCK\_PENDING when NVRAM block identifier is already queued or

when a NULL pointer is passed via the parameter DataIndexPtr. ⌋ ( )

function NvM\_SetBlockProtection shall report the DET error

function NvM\_SetBlockProtection shall report the DET error

not yet initialized. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00385, SRS\_BSW\_00386,

when NVRAM block identifier is already queued or currently in progress. ⌋ ( )

SRS\_BSW\_00406, SRS\_BSW\_00337, SRS\_BSW\_00327)

SRS\_BSW\_00406, SRS\_BSW\_00327, SRS\_BSW\_00331)

function NvM\_SetDataIndex shall report the DET error

when the passed BlockID is out of range. ⌋ ( )

when the passed BlockID is out of range. ⌋ ( )

request) occurs.⌋()

not yet initialized. ⌋ ( )

NVM is not yet initialized. ⌋ ( )

currently in progress. ⌋ ( )

67 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00824]** ⌈If development error detection is enabled for NvM module, the

NVM\_E\_BLOCK\_CONFIG when the NVRAM block is configured with

NVM\_E\_PARAM\_BLOCK\_ID when the passed BlockID is out of range. ⌋ ( )

function NvM\_SetBlockProtection shall report the DET error

function NvM\_SetBlockProtection shall report the DET error NVM\_E\_BLOCK\_LOCKED when the block is locked. ⌋ ( )

function NvM\_GetErrorStatus shall report the DET error

**[SWS\_NvM\_00609]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00759]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00610]** ⌈If development error detection is enabled for NvM module, the function NvM\_GetErrorStatus shall report the DET error NVM\_E\_UNINIT when NVM

**[SWS\_NvM\_00611]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00612]** ⌈If development error detection is enabled for NvM module, the function NvM\_GetErrorStatus shall report the DET error NVM\_E\_PARAM\_DATA

**[SWS\_NvM\_00613]** ⌈If development error detection is enabled for NvM module, the function NvM\_GetVersionInfo shall report the DET error NVM\_E\_PARAM\_POINTER

**[SWS\_NvM\_00614]** ⌈If development error detection is enabled for NvM module, the function NvM\_ReadBlock shall report the DET error NVM\_E\_UNINIT when NVM is

**[SWS\_NvM\_00615]** ⌈If development error detection is enabled for NvM module, the function NvM\_ReadBlock shall report the DET error NVM\_E\_BLOCK\_PENDING when NVRAM block identifier is already queued or currently in progress. ⌋ ( )

**[SWS\_NvM\_00616]** ⌈If development error detection is enabled for NvM module, the function NvM\_ReadBlock shall report the DET error NVM\_E\_PARAM\_ADDRESS when no permanent RAM block and no explicit synchronization are configured and a

**[SWS\_NvM\_00618]** ⌈If development error detection is enabled for NvM module, the function NvM\_ReadBlock shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

**[SWS\_NvM\_00823]** ⌈If development error detection is enabled for NvM module, the function NvM\_ReadPRAMBlock shall report the DET error NVM\_E\_UNINIT when

NVM\_E\_PARAM\_BLOCK\_ID when the passed BlockID is out of range. ⌋ ( )

when a NULL pointer is passed via the parameter RequestResultPtr. ⌋ ( )

when a NULL pointer is passed via the parameter versioninfo. ⌋ ( )

NULL pointer is passed via the parameter NvM\_DstPtr. ⌋ ( )

function NvM\_ReadPRAMBlock shall report the DET error

when the passed BlockID is out of range. ⌋ ( )

NVM is not yet initialized. ⌋ ( )

NvMWriteBlockOnce = TRUE. ⌋ ( )

is not yet initialized. ⌋ ( )

not yet initialized. ⌋ ( )

68 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

NVM\_E\_BLOCK\_PENDING when NVRAM block identifier is already queued or

NVM\_E\_PARAM\_ADDRESS when no permanent RAM block and no explicit synchronization are configured, for the received block ID. ⌋ (SRS\_Mem\_00016,

NVM\_E\_PARAM\_BLOCK\_ID when the passed BlockID is out of range. ⌋ ( )

function NvM\_ReadPRAMBlock shall report the DET error

function NvM\_ReadPRAMBlock shall report the DET error

**[SWS\_NvM\_00825]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00826]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00619]** ⌈If development error detection is enabled for NvM module, the function NvM\_WriteBlock shall report the DET error NVM\_E\_UNINIT when NVM not

**[SWS\_NvM\_00620]** ⌈If development error detection is enabled for NvM module, the function NvM\_WriteBlock shall report the DET error NVM\_E\_BLOCK\_PENDING when NVRAM block identifier is already queued or currently in progress. ⌋ ( )

**[SWS\_NvM\_00622]** ⌈If development error detection is enabled for NvM module, the function NvM\_WriteBlock shall report the DET error NVM\_E\_PARAM\_ADDRESS when no permanent RAM block and no explicit synchronization are configured and a

**[SWS\_NvM\_00624]** ⌈If development error detection is enabled for NvM module, the function NvM\_WriteBlock shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

**[SWS\_NvM\_00748]** ⌈If development error detection is enabled for NvM module, the function NvM\_WriteBlock shall report the DET error NVM\_E\_BLOCK\_LOCKED when the block is locked. ⌋ (SRS\_Mem\_08541, SRS\_Mem\_00127, SRS\_Mem\_00038)

**[SWS\_NvM\_00827]** ⌈If development error detection is enabled for NvM module, the function NvM\_WritePRAMBlock shall report the DET error NVM\_E\_UNINIT when

**[SWS\_NvM\_00828]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00893]** ⌈If development error detection is enabled for NvM module, the

NVM\_E\_BLOCK\_PENDING when NVRAM block identifier is already queued or

NVM\_E\_PARAM\_ADDRESS when no permanent RAM block and no explicit synchronization are configured. ⌋ (SRS\_Mem\_00018, SRS\_Mem\_08548)

NULL pointer is passed via the parameter NvM\_SrcPtr. ⌋ (SRS\_Mem\_00017,

currently in progress. ⌋ ( )

SRS\_Mem\_00038)

yet initialized. ⌋ ( )

SRS\_Mem\_08541)

NVM not yet initialized. ⌋ ( )

currently in progress. ⌋ ( )

when the passed BlockID is out of range. ⌋ ( )

function NvM\_WritePRAMBlock shall report the DET error

function NvM\_WritePRAMBlock shall report the DET error

69 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00829]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00830]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00625]** ⌈If development error detection is enabled for NvM module, the function NvM\_RestoreBlockDefaults shall report the DET error NVM\_E\_UNINIT

**[SWS\_NvM\_00626]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00894]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00629]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00630]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00831]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00832]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00834]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00631]** ⌈If development error detection is enabled for NvM module, the function NvM\_EraseNvBlock shall report the DET error NVM\_E\_UNINIT when the

NVM\_E\_BLOCK\_PENDING when NVRAM block identifier is already queued or

NVM\_E\_BLOCK\_PENDING when NVRAM block identifier is already queued or

NVM\_E\_PARAM\_ADDRESS when no permanent RAM block and no explicit synchronization are configured. ⌋ (SRS\_Mem\_00018, SRS\_Mem\_08548)

NVM\_E\_PARAM\_ADDRESS when no permanent RAM block and no explicit synchronization are configured and a NULL pointer is passed via the parameter

NVM\_E\_PARAM\_BLOCK\_ID when the passed BlockID is out of range. ⌋ ( )

function NvM\_RestorePRAMBlockDefaults shall report the DET error

function NvM\_RestorePRAMBlockDefaults shall report the DET error

function NvM\_RestorePRAMBlockDefaults shall report the DET error

NVM\_E\_PARAM\_BLOCK\_ID when the passed BlockID is out of range. ⌋ ( )

NVM\_E\_PARAM\_BLOCK\_ID when the passed BlockID is out of range. ⌋ ( )

function NvM\_WritePRAMBlock shall report the DET error

function NvM\_WritePRAMBlock shall report the DET error NVM\_E\_BLOCK\_LOCKED when the block is locked. ⌋ ( )

function NvM\_RestoreBlockDefaults shall report the DET error

function NvM\_RestoreBlockDefaults shall report the DET error

function NvM\_RestoreBlockDefaults shall report the DET error

NvM\_DstPtr. ⌋ (SRS\_Mem\_00016, SRS\_Mem\_08548)

NVM\_E\_UNINIT when NVM is not yet initialized. ⌋ ( )

function NvM\_RestorePRAMBlockDefaults shall report the DET error

when NVM is not yet initialized. ⌋ ( )

currently in progress. ⌋ ( )

currently in progress. ⌋ ( )

NVM is not yet initialized. ⌋ ( )

70 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

NVM\_E\_PARAM\_BLOCK\_ID when the passed BlockID is out of range. ⌋ ( )

**[SWS\_NvM\_00632]** ⌈If development error detection is enabled for NvM module, the function NvM\_EraseNvBlock shall report the DET error NVM\_E\_BLOCK\_PENDING when the NVRAM block identifier is already queued or currently in progress. ⌋ ( )

**[SWS\_NvM\_00635]** ⌈If development error detection is enabled for NvM module, the function NvM\_EraseNvBlock shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

**[SWS\_NvM\_00636]** ⌈If development error detection is enabled for NvM module, the function NvM\_EraseNvBlock shall report the DET error NVM\_E\_BLOCK\_CONFIG

**[SWS\_NvM\_00757]** ⌈If development error detection is enabled for NvM module, the function NvM\_EraseNvBlock shall report the DET error NVM\_E\_BLOCK\_LOCKED

**[SWS\_NvM\_00637]** ⌈If development error detection is enabled for NvM module, the function NvM\_CancelWriteAll shall report the DET error NVM\_E\_UNINIT when NVM

**[SWS\_NvM\_00638]** ⌈If development error detection is enabled for NvM module, the function NvM\_InvalidateNvBlock shall report the DET error NVM\_E\_UNINIT when

**[SWS\_NvM\_00639]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00642]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00756]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00643]** ⌈If development error detection is enabled for NvM module, the function NvM\_SetRamBlockStatus shall report the DET error NVM\_E\_UNINIT when

**[SWS\_NvM\_00644]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00645]** ⌈If development error detection is enabled for NvM module, the

NVM\_E\_BLOCK\_PENDING when NVRAM block identifier is already queued or

NVM\_E\_BLOCK\_PENDING when NVRAM block identifier is already queued or

NVM\_E\_PARAM\_BLOCK\_ID when the passed BlockID is out of range. ⌋ ( )

when the passed BlockID is out of range. ⌋ ( )

when the block is locked. ⌋ ( )

NVM is not yet initialized. ⌋ ( )

currently in progress. ⌋ ( )

NVM not yet initialized. ⌋ ( )

currently in progress. ⌋ ( )

is not yet initialized. ⌋ ( )

when the NVRAM block has not immediate priority. ⌋ ( )

function NvM\_InvalidateNvBlock shall report the DET error

function NvM\_InvalidateNvBlock shall report the DET error

function NvM\_InvalidateNvBlock shall report the DET error NVM\_E\_BLOCK\_LOCKED when the block is locked.⌋ ( )

function NvM\_SetRamBlockStatus shall report the DET error

function NvM\_SetRamBlockStatus shall report the DET error

71 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00955]** ⌈ If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00758]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00646]** ⌈If development error detection is enabled for NvM module, the function NvM\_ReadAll shall report the DET error NVM\_E\_UNINIT when NVM is not

**[SWS\_NvM\_00647]** ⌈If development error detection is enabled for NvM module, the function NvM\_WriteAll shall report the DET error NVM\_E\_UNINIT when NVM is not

**[SWS\_NvM\_00648]** ⌈If development error detection is enabled for NvM module, the function NvM\_CancelJobs shall report the DET error NVM\_E\_UNINIT when NVM is

**[SWS\_NvM\_00649]** ⌈If development error detection is enabled for NvM module, the function NvM\_CancelJobs shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

**[SWS\_NvM\_00728]** ⌈If development error detection is enabled for NvM module, the function NvM\_SetBlockLockStatus shall report the DET error NVM\_E\_UNINIT when

**[SWS\_NvM\_00729]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00730]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00731]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00863]** ⌈If development error detection is enabled for NvM module, the function NvM\_ValidateAll shall report the DET error NVM\_E\_UNINIT when NVM is

**[SWS\_NvM\_00954]** ⌈ If development error detection is enabled for NvM module, the

NVM\_E\_WRITE\_ONCE\_STATUS\_UNKNOWN when a write request is made for a block configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE) for which no read

NVM\_E\_BLOCK\_PENDING when NVRAM block identifier is already queued or

function NvM\_SetRamBlockStatus shall report the DET error NVM\_E\_BLOCK\_LOCKED when the block is locked.⌋ ( )

yet initialized. ⌋ ( )

yet initialized. ⌋ ( )

not yet initialized. ⌋ ( )

NVM is not yet initialized. ⌋ ( )

currently in progress. ⌋ ( )

NvMWriteBlockOnce = TRUE. ⌋ ( )

not yet initialized. ⌋ (SRS\_Mem\_00137)

request was made prior to this. ⌋ ()

function NvM\_WriteBlock shall report the DET error

function NvM\_WritePRAMBlock shall report the DET error

when the passed BlockID is out of range. ⌋ ( )

function NvM\_SetBlockLockStatus shall report the DET error

function NvM\_SetBlockLockStatus shall report the DET error

function NvM\_SetBlockLockStatus shall report the DET error

NVM\_E\_BLOCK\_CONFIG when the NVRAM block is configured with

NVM\_E\_PARAM\_BLOCK\_ID when the passed BlockID is out of range. ⌋ ( )

72 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

NVM\_E\_WRITE\_ONCE\_STATUS\_UNKNOWN when a write request is made for a block configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE) for which no read

**[SWS\_NvM\_00956]** ⌈ If development error detection is enabled for NvM module, the

configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE) for which no read request was

**[SWS\_NvM\_00957]** ⌈ If development error detection is enabled for NvM module, the

NVM\_E\_WRITE\_ONCE\_STATUS\_UNKNOWN when a write request is made for a block configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE) for which no read

**[SWS\_NvM\_00958]** ⌈ If development error detection is enabled for NvM module, the

NVM\_E\_WRITE\_ONCE\_STATUS\_UNKNOWN when a write request is made for a block configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE) for which no read

**[SWS\_NvM\_00962]**⌈ If development error detection is enabled for NvM module, the function NvM\_WriteBlock shall report the DET error NVM\_E\_WRITE\_PROTECTED

**[SWS\_NvM\_00963]**⌈ If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00964]**⌈ If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00965]**⌈ If development error detection is enabled for NvM module, the

NVM\_E\_WRITE\_ONCE\_STATUS\_UNKNOWN when the processing of a block

job of the function NvM\_WriteAll shall report the DET error

job of the function NvM\_EraseNvBlock shall report the DET error

job of the function NvM\_InvalidateNvBlock shall report the DET error

function NvM\_WritePRAMBlock shall report the DET error

function NvM\_EraseNvBlock shall report the DET error

function NvM\_InvalidateNvBlock shall report the DET error

NVM\_E\_WRITE\_PROTECTED when the block is write protected. ⌋()

NVM\_E\_WRITE\_PROTECTED when the block is write protected. ⌋()

NVM\_E\_WRITE\_PROTECTED when the block is write protected. ⌋()

request was made prior to this. ⌋ ()

request was made prior to this. ⌋ ()

request was made prior to this. ⌋ ()

when the block is write protected.⌋()

made prior to this. ⌋ ()

*code*

NVM\_E\_QUEUE\_ FULL 0xA0

73 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

<span id="page-72-0"></span>**7.3.2 Runtime Errors**

**[SWS\_NvM\_00947]**⌈

⌋()

either standard or immediate.

<span id="page-72-1"></span>**7.3.3 Transient faults**

There are no transient faults.

<span id="page-72-2"></span>**7.3.4 Production Errors**

**[SWS\_NvM\_00835]**⌈

*Detection Criteria:*

⌋ ( )

*Secondary Parameters:*

*Monitor Frequency* continous

**7.3.4.1 NVM\_E\_HARDWARE**

*Error Name:* NVM\_E\_HARDWARE

*Short Description:* Reading from or writing to non volatile memory failed

*Long Description:* If read job (multi job or single job read) fails either because the MemIf

NVM\_E\_HARDWARE to the DEM.

occurs)

*Time Required:* Not applicabale. (there is no timeout monitoring in the NvM)

MemIf reports MEMIF\_JOB\_FAILED, NvM shall report

Pass Read / write / invalidate / erase is successfull.

Fail MemIf reports MEMIF\_JOB\_FAILED,

NvM shall report if the condition of the block changed.

reports MEMIF\_JOB\_FAILED, MEMIF\_BLOCK\_INCONSISTENT or a CRC mismatch occurs or if a write/invalidate/erase job fails because the

> MEMIF\_BLOCK\_INCONSISTENT or a CRC mismatch occurs during read / write / invalidate / erase operation.

MEMIF\_BLOCK\_INCONSISTENT and no CRC mismatch

(MemIf does not report MEMIF\_JOB\_FAILED ,

The condition under which the FAIL and/or PASS detection is active: Every time a read / write / invalidate / erase is requested for the block

queue is full. ⌋ (SRS\_Mem\_00038)

*Type of error Related error* 

**[SWS\_NvM\_00948]** ⌈ The run-time error NVM\_E\_QUEUE\_FULL shall be reported to Det, by the NvM module, each time a request cannot be queued because the related

NvM queue is full so the request cannot be queued, be the request

AUTOSAR CP R20-11

*Error value*

74 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

<span id="page-73-0"></span>**7.3.5 Extended Production Errors**

The processing of the read service detects an

There is a loss of redundancy for a block of

mode is in production mode. ⌋ ( )

)

error.⌋()

whether the build version mode is in production mode. ⌋ ( )

the build version mode is in production mode. ⌋ ( )

**7.3.5.1 NVM\_E\_INTEGRITY\_FAILED**

**[SWS\_NvM\_00595]** ⌈The extended production error

*Type or error Related error code Value* 

inconsistency NVM\_E\_INTEGRITY\_FAILED Assigned

The processing of the service fails NVM\_E\_REQ\_FAILED Assigned

The Static Block ID check during read failed NVM\_E\_WRONG\_BLOCK\_ID Assigned

The write verification failed NVM\_E\_VERIFY\_FAILED Assigned

redundant type NVM\_E\_LOSS\_OF\_REDUNDANCY Assigned

**[SWS\_NvM\_00591]** ⌈The extended production error NVM\_E\_INTEGRITY\_FAILED (value assigned by DEM, see container NvmDemEventParameterRefs) shall be detectable by the NvM module when API request integrity failed, depending on

**[SWS\_NvM\_00592]** ⌈The extended production error NVM\_E\_REQ\_FAILED (value assigned by DEM, see container NvmDemEventParameterRefs) shall be detectable by the NvM module when API request failed, depending on whether the build version

**[SWS\_NvM\_00593]** ⌈The extended production error NVM\_E\_WRONG\_BLOCK\_ID (value assigned by DEM, see container NvmDemEventParameterRefs) shall be detectable by the NvM module when Static Block ID check failed, depending on whether the build version mode is in production mode. ⌋ (SRS\_Mem\_08555)

**[SWS\_NvM\_00594]** ⌈The extended production error NVM\_E\_VERIFY\_FAILED (value assigned by DEM, see container NvmDemEventParameterRefs) shall be detectable by the NvM module when write Verification failed, depending on whether

NVM\_E\_LOSS\_OF\_REDUNDANCY (value assigned by DEM, see container

**[SWS\_NvM\_00871]** ⌈Each time a request is made to the NvM, the job of that

NvmDemEventParameterRefs) shall be detectable by the NvM module when loss of redundancy, depending on whether the build version mode is in production mode. ⌋ (

request, if encountering an error situation, shall report the corresponding production

AUTOSAR CP R20-11

*[hex]*

by DEM

by DEM

by DEM

by DEM

by DEM

75 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

the point of view of the underlying layer (request result is MEMIF\_JOB\_OK). ⌋()

*Error Name:* NVM\_E\_INTEGRITY\_FAILED

*Secondary Parameters:*

operation.⌋()

*Monitor Frequency* continous

**7.3.5.2 NVM\_E\_REQ\_FAILED**

*Secondary Parameters:*

memory stack module.⌋()

*Monitor Frequency* continous

*Error Name:* NVM\_E\_REQ\_FAILED

*Detection Criteria:* Fail See SWS\_NvM\_00864

or pass.

*Short Description:* Processin of the read service detects an inconsistency.

*Long Description:* If the read for a block detects that the data and/or CRC are corrupted

only applies for blocks configured with CRC.

Pass See SWS\_NvM\_00872

*Time Required:* Not applicable. There is no timeout monitoring or constraint for NvM.

corruption of the data and/or CRC of the block that was subject to the read

**[SWS\_NvM\_00864]** ⌈Fail condition: NVM\_E\_INTEGRITY\_FAILED is reported by the NvM module if the processing of a read request will detect, via the CRC checking,

**[SWS\_NvM\_00872]** ⌈Pass condition: when requirement SWS\_NvM\_00864 does not apply, meaning the data of the block is not corrupted in terms of CRC checking. ⌋()

*Short Description:* Processin of the read service failed at a lower layer in the MemStack

*Long Description:* If the underlying layer reports JobErrorNotification, indicating that the

Pass See: SWS\_NvM\_00873

to see if it finished successfully or not. *Time Required:* Not applicable. There is no timeout monitoring or constraint for NvM.

**[SWS\_NvM\_00865]** ⌈Fail condition: NVM\_E\_REQ\_FAILED is reported by the NvM module if a user request is either rejected and the number of configured retries

expired or if it was accepted and then failed, while being processed by the underlying

**[SWS\_NvM\_00873]** ⌈Pass condition: when requirement SWS\_NvM\_00865 does not apply, meaning that the user request was accepted by the undelying layer, either from the first attempt or from one of the retries, and that it finished successfully, from

request failed, either after it was accepted by the underlying memory module or because the module refused the request. This is done after all

The condition under which the FAIL or PASS detection is active:

check is performed to see if the job was accepted or not and, if accepted,

architecture, including all retries.

retries also failed.

*Detection Criteria:* Fail See SWS\_NvM\_00865

based on the CRC check performed after the read was finished

The condition under which the FAIL or PASS detection is active: CRC checking is performed each time a block with CRC is read

successfully (JobEndNotification from underlyinh memory module). This

successfully by the underlying memory module and it will indicate failure

76 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**7.3.5.3 NVM\_E\_WRONG\_BLOCK\_ID**

*Secondary Parameters:*

*Monitor Frequency* continous

block the read was requested for.⌋()

**7.3.5.4 NVM\_E\_VERIFY\_FAILED**

*Secondary Parameters:*

retry attempt.⌋()

*Monitor Frequency* continous

*Error Name:* NVM\_E\_VERIFY\_FAILED *Short Description:* The write verification failed.

configured number of retries has expired.⌋()

**7.3.5.5 NVM\_E\_LOSS\_OF\_REDUNDANCY**

*Error Name:* NVM\_E\_LOSS\_OF\_REDUNDANCY

fails.

*Detection Criteria:* Fail See SWS\_NvM\_00867

*Error Name:* NVM\_E\_WRONG\_BLOCK\_ID

*Detection Criteria:* Fail See SWS\_NvM\_00866

same as the block ID for which the read was requested.⌋()

*Short Description:* Static block ID check, during read, indicates failure.

*Long Description:* If the read was successfully finished by the underlying memory module

to have the Static ID checking performed for it. *Time Required:* Not applicable. There is no timeout monitoring or constraint for NvM.

**[SWS\_NvM\_00866]** ⌈Fail condition: NVM\_E\_WRONG\_BLOCK\_ID is reported by the

memory, the Static ID that was retrieved is not the same as the current one, for the

**[SWS\_NvM\_00874]** ⌈Pass condition: when requirement SWS\_NvM\_00866 does not apply, meaning that the block ID that was read from the non-volatile memory is the

*Long Description:* If, after a successfully finished write, the verification for the written data

The condition under which the FAIL or PASS detection is active: a check is performed each time a block that is configured to have write verification performed on it, has a write operation successfully finished.

Pass See SWS\_NvM\_00875

*Time Required:* Not applicable. There is no timeout monitoring or constraint for NvM.

**[SWS\_NvM\_00867]** ⌈Fail condition: NVM\_E\_VERIFY\_FAILED is reported by the NvM module if, after a successful write, the write verification indicates failure and the

**[SWS\_NvM\_00875]** ⌈Pass condition: when requirement SWS\_NvM\_00867 does not apply, meaning that the write verification indicates success, the latest for the last

Pass See SWS\_NvM\_00874

NvM module if, after the block data is successfully read from the non-volatile

but the Static ID check failed (meaning the block ID that was read is not

successfully by the underlying memory module, if the block is configured

the same as the block ID for which the read was requested).

The condition under which the FAIL or PASS detection is active: check is performed each time the reading of a block is finished

77 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Short Description:* A redundant block has lost the redundancy.

*Detection Criteria:* Fail See SWS\_NvM\_00868

block.

*Secondary Parameters:*

REDUNDANT block.⌋()

*Monitor Frequency* continous

block has lost its redundancy.⌋()

NvM will report this fault.

*Long Description:* A redundant block has the same contents written in two different block

Pass See SWS\_NvM\_00876

*Time Required:* Not applicable. There is no timeout monitoring or constraint for NvM.

**[SWS\_NvM\_00868]** ⌈Fail condition: NVM\_E\_LOSS\_OF\_REDUNDANCY is reported by the NvM module if the reading performed over a REDUNDANT block indicates the

**Note:** The loss of redundancy is detected if the reading of the first instance of the block fails

**[SWS\_NvM\_00876]** ⌈Pass condition: when requirement SWS\_NvM\_00868 does not

and the reading of the second instance of the block is finished successfully.

apply, meaning that the NvM did not detect the loss of redundancy for a

instances – hence the redundancy. If the contents are different, if the first instance becomes corrupted or if the first instance cannot be read then

checks are performed whenever a reading is requested for a redundant

The condition under which the FAIL or PASS detection is active:

78 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

Since this type is used for compliance purposes only (meaning that NvM\_Init will now have a pointer to this type as parameter, based on SWS\_BSW\_00047) it will be left to the developer to chose how to implement it, considering it has no use for the NvM

*Type* --

*Comment* --

<span id="page-77-0"></span>**8 API specification**

<span id="page-77-2"></span>**8.1.1 Imported types**

**[SWS\_NvM\_00446]**⌈

**8.1.2 Type definitions**

**[SWS\_NvM\_00880]**⌈

*Elements*

⌋()

**8.1.2.1 NvM\_ConfigType**

*Kind* Structure

*Available via* NvM.h

module in any way.

*Name* NvM\_ConfigType

In this chapter all types included from the following modules are listed:

Rte\_Dem\_Type.h Dem\_EventIdType

Rte\_Dem\_Type.h Dem\_EventStatusType

MemIf.h MemIf\_JobResultType

MemIf.h MemIf\_ModeType

MemIf.h MemIf\_StatusType

Std\_Types.h Std\_VersionInfoType

Std\_Types.h Std\_ReturnType

*Module Header File Imported Type*

implementation specific

*Description* Configuration data structure of the NvM module.

<span id="page-77-1"></span>**8.1 API**

Dem

MemIf

Std

<span id="page-77-3"></span>⌋()

79 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

const NvM\_ConfigType\* ConfigPtr

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

NVM\_READ\_ALL 0x00 NvM\_ReadAll was performed

NVM\_WRITE\_ALL 0x01 NvM\_WriteAll was performed

NVM\_VALIDATE\_ALL 0x02 NvM\_ValidateAll was performed

NVM\_FIRST\_INIT\_ALL 0x03 NvM\_FirstInitAll was performed

*Description* Identifies the type of request performed on multi block when signaled via the callback

function or when reporting to BswM

void NvM\_Init (

*Description* Service for resetting all internal variables.

)

NVM\_CANCEL\_WRITE\_ALL 0x04 NvM\_CancelWriteAll was performed

**8.1.2.2 NvM\_MultiBlockRequestType**

*Name* NvM\_MultiBlockRequestType

**[SWS\_NvM\_91003]**⌈

*Range*

*Available* 

⌋()

*via* NvM.h

**8.1.3.1.1 NvM\_Init**

*Syntax*

**[SWS\_NvM\_00447]**⌈

<span id="page-78-0"></span>**8.1.3 Function definitions**

**8.1.3.1 Synchronous requests**

*Service Name* NvM\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* NvM.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Kind* Enumeration

80 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*(in)* BlockId The block identifier uniquely identifies one NVRAM block descriptor. A

NVRAM block descriptor contains all needed information about a

⌋(SRS\_BSW\_00414, SWS\_BSW\_00047)

(SRS\_BSW\_00101, SRS\_BSW\_00406)

a NULL\_PTR value when calling the NvM\_Init API.

NvM\_ReadAll.⌋ (SRS\_BSW\_00101, SRS\_BSW\_00406)

assumed that the underlying layers are already initialized). ⌋ ( )

Std\_ReturnType NvM\_SetDataIndex (

NvM\_BlockIdType BlockId,

uint8 DataIndex

blocks of type NVM\_BLOCK\_DATASET to zero. ⌋ ( )

NULL\_PTR value.⌋()

configuration parameter.

**8.1.3.1.2 NvM\_SetDataIndex**

*Service Name* NvM\_SetDataIndex

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

**[SWS\_NvM\_00448]**⌈

*[hex]* 0x01

*Syntax*

*Service ID* 

*Parameters* 

**[SWS\_NvM\_00881]**⌈ The Configuration pointer ConfigPtr shall always have a

The Configuration pointer ConfigPtr is currently not used and shall therefore be set to

**[SWS\_NvM\_00399]** ⌈The function NvM\_Init shall reset all internal variables, e.g. the queues, request flags, state machines, to their initial values. It shall signal "INIT

**[SWS\_NvM\_00400]** ⌈ The function NvM\_Init shall not modify the permanent RAM block contents or call explicit synchronization callback, as this shall be done on

**[SWS\_NvM\_00192]** ⌈The function NvM\_Init shall set the dataset index of all NVRAM

**[SWS\_NvM\_00193]** ⌈The function NvM\_Init shall not initialize other modules (it is

The function NvM\_Init is affected by the common [\[SWS\\_NvM\\_00028\]](#page-172-1) and published

Hint: The time consuming NVRAM block initialization and setup according to the block descriptor [\[ECUC\\_NvM\\_00061\]](#page-179-1) shall be done by the NvM\_ReadAll request.

DONE" internally, e.g. to enable job processing and queue management. ⌋

81 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

single NVRAM block.

*Parameters* 

*Parameters* 

*Return value*

*(inout)* None

*(out)* None

*Available via* NvM.h

⌋(SRS\_Mem\_08007)

Std\_- Return-Type

corresponding RAM block unmodified. ⌋ ( )

DataIndex Index position (association) of a NV/ROM block.

E\_NOT\_OK: An error occurred.

<span id="page-80-0"></span>**[SWS\_NvM\_00014]** ⌈The function NvM\_SetDataIndex shall set the index to access

**[SWS\_NvM\_00263]** ⌈The function NvM\_SetDataIndex shall leave the content of the

*Description* Service for setting the DataIndex of a dataset NVRAM block.

a certain dataset of a NVRAM block (with/without ROM blocks). ⌋ ( )

**[SWS\_NvM\_00264]** ⌈For blocks with block management different from

production mode. Further, E\_NOT\_OK shall be returned. ⌋ ( )

module before it calls the function NvM\_SetDataIndex. ⌋ ( )

NVM\_BLOCK\_DATASET, NvM\_SetDataIndex shall return without any effect in

**[SWS\_NvM\_00707]** ⌈The NvM module's environment shall have initialized the NvM

E\_OK: The index position was set successfully.

The block identifier uniquely identifies one NVRAM block descriptor. A NVRAM block descriptor contains all needed information about a

82 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**8.1.3.1.3 NvM\_GetDataIndex**

*Service Name* NvM\_GetDataIndex

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(in)* BlockId

*(inout)* None

*Available via* NvM.h

DataIndex

Std\_- Return-Type

Std\_ReturnType NvM\_GetDataIndex (

single NVRAM block.

Ptr Pointer to where to store the current dataset index (0..255)

E\_NOT\_OK: An error occurred.

<span id="page-81-0"></span>**[SWS\_NvM\_00021]** ⌈The function NvM\_GetDataIndex shall get the current index

**[SWS\_NvM\_00708]** ⌈The NvM module's environment shall have initialized the NvM

(association) of a dataset NVRAM block (with/without ROM blocks). ⌋ ( )

**[SWS\_NvM\_00265]** ⌈For blocks with block management different from

DataIndexPtr to zero. Further, E\_NOT\_OK shall be returned. ⌋ ( )

module before it calls the function NvM\_GetDataIndex.⌋ ( )

NVM\_BLOCK\_DATASET, NvM\_GetDataIndex shall set the index pointed by

*Description* Service for getting the currently set DataIndex of a dataset NVRAM block

E\_OK: The index position has been retrieved successfully.

NvM\_BlockIdType BlockId,

uint8\* DataIndexPtr

**[SWS\_NvM\_00449]**⌈

*[hex]* 0x02

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(out)*

⌋()

The block identifier uniquely identifies one NVRAM block descriptor. A NVRAM block descriptor contains all needed information about a

TRUE: Write protection shall be enabled FALSE: Write protection

E\_OK: The block was enabled/disabled as requested

83 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**8.1.3.1.4 NvM\_SetBlockProtection**

*Service Name* NvM\_SetBlockProtection

BlockId

Protection Enabled

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

Std\_ReturnType NvM\_SetBlockProtection (

single NVRAM block.

E\_NOT\_OK: An error occured.

**[SWS\_NvM\_00016]** ⌈The function NvM\_SetBlockProtection shall set/reset the write protection for the corresponding NV block by setting the write protection attribute in the administrative part of the corresponding NVRAM block. ⌋ (SRS\_Mem\_00127)

**[SWS\_NvM\_00709]** ⌈The NvM module's environment shall have initialized the NvM

shall be disabled

*Description* Service for setting/resetting the write protection for a NV block.

module before it calls the function NvM\_SetBlockProtection.⌋ ( )

NvM\_BlockIdType BlockId, boolean ProtectionEnabled

**[SWS\_NvM\_00450]**⌈

*[hex]* 0x03

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* NvM.h

⌋(SRS\_Mem\_00127)

*Return value* Std\_Return-

Type

*(in)*

The block identifier uniquely identifies one NVRAM block descriptor. A NVRAM block descriptor contains all needed information about a

Pointer to where to store the request result. See NvM\_RequestResult

E\_OK: The block dependent error/status information was read

84 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**8.1.3.1.5 NvM\_GetErrorStatus**

*Service Name* NvM\_GetErrorStatus

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(in)* BlockId

*(inout)* None

*Return value* Std\_-

*Available via* NvM.h

⌋(SRS\_Mem\_00020)

Request ResultPtr

ReturnType

asynchronous request. ⌋ (SRS\_Mem\_00020)

Std\_ReturnType NvM\_GetErrorStatus (

NvM\_RequestResultType\* RequestResultPtr

single NVRAM block.

Type .

module before it calls the function NvM\_GetErrorStatus. ⌋ ( )

successfully.

*Description* Service to read the block dependent error/status information.

E\_NOT\_OK: An error occured.

<span id="page-83-0"></span>**[SWS\_NvM\_00015]** ⌈The function NvM\_GetErrorStatus shall read the block dependent error/status information in the administrative part of a NVRAM block. The status/error information of a NVRAM block shall be set by a former or current

**[SWS\_NvM\_00710]** ⌈The NvM module's environment shall have initialized the NvM

NvM\_BlockIdType BlockId,

**[SWS\_NvM\_00451]**⌈

*[hex]* 0x04

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

85 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

The block identifier uniquely identifies one NVRAM block descriptor. A NVRAM block descriptor contains all needed information about a

synchronization and mark block as changed. FALSE: Invalidate the permanent RAM block or the explicit synchronization and mark block

TRUE: Validate the permanent RAM block or the explicit

**8.1.3.1.6 NvM\_GetVersionInfo**

*Service Name* NvM\_GetVersionInfo

)

void NvM\_GetVersionInfo (

Std\_VersionInfoType\* versioninfo

*Description* Service to get the version information of the NvM module.

Std\_ReturnType NvM\_SetRamBlockStatus (

single NVRAM block.

as unchanged.

NvM\_BlockIdType BlockId, boolean BlockChanged

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_NvM\_00452]**⌈

*Service ID [hex]* 0x0f

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* NvM.h

**[SWS\_NvM\_00453]**⌈

**8.1.3.1.7 NvM\_SetRamBlockStatus**

*Name* NvM\_SetRamBlockStatus

)

*Sync/Async* Synchronous

BlockId

Block Changed

*Reentrancy* Reentrant

*Syntax*

⌋()

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(inout)* None

*(in)*

*[hex]* 0x05

E\_OK: The status of the permanent RAM block or the explicit

synchronization was changed as requested.

*Description* Service for setting the RAM block status of a permanent RAM block or the status of

**[SWS\_NvM\_00240]** ⌈ The function NvM\_SetRamBlockStatus shall only work on NVRAM blocks with a permanently configured RAM block or on NVRAM blocks

NvMBlockUseSetRamBlockStatus enabled and shall have no effect to other NVRAM

**[SWS\_NvM\_00241]** ⌈ The function NvM\_SetRamBlockStatus shall assume that a changed permanent RAM block or the content of the RAM mirror in the NvM module ( in case of explicit synchronization) is valid (basic assumption).⌋ (SRS\_Mem\_08545)

**[SWS\_NvM\_00405]** ⌈When the "BlockChanged" parameter passed to the function NvM\_SetRamBlockStatus is FALSE the corresponding RAM block is either invalid or

**[SWS\_NvM\_00406]** ⌈ When the "BlockChanged" parameter passed to the function NvM\_SetRamBlockStatus is TRUE, the corresponding permanent RAM block or

**[SWS\_NvM\_00121]** ⌈For blocks with a permanently configured RAM, the function NvM\_SetRamBlockStatus shall request the recalculation of CRC in the background, i.e. the CRC recalculation shall be processed by the NvM\_MainFunction, if the given "BlockChanged" parameter is TRUE and CRC calculation in RAM is configured (i.e.

If a block processed by the job of the function NvM\_SetRamBlockStatus has explicit synchronization configured for it then the block owner must provide the related RAM data for the comparison. The call made by NvM to the explicit synchronization 'write'

the content of the RAM mirror in the NvM module ( in case of explicit

E\_NOT\_OK: An error occurred.

the explicit synchronization of a NVRAM block.

configured to support explicit synchronization, that have

86 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

NV data, nor by a load of its ROM data during the execution of a NvM\_ReadAll command (startup). The application is responsible to fill in proper data to the RAM

In some cases, a permanent RAM block cannot be validated neither by a reload of its

*Parameters* 

*Return value*

*(out)* None

*Available via* NvM.h

⌋(SRS\_Mem\_08545)

blocks. ⌋ (SRS\_Mem\_08546)

unchanged (or both). ⌋ (SRS\_Mem\_08545)

synchronization) is valid and changed.⌋ ( )

NvMCalcRamBlockCrc == TRUE). ⌋ ( )

callback must be successful.

Note:

Hint:

Std\_- Return-Type

87 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

block and to validate the block via the function NvM\_SetRamBlockStatus before this RAM block can be written to its corresponding NV block by NvM\_WriteAll. It is expected that the function NvM\_SetRamBlockStatus will be called frequently for NVRAM blocks which are configured to be protected in RAM via CRC. Otherwise this function only needs to be called once to mark a block as "changed" and to be

**[SWS\_NvM\_00906]** ⌈If the function NvM\_SetRamBlockStatus is called for a block that does not have permanent RAM but it does have explicit synchronization and the

NvM\_SetRamBlockStatus shall use the explicit synchronization callback for data storage (write) in order to obtain the data over which to calculate the CRC for the

**[SWS\_NvM\_00907]** ⌈If the explicit synchronization callback that is called by the job of the function NvM\_SetRamBlockStatus returns E\_NOT\_OK then NvM shall retry to

**[SWS\_NvM\_00908]** ⌈If the explicit synchronization callback that is called by the job of the function NvM\_SetRamBlockStatus returns E\_NOT\_OK then NvM shall perform

**[SWS\_NvM\_00909]** ⌈If the explicit synchronization callback that is called by the job of the function NvM\_SetRamBlockStatus returns E\_NOT\_OK for the initial call and for all retry attempts then NvM will consider the job completed, keep the block marked as "BlockChanged" and continue as though it finished successfully. ⌋

**[SWS\_NvM\_00910]** ⌈The function NvM\_SetRamBlockStatus shall not change the

**[SWS\_NvM\_00911]** ⌈A queued background CRC calculation done by the function NvM\_SetRamBlockStatus shall not change the request result for the received block

**[SWS\_NvM\_00711]** ⌈The NvM module's environment shall have initialized the NvM

request result for the block ID received as parameter. ⌋ (SRS\_Mem\_00038)

call the callback for the number of retries that are configured for the explicit

the configured retries, one per NvM\_MainFunction call. ⌋ (SRS\_Mem\_08554)

(SRS\_Mem\_08550, SRS\_Mem\_08545, SRS\_Mem\_00136)

module before it calls the function NvM\_SetRamBlockStatus. ⌋ ( )

**[SWS\_NvM\_00408]** ⌈The NvM module shall provide the function

NvM\_SetRamBlockStatus only if it is configured via NvMSetRamBlockStatusApi [\[SWS\\_NvM\\_00028\]](#page-172-1). ⌋ ( )

"BlockChanged" parameter is TRUE then the job of the function

block. ⌋ (SRS\_Mem\_08550, SRS\_Mem\_08545, SRS\_Mem\_00136)

processed during NvM\_WriteAll.

synchronization. ⌋ (SRS\_Mem\_08554)

ID. ⌋ (SRS\_Mem\_00038)

The block identifier uniquely identifies one NVRAM block descriptor. A NVRAM block descriptor contains all needed information about a single

TRUE: Mark the RAM.block as locked FALSE: Mark the RAM.block as

88 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Description* Service for setting the lock status of a permanent RAM block or of the explicit

**[SWS\_NvM\_00732]** ⌈The function NvM\_SetBlockLockStatus shall only work on NVRAM blocks with a permanently configured RAM block or on NVRAM blocks configured to support explicit synchronization and shall have no effect to other

Hint: This function is to be used mainly by DCM, but it can also be used by complex

device drivers. The function is not included in the ServicePort interface. ⌋ ( )

**8.1.3.1.8 NvM\_SetBlockLockStatus**

*Service Name* NvM\_SetBlockLockStatus

BlockId

Block Locked

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

void NvM\_SetBlockLockStatus ( NvM\_BlockIdType BlockId, boolean BlockLocked

NVRAM block.

unlocked

synchronization of a NVRAM block.

**[SWS\_NvM\_00548]**⌈

*[hex]* 0x13

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* NvM.h

⌋(SRS\_Mem\_08546)

NVRAM blocks.

*(in)*

The block identifier uniquely identifies one NVRAM block descriptor. A NVRAM block descriptor contains all needed information about a

E\_OK: The job was successfully removed from queue. E\_NOT\_OK: The job could not be found in the queue.

89 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00536]** ⌈The function NvM\_CancelJobs shall cancel all jobs pending in the queue for the specified NV Block. If requested the result type for the canceled

**[SWS\_NvM\_00537]** ⌈A currently processed job shall continue even after the call of

**[SWS\_NvM\_00225]** ⌈ The job of the function NvM\_CancelJobs shall set block specific request result for specified NVRAM block to NVM\_REQ\_CANCELED in

Hint: The intent is just to empty the queue during the cleanup phase in case of

termination or restart of a partition, to avoid later end of job notification. ⌋ ( )

**8.1.3.1.9 NvM\_CancelJobs** 

*Service Name* NvM\_CancelJobs

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(in)* BlockId

*(inout)* None

*(out)* None

*Available via* NvM.h

⌋(SRS\_Mem\_08560)

NvM\_CancelJobs. ⌋ ( )

advance if the request is accepted.

Std\_- Return-Type

Std\_ReturnType NvM\_CancelJobs ( NvM\_BlockIdType BlockId

single NVRAM block.

*Description* Service to cancel all jobs pending for a NV block.

blocks is NVM\_REQ\_CANCELED. ⌋ (SRS\_Mem\_08560)

**[SWS\_NvM\_00535]**⌈

*[hex]* 0x10

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

The block identifier uniquely identifies one NVRAM block descriptor. A NVRAM block descriptor contains all needed information about a

90 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00196]** ⌈If the function NvM\_ReadBlock is provided with a valid RAM

**8.1.3.2 Asynchronous single block requests**

void\* NvM\_DstPtr

Std\_ReturnType NvM\_ReadBlock ( NvM\_BlockIdType BlockId,

single NVRAM block.

Ptr Pointer to the RAM data block.

the NV block to the corresponding RAM block. ⌋ (SRS\_Mem\_00016)

parameters, queue the read request in the job queue and return. ⌋

block address then it is used. ⌋ (SRS\_Mem\_00016)

Note: The error/status NVM\_REQ\_OK will be set if the job succeeds. (See

**[SWS\_NvM\_00195]** ⌈The function NvM\_ReadBlock shall take over the given

E\_OK: request has been accepted

**[SWS\_NvM\_00010]** ⌈The job of the function NvM\_ReadBlock shall copy the data of

*Description* Service to copy the data of the NV block to its corresponding RAM block.

E\_NOT\_OK: request has not been accepted

**8.1.3.2.1 NvM\_ReadBlock**

*Service Name* NvM\_ReadBlock

)

*Sync/Async* Asynchronous

NvM\_Dst

⌋(SRS\_LIBS\_08533, SRS\_Mem\_00016)

Std\_- Return-Type

*Reentrancy* Reentrant

*(in)* BlockId

*(inout)* None

*Available via* NvM.h

SWS\_NvM\_00270)

(SRS\_Mem\_00016)

**[SWS\_NvM\_00454]**⌈

*[hex]* 0x06

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(out)*

91 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00354]** ⌈The job of the function NvM\_ReadBlock shall copy the ROM block to RAM and set the request result to NVM\_REQ\_OK if the NVRAM block

**[SWS\_NvM\_00898]** ⌈If the function NvM\_ReadBlock is provided with NULL\_PTR as

**[SWS\_NvM\_00899]** ⌈If the function NvM\_ReadBlock is provided with NULL\_PTR as a RAM block address and it has the explicit synchronization configured then the

**[SWS\_NvM\_00278]** ⌈ The job of the function NvM\_ReadBlock shall provide the possibility to copy NV data to a temporary RAM block although the NVRAM block is configured with a permanent RAM block or explicit synchronization callbacks. In this case, the parameter NvM\_DstPtr must be unequal to the NULL pointer. Otherwise a

**[SWS\_NvM\_00198]** ⌈ The function NvM\_ReadBlock shall invalidate a permanent

processing starts, i.e. copying data from NV memory or ROM to RAM. If the block

**[SWS\_NvM\_00199]** ⌈The job of the function NvM\_ReadBlock shall initiate a read attempt on the second NV block if the passed BlockId references a NVRAM block of type NVM\_BLOCK\_REDUNDANT and the read attempts on the first NV block fail. ⌋ (

NVM\_BLOCK\_DATASET, the job of the function NvM\_ReadBlock shall copy only that NV block to the corresponding RAM block which is selected via the data index in

**[SWS\_NvM\_00355]** ⌈The job of the function NvM\_ReadBlock shall not copy the NV block to the corresponding RAM block if the NVRAM block management type is NVM\_BLOCK\_DATASET and the NV block selected by the dataset index is

**[SWS\_NvM\_00651]** ⌈The job of the function NvM\_ReadBlock shall not copy the NV block to the corresponding RAM block if the NVRAM block management type is NVM\_BLOCK\_DATASET and the NV block selected by the dataset index is

RAM block immediately when the block is successfully enqueued or the job

has a synchronization callback (NvM\_NvMReadRamBlockFromNvCallback)

**[SWS\_NvM\_00340]** ⌈In case of NVRAM block management type

a RAM block address and it has a permanent RAM block configured then the

permanent RAM block is used. ⌋ (SRS\_Mem\_00016)

explicit synchronization is used. ⌋ (SRS\_Mem\_00016)

DET-Parameter error (see Section [7.3\)](#page-64-2) shall be emitted. ⌋ ( )

configured the invalidation will be done just before NvMReadRamBlockFromNvCallback is called.⌋ ( )

)

the administrative block. ⌋ ( )

invalidate. ⌋ ( )

inconsistent. ⌋ ( )

92 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

- NvMRomBlockDataAddress is not configured (no ROM block with default data is

**[SWS\_NvM\_00359]** ⌈The job of the function NvM\_ReadBlock shall set the request

management type is NVM\_BLOCK\_DATASET and the dataset index points at a

**[SWS\_NvM\_00200]** ⌈The job of the function NvM\_ReadBlock shall set the RAM block to valid and assume it to be unchanged after a successful copy process of the

**[SWS\_NvM\_00366]** ⌈The job of the function NvM\_ReadBlock shall set the RAM block to valid and assume it to be changed if the default values are copied to the

**[SWS\_NvM\_00206]** ⌈The job of the function NvM\_ReadBlock shall set the request result to NVM\_REQ\_OK if the NV block was copied successfully from NV memory to

**[SWS\_NvM\_00341]** ⌈The job of the function NvM\_ReadBlock shall set the request

**[SWS\_NvM\_00652]** ⌈The job of the function NvM\_ReadBlock shall report no error to

**[SWS\_NvM\_00358]** ⌈The job of the function NvM\_ReadBlock shall set the request

- NvMRomBlockDataAddress is not configured (no ROM block with default data is

Note: After the production of an ECU / a car, on the production line all blocks shall have been written with valid data (may be default data) and all diagnostic events (errors) shall have been deleted. If the process does not allow to write all NV blocks during production than the NvM will report diagnostic events (errors) because of blocks that were never written and reported as MEMIF\_BLOCK\_INCONSISTENT by

- NvMInitBlockCallback is not configured (no init callback) for the block. ⌋ ()

**[SWS\_NvM\_00653]** ⌈The job of the function NvM\_ReadBlock shall report

result to NVM\_REQ\_NV\_INVALIDATED if the MemIf reports

the DEM if the MemIf reports MEMIF\_BLOCK\_INVALID. ⌋ ( )

- the MemIf reports MEMIF\_BLOCK\_INCONSISTENT and

NVM\_E\_INTEGRITY\_FAILED to the DEM if the MemIf reports

result to NVM\_REQ\_INTEGRITY\_FAILED if:

MEMIF\_BLOCK\_INCONSISTENT. ⌋ ( )

result to NVM\_REQ\_NOT\_OK if:

available) for the block and

- the MemIf reports MEMIF\_JOB\_FAILED and

ROM block. ⌋ ( )

NV block to RAM. ⌋ ( )

RAM successfully. ⌋ ( )

MEMIF\_BLOCK\_INVALID. ⌋ ( )

available) for the block and

RAM. ⌋ ( )

MemIf.

93 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

MEMIF\_BLOCK\_INCONSISTENT) and if the default values are available. ⌋ ( )

- NvMInitBlockCallback is not configured (no init callback) for the block. ⌋ ( )

**[SWS\_NvM\_00654]** ⌈The job of the function NvM\_ReadBlock shall report

the DEM if the block management type of the given NVRAM block is

cannot be cleared by NvM\_SetBlockProtection.⌋ ( )

NV memory to RAM.⌋()

NV memory to RAM. ⌋ ( )

invalidated. ⌋ ( )

NV block. ⌋ ( )

to the CRC stored in NV memory. ⌋ ( )

RAM blocks shall remain invalid. ⌋ ( )

NVM\_E\_REQ\_FAILED to the DEM if the MemIf reports MEMIF\_JOB\_FAILED. ⌋ ( )

**[SWS\_NvM\_00279]** ⌈The job of the function NvM\_ReadBlock shall set the request result to NVM\_REQ\_OK if the block management type of the given NVRAM block is NVM\_BLOCK\_REDUNDANT and one of the NV blocks was copied successfully from

**[SWS\_NvM\_00655]** ⌈The job of the function NvM\_ReadBlock shall report no error to

NVM\_BLOCK\_REDUNDANT and one of the NV blocks was copied successfully from

**[SWS\_NvM\_00316]** ⌈The job of the function NvM\_ReadBlock shall mark every NVRAM block that has been configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE) as write protected if that block is valid and with consistent data. This write protection

**[SWS\_NvM\_00317]** ⌈The job of the function NvM\_ReadBlock shall invalidate a NVRAM block of management type redundant if both NV blocks have been

**[SWS\_NvM\_00201]** ⌈The job of the function NvM\_ReadBlock shall request a CRC recalculation over the RAM block data after the copy process [\[SWS\\_NvM\\_00180\]](#page-44-0) if the NV block is configured with CRC, i.e. if NvMCalRamBlockCrC == TRUE for the

**[SWS\_NvM\_00202]** ⌈The job of the function NvM\_ReadBlock shall load the default values according to processing of NvM\_RestoreBlockDefaults (also set the request result to NVM\_REQ\_RESTORED\_DEFAULTS) if the recalculated CRC is not equal

**[SWS\_NvM\_00658]** ⌈NvM\_ReadBlock: If there are no default values available, the

**[SWS\_NvM\_00657]** ⌈The job of the function NvM\_ReadBlock shall load the default values according to processing of NvM\_RestoreBlockDefaults (also set the request result to NVM\_REQ\_RESTORED\_DEFAULTS) if the read request passed to the

underlying layer fails (MemIf reports MEMIF\_JOB\_FAILED or

94 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00203]** ⌈The job of the function NvM\_ReadBlock shall report NVM\_E\_INTEGRITY\_FAILED to the DEM if a CRC mismatch occurs. ⌋ ( )

result to NVM\_REQ\_INTEGRITY\_FAILED if:

module before it calls the function NvM\_ReadBlock. ⌋ ( )

- a CRC mismatch occurs and

available) for the block and

**[SWS\_NvM\_00204]** ⌈The job of the function NvM\_ReadBlock shall set the request

- NvMRomBlockDataAddress is not configured (no ROM block with default data is

**[SWS\_NvM\_00712]** ⌈The NvM module's environment shall have initialized the NvM

- NvMInitBlockCallback is not configured (no init callback) for the block. ⌋ ( )

The block identifier uniquely identifies one NVRAM block descriptor. A NVRAM block descriptor contains all needed information about a

95 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**8.1.3.2.2 NvM\_WriteBlock**

*Service Name* NvM\_WriteBlock

)

*Sync/Async* Asynchronous

BlockId

NvM\_Src

Std\_- Return-Type

error (see Section [7.3\)](#page-64-2) shall be emitted. ⌋ ( )

*Reentrancy* Reentrant

Std\_ReturnType NvM\_WriteBlock ( NvM\_BlockIdType BlockId, const void\* NvM\_SrcPtr

single NVRAM block.

E\_OK: request has been accepted

**[SWS\_NvM\_00410]** ⌈The job of the function NvM\_WriteBlock shall copy the data of

**[SWS\_NvM\_00749]** ⌈The function NvM\_WriteBlock shall return with E\_NOT\_OK, if a locked NVRAM block is referenced by the passed BlockId parameter. and a DET

*Description* Service to copy the data of the RAM block to its corresponding NV block.

the RAM block to its corresponding NV block. ⌋ (SRS\_Mem\_00017)

parameters, queue the write request in the job queue and return. ⌋

Note: The error/status NVM\_REQ\_OK will be set if the job succeeds. (See

**[SWS\_NvM\_00208]** ⌈The function NvM\_WriteBlock shall take over the given

E\_NOT\_OK: request has not been accepted

Ptr Pointer to the RAM data block.

**[SWS\_NvM\_00455]**⌈

*[hex]* 0x07

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(inout)* None

*(out)* None

*Available via* NvM.h

⌋(SRS\_Mem\_00017)

SWS\_NvM\_00270)

(SRS\_Mem\_08541)

*(in)*

96 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00209]** ⌈The function NvM\_WriteBlock shall check the NVRAM block

protection when the request is enqueued but not again before the request is

**[SWS\_NvM\_00300]** ⌈The function NvM\_WriteBlock shall cancel a pending job immediately in a destructive way if the passed BlockId references a NVRAM block configured to have immediate priority. The immediate job shall be the next active job

**[SWS\_NvM\_00210]** ⌈If the function NvM\_WriteBlock is provided with a valid RAM

**[SWS\_NvM\_00900]** ⌈If the function NvM\_WriteBlock is provided with NULL\_PTR as

**[SWS\_NvM\_00901]** ⌈If the function NvM\_WriteBlock is provided with NULL\_PTR as a RAM block address and it has the explicit synchronization configured then the

**[SWS\_NvM\_00280]** ⌈ The job of the function NvM\_WriteBlock shall provide the possibility to copy a temporary RAM block to a NV block although the NVRAM block is configured with a permanent RAM block or explicit synchronization callbacks. In this case, the parameter NvM\_SrcPtr must be unequal to a NULL pointer. Otherwise

**[SWS\_NvM\_00212]** ⌈The job of the function NvM\_WriteBlock shall request a CRC recalculation before the RAM block will be copied to NV memory if the NV block is

**[SWS\_NvM\_00852]** ⌈The job of the function NvM\_WriteBlock shall skip writing and consider the job as successfully finished if the NvMBlockUseCRCCompMechanism attribute of the NVRAM Block is set to true and the RAM block CRC calculated by the write job is equal to the CRC calculated during the last successful read or write job. This mechanism shall not be applied to blocks for which a loss of redundancy has

**[SWS\_NvM\_00338]** ⌈The job of the function NvM\_WriteBlock shall copy the RAM block to the corresponding NV block which is selected via the data index in the administrative block if the NVRAM block management type of the given NVRAM

**[SWS\_NvM\_00303]** ⌈ The job of the function NvM\_WriteBlock shall assume a referenced permanent RAM block or the RAM mirror in the NvM module in case of explicit synchronization to be valid when the request is passed to the NvM module. If the permanent RAM block is still in an invalid state, the function NvM\_WriteBlock shall validate it automatically before copying the RAM block contents to NV memory or after calling explicit synchronization callback (NvM\_WriteRamBlockToNvm).⌋ ( )

a RAM block address and it has a permanent RAM block configured then the

block address then it is used. ⌋ (SRS\_Mem\_00017)

permanent RAM block is used. ⌋ (SRS\_Mem\_00017)

explicit synchronization is used. ⌋ (SRS\_Mem\_00017)

configured with CRC [\[SWS\\_NvM\\_00180\]](#page-44-0). ⌋ ( )

been detected.⌋ (SRS\_Mem\_00136)

block is NVM\_BLOCK\_DATASET. ⌋ ( )

a DET-Parameter error (see Section [7.3\)](#page-64-2) shall be emitted⌋ ( )

executed. ⌋ ( )

to be processed. ⌋ ( )

97 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00213]** ⌈The job of the function NvM\_WriteBlock shall check the number of write retries using a write retry counter to avoid infinite loops. Each

the retry counter. In case of a retry counter overrun, the job of the function NvM\_WriteBlock shall set the request result to NVM\_REQ\_NOT\_OK.⌋(

SRS\_Mem\_08554)

to copy the other NV block.⌋ ( )

successfully to the NV block. ⌋ ( )

successfully. ⌋ ( )

Hint:

)

negative result reported by the memory interface shall be followed by an increment of

**[SWS\_NvM\_00659]** ⌈The job of the function NvM\_WriteBlock shall check the number of write retries using a write retry counter to avoid infinite loops. Each negative result

reported by the memory interface shall be followed by an increment of the retry counter. In case of a retry counter overrun, the job of the function NvM\_WriteBlock

NVM\_MAX\_NUM\_OF\_WRITE\_RETRIES [\[SWS\\_NvM\\_00028\]](#page-172-1) shall prescribe the maximum number of write retries for the job of the function NvM\_WriteBlock when RAM block data cannot be written successfully to the corresponding NV block. ⌋ ( )

**[SWS\_NvM\_00760]** ⌈The job of the function NvM\_WriteBlock shall copy the data content of the RAM block to both corresponding NV blocks if the NVRAM block

NVM\_BLOCK\_REDUNDANT the job of the function NvM\_WriteBlock shall start to copy the data of the RAM block to NV block which has not been read during the jobs started by NvM\_ReadBlock, NvM\_ReadPRAMBlock or NvM\_ReadAll then continue

NVM\_REQ\_OK as request result if the passed BlockId references a NVRAM block of type NVM\_BLOCK\_REDUNDANT and at least one of the NV blocks has been written

**[SWS\_NvM\_00328]** ⌈The job of the function NvM\_WriteBlock shall set the write protection flag in the administrative block immediately if the NVRAM block is configured with NvMWriteBlockOnce == TRUE and the data has been written

**[SWS\_NvM\_00713]** ⌈The NvM module's environment shall have initialized the NvM

To avoid the situation that in case of redundant NVRAM blocks two different NV blocks are containing different but valid data at the same time, each client of the

function NvM\_WriteBlock may call NvM\_InvalidateNvBlock in advance.

management type of the processed NVRAM block is NVM\_BLOCK\_REDUNDANT.⌋ (

shall report NVM\_E\_REQ\_FAILED to the DEM. ⌋ ( )

**[SWS\_NvM\_00216]** ⌈The configuration parameter

**[SWS\_NvM\_00761]** ⌈If the processed NVRAM block is of type

module before it calls the function NvM\_WriteBlock. ⌋ ( )

**[SWS\_NvM\_00284]** ⌈The job of the function NvM\_WriteBlock shall set

98 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00547]** ⌈The job of the function NvM\_WriteBlock with Block ID 1 shall write the compiled NVRAM configuration ID to the stored NVRAM configuration ID

Hint: If a pristine ECU is flashed for the first time, such a call invoked by will ensure that after a power-off without a proper shutdown, everything is as expected at the next start-up. Otherwise, the new configuration ID would not be stored in NV RAM

(block 1). ⌋ ( )

and all ROM defaultd would be used.

A macro scan be used to indicate this usage.

The block identifier uniquely identifies one NVRAM block descriptor. A NVRAM block descriptor contains all needed information about a

99 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

NvM\_RestoreBlockDefaults to obtain the default data if no ROM block is configured

<span id="page-98-1"></span>**[SWS\_NvM\_00266]** ⌈The NvM module's environment shall call the function

for a NVRAM block and an application callback routine is configured via the

**8.1.3.2.3 NvM\_RestoreBlockDefaults**

*Service Name* NvM\_RestoreBlockDefaults

NvM\_Dest

Std\_- Return-Type

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

Std\_ReturnType NvM\_RestoreBlockDefaults (

single NVRAM block.

Ptr Pointer to the RAM data block.

*Description* Service to restore the default data to its corresponding RAM block.

the default data to its corresponding RAM block. ⌋ (SRS\_Mem\_00018) Note: The error/status NVM\_REQ\_OK will be set if the job succeeds. (See

given parameters, queue the request in the job queue and return. ⌋ ( )

the default data from a ROM block if a ROM block is configured. ⌋

parameter NvMInitBlockCallback. ⌋ (SRS\_Mem\_00018)

E\_OK: request has been accepted

E\_NOT\_OK: request has not been accepted

<span id="page-98-0"></span>**[SWS\_NvM\_00012]** ⌈The job of the function NvM\_RestoreBlockDefaults shall restore

**[SWS\_NvM\_00224]** ⌈The function NvM\_RestoreBlockDefaults shall take over the

**[SWS\_NvM\_00267]** ⌈The job of the function NvM\_RestoreBlockDefaults shall load

NvM\_BlockIdType BlockId,

void\* NvM\_DestPtr

**[SWS\_NvM\_00456]**⌈

*[hex]* 0x08

*(in)* BlockId

*(inout)* None

*Available via* NvM.h

⌋(SRS\_Mem\_00018)

SWS\_NvM\_00270)

(SRS\_Mem\_00018)

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(out)*

100 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00353]** ⌈The function NvM\_RestoreBlockDefaults shall return with

NVM\_BLOCK\_DATASET, at least one ROM block is configured and the data index

**[SWS\_NvM\_00435]** ⌈If the function NvM\_RestoreBlockDefaults is provided with a

**[SWS\_NvM\_00902]** ⌈If the function NvM\_RestoreBlockDefaults is provided with NULL\_PTR as a RAM block address and it has a permanent RAM block configured

**[SWS\_NvM\_00903]** ⌈If the function NvM\_RestoreBlockDefaults is provided with

**[SWS\_NvM\_00436]** ⌈ The NvM module's environment shall pass a pointer unequal

NvM\_RestoreBlockDefaults in order to copy ROM data to a temporary RAM block although the NVRAM block is configured with a permanent RAM block or explicit synchronization callbacks. Otherwise a DET-Parameter error (see Section

**[SWS\_NvM\_00227]** ⌈ The job of the function NvM\_RestoreBlockDefaults shall invalidate a RAM block before copying default data to the RAM if a permanent RAM

**[SWS\_NvM\_00228]** ⌈ The job of the function NvM\_RestoreBlockDefaults shall validate and assume a RAM block to be changed if the requested RAM block is

(NvMReadRamBlockFromNvCallback) that is called returns E\_OK and the copy

**[SWS\_NvM\_00229]** ⌈The job of the function NvM\_RestoreBlockDefaults shall

module before it calls the function NvM\_RestoreBlockDefaults. ⌋ ( )

to ensure that a valid dataset index is selected (pointing to ROM data).

request a recalculation of CRC from a RAM block after the copy process/validation if

**[SWS\_NvM\_00714]** ⌈The NvM module's environment shall have initialized the NvM

Hint: For the block management type NVM\_BLOCK\_DATASET, the application has

NULL\_PTR as a RAM block address and it has the explicit synchronization configured then the explicit synchronization is used. ⌋ (SRS\_Mem\_00018)

E\_NOT\_OK if the block management type of the given NVRAM block is

valid RAM block address then it is used. ⌋ (SRS\_Mem\_00018)

then the permanent RAM block is used. ⌋ (SRS\_Mem\_00018)

to NULL via the parameter NvM\_DstPtr to the function

block is requested or before explicit synchronization callback

(NvMReadRamBlockFromNvCallback) is called.⌋ ( )

permanent or after explicit synchronization callback

a CRC is configured for this RAM block. ⌋ ( )

process of the default data to RAM was successful .⌋ ( )

points at a NV block. ⌋ ( )

[7.3\)](#page-64-2) shall be emitted⌋ ( )

101 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00883]** ⌈If the block has no ROM default data and no

**[SWS\_NvM\_00885]** ⌈If the block has no default data, it has no

then the NvM\_RestoreBlockDefaults API shall report the error

NVM\_E\_BLOCK\_WITHOUT\_DEFAULTS error to the Det module. ⌋ ( )

NvMInitBlockCallback configured for it then the function NvM\_RestoreBlockDefaults

InitBlockCallbackFunction configured and the development error detection is enabled

shall leave the block status unchanged and return E\_NOT\_OK as result. ⌋ ( )

The block identifier uniquely identifies one NVRAM block descriptor. A NVRAM block descriptor contains all needed information about a

102 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**8.1.3.2.4 NvM\_EraseNvBlock**

*Service Name* NvM\_EraseNvBlock

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*(in)* BlockId

*(inout)* None

*(out)* None

*Available via* NvM.h

⌋(SRS\_Mem\_08544)

SWS\_NvM\_00270)

block. ⌋ (SRS\_Mem\_08544)

Std\_- Return-Type

*Description* Service to erase a NV block.

parameters, queue the request and return. ⌋ ( )

erase in case of disabled write protection. ⌋ ( )

content of the RAM block unmodified. ⌋ ( )

Std\_ReturnType NvM\_EraseNvBlock (

single NVRAM block.

E\_OK: request has been accepted

**[SWS\_NvM\_00415]** ⌈The job of the function NvM\_EraseNvBlock shall erase a NV

**[SWS\_NvM\_00231]** ⌈The function NvM\_EraseNvBlock shall take over the given

**[SWS\_NvM\_00418]** ⌈The function NvM\_EraseNvBlock shall queue the request to

**[SWS\_NvM\_00416]** ⌈The job of the function NvM\_EraseNvBlock shall leave the

Note: The error/status NVM\_REQ\_OK will be set if the job succeeds. (See

E\_NOT\_OK: request has not been accepted

NvM\_BlockIdType BlockId

**[SWS\_NvM\_00457]**⌈

*[hex]* 0x09

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

103 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00959]** ⌈ The job of the function NvM\_EraseNvBlock shall leave the

**[SWS\_NvM\_00661]** ⌈The function NvM\_EraseNvBlock shall return with E\_NOT\_OK

**[SWS\_NvM\_00662]** ⌈NvM\_EraseNvBlock: The NvM module shall not re-check the

NVM\_BLOCK\_REDUNDANT, the function NvM\_EraseNvBlock shall only succeed

**[SWS\_NvM\_00271]** ⌈The job of the function NvM\_EraseNvBlock shall set the

request result to NVM\_REQ\_NOT\_OK if the processing of the service fails. ⌋()

**[SWS\_NvM\_00663]** ⌈The job of the function NvM\_EraseNvBlock shall report NVM\_E\_REQ\_FAILED to the DEM if the processing of the service fails. ⌋ ( )

**[SWS\_NvM\_00357]** ⌈The function NvM\_EraseNvBlock shall return with E\_NOT\_OK, when development error detection is enabled and the referenced NVRAM block is

**[SWS\_NvM\_00715]** ⌈The NvM module's environment shall have initialized the NvM

write protection unchanged for the blocks configured with

if a ROM block of a dataset NVRAM block is referenced. ⌋ ( )

write protection before fetching the job from the job queue. ⌋ ( )

**[SWS\_NvM\_00269]** ⌈If the referenced NVRAM block is of type

module before it calls the function NvM\_EraseNvBlock. ⌋ ( )

NVM\_WRITE\_BLOCK\_ONCE (TRUE). ⌋ ()

when both NV blocks have been erased. ⌋ ( )

configured with standard priority. ⌋ ( )

The block identifier uniquely identifies one NVRAM block descriptor. A NVRAM block descriptor contains all needed information about a

104 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**8.1.3.2.5 NvM\_InvalidateNvBlock**

*Service Name* NvM\_InvalidateNvBlock

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*(in)* BlockId

*(inout)* None

*(out)* None

*Available via* NvM.h

⌋(SRS\_Mem\_08011)

SWS\_NvM\_00270)

Std\_- Return-Type

a NV block. ⌋ (SRS\_Mem\_08011)

RAM block unmodified. ⌋ ( )

*Description* Service to invalidate a NV block.

Std\_ReturnType NvM\_InvalidateNvBlock (

single NVRAM block.

E\_OK: request has been accepted

**[SWS\_NvM\_00421]** ⌈The job of the function NvM\_InvalidateNvBlock shall invalidate

**[SWS\_NvM\_00422]** ⌈The job of the function NvM\_InvalidateNvBlock shall leave the

**[SWS\_NvM\_00960]** ⌈ The job of the function NvM\_InvalidateNvBlock shall leave the

**[SWS\_NvM\_00424]** ⌈The function NvM\_InvalidateNvBlock shall queue the request if

Note: The error/status NVM\_REQ\_OK will be set if the job succeeds. (See

write protection unchanged for the blocks configured with

the write protection of the corresponding NV block is disabled. ⌋ ( )

NVM\_WRITE\_BLOCK\_ONCE (TRUE). ⌋ ()

E\_NOT\_OK: request has not been accepted

NvM\_BlockIdType BlockId

**[SWS\_NvM\_00459]**⌈

*[hex]* 0x0b

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

105 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00239]** ⌈The function NvM\_InvalidateNvBlock shall take over the given

E\_NOT\_OK if a ROM block of a dataset NVRAM block is referenced by the BlockId

**[SWS\_NvM\_00665]** ⌈The NvM module shall not recheck write protection before

NVM\_BLOCK\_REDUNDANT, the function NvM\_InvalidateNvBlock shall only set the request result NvM\_RequestResultType to NVM\_REQ\_OK when both NV blocks

**[SWS\_NvM\_00275]** ⌈The function NvM\_InvalidateNvBlock shall set the request

result to NVM\_REQ\_NOT\_OK if the processing of this service fails. ⌋ ( )

**[SWS\_NvM\_00666]** ⌈The function NvM\_InvalidateNvBlock shall report

module before it calls the function function NvM\_InvalidateNvBlock. ⌋ ( )

NVM\_E\_REQ\_FAILED to the DEM if the processing of this service fails. ⌋ ( )

**[SWS\_NvM\_00717]** ⌈The NvM module's environment shall have initialized the NvM

**[SWS\_NvM\_00274]** ⌈If the referenced NVRAM block is of type

**[SWS\_NvM\_00664]** ⌈The function NvM\_InvalidateNvBlock shall return with

parameters, queue the request and return. ⌋ ( )

fetching the job from the job queue. ⌋ ( )

have been invalidated. ⌋ ( )

parameter. ⌋ ( )

The block identifier uniquely identifies one NVRAM block descriptor. A NVRAM block descriptor contains all needed information about a

106 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**8.1.3.2.6 NvM\_ReadPRAMBlock**

*Service Name* NvM\_ReadPRAMBlock

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*(in)* BlockId

*(inout)* None

*(out)* None

*Available via* NvM.h

SWS\_NvM\_00270)

(SRS\_Mem\_00016)

Std\_- Return-Type

block.

⌋(SRS\_LIBS\_08533, SRS\_Mem\_00016)

Std\_ReturnType NvM\_ReadPRAMBlock (

single NVRAM block.

E\_OK: request has been accepted

*Description* Service to copy the data of the NV block to its corresponding permanent RAM

**[SWS\_NvM\_00765]** ⌈The job of the function NvM\_ReadPRAMBlock shall copy the

**[SWS\_NvM\_00766]** ⌈The function NvM\_ReadPRAMBlock shall take over the given

permanent RAM block immediately when the block is successfully enqueued or the job processing starts, i.e. copying data from NV memory or ROM to RAM. If the block

**[SWS\_NvM\_00767]** ⌈ The function NvM\_ReadPRAMBlock shall invalidate a

has a synchronization callback (NvM\_NvMReadRamBlockFromNvCallback)

data of the NV block to the permanent RAM block. ⌋ (SRS\_Mem\_00016) Note: The error/status NVM\_REQ\_OK will be set if the job succeeds. (See

parameters, queue the read request in the job queue and return. ⌋

configured the invalidation will be done just before NvMReadRamBlockFromNvCallback is called.⌋ ( )

E\_NOT\_OK: request has not been accepted

NvM\_BlockIdType BlockId

**[SWS\_NvM\_00764]**⌈

*[hex]* 0x16

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

107 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00777]** ⌈The job of the function NvM\_ReadPRAMBlock shall report no

**[SWS\_NvM\_00768]** ⌈The job of the function NvM\_ReadPRAMBlock shall initiate a read attempt on the second NV block if the passed BlockId references a NVRAM block of type NVM\_BLOCK\_REDUNDANT and the read attempts on the first NV

NVM\_BLOCK\_DATASET, the job of the function NvM\_ReadPRAMBlock shall copy only that NV block to the corresponding RAM block which is selected via the data

**[SWS\_NvM\_00770]** ⌈The job of the function NvM\_ReadPRAMBlock shall not copy the NV block to the corresponding RAM block if the NVRAM block management type

**[SWS\_NvM\_00771]** ⌈The job of the function NvM\_ReadPRAMBlock shall not copy the NV block to the corresponding RAM block if the NVRAM block management type

**[SWS\_NvM\_00772]** ⌈The job of the function NvM\_ReadPRAMBlock shall copy the ROM block to RAM and set the request result to NVM\_REQ\_OK if the NVRAM block management type is NVM\_BLOCK\_DATASET and the dataset index points at a

**[SWS\_NvM\_00773]** ⌈The job of the function NvM\_ReadPRAMBlock shall set the RAM block to valid and assume it to be unchanged after a successful copy process

**[SWS\_NvM\_00774]** ⌈The job of the function NvM\_ReadPRAMBlock shall set the RAM block to valid and assume it to be changed if the default values are copied to

**[SWS\_NvM\_00775]** ⌈The job of the function NvM\_ReadPRAMBlock shall set the request result to NVM\_REQ\_OK if the NV block was copied successfully from NV

**[SWS\_NvM\_00776]** ⌈The job of the function NvM\_ReadPRAMBlock shall set the

request result to NVM\_REQ\_NV\_INVALIDATED if the MemIf reports

error to the DEM if the MemIf reports MEMIF\_BLOCK\_INVALID. ⌋ ( )

is NVM\_BLOCK\_DATASET and the NV block selected by the dataset index is

is NVM\_BLOCK\_DATASET and the NV block selected by the dataset index is

**[SWS\_NvM\_00769]** ⌈In case of NVRAM block management type

block fail. ⌋ ( )

invalidate. ⌋ ( )

inconsistent. ⌋ ( )

ROM block. ⌋ ( )

of the NV block to RAM. ⌋ ( )

the RAM successfully. ⌋ ( )

MEMIF\_BLOCK\_INVALID. ⌋ ( )

memory to RAM. ⌋ ( )

index in the administrative block. ⌋ ( )

108 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00778]** ⌈The job of the function NvM\_ReadPRAMBlock shall set the

**[SWS\_NvM\_00779]** ⌈The job of the function NvM\_ReadPRAMBlock shall report

**[SWS\_NvM\_00780]** ⌈The job of the function NvM\_ReadPRAMBlock shall set the

**[SWS\_NvM\_00781]** ⌈The job of the function NvM\_ReadPRAMBlock shall report NVM\_E\_REQ\_FAILED to the DEM if the MemIf reports MEMIF\_JOB\_FAILED. ⌋ ( )

**[SWS\_NvM\_00782]** ⌈The job of the function NvM\_ReadPRAMBlock shall set the request result to NVM\_REQ\_OK if the block management type of the given NVRAM

**[SWS\_NvM\_00783]** ⌈The job of the function NvM\_ReadPRAMBlock shall report no

NVM\_BLOCK\_REDUNDANT and one of the NV blocks was copied successfully from

block is NVM\_BLOCK\_REDUNDANT and one of the NV blocks was copied

error to the DEM if the block management type of the given NVRAM block is

**[SWS\_NvM\_00784]** ⌈The job of the function NvM\_ReadPRAMBlock shall mark every NVRAM block that has been configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE) as write protected if that block is valid and with consistent data. This write

**[SWS\_NvM\_00785]** ⌈The job of the function NvM\_ReadPRAMBlock shall invalidate

**[SWS\_NvM\_00786]** ⌈The job of the function NvM\_ReadPRAMBlock shall request a

**[SWS\_NvM\_00787]** ⌈The job of the function NvM\_ ReadPRAMBlock shall load the default values according to processing of NvM\_RestorePRAMBlockDefaults if the

a NVRAM block of management type redundant if both NV blocks have been

protection cannot be cleared by NvM\_SetBlockProtection. ⌋ ( )

CRC recalculation over the RAM block data after the copy process [\[SWS\\_NvM\\_00180\]](#page-44-0) if the NV block is configured with CRC, i.e. if

recalculated CRC is not equal to the CRC stored in NV memory. ⌋ ( )

NvMCalRamBlockCrC == TRUE for the NV block. ⌋ ( )

request result to NVM\_REQ\_NOT\_OK if the MemIf reports MEMIF\_JOB\_FAILED. ⌋ (

request result to NVM\_REQ\_INTEGRITY\_FAILED if the MemIf reports

NVM\_E\_INTEGRITY\_FAILED to the DEM if the MemIf reports

MEMIF\_BLOCK\_INCONSISTENT. ⌋ ( )

MEMIF\_BLOCK\_INCONSISTENT. ⌋ ( )

successfully from NV memory to RAM. ⌋ ( )

NV memory to RAM. ⌋ ( )

invalidated. ⌋ ( )

)

109 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00788]** ⌈NvM\_ReadPRAMBlock: If there are no default values

**[SWS\_NvM\_00789]** ⌈The job of the function NvM\_ReadPRAMBlock shall load the default values according to processing of NvM\_RestorePRAMBlockDefaults if the

**[SWS\_NvM\_00790]** ⌈The job of the function NvM\_ReadPRAMBlock shall report

**[SWS\_NvM\_00791]** ⌈The job of the function NvM\_ReadPRAMBlock shall set the request result NVM\_REQ\_INTEGRITY\_FAILED if a CRC mismatch occurs. ⌋ ( )

**[SWS\_NvM\_00792]** ⌈The NvM module's environment shall have initialized the NvM

**[SWS\_NvM\_00882]** ⌈The job of the function NvM\_ReadPRAMBlock shall load the default values according to processing of NvM\_RestorePRAMBlockDefaults (also set

the request result to NVM\_REQ\_RESTORED\_DEFAULTS) if the read request passed to the underlying layer fails (MemIf reports MEMIF\_JOB\_FAILED or MEMIF\_BLOCK\_INCONSISTENT) and if the default values are available. ⌋ ( )

NVM\_E\_INTEGRITY\_FAILED to the DEM if a CRC mismatch occurs. ⌋ ( )

module before it calls the function NvM\_ReadPRAMBlock. ⌋ ( )

available, the RAM blocks shall remain invalid. ⌋ ( )

read request passed to the underlying layer fails. ⌋ ( )

The block identifier uniquely identifies one NVRAM block descriptor. A NVRAM block descriptor contains all needed information about a

110 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00798]** ⌈The function NvM\_WritePRAMBlock shall take over the given

**8.1.3.2.7 NvM\_WritePRAMBlock**

*Service Name* NvM\_WritePRAMBlock

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*(in)* BlockId

*(inout)* None

*(out)* None

*Available via* NvM.h

⌋(SRS\_Mem\_00017)

(SRS\_Mem\_00017)

SWS\_NvM\_00270)

(SRS\_Mem\_08541)

Std\_- Return-Type

block.

Std\_ReturnType NvM\_WritePRAMBlock (

single NVRAM block.

E\_OK: request has been accepted

*Description* Service to copy the data of the permanent RAM block to its corresponding NV

**[SWS\_NvM\_00794]** ⌈The job of the function NvM\_WritePRAMBlock shall copy the

data of the permanent RAM block to its corresponding NV block. ⌋

parameter. and a DET error (see Section [7.3\)](#page-64-2) shall be emitted. ⌋ ( )

parameters, queue the write request in the job queue and return. ⌋

Note: The error/status NVM\_REQ\_OK will be set if the job succeeds. (See

**[SWS\_NvM\_00797]** ⌈The function NvM\_WritePRAMBlock shall return with E\_NOT\_OK, if a locked NVRAM block is referenced by the passed BlockId

E\_NOT\_OK: request has not been accepted

NvM\_BlockIdType BlockId

**[SWS\_NvM\_00793]**⌈

*[hex]* 0x17

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

111 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00799]** ⌈The function NvM\_WritePRAMBlock shall check the NVRAM block protection when the request is enqueued but not again before the request is

**[SWS\_NvM\_00800]** ⌈The function NvM\_WritePRAMBlock shall cancel a pending job immediately in a destructive way if the passed BlockId references a NVRAM block configured to have immediate priority. The immediate job shall be the next active job

**[SWS\_NvM\_00801]** ⌈The job of the function NvM\_WritePRAMBlock shall request a CRC recalculation before the RAM block will be copied to NV memory if the NV block

**[SWS\_NvM\_00853]** ⌈The job of the function NvM\_WritePRAMBlock shall skip writing

NvMBlockUseCRCCompMechanism attribute of the NVRAM Block is set to true and the RAM block CRC calculated by the write job is equal to the CRC calculated during the last successful read or write job. This mechanism shall not be applied to blocks

**[SWS\_NvM\_00802]** ⌈The job of the function NvM\_WritePRAMBlock shall copy the RAM block to the corresponding NV block which is selected via the data index in the administrative block if the NVRAM block management type of the given NVRAM

**[SWS\_NvM\_00803]** ⌈ The job of the function NvM\_WritePRAMBlock shall assume a referenced permanent RAM block or the RAM mirror in the NvM module in case of explicit synchronization to be valid when the request is passed to the NvM module. If

NvM\_WritePRAMBlock shall validate it automatically before copying the RAM block

**[SWS\_NvM\_00804]** ⌈The job of the function NvM\_WritePRAMBlock shall check the

negative result reported by the memory interface shall be followed by an increment of

**[SWS\_NvM\_00805]** ⌈The job of the function NvM\_WritePRAMBlock shall check the

negative result reported by the memory interface shall be followed by an increment of

number of write retries using a write retry counter to avoid infinite loops. Each

NvM\_WritePRAMBlock shall set the request result to NVM\_REQ\_NOT\_OK. ⌋

number of write retries using a write retry counter to avoid infinite loops. Each

the retry counter. In case of a retry counter overrun, the job of the function NvM\_WritePRAMBlock shall report NVM\_E\_REQ\_FAILED to the DEM. ⌋ ( )

the retry counter. In case of a retry counter overrun, the job of the function

for which a loss of redundancy has been detected.⌋ (SRS\_Mem\_00136)

the permanent RAM block is still in an invalid state, the function

contents to NV memory or after calling explicit synchronization callback

executed. ⌋ ( )

to be processed. ⌋ ( )

is configured with CRC [\[SWS\\_NvM\\_00180\]](#page-44-0). ⌋ ( )

and consider the job as successfully finished if the

block is NVM\_BLOCK\_DATASET. ⌋ ( )

(NvM\_WriteRamBlockToNvm).⌋ ( )

(SRS\_Mem\_08554)

112 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00806]** ⌈The configuration parameter

**[SWS\_NvM\_00808]** ⌈If the processed NVRAM block is of type

module before it calls the function NvM\_WritePRAMBlock. ⌋ ( )

continue to copy the other NV block.⌋ ( )

written successfully. ⌋ ( )

successfully to the NV block. ⌋ ( )

and all ROM defaultd would be used.

A macro scan be used to indicate this usage.

⌋ ( )

( )

Hint:

ID (block 1). ⌋ ( )

NVM\_MAX\_NUM\_OF\_WRITE\_RETRIES [\[SWS\\_NvM\\_00028\]](#page-172-1) shall prescribe the maximum number of write retries for the job of the function NvM\_WritePRAMBlock when RAM block data cannot be written successfully to the corresponding NV block.

**[SWS\_NvM\_00807]** ⌈The job of the function NvM\_WritePRAMBlock shall copy the data content of the RAM block to both corresponding NV blocks if the NVRAM block management type of the processed NVRAM block is NVM\_BLOCK\_REDUNDANT.⌋

NVM\_BLOCK\_REDUNDANT the job of the function NvM\_WritePRAMBlock shall start to copy the data of the RAM block to NV block which has not been read during the jobs started by NvM\_ReadBlock, NvM\_ReadPRAMBlock or NvM\_ReadAll then

**[SWS\_NvM\_00809]** ⌈The job of the function NvM\_WritePRAMBlock shall set

NVM\_REQ\_OK as request result if the passed BlockId references a NVRAM block of type NVM\_BLOCK\_REDUNDANT and at least one of the NV blocks have been

**[SWS\_NvM\_00810]** ⌈The job of the function NvM\_WritePRAMBlock shall set the write protection flag in the administrative block immediately if the NVRAM block is configured with NvMWriteBlockOnce == TRUE and the data has been written

**[SWS\_NvM\_00811]** ⌈The NvM module's environment shall have initialized the NvM

**[SWS\_NvM\_00812]** ⌈The job of the function NvM\_WritePRAMBlock with Block ID 1 shall write the compiled NVRAM configuration ID to the stored NVRAM configuration

Hint: If a pristine ECU is flashed for the first time, such a call invoked by will ensure that after a power-off without a proper shutdown, everything is as expected at the next start-up. Otherwise, the new configuration ID would not be stored in NV RAM

To avoid the situation that in case of redundant NVRAM blocks two different NV blocks are containing different but valid data at the same time, each client of the function NvM\_WritePRAMBlock may call NvM\_InvalidateNvBlock in advance.

The block identifier uniquely identifies one NVRAM block descriptor. A NVRAM block descriptor contains all needed information about a

113 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**8.1.3.2.8 NvM\_RestorePRAMBlockDefaults**

*Service Name* NvM\_RestorePRAMBlockDefaults

NvM\_BlockIdType BlockId

Std\_ReturnType NvM\_RestorePRAMBlockDefaults (

single NVRAM block.

E\_OK: request has been accepted

*Description* Service to restore the default data to its corresponding permanent RAM block.

**[SWS\_NvM\_00814]** ⌈The job of the function NvM\_RestorePRAMBlockDefaults shall

**[SWS\_NvM\_00815]** ⌈The function NvM\_RestorePRAMBlockDefaults shall take over

**[SWS\_NvM\_00816]** ⌈The job of the function NvM\_RestorePRAMBlockDefaults shall

restore the default data to its corresponding permanent RAM block. ⌋

Note: The error/status NVM\_REQ\_OK will be set if the job succeeds. (See

the given parameters, queue the request in the job queue and return. ⌋ ( )

load the default data from a ROM block if a ROM block is configured. ⌋

the parameter NvMInitBlockCallback. ⌋ (SRS\_Mem\_00018)

<span id="page-112-0"></span>**[SWS\_NvM\_00817]** ⌈The NvM module's environment shall call the function NvM\_RestorePRAMBlockDefaults to obtain the default data if no ROM block is configured for a NVRAM block and an application callback routine is configured via

E\_NOT\_OK: request has not been accepted

**[SWS\_NvM\_00813]**⌈

*[hex]* 0x18

*(in)* BlockId

*(inout)* None

*(out)* None

*Available via* NvM.h

⌋(SRS\_Mem\_00018)

(SRS\_Mem\_00018)

SWS\_NvM\_00270)

(SRS\_Mem\_00018)

Std\_- Return-Type

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

114 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00818]** ⌈The function NvM\_RestorePRAMBlockDefaults shall return with E\_NOT\_OK if the block management type of the given NVRAM block is

NVM\_BLOCK\_DATASET, at least one ROM block is configured and the data index

**[SWS\_NvM\_00819]** ⌈ The job of the function NvM\_RestorePRAMBlockDefaults shall invalidate a RAM block before copying default data to the permanent RAM block or before explicit synchronization callback (NvMReadRamBlockFromNvCallback) is

**[SWS\_NvM\_00820]** ⌈ The job of the function NvM\_RestorePRAMBlockDefaults shall

**[SWS\_NvM\_00821]** ⌈The job of the function NvM\_RestorePRAMBlockDefaults shall request a recalculation of CRC from a RAM block after the copy process/validation if

**[SWS\_NvM\_00822]** ⌈The NvM module's environment shall have initialized the NvM

Hint: For the block management type NVM\_BLOCK\_DATASET, the application has

NvM\_RestorePRAMBlockDefaults shall leave the block status unchanged and return

InitBlockCallbackFunction configured and the development error detection is enabled

module before it calls the function NvM\_RestorePRAMBlockDefaults. ⌋ ( )

to ensure that a valid dataset index is selected (pointing to ROM data).

**[SWS\_NvM\_00884]** ⌈If the block has no ROM default data and no

**[SWS\_NvM\_00886]** ⌈If the block has no default data, it has no

then the NvM\_RestorePRAMBlockDefaults API shall report the error NVM\_E\_BLOCK\_WITHOUT\_DEFAULTS error to the Det module. ⌋ ( )

NvMInitBlockCallback configured for it then the function

validate and assume a RAM block to be changed if the requested RAM block is

(NvMReadRamBlockFromNvCallback) that is called returns E\_OK and the copy

permanent or after explicit synchronization callback

a CRC is configured for this RAM block. ⌋ ( )

E\_NOT\_OK as result. ⌋ ( )

process of the default data to RAM was successful .⌋ ( )

points at a NV block. ⌋ ( )

called.⌋ ( )

115 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00667]** ⌈The job of the function NvM\_ReadAll shall set the multi block

**8.1.3.3 Asynchronous multi block requests**

*Service Name* NvM\_ReadAll

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x0c

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* NvM.h

configured accordingly.

⌋(SRS\_LIBS\_08533)

functionalities.

ff)

void NvM\_ReadAll (

**[SWS\_NvM\_00356]** ⌈The multi block service NvM\_ReadAll shall provide two distinct

Initialize the management data for all NVRAM blocks (see [SWS\\_NvM\\_00304](#page-114-1)

callback(NvM\_ReadRamBlockFromNvm) for those NVRAM blocks which are

Copy data to the permanent RAM blocks or call explicit synchronization

**[SWS\_NvM\_00243]** ⌈The function NvM\_ReadAll shall signal the request to the NvM module and return. The NVRAM Manager shall defer the processing of the requested

<span id="page-114-1"></span>**[SWS\_NvM\_00304]** ⌈The job of the function NvM\_ReadAll shall set each proceeding

void )

*Description* Initiates a multi block read request.

Note: The two functionalities can be implemented in one loop. ⌋ ( )

block specific request result for NVRAM blocks in advance. ⌋ ( )

ReadAll until all single block job queues are empty. ⌋ ( )

request result to NVM\_REQ\_PENDING in advance. ⌋ ( )

<span id="page-114-0"></span>**8.1.3.3.1 NvM\_ReadAll**

**[SWS\_NvM\_00460]**⌈

*Syntax*

116 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00895]** ⌈The job of the function NvM\_ReadAll shall set the multi block

Note: When the result of an individual block processing (in the context of a multiblock job) is different than NVM\_REQ\_OK, the individual block processing is

**[SWS\_NvM\_00244]** ⌈The job of the function NvM\_ReadAll shall iterate over all user NVRAM blocks, i.e. except for reserved Block Ids 0 (multi block request result) and 1

**[SWS\_NvM\_00245]** ⌈Blocks of management type NVM\_BLOCK\_DATASET shall not be loaded automatically upon start-up. Thus the selection of blocks, which belong to block management type NVM\_BLOCK\_DATASET, shall not be possible for the

**[SWS\_NvM\_00362]** ⌈ The NvM module shall initiate the recalculation of the RAM

synchronization callback configured and NvmCalcRamBlockCrc == TRUE during

synchronization configured for it then the block owner must provide the related RAM data for the comparison. The call made by NvM to the explicit synchronization 'write'

**[SWS\_NvM\_00364]** ⌈The job of the function NvM\_ReadAll shall treat the data for every recalculated RAM CRC which matches the stored RAM CRC as valid and set

Note: This mechanism enables the NVRAM Manager to avoid overwriting of maybe

configuration ID by comparing the stored NVRAM configuration ID vs. the compiled

**[SWS\_NvM\_00246]** ⌈The job of the function NvM\_ReadAll shall validate the

**[SWS\_NvM\_00669]** ⌈NvM\_ReadAll: The NVRAM block with the block ID 1 (redundant type with CRC) shall be reserved to contain the stored NVRAM

CRC for every NVRAM block with a valid permanent RAM block or explicit

If a block processed by the job of the function NvM\_ReadAll has explicit

request result to NVM\_REQ\_OK if no NVRAM block processing fails. ⌋

(NV configuration ID), beginning with the lowest Block Id. ⌋ ( )

(SRS\_Mem\_00020)

considered as failed.

service NvM\_ReadAll. ⌋ ( )

callback must be successful.

NVRAM configuration ID. ⌋ ( )

configuration ID. ⌋ ( )

Note:

the processing of NvM\_ReadAll. ⌋ ( )

the block specific request result to NVM\_REQ\_OK.

still valid RAM data with outdated NV data. ⌋ ( )

117 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00247]** ⌈The job of the function NvM\_ReadAll shall process the normal runtime preparation for all configured NVRAM blocks in case of configuration ID

**[SWS\_NvM\_00670]** ⌈The job of the function NvM\_ReadAll shall set the error/status

**[SWS\_NvM\_00305]** ⌈The job of the function NvM\_ReadAll shall report the extended production error NVM\_E\_REQ\_FAILED to the DEM if the configuration ID cannot be

**[SWS\_NvM\_00671]** ⌈The job of the function NvM\_ReadAll shall set the error status

**[SWS\_NvM\_00307]** ⌈The job of the function NvM\_ReadAll shall set the error/status information field of the reserved NVRAM block with ID 1 to NVM\_REQ\_NOT\_OK in

**[SWS\_NvM\_00306]** ⌈In case the NvM module can not read the configuration ID because the corresponding NV blocks are empty or invalidated, the job of the

**[SWS\_NvM\_00672]** ⌈In case the NvM module can not read the configuration ID because the corresponding NV blocks are empty or invalidated, the job of the function NvM\_ReadAll shall set the error/status information field in this NVRAM

**[SWS\_NvM\_00673]** ⌈NvM\_ReadAll: In case the NvM module can not read the configuration ID because the corresponding NV blocks are empty or invalidated, NVM module shall update the configuration ID from the RAM block assigned to the reserved NVRAM block with ID 1 according to the new (compiled) configuration ID. The NvM module shall behave the same way as if the configuration ID matched. ⌋ ( )

**[SWS\_NvM\_00248]** ⌈The job of the function NvM\_ReadAll shall ignore a

configuration ID mismatch and behave normal if NvMDynamicConfiguration ==

**[SWS\_NvM\_00249]** ⌈The job of the function NvM\_ReadAll shall process an

extended runtime preparation for all blocks which are configured with

block's administrative block to NVM\_REQ\_NV\_INVALIDATED. ⌋ ( )

function NvM\_ReadAll shall not report an extended production error or a production

information field of the corresponding NVRAM block's administrative block to

read because of an error detected by one of the subsequent SW layers. ⌋ ( )

field of the reserved NVRAM block to NVM\_REQ\_INTEGRITY\_FAILED if the configuration ID cannot be read because of an error detected by one of the subsequent SW layers. The NvM module shall behave in the same way as if a

NVM\_REQ\_OK in case of configuration ID match. ⌋ ( )

configuration ID mismatch was detected. ⌋ ( )

the case of configuration ID mismatch. ⌋ ( )

error to the DEM. ⌋ ( )

FALSE [\[SWS\\_NvM\\_00028\]](#page-172-1). ⌋ ( )

match. ⌋ ( )

118 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

data to the corresponding RAM blocks either if configured by the parameter

**[SWS\_NvM\_00308]** ⌈ The job of the function NvM\_ReadAll shall restore the default

NvMRomBlockDataAddress or by the parameter NvMInitBlockCallback, and set the

NvMResistantToChangedSw == FALSE and NvMDynamicConfiguration == TRUE

**[SWS\_NvM\_00674]** ⌈The job of the function NvM\_ReadAll shall process the normal

**[SWS\_NvM\_00314]** ⌈The job of the function NvM\_ReadAll shall mark every NVRAM block that has been configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE) as write protected if that block is valid and with consistent data. This write protection cannot

NvMResistantToChangedSw == TRUE and NvMDynamicConfiguration == TRUE

**[SWS\_NvM\_00315]** ⌈The job of the function NvM\_ReadAll shall only invalidate a NVRAM block of management type NVM\_BLOCK\_REDUNDANT if both NV blocks

**[SWS\_NvM\_00718]** ⌈ The NvM module's environment shall use the multi block

or to do the explicit synchronization for configured blocks during start-up

permanent RAM blocks or call explicit synchronization callback

NvmSelectBlockForReadall == TRUE.⌋ ( )

starting to iterate over all user NVRAM blocks. ⌋ ( )

having processed all user NVRAM blocks. ⌋ ( )

(NvM\_ReadRamBlockFromNvm) for blocks which are configured with

request NvM\_ReadAll to load and validate the content of configured permanent RAM

<span id="page-117-0"></span>**[SWS\_NvM\_00118]** ⌈ The job of the function NvM\_ReadAll shall process only the

**[SWS\_NvM\_00287]** ⌈The job of the function NvM\_ReadAll shall set the request result to NVM\_REQ\_BLOCK\_SKIPPED for each NVRAM block configured to be processed by the job of the function NvM\_ReadAll (NvMSelectBlockForReadAll is checked) and which has not been read during processing of the NvM\_ReadAll job. ⌋

**[SWS\_NvM\_00426]** ⌈If configured by NvMDrvModeSwitch, the job of the function NvM\_ReadAll shall switch the mode of each memory device to "fast-mode" before

**[SWS\_NvM\_00427]** ⌈If configured by NvMDrvModeSwitch, the job of the function NvM\_ReadAll shall switch the mode of each memory device to "slow-mode" after

runtime preparation of all NVRAM blocks when they are configured with

and configuration ID mismatch occurs. ⌋ ( )

and if a configuration ID mismatch occurs. ⌋ ( )

be cleared by NvM\_SetBlockProtection. ⌋ ( )

have been invalidated. ⌋ ( )

[\[SWS\\_NvM\\_00091\]](#page-39-4). ⌋ ( )

( )

119 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00676]** ⌈The job of the function NvM\_ReadAll shall report no error to

error/status field in the administrative block to NVM\_REQ\_RESTORED\_DEFAULTS

**[SWS\_NvM\_00309]** ⌈When executing the extended runtime preparation, the job of the function NvM\_ReadAll shall treat the affected NVRAM blocks as invalid or blank in order to allow rewriting of blocks configured with NVM\_BLOCK\_WRITE\_ONCE ==

configuration ID from the RAM block assigned to the reserved NVRAM block with ID 1 according to the new (compiled) configuration ID, mark the NVRAM block to be written during NvM\_WriteAll and request a CRC recalculation if a configuration ID

**[SWS\_NvM\_00311]** ⌈The NvM module shall allow applications to send any request for the reserved NVRAM Block ID 1 if (and only if) NvMDynamicConfiguration is set

**[SWS\_NvM\_00312]** ⌈The NvM module shall not send a request for invalidation of the reserved configuration ID NVRAM block to the underlying layer, unless requested so by the application. This shall ensure that the NvM module's environment can rely on this block to be only invalidated at the first start-up of the ECU or if desired by the

**[SWS\_NvM\_00313]** ⌈In case of a Configuration ID match, the job of the function NvM\_ReadAll shall not automatically write to the Configuration ID block stored in the

**[SWS\_NvM\_00288]** ⌈The job of the function NvM\_ReadAll shall initiate a read

**[SWS\_NvM\_00290]** ⌈The job of the function NvM\_ReadAll shall set the block specific request result to NVM\_REQ\_OK if the job has successfully copied the

**[SWS\_NvM\_00342]** ⌈The job of the function NvM\_ReadAll shall set the block specific request result to NVM\_REQ\_NV\_INVALIDATED if the MemIf reports

NVM\_BLOCK\_REDUNDANT [\[SWS\\_NvM\\_00118\]](#page-117-0), where the read attempt of the first

attempt on the second NV block for each NVRAM block of type

**[SWS\_NvM\_00310]** ⌈The job of the function NvM\_ReadAll shall update the

when processing the extended runtime preparation. ⌋ ( )

mismatch occurs and if the NVRAM block is configured with

to TRUE, including NvM\_WriteBlock and NvM\_WritePRAMBlock.⌋ ( )

NvMDynamicConfiguration == TRUE. ⌋ ( )

TRUE. ⌋ ( )

application. ⌋ ( )

reserved NVRAM block 1. ⌋ ( )

MEMIF\_BLOCK\_INVALID. ⌋ ( )

block fails (see also [SWS\\_NvM\\_00531\)](#page-32-1). ⌋ ( )

corresponding NV block from NV memory to RAM. ⌋ ( )

the DEM if the MemIf reports MEMIF\_BLOCK\_INVALID. ⌋ ( )

120 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

- if the blocks are marked as invalid (MemIf reports MEMIF\_BLOCK\_INVALID) and

**[SWS\_NvM\_00360]** ⌈The job of the function NvM\_ReadAll shall set the block

- NvMInitBlockCallback is not configured (no init callback) for the block. ⌋ ( )

**[SWS\_NvM\_00677]** ⌈The job of the function NvM\_ReadAll shall report

NVM\_E\_INTEGRITY\_FAILED to the DEM if the MemIf reports

- NvMRomBlockDataAddress is not configured (no ROM block with default data is

Note: After the production of an ECU / a car, on the production line all blocks shall have been written with valid data (may be default data) and all diagnostic events (errors) shall have been deleted. If the process does not allow to write all NV blocks during production than the NvM will report diagnostic events (errors) because of blocks that were never written and reported as MEMIF\_BLOCK\_INCONSISTENT by

**[SWS\_NvM\_00361]** ⌈The job of the function NvM\_ReadAll shall set the block

- NvMInitBlockCallback is not configured (no init callback) for the block. ⌋ ( )

**[SWS\_NvM\_00678]** ⌈The job of the function NvM\_ReadAll shall report

- NvMRomBlockDataAddress is not configured (no ROM block with default data is

NVM\_E\_REQ\_FAILED to the DEM, if the MemIf reports MEMIF\_JOB\_FAILED. ⌋ ( )

**[SWS\_NvM\_00291]** ⌈The job of the function NvM\_ReadAll shall set the block specific request result to NVM\_REQ\_OK if the corresponding block management type is NVM\_BLOCK\_REDUNDANT and the function has successfully copied one of

**[SWS\_NvM\_00292]** ⌈The job of the function NvM\_ReadAll shall request a CRC recalculation over the RAM block data after the copy process [SWS\\_NvM\\_00180](#page-44-0) if the NV block is configured with CRC, , i.e. if NvMCalRamBlockCrC == TRUE for the

**[SWS\_NvM\_00293]** ⌈The job of the function NvM\_ReadAll shall load the default values to the RAM blocks according to the processing of NvM\_RestoreBlockDefaults (also set the corresponding request result to NVM\_REQ\_RESTORED\_DEFAULTS): - if the recalculated CRC is not equal to the CRC stored in NV memory and if the

specific request result to NVM\_REQ\_INTEGRITY\_FAILED if: - the MemIf reports MEMIF\_BLOCK\_INCONSISTENT and

available) for the block and

available) for the block and

MemIf.

NV block.⌋()

default values are available, or

the default values are available.

MEMIF\_BLOCK\_INCONSISTENT. ⌋ ( )

specific request result to NVM\_REQ\_NOT\_OK if: - the MemIf reports MEMIF\_JOB\_FAILED and

the NV blocks from NV memory to RAM. ⌋ ( )

121 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

Note: The idea behind using the single block callbacks also for NvM\_ReadAll is to

A single-block callback issued from an NvM\_ReadAll will result in an RTE

**[SWS\_NvM\_00679]** ⌈The job of the function NvM\_ReadAll shall load the default values to the RAM blocks according to the processing of NvM\_RestoreBlockDefaults (also set the request result to NVM\_REQ\_RESTORED\_DEFAULTS) if the read request passed to the underlying layer fails (MemIf reports MEMIF\_JOB\_FAILED or

MEMIF\_BLOCK\_INCONSISTENT) and if the default values are available. ⌋ ( )

**[SWS\_NvM\_00294]** ⌈The job of the function NvM\_ReadAll shall report

NVM\_E\_INTEGRITY\_FAILED to the DEM if a CRC mismatch occurs.⌋()

request result to NVM\_REQ\_INTEGRITY\_FAILED if:

**[SWS\_NvM\_00680]** ⌈NvM\_ReadAll: If the read request passed to the underlying layer fails and there are no default values available, the job shall leave the RAM

**[SWS\_NvM\_00295]** ⌈The job of the function NvM\_ReadAll shall set a block specific

- NvMRomBlockDataAddress is not configured (no ROM block with default data is

NVM\_E\_REQ\_FAILED to the DEM if the referenced NVRAM Block is not configured

multi block request result to NVM\_REQ\_NOT\_OK if the processing of at least one

Note: When the result of an individual block processing (in the context of a multiblock job) is different than NVM\_REQ\_OK, the individual block processing (or

<span id="page-120-0"></span>**[SWS\_NvM\_00281]** ⌈If configured by NvMSingleBlockCallback, the job of the function NvM\_ReadAll shall call the single block callback after having completely

processed a NVRAM block. For the last block, NvMSingleBlockCallback (if

- NvMInitBlockCallback is not configured (no init callback) for the block. ⌋ ( )

**[SWS\_NvM\_00302]** ⌈The job of the function NvM\_ReadAll shall report

**[SWS\_NvM\_00301]** ⌈The job of the function NvM\_ReadAll shall set the

with CRC and the corresponding job process has failed. ⌋ ( )

⌋ ( )

blocks invalid. ⌋ ( )

- a CRC mismatch occurs and

available) for the block and

NVRAM block fails.⌋ ( )

event.

individual job) is considered as failed.

configured) is called before MultiBlockCallback.⌋ ( )

speed up the software initialization process:

If the RTE is initialized after or during the asynchronous NvM\_ReadAll, all or

 After its initialization, the RTE can use the "surviving" RTE events to start software components even before the complete NvM\_ReadAll has been

 For those RTE events that got lost during the initialization: the RTE will start those software components and the software components either query the status of the NV block they want to access or request that NV block to be read. This is exactly the same behavior if the single-block callbacks would not be

**[SWS\_NvM\_00251]** ⌈The job of the function NvM\_ReadAll shall mark a NVRAM block as "valid/unmodified" if NV data has been successfully loaded to the RAM

**[SWS\_NvM\_00367]** ⌈The job of the function NvM\_ReadAll shall set a RAM block to valid and assume it to be changed if the job has successfully copied default values to

**[SWS\_NvM\_00719]** ⌈The NvM module's environment shall have initialized the NvM

**[SWS\_NvM\_00968]**⌈ The job of the function NvM\_ReadAll shall set the block specific

NvMRomBlockDataAddress is not configured (no ROM block with default data

**[SWS\_NvM\_00970]**⌈ The multi block service NvM\_ReadAll shall only be provided by

NvMInitBlockCallback is not configured (no init callback) for the block.

RTE initialization (see SWS\_Rte\_2536).

module before it calls the function NvM\_ReadAll. ⌋ ( )

request result to NVM\_REQ\_INTEGRITY\_FAILED if:

is available) for the block and

The DEM shall already be able to accept error notifications.

the extended runtime preparation is executed for the block

finished.

Block. ⌋ ( )

⌋()

the NvM master.⌋()

used in NvM\_ReadAll.

the corresponding RAM. ⌋ ( )

some of these RTE events will get lost because they are overwritten during the

122 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

123 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**8.1.3.3.2 NvM\_WriteAll**

*Service Name* NvM\_WriteAll

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x0d

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* NvM.h

⌋(SRS\_LIBS\_08535)

(SRS\_LIBS\_08535)

operation. ⌋ ( )

void NvM\_WriteAll (

<span id="page-122-0"></span>**[SWS\_NvM\_00018]** ⌈ The job of the function NvM\_WriteAll shall synchronize the contents of permanent RAM blocks to their corresponding NV blocks or call explicit

**[SWS\_NvM\_00733]** ⌈If NVRAM block ID 1 (which holds the configuration ID of the memory layout) is marked as "to be written during NvM\_WriteAll", the job of the function NvM\_WriteAll shall write this block in a final step (last write operation) to prevent memory layout mismatch in case of a power loss failure during write

**[SWS\_NvM\_00254]** ⌈The function NvM\_WriteAll shall signal the request to the NvM module and return. The NVRAM Manager shall defer the processing of the requested

**[SWS\_NvM\_00549]** ⌈The job of the function NvM\_ WriteAll shall set each proceeding block specific request result for NVRAM blocks and the multi block

void )

*Description* Initiates a multi block write request.

synchronization callback (NvM\_WriteRamBlockToNvm) on shutdown.⌋

WriteAll until all single block job queues are empty. ⌋ ( )

request result to NVM\_REQ\_PENDING in advance. ⌋ ( )

**[SWS\_NvM\_00461]**⌈

*Syntax*

124 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

is not read then the NVM will not be able to correct the redundant block's data.

**Note:** If NvM implementation detects loss of redundancy during read operation the

NvM\_ReadAll by configuring the block to be read during NvM\_ReadAll). If the block

**[SWS\_NvM\_00896]** ⌈The job of the function NvM\_WriteAll shall set the multi block

Note: When the result of an individual block processing (in the context of a multiblock job) is different than NVM\_REQ\_OK, the individual block processing is

**[SWS\_NvM\_00252]** ⌈The job of the function NvM\_WriteAll shall process only the

(NvM\_WriteRamBlockToNvm) for all blocks for which the corresponding NVRAM

**[SWS\_NvM\_00430]** ⌈If configured by NvMDrvModeSwitch, the job of the function NvM\_WriteAll shall set the mode of each memory device to "fast-mode" before

**[SWS\_NvM\_00431]** ⌈If configured by NvMDrvModeSwitch, the job of the function NvM\_WriteAll shall set the mode of each memory device to "slow-mode" after having

**[SWS\_NvM\_00681]** ⌈If configured by NvMDrvModeSwitch, the job of the function NvM\_WriteAll shall set the mode of each memory device to "slow-mode" after the

**[SWS\_NvM\_00432]** ⌈The job of the function NvM\_WriteAll shall check the write-

**[SWS\_NvM\_00682]** ⌈The job of the function NvM\_WriteAll shall check the

**[SWS\_NvM\_00433]** ⌈The job of the function NvM\_WriteAll shall only write the content of a RAM block to its corresponding NV block for non write-protected

**[SWS\_NvM\_00474]** ⌈The job of the function NvM\_WriteAll shall correct the

user (application) should ensure that redundant block is read (e.g. during

redundant data (if configured) if the redundancy has been lost. In this case the job of the function NvM\_WriteAll shall ignore write protection for this block in order to be

request result to NVM\_REQ\_OK if no NVRAM block processing fails. ⌋

permanent RAM blocks or call explicit synchronization callback

starting to iterate over all non-reserved NVRAM blocks. ⌋ ( )

processed all non-reserved NVRAM blocks. ⌋ ( )

protection for each RAM block in advance. ⌋ ( )

function NvM\_CancelWriteAll has canceled the job. ⌋ ( )

"valid/modified" state for each RAM block in advance. ⌋ ( )

block parameter NvMSelectBlockForWriteAll is configured to true. ⌋ ( )

(SRS\_Mem\_00020)

considered as failed.

NVRAM blocks. ⌋ ( )

able to repair it.⌋ ( )

125 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00762**] ⌈The job of the function NvM\_WriteAll shall copy the data content of the RAM block to both corresponding NV blocks if the NVRAM block

NVM\_E\_REQ\_FAILED to the DEM if the write retry counter becomes greater than

**[SWS\_NvM\_00434]** ⌈The job of the function NvM\_WriteAll shall skip every write-

**[SWS\_NvM\_00750]** ⌈ The job of the function NvM\_WriteAll shall skip every locked

**[SWS\_NvM\_00854]** ⌈The job of the function NvM\_WriteAll shall skip an NVRAM block if the NvMBlockUseCRCCompMechanism attribute is set to true and the RAM block CRC calculated by the write job is equal to the CRC calculated during the last successful read or write job. This mechanism shall not be applied to blocks for which

**[SWS\_NvM\_00298]** ⌈The job of the function NvM\_WriteAll shall set the request result to NVM\_REQ\_BLOCK\_SKIPPED for each NVRAM block configured to be processed by the job of the function NvM\_WriteAll (NvMSelectBlockForWriteAll is checked) and which has not been written during processing of the NvM\_WriteAll job.

NVM\_BLOCK\_DATASET, the job of the function NvM\_WriteAll shall copy only the RAM block to the corresponding NV block which is selected via the data index in the

**[SWS\_NvM\_00253]** ⌈The job of the function NvM\_WriteAll shall request a CRC recalculation and renew the CRC from a NVRAM block before writing the data if a

**[SWS\_NvM\_00683]** ⌈The job of the function NvM\_WriteAll shall set the block specific request result to NVM\_REQ\_NOT\_OK if the write retry counter becomes

greater than the configured NVM\_MAX\_NUM\_OF\_WRITE\_RETRIES. ⌋ ( )

**[SWS\_NvM\_00684]** ⌈The job of the function NvM\_WriteAll shall report

the configured NVM\_MAX\_NUM\_OF\_WRITE\_RETRIES. ⌋ ( )

**[SWS\_NvM\_00296]** ⌈The job of the function NvM\_WriteAll shall check the number of write retries by a write retry counter to avoid infinite loops. Each unsuccessful result reported by the MemIf module shall be followed by an increment of the retry counter.

protected NVRAM block without error notification. ⌋ ( )

a loss of redundancy has been detected.⌋ (SRS\_Mem\_00136)

**[SWS\_NvM\_00339]** ⌈In case of NVRAM block management type

CRC is configured for this NVRAM block. ⌋ (SRS\_LIBS\_08535)

NVRAM block without error notification. ⌋ ( )

⌋ ( )

⌋ ( )

administrative block. ⌋ ( )

126 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

management type of the processed NVRAM block is NVM\_BLOCK\_REDUNDANT.⌋

NVM\_BLOCK\_REDUNDANT the job of the function NvM\_WriteAll shall start to copy the data of the RAM block to NV block which has \_not\_ been read during the jobs started by NvM\_ReadBlock, NvM\_ReadPRAMBlock or NvM\_ReadAll then continue

**[SWS\_NvM\_00337]** ⌈The job of the function NvM\_WriteAll shall set the single block

<span id="page-125-0"></span>**[SWS\_NvM\_00238]** ⌈The job of the function NvM\_WriteAll shall complete the job in

NVM\_BLOCK\_REDUNDANT and at least one of the NV blocks has been written

request result to NVM\_REQ\_OK if the processed NVRAM block is of type

a non-destructive way for the NVRAM block currently being processed if a

NVM\_REQ\_CANCELED in case of cancellation of NvM\_WriteAll. ⌋ ( )

code condition, due to a failed NVRAM block write, to the DEM. ⌋ ( )

cancellation of NvM\_WriteAll is signaled by a call of NvM\_CancelWriteAll. ⌋ ( )

**[SWS\_NvM\_00237]** ⌈The NvM module shall set the multi block request result to

**[SWS\_NvM\_00685]** ⌈NvM\_WriteAll: The NvM module shall anyway report the error

**[SWS\_NvM\_00318]** ⌈The job of the function NvM\_WriteAll shall set the multi block request result to NVM\_REQ\_NOT\_OK if the processing of at least one NVRAM block

Note: When the result of an individual block processing (in the context of a multiblock job) is different than NVM\_REQ\_OK, the individual block processing is

**[SWS\_NvM\_00329]** ⌈If the job of the function NvM\_WriteAll has successfully written data to NV memory for a NVRAM block configured with NvMWriteBlockOnce == TRUE, the job shall immediately set the corresponding write protection flag in the

**[SWS\_NvM\_00720]** ⌈The NvM module's environment shall have initialized the NvM

No other multiblock request shall be pending when the NvM module's environment

**[SWS\_NvM\_00763]** ⌈If the processed NVRAM block is of type

( )

to copy the other NV block.⌋ ( )

successfully. ⌋ ( )

fails. ⌋ ( )

considered as failed.

administrative block. ⌋ ( )

calls the function NvM\_WriteAll.

module before it calls the function NvM\_WriteAll. ⌋ ( )

127 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

Note: To avoid the situation that in case of redundant NVRAM blocks two different NV blocks are containing different but valid data at the same time, each client of the

**[SWS\_NvM\_00971]**⌈ The multi block service NvM\_WriteAll shall only be provided by

void NvM\_CancelWriteAll (

*Description* Service to cancel a running NvM\_WriteAll request.

**[SWS\_NvM\_00019]** ⌈The function NvM\_CancelWriteAll shall cancel a running NvM\_WriteAll request. It shall terminate the NvM\_WriteAll request in a way that the data consistency during processing of a single NVRAM block is not compromised⌋

**[SWS\_NvM\_00232]** ⌈The function NvM\_CancelWriteAll shall signal the request to

**[SWS\_NvM\_00233]** ⌈The function NvM\_CancelWriteAll shall be without any effect if

**[SWS\_NvM\_00234]** ⌈The function NvM\_CancelWriteAll shall treat multiple requests to cancel a running NvM\_WriteAll request as one request, i.e. subsequent requests

NvM\_WriteAll service may call NvM\_InvalidateNvBlock in advance.

the NvM master.⌋()

**[SWS\_NvM\_00458]**⌈

*Syntax*

**8.1.3.3.3 NvM\_CancelWriteAll**

*Service ID [hex]* 0x0a

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* NvM.h

the NvM module and return. ⌋ ( )

no NvM\_WriteAll request is pending. ⌋ ( )

(SRS\_Mem\_08540)

will be ignored. ⌋ ( )

⌋(SRS\_Mem\_08558, SRS\_Mem\_08540)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Service Name* NvM\_CancelWriteAll

void )

128 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00235]** ⌈The request result of the function NvM\_CancelWriteAll shall be

error/status attribute field of the pending blocks to NVM\_REQ\_CANCELED and for the currently written block after the processing of a single NVRAM block is finished to

**[SWS\_NvM\_00716]** ⌈The NvM module's environment shall have initialized the NvM

**[SWS\_NvM\_00420]** ⌈The function NvM\_CancelWriteAll shall signal the NvM module and shall not be queued, i.e. there can be only one pending request of this type. ⌋ ( )

implicitly given by the result of the NvM\_WriteAll request to be canceled. ⌋ ( )

**[SWS\_NvM\_00236]** ⌈The function NvM\_CancelWriteAll shall only modify the

NVM\_REQ\_OK or NVM\_REQ\_NOT\_OK depending on the success of the write

module before it calls the function function NvM\_CancelWriteAll. ⌋ ( )

operation. ⌋ ( )

129 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**8.1.3.3.4 NvM\_ValidateAll**

*Service Name* NvM\_ValidateAll

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Service ID [hex]* 0x19

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* NvM.h

⌋(SRS\_Mem\_00137)

(SRS\_Mem\_00137)

(SRS\_Mem\_00137)

void NvM\_ValidateAll (

void )

*Description* Initiates a multi block validation request.

RAM Block status to "VALID / CHANGED".⌋ (SRS\_Mem\_00137)

shall be processed by the NvM\_MainFunction.⌋ (SRS\_Mem\_00137)

**[SWS\_NvM\_00856]** ⌈If auto validation is configured for an NVRAM Block

(NvMBlockUseAutoValidation == TRUE), the function NvM\_ValidateAll shall set the

**[SWS\_NvM\_00857]** ⌈For blocks which meet the conditions of SWS\_NvM\_00856 and in addition have CRC calculation in RAM configured the function NvM\_ValidateAll shall request the recalculation of CRC in the background, i.e. the CRC recalculation

**[SWS\_NvM\_00858]** ⌈The function NvM\_ValidateAll shall signal the request to the NvM module and return. The NVRAM Manager shall defer the processing of the requested NvM\_ValidateAll function until all single block job queues are empty.⌋

**[SWS\_NvM\_00859]** ⌈The NvM module's environment shall have initialized the NvM

**[SWS\_NvM\_00860]** ⌈The job of the function NvM\_ValidateAll shall process only the

(NvM\_WriteRamBlockToNvm) for all blocks for which the corresponding NVRAM

module before it calls the function NvM\_ValidateAll.⌋ (SRS\_Mem\_00137)

permanent RAM blocks or call explicit synchronization callback

Block parameter NvMBlockUseAutoValidation is configured to true.⌋

**[SWS\_NvM\_00855]**⌈

*Syntax*

130 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00861]** ⌈The job of the function NvM\_ValidateAll shall set each proceeding block specific request result for NVRAM blocks and the multi block

**[SWS\_NvM\_00862]** ⌈The job of the function NvM\_ValidateAll shall set the block specific request result to NVM\_REQ\_OK if the RAM block was successfully

request result to NVM\_REQ\_PENDING in advance.⌋ (SRS\_Mem\_00137)

validated.⌋ (SRS\_Mem\_00137)

131 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

been configured to be processed by it and dynamic configuration is enabled. ⌋

**[SWS\_NvM\_00912]** ⌈ The job of the function NvM\_FirstInitAll shall also process the block with ID 1 (which holds the configuration ID of the NvM module), if this block has

For each processed block, the job of the function will either write it with default data (if it is not of type DATASET and it has default data) or invalidate the block (if it is of

The term "default data" means the data from the ROM block (if any) or the one

If NvM\_FirstInitAll is called after NvM\_ReadAll, then an inconsistency between the NvM user's expectation of RAM block contents and the actual RAM block contents can occur. Even worse, also concurrent writes to the RAM block content from NvM user side and NvM\_FirstInitAll could occur. Hence, calling NvM\_FirstInitAll after

provided inside the InitBlockCallback (if any) by the related block owner.

The function initiates a multi block first initialization request. The job of the function does not care if a block exists in the non-volatile memory or not OR if it is valid (i.e.

**8.1.3.3.5 NvM\_FirstInitAll**

*Service Name* NvM\_FirstInitAll

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

void )

void NvM\_FirstInitAll (

not corrupted) or not, when processing it.

**[SWS\_NvM\_91001]**⌈

*[hex]* 0x14

*(in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* NvM.h

type DATASET or without default data).

NvM\_ReadAll should generally be avoided.

In light of the above, the following requirements apply:

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

132 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00913]** ⌈ If a block of type NATIVE that is processed by the

neither permanent RAM nor explicit synchronization then that block shall be processed by using the internal NvM buffer as its RAM and, upon processing, its

like for the processing of a NvM\_RestoreBlockDefaults request. ⌋

processing, its RAM block state shall be left untouched. ⌋

same mechanism as for NvM\_InvalidateNvBlock. ⌋

using the same mechanism as for NvM\_InvalidateNvBlock. ⌋

RAM block state shall be left untouched. ⌋

default data. ⌋

instances of the block. ⌋

NvM\_FirstInitAll has default data, the NV block shall be written with its default data.⌋

**[SWS\_NvM\_00915]** ⌈ If a NATIVE block that has either permanent RAM or explicit synchronization is processed by the NvM\_FirstInitAll and the block has default data (ROM or Init Callback) then the blocks RAM will be updated with the default data, just

**[SWS\_NvM\_00916]** ⌈ If a block of type REDUNDANT that is processed by the NvM\_FirstInitAll has default data, both block instances shall be written with that

NvM\_FirstInitAll has neither permanent RAM nor explicit synchronization then that block shall be processed by using the internal NvM buffer as its RAM and, upon

**[SWS\_NvM\_00918]** ⌈ If a REDUNDANT block that has either permanent RAM or explicit synchronization is processed by the NvM\_FirstInitAll and the block has default data (ROM or Init Callback) then the blocks RAM will be updated with the default data, just like for the processing of a NvM\_RestoreBlockDefaults request.⌋

NvM\_FirstInitAll does not have default data, the block shall be invalidated using the

NvM\_FirstInitAll does not have default data, both block instances shall be invalidated

**[SWS\_NvM\_00921]** ⌈ If a NATIVE block that is processed by the NvM\_FirstInitAll has only the Init Callback configured and the return value of the callback is not E\_OK

**[SWS\_NvM\_00920]** ⌈ If a block of type REDUNDANT that is processed by the

**[SWS\_NvM\_00917]** ⌈ If a REDUNDANT block that is processed by the

**[SWS\_NvM\_00919]** ⌈ If a block of type NATIVE that is processed by the

then the job of the function NvM\_FirstInitAll shall invalidate the block. ⌋

**[SWS\_NvM\_00922]** ⌈ If a REDUNDANT block that is processed by the

NvM\_FirstInitAll has only the Init Callback configured and the return value of the callback is not E\_OK then the job of the function NvM\_FirstInitAll shall invalidate both

Note: An Init Callback returning something else than E\_OK is interpreted as a runtime decision of the block owner not to provide default data via this callback. In this case, in order for the state of the block not to remain ambiguous, it is invalidated.

**[SWS\_NvM\_00914]** ⌈ If a NATIVE block that is processed by the NvM\_FirstInitAll has

133 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

NvM\_FirstInitAll or by the block owner (which must know about the execution of the NvM\_FirstInitAll function and related job). This is due to the fact that, upon successful completion of the job of the NvM\_FirstInitAll, all selected blocks must have a well

**[SWS\_NvM\_00923]** ⌈ The job of the function NvM\_FirstInitAll shall invalidate all blocks that are of type DATASET and that have been configured to be processed by

**[SWS\_NvM\_00924]** ⌈ The job of the function NvM\_FirstInitAll shall invalidate all NV block instances of a block of type DATASET, if the block was configured to be

**[SWS\_NvM\_00925]** ⌈ If the writing of a block of type NATIVE with its default data

**[SWS\_NvM\_00926]** ⌈ If the writing of a block of type REDUNDANT with its default data fails for both instances, the job of the function NvM\_FirstInitAll shall set the

**[SWS\_NvM\_00927]** ⌈ If the invalidation of a block of type NATIVE fails, the job of the

**[SWS\_NvM\_00928]** ⌈ If the invalidation of a block of type REDUNDANT fails for at least one of the two block instances, the job of the function NvM\_FirstInitAll shall set

Note: Since the purpose of the FirstInitAll is to have all selected NvM blocks in a well defined state (either written successfully with the default data or invalidated), if one of the two duplicates of the REDUNDANT block was not invalidated successfully, this

**[SWS\_NvM\_00929]** ⌈ If the invalidation of a block of type DATASET fails for at least one of its NV block instances then the job of the function NvM\_FirstInitAll shall set

Note: Since the purpose of the FirstInitAll is to have all selected NvM blocks in a well defined state if at least one of the NV block instances of the DATASET block was not invalidated successfully, this has to be known. The NvM\_FirstInitAll processing of blocks of type DATASET implies invalidating all NV block instances of all processed

**[SWS\_NvM\_00930]** ⌈ Blocks without permanent RAM block and without explicit synchronization can be configured to be processed by the NvM\_FirstInitAll. ⌋

**[SWS\_NvM\_00931]** ⌈ The write protection status of a block shall be completely

Note: The block write protection needs to be handled by the caller of the

function NvM\_FirstInitAll shall set the request result to NVM\_REQ\_NOT\_OK. ⌋

has to be known. This is not like the "write" case (see requirements

SWS\_NvM\_00284 and SWS\_NvM\_00274 for more details).

fails, the job of the function NvM\_FirstInitAll shall set the request result to

it. ⌋

processed by it. ⌋

NVM\_REQ\_NOT\_OK. ⌋

request result to NVM\_REQ\_NOT\_OK. ⌋

the request result to NVM\_REQ\_NOT\_OK. ⌋

the request result to NVM\_REQ\_NOT\_OK. ⌋

ignored by the NvM\_FirstInitAll functionality. ⌋

blocks of type DATASET.

known and well defined state.

134 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00932]** ⌈ The write block once functionality shall not be triggered by

Note: The reason behind this is to allow the blocks that are Write Once Only to be written via the NvM\_WriteBlock API with valid values, after being initialized by the job

**[SWS\_NvM\_00933]** ⌈ The locked status of a block shall be completely ignored by the

Note: The block locking needs to be handled by the caller of the NvM\_FirstInitAll or by the block owner (which must know about the execution of the NvM\_FirstInitAll function and related job). This is due to the fact that, upon successful completion of the job of the NvM\_FirstInitAll, all selected blocks must have a well known and well

synchronization has been successfully written into the non-volatile memory by the job

**[SWS\_NvM\_00934]** ⌈ If a block that has either permanent RAM or explicit

**[SWS\_NvM\_00935]** ⌈ If a block that has either permanent RAM or explicit synchronization has been successfully invalidated by the job of the function

**[SWS\_NvM\_00938]** ⌈ If the NvM module is not initialized and the function

NvM\_FirstInitAll is called, it shall report the Det error NVM\_E\_UNINIT and return

NvM\_FirstInitAll is called, it shall report the Det error NVM\_E\_BLOCK\_PENDING and

**[SWS\_NvM\_00939]** ⌈ If a multi block operation is PENDING and the function

Note: The error NVM\_E\_BLOCK\_PENDING is used to indicate that another

multiblock operation is accepted but not completed by NvM. This is due to the fact that the NvM module can only accept and process one multiblock operation at a time.

**[SWS\_NvM\_00940]** ⌈ The job of the function NvM\_FirstInitAll shall set the multi block request result to NVM\_REQ\_NOT\_OK if the processing of at least one NVRAM block

NvM\_FirstInitAll then its RAM block state shall be left untouched. ⌋

of the function NvM\_FirstInitAll then its RAM block state shall be set to VALID /

**[SWS\_NvM\_00936]** ⌈ The job of the function NvM\_FirstInitAll shall not be started while there are single block requests that need to be processed by the NvM module.

**[SWS\_NvM\_00937]** ⌈ The job of the function NvM\_FirstInitAll, once started, shall not be interrupted by any single block requests except write requests for immediate

NvM\_FirstInitAll. ⌋

defined state.

UNCHANGED. ⌋

⌋

blocks. ⌋

fails. ⌋

without performing any other activities. ⌋

return without performing any other activities. ⌋

of the function NvM\_FirstInitAll.

NvM\_FirstInitAll functionality. ⌋

135 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

Note: When the result of an individual block processing (in the context of a multiblock job) is different than NVM\_REQ\_OK, the individual block processing is

considered as failed.

136 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

The function NvM\_JobEndNotification is affected by the common [\[SWS\\_NvM\\_00028\]](#page-172-1)

*Description* Function to be used by the underlying memory abstraction to signal end of job

**[SWS\_NvM\_00111]** ⌈The callback function NvM\_JobEndNotification is used by the

This routine might be called in interrupt context, depending on the calling function. All

memory abstraction modules should be configured to use the same mode

NvM\_JobEndNotification if polling mode is disabled via NvMPollingMode.

**[SWS\_NvM\_00440]** ⌈The NvM module shall only provide the callback function

underlying memory abstraction to signal end of job without error. Note: Successful job end notification of the memory abstraction:

**8.1.3.4 Callback notification of the NvM module**

⌋ ( )

*Syntax*

**[SWS\_NvM\_00462]**⌈

*Service ID [hex]* 0x11

*Parameters (in)* None

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* NvM\_MemIf.h

 Read finished & OK Write finished & OK Erase finished & OK

configuration parameters. ⌋ ( )

(callback/polling). ⌋ ( )

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Service Name* NvM\_JobEndNotification

void )

without error.

Emulation) to signal end of job state with or without error.

**8.1.3.4.1 NVRAM Manager job end notification without error**

void NvM\_JobEndNotification (

**[SWS\_NvM\_00438]** ⌈The NvM module shall provide callback functions to be used by

the underlying memory abstraction (EEPROM abstraction / FLASH EEPROM

137 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Description* Function to be used by the underlying memory abstraction to signal end of job

**[SWS\_NvM\_00112]** ⌈The callback function NvM\_JobErrorNotification is to be used

This routine might be called in interrupt context, depending on the calling function. All

memory abstraction modules should be configured to use the same mode

The function NvM\_JoberrorNotification is affected by the common

[\[SWS\\_NvM\\_00028\]](#page-172-1) configuration parameters. ⌋ ( )

**[SWS\_NvM\_00441]** ⌈The NvM module shall only provide the callback function NvM\_JobErrorNotification if polling mode is disabled via NvMPollingMode.

by the underlying memory abstraction to signal end of job with error. Note: Unsuccessful job end notification of the memory abstraction:

**8.1.3.4.2 NVRAM Manager job end notification with error** 

void NvM\_JobErrorNotification (

**[SWS\_NvM\_00463]**⌈

*Service ID [hex]* 0x12

*Parameters (in)* None

*(inout)* None

*Parameters (out)* None

*Return value* None

⌋(SRS\_Mem\_00125)

(callback/polling). ⌋ ( )

*Available via* NvM\_MemIf.h

 Read aborted or failed Write aborted or failed Erase aborted or failed

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Service Name* NvM\_JobErrorNotification

void )

with error.

138 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00346]** ⌈If polling mode is enabled, the function NvM\_MainFunction

These functions are directly called by the Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non

<span id="page-137-0"></span>**[SWS\_NvM\_00256]** ⌈The function NvM\_MainFunction shall perform the processing

**[SWS\_NvM\_00333]** ⌈The function NvM\_MainFunction shall perform the CRC

over the job to the lower layers) after CRC calculation for this block has been

recalculation if requested for a NVRAM block in addition to [SWS\\_NvM\\_00256.](#page-137-0) ⌋ ( )

**[SWS\_NvM\_00334]** ⌈The NvM module shall only start writing of a block (i.e. hand

**[SWS\_NvM\_00257]** ⌈The NvM module shall only do/start job processing, queue management and CRC recalculation if the NvM\_Init function has internally set an

**[SWS\_NvM\_00258]** ⌈The function NvM\_MainFunction shall restart a destructively canceled request caused by an immediate priority request after the NvM module has

**[SWS\_NvM\_00259]** ⌈The function NvM\_MainFunction shall supervise the immediate priority queue (if configured) regarding the existence of immediate priority requests. ⌋

processed the immediate priority request [\[SWS\\_NvM\\_00182\]](#page-45-0). ⌋ ( )

shall check the status of the requested job sent to the lower layer. ⌋ ( )

void NvM\_MainFunction (

*Description* Service for performing the processing of the NvM jobs.

⌋(SRS\_BSW\_00425, SRS\_BSW\_00373, SRS\_BSW\_00172)

**8.1.3.5 Scheduled functions**

*Service Name* NvM\_MainFunction

void )

reentrant.

*Syntax*

**[SWS\_NvM\_00464]**⌈

*Service ID [hex]* 0x0e

of the NvM module jobs. ⌋ ( )

finished. ⌋ ( )

( )

"INIT DONE" signal. ⌋ ( )

*Available via* SchM\_NvM.h

139 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**[SWS\_NvM\_00347]** ⌈If callback routines are configured, the function

device ID MEMIF\_BROADCAST\_ID [\[7\].](#page-12-3) For this purpose (status is

an asynchronous service. ⌋ ( )

polling or callback mode. ⌋ ( )

configured to have a CRC. ⌋ ( )

further job processing is possible. ⌋ ( )

NvM\_MainFunction shall call callback routines to the upper layer after completion of

**[SWS\_NvM\_00350]** ⌈In case of processing an NvM\_WriteAll multi block request, the function NvM\_MainFunction shall not call callback routines to the upper layer as long as the service MemIf\_GetStatus returns MEMIF\_BUSY\_INTERNAL for the reserved

MEMIF\_BUSY\_INTERNAL), the function NvM\_MainFunction shall cyclically poll the status of the Memory Hardware Abstraction independent of being configured for

**[SWS\_NvM\_00349]** ⌈The function NvM\_MainFunction shall return immediately if no

**[SWS\_NvM\_00721]** ⌈NVRAM blocks with immediate priority are not expected to be

140 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

Crc\_- Crc.h This service makes a CRC16 calculation on Crc\_Length data bytes.

The following table defines all interfaces which are required to fulfill an optional

<span id="page-139-0"></span>**8.1.4 Expected Interfaces**

context to which its functionality is mapped:

individual NV block

**8.1.4.1 Mandatory Interfaces**

functionality of the module.

*API Function Header* 

ImmediateBlock MemIf.h

**[SWS\_NvM\_00465]**⌈

MemIf\_Erase-

MemIf\_GetJob-

MemIf\_Invalidate-

individual NV block⌋()

⌋(SRS\_BSW\_00383, SRS\_BSW\_00384)

<span id="page-139-1"></span>**8.1.4.2 Optional Interfaces**

functionality of the module.

*Header* 

*File Description*

**[SWS\_NvM\_00466]**⌈

*API Function*

In this chapter, all interfaces required by other modules are listed.

**[SWS\_NvM\_00969]**⌈ The NvM shall call the expected interface in the same partition

The following table defines all interfaces which are required to fulfill the core

*File Description*

Index.

The master partition for all general functionality, not directly related to an

MemIf\_Cancel MemIf.h Invokes the "Cancel" function of the underlying memory abstraction

Result MemIf.h Invokes the "GetJobResult" function of the underlying memory

Block MemIf.h Invokes the "InvalidateBlock" function of the underlying memory

MemIf\_Read MemIf.h Invokes the "Read" function of the underlying memory abstraction

MemIf\_Write MemIf.h Invokes the "Write" function of the underlying memory abstraction

MemIf\_GetStatus MemIf.h Invokes the "GetStatus" function of the underlying memory

module selected by the parameter DeviceIndex.

Invokes the "EraseImmediateBlock" function of the underlying memory abstraction module selected by the parameter Device

abstraction module selected by the parameter DeviceIndex.

abstraction module selected by the parameter DeviceIndex.

abstraction module selected by the parameter DeviceIndex.

module selected by the parameter DeviceIndex.

module selected by the parameter DeviceIndex.

The corresponding satellite partition for all functionality directly related to an

Crc.h This service makes a CRC32 calculation on Crc\_Length data bytes.

Mode MemIf.h Invokes the "SetMode" functions of all underlying memory abstraction

In this chapter, all interfaces are listed for which the target function can be

**[SWS\_NvM\_00740]** ⌈If a callback is configured for a NVRAM block, every

configured. The target function is usually a callback function. The names of these

(NvMSingleBlockCallback) shall be optionally configurable for all NV blocks (see

<span id="page-140-0"></span>**[SWS\_NvM\_00113]** ⌈The notification of a caller via an asynchronous callback routine

asynchronous block request to the block itself shall be terminated with an invocation

**[SWS\_NvM\_00742]** ⌈If no callback is configured for a NVRAM block, there shall be no asynchronous notification of the caller in case of an asynchronous block request. ⌋

<span id="page-140-1"></span>**[SWS\_NvM\_00260]** ⌈A common callback entry (NvMMultiBlockCallback) which is not bound to any NVRAM block shall be optionally configurable for all asynchronous

SAE J1850 parameters

Error Det.h Service to report development errors.

modules.

interfaces are not fixed because they are configurable.

multi block requests (including NvM\_CancelWriteAll). ⌋ ( )

**8.1.4.3.1 Single block job end notification**

⌋(SRS\_BSW\_00383, SRS\_BSW\_00384)

**8.1.4.3 Configurable interfaces**

ECUC\_NvM\_00061).⌋()

of the callback routine. ⌋ ( )

( )

Crc.h This service makes a CRC8 calculation on Crc\_Length data bytes, with

Called by SW-Cs or BSW modules to report monitor status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/DemConfigSet/Dem EventParameter/DemEventReportingType} == STANDARD\_REPORTING)

141 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

CalculateC-RC16

Crc\_- CalculateC-RC32

Crc\_- CalculateC-RC8

Dem\_Set-

Det\_Report-

MemIf\_Set-

EventStatus Dem.h

142 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

Std\_ReturnType NvM\_MultiBlockCallbackFunction ( NvM\_MultiBlockRequestType MultiBlockRequest,

NvM\_RequestResultType JobResult

**[SWS\_NvM\_00467]**⌈

*Syntax*

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*Available via* NvM\_Externals.h

Type

configured in NvM that belongs to a SW-C.

**8.1.4.3.2 Multi block job end notification**

*Service Name* NvM\_MultiBlockCallbackFunction

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

**[SWS\_NvM\_00468]**⌈

*Syntax*

*Service Name* NvM\_SingleBlockCallbackFunction

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Std\_ReturnType NvM\_SingleBlockCallbackFunction (

processed block job

unsuccessfully

Note: The following requirements are related to the above mentioned callback

[SWS\\_NVM\\_00176,](#page-44-1) [SWS\\_NVM\\_00281,](#page-120-0) [SWS\\_NvM\\_00113](#page-140-0) and [ECUC\\_NvM\\_00506.](#page-194-1)

Note: Please refer to NvMSingleBlockCallback in chapter 10. The Single block job end notification might be called in interrupt context only if there is no callback

block request has been finished.

⌋(SRS\_BSW\_00457, SRS\_BSW\_00360, SRS\_BSW\_00333)

*Description* Per block callback routine to notify the upper layer that an asynchronous single

BlockRequest The request type (read, write, ... etc.) of the previous

JobResult The request result of the previous processed block job.

E\_OK: callback function has been processed successfully

any other: callback function has been processed

NvM\_BlockRequestType BlockRequest, NvM\_RequestResultType JobResult

The request type (read, write, ... etc.) of the previous

E\_OK: callback function has been processed successfully

E\_OK: callback function has been processed successfully

any other: callback function has been processed

any other: callback function has been processed

JobResult The request result of the previous processed multi block job.

processed multi block job

unsuccessfully

Note: The following requirements are related to the above mentioned callback

Std\_ReturnType NvM\_InitBlockCallbackFunction ( NvM\_InitBlockRequestType InitBlockRequest

*(in)* InitBlockRequest The request type (read, restore, ... etc.) of the currently processed block

Note: Please refer to NvMMultiBlockCallback in chapter 10. The Multi block job end notification might be called in interrupt context, depending on the calling function.

block request has been finished.

⌋(SRS\_BSW\_00457, SRS\_BSW\_00360, SRS\_BSW\_00333)

**8.1.4.3.3 Callback function for block initialization**

*Service Name* NvM\_InitBlockCallbackFunction

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Return value* Std\_ReturnType

[SWS\\_NVM\\_00179,](#page-44-2) [SWS\\_NVM\\_00260](#page-140-1) and [ECUC\\_NvM\\_00500.](#page-176-0)

*Description* Common callback routine to notify the upper layer that an asynchronous multi

143 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Description* Per block callback routine which shall be called by the NvM module when default data needs to be restored in RAM, and a ROM block is not configured.

unsuccessfully

*Parameters (in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

**[SWS\_NvM\_00469]**⌈

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_ReturnType

*Available via* NvM\_Externals.h

MultiBlock Request

144 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Available via* NvM\_Externals.h

to reflect this. ⌋ ( )

NvM that belongs to a SW-C.

⌋(SRS\_BSW\_00457, SRS\_BSW\_00360, SRS\_BSW\_00333)

then the request result shall be set to NVM\_REQ\_NOT\_OK.

Note: The following requirements are related to the above mentioned callback:

**[SWS\_NvM\_00369]** ⌈If the Init block callback returns a value different than E\_OK

Note: The Init block callback is called either if a read request for a block failed in retrieving the data from the non-volatile memory or if explicit default data recovery is

Note: Please refer to NvMInitBlockCallback in chapter 10. The init block callback function might be called in interrupt context only if there is no callback configured in

**[SWS\_NvM\_00967]**⌈ If the block is configured with CalcRamBlockCrc and if the return value for NvMInitBlockCallback is E\_OK then NvM shall synchronize the data

with the NvM mirror before calculating the CRC over it. (SRS\_Mem\_08538,

SRS\_LIBS\_08533, SRS\_Mem\_00016, SRS\_Mem\_00018)⌋()

requested. Either way, if the Init block callback does not indicate E\_OK,

[SWS\\_NVM\\_00085,](#page-38-3) [SWS\\_NVM\\_00266,](#page-98-1) [SWS\\_NvM\\_00817](#page-112-0) and [ECUC\\_NvM\\_00116.](#page-193-2)

the read/restore default operation has failed completely and the request result needs

145 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Parameters (in)* NvMBuffer the address of the buffer where the data can be read from

**8.1.4.3.4 Callback function for RAM to NvM copy**

void\* NvMBuffer

Std\_ReturnType NvM\_WriteRamBlockToNvm (

*(out)* NvMBuffer the address of the buffer where the data shall be written to

unsuccessfully

copy data from RAM block to NvM module's mirror.

Note: Please refer to NvMWriteRamBlockToNvCallback in chapter 10.

Std\_ReturnType NvM\_ReadRamBlockFromNvm (

**8.1.4.3.5 Callback function for NvM to RAM copy**

const void\* NvMBuffer

*Service Name* NvM\_ReadRamBlockFromNvm

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Description* Block specific callback routine which shall be called in order to let the application

**[SWS\_NvM\_00541]** ⌈The RAM to NvM copy callback shall be a function pointer. ⌋ ( )

E\_OK: callback function has been processed successfully

any other: callback function has been processed

*Service Name* NvM\_WriteRamBlockToNvm

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Return value* Std\_ReturnType

*Available via* NvM\_Externals.h

⌋(SRS\_BSW\_00457)

**[SWS\_NvM\_00540]**⌈

*Syntax*

*Service ID [hex]*

*Parameters (in)* None

*(inout)* None

**[SWS\_NvM\_00539]**⌈

*Syntax*

*Service ID [hex]*

*Parameters* 

*Parameters* 

E\_OK: callback function has been processed successfully

any other: callback function has been processed

unsuccessfully

copy data from NvM module's mirror to RAM block.

Note: Please refer to NvMReadRamBlockFromNvCallback in chapter 10.

*Description* Block specific callback routine which shall be called in order to let the application

**[SWS\_NvM\_00542]** ⌈The NvM to RAM copy callback shall be a function pointer. ⌋ ( )

146 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_ReturnType

*Available via* NvM\_Externals.h

⌋(SRS\_LIBS\_08533, SRS\_BSW\_00457)

- asynchronous request (result via callback or polling)

- asynchronous request (result via callback or polling) - affects all NVRAM blocks with permanent RAM data

- success signaled to the task via command interface

- handled by NVRAM manager task via request list

147 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

<span id="page-146-0"></span>**8.1.5 API Overview**

- NvM\_SetDataIndex (...) - NvM\_GetDataIndex (...) - NvM\_SetBlockProtection (...) - NvM\_GetErrorStatus(...) - NvM\_SetRamBlockStatus(...)

- NvM\_ReadBlock(...) - NvM\_WriteBlock(...)

- NvM\_EraseNvBlock(...) - NvM\_InvalidateNvBlock(...) - NvM\_CancelJobs(…) - NvM\_ReadPRAMBlock(...) - NvM\_WritePRAMBlock(...)

- NvM\_RestoreBlockDefaults(...)

- NvM\_RestorePRAMBlockDefaults(...)

Type 1:

Type 2:

Type 3:

Type 4: - NvM\_Init(...)

- NvM\_ReadAll(...) - NvM\_WriteAll(...) - NvM\_CancelWriteAll(...) - NvM\_ValidateAll(...)

**Request Types Characteristics of Request Types**

- synchronous request - affects one RAM block - available for all SW-Cs

- affects one NVRAM block

- available for all SW-Cs

- synchronous request - basic initialization

inside the function itself

148 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Type* boolean

*Direction* IN

*Comment* --

*Variation* --

This chapter is an addition to the specification of the NvM module. Whereas the other

0 E\_OK Operation successful

configClass : ECV.subEltList("NvM/NvMCommon/NvMApiConfigClass");

isConfigClass3 = configClass.value() == "NVM\_API\_CONFIG\_CLASS\_3";

1 E\_NOT\_OK Operation failed

corresponding AUTOSAR service in terms of the SWC template. The interfaces described here will be visible on the VFB and are used to generate the RTE between

parts of the specification define the behavior and the C-interfaces of the corresponding basic software module, this chapter formally specifies the

*Comment* Service for setting/resetting the write protection for a NV block.

<span id="page-147-0"></span>**8.2 Service Interfaces**

<span id="page-147-1"></span>application software and the NvM module.

**8.2.1 Client-Server-Interfaces**

*Comment* --

*Variation* --

*IsService* true

*Operation* SetBlockProtection

**FOR**

**LET**

**WHERE**

isConfigClass3;

ProtectionEnabled

E\_NOT\_OK

*Name* NvMAdmin

**8.2.1.1 NvM\_Admin**

**[SWS\_NvM\_00737]**⌈

*Possible Errors*

*Variation*

*Parameters*

⌋()

*Possible Errors* E\_OK

0 E\_OK Operation successful

The parameter "SrcPtr" shall be typed by an ImplementationDataType of category DATA\_REFERENCE with the pointer target void to pass an

The parameter "DstPtr" shall be typed by an ImplementationDataType of category DATA\_REFERENCE with the pointer target void to pass an

1 E\_NOT\_OK Operation failed

*Comment* Block specific callback routine which shall be called in order to let the application

address (pointer) to the RAM Block.

*Comment* Block specific callback routine which shall be called in order to let the application

copy data from RAM block to NvM module's mirror.

copy data from NvM module's mirror to RAM block.

149 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

address (pointer) to the RAM Block.

**8.2.1.2 NvM\_Mirror**

**[SWS\_NvM\_00738]**⌈

*Possible Errors*

*Variation* --

*Parameters*

*Possible Errors*

*Variation* --

*Parameters*

*Possible Errors*

*Name* NvMMirror

*Comment* --

*Variation* --

*IsService* true

*Operation* ReadRamBlockFromNvM

SrcPtr

*Direction* IN

*Comment*

E\_OK E\_NOT\_OK

*Operation* WriteRamBlockToNvM

DstPtr

*Type* VoidPtr

*Direction* IN

*Comment*

E\_OK E\_NOT\_OK

*Variation* --

*Variation* --

*Type* ConstVoidPtr

150 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Comment* Callback that is called by the NvM module when default data needs to be restored

*Comment* This callback is called if the initialization of a block has completed.

*Type* NvM\_InitBlockRequestType

0 E\_OK RAM block content was updated

1 RTE\_E\_RAM\_UNCHANGED RAM block content was not changed

⌋()

**8.2.1.3 NvM\_NotifyInitBlock**

*Name* NvMNotifyInitBlock

to the RAM image

InitBlockRequest

*Direction* IN

*Comment* --

*Variation* --

**[SWS\_NvM\_00736]**⌈

*IsService* true

*Operation* InitBlock

*Variation* --

*Possible Errors* --

*Variation* --

*Possible Errors*

*Parameters*

⌋()

151 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

0 E\_OK Operation successful

1 E\_NOT\_OK Operation failed

**8.2.1.4 NvM\_NotifyJobFinished**

*IsService* true

*Operation* JobFinished

*Variation* --

*Variation* --

*Possible Errors* E\_OK

*Comment* --

*Variation* --

*IsService* true

*Name* NvMService

**8.2.1.5 NvM\_Service**

**[SWS\_NvM\_00734]**⌈

*Possible Errors*

*Parameters*

⌋()

*Name* NvMNotifyJobFinished

*Comment* Callback that is called when a job has finished

*Possible Errors* 0 E\_OK Operation successful

*Comment* Callback that gets called if a job has finished

BlockRequest

JobResult

*Direction* IN

*Comment* --

*Variation* --

*Direction* IN

*Comment* --

*Variation* --

*Type* NvM\_BlockRequestType

*Type* NvM\_RequestResultType

**[SWS\_NvM\_00735]**⌈

configClass : ECV.subEltList("NvM/NvMCommon/NvMApiConfigClass");

isConfigClass3 = configClass.value() == "NVM\_API\_CONFIG\_CLASS\_3";

configClass : ECV.subEltList("NvM/NvMCommon/NvMApiConfigClass");

isConfigClass2 = configClass.value() == "NVM\_API\_CONFIG\_CLASS\_2";

*Comment* Service for getting the currently set DataIndex of a dataset NVRAM block

*Type* uint8

*Direction* OUT

*Comment* --

*Variation* --

*Comment* Service to read the block dependent error/status information.

*Direction* OUT

*Comment* --

*Variation* --

152 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Type* NvM\_RequestResultType

*Operation* EraseBlock

*Possible Errors* E\_OK

*Operation* GetDataIndex

*Variation*

*Variation*

*Parameters*

*Possible Errors* E\_OK

*Variation* --

*Possible Errors* E\_OK

*Parameters*

*Operation* GetErrorStatus

*Comment* Service to erase a NV block.

**FOR**

**LET**

**FOR**

**LET**

**WHERE**

DataIndex

E\_NOT\_OK

RequestResult

E\_NOT\_OK

isConfigClass2;

**WHERE**

E\_NOT\_OK

isConfigClass3;

configClass : ECV.subEltList("NvM/NvMCommon/NvMApiConfigClass");

isConfigClass3 = configClass.value() == "NVM\_API\_CONFIG\_CLASS\_3";

configClass : ECV.subEltList("NvM/NvMCommon/NvMApiConfigClass");

isConfigClass2 = configClass.value() == "NVM\_API\_CONFIG\_CLASS\_2"; isConfigClass3 = configClass.value() == "NVM\_API\_CONFIG\_CLASS\_3";

> The parameter "DstPtr" shall be typed by an ImplementationDataType of category DATA\_REFERENCE with the pointer target void to pass an

configClass : ECV.subEltList("NvM/NvMCommon/NvMApiConfigClass");

isConfigClass2 = configClass.value() == "NVM\_API\_CONFIG\_CLASS\_2"; isConfigClass3 = configClass.value() == "NVM\_API\_CONFIG\_CLASS\_3";

153 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

isConfigClass2 OR isConfigClass3;

*Operation* InvalidateNvBlock

*Variation*

*Variation*

*Parameters*

*Possible Errors*

*Variation*

*Possible Errors* E\_OK

*Operation* ReadBlock

**FOR**

**LET**

**WHERE**

DstPtr

*Type* VoidPtr

*Direction* IN

*Comment*

E\_OK E\_NOT\_OK

*Operation* ReadPRAMBlock

*Comment* --

*Possible Errors* E\_OK

*Operation* RestoreBlockDefaults

*Variation* --

**FOR**

**LET**

**WHERE**

E\_NOT\_OK

*Comment* Service to invalidate a NV block.

**FOR**

**LET**

**WHERE**

E\_NOT\_OK

isConfigClass3;

*Comment* Service to copy the data of the NV block to its corresponding RAM block.

address (pointer) to the RAM Block.

isConfigClass2 OR isConfigClass3;

154 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

datasetMgdCount = blockMgmTypes.filter(isMgd).count();

*Comment* Service to restore the default data to its corresponding RAM block.

isConfigClass2 OR isConfigClass3;

configClass : ECV.subEltList("NvM/NvMCommon/NvMApiConfigClass");

isConfigClass2 = configClass.value() == "NVM\_API\_CONFIG\_CLASS\_2"; isConfigClass3 = configClass.value() == "NVM\_API\_CONFIG\_CLASS\_3";

address (pointer) to the RAM Block.

The parameter "DstPtr" shall be typed by an ImplementationDataType of category DATA\_REFERENCE with the pointer target void to pass an

configClass : ECV.subEltList("NvM/NvMCommon/NvMApiConfigClass");

isConfigClass2 = configClass.value() == "NVM\_API\_CONFIG\_CLASS\_2"; isConfigClass3 = configClass.value() == "NVM\_API\_CONFIG\_CLASS\_3";

configClass : ECV.subEltList("NvM/NvMCommon/NvMApiConfigClass");

isConfigClass2 = configClass.value() == "NVM\_API\_CONFIG\_CLASS\_2"; isConfigClass3 = configClass.value() == "NVM\_API\_CONFIG\_CLASS\_3"; blockMgmTypes = ECV.subEltList("NvM/NvMBlockDescriptor/NvMBlock

isMgd(mgmtType) = mgmtType.value() == "NVM\_BLOCK\_DATASET";

(isConfigClass2 OR isConfigClass3) AND (datasetMgdCount GT 0);

*Variation*

*Parameters*

*Possible Errors*

*Variation*

*Variation*

*Comment* --

*Possible Errors* E\_OK

*Operation* SetDataIndex

**FOR**

**LET**

**WHERE**

*Parameters* DataIndex

**FOR**

**LET**

**WHERE**

DstPtr

*Type* VoidPtr

*Direction* IN

*Comment*

E\_OK E\_NOT\_OK

*Variation* --

*Operation* RestorePRAMBlockDefaults

**FOR**

**LET**

**WHERE**

E\_NOT\_OK

ManagementType");

isConfigClass2 OR isConfigClass3;

*Comment* Service for setting the DataIndex of a dataset NVRAM block.

155 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

address (pointer) to the RAM Block.

*Type* uint8

*Direction* IN

*Comment* --

*Variation* --

useSetRamBlockStatus(useApi) = useApi.value() == true;

*Type* boolean

*Direction* IN

*Comment* --

*Variation* --

*Comment* Service to copy the data of the RAM block to its corresponding NV block.

isConfigClass2 OR isConfigClass3;

*Type* ConstVoidPtr

configClass : ECV.subEltList("NvM/NvMCommon/NvMApiConfigClass");

isConfigClass2 = configClass.value() == "NVM\_API\_CONFIG\_CLASS\_2"; isConfigClass3 = configClass.value() == "NVM\_API\_CONFIG\_CLASS\_3";

> The parameter "SrcPtr" shall be typed by an ImplementationDataType of category DATA\_REFERENCE with the pointer target void to pass an

nvmBlockUseSetRamBlockStatus = ECV.subEltList("NvM/NvMBlockDescriptor/

useSetRamBlockStatusCount = nvmBlockUseSetRamBlockStatus.filter(useSet

*Comment* Service for setting the RAM block status of an NVRAM block.

NvMBlockUseSetRamBlockStatus");

(useSetRamBlockStatusCount GT 0);

RamBlockStatus).count();

*Possible Errors*

*Variation*

*Parameters*

*Possible Errors*

*Variation*

*Parameters*

E\_OK E\_NOT\_OK

*Operation* SetRamBlockStatus

**LET**

**WHERE**

E\_OK E\_NOT\_OK

**FOR**

**LET**

**WHERE**

SrcPtr

*Direction* IN

*Comment*

*Operation* WriteBlock

BlockChanged

configClass : ECV.subEltList("NvM/NvMCommon/NvMApiConfigClass");

isConfigClass2 = configClass.value() == "NVM\_API\_CONFIG\_CLASS\_2"; isConfigClass3 = configClass.value() == "NVM\_API\_CONFIG\_CLASS\_3";

> The last asynchronous request has been finished successfully. This shall be the default value after reset.

The result of the last asynchronous request

the content of the RAM block has changed but has become invalid. The application is responsible to renew

The referenced block was skipped during execution of Nv M\_ReadAll or NvM\_WriteAll, e.g. Dataset NVRAM blocks (NvM\_ReadAll) or NVRAM blocks without a permanently

This status shall have the value 0.

NvM\_ReadBlock or NvM\_ReadAll

and validate the RAM block content.

OK 0x01 The last asynchronous read/write/control request has been finished unsuccessfully.

PENDING 0x02 An asynchronous read/write/control request is currently

is a data integrity failure.

Note: In case of NvM\_ReadBlock

156 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

pending.

0x03

0x04

*Variation* --

**FOR**

**LET**

**8.2.2 Implementation Data Types**

*Name* NvM\_RequestResultType

NVM\_REQ\_OK 0x00

NVM\_REQ\_NOT\_

NVM\_REQ\_

NVM\_REQ\_ INTEGRITY\_ FAILED

NVM\_REQ\_ BLOCK\_ SKIPPED

**WHERE**

E\_NOT\_OK

isConfigClass2 OR isConfigClass3;

**8.2.2.1 ImplementationDataType NvM\_RequestResultType**

E\_OK E\_NOT\_OK

*Operation* WritePRAMBlock

*Comment* --

*Possible Errors* E\_OK

**[SWS\_NvM\_00470]**⌈

*Kind* Type

*from* uint8

*Derived* 

*Range*

*Possible Errors*

*Variation*

<span id="page-155-0"></span>⌋()

The multi block request NvM\_WriteAll was canceled by calling NvM\_CancelWriteAll. Or Any single block job request (NvM\_ReadBlock, NvM\_WriteBlock, NvM\_Erase NvBlock, NvM\_InvalidateNvBlock and NvM\_RestoreBlock Defaults) was canceled by calling NvM\_CancelJobs.

0x08 The referenced NV block had the default values copied to

configured RAM block.

INVALIDATED 0x05 The referenced NV block is invalidated.

the RAM image.

This is an asynchronous request result returned by the API service NvM\_GetError Status. The availability of an asynchronous request result can be additionally signaled

NVM\_REQ\_NV\_

NVM\_REQ\_

NVM\_REQ\_ RESTORED\_ DEFAULTS

*Description*

*Available* 

⌋()

*Variation* --

*via* Rte\_NvM\_Type.h

*Name* NvM\_BlockIdType

*via* Rte\_NvM\_Type.h

*Name* NvM\_InitBlockRequestType

**[SWS\_NvM\_91123]**⌈

*Kind* Type

*Derived* uint8

**[SWS\_NvM\_00471]**⌈

*Kind* Type

*from* uint16

*Derived* 

*Description*

*Available* 

⌋()

*Variation* --

CANCELED 0x06

via a callback function.

**8.2.2.2 ImplementationDataType NvM\_BlockIdType**

157 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Range* 0..2^(16- NvMDatasetSelectionBits)-1 -- --

Reserved NVRAM block IDs: 0 -> to derive multi block request results via NvM\_Get

ErrorStatus 1 -> redundant NVRAM block which holds the configuration ID

Identification of a NVRAM block via a unique block identifier.

**8.2.2.3 ImplementationDataType NvM\_InitBlockRequestType**

PRAMBlockDefaults is requested on the block

NVM\_INIT\_READ\_BLOCK 0x00 NvM\_ReadBlock/ NvM\_ReadPRAMBlock is

BLOCK\_DEFAULTS 0x01 NvM\_RestoreBlockDefaults/ NvM\_Restore

BLOCK 0x02 NvM\_ReadAll is processing this block

ALL 0x03 NvM\_FirstInitAll is processing this block

NVM\_READ\_BLOCK 0x00 NvM\_ReadBlock/ NvM\_ReadPRAMBlock was

NVM\_WRITE\_BLOCK 0x01 NvM\_WriteBlock/ NvM\_WritePRAMBlock was

BLOCK 0x03 NvM\_EraseNvBlock was performed on the block

BLOCK 0x04 NvM\_InvalidateNvBlock was performed on the block

BLOCK 0x05 NvM\_ReadAll has finished processing this block

BLOCK\_DEFAULTS 0x02 NvM\_RestoreBlockDefaults/ NvM\_Restore

performed on the block

performed on the block

PRAMBlockDefaults was performed on the block

*Description* Identifies the type of request performed on a block when signaled via the callback

requested on the block

158 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Description* Identifies the type of request performed on a block when signaled via the callback

*from*

*Range*

*Variation* --

*Available* 

⌋()

NVM\_INIT\_RESTORE\_

NVM\_INIT\_READ\_ALL\_

NVM\_INIT\_FIRST\_INIT\_

**8.2.2.4 ImplementationDataType NvM\_BlockRequestType**

function

*Name* NvM\_BlockRequestType

NVM\_RESTORE\_

NVM\_ERASE\_NV\_

NVM\_READ\_ALL\_

function

*Available* Rte\_NvM\_Type.h

NVM\_INVALIDATE\_NV\_

*via* Rte\_NvM\_Type.h

**[SWS\_NvM\_91002]**⌈

*Kind* Type

*from* uint8

*Derived* 

*Range*

*Variation* --

159 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

Note: Calling the single block callback with NVM\_READ\_ALL\_BLOCK can be used to trigger an RTE Event that initializes a SW-C (see note below SWS\_NvM\_00281) as opposed to calling the single block callback with NVM\_READ\_BLOCK which is used to notify an already initialized SW-C of the result of a pending read block job.

Port *Interface* NvMAdmin

nvBlockDescriptor : ECV.subEltList("NvM/NvMBlock

BlockId = nvBlockDescriptor.subElt("NvMNvramBlock

Block = nvBlockDescriptor.shortname();

nvBlockDescriptor : ECV.subEltList("NvM/NvMBlockDescriptor");

*Type* NvM\_BlockIdType

**FOR**

**LET**

Descriptor");

Identifier").value();

Block = nvBlockDescriptor.shortname();

UsePort = nvBlockDescriptor.subElt("NvMBlockUse

*Value*

**FOR**

**LET**

**WHERE** UsePort;

Port").value() == true;

Therefore separate literals/values are specified.

*via*

⌋()

<span id="page-158-0"></span>**8.2.3 Ports**

**[SWS\_NvM\_00843]**⌈

**8.2.3.1 NvM\_PAdmin\_{Block}**

*Kind* Provided

*Description* --

*Port Defined Argument* 

**8.2.3.2 NvM\_PM\_{Block}**

**[SWS\_NvM\_00844]**⌈ *Name* PM\_{Block}

*Value(s)*

*Variation*

⌋()

*Name* PAdmin\_{Block}

160 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

nvBlockDescriptor : ECV.subEltList("NvM/NvMBlockDescriptor");

UsePort = nvBlockDescriptor.subElt("NvMBlockUsePort").value() == true; SingleBlockCallbackDef = nvBlockDescriptor.subElt("NvMSingleBlockCallback").is

SingleBlockCallbackFncDef = nvBlockDescriptor.subElt("NvMSingleBlockCallback/

*Kind* RequiredPort *Interface* NvMMirror

Block = nvBlockDescriptor.shortname();

*Kind* RequiredPort *Interface* NvMNotifyInitBlock

Block = nvBlockDescriptor.shortname();

*Kind* RequiredPort *Interface* NvMNotifyJobFinished

Block = nvBlockDescriptor.shortname();

NvMSingleBlockCallbackFnc").isDefined();

nvBlockDescriptor : ECV.subEltList("NvM/NvMBlockDescriptor");

UsePort = nvBlockDescriptor.subElt("NvMBlockUsePort").value() == true; InitBlockCallbackDef = nvBlockDescriptor.subElt("NvMInitBlockCallback").is

InitBlockCallbackFncDef = nvBlockDescriptor.subElt("NvMInitBlockCallback/NvMInit

UsePort AND InitBlockCallbackDef AND NOT InitBlockCallbackFncDef;

Mechanism").value() == true;

UsePort AND UsePortSyncMech;

nvBlockDescriptor : ECV.subEltList("NvM/NvMBlockDescriptor");

UsePortSyncMech = nvBlockDescriptor.subElt("NvMBlockUseSync

UsePort = nvBlockDescriptor.subElt("NvMBlockUsePort").value() == true;

*Description* --

**FOR**

**LET**

**WHERE**

**8.2.3.3 NvM\_PNIB\_{Block}**

**FOR**

**LET**

Defined();

**WHERE**

**8.2.3.4 NvM\_PNJF\_{Block}**

**FOR**

**LET**

Defined();

**WHERE**

**[SWS\_NvM\_00846]**⌈

*Description* --

*Variation*

*Name* PNJF\_{Block}

BlockCallbackFnc").isDefined();

**[SWS\_NvM\_00845]**⌈

*Description* --

*Variation*

⌋()

*Name* PNIB\_{Block}

*Variation*

⌋()

UsePort AND SingleBlockCallbackDef AND NOT SingleBlockCallbackFncDef;

Port *Interface* NvMService

nvBlockDescriptor : ECV.subEltList("NvM/NvMBlock

BlockId = nvBlockDescriptor.subElt("NvMNvramBlock

Block = nvBlockDescriptor.shortname();

nvBlockDescriptor : ECV.subEltList("NvM/NvMBlockDescriptor");

*Type* NvM\_BlockIdType

**FOR**

**LET**

Descriptor");

Identifier").value();

Block = nvBlockDescriptor.shortname();

UsePort = nvBlockDescriptor.subElt("NvMBlockUse

*Value*

**FOR**

**LET**

**WHERE** UsePort;

Port").value() == true;

⌋()

**8.2.3.5 NvM\_PS\_{Block}**

*Name* PS\_{Block}

*Kind* Provided

*Description* --

*Port Defined Argument* 

*Value(s)*

*Variation*

⌋()

**[SWS\_NvM\_00847]**⌈

161 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

«module» NvM

162 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**Figure 11: UML sequence diagram NvM\_Init**

NvM\_SetDataIndex

<span id="page-161-5"></span>**Figure 12: UML sequence diagram NvM\_SetDataIndex**

<span id="page-161-0"></span>**9 Sequence Diagrams**

<span id="page-161-1"></span>**9.1 Synchronous calls**

<span id="page-161-3"></span>**9.1.2 NvM\_SetDataIndex**

NvM User

NvM\_SetDataIndex(Std\_ReturnType,

()

NvM\_BlockIdType, uint8)

<span id="page-161-4"></span><span id="page-161-2"></span>**9.1.1 NvM\_Init**

«module» NvM

> «module» NvM

> > «module» NvM

163 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

<span id="page-162-0"></span>**9.1.3 NvM\_GetDataIndex**

<span id="page-162-3"></span><span id="page-162-1"></span>**9.1.4 NvM\_SetBlockProtection**

<span id="page-162-4"></span><span id="page-162-2"></span>**9.1.5 NvM\_GetErrorStatus**

NvM User

NvM User

NvM User

NvM\_GetDataIndex(Std\_ReturnType,

()

NvM\_GetDataIndex

**Figure 13: UML sequence diagram NvM\_GetDataIndex**

NvM\_SetBlockProtection

**Figure 14: UML sequence diagram NvM\_SetBlockProtection**

NvM\_GetErrorStatus()

<span id="page-162-5"></span>**Figure 15: UML sequence diagram NvM\_GetErrorStatus**

()

NvM\_GetErrorStatus(Std\_ReturnType,

NvM\_BlockIdType, NvM\_RequestResultType\*\*)

NvM\_SetBlockProtection(Std\_ReturnType,

NvM\_BlockIdType, boolean)

NvM\_BlockIdType, uint8\*\*)

«module» NvM

164 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

<span id="page-163-0"></span>**9.1.6 NvM\_GetVersionInfo**

NvM User

NvM\_GetVersionInfo (Std\_VersionInfoType\*\*)

()

NvM\_GetVersionInfo

<span id="page-163-1"></span>**Figure 16: UML sequence diagram NvM\_GetVersionInfo**

«module» NvM

> Comment: Check and store request. Set job result to NVM\_REQ\_PENDING

Comment:

Comment:

asynchronously.

on NVRAM hardware).

NVM\_REQ\_PENDING

Job processing (writing NVRAM) is done

Data unit by data unit is written to NVRAM (e.g. 1 byte every 10 ms, both depending

During writing of data job result is still

Writing of Block completed successfully. Job result will be NVM\_REQ\_OK

165 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

NvM\_GetErrorStatus

<span id="page-164-2"></span>**Figure 17: UML sequence diagram for asynchronous call with polling**

NvM\_GetErrorStatus

NvM\_WriteBlock

()

()

NvM\_GetErrorStatus(Std\_ReturnType, NvM\_BlockIdType, NvM\_RequestResultType\*\*)

The following sequence diagrams concentrate on the interaction between the NvM module and SW-C's or the BSW Mode Manager. For interaction regarding the

The following diagram shows the function NvM\_WriteBlock as an example of a request that is performed asynchronously. The sequence for all other asynchronous functions is the same, only the processed number of blocks and the block types may vary. The result of the asynchronous function is obtained by polling requests to the

> NvM\_GetErrorStatus(Std\_ReturnType, NvM\_BlockIdType, NvM\_RequestResultType\*\*)

()

NvM\_MainFunction()

()

NvM\_MainFunction

NvM\_WriteBlock(Std\_ReturnType, NvM\_BlockIdType, const void\*)

<span id="page-164-0"></span>**9.2 Asynchronous calls**

error/status information.

BSW Task (OS task or cyclic call)

loop Job processing

[repeat until writing of block is completed]

<span id="page-164-1"></span>Memory Interface please ref. to [\[5\]](#page-12-4) or [\[6\].](#page-12-5)

**9.2.1 Asynchronous call with polling**

NvM User

166 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

<span id="page-165-0"></span>**9.2.2 Asynchronous call with callback**

NvM User

NvM\_SingleBlockCallbackFunction(Std\_ReturnType, NvM\_BlockRequestType, NvM\_RequestResultType)

BSW Task (OS task or cyclic call)

loop Job processing

[repeat until writing of block is completed]

The following diagram shows the function NvM\_WriteBlock as an example of a request that is performed asynchronously. The sequence for all other asynchronous functions is the same, only the processed number of blocks and the block types may vary. The result of the asynchronous function is obtained after an asynchronous

NvM\_WriteBlock

NvM\_GetErrorStatus

<span id="page-165-1"></span>**Figure 18: UML sequence diagram for asynchronous call with callback**

<SingleBlockJobEndNotification>

()

NvM\_GetErrorStatus(Std\_ReturnType, NvM\_BlockIdType, NvM\_RequestResultType\*\*)

NvM\_MainFunction

()

()

()

NvM\_MainFunction()

NvM\_MainFunction()

NvM\_MainFunction

()

NvM\_WriteBlock(Std\_ReturnType, NvM\_BlockIdType, const void\*)

«module» NvM

Comment:

Comment: Check and store request.

descriptor.

hardware).

Comment:

Comment:

Writing of Block completed. Call Job End Notification

Writing of Block completed successfully. Job result will be NVM\_REQ\_OK

asynchronously.

NVM\_REQ\_PENDING

Job processing (writing NVRAM) is done

Set job result to NVM\_REQ\_PENDING.

During writing of data job result is still

Data unit by data unit is written to NVRAM (e.g. 1 byte every 10 ms, both depending on NVRAM

Callback address is stored in the NVRAM block

notification (callback) by requesting the error/status information.

«module» NvM

Comment:

Comment:

configured

Call Job End Notification if

A currently pending NVRAM block will be processed until its end non-destructively. Processing a next NVRAM block resulting from NvM\_WriteAll will not be started.

167 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

<span id="page-166-0"></span>**9.2.3 Cancellation of a Multi Block Request**

actual NVRAM block and stops further writes.

BSW Task (OS task or cyclic call)

«module» EcuM

()

()

The following diagram shows the effect of a cancel operation applied to a running NvM\_WriteAll multi block request. The running NvM\_WriteAll function completes the

> EcuM\_CB\_NfyNvMJobEnd(uint8, NvM\_RequestResultType)

()

()

<span id="page-166-1"></span>**Figure 19: UML sequence diagram for cancellation of asynchronous call**

NvM\_MainFunction

NvM\_MainFunction()

NvM\_MainFunction()

NvM\_MainFunction

NvM\_CancelWriteAll()

NvM\_CancelWriteAll

NvM\_WriteAll()

NvM\_WriteAll()

EcuM\_CB\_NfyNvMJobEnd

168 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

The following diagrams show the interractions between NvM and BswM in terms of

BswM\_NvM\_CurrentBlockMode(Block, NVM\_REQ\_PENDING)

BswM\_NvM\_CurrentBlockMode(Block, JobResult)

**Figure 20: NvM interraction with BswM in case of a single block operation**

«module» NvM

> Multi block operation finishes in this call

SingleBlockCallback(JobResult)

Single block request()

<span id="page-167-0"></span>**9.2.4 BswM Interraction**

BSW Task (OS task or cyclic call)

loop While block is still being processed

single block operation and multiblock operation.

«module» BswM

NvM\_MainFunction()

NvM\_MainFunction()

AUTOSAR CP R20-11

NvM User

169 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**Figure 21: NvM interraction with BswM for a multiblock operation**

170 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

**Figure 22: NvM interraction with BswM in case of a WriteAll cancellation**

NvM\_CancelJobs(BlockId)

return(E\_NOT\_OK)

NvM\_CancelJobs(BlockId)

Single block request()

«module» NvM

171 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

BSW Task (OS task or cyclic call)

«module» BswM

alt

[Single block request just queued]

BswM\_NvM\_CurrentBlockMode(Block, NVM\_REQ\_PENDING)

BswM\_NvM\_CurrentBlockMode(Block, NVM\_REQ\_CANCELED)

**Figure 23: NvM interraction with BswM in case of a single block cancellation**

[Single block request processing is ongoing]

AUTOSAR CP R20-11

NvM User

172 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

<span id="page-171-0"></span>**10 Configuration specification**

**10.1How to read this chapter**

NvM: EcucModuleDef

AUTOSARParameterDefinition: EcucDefinitionCollection

upperMultiplicity = 1 lowerMultiplicity = 0

+module

specification.

<span id="page-171-2"></span>*SWS\_BSWGeneral.*

NvM.

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter

Chapter [10.2](#page-171-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

+container

+container

+container

NvMCommon: EcucParamConfContainerDef

NvMBlockDescriptor: EcucParamConfContainerDef upperMultiplicity = 65536 lowerMultiplicity = 1

NvMBlockCiphering: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 65535

containers. In order to support the specification Chapter [10.1](#page-171-1) describes

<span id="page-171-1"></span>Chapter [10.2.9](#page-195-2) specifies published information of the module NvM.

**10.2Containers and configuration parameters**

meanings of the parameters describe chapter [7.2](#page-38-0) and chapter [8.](#page-77-0)

173 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* Preprocessor switch to enable some API calls which are related to NVM API

*Range* NVM\_API\_CONFIG\_CLASS\_1 All API calls belonging to configuration

NVM\_API\_CONFIG\_CLASS\_2 All API calls belonging to configuration

NVM\_API\_CONFIG\_CLASS\_3 All API calls belonging to configuration

<span id="page-172-0"></span>**10.2.1 NvM**

*Included Containers* 

*Module Name NvM*

*Post-Build Variant Support* false

NvMBlockCiphering 0..65535

NvMBlockDescriptor 1..65536

NvmDemEventParameterRef

<span id="page-172-1"></span>**10.2.2 NvMCommon**

*Parent Container* NvM

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope /* scope: local

*Configuration* 

*Value* 

*Class* 

*SWS Item* **ECUC\_NvM\_00028 :** 

*Container Name* NvMCommon

*SWS Item* **ECUC\_NvM\_00491 :**  *Name* NvMApiConfigClass *Parent Container* NvMCommon

*Type* EcucEnumerationParamDef

s

*SWS Item* **ECUC\_NvM\_00539 :** 

*Module Description* Configuration of the NvM (NvRam Manager) module.

**Tags:**

NvMCommon 1 Container for common configuration options.

0..1

*Description* Container for common configuration options.

configuration classes.

atp.Status=draft

descriptor table.

references.

Container for a chiphering of the Block.

Container for a management structure to configure the composition of a given NVRAM Block Management Type. Its multiplicity describes the number of configured NVRAM blocks, one block is required to be configured. The NVRAM block descriptors are condensed in the NVRAM block

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-specific error

class 1 are available.

class 2 are available.

class 3 are available.

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

174 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Description* This value specifies the number of CSM encryption/decryption job retry

*Dependency* 

*SWS Item* **ECUC\_NvM\_00550 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00492 :**  *Name* NvMCompiledConfigId

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_NvM\_00493 :**  *Name* NvMCrcNumOfBytes

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_NvM\_00572 :**  *Name* NvMCsmRetryCounter

attempts.

memory.

*Value Configuration Class Pre-compile time* X All Variants

of job processing.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Parent Container* NvMCommon

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Default value* true *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* NvMCommon

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Parent Container* NvMCommon

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*Parent Container* NvMCommon

*Name* NvMBswMMultiBlockJobStatusInformation

*Description* This parameter specifies whether BswM is informed about the current

True: call BswM\_NvM\_CurrentJobMode if ReadAll and WriteAll are

shall be published as e.g. a SW-C shall have the possibility to write it to NV

the maximum number of bytes which shall be processed within one cycle

*Link time* X VARIANT-LINK-TIME

status of the multiblock job.

started, finished, canceled False: do not inform BswM at all

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Configuration ID regarding the NV memory layout. This configuration ID

*Description* If CRC is configured for at least one NVRAM block, this parameter defines

*Link time* X VARIANT-LINK-TIME

CSM jobs for block reading and writing may fail (e.g. module busy, queue

To not directly abort the read/write with an error status, the NvM will retry

the CSM job for the configured NvMCsmRetryCounter times.

Configuring 0 means: no retry behavior; job will be aborted directly.

a certain dataset of a NVRAM block within the interface to the memory

0..8: Number of bits which are used for dataset or redundant block

0: No dataset or redundant NVRAM blocks are configured at all, no

1: In case of redundant NVRAM blocks are configured, but no dataset

*Link time* X VARIANT-LINK-TIME

true: detection and notification is enabled.

false: detection and notification is disabled.

dependency: MemHwA, NVM\_NVRAM\_BLOCK\_IDENTIFIER,

full, ...).

**Tags:**

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_NvM\_00494 :**  *Name* NvMDatasetSelectionBits

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_NvM\_00495 :**  *Name* NvMDevErrorDetect *Parent Container* NvMCommon

*Type* EcucBooleanParamDef

*Multiplicity* 0..1

*Range* 0 .. 255 *Default value* 0

*Scope / Dependency* scope: local

*Parent Container* NvMCommon

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Range* 0 .. 8 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

hardware abstraction.

selection bits required.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

NVM\_BLOCK\_MANAGEMENT\_TYPE

*Description* Switches the development error detection and notification on or off.

addressing.

NVRAM blocks.

*Link time* -- *Post-build time* --

*Description* Defines the number of least significant bits which shall be used to address

175 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Link time* --

*Value Configuration Class Pre-compile time* X All Variants

176 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Post-build time* --

true: Fast mode enabled. false: Fast mode disabled.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Preprocessor switch to enable job prioritization handling

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

true: Job prioritization handling enabled. false: Job prioritization handling disabled.

*Description* Preprocessor switch to enable the dynamic configuration management handling by the NvM\_ReadAll request.

*Description* Preprocessor switch to enable switching memory drivers to fast mode

during performing NvM\_ReadAll and NvM\_WriteAll

*Link time* X VARIANT-LINK-TIME

true: Dynamic configuration management handling enabled. false: Dynamic configuration management handling disabled.

Configuration is disabled, Block 1 cannot be used by NvM.

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

This parameter affects all NvM processing related to Block with ID 1 and all processing related to Resistant to Changed Software. If the Dynamic

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* NvMCommon

*SWS Item* **ECUC\_NvM\_00496 :**  *Name* NvMDrvModeSwitch *Parent Container* NvMCommon

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00497 :**  *Name* NvMDynamicConfiguration

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00498 :**  *Name* NvMJobPrioritization *Parent Container* NvMCommon

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00555 :**  *Name* NvMMainFunctionPeriod

177 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Description* Defines the number of retries to let the application copy data to or from the

*Parent Container* NvMCommon

*Range* ]0 .. INF[

*Scope / Dependency* scope: ECU

*Parent Container* NvMCommon

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_NvM\_00501 :**  *Name* NvMPollingMode *Parent Container* NvMCommon

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00518 :**  *Name* NvMRepeatMirrorOperations

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* NvMCommon

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Post-Build Variant* 

*Class* 

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_NvM\_00500 :**  *Name* NvMMultiBlockCallback

*Type* EcucFunctionNameDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Description* The period between successive calls to the main function in seconds.

<span id="page-176-0"></span>*Link time* -- *Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

useable by lower layers

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Preprocessor switch to enable/disable the polling mode in the NVRAM

*Description* Entry address of the common callback routine which shall be invoked on

termination of each asynchronous multi block request

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

Manager and at the same time disable/enable the callback functions

true: Polling mode enabled, callback function usage disabled. false: Polling mode disabled, callback function usage enabled.

*Link time* X VARIANT-LINK-TIME

NvM module's mirror before postponing the current job.

*Value Configuration Class Pre-compile time* X All Variants

178 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Multiplicity* 1

*Range* 0 .. 7 *Default value* 0 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* NvMCommon

*Scope / Dependency* scope: local

*Parent Container* NvMCommon

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*Parent Container* NvMCommon

*Range* 1 .. 65535

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_NvM\_00504 :**  *Name* NvMSizeStandardJobQueue

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_NvM\_00502 :**  *Name* NvMSetRamBlockStatusApi

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00503 :** 

*Type* EcucIntegerParamDef

*Name* NvMSizeImmediateJobQueue

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Preprocessor switch to enable the API NvM\_SetRamBlockStatus.

*Link time* -- *Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines the number of queue entries for the standard job queue.

dependency: NVM\_JOB\_PRIORITIZATION

*Value Configuration Class Pre-compile time* X All Variants

out of scope.

true: API NvM\_SetRamBlockStatus enabled. false: API NvM\_SetRamBlockStatus disabled.

*Description* Defines the number of queue entries for the immediate priority job queue.

If NVM\_JOB\_PRIORITIZATION is switched OFF this parameter shall be

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

179 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

NvMMasterEcucPartitionRef shall be within the subset of the ECUC partitions

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

true: Version info API enabled. false: Version info API disabled.

*Link time* -- *Post-build time* --

*Description* Maps the NvM to one or multiple ECUC partitions to make its C-APIs available in the according partition.

*Description* Maps the NvM master to zero or one ECUC partition to assign the master

the ECUC partitions where the NvM is mapped to.

functionality to a certain core. The ECUC partition referenced is a subset of

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

version information].

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

**[SWS\_NvM\_CONSTR00974]**⌈ The ECUC partition referenced by

*Description* Pre-processor switch to enable / disable the API to read out the modules

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* NvMCommon

*Scope / Dependency* scope: ECU

*Parent Container* NvMCommon

*Scope / Dependency* scope: ECU

referenced by NvMEcucPartitionRef.⌋()

*Multiplicity* 0..1

*No Included Containers* 

*SWS Item* **ECUC\_NvM\_00566 :**  *Name* NvMMasterEcucPartitionRef

*Multiplicity* 1..\*

*SWS Item* **ECUC\_NvM\_00505 :**  *Name* NvMVersionInfoApi *Parent Container* NvMCommon

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00565 :**  *Name* NvMEcucPartitionRef

*Type* Reference to [ EcucPartition ]

*Type* Reference to [ EcucPartition ]

*Link time* X VARIANT-LINK-TIME

180 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Description* Defines the header file where the owner of the NVRAM block has the

**[SWS\_NvM\_CONSTR00975]**⌈ If NvMEcucPartitionRef references one or more ECUC partitions, NvMMasterEcucPartitionRef shall have a multiplicity of one and

block descriptor table.

will be used if NVM\_BLOCK\_USE\_CRC==true

*Range* NVM\_CRC16 (Default) CRC16 will be used if

*Post-build time* --

*Post-build time* --

*Description* Defines CRC data width for the NVRAM block. Default: NVM\_CRC16, i.e. CRC16

NVM\_CRC32 CRC32 is selected for this NVRAM block if

NVM\_CRC8 CRC8 is selected for this NVRAM block if

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

dependency: NVM\_BLOCK\_USE\_CRC, NVM\_CALC\_RAM\_BLOCK\_CRC

declarations of the permanent RAM data block, ROM data block (if configured) and the callback function prototype for each configured

configured then this configuration parameter shall be ignored.

callback. If no permanent RAM block, ROM block or callback functions are

<span id="page-179-1"></span>Container for a management structure to configure the composition of a given NVRAM Block Management Type. Its multiplicity describes the number of configured NVRAM blocks, one block is required to be

configured. The NVRAM block descriptors are condensed in the NVRAM

NVM\_BLOCK\_USE\_CRC==true.

NVM\_BLOCK\_USE\_CRC==true.

NVM\_BLOCK\_USE\_CRC==true.

reference one of these ECUC partitions as well.⌋()

<span id="page-179-0"></span>**10.2.3 NvMBlockDescriptor**

*SWS Item* **ECUC\_NvM\_00476 :**  *Name* NvMBlockCrcType *Parent Container* NvMBlockDescriptor

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_NvM\_00554 :**  *Name* NvMBlockHeaderInclude *Parent Container* NvMBlockDescriptor

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* --

*Parent Container* NvM

*Configuration Parameters* 

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

*Description* 

*SWS Item* **ECUC\_NvM\_00061 :**  *Container Name* NvMBlockDescriptor

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

NVM\_BLOCK\_NATIVE NVRAM block is configured to be of

NVM\_BLOCK\_REDUNDANT NVRAM block is configured to be of

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

dataset type.

native type.

redundant type.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines the job priority for a NVRAM block (0 = Immediate priority).

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines the block management type for the NVRAM block.[SWS\_NvM\_00137]

*Range* NVM\_BLOCK\_DATASET NVRAM block is configured to be of

*Post-build time* --

181 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Description* Defines whether the RAM Block shall be auto validated during shutdown

true: if auto validation mechanism is used,

*regularExpression* --

*Multiplicity Configuration* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_NvM\_00062 :**  *Name* NvMBlockManagementType

*Parent Container* NvMBlockDescriptor

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_NvM\_00557 :**  *Name* NvMBlockUseAutoValidation

*Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* false

phase.

false: otherwise

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_NvM\_00477 :**  *Name* NvMBlockJobPriority *Parent Container* NvMBlockDescriptor

*Type* EcucIntegerParamDef

*Post-Build Variant* 

*Class* 

182 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

dependency: False if NvMBlockUseCrc = False

*Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_NvM\_00563 :**  *Name* NvMBlockUseCompression *Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00036 :**  *Name* NvMBlockUseCrc *Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00556 :** 

*Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*Name* NvMBlockUseCRCCompMechanism

read or write job.

false: otherwise

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines whether the data is compressed before written.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

reserved in RAM and NV memory.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines whether the CRC of the RAM Block shall be compared during a

true: if compare mechanism is used,

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines CRC usage for the NVRAM block, i.e. memory space for CRC is

true: CRC will be used for this NVRAM block. false: CRC will not be used for this NVRAM block.

false: no compression

atp.Status=draft

**Tags:**

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

write job with the CRC which was calculated during the last successful

true: data compression activated (takes more time to read and write)

the port with interface 'NvMMirror' for synchronization mechanism

 the port with interface 'NvMNotifyInitBlock' for initialization block callback is generated if NvMInitBlockCallback parameter is

 the port with interface 'NvMNotifyJobFinished' for single block callback is generated if NvMSingleBlockCallback parameter is

the port with interface 'NvMAdmin' for SetBlockProtection

callbacks are generated if the parameter

configured (independent of the content);

configured (independent of the content);

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

Note: If NvMSetRamBlockStatusApi is disabled this configuration

true: calling of NvMSetRamBlockStatus for this RAM block shall set the

and callback routines for transferring data to and from NvM module's RAM mirror is used for NV block. true if synchronization mechanism is used,

false: calling of NvMSetRamBlockStatus for this RAM block shall be

*Link time* X VARIANT-LINK-TIME

operation is generated.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

parameter shall be ignored.

status of the RAM block.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines if NvMSetRamBlockStatusApi shall be used for this block or not.

NvMBlockUseSyncMechanism is configured TRUE;

183 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Description* Defines whether an explicit synchronization mechanism with a RAM mirror

*SWS Item* **ECUC\_NvM\_00559 :**  *Name* NvMBlockUsePort *Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_NvM\_00552 :** 

*Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00519 :** 

*Parent Container* NvMBlockDescriptor

*Name* NvMBlockUseSyncMechanism

*Name* NvMBlockUseSetRamBlockStatus

ignored.

*Class* 

*Description* If this parameter is true it defines whether:

184 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

false otherwise.

*Description* Defines an initial write protection of the NV block

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

status of the specified block.

False: Don't inform BswM at all

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines CRC (re)calculation for the permanent RAM block or NVRAM

*Description* This parameter specifies whether BswM is informed about the current

true: Initial block write protection is enabled. false: Initial block write protection is disabled.

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

True: Call BswM\_NvM\_CurrentBlockMode on changes

*Link time* X VARIANT-LINK-TIME

blocks which are configured to use explicit synchronization mechanism.

true: CRC will be (re)calculated for this permanent RAM block. false: CRC will not be (re)calculated for this permanent RAM block.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Default value* --

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00033 :**  *Name* NvMBlockWriteProt *Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00551 :** 

*Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00119 :**  *Name* NvMCalcRamBlockCrc *Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*Name* NvMBswMBlockStatusInformation

185 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Configuration parameter to perform the link between the

bits. (ref. to chapter 7.1.2.1).

>> NvMDatasetSelectionBits

Calculation Formula:

value =

*Description* Defines the maximum number of write retries for a NVRAM block with

*Description* Defines the maximum number of read retries.

dependency: NVM\_BLOCK\_USE\_CRC

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 1 .. 65534

*Range* 0 .. 7 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 0 .. 7 *Default value* 0 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_NvM\_00533 :**  *Name* NvMMaxNumOfReadRetries

*Parent Container* NvMBlockDescriptor

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_NvM\_00499 :**  *Name* NvMMaxNumOfWriteRetries

*Parent Container* NvMBlockDescriptor

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_NvM\_00478 :**  *Name* NvMNvBlockBaseNumber *Parent Container* NvMBlockDescriptor

*Type* EcucIntegerParamDef

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

NVM\_NVRAM\_BLOCK\_IDENTIFIER used by the SW-Cs and the FEE\_BLOCK\_NUMBER expected by the memory abstraction modules.

EA\_BLOCK\_NUMBER shifted to the right by NvMDatasetSelectionBits

TargetBlockReference.[Ea/Fee]BlockConfiguration.[Ea/Fee]BlockNumber

The parameter value equals the FEE\_BLOCK\_NUMBER or

[ECUC\_NvM\_00061]. Regardless of configuration a consistency check (and maybe write retries) are always forced for each block which is processed by the request NvM\_WriteAll and NvM\_WriteBlock.

186 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

stored in the value attribute afterwards.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

SWS\_NvM\_00444.

NVM\_BLOCK\_NATIVE

NVM\_BLOCK\_REDUNDANT

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines the number of multiple NV blocks in a contiguous area according to the given block management type.

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 1 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_NvM\_00479 :**  *Name* NvMNvBlockLength *Parent Container* NvMBlockDescriptor

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_NvM\_00480 :**  *Name* NvMNvBlockNum *Parent Container* NvMBlockDescriptor

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_NvM\_00481 :**  *Name* NvMNvramBlockIdentifier *Parent Container* NvMBlockDescriptor

*Description* Defines the NV block data length in bytes. Note:

*Link time* X VARIANT-LINK-TIME

dependency: FEE\_BLOCK\_NUMBER, EA\_BLOCK\_NUMBER

The implementer can add the attribute 'withAuto' to the parameter definition which indicates that the length can be calculated by the

*Link time* X VARIANT-LINK-TIME

1-255 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_DATASET. The actual range is limited according to

1 For NVRAM blocks to be configured of block management type

2 For NVRAM blocks to be configured of block management type

*Link time* X VARIANT-LINK-TIME

dependency: NVM\_BLOCK\_MANAGEMENT\_TYPE

generator automatically (e.g. by using a parser that searches and analyzes the data structure corresponding to the block). When 'withAuto' is set to 'true' for this parameter definition the 'isAutoValue' can be set to 'true'. If 'isAutoValue' is set to 'true' the actual value will not be considered during ECU Configuration but will be (re-)calculated by the code generator and

187 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Post-build time* --

*Description* Identification of a NVRAM block via a unique block identifier.

Reserved NVRAM block IDs:

size point of view)

*Value Configuration Class Pre-compile time* X All Variants

Calculation Formula:

*Description* Defines the start address of the RAM block data.

value =

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 .. 1 *Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*Range* 2 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_NvM\_00035 :**  *Name* NvMNvramDeviceId *Parent Container* NvMBlockDescriptor

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_NvM\_00482 :**  *Name* NvMRamBlockDataAddress

*Parent Container* NvMBlockDescriptor

*Type* EcucStringParamDef

Implementation Type: NvM\_BlockIdType.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

dependency: NVM\_DATASET\_SELECTION\_BITS

*Link time* X VARIANT-LINK-TIME

dependency: EA\_DEVICE\_INDEX, FEE\_DEVICE\_INDEX

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* -- *Post-build time* --

*Description* Defines the NVRAM device ID where the NVRAM block is located.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

selected block management type.

min = 2 max = 2^(16- NVM\_DATASET\_SELECTION\_BITS)-1

0 -> to derive multi block request results via NvM\_GetErrorStatus

1 -> redundant NVRAM block which holds the configuration ID (generation tool should check that this block is correctly configured from type,CRC and

TargetBlockReference.[Ea/Fee]BlockConfiguration.[Ea/Fee]DeviceIndex

If this is not configured, no permanent RAM data block is available for the

188 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Entry address of a block specific callback routine which shall be called in

Implementation type: Std\_ReturnType

E\_OK: copy was successful

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

and corrupted data.

*Description* Defines the start address of the ROM block data.

*Description* Defines whether a NVRAM block shall be treated resistant to configuration

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_NvM\_00483 :**  *Name* NvMResistantToChangedSw

*Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00484 :**  *Name* NvMRomBlockDataAddress

*Parent Container* NvMBlockDescriptor

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_NvM\_00521 :** 

*Parent Container* NvMBlockDescriptor

*Type* EcucFunctionNameDef

*Name* NvMReadRamBlockFromNvCallback

block.

*Link time* X VARIANT-LINK-TIME

order to let the application copy data from the NvM module's mirror to RAM

E\_NOT\_OK: copy was not successful, callback routine to be called again

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

initialization data. In this case the application has to use

*Link time* X VARIANT-LINK-TIME

If not configured, no ROM block is available for the selected block

true: NVRAM block is resistant to changed software. false: NVRAM block is not resistant to changed software.

changes or not. If there is no default data available at configuration time then the application shall be responsible for providing the default

NvM\_GetErrorStatus()to be able to distinguish between first initialization

189 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Description* Defines whether a block will be processed or not by NvM\_FirstInitAll. A

TRUE: block will be processed by NvM\_FirstInitAll

FALSE: block will not be processed by NvM\_FirstInitAll

RAM and/or explicit synchronization.

management type.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

0-254 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_DATASET. The actual range is limited according to

0-1 For NVRAM blocks to be configured of block management type

0-1 For NVRAM blocks to be configured of block management type

block can be configured to be processed even if it doesn't have permanent

*Link time* X VARIANT-LINK-TIME

dependency: NVM\_BLOCK\_MANAGEMENT\_TYPE,

*Description* Defines the number of multiple ROM blocks in a contiguous area according

to the given block management type.

SWS\_NvM\_00444.

NVM\_BLOCK\_NATIVE

NVM\_BLOCK\_REDUNDANT

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

NVM\_NV\_BLOCK\_NUM

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_NvM\_00485 :**  *Name* NvMRomBlockNum *Parent Container* NvMBlockDescriptor

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_NvM\_00558 :** 

*Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*Name* NvMSelectBlockForFirstInitAll

*Multiplicity Configuration* 

*Multiplicity* 1

*Range* 0 .. 254 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* false *Post-Build Variant* false

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Post-Build Variant* 

*Class* 

*Type* EcucStringParamDef

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

or not. This configuration parameter has only influence on those NVRAM blocks which are configured to have a permanent RAM block or which are

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines whether a NVRAM block shall be processed during NvM\_ReadAll

configured to use explicit synchronization mechanism. true: NVRAM block shall be processed by NvM\_ReadAll false: NVRAM block shall not be processed by NvM\_ReadAll

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

or not. This configuration parameter has only influence on those NVRAM blocks which are configured to have a permanent RAM block or which are

dependency: NVM\_RAM\_BLOCK\_DATA\_ADDRESS

configured to use explicit synchronization mechanism. true: NVRAM block shall be processed by NvM\_WriteAll false: NVRAM block shall not be processed by NvM\_WriteAll

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

dependency: NVM\_RAM\_BLOCK\_DATA\_ADDRESS

*Description* Defines whether a NVRAM block shall be processed during NvM\_WriteAll

190 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Multiplicity* 

*Class* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Default value* --

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_NvM\_00549 :**  *Name* NvMSelectBlockForWriteAll

*Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*Default value* --

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_NvM\_00117 :**  *Name* NvMSelectBlockForReadAll

*Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*Multiplicity Configuration* 

191 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Post-build time* --

*SWS Item* **ECUC\_NvM\_00532 :**  *Name* NvMStaticBlockIDCheck *Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00072 :**  *Name* NvMWriteBlockOnce *Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00520 :** 

*Parent Container* NvMBlockDescriptor

*Type* EcucFunctionNameDef

*Name* NvMWriteRamBlockToNvCallback

mirror.

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Description* Defines if the Static Block ID check is enabled.

during a read for it.

false: Static Block ID check is disabled. true: Static Block ID check is enabled.

*Link time* X VARIANT-LINK-TIME

true: Defines write protection after first write is enabled.

false: Defines write protection after first write is disabled.

*Link time* X VARIANT-LINK-TIME

write protection bit either after the NV block was written the first time or if the block was already written and it is detected as valid and consistent

order to let the application copy data from RAM block to NvM module's

E\_NOT\_OK: copy was not successful, callback routine to be called again

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Entry address of a block specific callback routine which shall be called in

Implementation type: Std\_ReturnType

E\_OK: copy was successful

*Description* Defines write protection after first write. The NVRAM manager sets the

192 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

false: Write verification is disabled. true: Write Verification is enabled.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines the number of bytes to compare in each step when comparing the content of a RAM Block and a block read back.

*Scope / Dependency* scope: local

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_NvM\_00534 :**  *Name* NvMWriteVerification *Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00538 :** 

*Parent Container* NvMBlockDescriptor

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_NvM\_00567 :**  *Name* NvMBlockCipheringRef *Parent Container* NvMBlockDescriptor

*Description* Reference to ciphering container.

**Tags:**

*Type* Reference to [ NvMBlockCiphering ]

after restoring.

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Name* NvMWriteVerificationDataSize

*Description* Defines if Write Verification is enabled.

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

If empty, the NvM stores and restore the original user data.

If configured, NvM encrypt the data before storage and decrypt the data

dependency: Key will be located in RAM if this configuration item is not

NV block. The ECUC partition referenced is within the subset of the ECUC

The presence of this container indicates, that a block specific

ROM data is available for initialization of the NVRAM block. If the container is not present, no callback routine is called for

In case the container has a NvMInitBlockCallbackFnc, the

In case there is no NvMInitBlockCallbackFnc, the NvM will

on termination of each asynchronous single block request

If the container is not present, no callback routine is called..

In case the container has a NvMSingleBlockCallbackFnc, the

In case there is no NvMSingleBlockCallbackFnc, the NvM will

The presence of this container indicates, that the block specific

initialization of the NVRAM block with default data.

*Description* Maps the NV block to zero or one ECUC partition to limit the access to this

callback routine is called if no

NvM will call this function.

have an port PNIB\_{Block}.

NvM will call this function.

have an port PNJF\_{Block}.

[SWS\_NvM\_00113]

NvMTargetBlockReference 1 This parameter is just a container for the parameters for EA

and FEE

NvMBlockEcucPartitionRef shall be within the subset of the ECUC partitions

**[SWS\_NvM\_CONSTR00973]**⌈ If NvMEcucPartitionRef references two or more ECUC partitions, NvMBlockEcucPartitionRef shall have a multiplicity one and

**[SWS\_NvM\_CONSTR00972]**⌈ The ECUC partition referenced by

callback routine which shall be invoked

partitions where the NvM is mapped to.

*Link time* -- *Post-build time* --

present.

*SWS Item* **ECUC\_NvM\_00564 :**  *Name* NvMBlockEcucPartitionRef *Parent Container* NvMBlockDescriptor

*Type* Reference to [ EcucPartition ]

*Container Name Multiplicity Scope / Dependency* 

*Value Configuration Class Pre-compile time* X All Variants

*Multiplicity* 0..1

*Included Containers* 

*Scope / Dependency* scope: ECU

NvMInitBlockCallback 0..1

NvMSingleBlockCallback 0..1

referenced by NvMEcucPartitionRef.⌋()

reference one of these ECUC partitions as well.⌋()

193 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

The presence of this container indicates, that a block specific callback

If the container is not present, no callback routine is called for initialization

In case the container has a NvMInitBlockCallbackFnc, the NvM will call this

If not configured, no specific callback routine shall be called for initialization

In case there is no NvMInitBlockCallbackFnc, the NvM will have an port

ROM data is available for initialization of the NVRAM block.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

ROM data is available for initialization of the NVRAM block.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

194 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

routine which shall be invoked

*Description* The presence of this container indicates, that the block specific callback

<span id="page-193-0"></span>**10.2.4 NvMInitBlockCallback**

*Description* 

*Class* 

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-193-1"></span>**10.2.5 NvMSingleBlockCallback**

*SWS Item* **ECUC\_NvM\_00562 :**  *Container Name* NvMSingleBlockCallback *Parent Container* NvMBlockDescriptor

*Multiplicity Configuration* 

*No Included Containers* 

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Post-Build Variant* 

*Class*

*SWS Item* **ECUC\_NvM\_00561 :**  *Container Name* NvMInitBlockCallback *Parent Container* NvMBlockDescriptor

*SWS Item* **ECUC\_NvM\_00116 :**  *Name* NvMInitBlockCallbackFnc *Parent Container* NvMInitBlockCallback

*Type* EcucFunctionNameDef

routine is called if no

function.

PNIB\_{Block}.

of the NVRAM block with default data.

<span id="page-193-2"></span>*Post-build time* --

*Description* Entry address of a block specific callback routine which shall be called if no

of the NVRAM block with default data.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

on termination of each asynchronous single block request

If the container is not present, no callback routine is called..

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

on termination of each asynchronous single block request

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

In case the container has a NvMSingleBlockCallbackFnc, the NvM will call

In case there is no NvMSingleBlockCallbackFnc, the NvM will have an port

[SWS\_NvM\_00113]

this function.

PNJF\_{Block}.

[SWS\_NvM\_00113].

<span id="page-194-1"></span>*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Entry address of the block specific callback routine which shall be invoked

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-194-0"></span>**10.2.6 NvMTargetBlockReference**

*SWS Item* **ECUC\_NvM\_00486 :**  *Choice container Name* NvMTargetBlockReference

*Parent Container* NvMBlockDescriptor

*Multiplicity Configuration* 

*No Included Containers* 

*Container Choices* 

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_NvM\_00506 :**  *Name* NvMSingleBlockCallbackFnc *Parent Container* NvMSingleBlockCallback

*Type* EcucFunctionNameDef

*Class* 

195 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Description* This parameter is just a container for the parameters for EA and FEE

*Container Name Multiplicity Scope / Dependency*  NvMEaRef 0..1 EEPROM Abstraction NvMFeeRef 0..1 Flash EEPROM Emulation

196 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Description* Container for the references to DemEventParameter elements which shall

<span id="page-195-0"></span>**10.2.7 NvMEaRef**

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

<span id="page-195-1"></span>**10.2.8 NvMFeeRef**

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Parent Container* NvM

*Post-Build Variant Value* false

*SWS Item* **ECUC\_NvM\_00487 :** 

*SWS Item* **ECUC\_NvM\_00488 :**  *Name* NvMNameOfEaBlock

*Description* reference to EaBlock

*SWS Item* **ECUC\_NvM\_00489 :** 

*SWS Item* **ECUC\_NvM\_00490 :**  *Name* NvMNameOfFeeBlock

*Description* reference to FeeBlock

<span id="page-195-2"></span>**10.2.9 NvmDemEventParameterRefs**

*SWS Item* **ECUC\_NvM\_00541 :** 

*Container Name* NvmDemEventParameterRefs

*Parent Container* NvMTargetBlockReference *Description* Flash EEPROM Emulation

*Container Name* NvMFeeRef

*Parent Container* NvMFeeRef

*Scope / Dependency* scope: local

*Type* Symbolic name reference to [ EaBlockConfiguration ]

*Type* Symbolic name reference to [ FeeBlockConfiguration ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Link time* X VARIANT-LINK-TIME

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Link time* X VARIANT-LINK-TIME

*Parent Container* NvMTargetBlockReference *Description* EEPROM Abstraction

*Container Name* NvMEaRef

*Parent Container* NvMEaRef

*Scope / Dependency* scope: local

be invoked using the API Dem\_SetEventStatus in case the corresponding

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

error occurs. The EventId is taken from the referenced

specific error references.

hardware error has occured.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to the DemEventParameter which shall be issued when the error "API request integrity failed" has occurred.

*Pre-compile time* X All Variants

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ DemEventParameter ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to the DemEventParameter which shall be issued when the

*Pre-compile time* X All Variants

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_NvM\_00546 :** 

*Name* NVM\_E\_LOSS\_OF\_REDUNDANCY *Parent Container* NvmDemEventParameterRefs

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_NvM\_00542 :** 

*Name* NVM\_E\_INTEGRITY\_FAILED *Parent Container* NvmDemEventParameterRefs

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_NvM\_00553 :**  *Name* NVM\_E\_HARDWARE

*Parent Container* NvmDemEventParameterRefs

197 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* Reference to the DemEventParameter which shall be issued when the error "loss of redundancy" has occurred.

198 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Link time* -- *Post-build time* --

*Link time* --

*Description* Reference to the DemEventParameter which shall be issued when the

*Pre-compile time* X All Variants

error "write attempt to NVRAM block with write protection" has occurred.

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to the DemEventParameter which shall be issued when the error "Write Verification failed" has occurred.

*Pre-compile time* X All Variants

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_NvM\_00548 :** 

*Name* NVM\_E\_WRITE\_PROTECTED *Parent Container* NvmDemEventParameterRefs

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_NvM\_00545 :**  *Name* NVM\_E\_VERIFY\_FAILED *Parent Container* NvmDemEventParameterRefs

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_NvM\_00543 :**  *Name* NVM\_E\_REQ\_FAILED

*Parent Container* NvmDemEventParameterRefs

*Link time* -- *Post-build time* --

*Description* Reference to the DemEventParameter which shall be issued when the error "API request failed" has occurred.

*Pre-compile time* X All Variants

199 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Post-build time* --

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

Container for a chiphering of the Block.

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* This value specified the block length in case ciphered data is stored in NV

NvMNvBlockLength to access the NV RAM.

RAM - in that case the plain data length may not match the ciphered data

This value needs be filled out, if the ciphering, encryption and decryption,

of the data is enabled for this block. It will be used instead of the

Hint: This value can be equal or bigger than 'NvMNvBlockLength' depending on the characteristics of the referenced CSM Job inside 'NvMNameOfEncryptionJob' (e.g. CSM job adds padding information).

*Description* Reference to the DemEventParameter which shall be issued when the

error "Static Block ID check failed" has occurred.

*Pre-compile time* X All Variants

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

<span id="page-198-0"></span>**10.2.10 NvMBlockCiphering**

*Parent Container* NvM

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Description* 

*Class* 

*Post-Build Variant* 

*SWS Item* **ECUC\_NvM\_00568 :**  *Container Name* NvMBlockCiphering

*SWS Item* **ECUC\_NvM\_00569 :** 

*Parent Container* NvMBlockCiphering

*Name* NvMNvBlockNVRAMDataLength

length.

**Tags:**

atp.Status=draft

**Tags:**

atp.Status=draft

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_NvM\_00544 :** 

*Name* NVM\_E\_WRONG\_BLOCK\_ID *Parent Container* NvmDemEventParameterRefs

200 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_NvM\_00571 :** 

*Parent Container* NvMBlockCiphering

*Name* NvMCsmDecryptionJobReference

**Tags:**

*Type* Symbolic name reference to [ CsmJob ]

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* This parameter references a CSM decrypt job used to decrypt ciphered data after reading it from NV RAM.

*Pre-compile time* X All Variants

*Description* This parameter references a CSM encrypt job used to encrypt plain data

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

before writing it to the NV RAM.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*Default value* 16 *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity Configuration* 

*Multiplicity* 1

*Multiplicity Configuration* 

*No Included Containers* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Post-Build Variant* 

*Class* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_NvM\_00570 :** 

*Parent Container* NvMBlockCiphering

*Name* NvMCsmEncryptionJobReference

**Tags:**

*Type* Symbolic name reference to [ CsmJob ]

atp.Status=draft

*Value Configuration Class Pre-compile time* X All Variants

*Post-Build Variant* 

*Class* 

201 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

<span id="page-200-0"></span>**10.3Common configuration options**

(SRS\_Mem\_00135)

NvM\_ReadAll during startup. ⌋ ( )

**10.4Published parameters**

<span id="page-200-1"></span>be commonly used (e.g. MAP file format). ⌋ ( )

available) shall be detected at configuration time.⌋ ( )

**[SWS\_NvM\_00030]** ⌈By use of configuration techniques, each application shall be enabled to declare the memory requirements at configuration time. This information shall be useable to assign memory areas and to generate the appropriate interfaces. Wrong memory assignments and conflicts in requirements (sufficient memory not

<span id="page-200-2"></span>**[SWS\_NvM\_00034]** ⌈The NVRAM memory layout configuration shall have a unique ID. The NvM module shall have a configuration identifier that is a unique property of the memory layout configuration. The ID can be either statically assigned to the

configuration or it can be calculated from the configuration properties. This should be supported by a configuration tool. The ID must be changed if the block configuration changes, i.e. if a block is added or removed, or if its size or type is changed. The ID

shall be stored together with the data and shall be used in addition to the data

compiled configuration ID shall be done as the first step within the function

**[SWS\_NvM\_00073]** ⌈The comparison between the stored configuration ID and the

**[SWS\_NvM\_00688]** ⌈In case of a detected configuration ID mismatch, the behavior

**[SWS\_NvM\_00052]** ⌈Provide information about used memory resources. The NvM module configuration shall provide information on how many resources of RAM, ROM and NVRAM are used. The configuration tool shall be responsible to provide detailed information about all reserved resources. The format of this information shall

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

checksum to determine the consistency of the NVRAM contents. ⌋

of the NvM module shall be defined by a configurable option. ⌋ ( )

202 of 202 Document ID 33: AUTOSAR\_SWS\_NVRAMManager

<span id="page-201-0"></span>**11 Not applicable requirements**

SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_BSW\_00334)

**[SWS\_NvM\_00744]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00170, SRS\_BSW\_00412, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00432, SRS\_BSW\_00375, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00336, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00335, SRS\_BSW\_00314, SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00304, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00371, SRS\_BSW\_00330, SRS\_BSW\_00009, SRS\_BSW\_00010,