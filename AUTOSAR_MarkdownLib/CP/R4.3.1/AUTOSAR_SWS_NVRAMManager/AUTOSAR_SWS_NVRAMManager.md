Correction for write protection and

editorial changes; For details please refer to the ChangeDocumentation

NvMWriteBlockOnce blocks Clarification regarding implicit recovery of dataset blocks minor corrections / clarifications /

 Added NvM\_FirstInitAll and NvM\_GetActiveService

 NvM\_SetRamBlockStatus works also for explicit synchronization

The interaction between NvM and

restoring default data for blocks and

MEMIF\_BLOCK\_INVALID job result Added additional information related to the block states in chapter 7.2.2.14 and related subchapters

NvM\_ValidateAll function prototypes

Debugging support marked as

Other small clarifications and

Clarified behavior related to

functionalities

BswM is clarified.

for handling of

Updated NvM\_Init and

blocks

updates.

obsolete

erase requests for

1 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of NVRAM

Manager

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

2017-12-08 4.3.1 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 033

**Document Status** Final

**Part of Standard Release** 4.3.1

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

Detailed pass/fail conditions for

Updated return values for Init and

 Removed job postpone in case of explicit synchronization failed after

configured number of retries Updated Service Interfaces tables Renamed configuration parameter NvMRamBlockHeaderInclude to

NvMBlockHeaderInclude

NvMMainFunctionPeriod configuration parameters

NvMNvramBlockIdentifier

Other small clarifications in

Removed chapter(s) on change

NvMRamBlockHeaderInclude and

NvMWriteVerificationDataSize and

Editorial changes

Corrected bugs for

parameters

requirement Editorial changes

documentation

Added

Added the NvM\_ValidateAll

SingleBlock callbacks Other small clarifications

production errors

functionality

2 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

 Added NvM\_ReadPRAMBlock, NvM\_WritePRAMBlock and

 Production Errors and Extended Production Errors classification

synchronization mechanism

 Modeling of Services: introduction of formal descriptions of service

NvmSetRamBlockStatus API, Init callback, handling of redundant blocks,queue sizes and usage of

Reworked according to the new

 Added NvM\_CancelJobs behaviour Added NvM and BswM interaction Added NvM\_SetBlockLockStatus API functional description

Corrected inconsistency between C-

Updated configuration parameters

interface and port interface

Updated Include structure

description and range

Clarifications for explicit

NvM\_RestorePRAMBlockDefaults

3 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**Document Change History**

APIs

interfaces

Changes regarding

MemoryMapping

SWS\_BSWGeneral

NvM\_CancelJobs API,

**Date Release Changed by Change Description**

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

 Behavior specified to prevent possible loss of data during

 References to DEM for production errors, new config container NvmDemEventParameterRefs NvMMaxNoOfWriteRetries renamed to NvMMaxNumOfWriteRetries Note in chapter 7.1.4.5 completed Null pointer handling changed Chapter "Version check" updated

NVM\_E\_PARAM\_POINTER

NvMMainFunctionCycleTime

added, some ranges corrected Behavior specified when NVRAM block ID 1 shall be written

 Handling of single-block callbacks during asynchronous multi-block

The following features had impact

 The following major features were necessary to implement these

buffered read/write-operations

Legal disclaimer revised

Some minor changes, typos

moved, NvMSelectBlockForWriteAll

shutdown

New DET error

Chapter 10 updated,

Chapter 12 updated

on this document: Debugging concept Error handler concept Memory related concepts

Static Block Id Check

Write Verification

specified.

corrected

concepts:

Read Retry

4 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

Administration

Technical Office SWS

specified more precisely. The NVRAM Manager doesn't

block IDs any longer. Document meta information

Legal disclaimer revised

added in chapter 11

 Legal disclaimer revised "Advice for users" revised "Revision Information" added

 Document structure adapted to common Release 2.0 SWS

 Major changes in chapter 10 Structure of document changed

extended

specified

added

Template.

Initial release

partly

Improvements are incorporated. Requirement IDs for configuration parameters (chapter 10) added. Management of the RAM block state

support non-sequential NVRAM

Small layout adaptations made

AUTOSAR service description

Reentrancy of callback functions

 Details regarding memory hardware abstraction addressing scheme

5 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

6 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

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

9.1.3 NvM\_GetDataIndex [..............................................................................157](#page-156-0) 9.1.4 NvM\_SetBlockProtection [......................................................................157](#page-156-1) 9.1.5 NvM\_GetErrorStatus [............................................................................158](#page-157-0) 9.1.6 NvM\_GetVersionInfo [............................................................................158](#page-157-1) 9.2 [Asynchronous calls...............................................................................159](#page-158-0) 9.2.1 [Asynchronous call with polling..............................................................159](#page-158-1) 9.2.2 Asynchronous call with callback [...........................................................160](#page-159-0) 9.2.3 [Cancellation of a Multi Block Request](#page-160-0) ..................................................161 9.2.4 [BswM Interraction.................................................................................162](#page-161-0) 10 [Configuration specification](#page-165-0) 166 10.1 [How to read this chapter.......................................................................166](#page-165-1) 10.2 [Containers and configuration parameters.............................................166](#page-165-2) 10.2.1 NvM [......................................................................................................166](#page-165-3) 10.2.2 [NvMCommon........................................................................................166](#page-165-4) 10.2.3 NvMBlockDescriptor [.............................................................................172](#page-171-0) 10.2.4 [NvMTargetBlockReference...................................................................185](#page-184-0) 10.2.5 NvMEaRef [............................................................................................185](#page-184-1) 10.2.6 [NvMFeeRef...........................................................................................185](#page-184-2) 10.2.7 [NvmDemEventParameterRefs..............................................................186](#page-185-0) 10.3 Common configuration options [.............................................................188](#page-187-0) 10.4 [Published parameters...........................................................................189](#page-188-0) 11 [Not applicable requirements](#page-189-0) 190

8 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

[Figure 1: Memory Structure of Different Block Types](#page-8-1) 9 [Figure 2: Logical Structure of Different Block Types](#page-9-0) 10 [Figure 3: NvM Include structure](#page-14-3) 15 [Figure 4: NVRAM Manager interactions overview](#page-26-4) 27 [Figure 5: NV Block layout](#page-28-1) 29 [Figure 6: RAM Block layout](#page-29-0) 30 [Figure 7: ROM block layout](#page-30-0) 31 [Figure 8: NV block layout with Static Block ID enabled](#page-31-0) 32 [Figure 9: Redundant NVRAM Block layout](#page-34-0) 35 Figure 10: Dataset [NVRAM block layout](#page-36-0) 37 [Figure 11: RAM Block States](#page-49-0) 50 [Figure 12: UML sequence diagram NvM\\_Init](#page-155-4) 156 [Figure 13: UML sequence diagram NvM\\_SetDataIndex](#page-155-5) 156 [Figure 14: UML sequence diagram NvM\\_GetDataIndex](#page-156-2) 157 [Figure 15: UML sequence diagram NvM\\_SetBlockProtection](#page-156-3) 157 [Figure 16: UML sequence diagram NvM\\_GetErrorStatus](#page-157-2) 158 [Figure 17: UML sequence diagram NvM\\_GetVersionInfo](#page-157-3) 158 [Figure 18: UML sequence diagram for asynchronous call with polling](#page-158-2) 159 [Figure 19: UML sequence diagram for asynchronous call with callback](#page-159-1) 160 [Figure 20: UML sequence diagram for cancellation of asynchronous call](#page-160-1) 161

**Figures**

9 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

<span id="page-8-0"></span>**1 Introduction and functional overview**

EEPROM and/or a FLASH EEPROM emulation device.

picture:

-

AUTOSAR Basic Software module NVRAM Manager (NvM).

This specification describes the functionality, API and the configuration of the

the management and the maintenance of NV data (init/read/write/control). The relationship between the different blocks can be visualized in the following

The NvM module shall provide services to ensure the data storage and maintenance of NV (non volatile) data according to their individual requirements in an automotive environment. The NvM module shall be able to administrate the NV data of an

The NvM module shall provide the required synchronous/asynchronous services for

<span id="page-8-1"></span>**Figure 1: Memory Structure of Different Block Types**

10 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**NV Block RAM Block ROM Block Administrativ e Block**

<span id="page-9-0"></span>**Figure 2: Logical Structure of Different Block Types**

«realize» «realize» «realize» «realize»

«abstract» **NVRAM Block**

**constraints** {exact composition depends on Management type} {handling depends on Block Management Type}

- Block Management Type:

«user data» **NV Data**

**Basic Storage Object**

**id Component Model**

11 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

<span id="page-10-0"></span>**2 Acronyms and abbreviations**

**Abbreviation/ Acronym: Description:**

Acronyms and abbreviations, which have a local scope and therefore are not

Basic Storage Object A "Basic Storage Object" is the smallest entity of a

NVRAM Block The "NVRAM Block" is the entire structure, which is

RAM Block The "RAM Block" is a "Basic Storage Object". It represents

ROM Block The "ROM Block" is a "Basic Storage Object". It represents

See [\[SWS\\_NvM\\_00126\]](#page-29-1)

Block".[\[SWS\\_NvM\\_00020\]](#page-30-1) NV Block The "NV Block" is a "Basic Storage Object". It represents

Block". [\[SWS\\_NvM\\_00125\]](#page-28-2) NV Block Header Additional information included in the NV Block if the

Administrative Block The "Administrative Block" is a "Basic Storage Object". It

DET Default Error Tracer – module to which development errors

DEM Diagnostic Event Manager – module to which production relevant errors are reported

are reported.

NV Non volatile

FEE Flash EEPROM Emulation

EA EEPROM Abstraction FCFS First come first served

mechanism "Static Block ID" is enabled.

part of a "NVRAM Block". [\[SWS\\_NvM\\_00135\]](#page-31-1)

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

12 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

<span id="page-11-0"></span>**3 Related documentation**

[1] List of Basic Software Modules

[2] Layered Software Architecture

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SRS\_MemoryServices.pdf

AUTOSAR\_SWS\_EEPROMAbstraction

AUTOSAR\_SWS\_FlashEEPROMEmulation

AUTOSAR\_SWS\_MemoryAbstractionInterface

AUTOSAR\_TPS\_SoftwareComponentTemplate

<span id="page-11-5"></span>[6] Specification of Flash EEPROM Emulation

<span id="page-11-3"></span>[7] Specification of Memory Abstraction Interface

AUTOSAR\_SWS\_MemoryMapping

[4] Requirements on Memory Services

<span id="page-11-4"></span>[5] Specification of EEPROM Abstraction

[8] Specification of Memory Mapping

AUTOSAR\_EXP\_VFB.pdf

[10] Software Component Template

[11] Specification of RTE Software AUTOSAR\_SWS\_RTE.pdf

[14] Specification of CRC Routines AUTOSAR\_SWS\_CRCLibrary

AUTOSAR\_SWS\_BSWGeneral.pdf

[12] Specification of ECU Configuration

AUTOSAR\_TPS\_ECUConfiguration.pdf

[13] Basic Software Module Description Template

<span id="page-11-2"></span>[15] General Specification of Basic Software Modules

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate

[9] Virtual Functional Bus

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

<span id="page-11-1"></span>**3.1 Input documents** 

13 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[15\]](#page-11-2) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-12-0"></span>**3.2 Related specification**

BSW General), which is also valid for NVRAM Manager.

required specification for NVRAM Manager.

14 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

<span id="page-13-0"></span>**4 Constraints and assumptions**

<span id="page-13-2"></span>interpreted and handled by the application at least.

**4.2 Applicability to car domains**

Limitations are given mainly by the finite number of "Block Management Types" and their individual treatment of NV data. These limits can be reduced by an enhanced user defined management information, which can be stored as a structured part of the real NV data. In this case the user defined management information has to be

<span id="page-13-1"></span>**4.1 Limitations**

<span id="page-13-3"></span>No restrictions.

**4.3 Conflicts**

None

15 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

<span id="page-14-3"></span>The include file structure shall be as follows:

**Figure 3: NvM Include structure**

<span id="page-14-0"></span>**5 Dependencies to other modules**

**5.1 File structure**

<span id="page-14-2"></span>**5.1.1 Header file structure**

<span id="page-14-1"></span>This section describes the relations to other modules within the basic software.

16 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

The memory abstraction modules abstract the NvM module from the subordinated drivers which are hardware dependent. The memory abstraction modules provide a runtime translation of each block access initiated by the NvM module to select the corresponding driver functions which are unique for all configured EEPROM or FLASH storage devices. The memory abstraction module is chosen via the NVRAM

**[SWS\_NvM\_00077]** ⌈ An API interface NvM.h that provides the function prototypes

**[SWS\_NvM\_00550]** ⌈A type header NvM\_Types.h that provides the types for the

**[SWS\_NvM\_00755]** ⌈The file NvM\_Types.h shall include Rte\_NvM\_Type.h to include the types which are common used by BSW Modules and Software

Components. NvM\_Types.h and NvM.h shall only contain types, that are not already

**[SWS\_NvM\_00551]** ⌈A callback interface NvM\_Cbk.h that provides the callback

**[SWS\_NvM\_00552]** ⌈A type header NvM\_Cfg.h that provides the configuration

**[SWS\_NvM\_00689]** ⌈NvM\_Cfg.h shall include NvM\_Types.h. ⌋ ( )

**[SWS\_NvM\_00690]** ⌈NvM\_Types.h shall include Std\_Types.h. ⌋ ( )

**[SWS\_NvM\_00554]** ⌈NvM module shall include NvM.h, Dem.h, MemIf.h,

<span id="page-15-0"></span>**[SWS\_NvM\_00691]** ⌈Only NvM.h shall be included by the upper layer. ⌋ ( )

**[SWS\_NvM\_00553]** ⌈NvM.h shall include NvM\_Cfg.h. ⌋ ( )

**[SWS\_NvM\_00555]** ⌈NvM module shall include Crc.h. ⌋ ( )

**[SWS\_NvM\_00556]** ⌈NvM module shall include Det.h. ⌋ ( )

block device ID which is configured for each NVRAM block.

to access the underlying NVRAM functions. ⌋ ( )

defined in Rte\_NvM\_Type.h. ⌋ (SRS\_BSW\_00447)

function prototypes to be used by the lower layers ⌋ ( )

parameters for the NvM module. ⌋ ( )

SchM\_NvM.h, NvM\_MemMap.h. ⌋ ( )

**5.2 Memory abstraction modules**

NvM module. ⌋ ( )

17 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

The NvM module uses CRC generation routines (8/16/32 bit) to check and to

generate CRC for NVRAM blocks as a configurable option. The CRC routines have

A set of underlying driver functions has to be provided for every configured NVRAM device as, for example, internal or external EEPROM or FLASH devices. The unique driver functions inside each set of driver functions are selected during runtime via a memory hardware abstraction module (see chapter 5.2). A set of driver functions has to include all the needed functions to write to, to read from or to maintain (e.g. erase)

<span id="page-16-0"></span>**5.3 CRC module**

a configured NVRAM device.

<span id="page-16-1"></span>to be provided externally [ref. to ch. [8.1.4.2\]](#page-138-1).

**5.4 Capability of the underlying drivers**

18 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

<span id="page-17-0"></span>**6 Requirements traceability**

SRS\_BSW\_00005 Modules of the µC Abstraction

SRS\_BSW\_00006 The source code of software

dependent.

SRS\_BSW\_00007 All Basic SW Modules written in

SRS\_BSW\_00009 All Basic SW Modules shall be

SRS\_BSW\_00010 The memory consumption of all

platforms.

SRS\_BSW\_00101 The Basic Software Module shall

SRS\_BSW\_00160 Configuration files of AUTOSAR

SRS\_BSW\_00161 The AUTOSAR Basic Software

SRS\_BSW\_00162 The AUTOSAR Basic Software

SRS\_BSW\_00164 The Implementation of interrupt

SRS\_BSW\_00167 All AUTOSAR Basic Software

checks

SRS\_BSW\_00168 SW components shall be tested

SRS\_BSW\_00170 The AUTOSAR SW Components

abstraction layer

drivers or modules

Modules shall provide configuration rules and

by a function defined in a common API in the Basis-SW

common standard.

Layer (MCAL) may not have hard coded horizontal interfaces

Abstraction Layer (MCAL) shall not be processor and compiler

C language shall conform to the MISRA C 2012 Standard.

documented according to a

Basic SW Modules shall be documented for a defined configuration for all supported

be able to initialize variables and

hardware in a separate initialization function

Basic SW module shall be readable for human beings

shall provide a hardware

service routines shall be done by the Operating System, complex

constraints to enable plausibility

shall provide information about

shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

modules above the µC

**Requirement Description Satisfied by**

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00028

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00399, SWS\_NvM\_00400

SWS\_NvM\_00028

SWS\_NvM\_00464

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

19 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

SRS\_BSW\_00327 Error values naming convention SWS\_NvM\_00023, SWS\_NvM\_00027

their dependency from faults, signal qualities, driver demands

SW component that is not required in the ECU shall be configurable at pre-compile-time

built inside the Basic Software Modules shall be compatible with the strategy used in the system

Modules shall only export information needed by other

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

platform independent

SRS\_BSW\_00171 Optional functionality of a Basic-

SRS\_BSW\_00172 The scheduling strategy that is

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

SRS\_BSW\_00321 The version numbers of

SWS\_NvM\_00023, SWS\_NvM\_00027

SWS\_NvM\_00467, SWS\_NvM\_00468,

SWS\_NvM\_00744

SWS\_NvM\_00469

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00023

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00469

SWS\_NvM\_00744

SWS\_NvM\_00467, SWS\_NvM\_00468,

20 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

SRS\_BSW\_00330 It shall be allowed to use macros

SRS\_BSW\_00331 All Basic Software Modules shall

information

SRS\_BSW\_00333 For each callback function it shall

SRS\_BSW\_00334 All Basic Software Modules shall

the meta data

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00337 Classification of development errors

SRS\_BSW\_00341 Module documentation shall

SRS\_BSW\_00342 It shall be possible to create an

SRS\_BSW\_00343 The unit of time for specification

SRS\_BSW\_00344 BSW Modules shall support linktime configuration

SRS\_BSW\_00347 A Naming seperation of different

be in place

SRS\_BSW\_00348 All AUTOSAR standard types

header file

SRS\_BSW\_00353 All integer type definitions of

SRS\_BSW\_00360 AUTOSAR Basic Software

SRS\_BSW\_00361 All mappings of not standardized

code, even mixed

physical time unit

is critical

instead of functions where source code is used and runtime

strictly separate error and status

be specified if it is called from

provide an XML file that contains

SRS\_BSW\_00335 Status values naming convention SWS\_NvM\_00744

contains all needed informations

AUTOSAR ECU out of modules provided as source code and modules provided as object

and configuration of Basic SW modules shall be preferably in

instances of BSW drivers shall

and constants shall be placed and organized in a standard type

target and compiler specific scope shall be placed and organized in a single type header

Modules callback functions are allowed to have parameters

keywords of compiler specific scope shall be placed and organized in a compiler specific type and keyword header

SRS\_BSW\_00371 The passing of function pointers SWS\_NvM\_00744

interrupt context or not

SWS\_NvM\_00464

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00028

SWS\_NvM\_00028

SWS\_NvM\_00028

SWS\_NvM\_00028

SWS\_NvM\_00028

SWS\_NvM\_00028

SWS\_NvM\_00465, SWS\_NvM\_00466

SWS\_NvM\_00465, SWS\_NvM\_00466

SWS\_NvM\_00023, SWS\_NvM\_00027

21 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

as API parameter is forbidden for all AUTOSAR Basic Software

each AUTOSAR Basic Software

according the defined convention

shall be placed into a separate configuration header file

specifications shall specify which other configuration files from other modules they use at least

specifications shall specify at least in the description which other modules they require

configuration for detecting an

group configuration parameters that are defined for the same

SRS\_BSW\_00389 Containers shall have names SWS\_NvM\_00028

SRS\_BSW\_00392 Parameters shall have a type SWS\_NvM\_00028 SRS\_BSW\_00393 Parameters shall have a range SWS\_NvM\_00028

> specifications shall specify the scope of the configuration

specifications shall specify the supported configuration classes

SRS\_BSW\_00397 The configuration parameters in SWS\_NvM\_00028

specifications shall list all configuration parameter

for changing values and multiplicities for each parameter/container

unique within the module

SRS\_BSW\_00385 List possible error notifications SWS\_NvM\_00023, SWS\_NvM\_00027

Module shall be named

report wake-up reasons

Modules SRS\_BSW\_00373 The main processing function of

SRS\_BSW\_00375 Basic Software Modules shall

SRS\_BSW\_00381 The pre-compile time parameters

in the description

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type

SRS\_BSW\_00383 The Basic Software Module

SRS\_BSW\_00384 The Basic Software Module

SRS\_BSW\_00386 The BSW shall specify the

error

SRS\_BSW\_00388 Containers shall be used to

object

SRS\_BSW\_00390 Parameter content shall be

SRS\_BSW\_00394 The Basic Software Module

SRS\_BSW\_00395 The Basic Software Module

SRS\_BSW\_00396 The Basic Software Module

parameters

dependencies

SWS\_NvM\_00744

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

SWS\_NvM\_00464

SWS\_NvM\_00744

SWS\_NvM\_00023, SWS\_NvM\_00027, SWS\_NvM\_00399, SWS\_NvM\_00400

22 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

pre-compile time are fixed before

achieved on object code basis in the stage after compiling and

in a separate segment and shall

multiple sets of parameters after code has been loaded and

be loaded after the code

post-build configuration

multiple configuration sets

if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW

parameters shall be placed into a

to a configuration structure as

exclusively for one module shall be separated into a dedicated

initialized shall be configurable

SW-C shall report error events only after the DEM is fully

information is done within the

interfaces shall be describable with the means of the SW-C

template shall provide means to model the defined trigger

conditions of schedulable objects

consistency of data which is shared between BSW modules

compilation starts

SRS\_BSW\_00398 The link-time configuration is

before linking

SRS\_BSW\_00399 Parameter-sets shall be located

SRS\_BSW\_00400 Parameter shall be selected from

started

SRS\_BSW\_00404 BSW Modules shall support

SRS\_BSW\_00405 BSW Modules shall support

SRS\_BSW\_00406 A static status variable denoting

module is called

separate h-file

SRS\_BSW\_00414 Init functions shall have a pointer

SRS\_BSW\_00415 Interfaces which are provided

header file

SRS\_BSW\_00416 The sequence of modules to be

SRS\_BSW\_00417 Software which is not part of the

operational.

SRS\_BSW\_00422 Pre-de-bouncing of error status

SRS\_BSW\_00423 BSW modules with AUTOSAR

Template

SRS\_BSW\_00425 The BSW module description

SRS\_BSW\_00426 BSW Modules shall ensure data

DEM

single parameter

SRS\_BSW\_00412 References to c-configuration

SWS\_NvM\_00744

SWS\_NvM\_00744

SWS\_NvM\_00755

SWS\_NvM\_00540

SWS\_NvM\_00461

SWS\_NvM\_00157

SWS\_NvM\_00699

SWS\_NvM\_00899

SWS\_NvM\_00901

SWS\_NvM\_00467, SWS\_NvM\_00468, SWS\_NvM\_00469, SWS\_NvM\_00539,

SWS\_NvM\_00540, SWS\_NvM\_00764

SWS\_NvM\_00162, SWS\_NvM\_00698,

SWS\_NvM\_00010, SWS\_NvM\_00051, SWS\_NvM\_00122, SWS\_NvM\_00195, SWS\_NvM\_00196, SWS\_NvM\_00454, SWS\_NvM\_00629, SWS\_NvM\_00764, SWS\_NvM\_00765, SWS\_NvM\_00766, SWS\_NvM\_00825, SWS\_NvM\_00898,

SWS\_NvM\_00051, SWS\_NvM\_00122, SWS\_NvM\_00210, SWS\_NvM\_00410, SWS\_NvM\_00411, SWS\_NvM\_00455, SWS\_NvM\_00622, SWS\_NvM\_00793, SWS\_NvM\_00794, SWS\_NvM\_00795, SWS\_NvM\_00897, SWS\_NvM\_00900,

SWS\_NvM\_00012, SWS\_NvM\_00051, SWS\_NvM\_00122, SWS\_NvM\_00266, SWS\_NvM\_00267, SWS\_NvM\_00435, SWS\_NvM\_00456, SWS\_NvM\_00813, SWS\_NvM\_00814, SWS\_NvM\_00816, SWS\_NvM\_00817, SWS\_NvM\_00893, SWS\_NvM\_00894, SWS\_NvM\_00902, SWS\_NvM\_00903, SWS\_NvM\_00951

SWS\_NvM\_00890, SWS\_NvM\_00891, SWS\_NvM\_00892, SWS\_NvM\_00949

SWS\_NvM\_00015, SWS\_NvM\_00451, SWS\_NvM\_00895, SWS\_NvM\_00896

23 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

SRS\_MEM\_00020 - SWS\_NvM\_00888, SWS\_NvM\_00889,

SRS\_BSW\_00427 ISR functions shall be defined

SRS\_BSW\_00432 Modules should have separate

data path

SRS\_BSW\_00447 Standardizing Include file

SRS\_BSW\_00457 - Callback functions of

SW

SRS\_Mem\_00011 The NVRAM manager shall be

SRS\_Mem\_00013 The NVRAM manager shall

requests

SRS\_Mem\_00016 The NVRAM manager shall

memory

SRS\_Mem\_00017 The NVRAM manager shall

SRS\_Mem\_00018 The NVRAM manager shall

SRS\_Mem\_00020 The NVRAM manager shall

from ROM defaults

memory hardware.

and documented in the BSW module description template

SRS\_BSW\_00429 Access to OS is restricted SWS\_NvM\_00332

main processing functions for read/receive and write/transmit

structure of BSW Modules Implementing Autosar Service

Application software components shall be invoked by the Basis

independent from its underlying

provide a mechanism to handle multiple, concurrent read / write

provide functionality to read out data associated with an NVRAM block from the non-volatile

provide functionality to store data associated with an NVRAM block in the non-volatile memory

provide functionality to restore an NVRAM block's associated data

provide functionality to read out

SRS\_LIBS\_08533 - SWS\_NvM\_00454, SWS\_NvM\_00460,

SRS\_LIBS\_08535 - SWS\_NvM\_00018, SWS\_NvM\_00253,

SWS\_NvM\_00442

SWS\_NvM\_00162

SWS\_NvM\_00948

SWS\_NvM\_00463

SWS\_NvM\_00748

SWS\_NvM\_00034

SWS\_NvM\_00863

SWS\_NvM\_00442

SWS\_NvM\_00448

SWS\_NvM\_00164, SWS\_NvM\_00897

SWS\_NvM\_00748, SWS\_NvM\_00825, SWS\_NvM\_00910, SWS\_NvM\_00911,

SWS\_NvM\_00051, SWS\_NvM\_00122

SWS\_NvM\_00892, SWS\_NvM\_00949

SWS\_NvM\_00016, SWS\_NvM\_00450,

SWS\_NvM\_00165, SWS\_NvM\_00582

SWS\_NvM\_00849, SWS\_NvM\_00850, SWS\_NvM\_00851, SWS\_NvM\_00852, SWS\_NvM\_00853, SWS\_NvM\_00854, SWS\_NvM\_00906, SWS\_NvM\_00909

SWS\_NvM\_00855, SWS\_NvM\_00856, SWS\_NvM\_00857, SWS\_NvM\_00858, SWS\_NvM\_00859, SWS\_NvM\_00860, SWS\_NvM\_00861, SWS\_NvM\_00862,

SWS\_NvM\_00051, SWS\_NvM\_00123,

24 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

the status of read/write

provide an implicit way of accessing blocks in the NVRAM and in the shared memory

implement mechanisms for consistency/integrity checks of

manager to persistent memory shall be executed quasi-parallel to normal operation of the ECU

other software components

enabled to declare the memory requirements at configuration

SRS\_MEM\_00125 - SWS\_NvM\_00890, SWS\_NvM\_00891,

SRS\_MEM\_00136 - SWS\_NvM\_00888, SWS\_NvM\_00889

data saved in NVRAM

operations SRS\_Mem\_00027 The NVRAM manager shall

(RAM).

SRS\_Mem\_00030 The NVRAM manager shall

SRS\_Mem\_00034 Write accesses of the NVRAM

SRS\_Mem\_00038 Treatable errors shall not affect

SRS\_Mem\_00041 Each application shall be

time

SRS\_Mem\_00125 For each block a notification

SRS\_Mem\_00129 The NVRAM manager shall

redundant'

SRS\_Mem\_00136 The NVRAM manager shall

SRS\_Mem\_00137 The NVRAM manager shall

SRS\_Mem\_08000 The NVRAM manager shall be

SRS\_Mem\_08007 The NVRAM manager shall

SRS\_Mem\_00135 The NVRAM manager shall have

SRS\_Mem\_00127 The NVRAM manager shall allow

block individually

shall be configurable

enabling/disabling a write protection for each NVRAM

repair data in blocks of management type 'NVRAM

provide functionality for determining updates of data associated with an NVRAM

provide a service for autovalidating NVRAM blocks

able to access multiple nonvolatile memory devices

provide a service for the

Block during runtime

an unique configuration identifier

SWS\_NvM\_00325, SWS\_NvM\_00326,

SWS\_NvM\_00171, SWS\_NvM\_00172

SWS\_NvM\_00421, SWS\_NvM\_00459

SWS\_NvM\_00051, SWS\_NvM\_00122,

SWS\_NvM\_00019, SWS\_NvM\_00458

SWS\_NvM\_00208, SWS\_NvM\_00384, SWS\_NvM\_00472, SWS\_NvM\_00622, SWS\_NvM\_00748, SWS\_NvM\_00798

SWS\_NvM\_00032, SWS\_NvM\_00378,

SWS\_NvM\_00415, SWS\_NvM\_00457

SWS\_NvM\_00241, SWS\_NvM\_00405, SWS\_NvM\_00453, SWS\_NvM\_00906,

SWS\_NvM\_00240, SWS\_NvM\_00548

SWS\_NvM\_00132, SWS\_NvM\_00164, SWS\_NvM\_00165, SWS\_NvM\_00174,

SWS\_NvM\_00577

SWS\_NvM\_00442

SWS\_NvM\_00397

SWS\_NvM\_00904

SWS\_NvM\_00564

SWS\_NvM\_00909

SWS\_NvM\_00571

25 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

selection of valid dataset NV

a static configuration of a default write protection (on/off) for each

the ROM default data to the data area of the corresponding RAM block if it can not read data from

provide a service to invalidate a block of data in the non-volatile

a non-continuous RAM block allocation in the global RAM area

NVRAM shall never be erased nor be replaced with the default ROM data after first initialization

support two classes of RAM data

provide a function for aborting

guarantee that an accepted write

the shutdown process

request will be processed

provide a prioritization for job

provide a service to erase the NV block(s) associated with an

provide a service for marking the permanent RAM data block of an

permanent RAM data blocks against data loss due to reset

able to distinguish between explicitly invalidated and

SRS\_MEM\_08533 - SWS\_NvM\_00888, SWS\_NvM\_00889

SRS\_MEM\_08535 - SWS\_NvM\_00888, SWS\_NvM\_00889

blocks

SRS\_Mem\_08009 The NVRAM Manager shall allow

NVRAM block

SRS\_Mem\_08010 The NVRAM manager shall copy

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

inconsistent data

processing order

NVRAM block

NVRAM block valid

SWS\_NvM\_00629, SWS\_NvM\_00700, SWS\_NvM\_00893, SWS\_NvM\_00894

SWS\_NvM\_00344, SWS\_NvM\_00345, SWS\_NvM\_00696, SWS\_NvM\_00906,

SWS\_NvM\_00213, SWS\_NvM\_00526, SWS\_NvM\_00527, SWS\_NvM\_00529, SWS\_NvM\_00581, SWS\_NvM\_00804, SWS\_NvM\_00897, SWS\_NvM\_00907,

SWS\_NvM\_00523, SWS\_NvM\_00524,

SWS\_NvM\_00527, SWS\_NvM\_00528, SWS\_NvM\_00529, SWS\_NvM\_00897

SWS\_NvM\_00535, SWS\_NvM\_00536

SWS\_NvM\_00171

SWS\_NvM\_00909

SWS\_NvM\_00908

SWS\_NvM\_00593

SWS\_NvM\_00458

SWS\_NvM\_00447

26 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

SRS\_Mem\_08548 The NVRAM Manager shall

SRS\_Mem\_08549 The NVRAM manager shall

SRS\_Mem\_08550 The NVRAM Manager shall

application

request default data from the

automatically initialize RAM data blocks after a software update

provide a service for marking permanent RAM data blocks as

read and write operations on NVRAM blocks if they have not succeeded up to a configurable

provide mechanisms for static verification of the block identifier when reading an NVRAM block

provide a mechanism to remove all unprocessed requests associated with a NVRAM block

configurable for shared access

SWS\_NvM\_08541 - SWS\_NvM\_00897

provide a mechanism for verification of the written block data by again reading and

provide functionality to

modified/unmodified

SRS\_Mem\_08554 The NVRAM manager shall retry

number of times

SRS\_Mem\_08555 The NVRAM manager shall

SRS\_Mem\_08556 The NVRAM manager shall

SRS\_Mem\_08558 The NVRAM manager shall

SRS\_Mem\_08560 Each NVRAM block shall be

SWS\_BSW\_00047 Implement index based API services

comparing it

SchM

27 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**Figure 4: NVRAM Manager interactions overview**

MemIf

«communicate»

«communicate»

NVM

RTE

DEM CRC Library

«communicate» «communicate»

«communicate»

EEPROM Emulation and EEPROM Abstraction Layer provide the NvM module with a virtual linear 32bit address space which is composed of a 16bit block number and a

<span id="page-26-4"></span><span id="page-26-3"></span>**7.1.2 Addressing scheme for the memory hardware abstraction**

DET

«communicate»

«communicate»

16bit block address offset.⌋ (SRS\_Mem\_00041, SRS\_Mem\_08000,

<span id="page-26-5"></span>**[SWS\_NvM\_00051]** ⌈The Memory Abstraction Interface, the underlying Flash

SRS\_Mem\_08014, SRS\_Mem\_00016, SRS\_Mem\_00017, SRS\_Mem\_00018)

Hint: According to [\[SWS\\_NvM\\_00051\]](#page-26-5), the NvM module allows for a (theoretical) maximum of 65536 logical blocks, each logical block having a (theoretical) maximum

<span id="page-26-0"></span>**7 Functional specification**

<span id="page-26-2"></span>**7.1.1 Layer structure**

sd NVM Overview

size of 64 Kbytes.

EcuM

<span id="page-26-1"></span>**7.1 Basic architecture guidelines**

The figure below shows the communication interaction of module NvM.

28 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

NV block is accessed with FEE/EA\_BLOCK\_NUMBER = 8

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

29 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**NV block data**

**NV Block** 

**NV block CRC (optional)**

**Header** 

**NV block CRC (optional)**

**Figure 5: NV Block layout**

<span id="page-28-1"></span>Note: This figure does not show the physical memory layout of an NV block. Only the

For a redundant NVRAM block with NvMNvBlockBaseNumber = 3: 1st NV block with data index 0 is accessed with

2nd NV block with data index 1 is accessed with

NV block #0 with data index 0 is accessed with

NV block #1 with data index 1 is accessed with

NV block #2 with data index 2 is accessed with

For a dataset NVRAM block with NvMNvBlockBaseNumber = 4, NvMNvBlockNum =

The configuration parameter NvMDatasetSelectionBits is configured to be 4. This leads to the result that 12 bits are available as range for the configuration parameter

Range of data index: 0x0..0xF(=2^NvMDatasetSelectionBits-1)

<span id="page-28-2"></span>**[SWS\_NvM\_00125]** ⌈The NV block is a basic storage object and represents a memory area consisting of NV user data and (optionally) a CRC value and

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

<span id="page-28-0"></span>**7.1.3 Basic storage objects**

(optionally) a NV block header.

logical clustering is shown. ⌋ ( )

**7.1.3.1 NV block**

30 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00370]** ⌈In case of permanently assigned user data, the address of the

**Figure 6: RAM Block layout**

<span id="page-29-0"></span>Note: This figure does not show the physical memory layout of a RAM block. Only

configuration, i.e. the block length could be enlarged by adding padding to meet

As the NvM module doesn't support alignment, this could be managed by

**[SWS\_NvM\_00373]** ⌈The RAM block data shall contain the permanently or

<span id="page-29-1"></span>**[SWS\_NvM\_00126]** ⌈The RAM block is a basic storage object and represents an area in RAM consisting of user data and (optionally) a CRC value and (optionally) a

**[SWS\_NvM\_00127]** ⌈Restrictions on CRC usage on RAM blocks. CRC is only available if the corresponding NV block(s) also have a CRC. CRC has to be of the

same type as that of the corresponding NV block(s). [\[ECUC\\_NvM\\_00061\]](#page-171-1). ⌋ ( )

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

31 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00372]** ⌈In case of temporarily assigned user data, the address of the RAM block data is not known during configuration time and will be passed to the NvM

**[SWS\_NvM\_00088]** ⌈It shall be possible to allocate each RAM block without address constraints in the global RAM area. The whole number of configured RAM blocks

<span id="page-30-1"></span>**[SWS\_NvM\_00020]** ⌈The ROM block is a basic storage object, resides in the ROM (FLASH) and is used to provide default data in case of an empty or damaged NV

**ROM Block**

**ROM block data (default data)**

**Figure 7: ROM block layout**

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

<span id="page-30-2"></span>**7.1.3.4 Administrative block**

shall be contained. ⌋ ( )

except "valid". ⌋ ( )

block.

<span id="page-30-0"></span>⌋ ( )

32 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

<span id="page-31-1"></span>**[SWS\_NvM\_00135]** ⌈The Administrative block shall be invisible for the application and is used exclusively by the NvM module for security and administrative purposes

**[SWS\_NvM\_00054]** ⌈The NvM module shall use an attribute field to manage the NV

**[SWS\_NvM\_00136]** ⌈The NvM module shall use an error/status field to manage the

**[SWS\_NvM\_00522]** ⌈The NV Block header shall be included first in the NV Block, if

**NV Block**

**NV block header**

**NV block data**

**NV block CRC (optional)**

**Figure 8: NV block layout with Static Block ID enabled**

block write protection in order to protect/unprotect a NV block data field. ⌋ ( )

error/status value of the last request [SWS\_NvM\_00083]. ⌋ ( )

of the RAM block and the NVRAM block itself. ⌋ ( )

**7.1.3.5 NV Block Header**

<span id="page-31-0"></span>⌋ ( )

the mechanism Static Block ID is enabled.

33 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00138]** ⌈The NVRAM block shall consist of the mandatory basic storage

<span id="page-32-0"></span>**7.1.4 Block management types**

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

34 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00141]** ⌈All address offsets are given relatively to the start addresses of RAM or ROM in the NVRAM block descriptor. The start address is assumed to be

Hint: A device specific base address or offset will be added by the respective device

<span id="page-33-3"></span>**[SWS\_NvM\_00069]** ⌈A single NVRAM block to deal with will be selected via the NvM

**[SWS\_NvM\_00143]** ⌈All structures related to the NVRAM block descriptor table and their addresses in ROM (FLASH) have to be generated during configuration of the

The Native NVRAM block is the simplest block management type. It allows storage

<span id="page-33-2"></span>**[SWS\_NvM\_00000]** ⌈The Native NVRAM block consists of a single NV block, RAM

In addition to the Native NVRAM block, the Redundant NVRAM block provides enhanced fault tolerance, reliability and availability. It increases resistance against

<span id="page-33-1"></span>**[SWS\_NvM\_00001]** ⌈The Redundant NVRAM block consists of two NV blocks, a

The following figure reflects the internal structure of a redundant NV block:

For details of the NVRAM block descriptor see chapter [7.1.4.3.](#page-33-0)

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

<span id="page-33-0"></span>**7.1.4.3 NVRAM block descriptor table**

35 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

The Dataset NVRAM block is an array of equally sized data blocks (NV/ROM). The

application can at one time access exactly one of these elements.

**NV block data**

**NV block CRC (optional)**

**NV Block**

**NV block header (optional)**

**NV block data**

**NV block CRC (optional)**

**Figure 9: Redundant NVRAM Block layout**

<span id="page-34-0"></span>Note: This figure does not show the physical NV memory layout of a redundant

<span id="page-34-1"></span>**[SWS\_NvM\_00531]** ⌈ In case one NV Block associated with a Redundant NVRAM block is deemed invalid (e.g. during read), an attempt shall be made to recover the

**[SWS\_NvM\_00546]** ⌈ In case the recovery fails then this shall be reported to the

Note: "Recovery" denotes the re-establishment of redundancy. This usually means

NVRAM block. Only the logical clustering is shown. ⌋ ( )

NV Block using data from the incorrupt NV Block.⌋ ()

DEM using the code NVM\_E\_LOSS\_OF\_REDUNDANCY.

writing the recovered data back to the NV Block.⌋ ()

**7.1.4.6 Dataset NVRAM block**

**NV Block**

**NV block header (optional)**

36 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

<span id="page-35-0"></span>**[SWS\_NvM\_00006]** ⌈The Dataset NVRAM block consists of multiple NV user data,

**[SWS\_NvM\_00144]** ⌈The index position of the dataset is noticed via a separated

**[SWS\_NvM\_00374]** ⌈The NvM module shall be able to read all assigned NV blocks.

**[SWS\_NvM\_00375]** ⌈The NvM module shall only be able to write to all assigned NV

**[SWS\_NvM\_00146]** ⌈If the basic storage object ROM block is selected as optional part, the index range which normally selects a dataset is extended to the ROM to make it possible to select a ROM block instead of a NV block. The index covers all

**[SWS\_NvM\_00376]** ⌈The NvM module shall be able to only read optional ROM

**[SWS\_NvM\_00377]** ⌈The NvM module shall treat a write to a ROM block like a write

<span id="page-35-1"></span>**[SWS\_NvM\_00444]** ⌈The total number of configured datasets (NV+ROM blocks)

<span id="page-35-2"></span>**[SWS\_NvM\_00445]** ⌈In case of optional ROM blocks, data areas with an index from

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

37 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00149]** ⌈To have the possibility to adapt the NvM module to limited hardware resources, three different API configuration classes shall be defined:

 API configuration class 2: An intermediate set of API calls is available. API configuration class 1: Especially for matching systems with very limited hardware resources this API configuration class offers only a minimum set of

API configuration class 3: All specified API calls are available. A maximum of

**Figure 10: Dataset NVRAM block layout**

**NV memory**

**. . .**

**ROM block data area (NVM\_NV\_BLOCK\_NUM+NVM\_RO M\_BLOCK\_NUM-1) (opt)**

**ROM block data area NVM\_NV\_BLOCK\_NUM (opt)**

**ROM**

**NV block data area 0 NV block CRC of data area 0 (opt)**

> **. . .**

**NV block data area (NVM\_NV\_BLOCK\_NUM-1) NV block CRC of data area (NVM\_NV\_BLOCK\_NUM-1) (opt)**

<span id="page-36-0"></span>Note: This figure does not show the physical NV memory layout of a Dataset NVRAM

block. Only the logical clustering is shown. ⌋ ( )

**index NVM\_NV\_BLOCK\_NUM to NVM\_NV\_BLOCK\_NUM+NVM\_ROM\_BLOCK\_NUM-1**

**index 0 to NVM\_NV\_BLOCK\_NUM - 1**

functionality is supported.

**7.1.4.7 NVRAM Manager API configuration classes**

API calls which are required in any case. ⌋ ( )

38 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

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

 NvM\_SetDataIndex(...) NvM\_GetDataIndex(...) NvM\_GetErrorStatus(...) NvM\_SetRamBlockStatus(...) NvM\_SetBlockLockStatus(...) NvM\_GetActiveService(...)

 NvM\_ReadBlock(...) NvM\_WriteBlock(...)

NvM\_CancelJobs(…)

NvM\_ReadAll(...)

 NvM\_ReadPRAMBlock(...) NvM\_WritePRAMBlock(...)

NvM\_RestoreBlockDefaults(...)

NvM\_RestorePRAMBlockDefaults(...)

 NvM\_ReadPRAMBlock(...) NvM\_WritePRAMBlock(...)

NvM\_RestorePRAMBlockDefaults(...)

 NvM\_SetBlockProtection(...) NvM\_GetErrorStatus(...) NvM\_SetRamBlockStatus(...) NvM\_SetBlockLockStatus() NvM\_GetActiveService(...)

NvM\_RestoreBlockDefaults(...)

39 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00378]** ⌈In case of priority based job processing order, the NvM module shall use two queues, one for immediate write jobs (crash data) another for all other

**[SWS\_NvM\_00562]** ⌈API configuration class 1 shall consist of the following API:

Note: For API configuration class 1 no queues are needed, no immediate data can be written. Furthermore the API call NvM\_SetRamBlockStatus is only available if

**[SWS\_NvM\_00365]** ⌈Within API configuration class 1, the block management type

**[SWS\_NvM\_00150]** ⌈The NvM module shall only contain that code that is needed to

**[SWS\_NvM\_00032]** ⌈The NvM module shall support a priority based job processing.

For information regarding the definition of Type 1…4 refer to chapter [8.1.5.](#page-143-0)

**[SWS\_NvM\_00564]** ⌈By configuration parameter NvMJobPrioritization

jobs (including immediate read/erase jobs). ⌋ (SRS\_Mem\_08542)

[\[SWS\\_NvM\\_00028\]](#page-165-4) priority based job processing shall be enabled/disabled. ⌋

NvM\_WriteAll(...)

NvM\_Init(...)⌋ ( )

 NvM\_ReadAll(...) NvM\_WriteAll(...)

NvM\_Init(...)

NvM\_CancelWriteAll(...)

configured by NvMSetRamBlockStatusApi. ⌋ ( )

NVM\_BLOCK\_DATASET is not supported. ⌋ ( )

handle the configured block types. ⌋ ( )

<span id="page-38-0"></span>**7.1.5 Scan order / priority scheme**

⌋ (SRS\_Mem\_08542)

(SRS\_Mem\_08542)

Type 4:

Type 1:

Type 2: -- Type 3:

Type 4:

 NvM\_CancelWriteAll(...) NvM\_ValidatedAll(...)

 NvM\_GetErrorStatus(...) NvM\_SetRamBlockStatus(...) NvM\_SetBlockLockStatus(...) NvM\_GetActiveService(...)

40 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

Note: The NvM\_WriteAll request can be aborted by calling NvM\_CancelWriteAll. In this case, the current block is processed completely but no further blocks are written

Hint: It shall be allowed to dequeue requests, if they became obsolete by completion

**[SWS\_NvM\_00570]** ⌈The preempted job shall subsequently be resumed / restarted by the NvM module. This behavior shall apply for single block requests as well as for

**[SWS\_NvM\_00379]** ⌈If priority based job processing is disabled via configuration, the NvM module shall not support immediate write jobs. In this case, the NvM module

**[SWS\_NvM\_00380]** ⌈The job queue length for multi block requests originating from

<span id="page-39-0"></span>**[SWS\_NvM\_00381]** ⌈The NvM module shall not interrupt jobs originating from the

Note: The only exception to the rule given in [\[SWS\\_NvM\\_00381,](#page-39-0) [SWS\\_NvM\\_00567\]](#page-39-1) is a write job with immediate priority which shall preempt the running read / write job [ [SWS\\_NvM\\_00182](#page-47-0) ]. The preempted job shall subsequently be resumed / restarted

<span id="page-39-1"></span>**[SWS\_NvM\_00567]** ⌈The NvM module shall not interrupt jobs originating from the

**[SWS\_NvM\_00568]** ⌈The NvM module shall rather queue read jobs that are requested during an ongoing NvM\_ReadAll request and executed them

**[SWS\_NvM\_00569]** ⌈The NvM module shall rather queue write jobs that are requested during an ongoing NvM\_WriteAll request and executed them

**[SWS\_NvM\_00725]** ⌈The NvM module shall rather queue write jobs that are requested during an ongoing NvM\_ReadAll request and executed them

**[SWS\_NvM\_00726]** ⌈The NvM module shall rather queue read jobs that are requested during an ongoing NvM\_WriteAll request and executed them

the NvM\_ReadAll and NvM\_WriteAll shall be one (only one job is queued). ⌋ ( )

processes all jobs in FCFS order. ⌋ ( )

NvM\_ReadAll request by other requests. ⌋ ( )

NvM\_WriteAll request by other requests. ⌋ ( )

by the NvM module.

subsequently. ⌋ ( )

subsequently. ⌋ ( )

subsequently. ⌋ ( )

subsequently. ⌋ ( )

[\[SWS\\_NvM\\_00238\]](#page-127-0).

of the regarding NVRAM block.

multi block requests. ⌋ ( )

41 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00383]** ⌈For each asynchronous request, a notification of the caller after

Hint: The NvM module's environment shall access the non-volatile memory via the NvM module only. It shall not be allowed for any module (except for the NvM module)

**[SWS\_NvM\_00038]** ⌈The NvM module only provides an implicit way of accessing blocks in the NVRAM and in the shared memory (RAM). This means, the NvM module copies one or more blocks from NVRAM to the RAM and the other way

**[SWS\_NvM\_00692]** ⌈The application accesses the RAM data directly, with respect

**[SWS\_NvM\_00385]** ⌈The NvM module shall queue all asynchronous "single block" read/write/control requests if the block with its specific ID is not already queued or

**[SWS\_NvM\_00386]** ⌈The NvM module shall accept multiple asynchronous "single

**[SWS\_NvM\_00155]** ⌈The highest priority request shall be fetched from the queues

<span id="page-40-2"></span>**[SWS\_NvM\_00040]** ⌈The NvM module shall implement implicit mechanisms for

Depending on implementation of the memory stack, callback routines provided

and/or invoked by the NvM module may be called in interrupt context.

consistency / integrity checks of data saved in NV memory [\[SWS\\_NvM\\_00165\]](#page-43-0). ⌋ ( )

Hint: The NvM module providing routines called in interrupt context has therefore to

<span id="page-40-3"></span>**[SWS\_NvM\_00085]** ⌈If there is no default ROM data available at configuration time

or no callback defined by NvMInitBlockCallback then the application shall be

**[SWS\_NvM\_00384]** ⌈The NvM module shall provide a callback interface

to access the non-volatile memory directly. ⌋ (SRS\_Mem\_08541)

<span id="page-40-0"></span>**7.2 General behavior**

[SWS\\_NvM\\_00113.](#page-139-0)

round. ⌋ ( )

<span id="page-40-1"></span>**7.2.1 Functional requirements**

completion of the job shall be a configurable option. ⌋ ( )

to given restrictions (e.g. synchronization). ⌋ ( )

currently in progress (multitasking restrictions). ⌋ ( )

make sure that their runtime is reasonably short.

responsible for providing the default initialization data.

block" requests as long as no queue overflow occurs. ⌋ ( )

by the NvM module and processed in a serialized order. ⌋ ( )

42 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

In this case, the application has to use NvM\_GetErrorStatus() to be able to distinguish [\[ECUC\\_NvM\\_00061\]](#page-171-1) between first initialization and corrupted data

able to detect corrupted RAM data by performing a checksum calculation.

able to detect invalid RAM data by testing the validity of a data within the

<span id="page-41-1"></span>**[SWS\_NvM\_00387]** ⌈During processing of NvM\_ReadAll, the NvM module shall be

<span id="page-41-2"></span>**[SWS\_NvM\_00226]** ⌈During processing of NvM\_ReadAll, the NvM module shall be

<span id="page-41-3"></span>**[SWS\_NvM\_00388]** ⌈During startup phase and normal operation of NvM\_ReadAll and if the NvM module has detected an unrecoverable error within the NV block, the NvM module shall copy default data (if configured) to the corresponding RAM block.

**[SWS\_NvM\_00332]** ⌈To make use of the OS services, the NvM module shall only use the BSW scheduler instead of directly making use of OS objects and/or related

**[SWS\_NvM\_00693]** ⌈NvM\_Init shall be invoked by the ECU state manager

<span id="page-41-4"></span>**[SWS\_NvM\_00091]** ⌈Due to strong constraints concerning the ECU startup time, the NvM\_Init request shall not contain the initialization of the configured NVRAM blocks.

**[SWS\_NvM\_00157]** ⌈The NvM\_Init request shall not be responsible to trigger the initialization of underlying drivers and memory hardware abstraction. This shall also

**[SWS\_NvM\_00158]** ⌈The initialization of the RAM data blocks shall be done by

NvM\_ReadAll shall be called exclusively by the ECU state manager if EcuM Fixed

be handled by the ECU state manager. ⌋ (SRS\_Mem\_00011)

another request, namely NvM\_ReadAll. ⌋ ( )

is used or by integration code if EcuM Flex is used.

[SWS\_NvM\_00083]. ⌋ ( )

[ECUC\_NvM\_00476]. ⌋ ( )

⌋ ( )

administrative block [ECUC\_NvM\_00476]. ⌋ ( )

OS services. ⌋ (SRS\_BSW\_00429)

**7.2.2.1 NVRAM manager startup**

<span id="page-41-0"></span>**7.2.2 Design notes**

exclusively. ⌋ ( )

⌋ ( )

43 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

asynchronous interface using a queuing mechanism. The NvM module shall process

**[SWS\_NvM\_00092]** ⌈The basic shutdown procedure shall be done by the request

**[SWS\_NvM\_00694]** ⌈Software components which use the NvM module shall be responsible for checking global error/status information resulting from the NvM

notification (configurable option NvM\_MultiBlockCallback [\[SWS\\_NvM\\_00028\]](#page-165-4)) to derive global error/status information resulting from startup. If polling is used, the end

Note 1: If callbacks are configured for each NVRAM block which is processed within NvM\_ReadAll, they can be used by the RTE to start e.g. SW-Cs at an early point of

Note 2: To ensure that the DEM is fully operational at an early point of time, i.e. its NV data is restored to RAM, DEM related NVRAM blocks should be configured to

**[SWS\_NvM\_00160]** ⌈The NvM module shall not store the currently used Dataset

Software components shall check the specific error/status of all blocks they are

responsible for by using NvM\_GetErrorStatus [\[SWS\\_NvM\\_00015\]](#page-82-0) with specific block

**[SWS\_NvM\_00695]** ⌈For all blocks of the block management type "NVRAM Dataset" [\[SWS\\_NvM\\_00006\]](#page-35-0) the software component shall be responsible to set the proper index position by NvM\_SetDataIndex [\[SWS\\_NvM\\_00014\]](#page-79-0). E.g. the current index position can be stored/maintained by the software component in a unique NVRAM block. To get the current index position of a "Dataset Block", the software component

NvM\_GetErrorStatus [\[SWS\\_NvM\\_00015\]](#page-82-0) (reserved block ID 0) or callback

of the NVRAM startup procedure shall be detected by the global error/status NVM\_REQ\_OK or NVM\_REQ\_NOT\_OK (during startup NVM\_REQ\_PENDING) [SWS\_NvM\_00083]. If callbacks are chosen for notification, software components shall be notified automatically if an assigned NVRAM block has been processed

module startup. The ECU state manager shall use polling by using

have a low ID to be processed first within NvM\_ReadAll. ⌋ ( )

IDs to determine the validity of the corresponding RAM blocks. ⌋ ( )

shall use the NvM\_GetDataIndex [\[SWS\\_NvM\\_00021\]](#page-80-0) API call. ⌋ ( )

Hint: NvM\_WriteAll shall be invoked by the ECU state manager. ⌋ ( )

**[SWS\_NvM\_00162]** ⌈The NvM module shall receive the requests via an

all requests serially depending on their priority. ⌋ (SRS\_Mem\_00013,

**7.2.2.3 (Quasi) parallel write access to the NvM module** 

index automatically in a persistent way.

**7.2.2.2 NVRAM manager shutdown**

NvM\_WriteAll [\[SWS\\_NvM\\_00018\]](#page-124-0).

SRS\_Mem\_00034)

[\[SWS\\_NvM\\_00281\]](#page-122-0).

time.

44 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**7.2.2.4 NVRAM block consistency check**

(SRS\_Mem\_08547, SRS\_Mem\_00030)

(SRS\_Mem\_08547, SRS\_Mem\_00129)

their data in a RAM block. ⌋ ( )

**7.2.2.5 Error recovery**

[\[SWS\\_NvM\\_00001\]](#page-33-1). ⌋ ( )

the RAM block with default values.⌋ ()

used.

**[SWS\_NvM\_00164]** ⌈The NvM module shall provide implicit techniques to check the

**[SWS\_NvM\_00571]** ⌈The data consistency check of a NVRAM block shall be done

<span id="page-43-0"></span>**[SWS\_NvM\_00165]** ⌈The implicit way of a data consistency check shall be provided by configurable options of the internal functions. The implicit consistency check shall be configurable for each NVRAM block and depends on the configurable parameters

by CRC recalculations of its corresponding NV block(s). ⌋ (SRS\_Mem\_08547)

NvMBlockUseCrc and NvMCalcRamBlockCrc [\[ECUC\\_NvM\\_00061\]](#page-171-1). ⌋

write data to the NVRAM block in case of CRC check is failed. ⌋ ( )

**[SWS\_NvM\_00724]** ⌈NvMBlockUseCrc should be enabled for NVRAM blocks where NvMWriteBlockOnce = TRUE. NvMBlockWriteProt should be disabled for NVRAM blocks where NvMWriteBlockOnce = TRUE, to enable the user to

**[SWS\_NvM\_00544]** ⌈Depending on the configurable parameters NvMBlockUseCrc and NvMCalcRamBlockCrc, NvM module shall allocate memory for the largest CRC

Hint: NvM users must not know anything about CRC memory (e.g. size, location) for

**[SWS\_NvM\_00047]** ⌈The NvM module shall provide techniques for error recovery.

**[SWS\_NvM\_00389]** ⌈The NvM module shall provide error recovery on read for every

**[SWS\_NvM\_00390]** ⌈ The NvM module shall provide error recovery on read for NVRAM blocks of block management type NVM\_BLOCK\_REDUNDANT by loading

**[SWS\_NvM\_00168]** ⌈ The NvM module shall provide error recovery on write by performing write retries regardless of the NVRAM block management type. ⌋ ()

The error recovery depends on the NVRAM block management type

kind of NVRAM block management type by loading of default values. ⌋ ( )

data consistency of NVRAM blocks [ECUC\_NvM\_00476], [\[SWS\\_NvM\\_00040\]](#page-40-2). ⌋

45 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00575]** ⌈The implicit recovery shall be provided during startup (part of NvM\_ReadAll) and NvM\_ReadBlock or NvM\_ReadPRAMBlock for each NVRAM

**[SWS\_NvM\_00169]** ⌈The NvM module shall provide read error recovery on startup

**[SWS\_NvM\_00171]** ⌈The NvM module shall provide implicit and explicit recovery

[\[SWS\\_NvM\\_00226](#page-41-2)[,SWS\\_NvM\\_00388\]](#page-41-3). ⌋ (SRS\_Mem\_08549, SRS\_Mem\_08010)

**[SWS\_NvM\_00172]** ⌈The data content of the corresponding NV block shall remain

**[SWS\_NvM\_00572]** ⌈The implicit recovery shall not be provided during startup (part of NvM\_ReadAll) and NvM\_ReadBlock or NvM\_ReadPRAMBlock for each NVRAM

**[SWS\_NvM\_00573]** ⌈The implicit recovery shall not be provided during startup (part of NvM\_ReadAll) and NvM\_ReadBlock or NvM\_ReadPRAMBlock for each NVRAM

The permanent RAM block or the content of the RAM mirror in the NvM

**[SWS\_NvM\_00574]** ⌈The implicit recovery shall not be provided during startup (part of NvM\_ReadAll) and NvM\_ReadBlock or NvM\_ReadPRAMBlock for each NVRAM

The permanent RAM block or the content of the RAM mirror in the NvM

The ROM block is configured (by the parameter NvMRomBlockDataAddress or

module ( in case of explicit synchronization) state is valid and CRC (data) is

The ROM block is configured (by the parameter NvMRomBlockDataAddress or

module ( in case of explicit synchronization) state is invalid and CRC (data) is

techniques to restore ROM data to its corresponding RAM block in case of

unrecoverable data inconsistency of a NV block [\[SWS\\_NvM\\_00387](#page-41-1)**,** 

**7.2.2.7 Implicit recovery of a RAM block with ROM default data**

unmodified during the implicit recovery. ⌋ (SRS\_Mem\_08010)

block when no ROM block is configured (by the parameter NvMRomBlockDataAddress or NvMInitBlockCallback). ⌋ ( )

the parameter NvMInitBlockCallback).

the parameter NvMInitBlockCallback).

Read attempt from NV success. ⌋ ( )

block for the following conditions:

consistent. ⌋ ( )

inconsistent.

block for the following conditions:

block for the following conditions:

for all NVRAM blocks with configured RAM block CRC in case of RAM block

**7.2.2.6 Recovery of a RAM block with ROM data**

revalidation failure. ⌋ ( )

The ROM block is configured (by the parameter NvMRomBlockDataAddress or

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

**[SWS\_NvM\_00175]** ⌈All asynchronous requests provided by the NvM module (except for NvM\_CancelWriteAll) shall indicate their result in the designated

the parameter NvMInitBlockCallback).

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

46 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

error/status field of the corresponding Administrative block [\[SWS\\_NvM\\_00000\]](#page-33-2). ⌋ ( )

47 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

<span id="page-46-1"></span>**[SWS\_NvM\_00176]** ⌈The optional configuration parameter NvMSingleBlockCallback configures the notification via callback on the termination of an asynchronous block

Note: In communication with application SW-C, the NvMSingleBlockCallback shall be

**[SWS\_NvM\_00393]** ⌈The NvM module shall use a separate variable to store the result of an asynchronous multi block request (NvM\_ReadAll, NvM\_WriteAll

**[SWS\_NvM\_00394]** ⌈The function NvM\_GetErrorStatus [\[SWS\\_NvM\\_00015\]](#page-82-0) shall

request (including NvM\_CancelWriteAll) [SWS\_NvM\_00083] in conjunction with a

return the most recent error/status information of an asynchronous multi block

**[SWS\_NvM\_00395]** ⌈The result of a multi block request shall represent only a

**[SWS\_NvM\_00396]** ⌈The multi block requests provided by the NvM module shall indicate their detailed error/status information in the designated error/status field of

<span id="page-46-2"></span>**[SWS\_NvM\_00179]** ⌈The optional configuration parameter NvMMultiBlockCallback configures the notification via callback on the termination of an asynchronous multi

**7.2.2.12 General handling of asynchronous requests/ job processing**

<span id="page-46-0"></span>**[SWS\_NvM\_00180]** ⌈Every time when CRC calculation is processed within a

request, the NvM module shall calculate the CRC in multiple steps if the referenced NVRAM block length exceeds the number of bytes configured by the parameter

**[SWS\_NvM\_00351]** ⌈For CRC calculation, the NvM module shall use initial values

**[SWS\_NvM\_00181]** ⌈Multiple concurrent single block requests shall be queueable. ⌋

request (except for NvM\_CancelWriteAll) [\[ECUC\\_NvM\\_00061\]](#page-171-1).

including NvM\_CancelWriteAll, NvM\_ValidateAll). ⌋ ( )

mapped to the Rte\_call\_<p>\_<o> API. ⌋ ( )

reserved block ID value of 0. ⌋ ( )

common error/status information. ⌋ ( )

each affected Administrative block. ⌋ ( )

block request [\[SWS\\_NvM\\_00028\]](#page-165-4). ⌋ ( )

which are published by the CRC module. ⌋ ( )

NvMCrcNumOfBytes. ⌋ ( )

( )

**7.2.2.11 Termination of a multi block request** 

48 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

<span id="page-47-0"></span>**[SWS\_NvM\_00182]** ⌈The NvM module shall interrupt asynchronous request/job

**[SWS\_NvM\_00184]** ⌈If the invocation of an asynchronous function on the NvM

module leads to a job queue overflow, the function shall return with E\_NOT\_OK. ⌋ ( )

**[SWS\_NvM\_00185]** ⌈On successful enqueuing a request, the NvM module shall set the request result of the corresponding NVRAM block to NVM\_REQ\_PENDING. ⌋ ( )

**[SWS\_NvM\_00270]** ⌈If the NvM module has successfully processed a job, it shall

The NvM module shall offer different kinds of write protection which shall be

configurable. Every kind of write protection is only related to the NV part of NVRAM block, i.e. the RAM block data can be modified but not be written to NV memory.

**[SWS\_NvM\_00577]** ⌈Enabling/Disabling of the write protection is not allowed using NvM\_SetBlockProtection function when the NvMWriteBlockOnce is TRUE regardless

of the value (True/False) configured for NvMBlockWriteProt. ⌋ (SRS\_Mem\_08009)

**[SWS\_NvM\_00326]** ⌈For all NVRAM blocks configured with NvMBlockWriteProt = TRUE, the NvM module shall enable a default write protection. ⌋ (SRS\_Mem\_08009)

**[SWS\_NvM\_00578]** ⌈The NvM module's environment can explicitly disable the write

**[SWS\_NvM\_00397]** ⌈For NVRAM blocks configured with NvMWriteBlockOnce ==

**[SWS\_NvM\_00398]** ⌈For NVRAM blocks configured with NvMWriteBlockOnce == TRUE, the NvM module shall not allow disabling the write protection explicitly using

TRUE [NVM072], the NvM module shall only write once to the associated NV

protection using the NvM\_SetBlockProtection function. ⌋ ( )

memory, i.e in case of a blank NV device. ⌋ (SRS\_Mem\_08015)

the NvM\_SetBlockProtection function.[SWS\_NvM\_00450] ⌋ ( )

**[SWS\_NvM\_00325]** ⌈Enabling/Disabling of the write protection is allowed using NvM\_SetBlockProtection function when the NvMWriteBlockOnce is FALSE regardless of the value (True/False) configured for NvMBlockWriteProt. ⌋

processing in favor of jobs with immediate priority (crash data). ⌋ ( )

return NVM\_REQ\_OK as request result. ⌋ ( )

**7.2.2.13 NVRAM block write protection**

(SRS\_Mem\_08009)

49 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00952]**⌈ For a block configured with MVM\_WRITE\_BLOCK\_ONCE (TRUE), NvM shall reject any Write/Erase/Invalidate request made prior to the first

This chapter shall give summarized information regarding the internal handling of NVRAM Manager status bits. Depending on different API calls, the influence on the status of RAM blocks shall be described in addition to the specification items located in chapter [8.1.3.](#page-77-4) The following figures depict the state transitions of RAM blocks.

Note: In case of a reset, the write protection flag of a block configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE), from the NvM Administrative block, is cleared. In order to reactivate the protection, the block must be read prior to a first Write/Erase/Invalidate request being processed, in order to set the write proctection only for a block that is valid and consistent. The first read request can be done either

as a single block request or as part of NvM\_ReadAll.

**7.2.2.14 Validation and modification of RAM block data**

read request.⌋ ()

Erase/Invalidate successful OR Read/ReadAll for block not successful OR Write/WriteAll for block not successful OR

RamBlockStatus == FALSE

Write/WriteAll ongoing for block OR Read/ReadAll gives default data OR RestoreBlockDefaults performed OR RamBlockStatus == TRUE

INVALID / CHANGED

constraints {it can never occur}

VALID / CHANGED

responsibilities must not ReadAll must WriteAll

constraints

{RAM != NV}

50 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00344]** ⌈ If the API for modifying the RAM block status has been

INVALID / UNCHANGED

UNINITIALIZED

NvM\_Init

Initial

Power-On Reset

Read/ReadAll for block successful OR Write/WriteAll for block successful

Erase/Invalidate successful OR Read/ReadAll for block not successful OR Write/WriteAll for block not successful OR

RamBlockStatus == FALSE

responsibilities must not WriteAll

State is preserved until at least one exit condition is met

Read/ReadAll for block successful OR Write/WriteAll for block successful

**Figure 11: RAM Block States**

<span id="page-49-0"></span>Since entering and preserving a state can be done based on multiple conditions and

placing them all in the above figure would make it difficult to understand, more detailed explanations are provided in the following subchapters. The INVALID / CHANGED state is not detailed as it can never be reached (as mentioned in the

After the Initialization the RAM Block is in state INVALID/UNCHANGED until it is updated via NvM\_ReadAll, which causes a transition to state VALID/UNCHANGED. In this state WriteAll is not allowed. This state is left, if the NvM\_SetRamBlockStatus is invoked. If there occurs a CRC error the RAM Block changes to state INVALID again, which than can be left via the implicit or explicit error recovery mechanisms. After error recovery the block is in state VALID/CHANGED as the content of the RAM

Write/WriteAll ongoing for block OR Read/ReadAll gives default data OR RestoreBlockDefaults performed OR RamBlockStatus == TRUE

VALID / UNCHANGED

responsibilities

may ReadAll must not WriteAll constraints

{RAM==NV}

figure above).

differs from the NVRAM content.

configured out (via NvMSetRamBlockStatusApi or

51 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

NvMBlockUseSetRamBlockStatus) the NvM module shall treat a RAM block or the RAM mirror in the NvM module (in case of explicit synchronization) as valid and modified when writing to it, i.e. during NvM\_WriteAll, the NvM module shall write

**[SWS\_NvM\_00345]** ⌈ If the API for modifying the RAM block status has been

NvMBlockUseSetRamBlockStatus) the NvM module shall treat a RAM block as invalid when reading it, i.e. during NvM\_ReadAll, the NvM module shall copy each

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

each permanent RAM block to NV memory. ⌋ (SRS\_Mem\_08550)

NVRAM block to RAM if configured accordingly. ⌋ (SRS\_Mem\_08550)

configured out (via NvMSetRamBlockStatusApi or

**7.2.2.14.1 The VALID / UNCHANGED state**

(SRS\_Mem\_08550)

52 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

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

53 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

<span id="page-52-2"></span>**7.2.2.15.2 Read requests (NvM\_ReadBlock or NvM\_ReadPRAMBlock)**

the current read failed and no default data

**and NVRAM manager**

and a proper synchronization is guaranteed.

operations (details see below).

NvM module

RAM block: The application and the NvM module.

the last successful operation on the block was an erase

<span id="page-52-0"></span>**7.2.2.15 Communication and implicit synchronization between application** 

To minimize locking/unlocking overhead or the use of other synchronization methods, the communication between applications and the NvM module must follow a strict sequence of steps which is described below. This ensures a reliable communication between applications and the NvM module and avoids data corruption in RAM blocks

This access model assumes that two parties are involved in communication with a

**[SWS\_NvM\_00697]** ⌈If several applications are using the same RAM block it is not the job of the NvM module to ensure the data integrity of the RAM block. In this case, the applications have to synchronize their accesses to the RAM block and have to guarantee that no unsuitable accesses to the RAM block take place during NVRAM

Especially if several applications are sharing a NVRAM block by using (different) temporary RAM blocks, synchronization between applications becomes more

<span id="page-52-1"></span>**7.2.2.15.1 Write requests (NvM\_WriteBlock or NvM\_WritePRAMBlock)**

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

4. An application can use polling to get the status of the request or can be

OR

54 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00699]** ⌈Applications have to adhere to the following rules during read request for implicit synchronization between application and NVRAM manager:

from the NvM module's side.

informed via a callback function.

from the NvM modules side.

informed via a callback function.

**7.2.2.15.4 Multi block read requests (NvM\_ReadAll)**

or by integration code if EcuM Flex is used at system startup.

**NvM\_RestorePRAMBlockDefaults)**

the NvM module.

manager:

startup.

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

This request may be triggered only by the ECU state manager if EcuM Fixed is used

This request fills all configured permanent RAM blocks with necessary data for

If the request fails or the request is handled only partially successful, the NVRAM-Manager signals this condition to the DEM and returns an error to the ECU state manager. The DEM and the ECU state manager have to decide about further measures that have to be taken. These steps are beyond the scope of the NvM module and are handled in the specifications of DEM and ECU state manager.

the ROM data for use by the application. ⌋ (SRS\_Mem\_08548)

NvM\_RestorePRAMBlockDefaults request which transfers control to the NvM

5. After completion of the NvM module operation, the RAM block is available with

55 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00704]** ⌈If there is a pending single-block operation for a NVRAM block, the application is not allowed to call any operation that modifies the administrative block, like NvM\_SetDataIndex, NvM\_SetBlockProtection, NvM\_SetRamBlockStatus,

**[SWS\_NvM\_00701]** ⌈Applications have to adhere to the following rules during multi block read requests for implicit synchronization between application and NVRAM

1. The ECU state manager can use polling to get the status of the request or can

2. During NvM\_ReadAll, a single block callback (if configured) will be invoked after having completely processed a NVRAM block. These callbacks enable

This request must only be triggered by the ECU state manager at shutdown of the system. This request writes the contents of all modified permanent RAM blocks to NV memory. By calling this request only during ECU shutdown, the ECU state manager can ensure that no SW component is able to modify data in the RAM blocks until the end of the operation. These measures are beyond the scope of the NvM module and

**[SWS\_NvM\_00702]** ⌈Applications have to adhere to the following rules during multi block write requests for implicit synchronization between application and NVRAM

1. The ECU state manager issues the NvM\_WriteAll request which transfers

This request cancels a pending NvM\_WriteAll request. This is an asynchronous

**[SWS\_NvM\_00703]** ⌈NvM\_CancelWriteAll request shall only be used by the ECU

For administrative purposes an administrative block is part of each configured

request and can be called to terminate a pending NvM\_WriteAll request.

2. The ECU state manager can use polling to get the status of the request or can

The ECU state manager issues the NvM\_ReadAll.

be informed via a callback function.

the RTE to start each SW-C individually. ⌋ ( )

**7.2.2.15.5 Multi block write requests (NvM\_WriteAll)**

are handled in the specifications of the ECU state manager.

be informed via a callback function. ⌋ ( )

**7.2.2.15.6 Cancel Operation (NvM\_CancelWriteAll)**

**7.2.2.15.7 Modification of administrative blocks**

control to the NvM module.

manager:

manager:

state manager. ⌋ ( )

NVRAM block (ref. to ch. [7.1.3.4\)](#page-30-2).

until the pending job has finished. ⌋ ( )

56 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00512]** ⌈The NvM module must not allocate a RAM mirror if no block is

**7.2.2.16 Normal and extended runtime preparation of NVRAM blocks**

of NVRAM blocks during start-up is specified in chapter [8.1.3.3.1.](#page-116-0)

during start-up, i.e. while processing the request NvM\_ReadAll().

block.

NvM module.

**and NVRAM manager**

Here is a short analysis of this mechanism:

NvMBlockUseSyncMechanism. ⌋ ( )

inconsistent state due to concurrent accesses.

owner of the NVRAM block from the NvM module's perspective.

configured to use the explicit synchronization mechanism. ⌋ ( )

This subchapter is supposed to provide a short summary of normal and extended runtime preparation of NVRAM blocks. The detailed behavior regarding the handling

Depending on the two configuration parameters NvMDynamicConfiguration and NvMResistantToChangedSw the NVRAM Manager shall behave in different ways

stored configuration ID (see **[SWS\\_NvM\\_00034](#page-188-1)**) and continue with the normal

If NvMDynamicConfiguration is set to FALSE, the NVRAM Manager shall ignore the

runtime preparation of NVRAM blocks. In this case the RAM block shall be checked for its validity. If the RAM block content is detected to be invalid the NV block shall be checked for its validity. A NV block which is detected to be valid shall be copied to its assigned RAM block. If an invalid NV Block is detected default data shall be loaded. If NvMDynamicConfiguration is set to TRUE and a configuration ID mismatch is detected, the extended runtime preparation shall be performed for those NVRAM blocks which are configured with NvMResistantToChangedSw(FALSE). In this case default data shall be loaded independent of the validity of an assigned RAM or NV

**7.2.2.17 Communication and explicit synchronization between application** 

 The advantage is that applications can control their data in a better way. They are responsible for copying consistent data to and from the NvM module's RAM mirror, so they know the point in time. The RAM block is never in an

 The drawbacks are the additional RAM which needs to have the same size as the largest NVRAM block that uses this mechanism and the necessity of an

additional copy between two RAM locations for every operation. This mechanism especially enables the sharing of NVRAM blocks by different applications, if there is a module that synchronizes these applications and is the

**[SWS\_NvM\_00511]** ⌈For every NVRAM block there shall be the possibility to configure the usage of an explicit synchronization mechanism by the parameter

In contrast to the implicit synchronization between the application and the NvM module (see section [7.2.2.15\)](#page-52-0) an optional (i.e. configurable) explicit synchronization mechanism is available. It is realized by a RAM mirror in the NvM module. The data is transferred by the application in both directions via callback routines, called by the

57 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00513]** ⌈The NvM module shall allocate only one RAM mirror if at least one block is configured to use the explicit synchronization mechanism. This RAM mirror must not exceed the size of the longest NVRAM block configured to use the

**[SWS\_NvM\_00514]** ⌈The NvM module shall use the internal mirror as buffer for all

NvMBlockUseSyncMechanism == TRUE. The buffer must not be used for the other

NvMWriteRamBlockToNvM in order to copy the data from the RAM block to the mirror for all NVRAM blocks with NvMBlockUseSyncMechanism == TRUE. This

NvMReadRamBlockFromNvM in order to copy the data from the mirror to the RAM block for all NVRAM blocks with NvMBlockUseSyncMechanism == TRUE. This

NvMReadRamBlockFromNvM return E\_NOT\_OK, then the NvM module shall retry the routine call NvMRepeatMirrorOperations times. Thereafter the single block read job shall set the block specific request result to NVM\_REQ\_NOT\_OK and shall report

**[SWS\_NvM\_00839]** ⌈ In the case the NvMReadRamBlockFromNvM routine returns

NvMWriteRamBlockToNvM return E\_NOT\_OK, then the NvM module shall retry the routine call NvMRepeatMirrorOperations times. Thereafter the single block write job shall set the block specific request result to NVM\_REQ\_NOT\_OK and shall report

**[SWS\_NvM\_00840]** ⌈ In the case the NvMWriteRamBlockToNvM routine returns E\_NOT\_OK, the NvM module shall retry the routine call in the next call of the

**[SWS\_NvM\_00837]** ⌈ During a multi block request (NvM\_WriteAll) if the routines NvMWriteRamBlockToNvM return E\_NOT\_OK, then the NvM module shall retry the routine call NvMRepeatMirrorOperations times. Thereafter the job of the function NvM\_WriteAll shall set the block specific request result to NVM\_REQ\_NOT\_OK and

E\_NOT\_OK, the NvM module shall retry the routine call in the next call of the

operations that read and write the RAM block of those NVRAM blocks with

**[SWS\_NvM\_00515]** ⌈The NvM module shall call the routine

routine must not be used for the other NVRAM blocks. ⌋ ( )

**[SWS\_NvM\_00516]** ⌈The NvM module shall call the routine

routine must not be used for the other NVRAM blocks. ⌋ ( )

**[SWS\_NvM\_00517]** ⌈During a single block request if the routines

**[SWS\_NvM\_00579]** ⌈During a single block request if the routines

explicit synchronization mechanism. ⌋ ( )

NVM\_E\_REQ\_FAILED to the DEM. ⌋ ( )

NVM\_E\_REQ\_FAILED to the DEM. ⌋ ( )

shall report NVM\_E\_REQ\_FAILED to the DEM.⌋ ()

NvM\_MainFunction.⌋ ()

NvM\_MainFunction.⌋ ()

NVRAM blocks. ⌋ ( )

58 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00706]** ⌈Applications have to adhere to the following rules during read request for explicit synchronization between application and NVRAM manager:

1.The application provides a RAM block that has to be filled with NVRAM data

2.The application issues the NvM\_ReadBlock or NvM\_ReadPRAMBlock request.

**[SWS\_NvM\_00838]** ⌈ During a multi block request (NvM\_ReadAll) if the routines NvMReadRamBlockFromNvM return E\_NOT\_OK, then the NvM module shall retry the routine call NvMRepeatMirrorOperations times. Thereafter the job of the function NvM\_ReadAll shall set the block specific request result to NVM\_REQ\_NOT\_OK and

**[SWS\_NvM\_00904]** ⌈If a block has explicit synchronization configured for it then it

must not have a permanent RAM image configured. ⌋ (SRS\_Mem\_08534)

The following two sections clarify the differences when using the explicit synchronization mechanism, compare to [7.2.2.15.1](#page-52-1) and [7.2.2.15.2.](#page-52-2)

**7.2.2.17.1 Write requests (NvM\_WriteBlock or NvM\_WritePRAMBlock)**

**[SWS\_NvM\_00705]** ⌈Applications have to adhere to the following rules during write request for explicit synchronization between application and NVRAM manager:

1. The application fills a RAM block with the data that has to be written by the

4. If the routine NvMWriteRamBlockToNvM is called by the NvM module, then the application has to provide a consistent copy of the RAM block to the

The application can use the return value E\_NOT\_OK in order to signal that

NvMRepeatMirrorOperations times and then postpones the request and

6. From now on the application can read and write the RAM block again. 7. An application can use polling to get the status of the request or can be

Note: The application may combine several write requests to different positions in one RAM block, if NvM\_WriteBlock or NvM\_WritePRAMBlock was requested, but not yet processed by the NvM module. The request was not processed, if the callback

**7.2.2.17.2 Read requests (NvM\_ReadBlock or NvM\_ReadPRAMBlock)**

2. The application issues the NvM\_WriteBlock or NvM\_WritePRAMBlock

3. The application might modify the RAM block until the routine NvMWriteRamBlockToNvM is called by the NvM module.

data was not consistent. The NvM module will accept this

5. Continuation only if data was copied to the NvM module:

informed via a callback routine asynchronously.

routine NvMWriteRamBlockToNvM was not called. ⌋ ( )

destination requested by the NvM module.

continues with its next request.

from the NvM module's side.

shall report NVM\_E\_REQ\_FAILED to the DEM. ⌋ ()

NvM module.

request.

59 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

4. Now the application finds the NV block values in the RAM block if the read

3.The application might modify the RAM block until the routine NvMReadRamBlockFromNvM is called by the NvM module.

5.Continuation only if data was copied from the NvM module: 6.Now the application finds the NV block values in the RAM block.

continues with its next request.

informed via a callback routine.

similarly to NvM\_ReadBlock. ⌋ ( )

startup.

Normal operation:

routine NvMReadRamBlockFromNvM was not called.

**7.2.2.17.3 Multi block read requests (NvM\_ReadAll)**

1. The ECU state manager issues the NvM\_ReadAll.

3. During NvM\_ReadAll job, if a synchronization callback

be informed via a callback function.

report the read operation as failed.

operation was successful.

4.If the routine NvMReadRamBlockFromNvM is called by the NvM module, then the application copy the data from the destination given by the NvM module to the RAM block.The application can use the return value E\_NOT\_OK in order

to signal that data was not copied. The NvM module will accept this NvMRepeatMirrorOperations times and then postpones the request and

7.The application can use polling to get the status of the request or can be

Note: The application may combine several read requests to different positions in one NV block, if NvM\_ReadBlock or NvM\_ReadPRAMBlock was requested, but not yet processed by the NvM module. The request was not processed, if the callback

Note: NvM\_RestoreBlockDefaults and NvM\_RestorePRAMBlockDefaults works

This request may be triggered only by the ECU state manager at system startup. This request fills all configured permanent RAM blocks with necessary data for

If the request fails or the request is handled only partially successful, the NVRAM-Manager signals this condition to the DEM and returns an error to the ECU state manager. The DEM and the ECU state manager have to decide about further measures that have to be taken. These steps are beyond the scope of the NvM module and are handled in the specifications of DEM and ECU state manager.

2. The ECU state manager can use polling to get the status of the request or can

(NvM\_ReadRamBlockFromNvm) is configured for a block it will be called by the NvM module. In this callback the application shall copy the data from the destination given by the NvM module to the RAM block.The application can use the return value E\_NOT\_OK in order to signal that data was not copied. The NvM module will accept this NvMRepeatMirrorOperations times and then

60 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

Block Header each time the block is written to NV memory. ⌋ (SRS\_Mem\_08555)

Note: NVRAM Manager stores the NV Block Header including the Static Block ID in the NV Block each time the block is written to NV memory. When a block is read, its

**[SWS\_NvM\_00523]** ⌈The NVRAM Manager shall store the Static Block ID field of the

Static Block ID is compared to the requested block ID. This permits to detect

5. During NvM\_ReadAll, a single block callback (if configured) will be invoked after having completely processed a NVRAM block. These callbacks enable

This request must only be triggered by the ECU state manager at shutdown of the system. This request writes the contents of all modified permanent RAM blocks to NV memory. By calling this request only during ECU shutdown, the ECU state manager can ensure that no SW component is able to modify data in the RAM blocks until the end of the operation. These measures are beyond the scope of the NvM module and

1. The ECU state manager issues the NvM\_WriteAll request which transfers

(NvM\_WriteRamBlockToNvM) is configured for a block it will be called by the NvM module. In this callback the application has to provide a consistent copy

The application can use the return value E\_NOT\_OK in order to signal that

NvMRepeatMirrorOperations times and then report the write operation as

4. The ECU state manager can use polling to get the status of the request or can

of the RAM block to the destination requested by the NvM module.

the RTE to start each SW-C individually.

**7.2.2.17.4 Multi block write requests (NvM\_WriteAll)**

are handled in the specifications of the ECU state manager.

2. During NvM\_WriteAll job, if a synchronization callback

data was not consistent. The NvM module will accept this

3. Now the application can read and write the RAM block again.

control to the NvM module.

be informed via a callback function.

hardware failures which cause a wrong block to be read.

**7.2.2.18 Static Block ID Check**

Normal operation:

failed.

61 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00527]** ⌈Comparison between original content in RAM Block and the block read back shall be performed in steps so that the number of bytes read and

**[SWS\_NvM\_00524]** ⌈ The NVRAM Manager shall check the Block Header each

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

SRS\_Mem\_08556)

operation from NV memory, a CRC error then one or more additional read attempts shall be made, as configured by NVM\_MAX\_NUM\_OF\_READ\_RETRIES, before

operation from NV memory, a CRC error then one or more additional read attempts shall be made, as configured by NVM\_MAX\_NUM\_OF\_READ\_RETRIES, before

operation from NV memory, a Static Block ID check then one or more additional read attempts shall be made, as configured by NVM\_MAX\_NUM\_OF\_READ\_RETRIES,

operation from NV memory, a Static Block ID check then one or more additional read attempts shall be made, as configured by NVM\_MAX\_NUM\_OF\_READ\_RETRIES,

When a RAM Block is written to NV memory the NV block shall be immediately read

back and compared with the original content in RAM Block if the behaviour is

compared is not greater than as specified by the configuration parameter

NVM\_WRITE\_VERIFICATION\_DATA\_SIZE. ⌋ (SRS\_Mem\_08554,

time the block is read from NV memory.⌋ ( SRS\_Mem\_08555)

NVM\_E\_WRONG\_BLOCK\_ID is reported to DEM. ⌋ ()

initiated.

are unique. ⌋ ( )

**7.2.2.19 Read Retry**

**[SWS\_NvM\_00525]** ⌈ If the Static Block ID check fails then the failure

62 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

BswM\_NvM\_CurrentJobMode() when it needs to inform the BswM about a multiblock

**[SWS\_NvM\_00528]** ⌈ If the original content in RAM Block is not the same as read back then the production code error NVM\_E\_VERIFY\_FAILED shall be reported to

**[SWS\_NvM\_00529]** ⌈ If the original content in RAM Block is not the same as read

**[SWS\_NvM\_00530]** ⌈If the read back operation fails then no read retries shall be

**[SWS\_NvM\_00897]** ⌈If the original content in RAM Block is not the same as read back, for the initial write attempt as well as for all the configured retries, then NvM

SRS\_Mem\_08554, SWS\_NvM\_08541, SRS\_Mem\_00030, SRS\_Mem\_08556)

In order to avoid unnecessary write operations in NV memory, if the NV data of a specific RAM Block was not updated during runtime, the NvM module offers a CRC based compare mechanism which can be applied while processing a write job.

**[SWS\_NvM\_00849]** ⌈The NvM module shall provide an option to skip writing of

**[SWS\_NvM\_00850]** ⌈For every NVRAM Block there shall be the possibility to configure the usage of the CRC based compare mechanism by the parameter

**[SWS\_NvM\_00851]** ⌈The NvM module shall provide the CRC based compare

functionality only for NVRAM blocks with the parameters NvMCalcRamBlockCrc and

NvMBlockUseCRCCompMechanism.⌋ (SRS\_Mem\_00136)

**[SWS\_NvM\_00745]** ⌈ The NvM shall use the BswM API

NvMBlockUseCrc set to true.⌋ (SRS\_Mem\_00136)

**7.2.2.22 NvM and BswM interaction**

request state change. ⌋ ( )

Note: In general, there is a risk that some changed content of an RAM Block leads to the same CRC as the initial content so that an update might be lost if this option is used. Therefore this option should be used only for blocks where this risk can be

unchanged data by implementing a CRC based compare mechanism.⌋

shall set as request result NVM\_REQ\_NOT\_OK. ⌋ (SRS\_Mem\_00017,

back then write retries shall be performed as specified in this document.⌋ (

DEM.⌋ ( SRS\_Mem\_08556)

performed. ⌋ ( )

(SRS\_Mem\_00136)

tolerated.

SRS\_Mem\_08554, SRS\_Mem\_08556)

**7.2.2.21 Comparing NV data in NvM**

63 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00950]** ⌈ If NvMBswMMultiBlockJobStatusInformation is true, the NvM

BswM\_NvM\_CurrentBlockMode() when it needs to inform the BswM about a single

**[SWS\_NvM\_00888]** ⌈If NvMBswMMultiBlockJobStatusInformation is true, when NvM accepts a multiblock operation the NvM shall inform the BswM about the accepted multiblock operation as being pending, by calling the BswM\_NvM\_CurrentJobMode

(SRS\_MEM\_00020, SRS\_MEM\_00136, SRS\_MEM\_08535, SRS\_MEM\_08533)

**[SWS\_NvM\_00889]** ⌈If NvMBswMMultiBlockJobStatusInformation is true, when a multiblock operation finishes or is canceled the NvM shall inform the BswM about the result of the multiblock operation, by calling the BswM\_NvM\_CurrentJobMode with

the related service ID and, as mode, the outcome of the multiblock operation. ⌋ (SRS\_MEM\_00020, SRS\_MEM\_00136, SRS\_MEM\_08535, SRS\_MEM\_08533)

**[SWS\_NvM\_00890]** ⌈If NvMBswMBlockStatusInformation is true, when NvM accepts a single block operation the NvM shall inform the BswM about the accepted single block operation as being pending, by calling the BswM\_NvM\_CurrentBlockMode with

the related Block ID and, as mode, NVM\_REQ\_PENDING.⌋ (SRS\_MEM\_00125,

**[SWS\_NvM\_00891]** ⌈If NvMBswMBlockStatusInformation is true, when a single block operation finishes or is canceled the NvM shall inform the BswM about the result of the single block operation, by calling the BswM\_NvM\_CurrentBlockMode with the related Block ID and, as mode, the outcome of the singleblock operation. ⌋

**[SWS\_NvM\_00892]** ⌈If NvMBswMBlockStatusInformation is true and NvM has a multiblock operation ongoing, for each block processed due to the multiblock

operation, NvM shall inform the BswM when it starts to process the block, as being pending, by calling the BswM\_NvM\_CurrentBlockMode with the related Block ID and,

**[SWS\_NvM\_00949]** ⌈ If NvMBswMBlockStatusInformation is true and NvM has a multiblock operation ongoing, for each block processed due to the multiblock

operation, NvM shall inform the BswM about the result of the processing of the block when the block is finished processing, by calling the BswM\_NvM\_CurrentBlockMode with the related Block ID and, as mode, the outcome of the singleblock operation. ⌋

as mode, NVM\_REQ\_PENDING. ⌋ (SRS\_MEM\_00125, SRS\_MEM\_00020)

shall not call the configured multiblock callback. ⌋ ( )

SRS\_MEM\_00020)

(SRS\_MEM\_00125, SRS\_MEM\_00020)

(SRS\_MEM\_00125, SRS\_MEM\_00020)

**[SWS\_NvM\_00746]** ⌈ The NvM shall use the BswM API

block request acceptance (as being pending) and result. ⌋ ( )

with the related service ID and, as mode, NVM\_REQ\_PENDING. ⌋

64 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**7.2.2.23 NvM behaviour in case of Block locked** 

be accessible via RTE.

**7.2.2.23.1 Use Case**

**7.2.2.23.2 Usage (by DCM):**

procedure before).

The NvM\_SetBlockLockStatus API service shall only be usable by BSW

NvM\_InvalidateNvBlock, NvM\_EraseNvBlock, shall be rejected. ⌋ ( )

by NvM\_SetRamBlockStatus, nor by NvM\_SetBlockProtection. ⌋ ( )

permanent RAM block's data during shut-down (NvM\_WriteAll).

4. On success (NVM\_REQ\_OK), the DCM issues

NvM\_SetBlockLockStatus(<BlockId>, TRUE).

Components, it is not published as Service in the SWC-Description. Thus it will not

**[SWS\_NvM\_00751]** ⌈ If the API was called with parameter Locked as TRUE, the NVM shall guarantee that The NV contents associated to the NVRAM block identified by BlockId, will not be modified by any request. The Block shall be skipped during NvM\_WriteAll, other requests, that are NvM\_WriteBlock, NvM\_WritePRAMBlock,

**[SWS\_NvM\_00752]** ⌈ If the API was called with parameter Locked as TRUE, the NVM shall guarantee that at next start-up, during processing of NvM\_ReadBlock or NvM\_ReadPRAMBlock, this NVRAM block shall be loaded from NV memory. ⌋ ( )

**[SWS\_NvM\_00753]** ⌈If the Locked parameter got the value FALSE, the NVM shall guarantee normal processing of this NVRAM block as specified by AUTOSAR. ⌋ ( )

**[SWS\_NvM\_00754]** ⌈The setting made using this service shall not be changeable

Save new Data for an NVRAM block via diagnostic services into NV memory. These data shall be made available to the SW-C(s) with next ECU start-up, i.e. they shall neither be overwritten by a request originating from an SW-C, nor be overwritten with

1. DCM requests NvM\_SetBlockLockStatus(<BlockId>, FALSE), in order

3. DCM polls for completion of write request (using NvM\_GetErrorStatus())

to re-enable writing to this block. (It might be locked by executing this

2. DCM requests NvM\_WriteBlock(<blockId>, <DataBuffer>)

65 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

<span id="page-64-0"></span>**7.3 Error Clasification**

<span id="page-64-1"></span>**7.3.1 Development Errors**

**[SWS\_NvM\_00023]** ⌈The Development errors

- NVM\_E\_PARAM\_BLOCK\_TYPE (0x0B) - NVM\_E\_PARAM\_BLOCK\_DATA\_IDX(0x0C)

- NVM\_E\_BLOCK\_WITHOUT\_DEFAULTS (0x11)

shall be detectable by the NvM module when API requests are called with wrong parameters, depending on whether the build version mode is development mode. ⌋ (SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_00406, SRS\_BSW\_00337,

**[SWS\_NvM\_00586]** ⌈The Development error NVM\_E\_NOT\_INITIALIZED (0x14) shall be detectable by the NvM module when NVRAM manager is still not initialized,

**[SWS\_NvM\_00587]** ⌈The Development error NVM\_E\_BLOCK\_PENDING (0x15) shall be detectable by the NvM module when API read/write/control request failed

**[SWS\_NvM\_00590]** ⌈The development error NVM\_E\_BLOCK\_CONFIG (0x18) shall be detectable by the NvM module when the service is not possible with this block configuration, depending on whether the build version mode is development mode. ⌋

**[SWS\_NvM\_00747]** ⌈The development error NVM\_E\_BLOCK\_LOCKED (0x19) shall

NvM\_RestoreBlockDeafults or NvM\_RestorePRAMBlockDefaults is called for a valid block ID that has no default data and no NvMInitBlockCallback configured for it. ⌋ ( )

NVM\_E\_WRITE\_ONCE\_STATUS\_UNKNOWN (0x1A) shall be detectable by the

MVM\_WRITE\_BLOCK\_ONCE (TRUE), prior to the first read request made for that block, depending on whether the build version mode is development mode. ⌋ ()

NvM module when a Write/Erase/Invalidate is made for a block with

be detectable by the NvM module when API write request failed for this block because RAM block is locked, depending on whether the build version mode is

**[SWS\_NvM\_00887]** ⌈The NVM\_E\_BLOCK\_WITHOUT\_DEFAULTS (0x11) development error shall be detectable by the NvM module when either the

depending on whether the build version mode is development mode. ⌋ ( )

because a block with the same ID is already listed or currently in progress, depending on whether the build version mode is development mode. ⌋ ( )

- NVM\_E\_PARAM\_BLOCK\_ID (0x0A)

- NVM\_E\_PARAM\_ADDRESS (0x0D)

- NVM\_E\_PARAM\_POINTER (0x0F)

SRS\_BSW\_00327, SRS\_BSW\_00331)

( )

development mode. ⌋ ( )

**[SWS\_NvM\_00953]** ⌈ The development error

- NVM\_E\_PARAM\_DATA (0x0E)

66 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

<span id="page-65-0"></span>**7.3.2 Runtime Errors**

NvM queue is full so the request cannot be queued, be it either

queue is full. ⌋ (SRS\_Mem\_00038)

*Type of error Related error code Value [hex]*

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

NVM\_E\_QUEUE\_FULL 0xA0

**[SWS\_NvM\_00948]** ⌈ The run-time error NVM\_E\_QUEUE\_FULL shall be reported to Det, by the NvM module, each time a request cannot be queued because the related

**[SWS\_NvM\_00947]**

standard or immediate.

<span id="page-65-1"></span>**7.3.3 Transient faults**

There are no transient faults.

<span id="page-65-2"></span>**7.3.4 Production Errors**

**[SWS\_NvM\_00835]**⌈

*Detection Criteria:*

⌋ ( )

*Secondary Parameters:*

*Monitor Frequency* continous

**7.3.4.1 NVM\_E\_HARDWARE**

*Error Name:* NVM\_E\_HARDWARE

*[hex]*

by DEM

by DEM

by DEM

by DEM

by DEM

by DEM

67 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

request, if encountering an error situation, shall report the corresponding production

<span id="page-66-0"></span>**7.3.5 Extended Production Errors**

The processing of the read service detects an

There is a loss of redundancy for a block of

mode is in production mode. ⌋ ( )

)

error.⌋()

There is a write attempt to a NVRAM block with

whether the build version mode is in production mode. ⌋ ( )

the build version mode is in production mode. ⌋ ( )

**[SWS\_NvM\_00595]** ⌈The extended production error

attempt to a NVRAM block with write protection occurs. ⌋ ( )

*Type or error Related error code Value* 

inconsistency NVM\_E\_INTEGRITY\_FAILED Assigned

The processing of the service fails NVM\_E\_REQ\_FAILED Assigned

The Static Block ID check during read failed NVM\_E\_WRONG\_BLOCK\_ID Assigned

The write verification failed NVM\_E\_VERIFY\_FAILED Assigned

redundant type NVM\_E\_LOSS\_OF\_REDUNDANCY Assigned

write protection NVM\_E\_WRITE\_PROTECTED Assigned

**[SWS\_NvM\_00591]** ⌈The extended production error NVM\_E\_INTEGRITY\_FAILED (value assigned by DEM, see container NvmDemEventParameterRefs) shall be detectable by the NvM module when API request integrity failed, depending on

**[SWS\_NvM\_00592]** ⌈The extended production error NVM\_E\_REQ\_FAILED (value assigned by DEM, see container NvmDemEventParameterRefs) shall be detectable by the NvM module when API request failed, depending on whether the build version

**[SWS\_NvM\_00593]** ⌈The extended production error NVM\_E\_WRONG\_BLOCK\_ID (value assigned by DEM, see container NvmDemEventParameterRefs) shall be detectable by the NvM module when Static Block ID check failed, depending on whether the build version mode is in production mode. ⌋ (SRS\_Mem\_08555)

**[SWS\_NvM\_00594]** ⌈The extended production error NVM\_E\_VERIFY\_FAILED (value assigned by DEM, see container NvmDemEventParameterRefs) shall be detectable by the NvM module when write Verification failed, depending on whether

NVM\_E\_LOSS\_OF\_REDUNDANCY (value assigned by DEM, see container

NvmDemEventParameterRefs) shall be detectable by the NvM module when loss of redundancy, depending on whether the build version mode is in production mode. ⌋ (

**[SWS\_NvM\_00723]** ⌈The extended production error NVM\_E\_WRITE\_PROTECTED

(value assigned by DEM) shall be detectable by the NvM module when a write

**[SWS\_NvM\_00871]** ⌈Each time a request is made to the NvM, the job of that

68 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

the point of view of the underlying layer (request result is MEMIF\_JOB\_OK). ⌋()

**7.3.5.1 NVM\_E\_INTEGRITY\_FAILED**

*Secondary Parameters:*

operation.⌋()

*Monitor Frequency* continous

**7.3.5.2 NVM\_E\_REQ\_FAILED**

*Secondary Parameters:*

memory stack module.⌋()

*Monitor Frequency* continous

*Error Name:* NVM\_E\_REQ\_FAILED

*Error Name:* NVM\_E\_INTEGRITY\_FAILED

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

69 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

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

70 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00878]** ⌈Pass condition: when requirement SWS\_NvM\_00870 does not apply, meaning that the write request is not made for a block with the write protection

*Error Name:* NVM\_E\_LOSS\_OF\_REDUNDANCY *Short Description:* A redundant block has lost the redundancy.

*Detection Criteria:* Fail See SWS\_NvM\_00868

block.

*Secondary Parameters:*

REDUNDANT block.⌋()

*Monitor Frequency* continous

block has lost its redundancy.⌋()

**7.3.5.6 NVM\_E\_WRITE\_PROTECTED**

*Monitor Frequency* continous

active.⌋()

active.⌋()

*Error Name:* NVM\_E\_WRITE\_PROTECTED

*Detection Criteria:* Fail See: SWS\_NvM\_00870

*Short Description:* A write is requested for a write protected block.

NvM will report this fault.

*Long Description:* A redundant block has the same contents written in two different block

Pass See SWS\_NvM\_00876

*Time Required:* Not applicable. There is no timeout monitoring or constraint for NvM.

**[SWS\_NvM\_00868]** ⌈Fail condition: NVM\_E\_LOSS\_OF\_REDUNDANCY is reported by the NvM module if the reading performed over a REDUNDANT block indicates the

**Note:** The loss of redundancy is detected if the reading of the first instance of the block fails

**[SWS\_NvM\_00876]** ⌈Pass condition: when requirement SWS\_NvM\_00868 does not

*Long Description:* If a block has the write protection active (either configured or set by

detect this and report the fault to Dem.

Pass See: SWS\_NvM\_00878 *Secondary Parameters:* The condition under which the FAIL or PASS detection is active: check is performed for each write request. *Time Required:* Not applicable. There is no timeout monitoring or constraint for NvM.

**[SWS\_NvM\_00870]** ⌈The production error NVM\_E\_WRITE\_PROTECTED is reported by NvM if a write request is made for a block that has the write protection

explicit request) and a write request is made for the block, NvM will

and the reading of the second instance of the block is finished successfully.

apply, meaning that the NvM did not detect the loss of redundancy for a

instances – hence the redundancy. If the contents are different, if the first instance becomes corrupted or if the first instance cannot be read then

checks are performed whenever a reading is requested for a redundant

The condition under which the FAIL or PASS detection is active:

71 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

NVM\_E\_PARAM\_BLOCK\_ID when the passed BlockID is out of range. ⌋ ( )

**[SWS\_NvM\_00027]** ⌈If development error detection is enabled for NvM module, the function NvM\_SetDataIndex shall report the DET error NVM\_E\_NOT\_INITIALIZED

**[SWS\_NvM\_00598]** ⌈If development error detection is enabled for NvM module, the function NvM\_SetDataIndex shall report the DET error NVM\_E\_BLOCK\_PENDING

**[SWS\_NvM\_00599]** ⌈If development error detection is enabled for NvM module, the

NVM\_E\_PARAM\_BLOCK\_DATA\_IDX when DataIndex parameter exceeds the total

**[SWS\_NvM\_00601]** ⌈If development error detection is enabled for NvM module, the function NvM\_SetDataIndex shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

**[SWS\_NvM\_00602]** ⌈If development error detection is enabled for NvM module, the function NvM\_GetDataIndex shall report the DET error NVM\_E\_NOT\_INITIALIZED

**[SWS\_NvM\_00604]** ⌈If development error detection is enabled for NvM module, the function NvM\_GetDataIndex shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

**[SWS\_NvM\_00605]** ⌈If development error detection is enabled for NvM module, the function NvM\_GetDataIndex shall report the DET error NVM\_E\_PARAM\_DATA

**[SWS\_NvM\_00606]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00607]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00608]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00609]** ⌈If development error detection is enabled for NvM module, the

NVM\_E\_BLOCK\_PENDING when NVRAM block identifier is already queued or

when a NULL pointer is passed via the parameter DataIndexPtr. ⌋ ( )

function NvM\_SetBlockProtection shall report the DET error NVM\_E\_NOT\_INITIALIZED when NVM is not yet initialized. ⌋ ( )

function NvM\_SetBlockProtection shall report the DET error

function NvM\_SetBlockProtection shall report the DET error

function NvM\_SetBlockProtection shall report the DET error

NVM\_E\_BLOCK\_CONFIG when the NVRAM block is configured with

when NVM is not yet initialized. ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_00406, SRS\_BSW\_00327, SRS\_BSW\_00331)

when NVRAM block identifier is already queued or currently in progress. ⌋ ( )

number of configured datasets **[\[SWS\\_NvM\\_00444,](#page-35-1) [\[SWS\\_NvM\\_00445](#page-35-2)**. ⌋ ( )

function NvM\_SetDataIndex shall report the DET error

when the passed BlockID is out of range. ⌋ ( )

when the passed BlockID is out of range. ⌋ ( )

when NVM not yet initialized. ⌋ ( )

currently in progress. ⌋ ( )

NvMWriteBlockOnce = TRUE. ⌋ ( )

<span id="page-70-0"></span>**7.4 Error detection**

72 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00759]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00610]** ⌈If development error detection is enabled for NvM module, the function NvM\_GetErrorStatus shall report the DET error NVM\_E\_NOT\_INITIALIZED

**[SWS\_NvM\_00611]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00612]** ⌈If development error detection is enabled for NvM module, the function NvM\_GetErrorStatus shall report the DET error NVM\_E\_PARAM\_DATA

**[SWS\_NvM\_00613]** ⌈If development error detection is enabled for NvM module, the function NvM\_GetVersionInfo shall report the DET error NVM\_E\_PARAM\_POINTER

**[SWS\_NvM\_00614]** ⌈If development error detection is enabled for NvM module, the function NvM\_ReadBlock shall report the DET error NVM\_E\_NOT\_INITIALIZED

**[SWS\_NvM\_00615]** ⌈If development error detection is enabled for NvM module, the function NvM\_ReadBlock shall report the DET error NVM\_E\_BLOCK\_PENDING when NVRAM block identifier is already queued or currently in progress. ⌋ ( )

**[SWS\_NvM\_00616]** ⌈If development error detection is enabled for NvM module, the function NvM\_ReadBlock shall report the DET error NVM\_E\_PARAM\_ADDRESS when no permanent RAM block and no explicit synchronization are configured and a

**[SWS\_NvM\_00618]** ⌈If development error detection is enabled for NvM module, the function NvM\_ReadBlock shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

**[SWS\_NvM\_00823]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00824]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00825]** ⌈If development error detection is enabled for NvM module, the

NVM\_E\_BLOCK\_PENDING when NVRAM block identifier is already queued or

NVM\_E\_PARAM\_ADDRESS when no permanent RAM block and no explicit

NVM\_E\_PARAM\_BLOCK\_ID when the passed BlockID is out of range. ⌋ ( )

when a NULL pointer is passed via the parameter RequestResultPtr. ⌋ ( )

when a NULL pointer is passed via the parameter versioninfo. ⌋ ( )

NULL pointer is passed via the parameter NvM\_DstPtr. ⌋ ( )

function NvM\_ReadPRAMBlock shall report the DET error

function NvM\_ReadPRAMBlock shall report the DET error

function NvM\_ReadPRAMBlock shall report the DET error

NVM\_E\_NOT\_INITIALIZED when NVM is not yet initialized. ⌋ ( )

when the passed BlockID is out of range. ⌋ ( )

currently in progress. ⌋ ( )

function NvM\_SetBlockProtection shall report the DET error NVM\_E\_BLOCK\_LOCKED when the block is locked. ⌋ ( )

function NvM\_GetErrorStatus shall report the DET error

when NVM is not yet initialized. ⌋ ( )

when NVM is not yet initialized. ⌋ ( )

73 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

synchronization are configured, for the received block ID. ⌋ (SRS\_Mem\_00016,

NVM\_E\_PARAM\_BLOCK\_ID when the passed BlockID is out of range. ⌋ ( )

function NvM\_ReadPRAMBlock shall report the DET error

**[SWS\_NvM\_00826]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00619]** ⌈If development error detection is enabled for NvM module, the function NvM\_WriteBlock shall report the DET error NVM\_E\_NOT\_INITIALIZED

**[SWS\_NvM\_00620]** ⌈If development error detection is enabled for NvM module, the function NvM\_WriteBlock shall report the DET error NVM\_E\_BLOCK\_PENDING when NVRAM block identifier is already queued or currently in progress. ⌋ ( )

**[SWS\_NvM\_00622]** ⌈If development error detection is enabled for NvM module, the function NvM\_WriteBlock shall report the DET error NVM\_E\_PARAM\_ADDRESS when no permanent RAM block and no explicit synchronization are configured and a

**[SWS\_NvM\_00624]** ⌈If development error detection is enabled for NvM module, the function NvM\_WriteBlock shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

**[SWS\_NvM\_00748]** ⌈If development error detection is enabled for NvM module, the function NvM\_WriteBlock shall report the DET error NVM\_E\_BLOCK\_LOCKED when the block is locked. ⌋ (SRS\_Mem\_08541, SRS\_Mem\_00127, SRS\_Mem\_00038)

**[SWS\_NvM\_00827]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00828]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00893]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00829]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00830]** ⌈If development error detection is enabled for NvM module, the

NVM\_E\_BLOCK\_PENDING when NVRAM block identifier is already queued or

NVM\_E\_PARAM\_ADDRESS when no permanent RAM block and no explicit synchronization are configured. ⌋ (SRS\_Mem\_00018, SRS\_Mem\_08548)

NVM\_E\_PARAM\_BLOCK\_ID when the passed BlockID is out of range. ⌋ ( )

NULL pointer is passed via the parameter NvM\_SrcPtr. ⌋ (SRS\_Mem\_00017,

SRS\_Mem\_00038)

SRS\_Mem\_08541)

currently in progress. ⌋ ( )

when NVM not yet initialized. ⌋ ( )

when the passed BlockID is out of range. ⌋ ( )

function NvM\_WritePRAMBlock shall report the DET error NVM\_E\_NOT\_INITIALIZED when NVM not yet initialized. ⌋ ( )

function NvM\_WritePRAMBlock shall report the DET error

function NvM\_WritePRAMBlock shall report the DET error

function NvM\_WritePRAMBlock shall report the DET error

function NvM\_WritePRAMBlock shall report the DET error NVM\_E\_BLOCK\_LOCKED when the block is locked. ⌋ ( )

74 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00625]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00626]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00894]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00629]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00630]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00831]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00832]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00834]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00631]** ⌈If development error detection is enabled for NvM module, the function NvM\_EraseNvBlock shall report the DET error NVM\_E\_NOT\_INITIALIZED

**[SWS\_NvM\_00632]** ⌈If development error detection is enabled for NvM module, the function NvM\_EraseNvBlock shall report the DET error NVM\_E\_BLOCK\_PENDING when the NVRAM block identifier is already queued or currently in progress. ⌋ ( )

**[SWS\_NvM\_00635]** ⌈If development error detection is enabled for NvM module, the function NvM\_EraseNvBlock shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

NVM\_E\_BLOCK\_PENDING when NVRAM block identifier is already queued or

NVM\_E\_BLOCK\_PENDING when NVRAM block identifier is already queued or

NVM\_E\_PARAM\_ADDRESS when no permanent RAM block and no explicit synchronization are configured. ⌋ (SRS\_Mem\_00018, SRS\_Mem\_08548)

NVM\_E\_PARAM\_ADDRESS when no permanent RAM block and no explicit synchronization are configured and a NULL pointer is passed via the parameter

NVM\_E\_PARAM\_BLOCK\_ID when the passed BlockID is out of range. ⌋ ( )

function NvM\_RestorePRAMBlockDefaults shall report the DET error

function NvM\_RestorePRAMBlockDefaults shall report the DET error

function NvM\_RestorePRAMBlockDefaults shall report the DET error

NVM\_E\_PARAM\_BLOCK\_ID when the passed BlockID is out of range. ⌋ ( )

function NvM\_RestoreBlockDefaults shall report the DET error NVM\_E\_NOT\_INITIALIZED when NVM is not yet initialized. ⌋ ( )

function NvM\_RestoreBlockDefaults shall report the DET error

function NvM\_RestoreBlockDefaults shall report the DET error

function NvM\_RestoreBlockDefaults shall report the DET error

NVM\_E\_NOT\_INITIALIZED when NVM is not yet initialized. ⌋ ( )

NvM\_DstPtr. ⌋ (SRS\_Mem\_00016, SRS\_Mem\_08548)

function NvM\_RestorePRAMBlockDefaults shall report the DET error

currently in progress. ⌋ ( )

currently in progress. ⌋ ( )

when the NVM is not yet initialized. ⌋ ( )

when the passed BlockID is out of range. ⌋ ( )

75 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00636]** ⌈If development error detection is enabled for NvM module, the function NvM\_EraseNvBlock shall report the DET error NVM\_E\_BLOCK\_CONFIG

**[SWS\_NvM\_00757]** ⌈If development error detection is enabled for NvM module, the function NvM\_EraseNvBlock shall report the DET error NVM\_E\_BLOCK\_LOCKED

**[SWS\_NvM\_00637]** ⌈If development error detection is enabled for NvM module, the function NvM\_CancelWriteAll shall report the DET error NVM\_E\_NOT\_INITIALIZED

**[SWS\_NvM\_00638]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00639]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00642]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00756]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00643]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00644]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00645]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00758]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00646]** ⌈If development error detection is enabled for NvM module, the function NvM\_ReadAll shall report the DET error NVM\_E\_NOT\_INITIALIZED when

NVM\_E\_BLOCK\_PENDING when NVRAM block identifier is already queued or

NVM\_E\_PARAM\_BLOCK\_ID when the passed BlockID is out of range. ⌋ ( )

NVM\_E\_BLOCK\_PENDING when NVRAM block identifier is already queued or

NVM\_E\_PARAM\_BLOCK\_ID when the passed BlockID is out of range. ⌋ ( )

when the NVRAM block has not immediate priority. ⌋ ( )

function NvM\_InvalidateNvBlock shall report the DET error NVM\_E\_NOT\_INITIALIZED when NVM is not yet initialized. ⌋ ( )

function NvM\_InvalidateNvBlock shall report the DET error

function NvM\_InvalidateNvBlock shall report the DET error

function NvM\_InvalidateNvBlock shall report the DET error NVM\_E\_BLOCK\_LOCKED when the block is locked.⌋ ( )

function NvM\_SetRamBlockStatus shall report the DET error NVM\_E\_NOT\_INITIALIZED when NVM not yet initialized. ⌋ ( )

function NvM\_SetRamBlockStatus shall report the DET error

function NvM\_SetRamBlockStatus shall report the DET error

function NvM\_SetRamBlockStatus shall report the DET error NVM\_E\_BLOCK\_LOCKED when the block is locked.⌋ ( )

when the block is locked. ⌋ ( )

currently in progress. ⌋ ( )

currently in progress. ⌋ ( )

NVM is not yet initialized. ⌋ ( )

when NVM is not yet initialized. ⌋ ( )

76 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

NVM\_E\_WRITE\_ONCE\_STATUS\_UNKNOWN when the processing of a block

**[SWS\_NvM\_00647]** ⌈If development error detection is enabled for NvM module, the function NvM\_WriteAll shall report the DET error NVM\_E\_NOT\_INITIALIZED when

**[SWS\_NvM\_00648]** ⌈If development error detection is enabled for NvM module, the function NvM\_CancelJobs shall report the DET error NVM\_E\_NOT\_INITIALIZED

**[SWS\_NvM\_00649]** ⌈If development error detection is enabled for NvM module, the function NvM\_CancelJobs shall report the DET error NVM\_E\_PARAM\_BLOCK\_ID

**[SWS\_NvM\_00728]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00729]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00730]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00731]** ⌈If development error detection is enabled for NvM module, the

**[SWS\_NvM\_00863]** ⌈If development error detection is enabled for NvM module, the function NvM\_ValidateAll shall report the DET error NVM\_E\_NOT\_INITIALIZED

**[SWS\_NvM\_00954]** ⌈ If development error detection is enabled for NvM module, the

NVM\_E\_WRITE\_ONCE\_STATUS\_UNKNOWN when a write request is made for a block configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE) for which no read

**[SWS\_NvM\_00955]** ⌈ If development error detection is enabled for NvM module, the

NVM\_E\_WRITE\_ONCE\_STATUS\_UNKNOWN when a write request is made for a block configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE) for which no read

**[SWS\_NvM\_00956]** ⌈ If development error detection is enabled for NvM module, the

NVM\_E\_BLOCK\_PENDING when NVRAM block identifier is already queued or

NVM is not yet initialized. ⌋ ( )

currently in progress. ⌋ ( )

NvMWriteBlockOnce = TRUE. ⌋ ( )

request was made prior to this. ⌋ ()

request was made prior to this. ⌋ ()

when NVM is not yet initialized. ⌋ ( )

when the passed BlockID is out of range. ⌋ ( )

function NvM\_SetBlockLockStatus shall report the DET error NVM\_E\_NOT\_INITIALIZED when NVM is not yet initialized. ⌋ ( )

function NvM\_SetBlockLockStatus shall report the DET error

function NvM\_SetBlockLockStatus shall report the DET error

function NvM\_SetBlockLockStatus shall report the DET error

when NVM is not yet initialized. ⌋ (SRS\_Mem\_00137)

function NvM\_WriteBlock shall report the DET error

function NvM\_WritePRAMBlock shall report the DET error

job of the function NvM\_WriteAll shall report the DET error

NVM\_E\_BLOCK\_CONFIG when the NVRAM block is configured with

NVM\_E\_PARAM\_BLOCK\_ID when the passed BlockID is out of range. ⌋ ( )

configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE) for which no read request was

**[SWS\_NvM\_00957]** ⌈ If development error detection is enabled for NvM module, the

NVM\_E\_WRITE\_ONCE\_STATUS\_UNKNOWN when a write request is made for a block configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE) for which no read

**[SWS\_NvM\_00958]** ⌈ If development error detection is enabled for NvM module, the

NVM\_E\_WRITE\_ONCE\_STATUS\_UNKNOWN when a write request is made for a block configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE) for which no read

job of the function NvM\_EraseNvBlock shall report the DET error

job of the function NvM\_InvalidateNvBlock shall report the DET error

made prior to this. ⌋ ()

request was made prior to this. ⌋ ()

request was made prior to this. ⌋ ()

77 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

78 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

const NvM\_ConfigType\* ConfigPtr

<span id="page-77-0"></span>**8 API specification**

<span id="page-77-2"></span>**8.1.1 Imported types**

**[SWS\_NvM\_00446]** ⌈

*Module Imported Type* Dem Dem\_EventIdType

Std\_Types Std\_ReturnType

**8.1.2 Type definitions**

**8.1.2.1 NvM\_ConfigType**

*Type:* Structure *Range:* implementation

*Name:* NvM\_ConfigType

specific

**[SWS\_NvM\_00880]** ⌈

module in any way.

**8.1.3.1.1 NvM\_Init**

**[SWS\_NvM\_00447]** ⌈ *Service name:* NvM\_Init *Syntax:* void NvM\_Init(

*Service ID[hex]:* 0x00

<span id="page-77-4"></span>**8.1.3 Function definitions**

**8.1.3.1 Synchronous requests**

)

MemIf MemIf\_JobResultType

In this chapter all types included from the following files are listed:

--

Since this type is used for compliance purposes only (meaning that NvM\_Init will now have a pointer to this type as parameter, based on SWS\_BSW\_00047) it will be left to the developer to chose how to implement it, considering it has no use for the NvM

*Description:* Configuration data structure of the NvM module.

Dem\_EventStatusType

MemIf\_ModeType MemIf\_StatusType

Std\_VersionInfoType

<span id="page-77-1"></span>**8.1 API**

<span id="page-77-3"></span>⌋ ()

⌋ ()

79 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (out):* None *Return value:* None

NULL\_PTR value.⌋ ()

configuration parameter.

**8.1.3.1.2 NvM\_SetDataIndex**

*Service name:* NvM\_SetDataIndex

)

*Syntax:* Std\_ReturnType NvM\_SetDataIndex(

uint8 DataIndex

NvM\_BlockIdType BlockId,

**[SWS\_NvM\_00448]** ⌈

*Service ID[hex]:* 0x01

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

None

⌋ (SRS\_BSW\_00414, SWS\_BSW\_00047)

(SRS\_BSW\_00101, SRS\_BSW\_00406)

*Description:* Service for resetting all internal variables.

a NULL\_PTR value when calling the NvM\_Init API.

NvM\_ReadAll.⌋ (SRS\_BSW\_00101, SRS\_BSW\_00406)

assumed that the underlying layers are already initialized). ⌋ ( )

blocks of type NVM\_BLOCK\_DATASET to zero. ⌋ ( )

*Parameters (inout):*

*Parameters (in):* ConfigPtr Pointer to the selected configuration set.

**[SWS\_NvM\_00881]**⌈ The Configuration pointer ConfigPtr shall always have a

The Configuration pointer ConfigPtr is currently not used and shall therefore be set to

**[SWS\_NvM\_00399]** ⌈The function NvM\_Init shall reset all internal variables, e.g. the queues, request flags, state machines, to their initial values. It shall signal "INIT

**[SWS\_NvM\_00400]** ⌈ The function NvM\_Init shall not modify the permanent RAM block contents or call explicit synchronization callback, as this shall be done on

**[SWS\_NvM\_00192]** ⌈The function NvM\_Init shall set the dataset index of all NVRAM

**[SWS\_NvM\_00193]** ⌈The function NvM\_Init shall not initialize other modules (it is

The function NvM\_Init is affected by the common [\[SWS\\_NvM\\_00028\]](#page-165-4) and published

Hint: The time consuming NVRAM block initialization and setup according to the block descriptor [\[ECUC\\_NvM\\_00061\]](#page-171-1) shall be done by the NvM\_ReadAll request.

DONE" internally, e.g. to enable job processing and queue management. ⌋

BlockId The block identifier uniquely identifies one NVRAM block

information about a single NVRAM block.

DataIndex Index position (association) of a NV/ROM block.

E\_NOT\_OK: An error occurred.

<span id="page-79-0"></span>**[SWS\_NvM\_00014]** ⌈The function NvM\_SetDataIndex shall set the index to access

**[SWS\_NvM\_00263]** ⌈The function NvM\_SetDataIndex shall leave the content of the

*Return value:* Std\_ReturnType E\_OK: The index position was set successfully.

*Description:* Service for setting the DataIndex of a dataset NVRAM block.

a certain dataset of a NVRAM block (with/without ROM blocks). ⌋ ( )

**[SWS\_NvM\_00264]** ⌈For blocks with block management different from

production mode. Further, E\_NOT\_OK shall be returned. ⌋ ( )

module before it calls the function NvM\_SetDataIndex. ⌋ ( )

NVM\_BLOCK\_DATASET, NvM\_SetDataIndex shall return without any effect in

**[SWS\_NvM\_00707]** ⌈The NvM module's environment shall have initialized the NvM

Hint: NVRAM common block configuration parameters [\[SWS\\_NvM\\_00028\]](#page-165-4), block

management types [\[ECUC\\_NvM\\_00061\]](#page-171-1) and one configured NVRAM block

descriptor. A NVRAM block descriptor contains all needed

80 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

*Parameters (in):*

*Parameters (out):* None

⌋ (SRS\_Mem\_08007)

None

corresponding RAM block unmodified. ⌋ ( )

descriptor needed [NVM062].

*Parameters (inout):*

81 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**8.1.3.1.3 NvM\_GetDataIndex**

*Service name:* NvM\_GetDataIndex

)

None

*Syntax:* Std\_ReturnType NvM\_GetDataIndex(

NvM\_BlockIdType BlockId, uint8\* DataIndexPtr

BlockId The block identifier uniquely identifies one NVRAM block

information about a single NVRAM block.

*Parameters (out):* DataIndexPtr Pointer to where to store the current dataset index (0..255) *Return value:* Std\_ReturnType E\_OK: The index position has been retrieved successfully.

*Description:* Service for getting the currently set DataIndex of a dataset NVRAM block

(association) of a dataset NVRAM block (with/without ROM blocks). ⌋ ( )

**[SWS\_NvM\_00265]** ⌈For blocks with block management different from

DataIndexPtr to zero. Further, E\_NOT\_OK shall be returned. ⌋ ( )

module before it calls the function NvM\_GetDataIndex.

descriptor needed [NVM062]. ⌋ ( )

NVM\_BLOCK\_DATASET, NvM\_GetDataIndex shall set the index pointed by

<span id="page-80-0"></span>**[SWS\_NvM\_00021]** ⌈The function NvM\_GetDataIndex shall get the current index

**[SWS\_NvM\_00708]** ⌈The NvM module's environment shall have initialized the NvM

Hint: NVRAM common block configuration parameters [\[SWS\\_NvM\\_00028\]](#page-165-4), block

management types [\[ECUC\\_NvM\\_00061\]](#page-171-1) and one configured NVRAM block

E\_NOT\_OK: An error occurred.

descriptor. A NVRAM block descriptor contains all needed

**[SWS\_NvM\_00449]** ⌈

*Service ID[hex]:* 0x02

*Parameters (in):*

*Parameters (inout):*

⌋ ()

82 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**8.1.3.1.4 NvM\_SetBlockProtection**

*Service name:* NvM\_SetBlockProtection

)

None

*Syntax:* Std\_ReturnType NvM\_SetBlockProtection(

NvM\_BlockIdType BlockId, boolean ProtectionEnabled

BlockId The block identifier uniquely identifies one NVRAM block

ProtectionEnabled TRUE: Write protection shall be enabled

**[SWS\_NvM\_00016]** ⌈The function NvM\_SetBlockProtection shall set/reset the write protection for the corresponding NV block by setting the write protection attribute in the administrative part of the corresponding NVRAM block. ⌋ (SRS\_Mem\_00127)

**[SWS\_NvM\_00709]** ⌈The NvM module's environment shall have initialized the NvM

Hint: NVRAM common block configuration parameters [\[SWS\\_NvM\\_00028\]](#page-165-4), block

management types [\[ECUC\\_NvM\\_00061\]](#page-171-1) and one configured NVRAM block

E\_NOT\_OK: An error occured.

*Return value:* Std\_ReturnType E\_OK: The block was enabled/disabled as requested

*Description:* Service for setting/resetting the write protection for a NV block.

module before it calls the function NvM\_SetBlockProtection.

information about a single NVRAM block.

FALSE: Write protection shall be disabled

descriptor. A NVRAM block descriptor contains all needed

**[SWS\_NvM\_00450]** ⌈

*Service ID[hex]:* 0x03

*Parameters (out):* None

⌋ (SRS\_Mem\_00127)

descriptor needed [NVM062]. ⌋ ( )

*Parameters (in):*

*Parameters (inout):*

83 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**8.1.3.1.5 NvM\_GetErrorStatus**

*Service name:* NvM\_GetErrorStatus

)

None

asynchronous request. ⌋ (SRS\_Mem\_00020)

NvM\_GetErrorStatus [NVM062].

*Syntax:* Std\_ReturnType NvM\_GetErrorStatus(

NvM\_BlockIdType BlockId,

NvM\_RequestResultType\* RequestResultPtr

*Parameters (out):* RequestResultPtr Pointer to where to store the request result. See

*Description:* Service to read the block dependent error/status information.

module before it calls the function NvM\_GetErrorStatus. ⌋ ( )

successfully.

<span id="page-82-0"></span>**[SWS\_NvM\_00015]** ⌈The function NvM\_GetErrorStatus shall read the block dependent error/status information in the administrative part of a NVRAM block. The status/error information of a NVRAM block shall be set by a former or current

NVRAM common block configuration parameters [\[SWS\\_NvM\\_00028\]](#page-165-4), block management types [\[ECUC\\_NvM\\_00061\]](#page-171-1) and one configured NVRAM block

descriptor are needed in the configuration with respect to the function

**[SWS\_NvM\_00710]** ⌈The NvM module's environment shall have initialized the NvM

NvM\_RequestResultType .

E\_NOT\_OK: An error occured.

BlockId The block identifier uniquely identifies one NVRAM block

information about a single NVRAM block.

Std\_ReturnType E\_OK: The block dependent error/status information was read

descriptor. A NVRAM block descriptor contains all needed

**[SWS\_NvM\_00451]** ⌈

*Service ID[hex]:* 0x04

*Parameters (in):*

*Parameters (inout):*

*Return value:*

⌋ (SRS\_Mem\_00020)

84 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**8.1.3.1.6 NvM\_GetVersionInfo**

*Service name:* NvM\_GetVersionInfo *Syntax:* void NvM\_GetVersionInfo(

)

None

**8.1.3.1.7 NvM\_SetRamBlockStatus**

)

*Service name:* NvM\_SetRamBlockStatus

None

*Syntax:* Std\_ReturnType NvM\_SetRamBlockStatus(

configured to support explicit synchronization, that have

NvM\_BlockIdType BlockId, boolean BlockChanged

Std\_VersionInfoType\* versioninfo

*Description:* Service to get the version information of the NvM module.

*Parameters (out):* versioninfo Pointer to where to store the version information of this module.

BlockId The block identifier uniquely identifies one NVRAM block

information about a single NVRAM block. BlockChanged TRUE: Validate the permanent RAM block or the explicit synchronization and mark block as changed.

synchronization and mark block as unchanged.

Std\_ReturnType E\_OK: The status of the permanent RAM block or the explicit synchronization was changed as requested.

E\_NOT\_OK: An error occurred. *Description:* Service for setting the RAM block status of a permanent RAM block or the status

of the explicit synchronization of a NVRAM block.

**[SWS\_NvM\_00240]** ⌈ The function NvM\_SetRamBlockStatus shall only work on NVRAM blocks with a permanently configured RAM block or on NVRAM blocks

NvMBlockUseSetRamBlockStatus enabled and shall have no effect to other NVRAM

descriptor. A NVRAM block descriptor contains all needed

FALSE: Invalidate the permanent RAM block or the explicit

**[SWS\_NvM\_00452]** ⌈

*Service ID[hex]:* 0x0f

*Return value:* None

**[SWS\_NvM\_00453]** ⌈

*Service ID[hex]:* 0x05

*Parameters (out):* None

⌋ (SRS\_Mem\_08545)

blocks. ⌋ (SRS\_Mem\_08546)

*Parameters (in):*

*Parameters (inout):*

*Return value:*

*Sync/Async:* Synchronous *Reentrancy:* Reentrant

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

85 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00907]** ⌈If the explicit synchronization callback that is called by the job of the function NvM\_SetRamBlockStatus returns E\_NOT\_OK then NvM shall retry to

**[SWS\_NvM\_00906]** ⌈If the function NvM\_SetRamBlockStatus is called for a block that does not have permanent RAM but it does have explicit synchronization and the

NvM\_SetRamBlockStatus shall use the explicit synchronization callback for data storage (write) in order to obtain the data over which to calculate the CRC for the

"BlockChanged" parameter is TRUE then the job of the function

block. ⌋ (SRS\_Mem\_08550, SRS\_Mem\_08545, SRS\_Mem\_00136)

**[SWS\_NvM\_00241]** ⌈ The function NvM\_SetRamBlockStatus shall assume that a changed permanent RAM block or the content of the RAM mirror in the NvM module ( in case of explicit synchronization) is valid (basic assumption).⌋ (SRS\_Mem\_08545)

**[SWS\_NvM\_00405]** ⌈When the "BlockChanged" parameter passed to the function NvM\_SetRamBlockStatus is FALSE the corresponding RAM block is either invalid or

**[SWS\_NvM\_00406]** ⌈ When the "BlockChanged" parameter passed to the function NvM\_SetRamBlockStatus is TRUE, the corresponding permanent RAM block or

**[SWS\_NvM\_00121]** ⌈For blocks with a permanently configured RAM, the function NvM\_SetRamBlockStatus shall request the recalculation of CRC in the background, i.e. the CRC recalculation shall be processed by the NvM\_MainFunction, if the given "BlockChanged" parameter is TRUE and CRC calculation in RAM is configured (i.e.

If a block processed by the job of the function NvM\_SetRamBlockStatus has explicit synchronization configured for it then the block owner must provide the related RAM data for the comparison. The call made by NvM to the explicit synchronization 'write'

In some cases, a permanent RAM block cannot be validated neither by a reload of its

NV data, nor by a load of its ROM data during the execution of a NvM\_ReadAll command (startup). The application is responsible to fill in proper data to the RAM block and to validate the block via the function NvM\_SetRamBlockStatus before this RAM block can be written to its corresponding NV block by NvM\_WriteAll. It is expected that the function NvM\_SetRamBlockStatus will be called frequently for NVRAM blocks which are configured to be protected in RAM via CRC. Otherwise this function only needs to be called once to mark a block as "changed" and to be

the content of the RAM mirror in the NvM module ( in case of explicit

unchanged (or both). ⌋ (SRS\_Mem\_08545)

synchronization) is valid and changed.⌋ ( )

NvMCalcRamBlockCrc == TRUE). ⌋ ( )

callback must be successful.

processed during NvM\_WriteAll.

Note:

Hint:

86 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

call the callback for the number of retries that are configured for the explicit

the configured retries, one per NvM\_MainFunction call. ⌋ (SRS\_Mem\_08554)

(SRS\_Mem\_08550, SRS\_Mem\_08545, SRS\_Mem\_00136)

module before it calls the function NvM\_SetRamBlockStatus. ⌋ ( )

**[SWS\_NvM\_00408]** ⌈The NvM module shall provide the function

NvM\_SetRamBlockStatus only if it is configured via NvMSetRamBlockStatusApi [\[SWS\\_NvM\\_00028\]](#page-165-4). ⌋ ( )

**[SWS\_NvM\_00908]** ⌈If the explicit synchronization callback that is called by the job of the function NvM\_SetRamBlockStatus returns E\_NOT\_OK then NvM shall perform

**[SWS\_NvM\_00909]** ⌈If the explicit synchronization callback that is called by the job of the function NvM\_SetRamBlockStatus returns E\_NOT\_OK for the initial call and for all retry attempts then NvM will consider the job completed, keep the block marked as "BlockChanged" and continue as though it finished successfully. ⌋

**[SWS\_NvM\_00910]** ⌈The function NvM\_SetRamBlockStatus shall not change the

**[SWS\_NvM\_00911]** ⌈A queued background CRC calculation done by the function NvM\_SetRamBlockStatus shall not change the request result for the received block

**[SWS\_NvM\_00711]** ⌈The NvM module's environment shall have initialized the NvM

NVRAM common configuration parameters [\[SWS\\_NvM\\_00028\]](#page-165-4), block management types [\[ECUC\\_NvM\\_00061\]](#page-171-1) and one configured NVRAM block descriptor are needed in the configuration with respect to the function NvM\_SetRamBlockStatus [NVM062].

request result for the block ID received as parameter. ⌋ (SRS\_Mem\_00038)

synchronization. ⌋ (SRS\_Mem\_08554)

ID. ⌋ (SRS\_Mem\_00038)

87 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**8.1.3.1.8 NvM\_SetBlockLockStatus**

*Service name:* NvM\_SetBlockLockStatus *Syntax:* void NvM\_SetBlockLockStatus(

None

)

NvM\_BlockIdType BlockId, boolean BlockLocked

single NVRAM block. BlockLockedTRUE: Mark the RAM.block as locked

synchronization of a NVRAM block.

BlockId The block identifier uniquely identifies one NVRAM block descriptor.

FALSE: Mark the RAM.block as unlocked

*Description:* Service for setting the lock status of a permanent RAM block or of the explicit

**[SWS\_NvM\_00732]** ⌈The function NvM\_BlockLockStatus shall only work on NVRAM blocks with a permanently configured RAM block or on NVRAM blocks configured to support explicit synchronization and shall have no effect to other NVRAM blocks. Hint: This function is to be used mainly by DCM, but it can also be used by complex

device drivers. The function is not included in the ServicePort interface. ⌋ ( )

A NVRAM block descriptor contains all needed information about a

**[SWS\_NvM\_00548]** ⌈

*Service ID[hex]:* 0x13

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Mem\_08546)

*Parameters (in):*

*Parameters (inout):*

88 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**8.1.3.1.9 NvM\_CancelJobs** 

*Service name:* NvM\_CancelJobs

)

None

*Syntax:* Std\_ReturnType NvM\_CancelJobs(

NvM\_BlockIdType BlockId

*Description:* Service to cancel all jobs pending for a NV block.

blocks is NVM\_REQ\_CANCELED. ⌋ (SRS\_Mem\_08560)

BlockId The block identifier uniquely identifies one NVRAM block

information about a single NVRAM block.

*Return value:* Std\_ReturnType E\_OK: The job was successfully removed from queue.

**[SWS\_NvM\_00536]** ⌈The function NvM\_CancelJobs shall cancel all jobs pending in the queue for the specified NV Block. If requested the result type for the canceled

**[SWS\_NvM\_00537]** ⌈A currently processed job shall continue even after the call of

**[SWS\_NvM\_00225]** ⌈ The job of the function NvM\_CancelJobs shall set block specific request result for specified NVRAM block to NVM\_REQ\_CANCELED in

Hint: The intent is just to empty the queue during the cleanup phase in case of

termination or restart of a partition, to avoid later end of job notification. ⌋ ( )

descriptor. A NVRAM block descriptor contains all needed

E\_NOT\_OK: The job could not be found in the queue.

**[SWS\_NvM\_00535]** ⌈

*Service ID[hex]:* 0x10

*Parameters (out):* None

⌋ (SRS\_Mem\_08560)

NvM\_CancelJobs. ⌋ ( )

advance if the request is accepted.

*Parameters (in):*

*Parameters (inout):*

89 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**8.1.3.1.10 NvM\_GetActiveService**

*Service name:* NvM\_GetActiveService

)

None

*Syntax:* Std\_ReturnType NvM\_GetActiveService( uint8\* ServiceIdPtr

*Parameters (out):* ServiceIdPtr Currently active service of the NvM module.

**[SWS\_NvM\_00941]** ⌈ If the NvM module is not initialized and the

the related NvM API (NvM\_WriteBlock or NvM\_WritePRAMBlock). ⌋

operation (read, write, erase, invalidate or restore defaults). ⌋

distinct from all NvM service IDs (for example, 0xFF). ⌋

NvM\_GetActiveService function is called then it shall report

*Return value:* Std\_ReturnType E\_OK: Successfully retrieved the currently active service

NVM\_E\_NOT\_INITIALIZED to Det, set the service ID to NVM\_NO\_SERVICE and

**[SWS\_NvM\_00942]** ⌈ If NvM, at the moment the function NvM\_GetActiveService is called, is processing an immediate write, the returned value shall be the service ID of

**[SWS\_NvM\_00943]** ⌈ If NvM, at the moment the function NvM\_GetActiveService is called, is processing a non immediate operation then the service ID shall reflect that

**[SWS\_NvM\_00944]** ⌈ If NvM, at the moment the function NvM\_GetActiveService is called, is processing a multi block operation then the service ID shall reflect the performed multi block operation (ReadAll, WriteAll, ValidateAll or FirstInitAll). ⌋

**[SWS\_NvM\_00945]** ⌈ If NvM, at the moment the function NvM\_GetActiveService is called, is idle (meaning it is not processing any user request), the service ID shall be

**[SWS\_NvM\_00946]** ⌈ The value of NVM\_NO\_SERVICE shall be set so that it will be

*Description:* Function used to retrieve the currently active service of the NvM module.

E\_NOT\_OK: Retrieval of currently active service failed

**[SWS\_NvM\_91002]** ⌈

*Service ID[hex]:* 0x15

return E\_NOT\_OK. ⌋

NVM\_NO\_SERVICE. ⌋

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Reentrant *Parameters (in):* None

90 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00278]** ⌈ The job of the function NvM\_ReadBlock shall provide the possibility to copy NV data to a temporary RAM block although the NVRAM block is configured with a permanent RAM block or explicit synchronization callbacks. In this case, the parameter NvM\_DstPtr must be unequal to the NULL pointer. Otherwise a

**8.1.3.2 Asynchronous single block requests**

*Syntax:* Std\_ReturnType NvM\_ReadBlock(

NvM\_BlockIdType BlockId,

BlockId The block identifier uniquely identifies one NVRAM block

information about a single NVRAM block.

E\_NOT\_OK: request has not been accepted

*Description:* Service to copy the data of the NV block to its corresponding RAM block.

**[SWS\_NvM\_00195]** ⌈The function NvM\_ReadBlock shall take over the given

**[SWS\_NvM\_00196]** ⌈If the function NvM\_ReadBlock is provided with a valid RAM

**[SWS\_NvM\_00898]** ⌈If the function NvM\_ReadBlock is provided with NULL\_PTR as

**[SWS\_NvM\_00899]** ⌈If the function NvM\_ReadBlock is provided with NULL\_PTR as a RAM block address and it has the explicit synchronization configured then the

a RAM block address and it has a permanent RAM block configured then the

the NV block to the corresponding RAM block. ⌋ (SRS\_Mem\_00016)

parameters, queue the read request in the job queue and return. ⌋

block address then it is used. ⌋ (SRS\_Mem\_00016)

permanent RAM block is used. ⌋ (SRS\_Mem\_00016)

explicit synchronization is used. ⌋ (SRS\_Mem\_00016)

DET-Parameter error (see Section [7.4\)](#page-70-0) shall be emitted. ⌋ ( )

**[SWS\_NvM\_00010]** ⌈The job of the function NvM\_ReadBlock shall copy the data of

descriptor. A NVRAM block descriptor contains all needed

void\* NvM\_DstPtr

*Parameters (out):* NvM\_DstPtr Pointer to the RAM data block. *Return value:* Std\_ReturnType E\_OK: request has been accepted

**8.1.3.2.1 NvM\_ReadBlock**

*Service name:* NvM\_ReadBlock

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant

)

None

⌋ (SRS\_LIBS\_08533, SRS\_Mem\_00016)

**[SWS\_NvM\_00454]** ⌈

*Service ID[hex]:* 0x06

*Parameters (in):*

(SRS\_Mem\_00016)

*Parameters (inout):*

91 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00206]** ⌈The job of the function NvM\_ReadBlock shall set the request result to NVM\_REQ\_OK if the NV block was copied successfully from NV memory to

**[SWS\_NvM\_00198]** ⌈ The function NvM\_ReadBlock shall invalidate a permanent

processing starts, i.e. copying data from NV memory or ROM to RAM. If the block has a synchronization callback (NvM\_ReadRamBlockFromNvm) configured the invalidation will be done just before NvMReadRamBlockFromNvM is called.⌋ ( )

**[SWS\_NvM\_00199]** ⌈The job of the function NvM\_ReadBlock shall initiate a read attempt on the second NV block if the passed BlockId references a NVRAM block of type NVM\_BLOCK\_REDUNDANT and the read attempts on the first NV block fail. ⌋ (

NVM\_BLOCK\_DATASET, the job of the function NvM\_ReadBlock shall copy only that NV block to the corresponding RAM block which is selected via the data index in

**[SWS\_NvM\_00355]** ⌈The job of the function NvM\_ReadBlock shall not copy the NV block to the corresponding RAM block if the NVRAM block management type is NVM\_BLOCK\_DATASET and the NV block selected by the dataset index is

**[SWS\_NvM\_00651]** ⌈The job of the function NvM\_ReadBlock shall not copy the NV block to the corresponding RAM block if the NVRAM block management type is NVM\_BLOCK\_DATASET and the NV block selected by the dataset index is

**[SWS\_NvM\_00354]** ⌈The job of the function NvM\_ReadBlock shall copy the ROM block to RAM and set the request result to NVM\_REQ\_OK if the NVRAM block management type is NVM\_BLOCK\_DATASET and the dataset index points at a

**[SWS\_NvM\_00200]** ⌈The job of the function NvM\_ReadBlock shall set the RAM block to valid and assume it to be unchanged after a successful copy process of the

**[SWS\_NvM\_00366]** ⌈The job of the function NvM\_ReadBlock shall set the RAM block to valid and assume it to be changed if the default values are copied to the

RAM block immediately when the block is successfully enqueued or the job

**[SWS\_NvM\_00340]** ⌈In case of NVRAM block management type

)

the administrative block. ⌋ ( )

invalidate. ⌋ ( )

inconsistent. ⌋ ( )

ROM block. ⌋ ( )

NV block to RAM. ⌋ ( )

RAM successfully. ⌋ ( )

RAM. ⌋ ( )

92 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00341]** ⌈The job of the function NvM\_ReadBlock shall set the request

**[SWS\_NvM\_00652]** ⌈The job of the function NvM\_ReadBlock shall report no error to

**[SWS\_NvM\_00358]** ⌈The job of the function NvM\_ReadBlock shall set the request

- NvMRomBlockDataAddress is not configured (no ROM block with default data is

Note: After the production of an ECU / a car, on the production line all blocks shall have been written with valid data (may be default data) and all diagnostic events (errors) shall have been deleted. If the process does not allow to write all NV blocks during production than the NvM will report diagnostic events (errors) because of blocks that were never written and reported as MEMIF\_BLOCK\_INCONSISTENT by

**[SWS\_NvM\_00359]** ⌈The job of the function NvM\_ReadBlock shall set the request

- NvMRomBlockDataAddress is not configured (no ROM block with default data is

NVM\_E\_REQ\_FAILED to the DEM if the MemIf reports MEMIF\_JOB\_FAILED. ⌋ ( )

**[SWS\_NvM\_00279]** ⌈ The job of the function NvM\_ReadBlock shall set the request result to NVM\_REQ\_OK if the block management type of the given NVRAM block is NVM\_BLOCK\_REDUNDANT and one of the NV blocks was copied successfully from

**[SWS\_NvM\_00655]** ⌈The job of the function NvM\_ReadBlock shall report no error to

NVM\_BLOCK\_REDUNDANT and one of the NV blocks was copied successfully from

- NvMInitBlockCallback is not configured (no init callback) for the block. ⌋ ( )

**[SWS\_NvM\_00654]** ⌈The job of the function NvM\_ReadBlock shall report

the DEM if the block management type of the given NVRAM block is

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

NV memory to RAM.⌋ ()

NV memory to RAM. ⌋ ( )

- the MemIf reports MEMIF\_JOB\_FAILED and

MEMIF\_BLOCK\_INVALID. ⌋ ( )

available) for the block and

MemIf.

93 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

Hint: NVRAM common block configuration parameters [\[SWS\\_NvM\\_00028\]](#page-165-4), block

management types [\[ECUC\\_NvM\\_00061\]](#page-171-1) and one configured NVRAM block

descriptor are needed for configuration with respected to the function

**[SWS\_NvM\_00316]** ⌈The job of the function NvM\_ReadBlock shall mark every NVRAM block that has been configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE) as write protected if that block is valid and with consistent data. This write protection

**[SWS\_NvM\_00317]** ⌈The job of the function NvM\_ReadBlock shall invalidate a NVRAM block of management type redundant if both NV blocks have been

**[SWS\_NvM\_00201]** ⌈The job of the function NvM\_ReadBlock shall request a CRC recalculation over the RAM block data after the copy process [\[SWS\\_NvM\\_00180\]](#page-46-0) if the NV block is configured with CRC, i.e. if NvMCalRamBlockCrC == TRUE for the

**[SWS\_NvM\_00202]** ⌈The job of the function NvM\_ReadBlock shall load the default values according to processing of NvM\_RestoreBlockDefaults (also set the request result to NVM\_REQ\_RESTORED\_FROM\_ROM) if the recalculated CRC is not equal

**[SWS\_NvM\_00658]** ⌈NvM\_ReadBlock: If there are no default values available, the

**[SWS\_NvM\_00657]** ⌈The job of the function NvM\_ReadBlock shall load the default values according to processing of NvM\_RestoreBlockDefaults (also set the request result to NVM\_REQ\_RESTORED\_FROM\_ROM) if the read request passed to the

MEMIF\_BLOCK\_INCONSISTENT) and if the default values are available. ⌋ ( )

**[SWS\_NvM\_00204]** ⌈The job of the function NvM\_ReadBlock shall set the request

- NvMRomBlockDataAddress is not configured (no ROM block with default data is

**[SWS\_NvM\_00712]** ⌈The NvM module's environment shall have initialized the NvM

- NvMInitBlockCallback is not configured (no init callback) for the block. ⌋ ( )

**[SWS\_NvM\_00203]** ⌈The job of the function NvM\_ReadBlock shall report NVM\_E\_INTEGRITY\_FAILED to the DEM if a CRC mismatch occurs. ⌋ ( )

underlying layer fails (MemIf reports MEMIF\_JOB\_FAILED or

cannot be cleared by NvM\_SetBlockProtection.⌋ ( )

invalidated. ⌋ ( )

NV block. ⌋ ( )

to the CRC stored in NV memory. ⌋ ( )

RAM blocks shall remain invalid. ⌋ ( )

result to NVM\_REQ\_INTEGRITY\_FAILED if:

module before it calls the function NvM\_ReadBlock. ⌋ ( )

- a CRC mismatch occurs and

available) for the block and

NvM\_ReadBlock [NVM062].

94 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

95 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**8.1.3.2.2 NvM\_WriteBlock**

*Service name:* NvM\_WriteBlock

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant

)

None

*Syntax:* Std\_ReturnType NvM\_WriteBlock(

NvM\_BlockIdType BlockId, const void\* NvM\_SrcPtr

*Return value:* Std\_ReturnType E\_OK: request has been accepted

the RAM block to its corresponding NV block. ⌋ (SRS\_Mem\_00017)

NvM\_SrcPtr Pointer to the RAM data block.

*Description:* Service to copy the data of the RAM block to its corresponding NV block.

**[SWS\_NvM\_00410]** ⌈The job of the function NvM\_WriteBlock shall copy the data of

**[SWS\_NvM\_00411]** ⌈The function NvM\_WriteBlock shall test the write protection attribute of the NV block in the administrative part of the corresponding RAM block. In case of failure an NVM\_E\_WRITE\_PROTECTED / (during production) error shall be

**[SWS\_NvM\_00217]** ⌈The function NvM\_WriteBlock shall return with E\_NOT\_OK, if a write protected NVRAM block is referenced by the passed BlockId parameter. ⌋ ( )

**[SWS\_NvM\_00749]** ⌈The function NvM\_WriteBlock shall return with E\_NOT\_OK, if a locked NVRAM block is referenced by the passed BlockId parameter. and a DET

**[SWS\_NvM\_00208]** ⌈The function NvM\_WriteBlock shall take over the given

protection when the request is enqueued but not again before the request is

**[SWS\_NvM\_00300]** ⌈The function NvM\_WriteBlock shall cancel a pending job immediately in a destructive way if the passed BlockId references a NVRAM block configured to have immediate priority. The immediate job shall be the next active job

**[SWS\_NvM\_00209]** ⌈The function NvM\_WriteBlock shall check the NVRAM block

parameters, queue the write request in the job queue and return. ⌋

BlockId The block identifier uniquely identifies one NVRAM block

information about a single NVRAM block.

E\_NOT\_OK: request has not been accepted

descriptor. A NVRAM block descriptor contains all needed

**[SWS\_NvM\_00455]** ⌈

*Service ID[hex]:* 0x07

*Parameters (out):* None

⌋ (SRS\_Mem\_00017)

(SRS\_Mem\_08541)

to be processed. ⌋ ( )

executed. ⌋ ( )

reported. ⌋ (SRS\_Mem\_00017)

error (see Section [7.4\)](#page-70-0) shall be emitted. ⌋ ( )

*Parameters (in):*

*Parameters (inout):*

96 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

reported by the memory interface shall be followed by an increment of the retry

**[SWS\_NvM\_00210]** ⌈If the function NvM\_WriteBlock is provided with a valid RAM

**[SWS\_NvM\_00900]** ⌈If the function NvM\_WriteBlock is provided with NULL\_PTR as

**[SWS\_NvM\_00901]** ⌈If the function NvM\_WriteBlock is provided with NULL\_PTR as a RAM block address and it has the explicit synchronization configured then the

**[SWS\_NvM\_00280]** ⌈ The job of the function NvM\_WriteBlock shall provide the possibility to copy a temporary RAM block to a NV block although the NVRAM block is configured with a permanent RAM block or explicit synchronization callbacks. In this case, the parameter NvM\_SrcPtr must be unequal to a NULL pointer. Otherwise

**[SWS\_NvM\_00212]** ⌈The job of the function NvM\_WriteBlock shall request a CRC recalculation before the RAM block will be copied to NV memory if the NV block is

**[SWS\_NvM\_00852]** ⌈The job of the function NvM\_WriteBlock shall skip writing and consider the job as successfully finished if the NvMBlockUseCRCCompMechanism attribute of the NVRAM Block is set to true and the RAM block CRC calculated by the write job is equal to the CRC calculated during the last successful read or write job. This mechanism shall not be applied to blocks for which a loss of redundancy has

**[SWS\_NvM\_00338]** ⌈The job of the function NvM\_WriteBlock shall copy the RAM block to the corresponding NV block which is selected via the data index in the administrative block if the NVRAM block management type of the given NVRAM

**[SWS\_NvM\_00303]** ⌈ The job of the function NvM\_WriteBlock shall assume a referenced permanent RAM block or the RAM mirror in the NvM module in case of explicit synchronization to be valid when the request is passed to the NvM module. If the permanent RAM block is still in an invalid state, the function NvM\_WriteBlock shall validate it automatically before copying the RAM block contents to NV memory or after calling explicit synchronization callback (NvM\_WriteRamBlockToNvm).⌋ ( )

**[SWS\_NvM\_00213]** ⌈ The job of the function NvM\_WriteBlock shall check the number of write retries using a write retry counter to avoid infinite loops. Each

the retry counter. In case of a retry counter overrun, the job of the function NvM\_WriteBlock shall set the request result to NVM\_REQ\_NOT\_OK.⌋ (

negative result reported by the memory interface shall be followed by an increment of

**[SWS\_NvM\_00659]** ⌈The job of the function NvM\_WriteBlock shall check the number of write retries using a write retry counter to avoid infinite loops. Each negative result

a RAM block address and it has a permanent RAM block configured then the

block address then it is used. ⌋ (SRS\_Mem\_00017)

permanent RAM block is used. ⌋ (SRS\_Mem\_00017)

explicit synchronization is used. ⌋ (SRS\_Mem\_00017)

configured with CRC [\[SWS\\_NvM\\_00180\]](#page-46-0). ⌋ ( )

been detected.⌋ (SRS\_Mem\_00136)

block is NVM\_BLOCK\_DATASET. ⌋ ( )

SRS\_Mem\_08554)

a DET-Parameter error (see Section [7.4\)](#page-70-0) shall be emitted⌋ ( )

97 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00547]** ⌈The job of the function NvM\_WriteBlock with Block ID 1 shall write the compiled NVRAM configuration ID to the stored NVRAM configuration ID

Hint: If a pristine ECU is flashed for the first time, such a call invoked by will ensure that after a power-off without a proper shutdown, everything is as expected at the next start-up. Otherwise, the new configuration ID would not be stored in NV RAM

counter. In case of a retry counter overrun, the job of the function NvM\_WriteBlock

NVM\_MAX\_NUM\_OF\_WRITE\_RETRIES [\[SWS\\_NvM\\_00028\]](#page-165-4) shall prescribe the maximum number of write retries for the job of the function NvM\_WriteBlock when RAM block data cannot be written successfully to the corresponding NV block. ⌋ ( )

**[SWS\_NvM\_00760]** ⌈The job of the function NvM\_WriteBlock shall copy the data content of the RAM block to both corresponding NV blocks if the NVRAM block

NVM\_BLOCK\_REDUNDANT the job of the function NvM\_WriteBlock shall start to copy the data of the RAM block to NV block which has not been read during the jobs started by NvM\_ReadBlock, NvM\_ReadPRAMBlock or NvM\_ReadAll then continue

NVM\_REQ\_OK as request result if the passed BlockId references a NVRAM block of type NVM\_BLOCK\_REDUNDANT and at least one of the NV blocks has been written

**[SWS\_NvM\_00328]** ⌈The job of the function NvM\_WriteBlock shall set the write protection flag in the administrative block immediately if the NVRAM block is configured with NvMWriteBlockOnce == TRUE and the data has been written

**[SWS\_NvM\_00713]** ⌈The NvM module's environment shall have initialized the NvM

To avoid the situation that in case of redundant NVRAM blocks two different NV blocks are containing different but valid data at the same time, each client of the

NVRAM common block configuration parameters [\[SWS\\_NvM\\_00028\]](#page-165-4), block management types [\[ECUC\\_NvM\\_00061\]](#page-171-1) and one configured NVRAM block

function NvM\_WriteBlock may call NvM\_InvalidateNvBlock in advance.

descriptor are needed in the configuration with respect to the function

management type of the processed NVRAM block is NVM\_BLOCK\_REDUNDANT.⌋ (

shall report NVM\_E\_REQ\_FAILED to the DEM. ⌋ ( )

**[SWS\_NvM\_00216]** ⌈The configuration parameter

to copy the other NV block.⌋ ( )

successfully to the NV block. ⌋ ( )

NvM\_WriteBlock [NVM062].

and all ROM defaultd would be used.

A macro scan be used to indicate this usage.

(block 1). ⌋ ( )

successfully. ⌋ ( )

Hint:

**[SWS\_NvM\_00761]** ⌈If the processed NVRAM block is of type

module before it calls the function NvM\_WriteBlock. ⌋ ( )

**[SWS\_NvM\_00284]** ⌈The job of the function NvM\_WriteBlock shall set

)

98 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

99 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**8.1.3.2.3 NvM\_RestoreBlockDefaults**

*Service name:* NvM\_RestoreBlockDefaults

)

None

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Syntax:* Std\_ReturnType NvM\_RestoreBlockDefaults( NvM\_BlockIdType BlockId,

void\* NvM\_DestPtr

*Parameters (out):* NvM\_DestPtr Pointer to the RAM data block. *Return value:* Std\_ReturnType E\_OK: request has been accepted

*Description:* Service to restore the default data to its corresponding RAM block.

the default data to its corresponding RAM block. ⌋ (SRS\_Mem\_00018)

given parameters, queue the request in the job queue and return. ⌋ ( )

the default data from a ROM block if a ROM block is configured. ⌋

parameter NvMInitBlockCallback. ⌋ (SRS\_Mem\_00018)

<span id="page-98-0"></span>**[SWS\_NvM\_00012]** ⌈The job of the function NvM\_RestoreBlockDefaults shall restore

**[SWS\_NvM\_00224]** ⌈The function NvM\_RestoreBlockDefaults shall take over the

**[SWS\_NvM\_00267]** ⌈The job of the function NvM\_RestoreBlockDefaults shall load

NvM\_RestoreBlockDefaults to obtain the default data if no ROM block is configured

<span id="page-98-1"></span>**[SWS\_NvM\_00266]** ⌈The NvM module's environment shall call the function

for a NVRAM block and an application callback routine is configured via the

E\_NOT\_OK if the block management type of the given NVRAM block is

valid RAM block address then it is used. ⌋ (SRS\_Mem\_00018)

then the permanent RAM block is used. ⌋ (SRS\_Mem\_00018)

**[SWS\_NvM\_00353]** ⌈The function NvM\_RestoreBlockDefaults shall return with

NVM\_BLOCK\_DATASET, at least one ROM block is configured and the data index

**[SWS\_NvM\_00435]** ⌈If the function NvM\_RestoreBlockDefaults is provided with a

**[SWS\_NvM\_00902]** ⌈If the function NvM\_RestoreBlockDefaults is provided with NULL\_PTR as a RAM block address and it has a permanent RAM block configured

BlockId The block identifier uniquely identifies one NVRAM block

information about a single NVRAM block.

E\_NOT\_OK: request has not been accepted

descriptor. A NVRAM block descriptor contains all needed

**[SWS\_NvM\_00456]** ⌈

*Service ID[hex]:* 0x08

⌋ (SRS\_Mem\_00018)

(SRS\_Mem\_00018)

points at a NV block. ⌋ ( )

*Parameters (in):*

*Parameters (inout):*

100 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

InitBlockCallbackFunction configured and the development error detection is enabled

**[SWS\_NvM\_00903]** ⌈If the function NvM\_RestoreBlockDefaults is provided with NULL\_PTR as a RAM block address and it has the explicit synchronization configured then the explicit synchronization is used. ⌋ (SRS\_Mem\_00018)

**[SWS\_NvM\_00436]** ⌈ The NvM module's environment shall pass a pointer unequal

NvM\_RestoreBlockDefaults in order to copy ROM data to a temporary RAM block although the NVRAM block is configured with a permanent RAM block or explicit synchronization callbacks. Otherwise a DET-Parameter error (see Section

**[SWS\_NvM\_00227]** ⌈ The job of the function NvM\_RestoreBlockDefaults shall

**[SWS\_NvM\_00228]** ⌈ The job of the function NvM\_RestoreBlockDefaults shall validate and assume a RAM block to be changed if the requested RAM block is permanent or after explicit synchronization callback (NvMReadRamBlockFromNvM) that is called returns E\_OK and the copy process of the default data to RAM was

**[SWS\_NvM\_00229]** ⌈The job of the function NvM\_RestoreBlockDefaults shall

module before it calls the function NvM\_RestoreBlockDefaults. ⌋ ( )

to ensure that a valid dataset index is selected (pointing to ROM data).

descriptor are needed in the configuration with respect to the function

**[SWS\_NvM\_00883]** ⌈If the block has no ROM default data and no

**[SWS\_NvM\_00885]** ⌈If the block has no default data, it has no

then the NvM\_RestoreBlockDefaults API shall report the error

NVM\_E\_BLOCK\_WITHOUT\_DEFAULTS error to the Det module. ⌋ ( )

NVRAM common block configuration parameters [\[SWS\\_NvM\\_00028\]](#page-165-4), block management types [\[ECUC\\_NvM\\_00061\]](#page-171-1) and one configured NVRAM block

shall leave the block status unchanged and return E\_NOT\_OK as result. ⌋ ( )

request a recalculation of CRC from a RAM block after the copy process/validation if

**[SWS\_NvM\_00714]** ⌈The NvM module's environment shall have initialized the NvM

Hint: For the block management type NVM\_BLOCK\_DATASET, the application has

NvMInitBlockCallback configured for it then the function NvM\_RestoreBlockDefaults

invalidate a RAM block before copying default data to the RAM if a permanent RAM

to NULL via the parameter NvM\_DstPtr to the function

block is requested or before explicit synchronization callback

(NvMReadRamBlockFromNvM) is called.⌋ ( )

a CRC is configured for this RAM block. ⌋ ( )

NvM\_RestoreBlockDefaults [NVM062].

[7.4\)](#page-70-0) shall be emitted⌋ ( )

successful .⌋ ( )

101 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

102 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**8.1.3.2.4 NvM\_EraseNvBlock**

*Service name:* NvM\_EraseNvBlock

)

None

*Description:* Service to erase a NV block.

parameters, queue the request and return. ⌋ ( )

erase in case of disabled write protection. ⌋ ( )

write protection unchanged for the blocks configured with

if a ROM block of a dataset NVRAM block is referenced. ⌋ ( )

content of the RAM block unmodified. ⌋ ( )

MVM\_WRITE\_BLOCK\_ONCE (TRUE). ⌋ ()

if a write protected NV block is referenced. ⌋ ( )

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant

*Syntax:* Std\_ReturnType NvM\_EraseNvBlock(

NvM\_BlockIdType BlockId

*Return value:* Std\_ReturnType E\_OK: request has been accepted

BlockId The block identifier uniquely identifies one NVRAM block

information about a single NVRAM block.

E\_NOT\_OK: request has not been accepted

**[SWS\_NvM\_00415]** ⌈The job of the function NvM\_EraseNvBlock shall erase a NV

**[SWS\_NvM\_00231]** ⌈The function NvM\_EraseNvBlock shall take over the given

**[SWS\_NvM\_00418]** ⌈The function NvM\_EraseNvBlock shall queue the request to

**[SWS\_NvM\_00416]** ⌈The job of the function NvM\_EraseNvBlock shall leave the

**[SWS\_NvM\_00417]** ⌈The function NvM\_EraseNvBlock shall test the write protection attribute of the NV block in the corresponding Administrative block. In case of failure an NVM\_E\_WRITE\_PROTECTED / (during production) error shall be reported. ⌋ ( )

**[SWS\_NvM\_00959]** ⌈ The job of the function NvM\_EraseNvBlock shall leave the

**[SWS\_NvM\_00262]** ⌈The function NvM\_EraseNvBlock shall return with E\_NOT\_OK

**[SWS\_NvM\_00661]** ⌈The function NvM\_EraseNvBlock shall return with E\_NOT\_OK

descriptor. A NVRAM block descriptor contains all needed

**[SWS\_NvM\_00457]** ⌈

*Service ID[hex]:* 0x09

*Parameters (out):* None

⌋ (SRS\_Mem\_08544)

block. ⌋ (SRS\_Mem\_08544)

*Parameters (in):*

*Parameters (inout):*

103 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00230]** ⌈The function NvM\_EraseNvBlock shall check the write

write protection before fetching the job from the job queue. ⌋ ( )

**[SWS\_NvM\_00269]** ⌈If the referenced NVRAM block is of type

module before it calls the function NvM\_EraseNvBlock. ⌋ ( )

when both NV blocks have been erased. ⌋ ( )

configured with standard priority. ⌋ ( )

NvM\_EraseNvBlock [NVM062].

reported. ⌋ ( )

protection attribute of a NVRAM block only before the job is put to the job queue. In case of failure an NVM\_E\_WRITE\_PROTECTED / (during production) error shall be

**[SWS\_NvM\_00662]** ⌈NvM\_EraseNvBlock: The NvM module shall not re-check the

NVM\_BLOCK\_REDUNDANT, the function NvM\_EraseNvBlock shall only succeed

**[SWS\_NvM\_00271]** ⌈ The job of the function NvM\_EraseNvBlock shall set the request result to NVM\_REQ\_NOT\_OK if the processing of the service fails. ⌋ ()

**[SWS\_NvM\_00663]** ⌈The job of the function NvM\_EraseNvBlock shall report NVM\_E\_REQ\_FAILED to the DEM if the processing of the service fails. ⌋ ( )

**[SWS\_NvM\_00357]** ⌈The function NvM\_EraseNvBlock shall return with E\_NOT\_OK, when development error detection is enabled and the referenced NVRAM block is

**[SWS\_NvM\_00715]** ⌈The NvM module's environment shall have initialized the NvM

NVRAM common block configuration parameters [\[SWS\\_NvM\\_00028\]](#page-165-4), block management types [\[ECUC\\_NvM\\_00061\]](#page-171-1) and one configured NVRAM block

descriptor are needed in the configuration with respect to the function

104 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**8.1.3.2.5 NvM\_CancelWriteAll**

*Service name:* NvM\_CancelWriteAll *Syntax:* void NvM\_CancelWriteAll( void

)

None

⌋ (SRS\_Mem\_08558, SRS\_Mem\_08540)

*Description:* Service to cancel a running NvM\_WriteAll request.

**[SWS\_NvM\_00019]** ⌈The function NvM\_CancelWriteAll shall cancel a running NvM\_WriteAll request. It shall terminate the NvM\_WriteAll request in a way that the data consistency during processing of a single NVRAM block is not compromised⌋

**[SWS\_NvM\_00232]** ⌈The function NvM\_CancelWriteAll shall signal the request to

**[SWS\_NvM\_00233]** ⌈The function NvM\_CancelWriteAll shall be without any effect if

**[SWS\_NvM\_00234]** ⌈The function NvM\_CancelWriteAll shall treat multiple requests to cancel a running NvM\_WriteAll request as one request, i.e. subsequent requests

**[SWS\_NvM\_00235]** ⌈The request result of the function NvM\_CancelWriteAll shall be

implicitly given by the result of the NvM\_WriteAll request to be canceled. ⌋ ( )

**[SWS\_NvM\_00255]** ⌈The function NvM\_CancelWriteAll shall ignore an already

**[SWS\_NvM\_00236]** ⌈The function NvM\_CancelWriteAll shall only modify the

NVM\_REQ\_OK or NVM\_REQ\_NOT\_OK depending on the success of the write

error/status attribute field of the pending blocks to NVM\_REQ\_CANCELED and for the currently written block after the processing of a single NVRAM block is finished to

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

**[SWS\_NvM\_00458]** ⌈

*Service ID[hex]:* 0x0a

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

(SRS\_Mem\_08540)

will be ignored. ⌋ ( )

operation. ⌋ ( )

the NvM module and return. ⌋ ( )

no NvM\_WriteAll request is pending. ⌋ ( )

pending NvM\_CancelWriteAll request. ⌋ ( )

*Parameters (inout):*

105 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00716]** ⌈The NvM module's environment shall have initialized the NvM

**[SWS\_NvM\_00420]** ⌈The function NvM\_CancelWriteAll shall signal the NvM module and shall not be queued, i.e. there can be only one pending request of this type. ⌋ ( )

module before it calls the function function NvM\_CancelWriteAll. ⌋ ( )

106 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**8.1.3.2.6 NvM\_InvalidateNvBlock**

*Service name:* NvM\_InvalidateNvBlock

)

None

*Description:* Service to invalidate a NV block.

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant

*Syntax:* Std\_ReturnType NvM\_InvalidateNvBlock(

NvM\_BlockIdType BlockId

*Return value:* Std\_ReturnType E\_OK: request has been accepted

write protection unchanged for the blocks configured with

the write protection of the corresponding NV block is disabled. ⌋ ( )

MVM\_WRITE\_BLOCK\_ONCE (TRUE). ⌋ ()

parameters, queue the request and return. ⌋ ( )

BlockId The block identifier uniquely identifies one NVRAM block

information about a single NVRAM block.

E\_NOT\_OK: request has not been accepted

**[SWS\_NvM\_00421]** ⌈The job of the function NvM\_InvalidateNvBlock shall invalidate

**[SWS\_NvM\_00422]** ⌈The job of the function NvM\_InvalidateNvBlock shall leave the

**[SWS\_NvM\_00960]** ⌈ The job of the function NvM\_InvalidateNvBlock shall leave the

**[SWS\_NvM\_00424]** ⌈The function NvM\_InvalidateNvBlock shall queue the request if

**[SWS\_NvM\_00239]** ⌈The function NvM\_InvalidateNvBlock shall take over the given

E\_NOT\_OK if a write protected NV block is referenced by the BlockId parameter. ⌋ (

**[SWS\_NvM\_00272]** ⌈The function NvM\_InvalidateNvBlock shall return with

**[SWS\_NvM\_00423]** ⌈The function NvM\_InvalidateNvBlock shall check the write protection attribute of the NV block in the administrative part of the corresponding RAM block. In case of failure an NVM\_E\_WRITE\_PROTECTED / (during production)

descriptor. A NVRAM block descriptor contains all needed

**[SWS\_NvM\_00459]** ⌈

*Service ID[hex]:* 0x0b

*Parameters (out):* None

⌋ (SRS\_Mem\_08011)

a NV block. ⌋ (SRS\_Mem\_08011)

RAM block unmodified. ⌋ ( )

error shall be reported. ⌋ ( )

)

*Parameters (in):*

*Parameters (inout):*

107 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00664]** ⌈The function NvM\_InvalidateNvBlock shall return with

parameter. ⌋ ( )

reported. ⌋ ( )

fetching the job from the job queue. ⌋ ( )

have been invalidated. ⌋ ( )

NvM\_InvalidateBlock [NVM062].

E\_NOT\_OK if a ROM block of a dataset NVRAM block is referenced by the BlockId

**[SWS\_NvM\_00273]** ⌈ The function NvM\_InvalidateNvBlock shall check the write protection attribute of a NVRAM block only before the job is put to the job queue. In case of failure an NVM\_E\_WRITE\_PROTECTED / (during production) error shall be

**[SWS\_NvM\_00665]** ⌈The NvM module shall not recheck write protection before

NVM\_BLOCK\_REDUNDANT, the function NvM\_InvalidateNvBlock shall only set the request result NvM\_RequestResultType to NVM\_REQ\_OK when both NV blocks

**[SWS\_NvM\_00275]** ⌈The function NvM\_InvalidateNvBlock shall set the request

result to NVM\_REQ\_NOT\_OK if the processing of this service fails. ⌋ ( )

**[SWS\_NvM\_00666]** ⌈The function NvM\_InvalidateNvBlock shall report

module before it calls the function function NvM\_InvalidateNvBlock. ⌋ ( )

descriptor are needed in the configuration with respect to the function

NVM\_E\_REQ\_FAILED to the DEM if the processing of this service fails. ⌋ ( )

NVRAM common block configuration parameters [\[SWS\\_NvM\\_00028\]](#page-165-4), block management types [\[ECUC\\_NvM\\_00061\]](#page-171-1) and one configured NVRAM block

**[SWS\_NvM\_00717]** ⌈The NvM module's environment shall have initialized the NvM

**[SWS\_NvM\_00274]** ⌈If the referenced NVRAM block is of type

108 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00770]** ⌈The job of the function NvM\_ReadPRAMBlock shall not copy the NV block to the corresponding RAM block if the NVRAM block management type

**8.1.3.2.7 NvM\_ReadPRAMBlock**

*Service name:* NvM\_ReadPRAMBlock

)

None

block. ⌋ (SRS\_LIBS\_08533, SRS\_Mem\_00016)

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant

*Syntax:* Std\_ReturnType NvM\_ReadPRAMBlock(

NvM\_BlockIdType BlockId

*Return value:* Std\_ReturnType E\_OK: request has been accepted

BlockId The block identifier uniquely identifies one NVRAM block

information about a single NVRAM block.

E\_NOT\_OK: request has not been accepted

*Description:* Service to copy the data of the NV block to its corresponding permanent RAM

**[SWS\_NvM\_00765]** ⌈The job of the function NvM\_ReadPRAMBlock shall copy the

**[SWS\_NvM\_00766]** ⌈The function NvM\_ReadPRAMBlock shall take over the given

permanent RAM block immediately when the block is successfully enqueued or the job processing starts, i.e. copying data from NV memory or ROM to RAM. If the block

**[SWS\_NvM\_00768]** ⌈The job of the function NvM\_ReadPRAMBlock shall initiate a read attempt on the second NV block if the passed BlockId references a NVRAM block of type NVM\_BLOCK\_REDUNDANT and the read attempts on the first NV

NVM\_BLOCK\_DATASET, the job of the function NvM\_ReadPRAMBlock shall copy only that NV block to the corresponding RAM block which is selected via the data

has a synchronization callback (NvM\_ReadRamBlockFromNvm) configured the invalidation will be done just before NvMReadRamBlockFromNvM is called.⌋ ( )

data of the NV block to the permanent RAM block. ⌋ (SRS\_Mem\_00016)

**[SWS\_NvM\_00767]** ⌈ The function NvM\_ReadPRAMBlock shall invalidate a

parameters, queue the read request in the job queue and return. ⌋

**[SWS\_NvM\_00769]** ⌈In case of NVRAM block management type

descriptor. A NVRAM block descriptor contains all needed

**[SWS\_NvM\_00764]** ⌈

*Service ID[hex]:* 0x16

*Parameters (out):* None

(SRS\_Mem\_00016)

block fail. ⌋ ( )

index in the administrative block. ⌋ ( )

*Parameters (in):*

*Parameters (inout):*

109 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

request result to NVM\_REQ\_NOT\_OK if the MemIf reports MEMIF\_JOB\_FAILED. ⌋ (

**[SWS\_NvM\_00780]** ⌈The job of the function NvM\_ReadPRAMBlock shall set the

is NVM\_BLOCK\_DATASET and the NV block selected by the dataset index is

is NVM\_BLOCK\_DATASET and the NV block selected by the dataset index is

**[SWS\_NvM\_00771]** ⌈The job of the function NvM\_ReadPRAMBlock shall not copy the NV block to the corresponding RAM block if the NVRAM block management type

**[SWS\_NvM\_00772]** ⌈The job of the function NvM\_ReadPRAMBlock shall copy the ROM block to RAM and set the request result to NVM\_REQ\_OK if the NVRAM block management type is NVM\_BLOCK\_DATASET and the dataset index points at a

**[SWS\_NvM\_00773]** ⌈The job of the function NvM\_ReadPRAMBlock shall set the RAM block to valid and assume it to be unchanged after a successful copy process

**[SWS\_NvM\_00774]** ⌈The job of the function NvM\_ReadPRAMBlock shall set the RAM block to valid and assume it to be changed if the default values are copied to

**[SWS\_NvM\_00775]** ⌈The job of the function NvM\_ReadPRAMBlock shall set the request result to NVM\_REQ\_OK if the NV block was copied successfully from NV

**[SWS\_NvM\_00776]** ⌈The job of the function NvM\_ReadPRAMBlock shall set the

**[SWS\_NvM\_00777]** ⌈The job of the function NvM\_ReadPRAMBlock shall report no

**[SWS\_NvM\_00778]** ⌈The job of the function NvM\_ReadPRAMBlock shall set the

**[SWS\_NvM\_00779]** ⌈The job of the function NvM\_ReadPRAMBlock shall report

request result to NVM\_REQ\_NV\_INVALIDATED if the MemIf reports

error to the DEM if the MemIf reports MEMIF\_BLOCK\_INVALID. ⌋ ( )

request result to NVM\_REQ\_INTEGRITY\_FAILED if the MemIf reports

NVM\_E\_INTEGRITY\_FAILED to the DEM if the MemIf reports

invalidate. ⌋ ( )

inconsistent. ⌋ ( )

ROM block. ⌋ ( )

of the NV block to RAM. ⌋ ( )

the RAM successfully. ⌋ ( )

MEMIF\_BLOCK\_INVALID. ⌋ ( )

MEMIF\_BLOCK\_INCONSISTENT. ⌋ ( )

MEMIF\_BLOCK\_INCONSISTENT. ⌋ ( )

)

memory to RAM. ⌋ ( )

110 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00791]** ⌈The job of the function NvM\_ReadPRAMBlock shall set the request result NVM\_REQ\_INTEGRITY\_FAILED if a CRC mismatch occurs. ⌋ ( )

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

**[SWS\_NvM\_00789]** ⌈The job of the function NvM\_ReadPRAMBlock shall load the default values according to processing of NvM\_RestorePRAMBlockDefaults if the

**[SWS\_NvM\_00790]** ⌈The job of the function NvM\_ReadPRAMBlock shall report

NVM\_E\_INTEGRITY\_FAILED to the DEM if a CRC mismatch occurs. ⌋ ( )

a NVRAM block of management type redundant if both NV blocks have been

protection cannot be cleared by NvM\_SetBlockProtection. ⌋ ( )

CRC recalculation over the RAM block data after the copy process [\[SWS\\_NvM\\_00180\]](#page-46-0) if the NV block is configured with CRC, i.e. if

recalculated CRC is not equal to the CRC stored in NV memory. ⌋ ( )

**[SWS\_NvM\_00788]** ⌈NvM\_ReadPRAMBlock: If there are no default values

NvMCalRamBlockCrC == TRUE for the NV block. ⌋ ( )

available, the RAM blocks shall remain invalid. ⌋ ( )

read request passed to the underlying layer fails. ⌋ ( )

successfully from NV memory to RAM. ⌋ ( )

NV memory to RAM. ⌋ ( )

invalidated. ⌋ ( )

111 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00792]** ⌈The NvM module's environment shall have initialized the NvM

Hint: NVRAM common block configuration parameters [\[SWS\\_NvM\\_00028\]](#page-165-4), block

**[SWS\_NvM\_00882]** ⌈The job of the function NvM\_ReadPRAMBlock shall load the default values according to processing of NvM\_RestorePRAMBlockDefaults (also set the request result to NVM\_REQ\_RESTORED\_FROM\_ROM) if the read request passed to the underlying layer fails (MemIf reports MEMIF\_JOB\_FAILED or MEMIF\_BLOCK\_INCONSISTENT) and if the default values are available. ⌋ ( )

management types [\[ECUC\\_NvM\\_00061\]](#page-171-1) and one configured NVRAM block

descriptor are needed for configuration with respected to the function

module before it calls the function NvM\_ReadPRAMBlock. ⌋ ( )

NvM\_ReadPRAMBlock [NVM062].

112 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**8.1.3.2.8 NvM\_WritePRAMBlock**

*Service name:* NvM\_WritePRAMBlock

)

None

block.

error shall be reported. ⌋ (SRS\_Mem\_00017)

*Sync/Async:* Asynchronous *Reentrancy:* Reentrant

*Syntax:* Std\_ReturnType NvM\_WritePRAMBlock(

NvM\_BlockIdType BlockId

*Return value:* Std\_ReturnType E\_OK: request has been accepted

data of the permanent RAM block to its corresponding NV block. ⌋

BlockId The block identifier uniquely identifies one NVRAM block

information about a single NVRAM block.

E\_NOT\_OK: request has not been accepted

*Description:* Service to copy the data of the RAM block to its corresponding permanent RAM

**[SWS\_NvM\_00794]** ⌈The job of the function NvM\_WritePRAMBlock shall copy the

**[SWS\_NvM\_00795]** ⌈The function NvM\_WritePRAMBlock shall test the write protection attribute of the NV block in the administrative part of the corresponding RAM block. In case of failure an NVM\_E\_WRITE\_PROTECTED / (during production)

**[SWS\_NvM\_00796]** ⌈The function NvM\_WritePRAMBlock shall return with

**[SWS\_NvM\_00797]** ⌈The function NvM\_WritePRAMBlock shall return with E\_NOT\_OK, if a locked NVRAM block is referenced by the passed BlockId

parameter. and a DET error (see Section [7.4\)](#page-70-0) shall be emitted. ⌋ ( )

parameters, queue the write request in the job queue and return. ⌋

E\_NOT\_OK, if a write protected NVRAM block is referenced by the passed BlockId

**[SWS\_NvM\_00798]** ⌈The function NvM\_WritePRAMBlock shall take over the given

**[SWS\_NvM\_00799]** ⌈The function NvM\_WritePRAMBlock shall check the NVRAM block protection when the request is enqueued but not again before the request is

descriptor. A NVRAM block descriptor contains all needed

**[SWS\_NvM\_00793]** ⌈

*Service ID[hex]:* 0x17

*Parameters (out):* None

⌋ (SRS\_Mem\_00017)

(SRS\_Mem\_00017)

parameter. ⌋ ( )

(SRS\_Mem\_08541)

executed. ⌋ ( )

*Parameters (in):*

*Parameters (inout):*

113 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

NVM\_MAX\_NUM\_OF\_WRITE\_RETRIES [\[SWS\\_NvM\\_00028\]](#page-165-4) shall prescribe the maximum number of write retries for the job of the function NvM\_WritePRAMBlock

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

**[SWS\_NvM\_00806]** ⌈The configuration parameter

the retry counter. In case of a retry counter overrun, the job of the function

for which a loss of redundancy has been detected.⌋ (SRS\_Mem\_00136)

the permanent RAM block is still in an invalid state, the function

contents to NV memory or after calling explicit synchronization callback

to be processed. ⌋ ( )

is configured with CRC [\[SWS\\_NvM\\_00180\]](#page-46-0). ⌋ ( )

and consider the job as successfully finished if the

block is NVM\_BLOCK\_DATASET. ⌋ ( )

(NvM\_WriteRamBlockToNvm).⌋ ( )

(SRS\_Mem\_08554)

114 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

when RAM block data cannot be written successfully to the corresponding NV block.

**[SWS\_NvM\_00807]** ⌈The job of the function NvM\_WritePRAMBlock shall copy the data content of the RAM block to both corresponding NV blocks if the NVRAM block management type of the processed NVRAM block is NVM\_BLOCK\_REDUNDANT.⌋

NVM\_BLOCK\_REDUNDANT the job of the function NvM\_WritePRAMBlock shall start to copy the data of the RAM block to NV block which has not been read during the jobs started by NvM\_ReadBlock, NvM\_ReadPRAMBlock or NvM\_ReadAll then

**[SWS\_NvM\_00809]** ⌈The job of the function NvM\_WritePRAMBlock shall set

NVM\_REQ\_OK as request result if the passed BlockId references a NVRAM block of type NVM\_BLOCK\_REDUNDANT and at least one of the NV blocks have been

**[SWS\_NvM\_00810]** ⌈The job of the function NvM\_WritePRAMBlock shall set the write protection flag in the administrative block immediately if the NVRAM block is configured with NvMWriteBlockOnce == TRUE and the data has been written

**[SWS\_NvM\_00811]** ⌈The NvM module's environment shall have initialized the NvM

**[SWS\_NvM\_00812]** ⌈The job of the function NvM\_WritePRAMBlock with Block ID 1 shall write the compiled NVRAM configuration ID to the stored NVRAM configuration

Hint: If a pristine ECU is flashed for the first time, such a call invoked by will ensure that after a power-off without a proper shutdown, everything is as expected at the next start-up. Otherwise, the new configuration ID would not be stored in NV RAM

To avoid the situation that in case of redundant NVRAM blocks two different NV blocks are containing different but valid data at the same time, each client of the function NvM\_WritePRAMBlock may call NvM\_InvalidateNvBlock in advance. NVRAM common block configuration parameters [\[SWS\\_NvM\\_00028\]](#page-165-4), block management types [\[ECUC\\_NvM\\_00061\]](#page-171-1) and one configured NVRAM block

**[SWS\_NvM\_00808]** ⌈If the processed NVRAM block is of type

module before it calls the function NvM\_WritePRAMBlock. ⌋ ( )

descriptor are needed in the configuration with respect to the function

continue to copy the other NV block.⌋ ( )

written successfully. ⌋ ( )

successfully to the NV block. ⌋ ( )

NvM\_WritePRAMBlock [NVM062].

and all ROM defaultd would be used.

A macro scan be used to indicate this usage.

ID (block 1). ⌋ ( )

⌋ ( )

( )

Hint:

115 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

validate and assume a RAM block to be changed if the requested RAM block is permanent or after explicit synchronization callback (NvMReadRamBlockFromNvM)

**8.1.3.2.9 NvM\_RestorePRAMBlockDefaults**

*Service name:* NvM\_RestorePRAMBlockDefaults

)

None

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

*Syntax:* Std\_ReturnType NvM\_RestorePRAMBlockDefaults( NvM\_BlockIdType BlockId

*Return value:* Std\_ReturnType E\_OK: request has been accepted

restore the default data to its corresponding permanent RAM block. ⌋

the given parameters, queue the request in the job queue and return. ⌋ ( )

load the default data from a ROM block if a ROM block is configured. ⌋

the parameter NvMInitBlockCallback. ⌋ (SRS\_Mem\_00018)

<span id="page-114-0"></span>**[SWS\_NvM\_00817]** ⌈The NvM module's environment shall call the function NvM\_RestorePRAMBlockDefaults to obtain the default data if no ROM block is configured for a NVRAM block and an application callback routine is configured via

**[SWS\_NvM\_00818]** ⌈The function NvM\_RestorePRAMBlockDefaults shall return with E\_NOT\_OK if the block management type of the given NVRAM block is

NVM\_BLOCK\_DATASET, at least one ROM block is configured and the data index

**[SWS\_NvM\_00819]** ⌈ The job of the function NvM\_RestorePRAMBlockDefaults shall invalidate a RAM block before copying default data to the permanent RAM block or before explicit synchronization callback (NvMReadRamBlockFromNvM) is called.⌋ ( )

**[SWS\_NvM\_00820]** ⌈ The job of the function NvM\_RestorePRAMBlockDefaults shall

BlockId The block identifier uniquely identifies one NVRAM block

information about a single NVRAM block.

E\_NOT\_OK: request has not been accepted

*Description:* Service to restore the default data to its corresponding permanent RAM block.

**[SWS\_NvM\_00814]** ⌈The job of the function NvM\_RestorePRAMBlockDefaults shall

**[SWS\_NvM\_00815]** ⌈The function NvM\_RestorePRAMBlockDefaults shall take over

**[SWS\_NvM\_00816]** ⌈The job of the function NvM\_RestorePRAMBlockDefaults shall

descriptor. A NVRAM block descriptor contains all needed

**[SWS\_NvM\_00813]** ⌈

*Service ID[hex]:* 0x18

*Parameters (out):* None

⌋ (SRS\_Mem\_00018)

(SRS\_Mem\_00018)

(SRS\_Mem\_00018)

points at a NV block. ⌋ ( )

*Parameters (in):*

*Parameters (inout):*

116 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

that is called returns E\_OK and the copy process of the default data to RAM was

**[SWS\_NvM\_00821]** ⌈The job of the function NvM\_RestorePRAMBlockDefaults shall request a recalculation of CRC from a RAM block after the copy process/validation if

**[SWS\_NvM\_00822]** ⌈The NvM module's environment shall have initialized the NvM

Hint: For the block management type NVM\_BLOCK\_DATASET, the application has

NvM\_RestorePRAMBlockDefaults shall leave the block status unchanged and return

InitBlockCallbackFunction configured and the development error detection is enabled

module before it calls the function NvM\_RestorePRAMBlockDefaults. ⌋ ( )

NVRAM common block configuration parameters [\[SWS\\_NvM\\_00028\]](#page-165-4), block management types [\[ECUC\\_NvM\\_00061\]](#page-171-1) and one configured NVRAM block

to ensure that a valid dataset index is selected (pointing to ROM data).

descriptor are needed in the configuration with respect to the function

**[SWS\_NvM\_00884]** ⌈If the block has no ROM default data and no

**[SWS\_NvM\_00886]** ⌈If the block has no default data, it has no

then the NvM\_RestorePRAMBlockDefaults API shall report the error NVM\_E\_BLOCK\_WITHOUT\_DEFAULTS error to the Det module. ⌋ ( )

NvMInitBlockCallback configured for it then the function

successful .⌋ ( )

a CRC is configured for this RAM block. ⌋ ( )

NvM\_RestorePRAMBlockDefaults [NVM062].

E\_NOT\_OK as result. ⌋ ( )

117 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00356]** ⌈The multi block service NvM\_ReadAll shall provide two distinct

Initialize the management data for all NVRAM blocks (see [SWS\\_NvM\\_00304](#page-116-1)

callback(NvM\_ReadRamBlockFromNvm) for those NVRAM blocks which are

Copy data to the permanent RAM blocks or call explicit synchronization

**[SWS\_NvM\_00243]** ⌈The function NvM\_ReadAll shall signal the request to the NvM module and return. The NVRAM Manager shall defer the processing of the requested

<span id="page-116-1"></span>**[SWS\_NvM\_00304]** ⌈The job of the function NvM\_ReadAll shall set each proceeding

**[SWS\_NvM\_00667]** ⌈The job of the function NvM\_ReadAll shall set the multi block

**[SWS\_NvM\_00895]** ⌈The job of the function NvM\_ReadAll shall set the multi block request result to NVM\_REQ\_OK if no job fails with the processing of the NVRAM

**[SWS\_NvM\_00244]** ⌈The job of the function NvM\_ReadAll shall iterate over all user NVRAM blocks, i.e. except for reserved Block Ids 0 (multi block request result) and 1

Note: The two functionalities can be implemented in one loop. ⌋ ( )

block specific request result for NVRAM blocks in advance. ⌋ ( )

ReadAll until all single block job queues are empty. ⌋ ( )

request result to NVM\_REQ\_PENDING in advance. ⌋ ( )

(NV configuration ID), beginning with the lowest Block Id. ⌋ ( )

**8.1.3.3 Asynchronous multi block requests**

void

)

None

configured accordingly.

blocks. ⌋ (SRS\_Mem\_00020)

*Description:* Initiates a multi block read request.

<span id="page-116-0"></span>**8.1.3.3.1 NvM\_ReadAll**

*Service name:* NvM\_ReadAll *Syntax:* void NvM\_ReadAll(

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

**[SWS\_NvM\_00460]** ⌈

*Service ID[hex]:* 0x0c

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

⌋ (SRS\_LIBS\_08533)

functionalities.

ff)

*Parameters (inout):*

118 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00245]** ⌈Blocks of management type NVM\_BLOCK\_DATASET shall not be loaded automatically upon start-up. Thus the selection of blocks, which belong to block management type NVM\_BLOCK\_DATASET, shall not be possible for the

**[SWS\_NvM\_00362]** ⌈ The NvM module shall initiate the recalculation of the RAM

synchronization callback configured and NvmCalcRamBlockCrc == TRUE during

synchronization configured for it then the block owner must provide the related RAM data for the comparison. The call made by NvM to the explicit synchronization 'write'

**[SWS\_NvM\_00364]** ⌈The job of the function NvM\_ReadAll shall treat the data for every recalculated RAM CRC which matches the stored RAM CRC as valid and set

Note: This mechanism enables the NVRAM Manager to avoid overwriting of maybe

configuration ID by comparing the stored NVRAM configuration ID vs. the compiled

**[SWS\_NvM\_00247]** ⌈The job of the function NvM\_ReadAll shall process the normal runtime preparation for all configured NVRAM blocks in case of configuration ID

**[SWS\_NvM\_00670]** ⌈The job of the function NvM\_ReadAll shall set the error/status

**[SWS\_NvM\_00305]** ⌈The job of the function NvM\_ReadAll shall report the extended production error NVM\_E\_REQ\_FAILED to the DEM if the configuration ID cannot be

information field of the corresponding NVRAM block's administrative block to

read because of an error detected by one of the subsequent SW layers. ⌋ ( )

NVM\_REQ\_OK in case of configuration ID match. ⌋ ( )

**[SWS\_NvM\_00246]** ⌈The job of the function NvM\_ReadAll shall validate the

**[SWS\_NvM\_00669]** ⌈NvM\_ReadAll: The NVRAM block with the block ID 1 (redundant type with CRC) shall be reserved to contain the stored NVRAM

CRC for every NVRAM block with a valid permanent RAM block or explicit

If a block processed by the job of the function NvM\_ReadAll has explicit

service NvM\_ReadAll. ⌋ ( )

callback must be successful.

NVRAM configuration ID. ⌋ ( )

configuration ID. ⌋ ( )

match. ⌋ ( )

Note:

the processing of NvM\_ReadAll. ⌋ ( )

the block specific request result to NVM\_REQ\_OK.

still valid RAM data with outdated NV data. ⌋ ( )

119 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00671]** ⌈The job of the function NvM\_ReadAll shall set the error status

**[SWS\_NvM\_00307]** ⌈The job of the function NvM\_ReadAll shall set the error/status information field of the reserved NVRAM block with ID 1 to NVM\_REQ\_NOT\_OK in

**[SWS\_NvM\_00306]** ⌈In case the NvM module can not read the configuration ID because the corresponding NV blocks are empty or invalidated, the job of the

**[SWS\_NvM\_00672]** ⌈In case the NvM module can not read the configuration ID because the corresponding NV blocks are empty or invalidated, the job of the function NvM\_ReadAll shall set the error/status information field in this NVRAM

**[SWS\_NvM\_00673]** ⌈NvM\_ReadAll: In case the NvM module can not read the configuration ID because the corresponding NV blocks are empty or invalidated, NVM module shall update the configuration ID from the RAM block assigned to the reserved NVRAM block with ID 1 according to the new (compiled) configuration ID. The NvM module shall behave the same way as if the configuration ID matched. ⌋ ( )

**[SWS\_NvM\_00248]** ⌈The job of the function NvM\_ReadAll shall ignore a

configuration ID mismatch and behave normal if NvMDynamicConfiguration ==

**[SWS\_NvM\_00249]** ⌈The job of the function NvM\_ReadAll shall process an

NvMResistantToChangedSw == FALSE and NvMDynamicConfiguration == TRUE

**[SWS\_NvM\_00674]** ⌈The job of the function NvM\_ReadAll shall process the normal

**[SWS\_NvM\_00314]** ⌈The job of the function NvM\_ReadAll shall mark every NVRAM block that has been configured with NVM\_WRITE\_BLOCK\_ONCE (TRUE) as write protected if that block is valid and with consistent data. This write protection cannot

NvMResistantToChangedSw == TRUE and NvMDynamicConfiguration == TRUE

extended runtime preparation for all blocks which are configured with

runtime preparation of all NVRAM blocks when they are configured with

block's administrative block to NVM\_REQ\_NV\_INVALIDATED. ⌋ ( )

function NvM\_ReadAll shall not report an extended production error or a production

field of the reserved NVRAM block to NVM\_REQ\_INTEGRITY\_FAILED if the configuration ID cannot be read because of an error detected by one of the subsequent SW layers. The NvM module shall behave in the same way as if a

configuration ID mismatch was detected. ⌋ ( )

the case of configuration ID mismatch. ⌋ ( )

error to the DEM. ⌋ ( )

FALSE [\[SWS\\_NvM\\_00028\]](#page-165-4). ⌋ ( )

and configuration ID mismatch occurs. ⌋ ( )

and if a configuration ID mismatch occurs. ⌋ ( )

be cleared by NvM\_SetBlockProtection. ⌋ ( )

120 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

configuration ID from the RAM block assigned to the reserved NVRAM block with ID 1 according to the new (compiled) configuration ID, mark the NVRAM block to be written during NvM\_WriteAll and request a CRC recalculation if a configuration ID

**[SWS\_NvM\_00310]** ⌈The job of the function NvM\_ReadAll shall update the

**[SWS\_NvM\_00315]** ⌈The job of the function NvM\_ReadAll shall only invalidate a NVRAM block of management type NVM\_BLOCK\_REDUNDANT if both NV blocks

**[SWS\_NvM\_00718]** ⌈ The NvM module's environment shall use the multi block

or to do the explicit synchronization for configured blocks during start-up

permanent RAM blocks or call explicit synchronization callback

NvmSelectBlockForReadall == TRUE.⌋ ( )

starting to iterate over all user NVRAM blocks. ⌋ ( )

having processed all user NVRAM blocks. ⌋ ( )

(NvM\_ReadRamBlockFromNvm) for blocks which are configured with

request NvM\_ReadAll to load and validate the content of configured permanent RAM

<span id="page-119-0"></span>**[SWS\_NvM\_00118]** ⌈ The job of the function NvM\_ReadAll shall process only the

**[SWS\_NvM\_00287]** ⌈The job of the function NvM\_ReadAll shall set the request result to NVM\_REQ\_BLOCK\_SKIPPED for each NVRAM block configured to be processed by the job of the function NvM\_ReadAll (NvMSelectBlockForReadAll is checked) and which has not been read during processing of the NvM\_ReadAll job. ⌋

**[SWS\_NvM\_00426]** ⌈If configured by NvMDrvModeSwitch, the job of the function NvM\_ReadAll shall switch the mode of each memory device to "fast-mode" before

**[SWS\_NvM\_00427]** ⌈If configured by NvMDrvModeSwitch, the job of the function NvM\_ReadAll shall switch the mode of each memory device to "slow-mode" after

**[SWS\_NvM\_00308]** ⌈The job of the function NvM\_ReadAll shall load the ROM default data to the corresponding RAM blocks and set the error/status field in the administrative block to NVM\_REQ\_OK when processing the extended runtime

**[SWS\_NvM\_00309]** ⌈When executing the extended runtime preparation, the job of the function NvM\_ReadAll shall treat the affected NVRAM blocks as invalid or blank in order to allow rewriting of blocks configured with NVM\_BLOCK\_WRITE\_ONCE ==

have been invalidated. ⌋ ( )

[\[SWS\\_NvM\\_00091\]](#page-41-4). ⌋ ( )

( )

preparation. ⌋ ( )

TRUE. ⌋ ( )

121 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

mismatch occurs and if the NVRAM block is configured with

to TRUE, including NvM\_WriteBlock and NvM\_WritePRAMBlock.⌋ ( )

**[SWS\_NvM\_00311]** ⌈The NvM module shall allow applications to send any request for the reserved NVRAM Block ID 1 if (and only if) NvMDynamicConfiguration is set

**[SWS\_NvM\_00312]** ⌈The NvM module shall not send a request for invalidation of the reserved configuration ID NVRAM block to the underlying layer, unless requested so by the application. This shall ensure that the NvM module's environment can rely on this block to be only invalidated at the first start-up of the ECU or if desired by the

**[SWS\_NvM\_00313]** ⌈In case of a Configuration ID match, the job of the function NvM\_ReadAll shall not automatically write to the Configuration ID block stored in the

**[SWS\_NvM\_00288]** ⌈The job of the function NvM\_ReadAll shall initiate a read

**[SWS\_NvM\_00290]** ⌈The job of the function NvM\_ReadAll shall set the block specific request result to NVM\_REQ\_OK if the job has successfully copied the

**[SWS\_NvM\_00342]** ⌈The job of the function NvM\_ReadAll shall set the block specific request result to NVM\_REQ\_NV\_INVALIDATED if the MemIf reports

**[SWS\_NvM\_00676]** ⌈The job of the function NvM\_ReadAll shall report no error to

- NvMRomBlockDataAddress is not configured (no ROM block with default data is

**[SWS\_NvM\_00360]** ⌈The job of the function NvM\_ReadAll shall set the block

- NvMInitBlockCallback is not configured (no init callback) for the block. ⌋ ( )

**[SWS\_NvM\_00677]** ⌈The job of the function NvM\_ReadAll shall report

NVM\_E\_INTEGRITY\_FAILED to the DEM if the MemIf reports

NVM\_BLOCK\_REDUNDANT [\[SWS\\_NvM\\_00118\]](#page-119-0), where the read attempt of the first

attempt on the second NV block for each NVRAM block of type

NvMDynamicConfiguration == TRUE. ⌋ ( )

application. ⌋ ( )

reserved NVRAM block 1. ⌋ ( )

MEMIF\_BLOCK\_INVALID. ⌋ ( )

available) for the block and

MEMIF\_BLOCK\_INCONSISTENT. ⌋ ( )

block fails (see also [SWS\\_NvM\\_00531\)](#page-34-1). ⌋ ( )

corresponding NV block from NV memory to RAM. ⌋ ( )

the DEM if the MemIf reports MEMIF\_BLOCK\_INVALID. ⌋ ( )

specific request result to NVM\_REQ\_INTEGRITY\_FAILED if: - the MemIf reports MEMIF\_BLOCK\_INCONSISTENT and

122 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

Note: After the production of an ECU / a car, on the production line all blocks shall have been written with valid data (may be default data) and all diagnostic events (errors) shall have been deleted. If the process does not allow to write all NV blocks during production than the NvM will report diagnostic events (errors) because of blocks that were never written and reported as MEMIF\_BLOCK\_INCONSISTENT by

**[SWS\_NvM\_00361]** ⌈The job of the function NvM\_ReadAll shall set the block

- NvMInitBlockCallback is not configured (no init callback) for the block. ⌋ ( )

**[SWS\_NvM\_00678]** ⌈The job of the function NvM\_ReadAll shall report

- NvMRomBlockDataAddress is not configured (no ROM block with default data is

NVM\_E\_REQ\_FAILED to the DEM, if the MemIf reports MEMIF\_JOB\_FAILED. ⌋ ( )

**[SWS\_NvM\_00291]** ⌈The job of the function NvM\_ReadAll shall set the block specific request result to NVM\_REQ\_OK if the corresponding block management type is NVM\_BLOCK\_REDUNDANT and the function has successfully copied one of

**[SWS\_NvM\_00292]** ⌈ The job of the function NvM\_ReadAll shall request a CRC recalculation over the RAM block data after the copy process [SWS\\_NvM\\_00180](#page-46-0) if the NV block is configured with CRC, , i.e. if NvMCalRamBlockCrC == TRUE for the

**[SWS\_NvM\_00293]** ⌈The job of the function NvM\_ReadAll shall load the default values to the RAM blocks according to the processing of NvM\_RestoreBlockDefaults (also set the corresponding request result to NVM\_REQ\_RESTORED\_FROM\_ROM)

if the recalculated CRC is not equal to the CRC stored in NV memory and if the

**[SWS\_NvM\_00679]** ⌈The job of the function NvM\_ReadAll shall load the default values to the RAM blocks according to the processing of NvM\_RestoreBlockDefaults (also set the request result to NVM\_REQ\_RESTORED\_FROM\_ROM) if the read request passed to the underlying layer fails (MemIf reports MEMIF\_JOB\_FAILED or

MEMIF\_BLOCK\_INCONSISTENT) and if the default values are available. ⌋ ( )

**[SWS\_NvM\_00294]** ⌈ The job of the function NvM\_ReadAll shall report NVM\_E\_INTEGRITY\_FAILED to the DEM if a CRC mismatch occurs.⌋ ()

**[SWS\_NvM\_00680]** ⌈NvM\_ReadAll: If the read request passed to the underlying layer fails and there are no default values available, the job shall leave the RAM

specific request result to NVM\_REQ\_NOT\_OK if: - the MemIf reports MEMIF\_JOB\_FAILED and

the NV blocks from NV memory to RAM. ⌋ ( )

default values are available. ⌋ ( )

available) for the block and

MemIf.

NV block.⌋ ()

blocks invalid. ⌋ ( )

123 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00719]** ⌈The NvM module's environment shall have initialized the NvM

**[SWS\_NvM\_00295]** ⌈The job of the function NvM\_ReadAll shall set a block specific

- NvMRomBlockDataAddress is not configured (no ROM block with default data is

NVM\_E\_REQ\_FAILED to the DEM if the referenced NVRAM Block is not configured

**[SWS\_NvM\_00301]** ⌈The job of the function NvM\_ReadAll shall set the multi block request result to NVM\_REQ\_NOT\_OK if the job fails with the processing of at least

Note: The idea behind using the single block callbacks also for multi-block requests

A single-block callback issued from a multi-block request (e.g. NvM\_ReadAll)

If the RTE is initialized after or during the asynchronous multi-block request

 For those RTE events that got lost during the initialization: the RTE will start those software components and the software components either query the status of the NV block they want to access or request that NV block to be read. This is exactly the same behavior if the single-block callbacks would not be

**[SWS\_NvM\_00251]** ⌈The job of the function NvM\_ReadAll shall mark a NVRAM block as "valid/unmodified" if NV data has been successfully loaded to the RAM

**[SWS\_NvM\_00367]** ⌈The job of the function NvM\_ReadAll shall set a RAM block to valid and assume it to be changed if the job has successfully copied default values to

are overwritten during the RTE initialization (see SWS\_Rte\_2536). After its initialization, the RTE can use the "surviving" RTE events to start software components even before the complete multi-block request (e.g.

(e.g. NvM\_ReadAll), all or some of these RTE events will get lost because they

<span id="page-122-0"></span>**[SWS\_NvM\_00281]** ⌈If configured by NvMSingleBlockCallback, the job of the function NvM\_ReadAll shall call the single block callback after having completely

- NvMInitBlockCallback is not configured (no init callback) for the block. ⌋ ( )

**[SWS\_NvM\_00302]** ⌈The job of the function NvM\_ReadAll shall report

with CRC and the corresponding job process has failed. ⌋ ( )

request result to NVM\_REQ\_INTEGRITY\_FAILED if:

- a CRC mismatch occurs and

available) for the block and

one NVRAM block. ⌋ ( )

processed a NVRAM block. ⌋ ( )

is to speed up the software initialization process:

NvM\_ReadAll) has been finished.

used in multi-block requests.

module before it calls the function NvM\_ReadAll. ⌋ ( )

the corresponding RAM. ⌋ ( )

Block. ⌋ ( )

will result in an RTE event.

124 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

The DEM shall already be able to accept error notifications.

[NVM062], [\[SWS\\_NvM\\_00069\]](#page-33-3).

NVRAM common block configuration parameters [\[SWS\\_NvM\\_00028\]](#page-165-4), block management types [\[ECUC\\_NvM\\_00061\]](#page-171-1) and all configured NVRAM block

descriptors are needed in the configuration with respect to the function NvM\_ReadAll

125 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

<span id="page-124-0"></span>**[SWS\_NvM\_00018]** ⌈ The job of the function NvM\_WriteAll shall synchronize the contents of permanent RAM blocks to their corresponding NV blocks or call explicit

**[SWS\_NvM\_00733]** ⌈If NVRAM block ID 1 (which holds the configuration ID of the memory layout) is marked as "to be written during NvM\_WriteAll", the job of the function NvM\_WriteAll shall write this block in a final step (last write operation) to prevent memory layout mismatch in case of a power loss failure during write

**[SWS\_NvM\_00254]** ⌈The function NvM\_WriteAll shall signal the request to the NvM module and return. The NVRAM Manager shall defer the processing of the requested

**[SWS\_NvM\_00896]** ⌈The job of the function NvM\_WriteAll shall set the multi block request result to NVM\_REQ\_OK if no job fails with the processing of the NVRAM

**[SWS\_NvM\_00252]** ⌈The job of the function NvM\_WriteAll shall process only the

(NvM\_WriteRamBlockToNvm) for all blocks for which the corresponding NVRAM

**[SWS\_NvM\_00549]** ⌈The job of the function NvM\_ WriteAll shall set each proceeding block specific request result for NVRAM blocks and the multi block

synchronization callback (NvM\_WriteRamBlockToNvm) on shutdown.⌋

**8.1.3.3.2 NvM\_WriteAll**

*Service name:* NvM\_WriteAll *Syntax:* void NvM\_WriteAll(

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

void

)

None

*Description:* Initiates a multi block write request.

WriteAll until all single block job queues are empty. ⌋ ( )

request result to NVM\_REQ\_PENDING in advance. ⌋ ( )

permanent RAM blocks or call explicit synchronization callback

block parameter NvMSelectBlockForWriteAll is configured to true. ⌋ ( )

**[SWS\_NvM\_00461]** ⌈

*Service ID[hex]:* 0x0d

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

⌋ (SRS\_LIBS\_08535)

(SRS\_LIBS\_08535)

operation. ⌋ ( )

blocks. ⌋ (SRS\_Mem\_00020)

*Parameters (inout):*

126 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00430]** ⌈If configured by NvMDrvModeSwitch, the job of the function NvM\_WriteAll shall set the mode of each memory device to "fast-mode" before

**[SWS\_NvM\_00431]** ⌈If configured by NvMDrvModeSwitch, the job of the function NvM\_WriteAll shall set the mode of each memory device to "slow-mode" after having

**[SWS\_NvM\_00681]** ⌈If configured by NvMDrvModeSwitch, the job of the function NvM\_WriteAll shall set the mode of each memory device to "slow-mode" after the

**[SWS\_NvM\_00432]** ⌈The job of the function NvM\_WriteAll shall check the write-

**[SWS\_NvM\_00682]** ⌈The job of the function NvM\_WriteAll shall check the

**[SWS\_NvM\_00433]** ⌈The job of the function NvM\_WriteAll shall only write the content of a RAM block to its corresponding NV block for non write-protected

**[SWS\_NvM\_00474]** ⌈The job of the function NvM\_WriteAll shall correct the

user (application) should ensure that redundant block is read (e.g. during

redundant data (if configured) if the redundancy has been lost. In this case the job of the function NvM\_WriteAll shall ignore write protection for this block in order to be

**Note:** If NvM implementation detects loss of redundancy during read operation the

NvM\_ReadAll by configuring the block to be read during NvM\_ReadAll). If the block

is not read then the NVM will not be able to correct the redundant block's data.

**[SWS\_NvM\_00434]** ⌈The job of the function NvM\_WriteAll shall skip every write-

**[SWS\_NvM\_00750]** ⌈ The job of the function NvM\_WriteAll shall skip every locked

**[SWS\_NvM\_00854]** ⌈The job of the function NvM\_WriteAll shall skip an NVRAM block if the NvMBlockUseCRCCompMechanism attribute is set to true and the RAM block CRC calculated by the write job is equal to the CRC calculated during the last successful read or write job. This mechanism shall not be applied to blocks for which

starting to iterate over all non-reserved NVRAM blocks. ⌋ ( )

processed all non-reserved NVRAM blocks. ⌋ ( )

protection for each RAM block in advance. ⌋ ( )

NVRAM blocks. ⌋ ( )

able to repair it.⌋ ( )

function NvM\_CancelWriteAll has canceled the job. ⌋ ( )

"valid/modified" state for each RAM block in advance. ⌋ ( )

protected NVRAM block without error notification. ⌋ ( )

a loss of redundancy has been detected.⌋ (SRS\_Mem\_00136)

NVRAM block without error notification. ⌋ ( )

127 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00298]** ⌈The job of the function NvM\_WriteAll shall set the request result to NVM\_REQ\_BLOCK\_SKIPPED for each NVRAM block configured to be processed by the job of the function NvM\_WriteAll (NvMSelectBlockForWriteAll is checked) and which has not been written during processing of the NvM\_WriteAll job.

NVM\_BLOCK\_DATASET, the job of the function NvM\_WriteAll shall copy only the RAM block to the corresponding NV block which is selected via the data index in the

**[SWS\_NvM\_00253]** ⌈The job of the function NvM\_WriteAll shall request a CRC recalculation and renew the CRC from a NVRAM block before writing the data if a

**[SWS\_NvM\_00683]** ⌈The job of the function NvM\_WriteAll shall set the block specific request result to NVM\_REQ\_NOT\_OK if the write retry counter becomes

NVM\_E\_REQ\_FAILED to the DEM if the write retry counter becomes greater than

management type of the processed NVRAM block is NVM\_BLOCK\_REDUNDANT.⌋

NVM\_BLOCK\_REDUNDANT the job of the function NvM\_WriteAll shall start to copy the data of the RAM block to NV block which has \_not\_ been read during the jobs started by NvM\_ReadBlock, NvM\_ReadPRAMBlock or NvM\_ReadAll then continue

**[SWS\_NvM\_00337]** ⌈The job of the function NvM\_WriteAll shall set the single block

NVM\_BLOCK\_REDUNDANT and at least one of the NV blocks has been written

request result to NVM\_REQ\_OK if the processed NVRAM block is of type

**[SWS\_NvM\_00762**] ⌈The job of the function NvM\_WriteAll shall copy the data content of the RAM block to both corresponding NV blocks if the NVRAM block

greater than the configured NVM\_MAX\_NUM\_OF\_WRITE\_RETRIES. ⌋ ( )

**[SWS\_NvM\_00684]** ⌈The job of the function NvM\_WriteAll shall report

the configured NVM\_MAX\_NUM\_OF\_WRITE\_RETRIES. ⌋ ( )

**[SWS\_NvM\_00763]** ⌈If the processed NVRAM block is of type

**[SWS\_NvM\_00296]** ⌈The job of the function NvM\_WriteAll shall check the number of write retries by a write retry counter to avoid infinite loops. Each unsuccessful result reported by the MemIf module shall be followed by an increment of the retry counter.

**[SWS\_NvM\_00339]** ⌈In case of NVRAM block management type

CRC is configured for this NVRAM block. ⌋ (SRS\_LIBS\_08535)

⌋ ( )

⌋ ( )

( )

to copy the other NV block.⌋ ( )

successfully. ⌋ ( )

administrative block. ⌋ ( )

128 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

<span id="page-127-0"></span>**[SWS\_NvM\_00238]** ⌈The job of the function NvM\_WriteAll shall complete the job in

a non-destructive way for the NVRAM block currently being processed if a

NVM\_REQ\_CANCELED in case of cancellation of NvM\_WriteAll. ⌋ ( )

code condition, due to a failed NVRAM block write, to the DEM. ⌋ ( )

module before it calls the function NvM\_WriteAll. ⌋ ( )

blocks fails. ⌋ ( )

administrative block. ⌋ ( )

calls the function NvM\_WriteAll.

[NVM062], [\[SWS\\_NvM\\_00069\]](#page-33-3).

cancellation of NvM\_WriteAll is signaled by a call of NvM\_CancelWriteAll. ⌋ ( )

**[SWS\_NvM\_00237]** ⌈The NvM module shall set the multi block request result to

**[SWS\_NvM\_00685]** ⌈NvM\_WriteAll: The NvM module shall anyway report the error

**[SWS\_NvM\_00318]** ⌈The job of the function NvM\_WriteAll shall set the multi block request result to NVM\_REQ\_NOT\_OK if processing of one or even more NVRAM

**[SWS\_NvM\_00329]** ⌈If the job of the function NvM\_WriteAll has successfully written data to NV memory for a NVRAM block configured with NvMWriteBlockOnce == TRUE, the job shall immediately set the corresponding write protection flag in the

**[SWS\_NvM\_00720]** ⌈The NvM module's environment shall have initialized the NvM

No other multiblock request shall be pending when the NvM module's environment

Note: To avoid the situation that in case of redundant NVRAM blocks two different NV blocks are containing different but valid data at the same time, each client of the

descriptors are needed in the configuration with respect to the NvM\_WriteAll function

NVRAM common block configuration parameters [\[SWS\\_NvM\\_00028\]](#page-165-4), block management types [\[ECUC\\_NvM\\_00061\]](#page-171-1) and all configured NVRAM block

NvM\_WriteAll service may call NvM\_InvalidateNvBlock in advance.

129 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00862]** ⌈The job of the function NvM\_ValidateAll shall set the block specific request result to NVM\_REQ\_OK if the RAM block was successfully

**8.1.3.3.3 NvM\_ValidateAll**

*Service name:* NvM\_ValidateAll *Syntax:* void NvM\_ValidateAll(

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

)

None

*Description:* Initiates a multi block validation request.

**[SWS\_NvM\_00856]** ⌈If auto validation is configured for an NVRAM Block

RAM Block status to "VALID / CHANGED".⌋ (SRS\_Mem\_00137)

shall be processed by the NvM\_MainFunction.⌋ (SRS\_Mem\_00137)

(NvMBlockUseAutoValidation == TRUE), the function NvM\_ValidateAll shall set the

**[SWS\_NvM\_00857]** ⌈For blocks which meet the conditions of SWS\_NvM\_00856 and in addition have CRC calculation in RAM configured the function NvM\_ValidateAll shall request the recalculation of CRC in the background, i.e. the CRC recalculation

Note: In case that EcuM fixed is used the function NvM\_ValidateAll can be accessed

**[SWS\_NvM\_00858]** ⌈The function NvM\_ValidateAll shall signal the request to the NvM module and return. The NVRAM Manager shall defer the processing of the requested NvM\_ValidateAll function until all single block job queues are empty.⌋

**[SWS\_NvM\_00859]** ⌈The NvM module's environment shall have initialized the NvM

**[SWS\_NvM\_00860]** ⌈The job of the function NvM\_ValidateAll shall process only the

(NvM\_WriteRamBlockToNvm) for all blocks for which the corresponding NVRAM

**[SWS\_NvM\_00861]** ⌈The job of the function NvM\_ValidateAll shall set each proceeding block specific request result for NVRAM blocks and the multi block

request result to NVM\_REQ\_PENDING in advance.⌋ (SRS\_Mem\_00137)

module before it calls the function NvM\_ValidateAll.⌋ (SRS\_Mem\_00137)

permanent RAM blocks or call explicit synchronization callback

Block parameter NvMBlockUseAutoValidation is configured to true.⌋

void

**[SWS\_NvM\_00855]** ⌈

*Service ID[hex]:* 0x19

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Mem\_00137)

via a configured callout.

(SRS\_Mem\_00137)

(SRS\_Mem\_00137)

validated.⌋ (SRS\_Mem\_00137)

*Parameters (inout):*

130 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

131 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00915]** ⌈ If a NATIVE block that has either permanent RAM or explicit synchronization is processed by the NvM\_FirstInitAll and it has default data (ROM or

*Description:* The function initiates a multi block first initialization request. The job of the function

For each processed block, the job of the function will either write it with default data (if it is not of type DATASET and it has default data) or invalidate the block (if it is of

The term "default data" means the data from the ROM block (if any) or the one

If NvM\_FirstInitAll is called after NvM\_ReadAll, then an inconsistency between the NvM user's expectation of RAM block contents and the actual RAM block contents can occur. Even worse, also concurrent writes to the RAM block content from NvM user side and NvM\_FirstInitAll could occur. Hence, calling NvM\_FirstInitAll after

**[SWS\_NvM\_00912]** ⌈ The job of the function NvM\_FirstInitAll shall also process the block with ID 1 (which holds the configuration ID of the NvM module), if this block has

**[SWS\_NvM\_00914]** ⌈ If a NATIVE block that is processed by the NvM\_FirstInitAll has

been configured to be processed by it and dynamic configuration is enabled. ⌋

**[SWS\_NvM\_00913]** ⌈ If a block of type NATIVE that is processed by the NvM\_FirstInitAll has default data, it shall be written with its default data. ⌋

neither permanent RAM nor explicit synchronization then that block shall be processed by using the internal NvM buffer as its RAM and, upon processing, its

provided inside the InitBlockCallback (if any) by the related block owner.

(i.e. not corrupted) or not, when processing it.

does not care if a block exists in the non-volatile memory or not OR if it is valid

**8.1.3.3.4 NvM\_FirstInitAll**

*Service name:* NvM\_FirstInitAll *Syntax:* void NvM\_FirstInitAll(

*Sync/Async:* Asynchronous *Reentrancy:* Non Reentrant

)

None

type DATASET or without default data).

NvM\_ReadAll should generally be avoided.

RAM block state shall be left untouched. ⌋

In light of the above, the following requirements apply:

void

**[SWS\_NvM\_91001]** ⌈

*Service ID[hex]:* 0x14

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

132 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00925]** ⌈ If the writing of a block of type NATIVE with its default data

fails, the job of the function NvM\_FirstInitAll shall set the request result to

Init Callback) then the blocks RAM will be updated with the default data, just like for

**[SWS\_NvM\_00916]** ⌈ If a block of type REDUNDANT that is processed by the NvM\_FirstInitAll has default data, both block instances shall be written with that

NvM\_FirstInitAll has neither permanent RAM nor explicit synchronization then that block shall be processed by using the internal NvM buffer as its RAM and, upon

**[SWS\_NvM\_00918]** ⌈ If a REDUNDANT block that has either permanent RAM or explicit synchronization is processed by the NvM\_FirstInitAll and it has default data (ROM or Init Callback) then the blocks RAM will be updated with the default data, just

NvM\_FirstInitAll does not have default data, it shall be invalidated using the same

**[SWS\_NvM\_00920]** ⌈ If a block of type REDUNDANT that is processed by the

NvM\_FirstInitAll does not have default data, both block instances shall be invalidated

**[SWS\_NvM\_00921]** ⌈ If a NATIVE block that is processed by the NvM\_FirstInitAll has only the Init Callback configured and the return value of the callback is not E\_OK

**[SWS\_NvM\_00917]** ⌈ If a REDUNDANT block that is processed by the

**[SWS\_NvM\_00919]** ⌈ If a block of type NATIVE that is processed by the

then the job of the function NvM\_FirstInitAll shall invalidate the block. ⌋

**[SWS\_NvM\_00922]** ⌈ If a REDUNDANT block that is processed by the

NvM\_FirstInitAll has only the Init Callback configured and the return value of the callback is not E\_OK then the job of the function NvM\_FirstInitAll shall invalidate both

Note: An Init Callback returning something else than E\_OK is interpreted as a runtime decision of the block owner not to provide default data via this callback. In this case, in order for the state of the block not to remain ambiguous, it is invalidated.

**[SWS\_NvM\_00923]** ⌈ The job of the function NvM\_FirstInitAll shall invalidate all blocks that are of type DATASET and that have been configured to be processed by

**[SWS\_NvM\_00924]** ⌈ The job of the function NvM\_FirstInitAll shall invalidate all NV block instances of a block of type DATASET, if the block was configured to be

the processing of a "restore block defaults" request. ⌋

processing, its RAM block state shall be left untouched. ⌋

like for the processing of a "restore block defaults" request. ⌋

using the same mechanism as for NvM\_InvalidateNvBlock. ⌋

mechanism as for NvM\_InvalidateNvBlock. ⌋

instances of the block. ⌋

it. ⌋

processed by it. ⌋

NVM\_REQ\_NOT\_OK. ⌋

default data. ⌋

133 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00933]** ⌈ The locked status of a block shall be completely ignored by the

**[SWS\_NvM\_00926]** ⌈ If the writing of a block of type REDUNDANT with its default data fails for both instances, the job of the function NvM\_FirstInitAll shall set the

**[SWS\_NvM\_00927]** ⌈ If the invalidation of a block of type NATIVE fails, the job of the

**[SWS\_NvM\_00928]** ⌈ If the invalidation of a block of type REDUNDANT fails for at least one of the two block instances, the job of the function NvM\_FirstInitAll shall set

Note: Since the purpose of the FirstInitAll is to have all selected NvM blocks in a well defined state (either written successfully with the default data or invalidated), if one of the two duplicates of the REDUNDANT block was not invalidated successfully, this

**[SWS\_NvM\_00929]** ⌈ If the invalidation of a block of type DATASET fails for at least one of its NV block instances then the job of the function NvM\_FirstInitAll shall set

Note: Since the purpose of the FirstInitAll is to have all selected NvM blocks in a well defined state if at least one of the NV block instances of the DATASET block was not invalidated successfully, this has to be known. The NvM\_FirstInitAll processing of blocks of type DATASET implies invalidating all NV block instances of all processed

**[SWS\_NvM\_00930]** ⌈ Blocks without permanent RAM block and without explicit synchronization can be configured to be processed by the NvM\_FirstInitAll. ⌋

**[SWS\_NvM\_00931]** ⌈ The write protection status of a block shall be completely

NvM\_FirstInitAll or by the block owner (which must know about the execution of the NvM\_FirstInitAll function and related job). This is due to the fact that, upon successful completion of the job of the NvM\_FirstInitAll, all selected blocks must have a well

**[SWS\_NvM\_00932]** ⌈ The write block once functionality shall not be triggered by

Note: The reason behind this is to allow the blocks that are Write Once Only to be written via the NvM\_WriteBlock API with valid values, after being initialized by the job

Note: The block write protection needs to be handled by the caller of the

function NvM\_FirstInitAll shall set the request result to NVM\_REQ\_NOT\_OK. ⌋

has to be known. This is not like the "write" case (see requirements

SWS\_NvM\_00284 and SWS\_NvM\_00274 for more details).

request result to NVM\_REQ\_NOT\_OK. ⌋

the request result to NVM\_REQ\_NOT\_OK. ⌋

the request result to NVM\_REQ\_NOT\_OK. ⌋

ignored by the NvM\_FirstInitAll functionality. ⌋

blocks of type DATASET.

known and well defined state.

of the function NvM\_FirstInitAll.

NvM\_FirstInitAll functionality. ⌋

NvM\_FirstInitAll. ⌋

134 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

Note: The block locking needs to be handled by the caller of the NvM\_FirstInitAll or by the block owner (which must know about the execution of the NvM\_FirstInitAll function and related job). This is due to the fact that, upon successful completion of the job of the NvM\_FirstInitAll, all selected blocks must have a well known and well

synchronization has been successfully written into the non-volatile memory by the job

**[SWS\_NvM\_00934]** ⌈ If a block that has either permanent RAM or explicit

**[SWS\_NvM\_00935]** ⌈ If a block that has either permanent RAM or explicit synchronization has been successfully invalidated by the job of the function

**[SWS\_NvM\_00938]** ⌈ If the NvM module is not initialized and the function

**[SWS\_NvM\_00939]** ⌈ If a multi block operation is PENDING and the function

Note: The error NVM\_E\_BLOCK\_PENDING is used to indicate that another

multiblock operation is accepted but not completed by NvM. This is due to the fact that the NvM module can only accept and process one multiblock operation at a time.

**[SWS\_NvM\_00940]** ⌈ The job of the function NvM\_FirstInitAll shall set the multi block request result to NVM\_REQ\_NOT\_OK if processing of one or even more NVRAM

return without performing any other activities. ⌋

return without performing any other activities. ⌋

NvM\_FirstInitAll then its RAM block state shall be left untouched. ⌋

of the function NvM\_FirstInitAll then its RAM block state shall be set to VALID /

**[SWS\_NvM\_00936]** ⌈ The job of the function NvM\_FirstInitAll shall not be started while there are single block requests that need to be processed by the NvM module.

**[SWS\_NvM\_00937]** ⌈ The job of the function NvM\_FirstInitAll, once started, shall not be interrupted by any single block requests except write requests for immediate

NvM\_FirstInitAll is called, it shall report the Det error NVM\_E\_NOT\_INITIALIZED and

NvM\_FirstInitAll is called, it shall report the Det error NVM\_E\_BLOCK\_PENDING and

defined state.

UNCHANGED. ⌋

⌋

blocks. ⌋

blocks fails. ⌋

135 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**8.1.3.4 Callback notification of the NvM module**

( )

**[SWS\_NvM\_00462]** ⌈

*Service ID[hex]:* 0x11

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

*Parameters (inout):*

⌋ ()

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

> Read finished & OK Write finished & OK Erase finished & OK

configuration parameters. ⌋ ( )

(callback/polling). ⌋ ( )

*Service name:* NvM\_JobEndNotification *Syntax:* void NvM\_JobEndNotification( void

)

None

without error.

Emulation) to signal end of job state with or without error.

**8.1.3.4.1 NVRAM Manager job end notification without error**

underlying memory abstraction to signal end of job without error. Note: Successful job end notification of the memory abstraction:

**[SWS\_NvM\_00438]** ⌈The NvM module shall provide callback functions to be used by

Note: The file NvM\_Cbk.h is to be included by the underlying memory driver layers. ⌋

*Description:* Function to be used by the underlying memory abstraction to signal end of job

**[SWS\_NvM\_00111]** ⌈The callback function NvM\_JobEndNotification is used by the

This routine might be called in interrupt context, depending on the calling function. All

The function NvM\_JobEndNotification is affected by the common [\[SWS\\_NvM\\_00028\]](#page-165-4)

memory abstraction modules should be configured to use the same mode

**[SWS\_NvM\_00440]** ⌈The NvM module shall only provide the callback function NvM\_JobEndNotification if polling mode is disabled via NvMPollingMode.

the underlying memory abstraction (EEPROM abstraction / FLASH EEPROM

136 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**8.1.3.4.2 NVRAM Manager job end notification with error** 

*Description:* Function to be used by the underlying memory abstraction to signal end of job with

**[SWS\_NvM\_00112]** ⌈The callback function NvM\_JobErrorNotification is to be used

This routine might be called in interrupt context, depending on the calling function. All

memory abstraction modules should be configured to use the same mode

The function NvM\_JoberrorNotification is affected by the common

[\[SWS\\_NvM\\_00028\]](#page-165-4) configuration parameters. ⌋ ( )

**[SWS\_NvM\_00441]** ⌈The NvM module shall only provide the callback function NvM\_JobErrorNotification if polling mode is disabled via NvMPollingMode.

by the underlying memory abstraction to signal end of job with error. Note: Unsuccessful job end notification of the memory abstraction:

**[SWS\_NvM\_00463]** ⌈

*Service ID[hex]:* 0x12

*Parameters (in):* None

*Parameters (out):* None *Return value:* None

⌋ (SRS\_Mem\_00125)

(callback/polling). ⌋ ( )

*Parameters (inout):*

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* NvM\_JobErrorNotification *Syntax:* void NvM\_JobErrorNotification( void

None

error.

 Read aborted or failed Write aborted or failed Erase aborted or failed

)

137 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

These functions are directly called by the Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non

<span id="page-136-0"></span>**[SWS\_NvM\_00256]** ⌈The function NvM\_MainFunction shall perform the processing

**[SWS\_NvM\_00333]** ⌈The function NvM\_MainFunction shall perform the CRC

over the job to the lower layers) after CRC calculation for this block has been

recalculation if requested for a NVRAM block in addition to [SWS\\_NvM\\_00256.](#page-136-0) ⌋ ( )

**[SWS\_NvM\_00334]** ⌈The NvM module shall only start writing of a block (i.e. hand

**[SWS\_NvM\_00257]** ⌈The NvM module shall only do/start job processing, queue management and CRC recalculation if the NvM\_Init function has internally set an

**[SWS\_NvM\_00258]** ⌈The function NvM\_MainFunction shall restart a destructively canceled request caused by an immediate priority request after the NvM module has

**[SWS\_NvM\_00259]** ⌈The function NvM\_MainFunction shall supervise the immediate priority queue (if configured) regarding the existence of immediate priority requests. ⌋

**[SWS\_NvM\_00346]** ⌈If polling mode is enabled, the function NvM\_MainFunction

NvM\_MainFunction shall call callback routines to the upper layer after completion of

**[SWS\_NvM\_00350]** ⌈In case of processing an NvM\_WriteAll multi block request, the function NvM\_MainFunction shall not call callback routines to the upper layer as long as the service MemIf\_GetStatus returns MEMIF\_BUSY\_INTERNAL for the reserved

processed the immediate priority request [\[SWS\\_NvM\\_00182\]](#page-47-0). ⌋ ( )

shall check the status of the requested job sent to the lower layer. ⌋ ( )

**[SWS\_NvM\_00347]** ⌈If callback routines are configured, the function

*Description:* Service for performing the processing of the NvM jobs. ⌋ (SRS\_BSW\_00425, SRS\_BSW\_00373, SRS\_BSW\_00172)

**8.1.3.5 Scheduled functions**

*Service name:* NvM\_MainFunction *Syntax:* void NvM\_MainFunction( void

)

**[SWS\_NvM\_00464]** ⌈

*Service ID[hex]:* 0x0e

finished. ⌋ ( )

( )

"INIT DONE" signal. ⌋ ( )

an asynchronous service. ⌋ ( )

of the NvM module jobs. ⌋ ( )

reentrant.

138 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

device ID MEMIF\_BROADCAST\_ID [\[7\].](#page-11-3) For this purpose (status is

polling or callback mode. ⌋ ( )

configured to have a CRC. ⌋ ( )

further job processing is possible. ⌋ ( )

MEMIF\_BUSY\_INTERNAL), the function NvM\_MainFunction shall cyclically poll the status of the Memory Hardware Abstraction independent of being configured for

**[SWS\_NvM\_00349]** ⌈The function NvM\_MainFunction shall return immediately if no

**[SWS\_NvM\_00721]** ⌈NVRAM blocks with immediate priority are not expected to be

139 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

<span id="page-138-0"></span>**8.1.4 Expected Interfaces**

**8.1.4.1 Mandatory Interfaces**

*API function Description*

⌋ (SRS\_BSW\_00383, SRS\_BSW\_00384)

*API function Description*

⌋ (SRS\_BSW\_00383, SRS\_BSW\_00384)

**8.1.4.3 Configurable interfaces**

<span id="page-138-1"></span>**8.1.4.2 Optional Interfaces**

functionality of the module.

**[SWS\_NvM\_00466]** ⌈

functionality of the module. **[SWS\_NvM\_00465]** ⌈

In this chapter, all interfaces required by other modules are listed.

contexts.

The following table defines all interfaces which are required to fulfill the core

EcuM\_CB\_NfyNvMJobEnd Used to notify about the end of NVRAM jobs initiated by EcuM

MemIf\_GetJobResult Invokes the "GetJobResult" function of the underlying memory

MemIf\_InvalidateBlock Invokes the "InvalidateBlock" function of the underlying memory

MemIf\_Read Invokes the "Read" function of the underlying memory abstraction

MemIf\_Write Invokes the "Write" function of the underlying memory abstraction

The following table defines all interfaces which are required to fulfill an optional

Crc\_CalculateCRC16 This service makes a CRC16 calculation on Crc\_Length data bytes. Crc\_CalculateCRC32 This service makes a CRC32 calculation on Crc\_Length data bytes. Crc\_CalculateCRC8 This service makes a CRC8 calculation on Crc\_Length data bytes, with

Dem\_SetEventStatus Called by SW-Cs or BSW modules to report monitor status information

MemIf\_SetMode Invokes the "SetMode" functions of all underlying memory abstraction

to the Dem. BSW modules calling Dem\_SetEventStatus can safely

SAE J1850 parameters

ignore the return value.

Det\_ReportError Service to report development errors.

modules.

MemIf\_Cancel Invokes the "Cancel" function of the underlying memory abstraction

MemIf\_EraseImmediateBlock Invokes the "EraseImmediateBlock" function of the underlying memory

MemIf\_GetStatus Invokes the "GetStatus" function of the underlying memory abstraction

module selected by the parameter DeviceIndex.

module selected by the parameter DeviceIndex.

module selected by the parameter DeviceIndex.

module selected by the parameter DeviceIndex.

The callback must be callable from normal and interrupt execution

abstraction module selected by the parameter DeviceIndex.

abstraction module selected by the parameter DeviceIndex.

abstraction module selected by the parameter DeviceIndex.

140 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

[SWS\\_NVM\\_00176,](#page-46-1) [SWS\\_NVM\\_00281,](#page-122-0) [SWS\\_NvM\\_00113](#page-139-0) and [ECUC\\_NvM\\_00506.](#page-182-0)

Note: The following requirements are related to the above mentioned callback

unsuccessfully *Description:* Per block callback routine to notify the upper layer that an asynchronous single

In this chapter, all interfaces are listed for which the target function can be

**[SWS\_NvM\_00740]** ⌈If a callback is configured for a NVRAM block, every

interfaces are not fixed because they are configurable.

multi block requests (including NvM\_CancelWriteAll). ⌋ ( )

common callback routine (NvMMultiBlockCallback). ⌋ ( )

*Syntax:* Std\_ReturnType NvM\_SingleBlockCallbackFunction(

block request has been finished. ⌋ (SRS\_BSW\_00457 , SRS\_BSW\_00360 , SRS\_BSW\_00333)

NvM\_RequestResultType JobResult

block job.

**8.1.4.3.1 Single block job end notification**

)

None

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Service name:* NvM\_SingleBlockCallbackFunction

uint8 ServiceId,

(see ECUC\_NvM\_00061).⌋ ()

of the callback routine. ⌋ ( )

callback routine. ⌋ ( )

**[SWS\_NvM\_00467]** ⌈

*Parameters (in):*

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

( )

configured. The target function is usually a callback function. The names of these

<span id="page-139-0"></span>**[SWS\_NvM\_00113]** ⌈ The notification of a caller via an asynchronous callback routine (NvMSingleBlockCallback) shall be optionally configurable for all NV blocks

asynchronous block request to the block itself shall be terminated with an invocation

**[SWS\_NvM\_00741]** ⌈The ID identifying the NVRAM service, shall be passed to the

**[SWS\_NvM\_00742]** ⌈If no callback is configured for a NVRAM block, there shall be no asynchronous notification of the caller in case of an asynchronous block request. ⌋

<span id="page-139-1"></span>**[SWS\_NvM\_00260]** ⌈A common callback entry (NvMMultiBlockCallback) which is not bound to any NVRAM block shall be optionally configurable for all asynchronous

<span id="page-139-2"></span>**[SWS\_NvM\_00686]** ⌈The ID identifying the NVRAM service shall be passed to the

ServiceId Unique Service ID of NVRAM manager service.

JobResult Covers the request result of the previous processed single

Std\_ReturnType E\_OK: callback function has been processed successfully

any other: callback function has been processed

141 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

unsuccessfully *Description:* Per block callback routine which shall be called by the NvM module when default

data needs to be restored in RAM, even if a ROM block is configured.

Note: Here the application should copy default data to a RAM block if a ROM block isn't configured and/or it could set some flags to know that default data was

Note: Please refer to NvMSingleBlockCallback in chapter 10. The Single block job end notification might be called in interrupt context only if there is no callback

NvM\_RequestResultType JobResult

*Parameters (in):* ServiceId Unique Service ID of NVRAM manager service.

block request has been finished. ⌋ (SRS\_BSW\_00457 , SRS\_BSW\_00360 , SRS\_BSW\_00333)

**8.1.4.3.3 Callback function for block initialization**

*Syntax:* Std\_ReturnType InitBlockCallbackFunction(

*Service name:* InitBlockCallbackFunction

None

restored.

)

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

void

*Description:* Common callback routine to notify the upper layer that an asynchronous multi

[SWS\\_NVM\\_00179,](#page-46-2) [SWS\\_NVM\\_00260,](#page-139-1) [SWS\\_NVM\\_00686](#page-139-2) and [ECUC\\_NvM\\_00500.](#page-169-0)

Note: Please refer to NvMMultiBlockCallback in chapter 10. The Multi block job end notification might be called in interrupt context, depending on the calling function.

Note: The following requirements are related to the above mentioned callback

JobResult Covers the request result of the previous processed multi block job.

Std\_ReturnType E\_OK: callback function has been processed successfully

any other: callback function has been processed

configured in NvM that belongs to a SW-C.

**8.1.4.3.2 Multi block job end notification**

)

None

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

*Parameters (out):* None *Return value:* None

**[SWS\_NvM\_00469]** ⌈

*Parameters (in):* None

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

*Service name:* NvM\_MultiBlockCallbackFunction *Syntax:* void NvM\_MultiBlockCallbackFunction( uint8 ServiceId,

**[SWS\_NvM\_00468]** ⌈

*Parameters (inout):*

142 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

⌋ (SRS\_BSW\_00457 , SRS\_BSW\_00360 , SRS\_BSW\_00333)

NVM\_REQ\_NOT\_OK.

NvM that belongs to a SW-C.

the request result needs to reflect this. ⌋ ( )

Note: The following requirements are related to the above mentioned callback:

[SWS\\_NVM\\_00085,](#page-40-3) [SWS\\_NVM\\_00266,](#page-98-1) [SWS\\_NvM\\_00817](#page-114-0) and [ECUC\\_NvM\\_00116.](#page-175-0)

**[SWS\_NvM\_00369]** ⌈If the Init block callback returns a value different than E\_OK and the block has no default data configured then the request result shall be set to

Note: The Init block callback is called either if a read request for a block failed in retrieving the data from the non-volatile memory or if explicit default data recovery is requested. Either way, NvM will attempt to retrieve the default data for the block and then call the init callback. If the block has no default data and the Init block callback does not indicate E\_OK, the read/restore defauls operation has failed completely and

Note: Please refer to NvMInitBlockCallback in chapter 10. The init block callback function might be called in interrupt context only if there is no callback configured in

143 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**8.1.4.3.4 Callback function for RAM to NvM copy**

*Syntax:* Std\_ReturnType NvM\_WriteRamBlockToNvm( void\* NvMBuffer

*Parameters (out):* NvMBuffer the address of the buffer where the data shall be written to

unsuccessfully *Description:* Block specific callback routine which shall be called in order to let the application

**[SWS\_NvM\_00541]** ⌈The RAM to NvM copy callback shall be a function pointer. ⌋ ( )

*Parameters (in):* NvMBuffer the address of the buffer where the data can be read from

unsuccessfully *Description:* Block specific callback routine which shall be called in order to let the application

**[SWS\_NvM\_00542]** ⌈The NvM to RAM copy callback shall be a function pointer. ⌋ ( )

copy data from NvM module's mirror to RAM block.

Note: Please refer to NvMReadRamBlockFromNvM in chapter 10.

Std\_ReturnType E\_OK: callback function has been processed successfully

any other: callback function has been processed

copy data from RAM block to NvM module's mirror.

Note: Please refer to NvMWriteRamBlockToNvM in chapter 10.

*Syntax:* Std\_ReturnType NvM\_ReadRamBlockFromNvm( const void\* NvMBuffer

**8.1.4.3.5 Callback function for NvM to RAM copy**

*Service name:* NvM\_ReadRamBlockFromNvm

)

None

⌋ (SRS\_LIBS\_08533, SRS\_BSW\_00457)

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

Std\_ReturnType E\_OK: callback function has been processed successfully

any other: callback function has been processed

*Service name:* NvM\_WriteRamBlockToNvm

)

None

*Sync/Async:* Synchronous *Reentrancy:* Non Reentrant

**[SWS\_NvM\_00539]** ⌈

*Service ID[hex]:* --

*Parameters (inout):*

*Return value:*

*Parameters (in):* None

⌋ (SRS\_BSW\_00457)

**[SWS\_NvM\_00540]** ⌈

*Service ID[hex]:* --

*Parameters (out):* None

*Parameters (inout):*

*Return value:*

- asynchronous request (result via callback or polling)

- asynchronous request (result via callback or polling) - affects all NVRAM blocks with permanent RAM data

- success signaled to the task via command interface

- handled by NVRAM manager task via request list

144 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

<span id="page-143-0"></span>**8.1.5 API Overview**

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

145 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

This chapter is an addition to the specification of the NvM module. Whereas the other

0 E\_OK

1 E\_NOT\_OK

Comment --

Variation --

Direction IN

Type boolean

corresponding AUTOSAR service in terms of the SWC template. The interfaces described here will be visible on the VFB and are used to generate the RTE between

parts of the specification define the behavior and the C-interfaces of the corresponding basic software module, this chapter formally specifies the

<span id="page-144-0"></span>**8.2 Service Interfaces**

<span id="page-144-1"></span>application software and the NvM module.

Name NvMAdmin

Comments Service for setting/resetting the write protection for a NV block.

E\_NOT\_OK --

Name NvMMirror

Variation {ecuc(NvM/NvMCommon/NvMApiConfigClass)} == NVM\_API\_CONFIG\_CLASS\_3

E\_OK Operation successful

Comment --

Variation --

IsService true

**8.2.1 Client-Server-Interfaces**

**8.2.1.1 NvM\_Admin**

**[SWS\_NvM\_00737]** ⌈

Possible Errors

SetBlockProtection

Possible Errors

**8.2.1.2 NvM\_Mirror**

**[SWS\_NvM\_00738]** ⌈

⌋ ()

Parameters ProtectionEnabled

Operations

0 E\_OK

Comments Block specific callback routine which shall be called in order to let the application copy

the RAM Block.

Comments Block specific callback routine which shall be called in order to let the application copy

the RAM Block.

Type ConstVoidPtr

data from NvM module's mirror to RAM block.

Comment

Variation --

Direction IN

data from RAM block to NvM module's mirror.

Type VoidPtr

Variation --

Direction IN

E\_OK Operation successful

E\_NOT\_OK --

Comment

E\_OK Operation successful

E\_NOT\_OK --

1 E\_NOT\_OK

The parameter "SrcPtr" shall be typed by an

The parameter "DstPtr" shall be typed by an

ImplementationDataType of category DATA\_REFERENCE with the pointer target void to pass an address (pointer) to

ImplementationDataType of category DATA\_REFERENCE with the pointer target void to pass an address (pointer) to

146 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

Comment --

Variation --

Possible Errors

Variation --

Parameters SrcPtr

WriteRamBlockToNvM

Variation --

Parameters DstPtr

Possible Errors

⌋ ()

Possible Errors

ReadRamBlockFromNvM

Operations

IsService true

147 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

Comment Callback that is called by the NvM module when default data needs to be restored to

Comments This callback is called if the initialization of a block has completed.

**8.2.1.3 NvM\_NotifyInitBlock**

Name NvMNotifyInitBlock

the RAM image

Errors <sup>0</sup> E\_OK

Possible Errors E\_OK Operation successful

**[SWS\_NvM\_00736]** ⌈

IsService true

Variation --

Variation --

Possible

Operations

InitBlock

⌋ ()

148 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

0 E\_OK

1 E\_NOT\_OK

**8.2.1.4 NvM\_NotifyJobFinished**

Name NvMNotifyJobFinished

Possible Errors 0 E\_OK

Comment Callback that is called when a job has finished

Comments Callback that gets called if a job has finished

Comment --

Variation --

Direction IN

Comment --

Variation --

Direction IN

Type NvM\_RequestResultType

Type uint8

ServiceId

JobResult

Possible Errors E\_OK Operation successful

Name NvMService

Comment --

Variation --

IsService true

**[SWS\_NvM\_00735]** ⌈

IsService true

Variation --

Variation --

**8.2.1.5 NvM\_Service**

**[SWS\_NvM\_00734]** ⌈

Possible Errors

Operations

Operations

JobFinished

Parameters

⌋ ()

149 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

Variation {ecuc(NvM/NvMCommon/NvMApiConfigClass)} == NVM\_API\_CONFIG\_CLASS\_3

EraseBlock

Possible Errors

GetDataIndex

Variation

Possible Errors

GetErrorStatus

Variation --

Possible Errors

InvalidateNvBlock

Parameters RequestResultPtr

Parameters DataIndexPtr

Comments Service to erase a NV block.

E\_NOT\_OK --

NVM\_BLOCK\_DATASET) > 0)

Variation {ecuc(NvM/NvMCommon/NvMApiConfigClass)} == NVM\_API\_CONFIG\_CLASS\_3

Comments Service for getting the currently set DataIndex of a dataset NVRAM block

Comment --

Variation --

E\_OK Operation successful

Comments Service to read the block dependent error/status information.

E\_OK Operation successful

E\_NOT\_OK --

Comments Service to invalidate a NV block.

Comment --

Variation --

Direction OUT

Type uint8

Direction OUT

(({ecuc(NvM/NvMCommon/NvMApiConfigClass)} == NVM\_API\_CONFIG\_CLASS\_2) || ({ecuc(NvM/NvMCommon/NvMApiConfigClass)} == NVM\_API\_CONFIG\_CLASS\_3))

&& (count({ecuc(NvM/NvMBlockDescriptor/NvMBlockManagementType)} ==

E\_NOT\_OK An error occurred or the block is not of type DATASET

Type NvM\_RequestResultType

E\_OK Operation successful

150 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

Possible Errors

ReadBlock

Parameters DstPtr

Possible Errors

ReadPRAMBlock

Comments --

RestoreBlockDefaults

Parameters DstPtr

Possible Errors

E\_OK Operation successful

Comments Service to copy the data of the NV block to its corresponding RAM block.

Type VoidPtr

Variation --

Direction IN

E\_OK Operation successful

E\_OK Operation successful

Comments Service to restore the default data to its corresponding RAM block.

Comment

Type VoidPtr

Variation --

Direction IN

E\_NOT\_OK --

E\_NOT\_OK --

Comment

Variation ({ecuc(NvM/NvMCommon/NvMApiConfigClass)} == NVM\_API\_CONFIG\_CLASS\_2 ||

Variation ({ecuc(NvM/NvMCommon/NvMApiConfigClass)} == NVM\_API\_CONFIG\_CLASS\_2 ||

Variation ({ecuc(NvM/NvMCommon/NvMApiConfigClass)} == NVM\_API\_CONFIG\_CLASS\_2 ||

{ecuc(NvM/NvMCommon/NvMApiConfigClass)} == NVM\_API\_CONFIG\_CLASS\_3)

The parameter "DstPtr" shall be typed by an ImplementationDataType of category

DATA\_REFERENCE with the pointer target void to pass an address (pointer) to the RAM Block.

{ecuc(NvM/NvMCommon/NvMApiConfigClass)} == NVM\_API\_CONFIG\_CLASS\_3)

{ecuc(NvM/NvMCommon/NvMApiConfigClass)} == NVM\_API\_CONFIG\_CLASS\_3)

The parameter "DstPtr" shall be typed by an ImplementationDataType of category

DATA\_REFERENCE with the pointer target void to pass an address (pointer) to the RAM Block.

E\_NOT\_OK --

151 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

Possible Errors

RestorePRAMBlockDefaults

Comments --

Possible Errors

SetDataIndex

Variation

Possible Errors

Possible Errors

Parameters DataIndex

SetRamBlockStatus

Parameters BlockChanged

E\_OK Operation successful

E\_OK Operation successful

Comments Service for setting the DataIndex of a dataset NVRAM block.

Comment --

Variation --

Direction IN

E\_OK Operation successful

Comments Service for setting the RAM block status of an NVRAM block.

Variation {ecuc(NvM/NvMBlockDescriptor/NvMBlockUseSetRamBlockStatus)} == true

Type boolean

Comment --

Variation --

Direction IN

E\_OK Operation successful

E\_NOT\_OK --

Type uint8

Variation ({ecuc(NvM/NvMCommon/NvMApiConfigClass)} == NVM\_API\_CONFIG\_CLASS\_2 ||

{ecuc(NvM/NvMCommon/NvMApiConfigClass)} == NVM\_API\_CONFIG\_CLASS\_3)

(({ecuc(NvM/NvMCommon/NvMApiConfigClass)} == NVM\_API\_CONFIG\_CLASS\_2) || ({ecuc(NvM/NvMCommon/NvMApiConfigClass)} == NVM\_API\_CONFIG\_CLASS\_3))

&& (count({ecuc(NvM/NvMBlockDescriptor/NvMBlockManagementType)} ==

E\_NOT\_OK An error occurred or the block is not of type DATASET

E\_NOT\_OK --

E\_NOT\_OK --

NVM\_BLOCK\_DATASET) > 0)

152 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

Range NVM\_REQ\_OK 0x00 The last asynchronous request has

This is an asynchronous request result returned by the API service

NvM\_GetErrorStatus. The availability of an asynchronous request result can be

been finished successfully. This shall

Comments Service to copy the data of the RAM block to its corresponding NV block.

Comment

Variation --

Direction IN

E\_OK Operation successful

E\_OK Operation successful

**8.2.2.1 ImplementationDataType NvM\_RequestResultType**

additionally signaled via a callback function.

E\_NOT\_OK --

E\_NOT\_OK --

**8.2.2 Implementation Data Types**

Name NvM\_RequestResultType

**[SWS\_NvM\_00470]** ⌈

Kind Type

from uint8

Derived

Description

Variation ({ecuc(NvM/NvMCommon/NvMApiConfigClass)} == NVM\_API\_CONFIG\_CLASS\_2 ||

Type ConstVoidPtr

Variation ({ecuc(NvM/NvMCommon/NvMApiConfigClass)} == NVM\_API\_CONFIG\_CLASS\_2 ||

{ecuc(NvM/NvMCommon/NvMApiConfigClass)} == NVM\_API\_CONFIG\_CLASS\_3)

{ecuc(NvM/NvMCommon/NvMApiConfigClass)} == NVM\_API\_CONFIG\_CLASS\_3)

The parameter "SrcPtr" shall be typed by an ImplementationDataType of category

DATA\_REFERENCE with the pointer target void to pass an address (pointer) to the RAM Block.

WriteBlock

Parameters SrcPtr

Possible Errors

WritePRAMBlock

Comments --

Possible Errors

<span id="page-151-0"></span>⌋ ()

be the default value after reset. This

read/write/control request has been

The result of the last asynchronous

NvM\_ReadBlock or NvM\_ReadAll

the content of the RAM block has changed but has become invalid. The application is responsible to renew and validate the RAM block content.

The referenced block was skipped during execution of NvM\_ReadAll or NvM\_WriteAll, e.g. Dataset NVRAM blocks (NvM\_ReadAll) or NVRAM blocks without a permanently configured RAM block.

The multi block request NvM\_WriteAll

(NvM\_ReadBlock, NvM\_WriteBlock,

was canceled by calling NvM\_CancelWriteAll.

NvM\_EraseNvBlock,

Any single block job request

NvM\_InvalidateNvBlock and NvM\_RestoreBlockDefaults) was canceled by calling NvM\_CancelJobs.

The referenced NV block had the default values copied to the RAM

status shall have the value 0.

The last asynchronous

finished unsuccessfully.

is a data integrity failure.

NvM\_ReadBlock

invalidated.

Or

image.

request

Note: In case of

request is currently pending.

NVM\_REQ\_PENDING 0x02 An asynchronous read/write/control

153 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

NVM\_REQ\_NV\_INVALIDATED 0x05 The referenced NV block is

NVM\_REQ\_NOT\_OK 0x01

NVM\_REQ\_INTEGRITY\_FAILED 0x03

NVM\_REQ\_BLOCK\_SKIPPED 0x04

NVM\_REQ\_CANCELED 0x06

NVM\_REQ\_RESTORED\_FROM\_ROM 0x08

**8.2.2.2 ImplementationDataType NvM\_BlockIdType**

Variation --

**[SWS\_NvM\_00471]** ⌈

⌋ ()

154 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

Kind ProvidedPort Interface NvMAdmin

Type NvM\_BlockIdType

Variation Block = {ecuc(NvM/NvMBlockDescriptor.SHORT-NAME)}

Value {ecuc(NvM/NvMBlockDescriptor/

NvMNvramBlockIdentifier.value)}

Identification of a NVRAM block via a unique block identifier.

0 -> to derive multi block request results via NvM\_GetErrorStatus 1 -> redundant NVRAM block which holds the configuration ID

Range 0..2^(16- NvMDatasetSelectionBits)-1 --

Reserved NVRAM block IDs:

**8.2.2.3 ImplementationDataType ConstVoidPtr**

Name ConstVoidPtr

Kind Pointer

Description --

Variation --

**8.2.3.1 NvM\_PAdmin\_{Block}**

Name PAdmin\_{Block}

**[SWS\_NvM\_00843]** ⌈

Port Defined Argument

Value(s)

⌋ ()

Description --

**8.2.3.2 NvM\_PM\_{Block}**

**[SWS\_NvM\_00844]** ⌈

Type const void\*

Name NvM\_BlockIdType

Kind Type

Derived from uint16

Variation --

**[SWS\_NvM\_00848]** ⌈

Description

⌋ ()

<span id="page-153-0"></span>⌋ ()

**8.2.3 Ports**

155 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

Name PM\_{Block}

**8.2.3.3 NvM\_PNIB\_{Block}**

Name PNIB\_{Block}

**8.2.3.4 NvM\_PNJF\_{Block}**

Name PNJF\_{Block}

**8.2.3.5 NvM\_PS\_{Block}**

Description --

Name PS\_{Block}

**[SWS\_NvM\_00847]** ⌈

Port Defined Argument

Value(s)

⌋ ()

**[SWS\_NvM\_00846]** ⌈

Description --

**[SWS\_NvM\_00845]** ⌈

Description --

Description --

⌋ ()

⌋ ()

⌋ ()

Kind RequiredPort Interface NvMMirror

Kind RequiredPort Interface NvMNotifyInitBlock

Kind RequiredPort Interface NvMNotifyJobFinished

Variation Block = {ecuc(NvM/NvMBlockDescriptor.SHORT-NAME)}

Kind ProvidedPort Interface NvMService

Type NvM\_BlockIdType

Variation Block = {ecuc(NvM/NvMBlockDescriptor.SHORT-NAME)}

Value {ecuc(NvM/NvMBlockDescriptor/

NvMNvramBlockIdentifier.value)}

Variation Block = {ecuc(NvM/NvMBlockDescriptor.SHORT-NAME)}

Variation Block = {ecuc(NvM/NvMBlockDescriptor.SHORT-NAME)}

> Initialization of NVRAM manager is performed synchronously

«module» NvM

«module» NvM

EcuM Comment:

**Figure 12: UML sequence diagram NvM\_Init**

NvM\_SetDataIndex()

<span id="page-155-5"></span>**Figure 13: UML sequence diagram NvM\_SetDataIndex**

156 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

<span id="page-155-0"></span>**9 Sequence Diagrams**

<span id="page-155-1"></span>**9.1 Synchronous calls**

«module»

<span id="page-155-4"></span><span id="page-155-3"></span>**9.1.2 NvM\_SetDataIndex**

NvM User

NvM\_Init(const NvM\_ConfigType\*)

NvM\_Init()

NvM\_SetDataIndex(Std\_ReturnType,

NvM\_BlockIdType, uint8)

<span id="page-155-2"></span>**9.1.1 NvM\_Init**

> «module» NvM

«module» NvM

157 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

<span id="page-156-0"></span>**9.1.3 NvM\_GetDataIndex**

NvM User

<span id="page-156-2"></span><span id="page-156-1"></span>**9.1.4 NvM\_SetBlockProtection**

NvM User

NvM\_GetDataIndex(Std\_ReturnType,

NvM\_SetBlockProtection(Std\_ReturnType,

NvM\_BlockIdType, boolean)

NvM\_GetDataIndex()

**Figure 14: UML sequence diagram NvM\_GetDataIndex**

NvM\_SetBlockProtection()

<span id="page-156-3"></span>**Figure 15: UML sequence diagram NvM\_SetBlockProtection**

NvM\_BlockIdType, uint8\*)

> «module» NvM

«module» NvM

158 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

<span id="page-157-0"></span>**9.1.5 NvM\_GetErrorStatus**

NvM User

<span id="page-157-2"></span><span id="page-157-1"></span>**9.1.6 NvM\_GetVersionInfo**

NvM User

NvM\_GetErrorStatus(Std\_ReturnType,

NvM\_GetErrorStatus()

**Figure 16: UML sequence diagram NvM\_GetErrorStatus**

NvM\_GetVersionInfo(Std\_VersionInfoType\*)

NvM\_GetVersionInfo()

<span id="page-157-3"></span>**Figure 17: UML sequence diagram NvM\_GetVersionInfo**

NvM\_BlockIdType,

NvM\_RequestResultType\*)

> «module» NvM

> > Comment:

Comment:

Comment:

asynchronously.

NVM\_REQ\_PENDING

Check and store request.

Set job result to NVM\_REQ\_PENDING

Job processing (writing NVRAM) is done

Writing of Block completed successfully. Job result will be NVM\_REQ\_OK

Data unit by data unit is written to NVRAM (e.g. 1 byte every 10 ms, both depending on NVRAM hardware). During writing of data job result is still

159 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

The following sequence diagrams concentrate on the interaction between the NvM

module and SW-C's or the ECU state manager. For interaction regarding the

The following diagram shows the function NvM\_WriteBlock as an example of a request that is performed asynchronously. The sequence for all other asynchronous functions is the same, only the processed number of blocks and the block types may vary. The result of the asynchronous function is obtained by polling requests to the

NvM\_WriteBlock()

NvM\_GetErrorStatus()

NvM\_GetErrorStatus()

<span id="page-158-2"></span>**Figure 18: UML sequence diagram for asynchronous call with polling**

<span id="page-158-0"></span>**9.2 Asynchronous calls**

error/status information.

BSW Task (OS task or cyclic call)

loop Job processing

[repeat until writing of block is completed]

<span id="page-158-1"></span>Memory Interface please ref. to [\[5\]](#page-11-4) or [\[6\].](#page-11-5)

**9.2.1 Asynchronous call with polling**

NvM User

NvM\_WriteBlock(Std\_ReturnType, NvM\_BlockIdType, const void\*)

> NvM\_MainFunction() NvM\_MainFunction()

NvM\_GetErrorStatus(Std\_ReturnType, NvM\_BlockIdType, NvM\_RequestResultType\*)

> NvM\_GetErrorStatus(Std\_ReturnType, NvM\_BlockIdType, NvM\_RequestResultType\*)

160 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

<span id="page-159-0"></span>**9.2.2 Asynchronous call with callback**

NvM User

BSW Task (OS task or cyclic call)

loop Job processing

[repeat until writing of block is completed]

The following diagram shows the function NvM\_WriteBlock as an example of a request that is performed asynchronously. The sequence for all other asynchronous functions is the same, only the processed number of blocks and the block types may vary. The result of the asynchronous function is obtained after an asynchronous

NvM\_WriteBlock()

<SingleBlockJobEndNotification>()

NvM\_GetErrorStatus()

<span id="page-159-1"></span>**Figure 19: UML sequence diagram for asynchronous call with callback**

«module» NvM

Comment:

Comment:

descriptor.

Check and store request.

hardware).

Comment:

Comment:

asynchronously.

NVM\_REQ\_PENDING

Writing of Block completed. Call Job End Notification

Writing of Block completed successfully. Job result will be NVM\_REQ\_OK

Job processing (writing NVRAM) is done

Set job result to NVM\_REQ\_PENDING.

During writing of data job result is still

Data unit by data unit is written to NVRAM (e.g. 1 byte every 10 ms, both depending on NVRAM

Callback address is stored in the NVRAM block

notification (callback) by requesting the error/status information.

NvM\_WriteBlock(Std\_ReturnType, NvM\_BlockIdType, const void\*)

> NvM\_MainFunction() NvM\_MainFunction()

> NvM\_MainFunction()

NvM\_MainFunction()

NvM\_GetErrorStatus(Std\_ReturnType, NvM\_BlockIdType, NvM\_RequestResultType\*)

NvM\_SingleBlockCallbackFunction(Std\_ReturnType,

uint8, NvM\_RequestResultType)

> «module» NvM

> > Comment:

started.

Comment:

configured

Call Job End Notification if

A currently pending NVRAM block will be processed until its end non-destructively. Processing a next NVRAM block resulting from NvM\_WriteAll will not be

161 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

<span id="page-160-0"></span>**9.2.3 Cancellation of a Multi Block Request**

actual NVRAM block and stops further writes.

BSW Task (OS task or cyclic call)

«module» EcuM

> NvM\_MainFunction() NvM\_MainFunction()

> NvM\_MainFunction()

NvM\_MainFunction()

EcuM\_CB\_NfyNvMJobEnd(uint8, NvM\_RequestResultType)

<span id="page-160-1"></span>**Figure 20: UML sequence diagram for cancellation of asynchronous call**

The following diagram shows the effect of a cancel operation applied to a running NvM\_WriteAll multi block request. The running NvM\_WriteAll function completes the

> NvM\_WriteAll() NvM\_WriteAll()

NvM\_CancelWriteAll() NvM\_CancelWriteAll()

EcuM\_CB\_NfyNvMJobEnd()

Single block request()

NvM User

162 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

The following diagrams show the interractions between NvM and BswM in terms of

BswM\_NvM\_CurrentBlockMode(Block, NVM\_REQ\_PENDING)

BswM\_NvM\_CurrentBlockMode(Block, JobResult)

**Figure 21: NvM interraction with BswM in case of a single block operation**

«module» NvM

> Multi block operation finishes in this call

SingleBlockCallback(JobResult)

<span id="page-161-0"></span>**9.2.4 BswM Interraction**

BSW Task (OS task or cyclic call)

loop While block is still being processed

single block operation and multiblock operation.

«module» BswM

NvM\_MainFunction()

NvM\_MainFunction()

Multi Block Request()

«module» NvM «module» NvM User

> Block processing finishes in this call

SingleBlockCallback(JobResult)

Multi block operation finishes in this call

163 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

BSW Task (OS task or cyclic call)

loop For each block to be processed

loop While block is still being processed

BswM

NvM\_MainFunction()

NvM\_MainFunction()

NvM\_MainFunction()

NvM\_MainFunction()

BswM\_NvM\_CurrentJobMode(ServiceId, NVM\_REQ\_PENDING)

> BswM\_NvM\_CurrentBlockMode(Block, NVM\_REQ\_PENDING)

BswM\_NvM\_CurrentBlockMode(Block, JobResult)

BswM\_NvM\_CurrentJobMode(ServiceId, MultiBlockJobResult)

**Figure 22: NvM interraction with BswM for a multiblock operation**

164 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**Figure 23: NvM interraction with BswM in case of a WriteAll cancellation**

Single block request()

NvM\_CancelJobs(BlockId)

NvM\_CancelJobs(BlockId)

return(E\_NOT\_OK)

NvM User

«module» NvM

165 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

BSW Task (OS task or cyclic call)

«module» BswM

alt

[Single block request just queued]

BswM\_NvM\_CurrentBlockMode(Block, NVM\_REQ\_PENDING)

BswM\_NvM\_CurrentBlockMode(Block, NVM\_REQ\_CANCELED)

**Figure 24: NvM interraction with BswM in case of a single block cancellation**

[Single block request processing is ongoing]

166 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

references.

descriptor table.

NvMCommon 1 Container for common configuration options.

0..1

Container for a management structure to configure the composition of a given NVRAM Block Management Type. Its multiplicity describes the number of configured NVRAM blocks, one block is required to be configured. The NVRAM block descriptors are condensed in the NVRAM block

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-specific error

<span id="page-165-0"></span>**10 Configuration specification**

**10.1How to read this chapter**

*SWS Item* **ECUC\_NvM\_00539 :** 

*Module Name NvM*

*Post-Build Variant Support* false

NvMBlockDescriptor 1..65536

*SWS Item* **ECUC\_NvM\_00028 :** 

*Included Containers* 

NvmDemEventParameterRef

<span id="page-165-4"></span>**10.2.2 NvMCommon**

s

specification.

<span id="page-165-2"></span>*SWS\_BSWGeneral.*

<span id="page-165-3"></span>**10.2.1 NvM**

NvM.

In general, this chapter defines configuration parameters and their clustering into

fundamentals. It also specifies a template (table) you shall use for the parameter

Chapter [10.2](#page-165-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

containers. In order to support the specification Chapter [10.1](#page-165-1) describes

<span id="page-165-1"></span>Chapter [10.2.7](#page-185-0) specifies published information of the module NvM.

**10.2Containers and configuration parameters**

meanings of the parameters describe chapter [7.2](#page-40-0) and chapter [8.](#page-77-0)

*Module Description* Configuration of the NvM (NvRam Manager) module.

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

configuration class 1 are available.

configuration class 2 are available.

configuration class 3 are available.

167 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Description* Configuration ID regarding the NV memory layout. This configuration ID

*Container Name* NvMCommon

*SWS Item* **ECUC\_NvM\_00491 :**  *Name* NvMApiConfigClass *Parent Container* NvMCommon

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_NvM\_00550 :** 

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00492 :**  *Name* NvMCompiledConfigId

*Type* EcucIntegerParamDef

memory.

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* NvMCommon

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Default value* true *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* NvMCommon

*Range* 0 .. 65535

*Name* NvMBswMMultiBlockJobStatusInformation

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Description* Container for common configuration options.

configuration classes.

*Description* Preprocessor switch to enable some API calls which are related to NVM API

*Range* NVM\_API\_CONFIG\_CLASS\_1 All API calls belonging to

*Link time* -- *Post-build time* --

NVM\_API\_CONFIG\_CLASS\_2 All API calls belonging to

NVM\_API\_CONFIG\_CLASS\_3 All API calls belonging to

True: call BswM\_NvM\_CurrentJobMode if ReadAll and WriteAll are

shall be published as e.g. a SW-C shall have the possibility to write it to NV

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X All Variants

*Description* This parameter specifies whether BswM is informed about the current

status of the multiblock job.

started, finished, canceled False: do not inform BswM at all

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

168 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Parent Container* NvMCommon

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*Parent Container* NvMCommon

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Range* 0 .. 8 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_NvM\_00493 :**  *Name* NvMCrcNumOfBytes

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_NvM\_00494 :**  *Name* NvMDatasetSelectionBits

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_NvM\_00495 :**  *Name* NvMDevErrorDetect *Parent Container* NvMCommon

*Type* EcucBooleanParamDef

*Description* If CRC is configured for at least one NVRAM block, this parameter defines

*Description* Defines the number of least significant bits which shall be used to address

*Link time* X VARIANT-LINK-TIME

of job processing.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

hardware abstraction.

selection bits required.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

NVM\_BLOCK\_MANAGEMENT\_TYPE

*Description* Switches the development error detection and notification on or off.

addressing.

NVRAM blocks.

the maximum number of bytes which shall be processed within one cycle

a certain dataset of a NVRAM block within the interface to the memory

0..8: Number of bits which are used for dataset or redundant block

0: No dataset or redundant NVRAM blocks are configured at all, no

1: In case of redundant NVRAM blocks are configured, but no dataset

*Link time* X VARIANT-LINK-TIME

true: detection and notification is enabled.

false: detection and notification is disabled.

dependency: MemHwA, NVM\_NVRAM\_BLOCK\_IDENTIFIER,

169 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

true: Job prioritization handling enabled. false: Job prioritization handling disabled.

*Link time* -- *Post-build time* --

true: Fast mode enabled. false: Fast mode disabled.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Preprocessor switch to enable job prioritization handling

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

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

*SWS Item* **ECUC\_NvM\_00555 :** 

170 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

*Description* Defines the number of retries to let the application copy data to or from the

*Name* NvMMainFunctionPeriod

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_NvM\_00500 :**  *Name* NvMMultiBlockCallback

*Type* EcucFunctionNameDef

*Description* The period between successive calls to the main function in seconds.

<span id="page-169-0"></span>*Link time* -- *Post-build time* --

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

*Value Configuration Class Pre-compile time* X All Variants

*Parent Container* NvMCommon

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* ]0 .. INF[

*Scope / Dependency* scope: ECU

*Parent Container* NvMCommon

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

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

*Post-Build Variant* 

*Class* 

NvM module's mirror before postponing the current job.

*Link time* X VARIANT-LINK-TIME

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Preprocessor switch to enable the API NvM\_SetRamBlockStatus.

*Link time* -- *Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines the number of queue entries for the standard job queue.

dependency: NVM\_JOB\_PRIORITIZATION

true: API NvM\_SetRamBlockStatus enabled. false: API NvM\_SetRamBlockStatus disabled.

*Description* Defines the number of queue entries for the immediate priority job queue.

If NVM\_JOB\_PRIORITIZATION is switched OFF this parameter shall be

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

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

*Default value* --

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

*Value Configuration Class Pre-compile time* X All Variants

out of scope.

171 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

172 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

*Description* Defines CRC data width for the NVRAM block. Default: NVM\_CRC16, i.e. CRC16

NVM\_CRC32 CRC32 is selected for this NVRAM block if

NVM\_CRC8 CRC8 is selected for this NVRAM block if

*Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Default value* false *Post-Build Variant Value* false

<span id="page-171-0"></span>**10.2.3 NvMBlockDescriptor**

*Configuration Parameters* 

*Multiplicity* 0..1

*SWS Item* **ECUC\_NvM\_00476 :**  *Name* NvMBlockCrcType *Parent Container* NvMBlockDescriptor

*Type* EcucEnumerationParamDef

*Description* 

*SWS Item* **ECUC\_NvM\_00061 :**  *Container Name* NvMBlockDescriptor

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_NvM\_00505 :**  *Name* NvMVersionInfoApi *Parent Container* NvMCommon

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

true: Version info API enabled. false: Version info API disabled.

*Link time* -- *Post-build time* --

**[SWS\_NvM\_00028]** ⌈The following tables specify parameters that shall be definable

<span id="page-171-1"></span>Container for a management structure to configure the composition of a given NVRAM Block Management Type. Its multiplicity describes the number of configured NVRAM blocks, one block is required to be

configured. The NVRAM block descriptors are condensed in the NVRAM

NVM\_BLOCK\_USE\_CRC==true.

NVM\_BLOCK\_USE\_CRC==true.

NVM\_BLOCK\_USE\_CRC==true.

SRS\_BSW\_00381, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395,

*Value Configuration Class Pre-compile time* X All Variants

in the module's configuration file (NvM\_Cfg.h). ⌋ (SRS\_BSW\_00167,

block descriptor table.

will be used if NVM\_BLOCK\_USE\_CRC==true

*Range* NVM\_CRC16 (Default) CRC16 will be used if

SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00171)

*Description* Pre-processor switch to enable / disable the API to read out the modules version information [NVM285], [NVM286].

*Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Description* Defines the header file where the owner of the NVRAM block has the

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines the job priority for a NVRAM block (0 = Immediate priority).

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines the block management type for the NVRAM block.[NVM137]

dependency: NVM\_BLOCK\_USE\_CRC, NVM\_CALC\_RAM\_BLOCK\_CRC

declarations of the permanent RAM data block, ROM data block (if configured) and the callback function prototype for each configured

configured then this configuration parameter shall be ignored.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

callback. If no permanent RAM block, ROM block or callback functions are

*Post-build time* --

*Post-build time* --

scope: local

*SWS Item* **ECUC\_NvM\_00554 :**  *Name* NvMBlockHeaderInclude *Parent Container* NvMBlockDescriptor

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_NvM\_00477 :**  *Name* NvMBlockJobPriority *Parent Container* NvMBlockDescriptor

*Type* EcucIntegerParamDef

*Multiplicity Configuration* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_NvM\_00062 :**  *Name* NvMBlockManagementType

*Parent Container* NvMBlockDescriptor

*Post-Build Variant* 

*Class* 

173 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

*Post-Build Variant Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Configuration* 

*Class* 

*Value* 

*Class* 

*Scope / Dependency* 

dataset type.

native type.

redundant type.

174 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

true: if compare mechanism is used,

*Description* Defines whether the CRC of the RAM Block shall be compared during a

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_NvM\_00557 :**  *Name* NvMBlockUseAutoValidation

*Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00036 :**  *Name* NvMBlockUseCrc *Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00556 :** 

*Parent Container* NvMBlockDescriptor

*Name* NvMBlockUseCRCCompMechanism

read or write job.

false: otherwise

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Scope / Dependency* scope: local

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

phase.

false: otherwise

*Range* NVM\_BLOCK\_DATASET NVRAM block is configured to be of

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines whether the RAM Block shall be auto validated during shutdown

true: if auto validation mechanism is used,

*Description* Defines CRC usage for the NVRAM block, i.e. memory space for CRC is

true: CRC will be used for this NVRAM block. false: CRC will not be used for this NVRAM block.

reserved in RAM and NV memory.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

NVM\_BLOCK\_NATIVE NVRAM block is configured to be of

NVM\_BLOCK\_REDUNDANT NVRAM block is configured to be of

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

write job with the CRC which was calculated during the last successful

175 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

true: Initial block write protection is enabled. false: Initial block write protection is disabled.

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00552 :** 

*Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00519 :** 

*Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00033 :**  *Name* NvMBlockWriteProt *Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*Name* NvMBlockUseSyncMechanism

false otherwise.

*Description* Defines an initial write protection of the NV block

*Name* NvMBlockUseSetRamBlockStatus

ignored.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

parameter shall be ignored.

status of the RAM block.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines whether an explicit synchronization mechanism with a RAM mirror

*Description* Defines if NvMSetRamBlockStatusApi shall be used for this block or not.

*Link time* X VARIANT-LINK-TIME

Note: If NvMSetRamBlockStatusApi is disabled this configuration

true: calling of NvMSetRamBlockStatus for this RAM block shall set the

and callback routines for transferring data to and from NvM module's RAM mirror is used for NV block. true if synchronization mechanism is used,

false: calling of NvMSetRamBlockStatus for this RAM block shall be

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Link time* X VARIANT-LINK-TIME

True: Call BswM\_NvM\_CurrentBlockMode on changes

*Link time* X VARIANT-LINK-TIME

blocks which are configured to use explicit synchronization mechanism.

true: CRC will be (re)calculated for this permanent RAM block. false: CRC will not be (re)calculated for this permanent RAM block.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

ROM data is available for initialization of the NVRAM block.

If not configured, no specific callback routine shall be called for initialization

*Post-build time* --

status of the specified block.

False: Don't inform BswM at all

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

<span id="page-175-0"></span>dependency: NVM\_BLOCK\_USE\_CRC

of the NVRAM block with default data.

*Description* Entry address of a block specific callback routine which shall be called if no

*Description* Defines CRC (re)calculation for the permanent RAM block or NVRAM

*Description* This parameter specifies whether BswM is informed about the current

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant* false

*SWS Item* **ECUC\_NvM\_00116 :**  *Name* NvMInitBlockCallback *Parent Container* NvMBlockDescriptor

*Type* EcucFunctionNameDef

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_NvM\_00551 :** 

*Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00119 :**  *Name* NvMCalcRamBlockCrc *Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*Name* NvMBswMBlockStatusInformation

176 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

NVM\_NVRAM\_BLOCK\_IDENTIFIER used by the SW-Cs and the FEE\_BLOCK\_NUMBER expected by the memory abstraction modules.

EA\_BLOCK\_NUMBER shifted to the right by NvMDatasetSelectionBits

TargetBlockReference.[Ea/Fee]BlockConfiguration.[Ea/Fee]BlockNumber

The parameter value equals the FEE\_BLOCK\_NUMBER or

[ECUC\_NvM\_00061]. Regardless of configuration a consistency check (and maybe write retries) are always forced for each block which is processed by the request NvM\_WriteAll and NvM\_WriteBlock.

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

177 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

*Multiplicity* 

*Class* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_NvM\_00533 :**  *Name* NvMMaxNumOfReadRetries

*Parent Container* NvMBlockDescriptor

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_NvM\_00499 :**  *Name* NvMMaxNumOfWriteRetries

*Parent Container* NvMBlockDescriptor

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_NvM\_00478 :**  *Name* NvMNvBlockBaseNumber *Parent Container* NvMBlockDescriptor

*Type* EcucIntegerParamDef

*Multiplicity Configuration* 

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 7 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 0 .. 7 *Default value* 0 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

178 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

*Range* 1 .. 65534

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_NvM\_00479 :**  *Name* NvMNvBlockLength *Parent Container* NvMBlockDescriptor

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_NvM\_00480 :**  *Name* NvMNvBlockNum *Parent Container* NvMBlockDescriptor

*Type* EcucIntegerParamDef

*Description* Defines the NV block data length in bytes. Note:

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

'isAutoValue' can be set to 'true'.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

SWS\_NvM\_00444.

NVM\_BLOCK\_NATIVE

NVM\_BLOCK\_REDUNDANT

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Defines the number of multiple NV blocks in a contiguous area according to the given block management type.

stored in the value attribute afterwards.

*Link time* X VARIANT-LINK-TIME

dependency: FEE\_BLOCK\_NUMBER, EA\_BLOCK\_NUMBER

The implementer can add the attribute 'withAuto' to the parameter definition which indicates that the length can be calculated by the generator automatically (e.g. by using the sizeof operator). When 'withAuto' is set to 'true' for this parameter definition the

*Link time* X VARIANT-LINK-TIME

1-255 For NVRAM blocks to be configured of block management type NVM\_BLOCK\_DATASET. The actual range is limited according to

1 For NVRAM blocks to be configured of block management type

2 For NVRAM blocks to be configured of block management type

*Link time* X VARIANT-LINK-TIME

dependency: NVM\_BLOCK\_MANAGEMENT\_TYPE

If 'isAutoValue' is set to 'true' the actual value will not be considered during ECU Configuration but will be (re-)calculated by the code generator and

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 1 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* 1 .. 65535

*Scope / Dependency* scope: local

179 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

*SWS Item* **ECUC\_NvM\_00481 :**  *Name* NvMNvramBlockIdentifier *Parent Container* NvMBlockDescriptor

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 .. 1 *Default value* -- *Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Scope / Dependency* scope: local

*Range* 2 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_NvM\_00035 :**  *Name* NvMNvramDeviceId *Parent Container* NvMBlockDescriptor

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_NvM\_00482 :**  *Name* NvMRamBlockDataAddress

*Parent Container* NvMBlockDescriptor

*Type* EcucStringParamDef

*Description* Identification of a NVRAM block via a unique block identifier.

Reserved NVRAM block IDs:

size point of view)

*Value Configuration Class Pre-compile time* X All Variants

Calculation Formula:

*Description* Defines the start address of the RAM block data.

value =

Implementation Type: NvM\_BlockIdType.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

dependency: NVM\_DATASET\_SELECTION\_BITS

*Link time* X VARIANT-LINK-TIME

dependency: EA\_DEVICE\_INDEX, FEE\_DEVICE\_INDEX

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

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

order to let the application copy data from the NvM module's mirror to RAM

E\_NOT\_OK: copy was not successful, callback routine to be called again

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

initialization data. In this case the application has to use

*Link time* X VARIANT-LINK-TIME

true: NVRAM block is resistant to changed software. false: NVRAM block is not resistant to changed software.

changes or not. If there is no default data available at configuration time then the application shall be responsible for providing the default

NvM\_GetErrorStatus()to be able to distinguish between first initialization

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Entry address of a block specific callback routine which shall be called in

Implementation type: Std\_ReturnType

E\_OK: copy was successful

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

and corrupted data.

*Description* Defines whether a NVRAM block shall be treated resistant to configuration

180 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_NvM\_00483 :**  *Name* NvMResistantToChangedSw

*Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00484 :** 

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_NvM\_00521 :** 

*Parent Container* NvMBlockDescriptor

*Type* EcucFunctionNameDef

*Name* NvMReadRamBlockFromNvCallback

block.

*Class* 

If not configured, no ROM block is available for the selected block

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

181 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

*Description* Defines whether a block will be processed or not by NvM\_FirstInitAll. A

TRUE: block will be processed by NvM\_FirstInitAll

FALSE: block will not be processed by NvM\_FirstInitAll

RAM and/or explicit synchronization.

*Name* NvMRomBlockDataAddress

*Description* Defines the start address of the ROM block data.

management type.

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Parent Container* NvMBlockDescriptor

*Type* EcucStringParamDef

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_NvM\_00485 :**  *Name* NvMRomBlockNum *Parent Container* NvMBlockDescriptor

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_NvM\_00558 :** 

*Parent Container* NvMBlockDescriptor

*Name* NvMSelectBlockForFirstInitAll

*Multiplicity Configuration* 

*Multiplicity* 1

*Range* 0 .. 254 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Class* 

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

*Description* Defines whether a NVRAM block shall be processed during NvM\_WriteAll

182 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

*Post-build time* --

*Multiplicity* 0..1

*Default value* false

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_NvM\_00549 :**  *Name* NvMSelectBlockForWriteAll

*Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_NvM\_00117 :**  *Name* NvMSelectBlockForReadAll

*Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Type* EcucBooleanParamDef

183 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

*Description* Defines write protection after first write. The NVRAM manager sets the

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

false: Static Block ID check is disabled. true: Static Block ID check is enabled.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

during a read for it. [NVM276].

*Description* Defines if the Static Block ID check is enabled.

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_NvM\_00532 :**  *Name* NvMStaticBlockIDCheck *Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00072 :**  *Name* NvMWriteBlockOnce *Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*Multiplicity Configuration* 

*Multiplicity* 1

*Multiplicity* 1

*Default value* --

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_NvM\_00506 :**  *Name* NvMSingleBlockCallback *Parent Container* NvMBlockDescriptor

*Type* EcucFunctionNameDef

*Link time* X VARIANT-LINK-TIME

on termination of each asynchronous single block request [NVM113].

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

true: Defines write protection after first write is enabled.

false: Defines write protection after first write is disabled.

write protection bit either after the NV block was written the first time or if the block was already written and it is detected as valid and consistent

<span id="page-182-0"></span>dependency: NVM\_RAM\_BLOCK\_DATA\_ADDRESS

*Description* Entry address of the block specific callback routine which shall be invoked

184 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

*Description* Defines the number of bytes to compare in each step when comparing the content of a RAM Block and a block read back.

*Post-Build Variant Value* false

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_NvM\_00534 :**  *Name* NvMWriteVerification *Parent Container* NvMBlockDescriptor

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_NvM\_00538 :** 

*Parent Container* NvMBlockDescriptor

*Type* EcucIntegerParamDef

*Name* NvMWriteVerificationDataSize

*Description* Defines if Write Verification is enabled.

*Multiplicity Configuration* 

*Multiplicity* 1

*Multiplicity* 1

*Range* 1 .. 65535

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_NvM\_00520 :** 

*Parent Container* NvMBlockDescriptor

*Type* EcucFunctionNameDef

*Name* NvMWriteRamBlockToNvCallback

mirror.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Entry address of a block specific callback routine which shall be called in

Implementation type: Std\_ReturnType

E\_OK: copy was successful

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

false: Write verification is disabled. true: Write Verification is enabled.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Link time* X VARIANT-LINK-TIME

order to let the application copy data from RAM block to NvM module's

E\_NOT\_OK: copy was not successful, callback routine to be called again

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

*Link time* X VARIANT-LINK-TIME

185 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

*Default value* -- *Post-Build Variant Value* false

*Included Containers* 

*Container Choices* 

<span id="page-184-1"></span>**10.2.5 NvMEaRef**

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

<span id="page-184-2"></span>**10.2.6 NvMFeeRef**

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

<span id="page-184-0"></span>**10.2.4 NvMTargetBlockReference**

*SWS Item* **ECUC\_NvM\_00486 :**  *Choice container Name* NvMTargetBlockReference

*SWS Item* **ECUC\_NvM\_00487 :** 

*Description* EEPROM Abstraction

*SWS Item* **ECUC\_NvM\_00488 :**  *Name* NvMNameOfEaBlock

*Description* reference to EaBlock

*SWS Item* **ECUC\_NvM\_00489 :** 

*Description* Flash EEPROM Emulation

*Container Name* NvMFeeRef

*Container Name* NvMEaRef

*Parent Container* NvMEaRef

*Scope / Dependency* scope: local

*Container Name Multiplicity Scope / Dependency* 

*Container Name Multiplicity Scope / Dependency*  NvMEaRef 0..1 EEPROM Abstraction NvMFeeRef 0..1 Flash EEPROM Emulation

*Type* Symbolic name reference to [ EaBlockConfiguration ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Link time* X VARIANT-LINK-TIME

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

and FEE

NvMTargetBlockReference 1 This parameter is just a container for the parameters for EA

*Description* This parameter is just a container for the parameters for EA and FEE

*Link time* X VARIANT-LINK-TIME

186 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

*Description* Reference to the DemEventParameter which shall be issued when the error "API request integrity failed" has occurred.

*Configuration Parameters* 

*Multiplicity* 1

*No Included Containers* 

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*SWS Item* **ECUC\_NvM\_00542 :** 

*Name* NVM\_E\_INTEGRITY\_FAILED *Parent Container* NvmDemEventParameterRefs

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Post-Build Variant Value* false

*SWS Item* **ECUC\_NvM\_00490 :**  *Name* NvMNameOfFeeBlock

*Description* reference to FeeBlock

*Type* Symbolic name reference to [ FeeBlockConfiguration ]

specific error references.

hardware error has occured.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ DemEventParameter ]

*Description* Reference to the DemEventParameter which shall be issued when the

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Link time* X VARIANT-LINK-TIME

error occurs. The EventId is taken from the referenced

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

*Parent Container* NvMFeeRef

*Scope / Dependency* scope: local

<span id="page-185-0"></span>**10.2.7 NvmDemEventParameterRefs**

*SWS Item* **ECUC\_NvM\_00541 :** 

*SWS Item* **ECUC\_NvM\_00553 :**  *Name* NVM\_E\_HARDWARE

*Parent Container* NvmDemEventParameterRefs

*Container Name* NvmDemEventParameterRefs

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to the DemEventParameter which shall be issued when the error "loss of redundancy" has occurred.

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ DemEventParameter ]

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to the DemEventParameter which shall be issued when the error "API request failed" has occurred.

*Pre-compile time* X All Variants

187 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

*Description* Reference to the DemEventParameter which shall be issued when the error "Write Verification failed" has occurred.

*Post-Build Variant* 

*Class* 

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false

*Post-Build Variant* 

*SWS Item* **ECUC\_NvM\_00545 :**  *Name* NVM\_E\_VERIFY\_FAILED *Parent Container* NvmDemEventParameterRefs

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_NvM\_00543 :**  *Name* NVM\_E\_REQ\_FAILED

*Parent Container* NvmDemEventParameterRefs

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_NvM\_00546 :** 

*Name* NVM\_E\_LOSS\_OF\_REDUNDANCY *Parent Container* NvmDemEventParameterRefs

*Multiplicity Configuration* 

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to the DemEventParameter which shall be issued when the

*Pre-compile time* X All Variants

error "write attempt to NVRAM block with write protection" has occurred.

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Reference to the DemEventParameter which shall be issued when the

error "Static Block ID check failed" has occurred.

*Pre-compile time* X All Variants

188 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

**[SWS\_NvM\_00030]** ⌈By use of configuration techniques, each application shall be enabled to declare the memory requirements at configuration time. This information

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

<span id="page-187-0"></span>**10.3Common configuration options**

*Multiplicity Configuration* 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_NvM\_00544 :** 

*Name* NVM\_E\_WRONG\_BLOCK\_ID *Parent Container* NvmDemEventParameterRefs

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_NvM\_00548 :** 

*Name* NVM\_E\_WRITE\_PROTECTED *Parent Container* NvmDemEventParameterRefs

*Multiplicity Configuration* 

*Class* 

189 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

shall be useable to assign memory areas and to generate the appropriate interfaces. Wrong memory assignments and conflicts in requirements (sufficient memory not

<span id="page-188-1"></span>**[SWS\_NvM\_00034]** ⌈The NVRAM memory layout configuration shall have a unique ID. The NvM module shall have a configuration identifier that is a unique property of the memory layout configuration. The ID can be either statically assigned to the

configuration or it can be calculated from the configuration properties. This should be supported by a configuration tool. The ID must be changed if the block configuration changes, i.e. if a block is added or removed, or if its size or type is changed. The ID

**[SWS\_NvM\_00073]** ⌈The comparison between the stored configuration ID and the

**[SWS\_NvM\_00688]** ⌈In case of a detected configuration ID mismatch, the behavior

**[SWS\_NvM\_00052]** ⌈Provide information about used memory resources. The NvM module configuration shall provide information on how many resources of RAM, ROM and NVRAM are used. The configuration tool shall be responsible to provide detailed information about all reserved resources. The format of this information shall

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

shall be stored together with the data and shall be used in addition to the data

compiled configuration ID shall be done as the first step within the function

checksum to determine the consistency of the NVRAM contents. ⌋

of the NvM module shall be defined by a configurable option. ⌋ ( )

available) shall be detected at configuration time.⌋ ( )

(SRS\_Mem\_00135)

NvM\_ReadAll during startup. ⌋ ( )

**10.4Published parameters**

<span id="page-188-0"></span>be commonly used (e.g. MAP file format). ⌋ ( )

190 of 190 Document ID 033: AUTOSAR\_SWS\_NVRAMManager - AUTOSAR confidential -

<span id="page-189-0"></span>**11 Not applicable requirements**

SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_BSW\_00334)

**[SWS\_NvM\_00744]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00170, SRS\_BSW\_00412, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00432, SRS\_BSW\_00375, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00336, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00335, SRS\_BSW\_00314, SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00304, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00371, SRS\_BSW\_00330, SRS\_BSW\_00009, SRS\_BSW\_00010,