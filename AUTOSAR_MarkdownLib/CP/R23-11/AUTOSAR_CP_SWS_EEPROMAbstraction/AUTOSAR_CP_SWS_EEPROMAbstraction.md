**Document Title** Specification of EEPROM

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 287

Abstraction

**Document Change History**

• Editorial Changes

• Editorial changes

asynchronous.

published

5

1 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

• Editorial changes

• Removal of obsolete items from R21-11

• Ea\_SetMode() service is removed.

• Added support for buffer alignment for

• Replaced Eep by MemAcc module as lower layer API interface to Ea.

• Changed Document Status from Final to

• Set MEMIF\_BUSY in Ea\_InvalidateBlock

and in Ea\_EraseImmediateBlock

• EA\_E\_INIT\_FAILED is removed

• Configuration layouts added

• Introduction of runtime errors

• Ea\_Cancel() service is now

read and write operations.

• Rules for request acceptance/rejection and related error reporting updated

• Range / limits on main function changed

• Debug support marked as obsolete

• Job result clarified if requested block

• Requirements linked to BSW features,

• Updated tracing information

• Error classification reworked

• Parameter ranges corrected

general and module specific

• Timing requirement removed from

• "const" qualifier Added to prototype of

• Fls\_GetStatus returns MEMIF\_UNINIT if

module's main function

• New configuration parameter EaMainFunctionPeriod

module is not initialized

• Removed chapter(s) on change

• Reworked according to the new

• Scope attribute in tables in chapter 10

EaMaximumBlockingTime deprecated

• Configuration parameter EaIndex

• Editorial changes

documentation

added

deprecated

5

2 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

SWS\_BSWGeneral

• Published parameter

function Ea\_Write

can't be found

requirements

• Editorial changes

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

• Introduced parameter checks and corresponding DET errors

• Handling of internal management

• Module short name changed

• Inter module checks detailed

• Configuration variants clarified

• Multiplicity of notification routines

• Job result handling re-formulated

• EA\_MAXIMUM\_BLOCKING\_TIME as

• Small reformulations resulting from table

• Tables in chapters 8 and 10 generated

• Document meta information extended

• API of initialization function adapted

• Range of EA block numbers adapted

• Small layout adaptations made

• File include structure updated

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

• Release Notes added

• File include structure changed

• Legal disclaimer revised

• Legal disclaimer revised

published parameter

generation

from UML model

• Description of return values clarified

• Check fpr NULL pointer added

operations detailed

corected

4

Administration

Administration

Administration

Administration

Administration

Administration

Administration • Initial release

3 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other modules](#page-10-0) 11

[6 Requirements Tracing](#page-11-0) 12

[7 Functional specification](#page-13-0) 14

[8 API specification](#page-19-0) 20

5 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

[8.1 Imported types](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2 Type definitions](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.3 Function definitions](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.3.1 Ea\\_Init](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.3.2 Ea\\_Read](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.3.3 Ea\\_Write](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.4 Ea\\_Cancel](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.3.5 Ea\\_GetStatus](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.3.6 Ea\\_GetJobResult](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.7 Ea\\_InvalidateBlock](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.8 Ea\\_GetVersionInfo](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.9 Ea\\_EraseImmediateBlock](#page-29-0) . . . . . . . . . . . . . . . . . . . . . 30 [8.4 Callback notifications](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 31

[7.1 General behavior](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.1 Addressing scheme and segmentation](#page-13-2) . . . . . . . . . . . . . 14 [7.1.2 Address calculation](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.3 Limitation of erase / write cycles](#page-15-0) . . . . . . . . . . . . . . . . . 16 [7.1.4 Handling of "immediate" data](#page-16-0) . . . . . . . . . . . . . . . . . . . 17 [7.1.5 Managing block consistency information](#page-16-1) . . . . . . . . . . . . . 17 [7.1.6 Buffer Alignment](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2 Error Classification](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.1 Development Errors](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.2 Runtime Errors](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.2.3 Transient Faults](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.4 Production Errors](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2.5 Extended Production Errors](#page-18-2) . . . . . . . . . . . . . . . . . . . . 19

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

[8.4.1 Ea\\_JobEndNotification](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . 31 [8.5 Scheduled functions](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.5.1 Ea\\_MainFunction](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.6 Expected interfaces](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.6.1 Mandatory Interfaces](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . 33 [8.6.2 Optional Interfaces](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.6.3 Configurable interfaces](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . 34

[9 Sequence diagrams](#page-36-0) 37

[10 Configuration specification](#page-40-0) 41

[A Not applicable requirements](#page-49-0) 50

6 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

[10.1 Containers and configuration parameters](#page-40-1) . . . . . . . . . . . . . . . . . . 41 [10.1.1 Ea](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [10.1.2 EaGeneral](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [10.1.3 EaBlockConfiguration](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . 46 [10.2 Published Information](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [10.2.1 EaPublishedInformation](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . 49

[9.1 Ea\\_Init](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [9.2 Ea\\_Write](#page-36-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [9.3 Ea\\_Cancel](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38

<span id="page-6-0"></span>**1 Introduction and functional overview**

Abstraction Layer (see Figure [1.1\)](#page-6-1).

This specification describes the functionality, API and configuration of the EEPROM

<span id="page-6-1"></span>**Figure 1.1: Module overview of memory hardware abstraction layer**

The EEPROM Abstraction (EA) abstracts from the device specific addressing scheme and segmentation and provides the upper layers with a virtual addressing scheme and

7 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

segmentation as well as a "virtually" unlimited number of erase cycles.

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

**Description:**

EA EEPROM Abstraction

Mem Memory Driver MemAcc Memory Access

NvM NVRAM Manager

FEE Flash EEPROM Emulation

MemIf Memory Abstraction Interface

pages.

calculation.

data storage.

**Abbreviation / Acronym:**

in the AUTOSAR glossary must appear in a local glossary.

Address Area Contiguous memory area in the logical address space

EEPROM Electrically Erasable and Programmable ROM (Read Only Memory)

LSB Least significant bit / byte (depending on context). Here it's bit.

MSB Most significant bit / byte (depending on context). Here it's bit.

logical address area.

NVRAM Non-volatile RAM (Random Access Memory) NVRAM block Management unit as seen by the NVRAM Manager

Acronyms and abbreviations which have a local scope and therefore are not contained

Typically multiple physical memory sectors are combined to one

(Logical) block Smallest writable / erasable unit as seen by the modules user. Consists of one or more virtual

Virtual page May consist of one or several physical pages to ease handling of logical blocks and address

Internal residue Unused space at the end of the last virtual page if the configured block size isn't an integer

Dataset Concept of the NVRAM manager: A user addressable array of blocks of the same size.

Physical address Address information in device specific format (depending on the underlying EEPROM driver and

Redundant copy Concept of the NVRAM manager: Storing the same information twice to enhance reliability of

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

8 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

E.g. could be used to provide different configuration settings for the CAN driver (CAN IDs, filter settings, ...) to an ECU which has otherwise identical application software (e.g. door module).

multiple of the virtual page size (see Figure [7.1\)](#page-14-1). Virtual address Consisting of 16 bit block number and 16 bit offset inside the logical block.

device) that is used to access a logical block.

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[1\]](#page-8-3), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

9 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-8-3"></span>[1] General Specification of Basic Software Modules

<span id="page-8-4"></span>[2] Requirements on Memory Hardware Abstraction Layer AUTOSAR\_CP\_SRS\_MemoryHWAbstractionLayer

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-8-2"></span>**3.2 Related specification**

also valid for EEEPROM Abstraction.

quired specification for EEEPROM Abstraction.

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-2"></span>**4.2 Applicability to car domains**

10 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-9-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

<span id="page-10-0"></span>**5 Dependencies to other modules**

the configuration of the NVRAM manager.

This module depends on the capabilities of the underlying EEPROM driver as well as

11 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

[\[SWS\\_Ea\\_00026\]](#page-23-0) [\[SWS\\_Ea\\_00056\]](#page-31-2) [\[SWS\\_Ea\\_00072\]](#page-21-1) [\[SWS\\_Ea\\_00089\]](#page-25-1) [\[SWS\\_Ea\\_00090\]](#page-26-1) [\[SWS\\_Ea\\_00174\]](#page-26-2)

[\[SWS\\_Ea\\_00097\]](#page-32-2) [\[SWS\\_Ea\\_00098\]](#page-33-2)

[\[SWS\\_Ea\\_00051\]](#page-31-3) [\[SWS\\_Ea\\_00054\]](#page-34-0) [\[SWS\\_Ea\\_00055\]](#page-35-0) [\[SWS\\_Ea\\_00094\]](#page-30-2) [\[SWS\\_Ea\\_00141\]](#page-34-1) [\[SWS\\_Ea\\_00142\]](#page-34-2) [\[SWS\\_Ea\\_00143\]](#page-34-3) [\[SWS\\_Ea\\_00144\]](#page-35-1) [\[SWS\\_Ea\\_00145\]](#page-35-2) [\[SWS\\_Ea\\_00146\]](#page-35-3)

[\[SWS\\_Ea\\_00017\]](#page-20-2) [\[SWS\\_Ea\\_00084\]](#page-20-3)

[\[SWS\\_Ea\\_00065\]](#page-30-3) [\[SWS\\_Ea\\_00135\]](#page-27-1) [\[SWS\\_Ea\\_00147\]](#page-22-1) [\[SWS\\_Ea\\_00148\]](#page-23-1) [\[SWS\\_Ea\\_00149\]](#page-28-2) [\[SWS\\_Ea\\_00152\]](#page-29-1) [\[SWS\\_Ea\\_00158\]](#page-22-2) [\[SWS\\_Ea\\_00159\]](#page-24-1) [\[SWS\\_Ea\\_00161\]](#page-28-3) [\[SWS\\_Ea\\_00162\]](#page-30-4) [\[SWS\\_Ea\\_00164\]](#page-28-4) [\[SWS\\_Ea\\_00167\]](#page-22-3) [\[SWS\\_Ea\\_00168\]](#page-22-4) [\[SWS\\_Ea\\_00169\]](#page-22-5) [\[SWS\\_Ea\\_00170\]](#page-22-6) [\[SWS\\_Ea\\_00172\]](#page-23-2) [\[SWS\\_Ea\\_00173\]](#page-24-2) [\[SWS\\_Ea\\_00175\]](#page-27-2)

[\[SWS\\_Ea\\_00035\]](#page-26-3) [\[SWS\\_Ea\\_00128\]](#page-20-4) [\[SWS\\_Ea\\_00130\]](#page-21-2) [\[SWS\\_Ea\\_00131\]](#page-23-3) [\[SWS\\_Ea\\_00132\]](#page-24-3) [\[SWS\\_Ea\\_00134\]](#page-26-4) [\[SWS\\_Ea\\_00136\]](#page-29-3) [\[SWS\\_Ea\\_00171\]](#page-23-4)

[\[SWS\\_Ea\\_00190\]](#page-19-5) [\[SWS\\_Ea\\_00191\]](#page-20-5)

[\[SWS\\_Ea\\_00005\]](#page-13-3) [\[SWS\\_Ea\\_00068\]](#page-14-2) [\[SWS\\_Ea\\_00075\]](#page-13-4) [\[SWS\\_Ea\\_00137\]](#page-13-5)

[\[SWS\\_Ea\\_00153\]](#page-31-4)

[\[SWS\\_Ea\\_00195\]](#page-28-1)

[\[SWS\\_Ea\\_00176\]](#page-29-2)

[\[SWS\\_Ea\\_00096\]](#page-31-5)

[\[SWS\\_Ea\\_00178\]](#page-31-6)

[\[SWS\\_Ea\\_00092\]](#page-28-5)

<span id="page-11-0"></span>**6 Requirements Tracing**

<span id="page-11-6"></span>**[RS\_BRF\_01048]** AUTOSAR module design shall

<span id="page-11-12"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall

<span id="page-11-10"></span>**[RS\_BRF\_01064]** AUTOSAR BSW shall provide

<span id="page-11-8"></span>**[RS\_BRF\_01812]** AUTOSAR non-volatile memory

<span id="page-11-4"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-11-11"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

<span id="page-11-5"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-11-9"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-11-3"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

blocks

<span id="page-11-1"></span>**[SRS\_MemHwAb\_-**

**14001]**

implementation

<span id="page-11-7"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

The following tables reference the requirements specified in [\[1\]](#page-8-3) and [\[2\]](#page-8-4), and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

support modules to cooperate in a multitasking environment

provide standardized interfaces

functionality shall support the prioritization and asynchronous

able to initialize variables and hardware in a separate initialization

Modules shall check passed API

AUTOSAR Basic Software Module shall be named according the defined

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

function to read out the version information of a dedicated module

configuration structure as single

The FEE and EA modules shall allow the configuration of the alignment of the start and end addresses of logical

5

12 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-11-13"></span><span id="page-11-2"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Ea\\_00099\]](#page-34-4) [\[SWS\\_Ea\\_00100\]](#page-34-5) **[SRS\_BSW\_00392]** Parameters shall have a type [\[SWS\\_Ea\\_00083\]](#page-19-3) [\[SWS\\_Ea\\_00117\]](#page-19-4)

parameters for validity

upper layer modules

execution of jobs

callback functions in order to access

4

[\[SWS\\_Ea\\_00080\]](#page-15-1)

[\[SWS\\_Ea\\_00024\]](#page-23-5)

[\[SWS\\_Ea\\_00021\]](#page-21-3)

[\[SWS\\_Ea\\_00063\]](#page-29-4)

[\[SWS\\_Ea\\_00025\]](#page-23-8)

[\[SWS\\_Ea\\_00104\]](#page-32-5)

[\[SWS\\_Ea\\_00104\]](#page-32-5)

[\[SWS\\_Ea\\_00006\]](#page-14-4)

[\[SWS\\_Ea\\_00104\]](#page-32-5)

**Table 6.1: RequirementsTracing**

13 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

[\[SWS\\_Ea\\_00066\]](#page-15-2) [\[SWS\\_Ea\\_00075\]](#page-13-4)

[\[SWS\\_Ea\\_00007\]](#page-14-3) [\[SWS\\_Ea\\_00021\]](#page-21-3) [\[SWS\\_Ea\\_00024\]](#page-23-5) [\[SWS\\_Ea\\_00036\]](#page-27-3)

[\[SWS\\_Ea\\_00087\]](#page-22-7) [\[SWS\\_Ea\\_00151\]](#page-23-6) [\[SWS\\_Ea\\_00159\]](#page-24-1) [\[SWS\\_Ea\\_00181\]](#page-23-7)

[\[SWS\\_Ea\\_00046\]](#page-16-2) [\[SWS\\_Ea\\_00047\]](#page-17-4) [\[SWS\\_Ea\\_00188\]](#page-32-3) [\[SWS\\_Ea\\_00189\]](#page-32-4)

[\[SWS\\_Ea\\_00037\]](#page-27-4) [\[SWS\\_Ea\\_00074\]](#page-31-7) [\[SWS\\_Ea\\_00091\]](#page-27-5) [\[SWS\\_Ea\\_00194\]](#page-27-6)

[\[SWS\\_Ea\\_00022\]](#page-21-4) [\[SWS\\_Ea\\_00086\]](#page-21-5) [\[SWS\\_Ea\\_00158\]](#page-22-2) [\[SWS\\_Ea\\_00179\]](#page-21-6)

[\[SWS\\_Ea\\_00077\]](#page-24-4) [\[SWS\\_Ea\\_00078\]](#page-24-5) [\[SWS\\_Ea\\_00088\]](#page-24-6) [\[SWS\\_Ea\\_00160\]](#page-24-7)

[\[SWS\\_Ea\\_00063\]](#page-29-4) [\[SWS\\_Ea\\_00064\]](#page-29-5) [\[SWS\\_Ea\\_00065\]](#page-30-3) [\[SWS\\_Ea\\_00093\]](#page-29-6)

**Requirement Description Satisfied by**

logical block

The FEE and EA modules shall allow the configuration of a required number of write cycles for each

The start address for a block erase or write operation shall always be aligned to the virtual 64K boundary

The FEE and EA modules shall provide upper layer modules with a virtual 32bit address space

The start address and length for reading a block shall not be limited to

The FEE and EA modules shall provide a conversion between the logical linear addresses and the physical memory addresses

The FEE and EA modules shall provide a write service that operates only on complete configured logical

Writing of immediate data shall not be delayed by internal management operations nor by erasing the memory area to be written to

The FEE and EA modules shall detect possible data inconsistencies due to aborted / interrupted write

The FEE and EA modules shall report possible data inconsistencies

The FEE and EA modules shall not return inconsistent data to the caller

The block numbers 0x0000 and 0x

The FEE and EA modules shall provide a service to invalidate a

The FEE and EA modules shall provide a read service that allows reading all or part of a logical block

The FEE and EA modules shall provide a service that allows canceling an ongoing asynchronous

The FEE and EA modules shall provide an erase service that operates only on complete logical blocks containing immediate data

FFFF shall not be used

Spreading of write access [\[SWS\\_Ea\\_00079\]](#page-15-3)

a certain alignment

blocks

operations

logical block

operation

<span id="page-12-4"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-0"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-9"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-7"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-2"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-8"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-3"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-10"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-5"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-14"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-15"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-1"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-12"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-6"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-11"></span>**[SRS\_MemHwAb\_-**

<span id="page-12-13"></span>**[SRS\_MemHwAb\_-**

**14002]**

**14005]**

**14006]**

**14007]**

**14009]**

**14010]**

**14012]**

**14013]**

**14014]**

**14015]**

**14016]**

**14026]**

**14028]**

**14029]**

**14031]**

**14032]**

<span id="page-13-0"></span>**7 Functional specification**

Manager).c*[\(SRS\\_MemHwAb\\_14001\)](#page-11-1)*

<span id="page-13-2"></span>**7.1.1 Addressing scheme and segmentation**

<span id="page-13-5"></span>**[SWS\_Ea\_00137]** dThe EEPROM Abstraction (EA) shall only accept one job at a time, i.e. the module shall not provide a queue for pending jobs (that's the job of the NVRAM

Note: Since the NvM is the only caller for this module and in order to keep this module reasonably small, the modules functions shall not check, whether the module is currently busy or not. It is the responsibility of the NvM to serialize the pending jobs and

The EEPROM Abstraction (EA) provides upper layers with a 32bit virtual linear address space and uniform segmentation scheme. This virtual 32bit addresses consists of

• a 16bit block number - allowing a (theoretical) number of 65536 logical blocks

The 16bit block number represents a configurable (virtual) paging mechanism. The values for this address alignment can be derived from that of the underlying EEPROM driver and device. This virtual paging is configurable via the parameter EA\_VIRTUAL\_

<span id="page-13-4"></span>**[SWS\_Ea\_00075]** dThe configuration of the Ea module shall be such that the virtual page size (defined in EA\_VIRTUAL\_PAGE\_SIZE) is an integer multiple of the physical page size, i.e. it is not allowed to configure a smaller virtual page than the actual

The size of a virtual page is configured to be eight bytes, thus the address alignment is eight bytes. The logical block with block number 1 is placed at physical address x. The logical block with the block number 2 then would be placed at x+8, block number

Note: This specification requirement allows the physical start address of a logical block to be calculated rather than making a lookup table necessary for the address mapping.

<span id="page-13-3"></span>**[SWS\_Ea\_00005]** dEach configured logical block shall take up an integer multiple of the configured virtual page size [EaVirtualPageSize](#page-44-0).c*[\(SRS\\_MemHwAb\\_14001\)](#page-11-1)*

Example: If the virtual page size is configured to be eight bytes, logical blocks can be

14 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

physical page size.c*[\(SRS\\_MemHwAb\\_14001,](#page-11-1) [SRS\\_MemHwAb\\_14005\)](#page-12-0)*

of size 8, 16, 24, 32, ... bytes but not e.g. 10, 20, 50, ... bytes.

• a 16bit block offset - allowing a (theoretical) block size of 64Kbyte per block

only start a new job after the previous one has been finished or canceled.

<span id="page-13-1"></span>**7.1 General behavior**

PAGE\_SIZE.

Example:

3 would be placed at x+16.

<span id="page-14-2"></span>**[SWS\_Ea\_00068]** dLogical blocks must not overlap each other and must not be con-

Example: The address alignment / virtual paging is configured to be eight bytes by setting the parameter EA\_VIRTUAL\_PAGE\_SIZE accordingly. The logical block number 1 is configured to have a size of 32 bytes (see Figure [7.1\)](#page-14-1). This logical block would use exactly 4 virtual pages. The next logical block thus would get the block number 5, since block numbers 2, 3 and 4 are "blocked" by the first logical block. This second block is configured to have a size of 100 bytes, taking up 13 virtual pages and leaving 4 bytes of the last page unused. The next available logical block number thus would be 17.

<span id="page-14-1"></span>**Figure 7.1: Virtual vs. physical memory layout**

<span id="page-14-4"></span>**[SWS\_Ea\_00006]** dThe block numbers 0x0000 and 0xFFFF shall not be configurable

<span id="page-14-3"></span>**[SWS\_Ea\_00007]** dDepending on the implementation of the EA module and the exact address format used, the functions of the EA module shall combine the 16bit block number and 16bit block offset to derive the physical EEPROM address needed for the

15 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

for a logical block [EaBlockNumber](#page-45-1).c*[\(SRS\\_MemHwAb\\_14026\)](#page-12-1)*

underlying EEPROM driver.c*[\(SRS\\_MemHwAb\\_14009\)](#page-12-2)*

<span id="page-14-0"></span>**7.1.2 Address calculation**

tained within one another.c*[\(SRS\\_MemHwAb\\_14001\)](#page-11-1)*

Note: The exact address format needed by the underlying EEPROM driver and therefore the mechanism how to derive the physical EEPROM address from the given 16bit block number and 16bit block offset depends on the EEPROM device and the implementation of the EEPROM device driver and can therefore not be specified in this

<span id="page-15-2"></span>**[SWS\_Ea\_00066]** dOnly those bits of the 16bit block number, that do not denote a specific dataset or redundant copy shall be used for address calculation.c*[\(SRS\\_MemH-](#page-12-0)*

Note: Since this information is needed by the NVRAM manager, the number of bits to encode this can be configured for the NVRAM manager with the parameter NVM\_

Example: Dataset information is configured to be encoded in the four LSB's of the 16bit block number (allowing for a maximum of 16 datasets per NVRAM block and a total of 4094 NVRAM blocks). An implementer decides to store all datasets of a logical block directly adjacent and using the length of the block and a pointer to access each dataset. To calculate the start address of the block (the address of the first dataset) she/he uses only the 12 MSB's, to access a specific dataset she/he adds the size of the block multiplied by the dataset index (the four LSB's) to this start address (Figure [7.2\)](#page-15-4).

<span id="page-15-4"></span>**Figure 7.2: Block number and dataset index**

<span id="page-15-3"></span>**[SWS\_Ea\_00079]** dThe configuration of the Ea module shall define the expected number of erase/write cycles for each logical block in the configuration parameter EaNum-

<span id="page-15-1"></span>**[SWS\_Ea\_00080]** dIf the underlying EEPROM device or device driver does not provide at least the configured number of erase/write cycles per physical memory cell (given in the parameter EepAllowedWriteCycles), the EA module shall provide mechanisms to

16 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

document.

*[wAb\\_14005\)](#page-12-0)*

DATASET\_SELECTION\_BITS.

<span id="page-15-0"></span>**7.1.3 Limitation of erase / write cycles**

berOfWriteCycles.c*[\(SRS\\_MemHwAb\\_14012\)](#page-12-3)*

spread the erase/ write access such that the physical device is not overstressed. This shall also apply to all management data used internally by the EA module.c*[\(SRS\\_-](#page-12-4)*

Example: The logical block number 1 is configured for an expected 500.000 write cycles, the underlying EEPROM device and device driver are only specified for 100.000 erase cycles. In this case the EA module has to provide (at least) five separate memory areas and alternate the access between those areas internally, so that each physical

Blocks, containing immediate data, have to be written instantaneously, i.e. such blocks shall be writable without the need, to first erase the corresponding memory area (e.g. by using pre-erased memory). An ongoing lower priority read / erase / write or compare

Note: A running operation on the hardware (e.g. writing one page or erasing one sector) can usually not be aborted once it has been started. The maximum time of the longest hardware operation thus has to be accepted as delay even for immediate data.

Example: Three blocks with 10 bytes each have been configured for immediate data. The EA module / configuration tool reserves these 30 bytes (plus the implementation specific overhead per block / page if needed) for use by this immediate data only. That

Now, the NVRAM manager has requested the EA module to write a data block of 100 bytes. While this block is being written a situation occurs that one (or several) of the immediate data blocks need to be written. Therefore the NVRAM manager cancels the ongoing write request and subsequently issues the write request for the (first) block containing immediate data. The cancelation of the ongoing write request is performed synchronously by the EA module and the underlying EEPROM driver that is the write request for the immediate data can be started without any further delay. However, before the first bytes of immediate data can be written, the EA module respectively the underlying EEPROM driver have to wait for the end of an ongoing hardware access from the previous write request (e.g. writing of a page, erasing of a sector, transfer via

<span id="page-16-2"></span>**[SWS\_Ea\_00046]** dThe Ea module shall manage for each block the information, whether this block is "correct" from the point of view of the EA module or not. This consistency information shall only concern the internal handling of the block, not the

17 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

job shall be canceled by the NVRAM manager before immediate data is written.

is this memory area shall not be used for storage of other data blocks.

<span id="page-16-1"></span>**7.1.5 Managing block consistency information**

block's contents.c*[\(SRS\\_MemHwAb\\_14014\)](#page-12-5)*

memory location is only erased for a maximum of the specified 100.000 cycles.

*[MemHwAb\\_14002\)](#page-12-4)*

SPI, ...).

<span id="page-16-0"></span>**7.1.4 Handling of "immediate" data**

. Upon the successful end of the block write

<span id="page-17-4"></span>**[SWS\_Ea\_00047]** dWhen a block write operation is started the EA module shall mark

operation, the EA module shall mark the block as consistent (again).c*[\(SRS\\_MemH-](#page-12-5)*

Note: This internal management information should not be mixed up with the validity information of a block which can be manipulated by using the Ea\_InvalidateBlock service, i.e. the EA module shall be able to distinguish between an inconsistent block and

**[SWS\_Ea\_00197]** dThe Ea shall align internal buffers to the EaBufferAlignmentValue

**[SWS\_Ea\_00198]** dThe Ea shall align read request to the EaMinimumReadPageSize.c

*Type of error Related error code Error value*

*Type of error Related error code Error value* API service called while module is busy EA\_E\_BUSY 0x06 Ea\_Cancel called while no job was pending EA\_E\_INVALID\_CANCEL 0x08

<span id="page-17-5"></span><sup>1</sup>This does not necessarily mean a write operation on the physical device. If there are other means to detect the consistency of a logical block, changing the management information stored with the block

18 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

API service called with invalid block number EA\_E\_INVALID\_BLOCK\_NO 0x02 API service called with invalid block offset EA\_E\_INVALID\_BLOCK\_OFS 0x03 API service called with invalid pointer argument EA\_E\_PARAM\_POINTER 0x04

EA\_E\_UNINIT 0x01

EA\_E\_INVALID\_BLOCK\_LEN 0x05

a block that has been deliberately invalidated by the upper layer.

**[SWS\_Ea\_91001] Definiton of development errors in module Ea** d

**[SWS\_Ea\_91002] Definiton of runtime errors in module Ea** d

the corresponding block as inconsistent [1](#page-17-5)

*[wAb\\_14014\)](#page-12-5)*

Ref.c*()*

initialized

information

shall be avoided.

c*()*

*()*

<span id="page-17-0"></span>**7.1.6 Buffer Alignment**

<span id="page-17-1"></span>**7.2 Error Classification**

<span id="page-17-2"></span>**7.2.1 Development Errors**

API service called while module is not (yet)

API service called with invalid block length

<span id="page-17-3"></span>**7.2.2 Runtime Errors**

c*()*

<span id="page-18-0"></span>**7.2.3 Transient Faults**

There are no transient faults.

<span id="page-18-1"></span>**7.2.4 Production Errors**

There are no production errors.

<span id="page-18-2"></span>**7.2.5 Extended Production Errors**

There are no extended production errors.

19 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-19-0"></span>**8 API specification**

<span id="page-19-3"></span>**[SWS\_Ea\_00083] Definition of imported datatypes of module Ea** d

MemAcc\_GeneralTypes.h MemAcc\_AddressAreaIdType MemAcc\_GeneralTypes.h MemAcc\_AddressType MemAcc\_GeneralTypes.h MemAcc\_DataType MemAcc\_GeneralTypes.h MemAcc\_JobResultType

MemAcc\_GeneralTypes.h MemAcc\_LengthType

MemIf.h MemIf\_StatusType

Std\_Types.h Std\_VersionInfoType

extended for a specific EA module or hardware platform.c*[\(SRS\\_BSW\\_00392\)](#page-11-2)*

<span id="page-19-4"></span>**[SWS\_Ea\_00117]** dThe types mentioned in SWS\_Ea\_00083 shall not be changed or

20 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

*Module Header File Imported Type*

MemIf MemIf.h MemIf\_JobResultType

<span id="page-19-5"></span>**[SWS\_Ea\_00190] Definition of datatype Ea\_ConfigType** d

<span id="page-19-6"></span>implementation specific *Type* –

*Description* Configuration data structure of the Ea module.

*Comment* –

Std Std\_Types.h Std\_ReturnType

<span id="page-19-1"></span>**8.1 Imported types**

c*[\(SRS\\_BSW\\_00392\)](#page-11-2)*

<span id="page-19-2"></span>**8.2 Type definitions**

*Name* Ea\_ConfigType *Kind* Structure

*Available via* Ea.h

c*[\(SRS\\_BSW\\_00414\)](#page-11-3)*

*Elements*

MemAcc

<span id="page-20-0"></span>**8.3 Function definitions**

*Service Name* Ea\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ea.h

PTR value.c*[\(SRS\\_BSW\\_00414\)](#page-11-3)*

c*[\(SRS\\_BSW\\_00101\)](#page-11-4)*

set NULL\_PTR value.

operation of the EA module.

*[BSW\\_00101\)](#page-11-4)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Ea\_Init (

)

*Description* Initializes the EEPROM abstraction module.

tion has been successfully finished.c*[\(SRS\\_BSW\\_00406\)](#page-11-5)*

<span id="page-20-3"></span>**[SWS\_Ea\_00084] Definition of API function Ea\_Init** d

<span id="page-20-6"></span>[const Ea\\_ConfigType\\*](#page-19-6) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

<span id="page-20-5"></span>**[SWS\_Ea\_00191]** dThe configuration pointer ConfigPtr shall always have a NULL\_

Note: the Configuration pointer ConfigPtr is currently not used and shall therefore be

<span id="page-20-2"></span>**[SWS\_Ea\_00017]** dThe function Ea\_Init shall shall set the module state from MEMIF\_ UNINIT to MEMIF\_BUSY\_INTERNAL once it starts the module's initialization.c*[\(SRS\\_-](#page-11-4)*

<span id="page-20-4"></span>**[SWS\_Ea\_00128]** dIf initialization is finished within Ea\_Init, the function Ea\_Init shall set the module state from MEMIF\_BUSY\_INTERNAL to MEMIF\_IDLE once initializa-

Note: The Ea module's environment shall not call the function Ea\_Init during a running

21 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-20-1"></span>**8.3.1 Ea\_Init**

BlockNumber Number of logical block, also denoting start address of that block

E\_NOT\_OK: The requested job has not been accepted by the EA

in EEPROM. BlockOffset Read address offset inside the block

Length Number of bytes to read

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module. *Description* Reads Length bytes of block Blocknumber at offset BlockOffset into the buffer DataBufferPtr.

<span id="page-21-3"></span>**[SWS\_Ea\_00021]** dThe function Ea\_Read shall take the block number and offset and calculate the corresponding memory read address.c*[\(SRS\\_MemHwAb\\_14007,](#page-12-7) [SRS\\_-](#page-12-2)*

Note: The address offset and length parameter can take any value within the given types range, this allows reading of an arbitrary number of bytes from an arbitrary ad-

<span id="page-21-1"></span>**[SWS\_Ea\_00072]** dThe EA module shall execute the read operation asynchronously

<span id="page-21-4"></span>**[SWS\_Ea\_00022]** dIf the current module status is MEMIF\_IDLE or if the current module status is MEMIF\_BUSY INTERNAL, the function Ea\_Read shall accept the read request, copy the given / computed parameters to module internal variables, initiate a read job, set the EA module status to MEMIF\_BUSY, set the job result to MEMIF\_

<span id="page-21-6"></span>**[SWS\_Ea\_00179]** dIf the current module status is MEMIF\_UNINIT or MEMIF\_BUSY, the function Ea\_Read shall reject the job request and return with E\_NOT\_OK.c*[\(SRS\\_-](#page-12-6)*

<span id="page-21-2"></span>**[SWS\_Ea\_00130]** dIf development error detection for the module EA is enabled: the function Ea\_Read shall check if the module state is MEMIF\_UNINIT. If this is the case, the function Ea\_Read shall reject the read request, raise the development error EA\_

22 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-21-0"></span>**8.3.2 Ea\_Read**

*Service Name* Ea\_Read

*Service ID [hex]* 0x02

*Parameters (inout)* None

*Available via* Ea.h

c*[\(SRS\\_MemHwAb\\_14029\)](#page-12-6)*

dress inside a logical block.

*[MemHwAb\\_14009\)](#page-12-2)*

*[MemHwAb\\_14029\)](#page-12-6)*

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* Std\_ReturnType Ea\_Read (

)

<span id="page-21-5"></span>**[SWS\_Ea\_00086] Definition of API function Ea\_Read** d

uint16 Length

*Parameters (out)* DataBufferPtr Pointer to data buffer

within the EA module's main function.c*[\(RS\\_BRF\\_01048\)](#page-11-6)*

JOB\_PENDING and return with E\_OK.c*[\(SRS\\_MemHwAb\\_14029\)](#page-12-6)*

E\_UNINIT and return with E\_NOT\_OK.c*[\(SRS\\_BSW\\_00406\)](#page-11-5)*

uint16 BlockNumber, uint16 BlockOffset, uint8\* DataBufferPtr,

<span id="page-22-3"></span>**[SWS\_Ea\_00167]** dThe function Ea\_Read shall check if the module state is MEMIF\_ BUSY. If this is the case, the function Ea\_Read shall reject the read request, raise the

<span id="page-22-1"></span>**[SWS\_Ea\_00147]** dIf development error detection is enabled for the module: the function Ea\_Read shall check whether the given block number is valid (i.e. inside the configured range). If this is not the case, the function Ea\_Read shall reject the read request, raise the development error EA\_E\_INVALID\_BLOCK\_NO and return E\_NOT\_

<span id="page-22-4"></span>**[SWS\_Ea\_00168]** dIf development error detection is enabled for the module: the function Ea\_Read shall check that the given block offset is valid (i.e. that it is less than the block length configured for this block). If this is not the case, the function Ea\_Read shall reject the read request, raise the development error EA\_E\_INVALID\_BLOCK\_

<span id="page-22-5"></span>**[SWS\_Ea\_00169]** dIf development error detection is enabled for the module: the function Ea\_Read shall check that the given length information is valid, i.e. that the requested length information plus the block offset do not exceed the block end address (block start address plus configured block length). If this is not the case, the function Ea\_Read shall reject the read request, raise the development error EA\_E\_INVALID\_

<span id="page-22-6"></span>**[SWS\_Ea\_00170]** dIf development error detection is enabled for the module: the function Ea\_Read shall check that the given data pointer is valid (i.e. that it is not NULL). If this is not the case, the function Ea\_Read shall reject the read request, raise the development error EA\_E\_PARAM\_POINTER and return with E\_NOT\_OK.c*[\(SRS\\_BSW\\_-](#page-11-7)*

<span id="page-22-2"></span>**[SWS\_Ea\_00158]** dIf a read request is rejected by the function Ea\_Read, i.e. requirements SWS\_Ea\_00130, SWS\_Ea\_00147, SWS\_Ea\_00167, SWS\_Ea\_00168, SWS\_ Ea\_00169, SWS\_Ea\_00170 or SWS\_Ea\_00179 apply, the function Ea\_Read shall not change the current module status or job result.c*[\(SRS\\_MemHwAb\\_14029,](#page-12-6) [SRS\\_-](#page-11-7)*

5

23 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

runtime error EA\_E\_BUSY and return with E\_NOT\_OK.c*[\(SRS\\_BSW\\_00323\)](#page-11-7)*

OFS and return with E\_NOT\_OK.c*[\(SRS\\_BSW\\_00323\)](#page-11-7)*

BLOCK\_LEN and return with E\_NOT\_OK.c*[\(SRS\\_BSW\\_00323\)](#page-11-7)*

<span id="page-22-7"></span>**[SWS\_Ea\_00087] Definition of API function Ea\_Write** d

<span id="page-22-8"></span>uint16 BlockNumber, const uint8\* DataBufferPtr

*Syntax* Std\_ReturnType Ea\_Write (

)

OK.c*[\(SRS\\_BSW\\_00323\)](#page-11-7)*

*[00323\)](#page-11-7)*

*[BSW\\_00323\)](#page-11-7)*

<span id="page-22-0"></span>**8.3.3 Ea\_Write**

*Service Name* Ea\_Write

*Service ID [hex]* 0x03

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

E\_NOT\_OK: The requested job has not been accepted by the EA

4

DataBufferPtr Pointer to data buffer

*Description* Writes the contents of the DataBufferPtr to the block BlockNumber.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

<span id="page-23-5"></span>**[SWS\_Ea\_00024]** dThe function Ea\_Write shall take the block number and calculate the corresponding memory write address. The block offset shall be fixed to zero for

<span id="page-23-6"></span>**[SWS\_Ea\_00151]** dThe function Ea\_Write shall set the length parameter for the write

<span id="page-23-8"></span>**[SWS\_Ea\_00025]** dIf the current module status is MEMIF\_IDLE or if the current module status is MEMIF\_BUSY INTERNAL, the function Ea\_Write shall accept the write request, copy the given / computed parameters to module internal variables, initiate a write job, set the EA module status to MEMIF\_BUSY, set the job result to MEMIF\_

<span id="page-23-7"></span>**[SWS\_Ea\_00181]** dIf the current module status is MEMIF\_UNINIT or MEMIF\_BUSY, the function Ea\_Write shall reject the job request and return with E\_NOT\_OK.c*[\(SRS\\_-](#page-12-8)*

<span id="page-23-0"></span>**[SWS\_Ea\_00026]** dThe EA module shall execute the write job of the function Ea\_Write

<span id="page-23-3"></span>**[SWS\_Ea\_00131]** dIf development error detection for the module EA is enabled: the function Ea\_Write shall check if the module state is MEMIF\_UNINIT. If this is the case, the function Ea\_Write shall reject the write request, raise the development error EA\_

<span id="page-23-4"></span>**[SWS\_Ea\_00171]** dThe function Ea\_Write shall check if the module state is MEMIF\_ BUSY. If this is the case, the function Ea\_Write shall reject the write request, raise the

<span id="page-23-1"></span>**[SWS\_Ea\_00148]** dIf development error detection for the module EA is enabled: the function Ea\_Write shall check whether the given block number is valid (i.e. inside the configured range). If this is not the case, the function Ea\_Write shall reject the write request, raise the development error EA\_E\_INVALID\_BLOCK\_NO and return with E\_

<span id="page-23-2"></span>**[SWS\_Ea\_00172]** dIf development error detection is enabled for the module: the function Ea\_Write shall check that the given data pointer is valid (i.e. that it is not NULL). If this is not the case, the function Ea\_Write shall reject the write request, raise the de-

24 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

runtime error EA\_E\_BUSY and return with E\_NOT\_OK.c*[\(SRS\\_BSW\\_00406\)](#page-11-5)*

this address calculation.c*[\(SRS\\_MemHwAb\\_14006,](#page-12-9) [SRS\\_MemHwAb\\_14009\)](#page-12-2)*

job to the length configured for this logical block.c*[\(SRS\\_MemHwAb\\_14010\)](#page-12-8)*

JOB\_PENDING and return with E\_OK.c*[\(SRS\\_MemHwAb\\_14013\)](#page-12-10)*

E\_UNINIT and return with E\_NOT\_OK.c*[\(SRS\\_BSW\\_00406\)](#page-11-5)*

asynchronously within the EA module's main function.c*[\(RS\\_BRF\\_01048\)](#page-11-6)*

*Parameters (in)*

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ea.h

c*[\(SRS\\_MemHwAb\\_14010\)](#page-12-8)*

*[MemHwAb\\_14010\)](#page-12-8)*

NOT\_OK.c*[\(SRS\\_BSW\\_00323\)](#page-11-7)*

in EEPROM.

BlockNumber Number of logical block, also denoting start address of that block

velopment error EA\_E\_PARAM\_POINTER and return with E\_NOT\_OK.c*[\(SRS\\_BSW\\_-](#page-11-7)*

<span id="page-24-1"></span>**[SWS\_Ea\_00159]** dIf a write request is rejected by the function Ea\_Write, i.e. requirements SWS\_Ea\_00131, SWS\_Ea\_00171, SWS\_Ea\_00148, SWS\_Ea\_00172 or SWS\_Ea\_00181 apply, the function Ea\_Write shall not change the current module sta-

<span id="page-24-3"></span>**[SWS\_Ea\_00132]** dIf development error detection for the module EA is enabled: the function Ea\_Cancel shall check if the module state is MEMIF\_UNINIT. If this is the case, the function Ea\_Cancel shall raise the development error EA\_E\_UNINIT and

<span id="page-24-4"></span>**[SWS\_Ea\_00077]** dIf the current module status is MEMIF\_BUSY (i.e. the request to cancel a pending job is accepted by the function Ea\_Cancel), the function Ea\_Cancel shall call the cancel function of the underlying EEPROM driver.c*[\(SRS\\_MemHwAb\\_-](#page-12-11)*

<span id="page-24-5"></span>**[SWS\_Ea\_00078]** dIf the current module status is MEMIF\_BUSY (i.e. the request to cancel a pending job is accepted by the function Ea\_Cancel), the function Ea\_Cancel shall reset the EA module's internal variables to make the module ready for a new job request. I.e. the function Ea\_Cancel shall set the job result to MEMIF\_JOB\_CAN-

<span id="page-24-7"></span>**[SWS\_Ea\_00160]** dIf the current module status is not MEMIF\_BUSY (i.e. the request to cancel a pending job is rejected by the function Ea\_Cancel), the function Ea\_Cancel shall not change the current module status or job result.c*[\(SRS\\_MemHwAb\\_14031\)](#page-12-11)*

<span id="page-24-2"></span>**[SWS\_Ea\_00173]** dIf the current module status is not MEMIF\_BUSY (i.e. there is no job to cancel and therefore the request to cancel a pending job is rejected by the func-

25 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

CELED and the module status to MEMIF\_IDLE.c*[\(SRS\\_MemHwAb\\_14031\)](#page-12-11)*

return to the caller without changing any internal variables.c*[\(SRS\\_BSW\\_00406\)](#page-11-5)*

tus or job result.c*[\(SRS\\_MemHwAb\\_14010,](#page-12-8) [SRS\\_BSW\\_00323\)](#page-11-7)*

<span id="page-24-6"></span>**[SWS\_Ea\_00088] Definition of API function Ea\_Cancel** d

*[00323\)](#page-11-7)*

<span id="page-24-0"></span>**8.3.4 Ea\_Cancel**

*Service Name* Ea\_Cancel

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x04

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ea.h

c*[\(SRS\\_MemHwAb\\_14031\)](#page-12-11)*

*[14031\)](#page-12-11)*

*Syntax* void Ea\_Cancel (

<span id="page-24-8"></span>void )

*Description* Cancels the ongoing asynchronous operation.

tion Ea\_Cancel), the function Ea\_Cancel shall raise the runtime error EA\_E\_INVALID\_

*Return value* MemIf\_StatusType MEMIF\_UNINIT: The EA module has not been initialized (yet).

**[SWS\_Ea\_00034]** dThe function Ea\_GetStatus shall return MEMIF\_UNINIT if the mod-

**[SWS\_Ea\_00156]** dThe function Ea\_GetStatus shall return MEMIF\_IDLE if the module is neither processing a request from the upper layer nor is it doing an internal manage-

**[SWS\_Ea\_00157]** dThe function Ea\_GetStatus shall return MEMIF\_BUSY if it is cur-

**[SWS\_Ea\_00073]** dThe function Ea\_GetStatus shall return MEMIF\_BUSY\_INTER-

Note: Internal management operation may e.g. be a re-organization of the used EEP-ROM memory (garbage collection). This may imply that the underlying device driver is

26 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

MEMIF\_IDLE: The EA module is currently idle. MEMIF\_BUSY: The EA module is currently busy.

internal management operations.

MEMIF\_BUSY\_INTERNAL: The EA module is currently busy with

<span id="page-25-1"></span>**[SWS\_Ea\_00089] Definition of API function Ea\_GetStatus** d

*Syntax* MemIf\_StatusType Ea\_GetStatus ( void )

CANCEL.c*[\(SRS\\_BSW\\_00323\)](#page-11-7)*

*Service Name* Ea\_GetStatus

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Description* Service to return the Status.

rently processing a request from the upper layer.c*()*

NAL, if an internal management operation is currently ongoing.c*()*

ule has not (yet) been initialized.c*()*

*Service ID [hex]* 0x05

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* Ea.h

c*[\(RS\\_BRF\\_01048\)](#page-11-6)*

ment operation.c*()*

- at least temporarily - busy.

<span id="page-25-0"></span>**8.3.5 Ea\_GetStatus**

MEMIF\_JOB\_PENDING: The last job is waiting for execution or

MEMIF\_JOB\_CANCELED: The last job has been canceled (which

MEMIF\_JOB\_FAILED: The last job was not finished successfully

MEMIF\_BLOCK\_INCONSISTENT: The requested block is

MEMIF\_BLOCK\_INVALID: The requested block has been invalidated, the requested operation can not be performed.

inconsistent, it may contain corrupted data.

<span id="page-26-0"></span>**8.3.6 Ea\_GetJobResult**

*Service ID [hex]* 0x06

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* Ea.h

c*[\(RS\\_BRF\\_01048\)](#page-11-6)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Description* Service to return the JobResult.

*Service Name* Ea\_GetJobResult

<span id="page-26-1"></span>**[SWS\_Ea\_00090] Definition of API function Ea\_GetJobResult** d

*Return value* MemIf\_JobResultType MEMIF\_JOB\_OK: The last job has been finished successfully.

currently being executed.

means it failed).

(it failed).

<span id="page-26-4"></span>**[SWS\_Ea\_00134]** dIf development error detection for the module EA is enabled: the function Ea\_GetJobResult shall check if the module state is MEMIF\_UNINIT. If this is the case, the function Ea\_GetJobResult shall raise the development error EA\_E\_

<span id="page-26-3"></span>**[SWS\_Ea\_00035]** dThe function Ea\_GetJobResult shall return the status of the last

<span id="page-26-2"></span>**[SWS\_Ea\_00174]** dOnly those jobs which have been requested directly by the upper layer shall have influence on the job result returned by the function Ea\_GetJobResult. I.e. jobs which are issued by the EA module itself in the course of internal management

Note: To facilitate this, the EA module may have to implement a second set of local

Note: Internal management operations (e.g. "garbage collection") will only be invoked in the context of jobs requested from the NvM. Whether they have to be done before or after the requested job is the decision of the modules implementor and shall not be

27 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

UNINIT and return with MEMIF\_JOB\_FAILED.c*[\(SRS\\_BSW\\_00406\)](#page-11-5)*

job requested by the NVRAM manager.c*[\(SRS\\_BSW\\_00406\)](#page-11-5)*

operations shall not alter the job result.c*[\(RS\\_BRF\\_01048\)](#page-11-6)*

variables to store the data for internal jobs.

detailed in this specification.

*Syntax* MemIf\_JobResultType Ea\_GetJobResult ( void )

E\_NOT\_OK - only if DET is enabled: The requested job has not

been accepted by the EA module.

<span id="page-27-0"></span>**8.3.7 Ea\_InvalidateBlock**

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ea.h

c*[\(SRS\\_MemHwAb\\_14028\)](#page-12-12)*

specification.

*[\(SRS\\_BSW\\_00323\)](#page-11-7)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service Name* Ea\_InvalidateBlock

)

*Description* Invalidates the block BlockNumber.

accordingly.c*[\(SRS\\_MemHwAb\\_14028\)](#page-12-12)*

<span id="page-27-5"></span>**[SWS\_Ea\_00091] Definition of API function Ea\_InvalidateBlock** d

*Parameters (in)* BlockNumber Number of logical block, also denoting start address of that block in EEPROM.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

<span id="page-27-3"></span>**[SWS\_Ea\_00036]** dThe function Ea\_InvalidateBlock shall take the block number and

<span id="page-27-4"></span>**[SWS\_Ea\_00037]** dDepending on implementation, the function Ea\_InvalidateBlock shall invalidate the block <BlockNumber> by either calling the erase function of the underlying device driver or changing some module internal management information

Note: How exactly the requested block is invalidated depends on the module's implementation and will not be further detailed in this specification. The internal management information has to be stored in NV memory since it has to be resistant against resets. What this information is and how it is stored is not further detailed by this

<span id="page-27-1"></span>**[SWS\_Ea\_00135]** dIf development error detection for the module Ea is enabled: the function Ea\_InvalidateBlock shall check if the module state is MEMIF\_UNINIT. If this is the case, the function Ea\_InvalidateBlock shall reject the invalidation request, raise the development error EA\_E\_UNINIT and return with E\_NOT\_OK.c*[\(SRS\\_BSW\\_00323\)](#page-11-7)*

<span id="page-27-2"></span>**[SWS\_Ea\_00175]** dThe function Ea\_InvalidateBlock shall check if the module state is MEMIF\_BUSY. If this is the case, the function Ea\_InvalidateBlock shall reject the invalidation request, raise the runtime error EA\_E\_BUSY and return with E\_NOT\_OK.c

<span id="page-27-6"></span>**[SWS\_Ea\_00194]** dThe function Ea\_InvalidateBlock shall check if the module state is MEMIF\_IDLE or MEMIF\_BUSY\_INTERNAL. If this is the case the module shall accept the invalidation request, set the Ea module status to MEMIF\_BUSY, set the job result to MEMIF\_JOB\_PENDING and return E\_OK to the caller.c*[\(SRS\\_MemHwAb\\_14028\)](#page-12-12)*

28 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

calculate the corresponding memory block address.c*[\(SRS\\_MemHwAb\\_14009\)](#page-12-2)*

*Syntax* Std\_ReturnType Ea\_InvalidateBlock (

uint16 BlockNumber

<span id="page-28-1"></span>**[SWS\_Ea\_00195]** dThe Ea module shall execute the block invalidation request asyn-

<span id="page-28-2"></span>**[SWS\_Ea\_00149]** dIf development error detection for the module EA is enabled: the function Ea\_InvalidateBlock shall check whether the given block number is valid (i.e. it has been configured). If this is not the case, the function Ea\_InvalidateBlock shall reject the request, raise the development error EA\_E\_INVALID\_BLOCK\_NO and return with

<span id="page-28-3"></span>**[SWS\_Ea\_00161]** dIf an invalidation request is rejected by the function Ea\_Invalidate Block, i.e. requirements SWS\_Ea\_00135, SWS\_Ea\_00149 or SWS\_Ea\_00175 apply, the function Ea\_InvalidateBlock shall not change the current module status or job

chronously within the Ea module's main function.c*[\(RS\\_BRF\\_01812\)](#page-11-8)*

<span id="page-28-5"></span>**[SWS\_Ea\_00092] Definition of API function Ea\_GetVersionInfo** d

Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out)* VersionInfoPtr Pointer to standard version information structure.

<span id="page-28-4"></span>**[SWS\_Ea\_00164]** dIf development error detection for the module EA is enabled: the function EA\_GetVersionInfo shall check that the given data pointer is valid (i.e. that it is not NULL). If this is not the case, the function Ea\_GetVersionInfo shall raise the

29 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

*Description* Service to get the version information of this module.

development error EA\_E\_PARAM\_POINTER.c*[\(SRS\\_BSW\\_00323\)](#page-11-7)*

E\_NOT\_OK.c*[\(SRS\\_BSW\\_00323\)](#page-11-7)*

result.c*[\(SRS\\_BSW\\_00323\)](#page-11-7)*

<span id="page-28-0"></span>**8.3.8 Ea\_GetVersionInfo**

*Service ID [hex]* 0x08

*Return value* None

*Available via* Ea.h

c*[\(SRS\\_BSW\\_00407\)](#page-11-9)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* Ea\_GetVersionInfo

*Syntax* void Ea\_GetVersionInfo (

)

E\_NOT\_OK - only if DET is enabled: The requested job has not

been accepted by the EA module.

<span id="page-29-0"></span>**8.3.9 Ea\_EraseImmediateBlock**

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ea.h

data if necessary.

*[14032\)](#page-12-13)*

*[00406\)](#page-11-5)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service Name* Ea\_EraseImmediateBlock

)

*Description* Erases the block BlockNumber.

implementation.c*[\(SRS\\_MemHwAb\\_14032\)](#page-12-13)*

*Syntax* Std\_ReturnType Ea\_EraseImmediateBlock ( uint16 BlockNumber

<span id="page-29-6"></span>**[SWS\_Ea\_00093] Definition of API function Ea\_EraseImmediateBlock** d

*Parameters (in)* BlockNumber Number of logical block, also denoting start address of that block in EEPROM.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

c*[\(SRS\\_MemHwAb\\_14032\)](#page-12-13)* Note: The function Ea\_EraseImmediateBlock shall only be called by e.g. diagnostic or similar system services to pre-erase the area for immediate

<span id="page-29-4"></span>**[SWS\_Ea\_00063]** dThe function Ea\_EraseImmediateBlock shall take the block number and calculate the corresponding memory block address. The block offset shall be fixed to zero for this address calculation.c*[\(SRS\\_MemHwAb\\_14009,](#page-12-2) [SRS\\_MemHwAb\\_-](#page-12-13)*

<span id="page-29-5"></span>**[SWS\_Ea\_00064]** dThe function Ea\_EraseImmediateBlock shall ensure that the EA module can write immediate data. Whether this involves physically erasing a memory area and therefore calling the erase function of the underlying driver depends on the

<span id="page-29-3"></span>**[SWS\_Ea\_00136]** dIf development error detection for the module EA is enabled: the function Ea\_EraseImmediateBlock shall check if the module state is MEMIF\_UNINIT. If this is the case, the function Ea\_EraseImmediateBlock shall reject the erase request, raise the development error EA\_E\_UNINIT and return with E\_NOT\_OK.c*[\(SRS\\_BSW\\_-](#page-11-5)*

<span id="page-29-2"></span>**[SWS\_Ea\_00176]** dThe function Ea\_EraseImmediateBlock shall check if the module state is MEMIF\_BUSY. If this is the case, the function shall reject the erase request, raise the runtime error EA\_E\_BUSY and return with E\_NOT\_OK.c*[\(SRS\\_BSW\\_00323\)](#page-11-7)*

<span id="page-29-1"></span>**[SWS\_Ea\_00152]** dIf development error detection for the module EA is enabled: the function Ea\_EraseImmediateBlock shall check whether the given block number is valid (i.e. it has been configured). If this is not the case, the function Ea\_EraseImmediateBlock shall reject the erase request, raise the development error EA\_E\_INVALID\_

30 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

BLOCK\_NO and return with E\_NOT\_OK.c*[\(SRS\\_BSW\\_00323\)](#page-11-7)*

<span id="page-30-3"></span>**[SWS\_Ea\_00065]** dIf development error detection for the EA module is enabled, the function Ea\_EraseImmediateBlock shall check whether the addressed logical block is configured as containing immediate data (configuration parameter EaImmediateData == TRUE). If not, the function Ea\_EraseImmediateBlock shall reject the erase request, raise the deleopment error EA\_E\_INVALID\_BLOCK\_NO and return with E\_NOT\_OK.c

<span id="page-30-4"></span>**[SWS\_Ea\_00162]** dIf an erase request for an immediate block is rejected by the function Ea\_EraseImmediateBlock, i.e. requirements SWS\_Ea\_00136, SWS\_Ea\_00176, SWS\_Ea\_00152 or SWS\_Ea\_00065 apply, the function Ea\_EraseImmediateBlock

shall not change the current module status or job result.c*[\(SRS\\_BSW\\_00323\)](#page-11-7)*

This chaper lists all functions provided by the Ea module to lower layer modules.

<span id="page-30-2"></span>**[SWS\_Ea\_00094] Definition of callback function Ea\_JobEndNotification** d

*Description* Service to report to this module the successful end of an asynchronous operation.

Notification to report the successful end of an asynchronous operation.

c*[\(RS\\_BRF\\_01064\)](#page-11-10)* The underlying EEPROM driver shall call the function Ea\_JobEnd

31 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

configuration of the involved modules meets those requirements.

Note: Depending on the implementation of the modules making up the NV memory stack, callback routines provided by the EA module may be called on interrupt level. The implementation of the EA module therefore has to make sure that the runtime of those routines is reasonably short, i.e. since callbacks may be propagated upward through several software layers. Whether callback routines are allowable / feasible on interrupt level depends on the project specific needs (reaction time) and limitations (runtime in interrupt context). Therefore system design has to make sure that the

*[\(SRS\\_BSW\\_00323,](#page-11-7) [SRS\\_MemHwAb\\_14032\)](#page-12-13)*

<span id="page-30-0"></span>**8.4 Callback notifications**

<span id="page-30-1"></span>**8.4.1 Ea\_JobEndNotification**

*Service ID [hex]* 0x10

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ea.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Ea\_JobEndNotification

*Syntax* void Ea\_JobEndNotification ( void )

<span id="page-31-4"></span>**[SWS\_Ea\_00153]** dIf the job result is currently MEMIF\_JOB\_PENDING, the function Ea\_JobEndNotification shall set the job result to MEMIF\_JOB\_OK, else it shall leave

<span id="page-31-3"></span>**[SWS\_Ea\_00051]** dThe function Ea\_JobEndNotification shall perform any necessary block management operations and shall call the corresponding callback routine of the

**[SWS\_Ea\_00200]** dThe function Ea\_JobEndNotification shall perform any necessary block management and error handling operations and shall call the corresponding call-

These functions are directly called by the Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non re-

upper layer module (Ea\_NvMJobEndNotification).c*[\(RS\\_BRF\\_01064\)](#page-11-10)*

back routine of the upper layer module (Ea\_NvMJobErrorNotification).c*()*

Note: The function Ea\_JobEndNotification shall be callable on interrupt level.

<span id="page-31-5"></span>**[SWS\_Ea\_00096] Definition of scheduled function Ea\_MainFunction** d

*Description* Service to handle the requested jobs and the internal management operations.

be the same as that configured for the underlying EEPROM driver.

module has been successfully finished.c*[\(SRS\\_BSW\\_00406\)](#page-11-5)*

error notification function if configured.c*[\(SRS\\_MemHwAb\\_14028\)](#page-12-12)*

c*[\(SRS\\_BSW\\_00373\)](#page-11-11)* Note: The cycle time for the function Ea\_MainFunction should

<span id="page-31-6"></span>**[SWS\_Ea\_00178]** dIf the module initialization (started in the function Ea\_Init) is completed in the module's main function, the function Ea\_MainFunction shall set the module status from MEMIF\_BUSY\_INTERNAL to MEMIF\_IDLE once initialization of the

<span id="page-31-2"></span>**[SWS\_Ea\_00056]** dThe function Ea\_MainFunction shall asynchronously handle the read / write / erase / invalidate jobs requested by the upper layer and internal manage-

<span id="page-31-7"></span>**[SWS\_Ea\_00074]** dThe function Ea\_MainFunction shall check, whether the block requested for reading has been invalidated by the upper layer module. If so, the function Ea\_MainFunction shall set the job result to MEMIF\_BLOCK\_INVALID and call the job

32 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

the job result untouched.c*[\(RS\\_BRF\\_01064\)](#page-11-10)*

<span id="page-31-0"></span>**8.5 Scheduled functions**

<span id="page-31-1"></span>**8.5.1 Ea\_MainFunction**

*Service ID [hex]* 0x12

*Available via* SchM\_Ea.h

ment operations.c*[\(RS\\_BRF\\_01048\)](#page-11-6)*

*Service Name* Ea\_MainFunction

*Syntax* void Ea\_MainFunction (

void )

entrant.

been configured then this callout shall be called.

the address area referenced by the addressAreaId. Cancelling affects only jobs in pending state. For any other states, the request will be ignored.

Triggers an erase job of the given area defined by targetAddress and length. The result of this service can be retrieved using the Mem\_GetJobResult API. If the erase operation was successful, the result of the job is MEM\_JOB\_OK. If the erase operation failed, e.g. due to a hardware issue, the result of the

job is MEM\_JOB\_FAILED.

<span id="page-32-5"></span>**[SWS\_Ea\_00104]** dThe function Ea\_MainFunction shall check the consistency of the logical block being read before notifying the caller. If an inconsistency of the block is detected (see SWS\_Ea\_00046 and SWS\_Ea\_00047) or if the requested block can't be found, the function Ea\_MainFunction shall set the job result to MEMIF\_BLOCK\_ INCONSISTENT and call the error notification routine of the upper layer if configured.c

<span id="page-32-3"></span>**[SWS\_Ea\_00188]** dIf an internal management operation has been suspended because of a job request from the upper layer, the function Ea\_MainFunction shall resume this internal management operation once the job requested by the upper layer has been

<span id="page-32-4"></span>**[SWS\_Ea\_00189]** dIf an internal management operation has been aborted because of a job request from the upper layer, the function Ea\_MainFunction shall restart this internal management operation once the job requested by the upper layer has been

This chapter defines all interfaces which are required to fulfill the core functionality of

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

MemAcc\_Cancel MemAcc.h Triggers a cancel operation of the pending job for

5

33 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

MemAcc\_Erase MemAcc.h Triggers an erase job of the given area.

*[\(SRS\\_MemHwAb\\_14032,](#page-12-13) [SRS\\_MemHwAb\\_14015,](#page-12-14) [SRS\\_MemHwAb\\_14016\)](#page-12-15)*

Note: In this case the upper layer shall not use the contents of the data buffer.

In this chapter all interfaces required from other modules are listed.

<span id="page-32-2"></span>**[SWS\_Ea\_00097] Definition of mandatory interfaces in module Ea** d

Eep\_GetStatus Eep.h Returns the EEPROM status.

*API Function Header File Description*

finished.c*[\(SRS\\_MemHwAb\\_14014\)](#page-12-5)*

finished.c*[\(SRS\\_MemHwAb\\_14014\)](#page-12-5)*

<span id="page-32-0"></span>**8.6 Expected interfaces**

<span id="page-32-1"></span>**8.6.1 Mandatory Interfaces**

the module.

address into the referenced destination data buffer. The result of this service can be retrieved using the MemAcc\_GetJobResult API. If the read operation was successful, the result of the job is MEMACC\_ OK. If the read operation failed, the result of the job is either MEMACC\_FAILED in case of a general error or MEMACC\_ECC\_CORRECTED/MEMACC\_ ECC\_UNCORRECTED in case of a correctable/

provided address area with given address and length. The result of this service can be retrieved using the MemAcc\_GetJobResult API. If the write operation was successful, the job result is MEMACC\_OK. If there was an issue writing the

data, the result is MEMACC\_FAILED.

area referenced by addressAreaId.

uncorrectable ECC error.

4

MemAcc\_GetJobResult MemAcc.h Returns the consolidated job result of the address

MemAcc\_Read MemAcc.h Triggers a read job to copy data from the source

MemAcc\_Write MemAcc.h Triggers a write job to store the passed data to the

This chapter defines all interfaces which are required to fulfill an optional functionality

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

Note: Depending on the implementation of the modules making up the NV memory stack, callback routines invoked by the EA module may be called on interrupt level. The implementor of the module providing these routines therefore has to make sure that their runtime is reasonably short, i.e. since callbacks may be propagated upward through several software layers. Whether callback routines are allowable / feasible on interrupt level depends on the project specific needs (reaction time) and limitations (runtime in interrupt context). Therefore system design has to make sure that the

34 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-33-2"></span>**[SWS\_Ea\_00098] Definition of optional interfaces in module Ea** d

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

configuration of the involved modules meets those requirements.

*API Function Header File Description*

c*[\(RS\\_BRF\\_01056\)](#page-11-12)*

of the module.

c*[\(RS\\_BRF\\_01056\)](#page-11-12)*

<span id="page-33-1"></span>**8.6.3 Configurable interfaces**

are not fixed because they are configurable.

<span id="page-33-0"></span>**8.6.2 Optional Interfaces**

<span id="page-34-4"></span>**[SWS\_Ea\_00099] Definition of configurable interface NvM\_JobEndNotification** d

*Description* Function to be used by the underlying memory abstraction to signal end of job without error.

<span id="page-34-0"></span>**[SWS\_Ea\_00054]** dThe Ea module shall call the function defined in the configuration parameter EaNvMJobEndNotification upon successful end of an asynchronous read operation after performing all necessary internal management operations. Successful end of an asynchronous read operation implies the read job is finished and the result

<span id="page-34-1"></span>**[SWS\_Ea\_00141]** dThe Ea module shall call the function defined in the configuration parameter EaNvMJobEndNotification upon successful end of an asynchronous write operation after performing all necessary internal management operations. Successful end of an asynchronous write operation implies the write job is finished, the result is

<span id="page-34-2"></span>**[SWS\_Ea\_00142]** dThe Ea module shall call the function defined in the configuration parameter EaNvMJobEndNotification upon successful end of an asynchronous erase operation after performing all necessary internal management operations. Successful end of an asynchronous erase operation implies the erase job for immediate data is

<span id="page-34-3"></span>**[SWS\_Ea\_00143]** dThe Ea module shall call the function defined in the configuration parameter EaNvMJobEndNotification upon successful end of an asynchronous block invalidation operation after performing all necessary internal management operations. Successful end of an asynchronous block invalidation operation implies the block invalidation job is finished and the result is OK (i.e. the block has been marked as invalid).c

<span id="page-34-5"></span>**[SWS\_Ea\_00100] Definition of configurable interface NvM\_JobErrorNotification**

5

35 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

OK and the block has been marked as valid.c*[\(RS\\_BRF\\_01064\)](#page-11-10)*

finished and the result is OK (see SWS\_Ea\_00064).c*[\(RS\\_BRF\\_01064\)](#page-11-10)*

*Service Name* NvM\_JobEndNotification

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* NvM\_MemIf.h

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_BSW\\_00385\)](#page-11-13)*

is OK.c*[\(RS\\_BRF\\_01064\)](#page-11-10)*

*[\(RS\\_BRF\\_01064\)](#page-11-10)*

*Service Name* NvM\_JobErrorNotification

*Syntax* void NvM\_JobErrorNotification ( void )

d

*Syntax* void NvM\_JobEndNotification ( void )

4

*Description* Function to be used by the underlying memory abstraction to signal end of job with error.

<span id="page-35-0"></span>**[SWS\_Ea\_00055]** dThe Ea module shall call the function defined in the configuration parameter EaNvMJobErrorNotification upon failure of an asynchronous read operation after performing all necessary internal management and error handling operations. Failure of an asynchronous read operation implies the read job is finished and has

<span id="page-35-1"></span>**[SWS\_Ea\_00144]** dThe Ea module shall call the function defined in the configuration parameter EaNvMJobErrorNotification upon failure of an asynchronous write operation after performing all necessary internal management and error handling operations. Failure of an asynchronous write operation implies the write job is finished and has

<span id="page-35-2"></span>**[SWS\_Ea\_00145]** dThe Ea module shall call the function defined in the configuration parameter EaNvMJobErrorNotification upon failure of an asynchronous erase operation after performing all necessary internal management and error handling operations. Failure of an asynchronous erase operation implies the erase job for immediate data is

<span id="page-35-3"></span>**[SWS\_Ea\_00146]** dThe Ea module shall call the function defined in the configuration parameter EaNvMJobErrorNotification upon failure of an asynchronous block invalidation operation after performing all necessary internal management and error handling operations. Failure of an asynchronous block invalidation operation implies the block

36 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

failed (i.e. block invalid or inconsistent).c*[\(RS\\_BRF\\_01064\)](#page-11-10)*

failed and block has been marked as inconsistent.c*[\(RS\\_BRF\\_01064\)](#page-11-10)*

finished and has failed (see SWS\_Ea\_00064).c*[\(RS\\_BRF\\_01064\)](#page-11-10)*

invalidation job is finished and has failed.c*[\(RS\\_BRF\\_01064\)](#page-11-10)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* NvM\_MemIf.h

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

c*[\(SRS\\_BSW\\_00385\)](#page-11-13)*

<span id="page-36-0"></span>**9 Sequence diagrams**

not called via the memory abstraction interface.

«module» EcuM

<span id="page-36-1"></span>**9.1 Ea\_Init**

<span id="page-36-2"></span>**9.2 Ea\_Write**

Note: For a vendor specific library the following sequence diagrams are valid only insofar as they show the relation to the calling modules (Ecu\_StateManager resp. memory abstraction interface). The calling relations from a memory abstraction module to an

The following figure shows the call sequence for the Ea\_Init routine. It is different from that of all other services of this module as it is not called by the NVRAM manager and

> Ea\_Init() Ea\_Init(const Ea\_ConfigType\*)

**Figure 9.1: Sequence diagram of "[Ea\\_Init](#page-20-6)" service**

The following figure shows as an example the call sequence for the [Ea\\_Write](#page-22-8) service. This sequence diagram also applies to the other asynchronous services of this module.

37 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

«module» Ea

underlying driver are not relevant / binding for a vendor specific library.

Mem\_MainFunction()

Mem\_GetJobResult (Mem\_JobResultType, Mem\_InstanceIdType)

Mem\_MainFunction()

Mem\_Write()

Mem\_Write(Std\_ReturnType, Mem\_InstanceIdType, Mem\_AddressType, const Mem\_DataType\*, Mem\_LengthType)

Mem\_GetJobResult()

«module» MemAcc

«module» NvM

loop MemAcc\_MainFunction

<span id="page-37-0"></span>**9.3 Ea\_Cancel**

«module» MemIf

«module» Ea

Ea\_Write()

Ea\_MainFunction()

NvM\_JobEndNotification() NvM\_JobEndNotification()

underlying hardware while itself being synchronous.

Ea\_MainFunction()

Ea\_Write(Std\_ReturnType, uint16, const uint8\*)

MemAcc\_MainFunction()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

**Figure 9.2: Sequence diagram of "[Ea\\_Write](#page-22-8)" service**

The following figure shows as an example the call sequence for a canceled Ea\_Write service. This sequence diagram shows that Ea\_Cancel is asynchronous w.r.t. the

38 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

Ea\_JobEndNotification()

Ea\_JobEndNotification()

MemAcc\_Write(Std\_ReturnType, MemAcc\_AddressAreaIdType, MemAcc\_AddressType, const MemAcc\_DataType\*, MemAcc\_LengthType)

MemAcc\_Write()

BSW Task (OS task or cyclic call)

MemIf\_Write()

MemIf\_Write(Std\_ReturnType, uint16,

uint16, const uint8\*)

AUTOSAR CP R23-11

«module» Mem

-

Mem\_MainFunction()

Mem\_MainFunction()

Mem\_Write()

Mem\_GetJobResult (Mem\_JobResultType, Mem\_InstanceIdType)

Mem\_GetJobResult()

Mem\_Write(Std\_ReturnType, Mem\_InstanceIdType, Mem\_AddressType, const Mem\_DataType\*, Mem\_LengthType)

-

 

-

 

 

 -

-

 -

 

«module» Mem

«module» NvM

> BSW Task (OS task or cyclic call)

MemIf\_Write(Std\_ReturnType, uint16, uint16, const uint8\*)

loop MemAcc\_MainFunction

&&'()"

 

 

% -

-

 -\$ 

 

- 

-! 

 

\$ - -! 

 

MemIf\_Cancel(DeviceIndex)

MemIf\_Cancel()

Ea\_Cancel()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

Ea\_Cancel()

MemAcc\_MainFunction()

 

**Figure 9.3: Sequence diagram of "[Ea\\_Cancel](#page-24-8)" service (Part 1)**

39 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

Ea\_JobEndNotification()

Ea\_JobEndNotification()

MemAcc\_Cancel (MemAcc\_AddressAreaIdType)

MemAcc\_Cancel()

"#

  «module» MemIf

Ea\_MainFunction()

Ea\_MainFunction()

MemIf\_Write() Ea\_Write()

«module» Ea

Ea\_Write(Std\_ReturnType, uint16, const uint8\*)

MemAcc\_MainFunction()

«module» MemAcc

MemAcc\_Write(Std\_ReturnType, MemAcc\_AddressAreaIdType, MemAcc\_AddressType, const MemAcc\_DataType\*, MemAcc\_LengthType)

MemAcc\_Write()

AUTOSAR CP R23-11

«Peripheral» EEPROM

«module» Mem

«module» NvM

alt request pending

BSW Task (OS task or cyclic call)

[no further request until next main function cycle]

[request issued before next main function cycle is due]

uint16, const uint8\*)

MemIf\_Write()

MemIf\_Write(Std\_ReturnType, uint16,

«module» MemIf

Ea\_MainFunction()

Ea\_MainFunction()

«module» Ea

 

Ea\_Write(Std\_ReturnType, uint16, const uint8\*)

Ea\_Write()

MemAcc\_MainFunction()

**Figure 9.4: Sequence diagram of "[Ea\\_Cancel](#page-24-8)" service (Part 2)**

40 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

MemAcc\_MainFunction()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

 

MemAcc\_Write()

MemAcc\_Write (Std\_ReturnType, MemAcc\_AddressAreaIdType, MemAcc\_AddressType, const MemAcc\_DataType\*, MemAcc\_LengthType)

«module» MemAcc

AUTOSAR CP R23-11

-

 

-

-

Mem\_GetJobResult()

Mem\_GetJobResult (Mem\_JobResultType, Mem\_InstanceIdType)

MemAcc\_Write()

Mem\_MainFunction() Mem\_MainFunction()

Mem\_Write(Std\_ReturnType, Mem\_InstanceIdType, Mem\_AddressType, const Mem\_DataType\*, Mem\_LengthType)

 - 

 

 

 -

-

 

 

 

«Peripheral» EEPROM

<span id="page-40-0"></span>**10 Configuration specification**

**SWS Item [ECUC\_Ea\_00133]**

**Supported Config Variants** VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

**Module Name** Ea

**Post-Build Variant Support** false

<span id="page-40-2"></span>**10.1.1 Ea**

**Included Containers**

<span id="page-40-1"></span>**10.1 Containers and configuration parameters**

The following chapters summarize all configuration parameters.

**Description** Configuration of the Ea (EEPROM Abstraction) module. The module shall

[EaBlockConfiguration](#page-45-2) 1..\* Configuration of block specific parameters for the EEPROM

[EaPublishedInformation](#page-48-2) 1 Additional published parameters not covered by Common

[EaGeneral](#page-41-1) 1 General configuration of the EEPROM abstraction module. This

41 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-40-3"></span>abstract from the device specific addressing scheme and segmentation and provide the upper layers with a virtual addressing scheme and segmentation as

container lists block independent configuration parameters.

Note that these parameters do not have any configuration class

well as a 'virtually' unlimited number of erase cycles.

abstraction module.

PublishedInformation container.

setting, since they are published information.

+parameter

+parameter

EaDevErrorDetect: EcucBooleanParamDef defaultValue = false

EcucFunctionNameDef lowerMultiplicity = 0

+parameter

+parameter

+parameter

+reference

+parameter

<span id="page-41-1"></span>**Figure 10.1: Ea Configuration Layout**

**Description** General configuration of the EEPROM abstraction module. This container lists block independent configuration parameters.

42 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

EaBufferAlignmentValue: EcucReferenceDef requiresSymbolicNameValue = true

EaBlockOverhead: EcucIntegerParamDef

min = 0

EaPollingMode: EcucBooleanParamDef

Ea: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

> EaBlockConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

EaPublishedInformation: EcucParamConfContainerDef

+container

+container

**SWS Item [ECUC\_Ea\_00039]**

**Container Name** EaGeneral **Parent Container** [Ea](#page-40-3)

<span id="page-41-0"></span>**10.1.2 EaGeneral**

**Configuration Parameters**

+container

EaGeneral: EcucParamConfContainerDef AUTOSAR CP R23-11

EaMainFunctionPeriod: EcucFloatParamDef

min = 0 max = INF

EaVirtualPageSize: EcucIntegerParamDef max = 65535 min = 0

EaMinimumReadPageSize: EcucIntegerParamDef max = 65535 min = 0

EaVersionInfoApi: EcucBooleanParamDef

EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

EcucIntegerParamDef

MemAccAddressAreaConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+destination

min = 0 max = 65535

defaultValue = false EaNvmJobEndNotification:

+parameter

+parameter

max = 65535 EaPageOverhead:

+parameter

upperMultiplicity = 1 EaNvmJobErrorNotification:

+parameter

**SWS Item [ECUC\_Ea\_00120] Parameter Name** EaDevErrorDetect **Parent Container** [EaGeneral](#page-41-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EaGeneral](#page-41-1)

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [EaGeneral](#page-41-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Ea\_00135] Parameter Name** EaMinimumReadPageSize

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**SWS Item [ECUC\_Ea\_00132] Parameter Name** EaMainFunctionPeriod

**Type** EcucFloatParamDef

**Description** Switches the development error detection and notification on or off.

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

**Post-build time** –

**Description** The period between successive calls to the main function in seconds.

**Link time** –

**Post-build time** –

**Description** Minimum Page size will be a multiple of the minimum page size. Ea shall align read

**Link time** –

**Post-build time** –

43 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

requests to this size. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**SWS Item [ECUC\_Ea\_00121] Parameter Name** EaNvmJobEndNotification

**Type** EcucFunctionNameDef

**Description** Mapped to the job end notification routine provided by the upper layer module (NvM\_

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Mapped to the job error notification routine provided by the upper layer module (NvM\_

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

true: Polling mode enabled, callback functions (provided to EEP module) disabled. false: Polling mode disabled, callback functions (provided to EEP module) enabled.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Pre-processor switch to enable and disable the polling mode for this module.

5

44 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

JobErrorNotification).

JobEndNotification).

**Parent Container** [EaGeneral](#page-41-1)

**Scope / Dependency** scope: local

**Parent Container** [EaGeneral](#page-41-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** –

**SWS Item [ECUC\_Ea\_00123] Parameter Name** EaPollingMode **Parent Container** [EaGeneral](#page-41-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Ea\_00122] Parameter Name** EaNvmJobErrorNotification

**Type** EcucFunctionNameDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

4

**Link time** –

**Post-build time** –

**Description** Pre-processor switch to enable / disable the API to read out the modules version

**Link time** –

<span id="page-44-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Parameter determines the alignment of the start address that Ea buffers need to have.

Value shall be inherited from MemAccBufferAlignmentValue.

**Pre-compile time** X All Variants

information.

**Description** The size in bytes to which logical blocks shall be aligned.

**Tags:** atp.Status=draft

**Type** Symbolic name reference to MemAccAddressAreaConfiguration

**Link time** –

**Post-build time** –

5

45 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

**Pre-compile time** X All Variants

true: Version info API enabled. false: Version info API disabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EaGeneral](#page-41-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [EaGeneral](#page-41-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**SWS Item [ECUC\_Ea\_00136] Parameter Name** EaBufferAlignmentValue

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Ea\_00125] Parameter Name** EaVirtualPageSize

**Type** EcucIntegerParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Ea\_00124] Parameter Name** EaVersionInfoApi **Parent Container** [EaGeneral](#page-41-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

<span id="page-45-2"></span>4

**Description** Configuration of block specific parameters for the EEPROM abstraction module.

DATASET\_SELECTION\_BITS

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

46 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-45-1"></span>0x0000 and 0xFFFF shall not be used for block numbers (see SWS\_Ea\_00006). Range: min = 2ˆNVM\_DATASET\_SELECTION\_BITS max = 0xFFFF -2ˆNVM\_

Note: Depending on the number of bits set aside for dataset selection several other

block numbers shall also be left out to ease implementation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

<span id="page-45-0"></span>**10.1.3 EaBlockConfiguration**

**Parent Container** [Ea](#page-40-3)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Range** 1 .. 65535

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Range** 1 .. 65534

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Ea\_00128] Parameter Name** EaBlockSize

**Parent Container** [EaBlockConfiguration](#page-45-2)

**Type** EcucIntegerParamDef

**Description** Size of a logical block in bytes.

**Configuration Parameters**

**SWS Item [ECUC\_Ea\_00040] Container Name** EaBlockConfiguration

**SWS Item [ECUC\_Ea\_00130] Parameter Name** EaBlockNumber **Parent Container** [EaBlockConfiguration](#page-45-2) **Description** Block identifier (handle).

**No Included Containers**

true: Block contains immediate data. false: Block does not contain immediate data.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

This reference is mutually exclusive to EaMemAccAddressArea.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

47 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

**SWS Item [ECUC\_Ea\_00131] Parameter Name** EaImmediateData **Parent Container** [EaBlockConfiguration](#page-45-2) **Description** Marker for high priority data.

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Ea\_00129] Parameter Name** EaDeviceIndex **Parent Container** [EaBlockConfiguration](#page-45-2)

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Ea\_00119] Parameter Name** EaNumberOfWriteCycles **Parent Container** [EaBlockConfiguration](#page-45-2)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** Number of write cycles required for this block.

**Description** Reference to the device this block is stored in.

**Type** Symbolic name reference to EepGeneral

**Value Configuration Class**

4

This reference is mutually exclusive to EaDeviceIndex.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference is mutually exclusive to EaDeviceIndex.

max = 4294967295 EaImmediateData:

+parameter

+parameter

min = 1 EaBlockNumber: EcucIntegerParamDef max = 65534 min = 1

symbolicNameValue = true

EcucBooleanParamDef

MemAccAddressAreaConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

MemAccAddressAreaId: EcucIntegerParamDef

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

+parameter

dependency: This information is needed by the NVRAM manager respectively the Memory Abstraction Interface to address a certain logical block. It is listed in this specification to give a complete overview over all block related configuration parameters. This reference is mutually exclusive to EaMemAccAddressArea.

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Ea\_00134] Parameter Name** EaMemAccAddressArea **Parent Container** [EaBlockConfiguration](#page-45-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

EaBlockConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Description** Reference to the MemAccAddressAreaConfiguration.

**Tags:** atp.Status=draft

**Type** Symbolic name reference to MemAccAddressAreaConfiguration

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

EaBlockSize: EcucIntegerParamDef max = 65535

EaNumberOfWriteCycles: EcucIntegerParamDef

EaDeviceIndex: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

EepGeneral: EcucParamConfContainerDef

+destination

EaMemAccAddressArea: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference +destination

**Figure 10.2: Ea Block Configuration Layout**

48 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

min = 0

+reference

+parameter

+parameter

<span id="page-48-0"></span>**10.2 Published Information**

<span id="page-48-1"></span>**10.2.1 EaPublishedInformation**

**Parent Container** [Ea](#page-40-3)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**No Included Containers**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Ea\_00127] Parameter Name** EaPageOverhead **Parent Container** [EaPublishedInformation](#page-48-2)

**Type** EcucIntegerParamDef

**Configuration Parameters**

**SWS Item [ECUC\_Ea\_00043] Container Name** EaPublishedInformation

**SWS Item [ECUC\_Ea\_00126] Parameter Name** EaBlockOverhead **Parent Container** [EaPublishedInformation](#page-48-2)

**Type** EcucIntegerParamDef

**Description** Additional published parameters not covered by CommonPublishedInformation

Note that these parameters do not have any configuration class setting, since they are

Note: If the management overhead depends on the block size or block location a formula has to be provided that allows the configurator to calculate the management

Note: If the management overhead depends on the block size or block location a formula has to be provided that allows the configurator to calculate the management

<span id="page-48-2"></span>container.

**Description** Management overhead per logical block in bytes.

overhead correctly.

**Value Configuration Class Published Information** X All Variants

overhead correctly.

**Value Configuration Class Published Information** X All Variants

49 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

**Description** Management overhead per page in bytes.

published information.

<span id="page-49-0"></span>**A Not applicable requirements**

*SPAL\_12092, SRS\_SPAL\_12265, SRS\_MemHwAb\_14018)*

**[SWS\_Ea\_NA\_00999]** dThese requirements are not applicable to this specification.c*(SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_- BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_- BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_- BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_- BSW\_00342, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_BSW\_00300, SRS\_- BSW\_00347, SRS\_BSW\_00305, SRS\_BSW\_00307, SRS\_BSW\_00314, SRS\_- BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_- BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00304, SRS\_BSW\_00378, SRS\_- BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00330, SRS\_- BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_- BSW\_00333, SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_BSW\_00334, SRS\_- SPAL\_12263, SRS\_SPAL\_12267, SRS\_SPAL\_12125, SRS\_SPAL\_12163, SRS\_- SPAL\_12461, SRS\_SPAL\_12462, SRS\_SPAL\_12463, SRS\_SPAL\_12068, SRS\_- SPAL\_12069, SRS\_SPAL\_00157, SRS\_SPAL\_12063, SRS\_SPAL\_12129, SRS\_- SPAL\_12064, SRS\_SPAL\_12067, SRS\_SPAL\_12077, SRS\_SPAL\_12078, SRS\_-*

50 of 50 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction