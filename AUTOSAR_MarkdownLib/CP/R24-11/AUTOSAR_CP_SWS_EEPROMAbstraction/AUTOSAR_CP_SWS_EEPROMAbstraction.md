**Document Title** Specification of EEPROM

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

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

**Document Identification No** 287

Abstraction

**Document Change History**

• Remove the up-trace to SRS\_BSW\_00334 from SWS\_Ea\_NA\_00999.

• Removal of obsolete items from R21-11

• Ea\_SetMode() service is removed.

• Added support for buffer alignment for

• Replaced Eep by MemAcc module as lower layer API interface to Ea.

• Changed Document Status from Final to

• EA\_E\_INIT\_FAILED is removed

• Configuration layouts added

• Ea\_Cancel() service is now

read and write operations.

• Editorial Changes

• Editorial changes

asynchronous.

published

5

1 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

• Editorial changes

• Set MEMIF\_BUSY in Ea\_InvalidateBlock

• Rules for request acceptance/rejection and related error reporting updated

• Range / limits on main function changed

• Debug support marked as obsolete

• Job result clarified if requested block

• Requirements linked to BSW features,

and in Ea\_EraseImmediateBlock

• Introduction of runtime errors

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

• Editorial changes

documentation

5

2 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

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

AUTOSAR Release Management

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

• Reworked according to the new

• Scope attribute in tables in chapter 10

EaMaximumBlockingTime deprecated

• Configuration parameter EaIndex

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

• Small layout adaptations made

• File include structure changed

• Legal disclaimer revised

• Legal disclaimer revised

published parameter

generation

from UML model

• Description of return values clarified

• Check fpr NULL pointer added

SWS\_BSWGeneral

• Published parameter

operations detailed

added

deprecated

corected

4

Administration

Administration

Administration

Administration

Administration

Administration

5

3 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

• File include structure updated

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

• Release Notes added

• API of initialization function adapted

• Range of EA block numbers adapted

4

Administration • Initial release

4 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

Administration

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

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

[7 Functional specification](#page-14-0) 15

[8 API specification](#page-21-0) 22

6 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

[8.1 Imported types](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2 Type definitions](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.3 Function definitions](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.1 Ea\\_Init](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.2 Ea\\_Read](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.3.3 Ea\\_Write](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.3.4 Ea\\_Cancel](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.5 Ea\\_GetStatus](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.3.6 Ea\\_GetJobResult](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.7 Ea\\_InvalidateBlock](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.8 Ea\\_GetVersionInfo](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.3.9 Ea\\_EraseImmediateBlock](#page-34-0) . . . . . . . . . . . . . . . . . . . . . 35 [8.4 Callback notifications](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.4.1 Ea\\_JobEndNotification](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . 37

[7.1 General behavior](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.1.1 Addressing scheme and segmentation](#page-14-2) . . . . . . . . . . . . . 15 [7.1.2 Address calculation](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.1.3 Limitation of erase / write cycles](#page-17-0) . . . . . . . . . . . . . . . . . 18 [7.1.4 Handling of "immediate" data](#page-17-1) . . . . . . . . . . . . . . . . . . . 18 [7.1.5 Managing block consistency information](#page-18-0) . . . . . . . . . . . . . 19 [7.1.6 Buffer Alignment](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2 Error Classification](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.1 Development Errors](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.2 Runtime Errors](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.3 Production Errors](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.4 Extended Production Errors](#page-20-1) . . . . . . . . . . . . . . . . . . . . 21

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[8.5 Scheduled functions](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.5.1 Ea\\_MainFunction](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.6 Expected interfaces](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.6.1 Mandatory Interfaces](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . 40 [8.6.2 Optional Interfaces](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.6.3 Configurable interfaces](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . 41

[9 Sequence diagrams](#page-44-0) 45

[10 Configuration specification](#page-48-0) 49

[A Not applicable requirements](#page-60-0) 61

[B Change history of AUTOSAR traceable items](#page-61-0) 62

7 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

[R24-11](#page-61-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 62 [B.1.1 Added Specification Items in R24-11](#page-61-2) . . . . . . . . . . . . . . . 62 [B.1.2 Changed Specification Items in R24-11](#page-61-3) . . . . . . . . . . . . . 62 [B.1.3 Deleted Specification Items in R24-11](#page-61-4) . . . . . . . . . . . . . . 62

[B.1 Change History of this document according to AUTOSAR Release](#page-61-1)

[10.1 Containers and configuration parameters](#page-48-1) . . . . . . . . . . . . . . . . . . 49 [10.1.1 Ea](#page-48-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [10.1.2 EaGeneral](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [10.1.3 EaBlockConfiguration](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . 55 [10.2 Published Information](#page-58-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [10.2.1 EaPublishedInformation](#page-58-1) . . . . . . . . . . . . . . . . . . . . . . 59

[9.1 Ea\\_Init](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [9.2 Ea\\_Write](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [9.3 Ea\\_Cancel](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46

<span id="page-7-0"></span>**1 Introduction and functional overview**

Abstraction Layer (see Figure [1.1\)](#page-7-1).

This specification describes the functionality, API and configuration of the EEPROM

<span id="page-7-1"></span>**Figure 1.1: Module overview of memory hardware abstraction layer**

The EEPROM Abstraction (EA) abstracts from the device specific addressing scheme and segmentation and provides the upper layers with a virtual addressing scheme and

8 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

segmentation as well as a "virtually" unlimited number of erase cycles.

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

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

9 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

E.g. could be used to provide different configuration settings for the CAN driver (CAN IDs, filter settings, ...) to an ECU which has otherwise identical application software (e.g. door module).

multiple of the virtual page size (see Figure [7.1\)](#page-15-0). Virtual address Consisting of 16 bit block number and 16 bit offset inside the logical block.

device) that is used to access a logical block.

<span id="page-9-0"></span>**3 Related documentation**

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[1\]](#page-9-3), which is

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-9-3"></span>[1] General Specification of Basic Software Modules

<span id="page-9-4"></span>[2] Requirements on Memory Hardware Abstraction Layer AUTOSAR\_CP\_RS\_MemoryHWAbstractionLayer

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-9-2"></span>**3.2 Related specification**

also valid for EEEPROM Abstraction.

quired specification for EEEPROM Abstraction.

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-2"></span>**4.2 Applicability to car domains**

11 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-10-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

<span id="page-11-0"></span>**5 Dependencies to other modules**

the configuration of the NVRAM manager.

This module depends on the capabilities of the underlying EEPROM driver as well as

12 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

[\[SWS\\_Ea\\_00026\]](#page-26-0) [\[SWS\\_Ea\\_00056\]](#page-38-0) [\[SWS\\_Ea\\_00072\]](#page-23-1) [\[SWS\\_Ea\\_00089\]](#page-29-1) [\[SWS\\_Ea\\_00090\]](#page-30-1) [\[SWS\\_Ea\\_00174\]](#page-31-1)

[\[SWS\\_Ea\\_00097\]](#page-39-2) [\[SWS\\_Ea\\_00098\]](#page-40-2)

[\[SWS\\_Ea\\_00051\]](#page-37-2) [\[SWS\\_Ea\\_00054\]](#page-41-0) [\[SWS\\_Ea\\_00055\]](#page-42-0) [\[SWS\\_Ea\\_00094\]](#page-36-2) [\[SWS\\_Ea\\_00141\]](#page-41-1) [\[SWS\\_Ea\\_00142\]](#page-41-2) [\[SWS\\_Ea\\_00143\]](#page-42-1) [\[SWS\\_Ea\\_00144\]](#page-42-2) [\[SWS\\_Ea\\_00145\]](#page-43-0) [\[SWS\\_Ea\\_00146\]](#page-43-1)

[\[SWS\\_Ea\\_00017\]](#page-22-2) [\[SWS\\_Ea\\_00084\]](#page-22-3)

[\[SWS\\_Ea\\_00065\]](#page-35-0) [\[SWS\\_Ea\\_00135\]](#page-32-0) [\[SWS\\_Ea\\_00147\]](#page-24-0) [\[SWS\\_Ea\\_00148\]](#page-27-0) [\[SWS\\_Ea\\_00149\]](#page-33-2) [\[SWS\\_Ea\\_00152\]](#page-35-1) [\[SWS\\_Ea\\_00158\]](#page-25-1) [\[SWS\\_Ea\\_00159\]](#page-27-1) [\[SWS\\_Ea\\_00161\]](#page-33-3) [\[SWS\\_Ea\\_00162\]](#page-36-3) [\[SWS\\_Ea\\_00164\]](#page-34-1) [\[SWS\\_Ea\\_00167\]](#page-24-1) [\[SWS\\_Ea\\_00168\]](#page-24-2) [\[SWS\\_Ea\\_00169\]](#page-25-2) [\[SWS\\_Ea\\_00170\]](#page-25-3) [\[SWS\\_Ea\\_00172\]](#page-27-2) [\[SWS\\_Ea\\_00173\]](#page-29-2) [\[SWS\\_Ea\\_00175\]](#page-32-1)

[\[SWS\\_Ea\\_00130\]](#page-24-3) [\[SWS\\_Ea\\_00131\]](#page-27-3) [\[SWS\\_Ea\\_00132\]](#page-28-1) [\[SWS\\_Ea\\_00134\]](#page-30-2) [\[SWS\\_Ea\\_00136\]](#page-35-3) [\[SWS\\_Ea\\_00171\]](#page-27-4)

[\[SWS\\_Ea\\_00190\]](#page-21-5) [\[SWS\\_Ea\\_00191\]](#page-22-5)

[\[SWS\\_Ea\\_00005\]](#page-15-1) [\[SWS\\_Ea\\_00068\]](#page-15-2) [\[SWS\\_Ea\\_00075\]](#page-14-3) [\[SWS\\_Ea\\_00137\]](#page-14-4)

[\[SWS\\_Ea\\_00153\]](#page-37-3)

[\[SWS\\_Ea\\_00195\]](#page-33-1)

[\[SWS\\_Ea\\_00176\]](#page-35-2)

[\[SWS\\_Ea\\_00096\]](#page-37-4)

[\[SWS\\_Ea\\_00178\]](#page-38-1)

[\[SWS\\_Ea\\_00092\]](#page-33-4)

<span id="page-12-0"></span>**6 Requirements Tracing**

<span id="page-12-6"></span>**[RS\_BRF\_01048]** AUTOSAR module design shall

<span id="page-12-12"></span>**[RS\_BRF\_01056]** AUTOSAR BSW modules shall

<span id="page-12-10"></span>**[RS\_BRF\_01064]** AUTOSAR BSW shall provide

<span id="page-12-8"></span>**[RS\_BRF\_01812]** AUTOSAR non-volatile memory

<span id="page-12-4"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-12-11"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

<span id="page-12-9"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-12-3"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

blocks

<span id="page-12-1"></span>**[SRS\_MemHwAb\_-**

**14001]**

implementation

<span id="page-12-7"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

The following tables reference the requirements specified in [\[1\]](#page-9-3) and [\[2\]](#page-9-4), and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

support modules to cooperate in a multitasking environment

provide standardized interfaces

functionality shall support the prioritization and asynchronous

able to initialize variables and hardware in a separate initialization

Modules shall check passed API

AUTOSAR Basic Software Module shall be named according the defined

function to read out the version information of a dedicated module

configuration structure as single

The FEE and EA modules shall allow the configuration of the alignment of the start and end addresses of logical

5

13 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-12-13"></span><span id="page-12-5"></span><span id="page-12-2"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Ea\\_00099\]](#page-41-3) [\[SWS\\_Ea\\_00100\]](#page-42-3) **[SRS\_BSW\_00392]** Parameters shall have a type [\[SWS\\_Ea\\_00083\]](#page-21-3) [\[SWS\\_Ea\\_00117\]](#page-21-4) **[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_Ea\\_00035\]](#page-31-2) [\[SWS\\_Ea\\_00128\]](#page-22-4)

parameters for validity

upper layer modules

execution of jobs

callback functions in order to access

4

[\[SWS\\_Ea\\_00080\]](#page-17-2)

[\[SWS\\_Ea\\_00024\]](#page-26-1)

[\[SWS\\_Ea\\_00021\]](#page-23-2)

[\[SWS\\_Ea\\_00063\]](#page-35-4)

[\[SWS\\_Ea\\_00025\]](#page-26-4)

[\[SWS\\_Ea\\_00104\]](#page-38-2)

[\[SWS\\_Ea\\_00104\]](#page-38-2)

[\[SWS\\_Ea\\_00006\]](#page-16-3)

[\[SWS\\_Ea\\_00104\]](#page-38-2)

**Table 6.1: Requirements Tracing**

14 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

[\[SWS\\_Ea\\_00066\]](#page-16-1) [\[SWS\\_Ea\\_00075\]](#page-14-3)

[\[SWS\\_Ea\\_00007\]](#page-16-2) [\[SWS\\_Ea\\_00021\]](#page-23-2) [\[SWS\\_Ea\\_00024\]](#page-26-1) [\[SWS\\_Ea\\_00036\]](#page-32-2)

[\[SWS\\_Ea\\_00087\]](#page-25-4) [\[SWS\\_Ea\\_00151\]](#page-26-2) [\[SWS\\_Ea\\_00159\]](#page-27-1) [\[SWS\\_Ea\\_00181\]](#page-26-3)

[\[SWS\\_Ea\\_00046\]](#page-18-1) [\[SWS\\_Ea\\_00047\]](#page-18-2) [\[SWS\\_Ea\\_00188\]](#page-39-3) [\[SWS\\_Ea\\_00189\]](#page-39-4)

[\[SWS\\_Ea\\_00037\]](#page-32-3) [\[SWS\\_Ea\\_00074\]](#page-38-3) [\[SWS\\_Ea\\_00091\]](#page-31-3) [\[SWS\\_Ea\\_00194\]](#page-33-5)

[\[SWS\\_Ea\\_00022\]](#page-24-4) [\[SWS\\_Ea\\_00086\]](#page-23-3) [\[SWS\\_Ea\\_00158\]](#page-25-1) [\[SWS\\_Ea\\_00179\]](#page-24-5)

[\[SWS\\_Ea\\_00077\]](#page-28-2) [\[SWS\\_Ea\\_00078\]](#page-28-3) [\[SWS\\_Ea\\_00088\]](#page-28-4) [\[SWS\\_Ea\\_00160\]](#page-29-3)

[\[SWS\\_Ea\\_00063\]](#page-35-4) [\[SWS\\_Ea\\_00064\]](#page-35-5) [\[SWS\\_Ea\\_00065\]](#page-35-0) [\[SWS\\_Ea\\_00093\]](#page-34-2)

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

Spreading of write access [\[SWS\\_Ea\\_00079\]](#page-17-3)

a certain alignment

blocks

operations

logical block

operation

<span id="page-13-4"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-0"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-9"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-7"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-2"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-8"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-3"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-10"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-5"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-14"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-15"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-1"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-12"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-6"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-11"></span>**[SRS\_MemHwAb\_-**

<span id="page-13-13"></span>**[SRS\_MemHwAb\_-**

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

<span id="page-14-0"></span>**7 Functional specification**

*Upstream requirements:* [SRS\\_MemHwAb\\_14001](#page-12-1)

<span id="page-14-2"></span>**7.1.1 Addressing scheme and segmentation**

dThe EEPROM Abstraction (EA) shall only accept one job at a time, i.e. the module shall not provide a queue for pending jobs (that's the job of the NVRAM Manager).c

Note: Since the NvM is the only caller for this module and in order to keep this module reasonably small, the modules functions shall not check, whether the module is currently busy or not. It is the responsibility of the NvM to serialize the pending jobs and

The EEPROM Abstraction (EA) provides upper layers with a 32bit virtual linear address space and uniform segmentation scheme. This virtual 32bit addresses consists of

• a 16bit block number - allowing a (theoretical) number of 65536 logical blocks

The 16bit block number represents a configurable (virtual) paging mechanism. The values for this address alignment can be derived from that of the underlying EEPROM driver and device. This virtual paging is configurable via the parameter EA\_VIRTUAL\_

dThe configuration of the Ea module shall be such that the virtual page size (defined in EA\_VIRTUAL\_PAGE\_SIZE) is an integer multiple of the physical page size, i.e. it is not allowed to configure a smaller virtual page than the actual physical page size.c

The size of a virtual page is configured to be eight bytes, thus the address alignment is eight bytes. The logical block with block number 1 is placed at physical address x. The logical block with the block number 2 then would be placed at x+8, block number

Note: This specification requirement allows the physical start address of a logical block to be calculated rather than making a lookup table necessary for the address mapping.

15 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

• a 16bit block offset - allowing a (theoretical) block size of 64Kbyte per block

only start a new job after the previous one has been finished or canceled.

*Upstream requirements:* [SRS\\_MemHwAb\\_14001,](#page-12-1) [SRS\\_MemHwAb\\_14005](#page-13-0)

<span id="page-14-1"></span>**7.1 General behavior**

<span id="page-14-4"></span>**[SWS\_Ea\_00137]**

PAGE\_SIZE.

Example:

<span id="page-14-3"></span>**[SWS\_Ea\_00075]**

3 would be placed at x+16.

<span id="page-15-1"></span>**[SWS\_Ea\_00005]**

<span id="page-15-2"></span>**[SWS\_Ea\_00068]**

another.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14001](#page-12-1)

*Upstream requirements:* [SRS\\_MemHwAb\\_14001](#page-12-1)

of size 8, 16, 24, 32, ... bytes but not e.g. 10, 20, 50, ... bytes.

page size [EaVirtualPageSize](#page-53-0).c

dEach configured logical block shall take up an integer multiple of the configured virtual

Example: If the virtual page size is configured to be eight bytes, logical blocks can be

dLogical blocks must not overlap each other and must not be contained within one

Example: The address alignment / virtual paging is configured to be eight bytes by setting the parameter EA\_VIRTUAL\_PAGE\_SIZE accordingly. The logical block number 1 is configured to have a size of 32 bytes (see Figure [7.1\)](#page-15-0). This logical block would use exactly 4 virtual pages. The next logical block thus would get the block number 5, since block numbers 2, 3 and 4 are "blocked" by the first logical block. This second block is configured to have a size of 100 bytes, taking up 13 virtual pages and leaving 4 bytes of the last page unused. The next available logical block number thus would be 17.

<span id="page-15-0"></span>**Figure 7.1: Virtual vs. physical memory layout**

16 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-16-3"></span>**[SWS\_Ea\_00006]**

[EaBlockNumber](#page-54-1).c

<span id="page-16-2"></span>**[SWS\_Ea\_00007]**

ROM driver.c

document.

<span id="page-16-1"></span>**[SWS\_Ea\_00066]**

DATASET\_SELECTION\_BITS.

<span id="page-16-0"></span>**7.1.2 Address calculation**

*Upstream requirements:* [SRS\\_MemHwAb\\_14026](#page-13-1)

*Upstream requirements:* [SRS\\_MemHwAb\\_14009](#page-13-2)

*Upstream requirements:* [SRS\\_MemHwAb\\_14005](#page-13-0)

redundant copy shall be used for address calculation.c

dThe block numbers 0x0000 and 0xFFFF shall not be configurable for a logical block

dDepending on the implementation of the EA module and the exact address format used, the functions of the EA module shall combine the 16bit block number and 16bit block offset to derive the physical EEPROM address needed for the underlying EEP-

Note: The exact address format needed by the underlying EEPROM driver and therefore the mechanism how to derive the physical EEPROM address from the given 16bit block number and 16bit block offset depends on the EEPROM device and the implementation of the EEPROM device driver and can therefore not be specified in this

dOnly those bits of the 16bit block number, that do not denote a specific dataset or

Note: Since this information is needed by the NVRAM manager, the number of bits to encode this can be configured for the NVRAM manager with the parameter NVM\_

Example: Dataset information is configured to be encoded in the four LSB's of the 16bit block number (allowing for a maximum of 16 datasets per NVRAM block and a total of 4094 NVRAM blocks). An implementer decides to store all datasets of a logical block directly adjacent and using the length of the block and a pointer to access each dataset. To calculate the start address of the block (the address of the first dataset) she/he uses only the 12 MSB's, to access a specific dataset she/he adds the size of the block multiplied by the dataset index (the four LSB's) to this start address (Figure [7.2\)](#page-17-4).

17 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-17-4"></span>**Figure 7.2: Block number and dataset index**

dThe configuration of the Ea module shall define the expected number of erase/write cycles for each logical block in the configuration parameter EaNumberOfWriteCycles.c

dIf the underlying EEPROM device or device driver does not provide at least the configured number of erase/write cycles per physical memory cell (given in the parameter EepAllowedWriteCycles), the EA module shall provide mechanisms to spread the erase/ write access such that the physical device is not overstressed. This shall also

Example: The logical block number 1 is configured for an expected 500.000 write cycles, the underlying EEPROM device and device driver are only specified for 100.000 erase cycles. In this case the EA module has to provide (at least) five separate memory areas and alternate the access between those areas internally, so that each physical

Blocks, containing immediate data, have to be written instantaneously, i.e. such blocks shall be writable without the need, to first erase the corresponding memory area (e.g.

18 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

memory location is only erased for a maximum of the specified 100.000 cycles.

apply to all management data used internally by the EA module.c

<span id="page-17-0"></span>**7.1.3 Limitation of erase / write cycles**

*Upstream requirements:* [SRS\\_MemHwAb\\_14012](#page-13-3)

*Upstream requirements:* [SRS\\_MemHwAb\\_14002](#page-13-4)

<span id="page-17-1"></span>**7.1.4 Handling of "immediate" data**

<span id="page-17-3"></span>**[SWS\_Ea\_00079]**

<span id="page-17-2"></span>**[SWS\_Ea\_00080]**

by using pre-erased memory). An ongoing lower priority read / erase / write or compare

Note: A running operation on the hardware (e.g. writing one page or erasing one sector) can usually not be aborted once it has been started. The maximum time of the longest hardware operation thus has to be accepted as delay even for immediate data.

Example: Three blocks with 10 bytes each have been configured for immediate data. The EA module / configuration tool reserves these 30 bytes (plus the implementation specific overhead per block / page if needed) for use by this immediate data only. That

Now, the NVRAM manager has requested the EA module to write a data block of 100 bytes. While this block is being written a situation occurs that one (or several) of the immediate data blocks need to be written. Therefore the NVRAM manager cancels the ongoing write request and subsequently issues the write request for the (first) block containing immediate data. The cancelation of the ongoing write request is performed synchronously by the EA module and the underlying EEPROM driver that is the write request for the immediate data can be started without any further delay. However, before the first bytes of immediate data can be written, the EA module respectively the underlying EEPROM driver have to wait for the end of an ongoing hardware access from the previous write request (e.g. writing of a page, erasing of a sector, transfer via

dThe Ea module shall manage for each block the information, whether this block is "correct" from the point of view of the EA module or not. This consistency information

dWhen a block write operation is started the EA module shall mark the corresponding

Note: This internal management information should not be mixed up with the validity information of a block which can be manipulated by using the Ea\_InvalidateBlock ser-

<span id="page-18-3"></span><sup>1</sup>This does not necessarily mean a write operation on the physical device. If there are other means to detect the consistency of a logical block, changing the management information stored with the block

19 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

. Upon the successful end of the block write operation, the EA

shall only concern the internal handling of the block, not the block's contents.c

job shall be canceled by the NVRAM manager before immediate data is written.

is this memory area shall not be used for storage of other data blocks.

<span id="page-18-0"></span>**7.1.5 Managing block consistency information**

*Upstream requirements:* [SRS\\_MemHwAb\\_14014](#page-13-5)

*Upstream requirements:* [SRS\\_MemHwAb\\_14014](#page-13-5)

module shall mark the block as consistent (again).c

SPI, ...).

<span id="page-18-1"></span>**[SWS\_Ea\_00046]**

<span id="page-18-2"></span>**[SWS\_Ea\_00047]**

shall be avoided.

block as inconsistent [1](#page-18-3)

vice, i.e. the EA module shall be able to distinguish between an inconsistent block and

**[SWS\_Ea\_00197]** dThe Ea shall align internal buffers to the EaBufferAlignmentValue

**[SWS\_Ea\_00198]** dThe Ea shall align read request to the EaMinimumReadPageSize.c

a block that has been deliberately invalidated by the upper layer.

**[SWS\_Ea\_91001] Definiton of development errors in module Ea** d

**[SWS\_Ea\_91002] Definiton of runtime errors in module Ea** d

*Type of error Related error code Error value*

*Type of error Related error code Error value* API service called while module is busy EA\_E\_BUSY 0x06 Ea\_Cancel called while no job was pending EA\_E\_INVALID\_CANCEL 0x08

20 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

API service called with invalid block number EA\_E\_INVALID\_BLOCK\_NO 0x02 API service called with invalid block offset EA\_E\_INVALID\_BLOCK\_OFS 0x03 API service called with invalid pointer argument EA\_E\_PARAM\_POINTER 0x04

EA\_E\_UNINIT 0x01

EA\_E\_INVALID\_BLOCK\_LEN 0x05

<span id="page-19-0"></span>**7.1.6 Buffer Alignment**

<span id="page-19-1"></span>**7.2 Error Classification**

<span id="page-19-2"></span>**7.2.1 Development Errors**

API service called while module is not (yet)

API service called with invalid block length

<span id="page-19-3"></span>**7.2.2 Runtime Errors**

Ref.c

initialized

information

c

c

<span id="page-20-0"></span>**7.2.3 Production Errors**

There are no production errors.

<span id="page-20-1"></span>**7.2.4 Extended Production Errors**

There are no extended production errors.

21 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-21-0"></span>**8 API specification**

*Upstream requirements:* [SRS\\_BSW\\_00392](#page-12-2)

*Upstream requirements:* [SRS\\_BSW\\_00392](#page-12-2)

cific EA module or hardware platform.c

*Upstream requirements:* [SRS\\_BSW\\_00414](#page-12-3)

<span id="page-21-2"></span>**8.2 Type definitions**

*Name* Ea\_ConfigType *Kind* Structure

*Available via* Ea.h

*Module Header File Imported Type*

MemIf MemIf.h MemIf\_JobResultType

<span id="page-21-5"></span>**[SWS\_Ea\_00190] Definition of datatype Ea\_ConfigType**

<span id="page-21-6"></span>implementation specific *Type* –

*Description* Configuration data structure of the Ea module.

*Comment* –

Std Std\_Types.h Std\_ReturnType

<span id="page-21-3"></span>**[SWS\_Ea\_00083] Definition of imported datatypes of module Ea**

MemAcc\_GeneralTypes.h MemAcc\_AddressAreaIdType MemAcc\_GeneralTypes.h MemAcc\_AddressType MemAcc\_GeneralTypes.h MemAcc\_DataType MemAcc\_GeneralTypes.h MemAcc\_JobResultType

MemAcc\_GeneralTypes.h MemAcc\_LengthType

MemIf.h MemIf\_StatusType

Std\_Types.h Std\_VersionInfoType

dThe types mentioned in SWS\_Ea\_00083 shall not be changed or extended for a spe-

22 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-21-1"></span>**8.1 Imported types**

d

c

d

c

*Elements*

<span id="page-21-4"></span>**[SWS\_Ea\_00117]**

MemAcc

<span id="page-22-0"></span>**8.3 Function definitions**

*Service Name* Ea\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ea.h

<span id="page-22-5"></span>**[SWS\_Ea\_00191]**

set NULL\_PTR value.

<span id="page-22-2"></span>**[SWS\_Ea\_00017]**

<span id="page-22-4"></span>**[SWS\_Ea\_00128]**

fully finished.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Ea\_Init (

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-12-4)

)

*Upstream requirements:* [SRS\\_BSW\\_00414](#page-12-3)

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-12-4)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-12-5)

BUSY\_INTERNAL once it starts the module's initialization.c

*Description* Initializes the EEPROM abstraction module.

<span id="page-22-3"></span>**[SWS\_Ea\_00084] Definition of API function Ea\_Init**

<span id="page-22-6"></span>[const Ea\\_ConfigType\\*](#page-21-6) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

dThe configuration pointer ConfigPtr shall always have a NULL\_PTR value.c

Note: the Configuration pointer ConfigPtr is currently not used and shall therefore be

dThe function Ea\_Init shall shall set the module state from MEMIF\_UNINIT to MEMIF\_

dIf initialization is finished within Ea\_Init, the function Ea\_Init shall set the module state from MEMIF\_BUSY\_INTERNAL to MEMIF\_IDLE once initialization has been success-

23 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-22-1"></span>**8.3.1 Ea\_Init**

d

c

Note: The Ea module's environment shall not call the function Ea\_Init during a running

BlockNumber Number of logical block, also denoting start address of that block

E\_NOT\_OK: The requested job has not been accepted by the EA

in EEPROM. BlockOffset Read address offset inside the block

Length Number of bytes to read

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module. *Description* Reads Length bytes of block Blocknumber at offset BlockOffset into the buffer DataBufferPtr.

dThe function Ea\_Read shall take the block number and offset and calculate the cor-

Note: The address offset and length parameter can take any value within the given types range, this allows reading of an arbitrary number of bytes from an arbitrary ad-

dThe EA module shall execute the read operation asynchronously within the EA mod-

24 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

operation of the EA module.

*Service Name* Ea\_Read

*Service ID [hex]* 0x02

*Parameters (inout)* None

*Available via* Ea.h

responding memory read address.c

*Upstream requirements:* [RS\\_BRF\\_01048](#page-12-6)

dress inside a logical block.

<span id="page-23-2"></span>**[SWS\_Ea\_00021]**

<span id="page-23-1"></span>**[SWS\_Ea\_00072]**

ule's main function.c

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

<span id="page-23-3"></span>**[SWS\_Ea\_00086] Definition of API function Ea\_Read**

uint16 BlockNumber, uint16 BlockOffset, uint8\* DataBufferPtr,

uint16 Length

*Parameters (out)* DataBufferPtr Pointer to data buffer

*Upstream requirements:* [SRS\\_MemHwAb\\_14007,](#page-13-7) [SRS\\_MemHwAb\\_14009](#page-13-2)

*Upstream requirements:* [SRS\\_MemHwAb\\_14029](#page-13-6)

*Syntax* Std\_ReturnType Ea\_Read (

)

<span id="page-23-0"></span>**8.3.2 Ea\_Read**

d

c

<span id="page-24-4"></span>**[SWS\_Ea\_00022]**

with E\_OK.c

<span id="page-24-5"></span>**[SWS\_Ea\_00179]**

<span id="page-24-3"></span>**[SWS\_Ea\_00130]**

<span id="page-24-1"></span>**[SWS\_Ea\_00167]**

<span id="page-24-0"></span>**[SWS\_Ea\_00147]**

<span id="page-24-2"></span>**[SWS\_Ea\_00168]**

NOT\_OK.c

return with E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14029](#page-13-6)

*Upstream requirements:* [SRS\\_MemHwAb\\_14029](#page-13-6)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-12-5)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-7)

E\_BUSY and return with E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-7)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-7)

Read shall reject the job request and return with E\_NOT\_OK.c

dIf the current module status is MEMIF\_IDLE or if the current module status is MEMIF\_ BUSY INTERNAL, the function Ea\_Read shall accept the read request, copy the given / computed parameters to module internal variables, initiate a read job, set the EA module status to MEMIF\_BUSY, set the job result to MEMIF\_JOB\_PENDING and return

dIf the current module status is MEMIF\_UNINIT or MEMIF\_BUSY, the function Ea\_

dIf development error detection for the module EA is enabled: the function Ea\_Read shall check if the module state is MEMIF\_UNINIT. If this is the case, the function Ea\_ Read shall reject the read request, raise the development error EA\_E\_UNINIT and

dThe function Ea\_Read shall check if the module state is MEMIF\_BUSY. If this is the case, the function Ea\_Read shall reject the read request, raise the runtime error EA\_

dIf development error detection is enabled for the module: the function Ea\_Read shall check whether the given block number is valid (i.e. inside the configured range). If this is not the case, the function Ea\_Read shall reject the read request, raise the develop-

dIf development error detection is enabled for the module: the function Ea\_Read shall check that the given block offset is valid (i.e. that it is less than the block length configured for this block). If this is not the case, the function Ea\_Read shall reject the read request, raise the development error EA\_E\_INVALID\_BLOCK\_OFS and return with E\_

25 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

ment error EA\_E\_INVALID\_BLOCK\_NO and return E\_NOT\_OK.c

<span id="page-25-2"></span>**[SWS\_Ea\_00169]**

with E\_NOT\_OK.c

<span id="page-25-3"></span>**[SWS\_Ea\_00170]**

<span id="page-25-1"></span>**[SWS\_Ea\_00158]**

<span id="page-25-0"></span>**8.3.3 Ea\_Write**

*Service Name* Ea\_Write

*Service ID [hex]* 0x03

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

d

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-7)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-7)

the current module status or job result.c

E\_PARAM\_POINTER and return with E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14029,](#page-13-6) [SRS\\_BSW\\_00323](#page-12-7)

<span id="page-25-4"></span>**[SWS\_Ea\_00087] Definition of API function Ea\_Write**

<span id="page-25-5"></span>uint16 BlockNumber, const uint8\* DataBufferPtr

*Upstream requirements:* [SRS\\_MemHwAb\\_14010](#page-13-8)

*Syntax* Std\_ReturnType Ea\_Write (

)

dIf development error detection is enabled for the module: the function Ea\_Read shall check that the given length information is valid, i.e. that the requested length information plus the block offset do not exceed the block end address (block start address plus configured block length). If this is not the case, the function Ea\_Read shall reject the read request, raise the development error EA\_E\_INVALID\_BLOCK\_LEN and return

dIf development error detection is enabled for the module: the function Ea\_Read shall check that the given data pointer is valid (i.e. that it is not NULL). If this is not the case, the function Ea\_Read shall reject the read request, raise the development error EA\_

dIf a read request is rejected by the function Ea\_Read, i.e. requirements SWS\_ Ea\_00130, SWS\_Ea\_00147, SWS\_Ea\_00167, SWS\_Ea\_00168, SWS\_Ea\_00169, SWS\_Ea\_00170 or SWS\_Ea\_00179 apply, the function Ea\_Read shall not change

BlockNumber Number of logical block, also denoting start address of that block

in EEPROM.

5

26 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

DataBufferPtr Pointer to data buffer

E\_NOT\_OK: The requested job has not been accepted by the EA

4

module.

dThe function Ea\_Write shall take the block number and calculate the corresponding memory write address. The block offset shall be fixed to zero for this address calcula-

dThe function Ea\_Write shall set the length parameter for the write job to the length

dIf the current module status is MEMIF\_IDLE or if the current module status is MEMIF\_ BUSY INTERNAL, the function Ea\_Write shall accept the write request, copy the given / computed parameters to module internal variables, initiate a write job, set the EA module status to MEMIF\_BUSY, set the job result to MEMIF\_JOB\_PENDING and re-

dIf the current module status is MEMIF\_UNINIT or MEMIF\_BUSY, the function Ea\_

dThe EA module shall execute the write job of the function Ea\_Write asynchronously

27 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

*Description* Writes the contents of the DataBufferPtr to the block BlockNumber.

*Upstream requirements:* [SRS\\_MemHwAb\\_14006,](#page-13-9) [SRS\\_MemHwAb\\_14009](#page-13-2)

*Parameters (out)* None

*Available via* Ea.h

<span id="page-26-1"></span>**[SWS\_Ea\_00024]**

<span id="page-26-2"></span>**[SWS\_Ea\_00151]**

<span id="page-26-4"></span>**[SWS\_Ea\_00025]**

turn with E\_OK.c

<span id="page-26-3"></span>**[SWS\_Ea\_00181]**

<span id="page-26-0"></span>**[SWS\_Ea\_00026]**

*Upstream requirements:* [SRS\\_MemHwAb\\_14010](#page-13-8)

*Upstream requirements:* [SRS\\_MemHwAb\\_14013](#page-13-10)

*Upstream requirements:* [SRS\\_MemHwAb\\_14010](#page-13-8)

*Upstream requirements:* [RS\\_BRF\\_01048](#page-12-6)

within the EA module's main function.c

Write shall reject the job request and return with E\_NOT\_OK.c

configured for this logical block.c

c

tion.c

<span id="page-27-3"></span>**[SWS\_Ea\_00131]**

<span id="page-27-4"></span>**[SWS\_Ea\_00171]**

<span id="page-27-0"></span>**[SWS\_Ea\_00148]**

<span id="page-27-2"></span>**[SWS\_Ea\_00172]**

<span id="page-27-1"></span>**[SWS\_Ea\_00159]**

return with E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-12-5)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-12-5)

E\_BUSY and return with E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-7)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-7)

E\_PARAM\_POINTER and return with E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14010,](#page-13-8) [SRS\\_BSW\\_00323](#page-12-7)

dIf development error detection for the module EA is enabled: the function Ea\_Write shall check if the module state is MEMIF\_UNINIT. If this is the case, the function Ea\_ Write shall reject the write request, raise the development error EA\_E\_UNINIT and

dThe function Ea\_Write shall check if the module state is MEMIF\_BUSY. If this is the case, the function Ea\_Write shall reject the write request, raise the runtime error EA\_

dIf development error detection for the module EA is enabled: the function Ea\_Write shall check whether the given block number is valid (i.e. inside the configured range). If this is not the case, the function Ea\_Write shall reject the write request, raise the

dIf development error detection is enabled for the module: the function Ea\_Write shall check that the given data pointer is valid (i.e. that it is not NULL). If this is not the case, the function Ea\_Write shall reject the write request, raise the development error EA\_

dIf a write request is rejected by the function Ea\_Write, i.e. requirements SWS\_ Ea\_00131, SWS\_Ea\_00171, SWS\_Ea\_00148, SWS\_Ea\_00172 or SWS\_Ea\_00181 apply, the function Ea\_Write shall not change the current module status or job result.c

28 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

development error EA\_E\_INVALID\_BLOCK\_NO and return with E\_NOT\_OK.c

<span id="page-28-0"></span>**8.3.4 Ea\_Cancel**

*Service Name* Ea\_Cancel

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x04

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ea.h

<span id="page-28-1"></span>**[SWS\_Ea\_00132]**

<span id="page-28-2"></span>**[SWS\_Ea\_00077]**

<span id="page-28-3"></span>**[SWS\_Ea\_00078]**

*Syntax* void Ea\_Cancel (

d

c

<span id="page-28-4"></span>**[SWS\_Ea\_00088] Definition of API function Ea\_Cancel**

*Upstream requirements:* [SRS\\_MemHwAb\\_14031](#page-13-11)

<span id="page-28-5"></span>void )

*Description* Cancels the ongoing asynchronous operation.

dIf development error detection for the module EA is enabled: the function Ea\_Cancel shall check if the module state is MEMIF\_UNINIT. If this is the case, the function Ea\_ Cancel shall raise the development error EA\_E\_UNINIT and return to the caller without

dIf the current module status is MEMIF\_BUSY (i.e. the request to cancel a pending job is accepted by the function Ea\_Cancel), the function Ea\_Cancel shall call the cancel

dIf the current module status is MEMIF\_BUSY (i.e. the request to cancel a pending job is accepted by the function Ea\_Cancel), the function Ea\_Cancel shall reset the EA module's internal variables to make the module ready for a new job request. I.e. the function Ea\_Cancel shall set the job result to MEMIF\_JOB\_CANCELED and the

29 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-12-5)

*Upstream requirements:* [SRS\\_MemHwAb\\_14031](#page-13-11)

function of the underlying EEPROM driver.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14031](#page-13-11)

changing any internal variables.c

module status to MEMIF\_IDLE.c

<span id="page-29-3"></span>**[SWS\_Ea\_00160]**

<span id="page-29-2"></span>**[SWS\_Ea\_00173]**

<span id="page-29-0"></span>**8.3.5 Ea\_GetStatus**

d

c

*Upstream requirements:* [SRS\\_MemHwAb\\_14031](#page-13-11)

the current module status or job result.c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-7)

*Upstream requirements:* [RS\\_BRF\\_01048](#page-12-6)

*Syntax* MemIf\_StatusType Ea\_GetStatus ( void )

*Service Name* Ea\_GetStatus

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Description* Service to return the Status.

*Service ID [hex]* 0x05

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* Ea.h

ment operation.c

ule has not (yet) been initialized.c

dIf the current module status is not MEMIF\_BUSY (i.e. the request to cancel a pending job is rejected by the function Ea\_Cancel), the function Ea\_Cancel shall not change

dIf the current module status is not MEMIF\_BUSY (i.e. there is no job to cancel and therefore the request to cancel a pending job is rejected by the function Ea\_Cancel),

the function Ea\_Cancel shall raise the runtime error EA\_E\_INVALID\_CANCEL.c

*Return value* MemIf\_StatusType MEMIF\_UNINIT: The EA module has not been initialized (yet).

**[SWS\_Ea\_00034]** dThe function Ea\_GetStatus shall return MEMIF\_UNINIT if the mod-

**[SWS\_Ea\_00156]** dThe function Ea\_GetStatus shall return MEMIF\_IDLE if the module is neither processing a request from the upper layer nor is it doing an internal manage-

30 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

MEMIF\_IDLE: The EA module is currently idle. MEMIF\_BUSY: The EA module is currently busy.

internal management operations.

MEMIF\_BUSY\_INTERNAL: The EA module is currently busy with

<span id="page-29-1"></span>**[SWS\_Ea\_00089] Definition of API function Ea\_GetStatus**

**[SWS\_Ea\_00157]** dThe function Ea\_GetStatus shall return MEMIF\_BUSY if it is cur-

**[SWS\_Ea\_00073]** dThe function Ea\_GetStatus shall return MEMIF\_BUSY\_INTER-

Note: Internal management operation may e.g. be a re-organization of the used EEP-ROM memory (garbage collection). This may imply that the underlying device driver is

*Return value* MemIf\_JobResultType MEMIF\_JOB\_OK: The last job has been finished successfully.

currently being executed.

means it failed).

(it failed).

dIf development error detection for the module EA is enabled: the function Ea\_Get JobResult shall check if the module state is MEMIF\_UNINIT. If this is the case, the

31 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

MEMIF\_JOB\_PENDING: The last job is waiting for execution or

MEMIF\_JOB\_CANCELED: The last job has been canceled (which

MEMIF\_JOB\_FAILED: The last job was not finished successfully

MEMIF\_BLOCK\_INCONSISTENT: The requested block is

MEMIF\_BLOCK\_INVALID: The requested block has been invalidated, the requested operation can not be performed.

inconsistent, it may contain corrupted data.

rently processing a request from the upper layer.c

- at least temporarily - busy.

<span id="page-30-0"></span>**8.3.6 Ea\_GetJobResult**

*Service ID [hex]* 0x06

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* Ea.h

<span id="page-30-2"></span>**[SWS\_Ea\_00134]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Description* Service to return the JobResult.

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-12-5)

d

c

*Upstream requirements:* [RS\\_BRF\\_01048](#page-12-6)

*Service Name* Ea\_GetJobResult

NAL, if an internal management operation is currently ongoing.c

<span id="page-30-1"></span>**[SWS\_Ea\_00090] Definition of API function Ea\_GetJobResult**

*Syntax* MemIf\_JobResultType Ea\_GetJobResult ( void )

function Ea\_GetJobResult shall raise the development error EA\_E\_UNINIT and return

dThe function Ea\_GetJobResult shall return the status of the last job requested by the

dOnly those jobs which have been requested directly by the upper layer shall have influence on the job result returned by the function Ea\_GetJobResult. I.e. jobs which are issued by the EA module itself in the course of internal management operations

Note: To facilitate this, the EA module may have to implement a second set of local

Note: Internal management operations (e.g. "garbage collection") will only be invoked in the context of jobs requested from the NvM. Whether they have to be done before or after the requested job is the decision of the modules implementor and shall not be

*Parameters (in)* BlockNumber Number of logical block, also denoting start address of that block in EEPROM.

5

32 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-31-3"></span>**[SWS\_Ea\_00091] Definition of API function Ea\_InvalidateBlock**

with MEMIF\_JOB\_FAILED.c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-12-5)

*Upstream requirements:* [RS\\_BRF\\_01048](#page-12-6)

variables to store the data for internal jobs.

*Upstream requirements:* [SRS\\_MemHwAb\\_14028](#page-13-12)

)

*Syntax* Std\_ReturnType Ea\_InvalidateBlock (

uint16 BlockNumber

*Service Name* Ea\_InvalidateBlock

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

shall not alter the job result.c

detailed in this specification.

<span id="page-31-0"></span>**8.3.7 Ea\_InvalidateBlock**

d

<span id="page-31-2"></span>**[SWS\_Ea\_00035]**

NVRAM manager.c

<span id="page-31-1"></span>**[SWS\_Ea\_00174]**

E\_NOT\_OK - only if DET is enabled: The requested job has not

been accepted by the EA module.

4 *Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

dThe function Ea\_InvalidateBlock shall take the block number and calculate the corre-

dDepending on implementation, the function Ea\_InvalidateBlock shall invalidate the block <BlockNumber> by either calling the erase function of the underlying device

Note: How exactly the requested block is invalidated depends on the module's implementation and will not be further detailed in this specification. The internal management information has to be stored in NV memory since it has to be resistant against resets. What this information is and how it is stored is not further detailed by this

dIf development error detection for the module Ea is enabled: the function Ea\_InvalidateBlock shall check if the module state is MEMIF\_UNINIT. If this is the case, the function Ea\_InvalidateBlock shall reject the invalidation request, raise the development

dThe function Ea\_InvalidateBlock shall check if the module state is MEMIF\_BUSY. If this is the case, the function Ea\_InvalidateBlock shall reject the invalidation request,

33 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

raise the runtime error EA\_E\_BUSY and return with E\_NOT\_OK.c

driver or changing some module internal management information accordingly.c

*Description* Invalidates the block BlockNumber.

*Upstream requirements:* [SRS\\_MemHwAb\\_14009](#page-13-2)

*Upstream requirements:* [SRS\\_MemHwAb\\_14028](#page-13-12)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-7)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-7)

error EA\_E\_UNINIT and return with E\_NOT\_OK.c

sponding memory block address.c

*Available via* Ea.h

<span id="page-32-2"></span>**[SWS\_Ea\_00036]**

<span id="page-32-3"></span>**[SWS\_Ea\_00037]**

specification.

<span id="page-32-0"></span>**[SWS\_Ea\_00135]**

<span id="page-32-1"></span>**[SWS\_Ea\_00175]**

c

<span id="page-33-5"></span>**[SWS\_Ea\_00194]**

<span id="page-33-1"></span>**[SWS\_Ea\_00195]**

<span id="page-33-2"></span>**[SWS\_Ea\_00149]**

<span id="page-33-3"></span>**[SWS\_Ea\_00161]**

<span id="page-33-0"></span>**8.3.8 Ea\_GetVersionInfo**

NOT\_OK.c

d

*Upstream requirements:* [SRS\\_MemHwAb\\_14028](#page-13-12)

PENDING and return E\_OK to the caller.c

*Upstream requirements:* [RS\\_BRF\\_01812](#page-12-8)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-7)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-7)

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-12-9)

*Syntax* void Ea\_GetVersionInfo (

)

*Service Name* Ea\_GetVersionInfo

*Service ID [hex]* 0x08

*Sync/Async* Synchronous *Reentrancy* Reentrant

Ea module's main function.c

dThe function Ea\_InvalidateBlock shall check if the module state is MEMIF\_IDLE or MEMIF\_BUSY\_INTERNAL. If this is the case the module shall accept the invalidation request, set the Ea module status to MEMIF\_BUSY, set the job result to MEMIF\_JOB\_

dThe Ea module shall execute the block invalidation request asynchronously within the

dIf development error detection for the module EA is enabled: the function Ea\_InvalidateBlock shall check whether the given block number is valid (i.e. it has been configured). If this is not the case, the function Ea\_InvalidateBlock shall reject the request, raise the development error EA\_E\_INVALID\_BLOCK\_NO and return with E\_

dIf an invalidation request is rejected by the function Ea\_InvalidateBlock, i.e. requirements SWS\_Ea\_00135, SWS\_Ea\_00149 or SWS\_Ea\_00175 apply, the function Ea\_

InvalidateBlock shall not change the current module status or job result.c

<span id="page-33-4"></span>**[SWS\_Ea\_00092] Definition of API function Ea\_GetVersionInfo**

Std\_VersionInfoType\* VersionInfoPtr

5

34 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

4

dIf development error detection for the module EA is enabled: the function EA\_Get VersionInfo shall check that the given data pointer is valid (i.e. that it is not NULL). If this is not the case, the function Ea\_GetVersionInfo shall raise the development error

*Parameters (out)* VersionInfoPtr Pointer to standard version information structure.

<span id="page-34-2"></span>**[SWS\_Ea\_00093] Definition of API function Ea\_EraseImmediateBlock**

*Parameters (in)* BlockNumber Number of logical block, also denoting start address of that block in EEPROM.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

Note: The function Ea\_EraseImmediateBlock shall only be called by e.g. diagnostic or

35 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

similar system services to pre-erase the area for immediate data if necessary.

E\_NOT\_OK - only if DET is enabled: The requested job has not

been accepted by the EA module.

*Description* Service to get the version information of this module.

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

*Available via* Ea.h

EA\_E\_PARAM\_POINTER.c

<span id="page-34-0"></span>**8.3.9 Ea\_EraseImmediateBlock**

*Upstream requirements:* [SRS\\_MemHwAb\\_14032](#page-13-13)

*Syntax* Std\_ReturnType Ea\_EraseImmediateBlock ( uint16 BlockNumber

*Service Name* Ea\_EraseImmediateBlock

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* Ea.h

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

)

*Description* Erases the block BlockNumber.

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-7)

<span id="page-34-1"></span>**[SWS\_Ea\_00164]**

c

d

c

<span id="page-35-4"></span>**[SWS\_Ea\_00063]**

address calculation.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14032](#page-13-13)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-12-5)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-7)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-7)

error EA\_E\_BUSY and return with E\_NOT\_OK.c

opment error EA\_E\_UNINIT and return with E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_BSW\\_00323,](#page-12-7) [SRS\\_MemHwAb\\_14032](#page-13-13)

ment error EA\_E\_INVALID\_BLOCK\_NO and return with E\_NOT\_OK.c

<span id="page-35-5"></span>**[SWS\_Ea\_00064]**

<span id="page-35-3"></span>**[SWS\_Ea\_00136]**

<span id="page-35-2"></span>**[SWS\_Ea\_00176]**

<span id="page-35-1"></span>**[SWS\_Ea\_00152]**

return with E\_NOT\_OK.c

<span id="page-35-0"></span>**[SWS\_Ea\_00065]**

*Upstream requirements:* [SRS\\_MemHwAb\\_14009,](#page-13-2) [SRS\\_MemHwAb\\_14032](#page-13-13)

dThe function Ea\_EraseImmediateBlock shall take the block number and calculate the corresponding memory block address. The block offset shall be fixed to zero for this

dThe function Ea\_EraseImmediateBlock shall ensure that the EA module can write immediate data. Whether this involves physically erasing a memory area and therefore calling the erase function of the underlying driver depends on the implementation.c

dIf development error detection for the module EA is enabled: the function Ea\_Erase ImmediateBlock shall check if the module state is MEMIF\_UNINIT. If this is the case, the function Ea\_EraseImmediateBlock shall reject the erase request, raise the devel-

dThe function Ea\_EraseImmediateBlock shall check if the module state is MEMIF\_ BUSY. If this is the case, the function shall reject the erase request, raise the runtime

dIf development error detection for the module EA is enabled: the function Ea\_Erase ImmediateBlock shall check whether the given block number is valid (i.e. it has been configured). If this is not the case, the function Ea\_EraseImmediateBlock shall reject the erase request, raise the development error EA\_E\_INVALID\_BLOCK\_NO and

dIf development error detection for the EA module is enabled, the function Ea\_Erase ImmediateBlock shall check whether the addressed logical block is configured as containing immediate data (configuration parameter EaImmediateData == TRUE). If not, the function Ea\_EraseImmediateBlock shall reject the erase request, raise the deleop-

36 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-36-3"></span>**[SWS\_Ea\_00162]**

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-12-7)

current module status or job result.c

<span id="page-36-0"></span>**8.4 Callback notifications**

<span id="page-36-1"></span>**8.4.1 Ea\_JobEndNotification**

d

c

*Upstream requirements:* [RS\\_BRF\\_01064](#page-12-10)

*Service Name* Ea\_JobEndNotification

*Service ID [hex]* 0x10

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ea.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Ea\_JobEndNotification ( void )

dIf an erase request for an immediate block is rejected by the function Ea\_EraseImmediateBlock, i.e. requirements SWS\_Ea\_00136, SWS\_Ea\_00176, SWS\_Ea\_00152 or SWS\_Ea\_00065 apply, the function Ea\_EraseImmediateBlock shall not change the

This chaper lists all functions provided by the Ea module to lower layer modules.

configuration of the involved modules meets those requirements.

<span id="page-36-2"></span>**[SWS\_Ea\_00094] Definition of callback function Ea\_JobEndNotification**

*Description* Service to report to this module the successful end of an asynchronous operation.

37 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

Note: Depending on the implementation of the modules making up the NV memory stack, callback routines provided by the EA module may be called on interrupt level. The implementation of the EA module therefore has to make sure that the runtime of those routines is reasonably short, i.e. since callbacks may be propagated upward through several software layers. Whether callback routines are allowable / feasible on interrupt level depends on the project specific needs (reaction time) and limitations (runtime in interrupt context). Therefore system design has to make sure that the

The underlying EEPROM driver shall call the function Ea\_JobEndNotification to report

dIf the job result is currently MEMIF\_JOB\_PENDING, the function Ea\_JobEndNotification shall set the job result to MEMIF\_JOB\_OK, else it shall leave the job result

dThe function Ea\_JobEndNotification shall perform any necessary block management operations and shall call the corresponding callback routine of the upper layer module

**[SWS\_Ea\_00200]** dThe function Ea\_JobEndNotification shall perform any necessary block management and error handling operations and shall call the corresponding call-

These functions are directly called by the Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non re-

back routine of the upper layer module (Ea\_NvMJobErrorNotification).c

Note: The function Ea\_JobEndNotification shall be callable on interrupt level.

<span id="page-37-4"></span>**[SWS\_Ea\_00096] Definition of scheduled function Ea\_MainFunction**

*Description* Service to handle the requested jobs and the internal management operations.

5

38 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

the successful end of an asynchronous operation.

*Upstream requirements:* [RS\\_BRF\\_01064](#page-12-10)

*Upstream requirements:* [RS\\_BRF\\_01064](#page-12-10)

(Ea\_NvMJobEndNotification).c

<span id="page-37-0"></span>**8.5 Scheduled functions**

<span id="page-37-1"></span>**8.5.1 Ea\_MainFunction**

*Service ID [hex]* 0x12

*Upstream requirements:* [SRS\\_BSW\\_00373](#page-12-11)

*Syntax* void Ea\_MainFunction (

void )

*Service Name* Ea\_MainFunction

<span id="page-37-3"></span>**[SWS\_Ea\_00153]**

<span id="page-37-2"></span>**[SWS\_Ea\_00051]**

untouched.c

entrant.

d

4

Note: The cycle time for the function Ea\_MainFunction should be the same as that

dIf the module initialization (started in the function Ea\_Init) is completed in the module's main function, the function Ea\_MainFunction shall set the module status from MEMIF\_BUSY\_INTERNAL to MEMIF\_IDLE once initialization of the module has been

dThe function Ea\_MainFunction shall asynchronously handle the read / write / erase / invalidate jobs requested by the upper layer and internal management operations.c

dThe function Ea\_MainFunction shall check, whether the block requested for reading has been invalidated by the upper layer module. If so, the function Ea\_MainFunction shall set the job result to MEMIF\_BLOCK\_INVALID and call the job error notification

*Upstream requirements:* [SRS\\_MemHwAb\\_14032,](#page-13-13) [SRS\\_MemHwAb\\_14015,](#page-13-14) [SRS\\_MemHwAb\\_-](#page-13-15)

dThe function Ea\_MainFunction shall check the consistency of the logical block being read before notifying the caller. If an inconsistency of the block is detected (see SWS\_ Ea\_00046 and SWS\_Ea\_00047) or if the requested block can't be found, the function Ea\_MainFunction shall set the job result to MEMIF\_BLOCK\_INCONSISTENT and call

39 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

Note: In this case the upper layer shall not use the contents of the data buffer.

*Available via* SchM\_Ea.h

<span id="page-38-1"></span>**[SWS\_Ea\_00178]**

successfully finished.c

<span id="page-38-0"></span>**[SWS\_Ea\_00056]**

<span id="page-38-3"></span>**[SWS\_Ea\_00074]**

function if configured.c

<span id="page-38-2"></span>**[SWS\_Ea\_00104]**

configured for the underlying EEPROM driver.

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-12-5)

*Upstream requirements:* [RS\\_BRF\\_01048](#page-12-6)

*Upstream requirements:* [SRS\\_MemHwAb\\_14028](#page-13-12)

[14016](#page-13-15)

the error notification routine of the upper layer if configured.c

c

been configured then this callout shall be called.

the address area referenced by the addressAreaId. Cancelling affects only jobs in pending state. For any other states, the request will be ignored.

Triggers an erase job of the given area defined by targetAddress and length. The result of this service can be retrieved using the Mem\_GetJobResult API. If the erase operation was successful, the result of the job is MEM\_JOB\_OK. If the erase operation failed, e.g. due to a hardware issue, the result of the

job is MEM\_JOB\_FAILED.

area referenced by addressAreaId.

<span id="page-39-3"></span>**[SWS\_Ea\_00188]**

<span id="page-39-4"></span>**[SWS\_Ea\_00189]**

*Upstream requirements:* [SRS\\_MemHwAb\\_14014](#page-13-5)

*Upstream requirements:* [SRS\\_MemHwAb\\_14014](#page-13-5)

<span id="page-39-0"></span>**8.6 Expected interfaces**

<span id="page-39-1"></span>**8.6.1 Mandatory Interfaces**

*Upstream requirements:* [RS\\_BRF\\_01056](#page-12-12)

the module.

d

dIf an internal management operation has been suspended because of a job request from the upper layer, the function Ea\_MainFunction shall resume this internal manage-

dIf an internal management operation has been aborted because of a job request from the upper layer, the function Ea\_MainFunction shall restart this internal management

This chapter defines all interfaces which are required to fulfill the core functionality of

<span id="page-39-2"></span>**[SWS\_Ea\_00097] Definition of mandatory interfaces required by module Ea**

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

MemAcc\_Cancel MemAcc.h Triggers a cancel operation of the pending job for

MemAcc\_GetJobResult MemAcc.h Returns the consolidated job result of the address

5

40 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

MemAcc\_Erase MemAcc.h Triggers an erase job of the given area.

Eep\_GetStatus Eep.h Returns the EEPROM status.

ment operation once the job requested by the upper layer has been finished.c

operation once the job requested by the upper layer has been finished.c

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

address into the referenced destination data buffer. The result of this service can be retrieved using the MemAcc\_GetJobResult API. If the read operation was successful, the result of the job is MEMACC\_ OK. If the read operation failed, the result of the job is either MEMACC\_FAILED in case of a general error or MEMACC\_ECC\_CORRECTED/MEMACC\_ ECC\_UNCORRECTED in case of a correctable/

provided address area with given address and length. The result of this service can be retrieved using the MemAcc\_GetJobResult API. If the write operation was successful, the job result is MEMACC\_OK. If there was an issue writing the

data, the result is MEMACC\_FAILED.

uncorrectable ECC error.

4

MemAcc\_Read MemAcc.h Triggers a read job to copy data from the source

MemAcc\_Write MemAcc.h Triggers a write job to store the passed data to the

This chapter defines all interfaces which are required to fulfill an optional functionality

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

Note: Depending on the implementation of the modules making up the NV memory stack, callback routines invoked by the EA module may be called on interrupt level. The implementor of the module providing these routines therefore has to make sure that their runtime is reasonably short, i.e. since callbacks may be propagated upward through several software layers. Whether callback routines are allowable / feasible on interrupt level depends on the project specific needs (reaction time) and limitations

41 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-40-2"></span>**[SWS\_Ea\_00098] Definition of optional interfaces requested by module Ea**

Det\_ReportError Det.h Service to report development errors.

*API Function Header File Description*

c

d

c

<span id="page-40-0"></span>**8.6.2 Optional Interfaces**

*Upstream requirements:* [RS\\_BRF\\_01056](#page-12-12)

<span id="page-40-1"></span>**8.6.3 Configurable interfaces**

are not fixed because they are configurable.

*API Function Header File Description*

of the module.

(runtime in interrupt context). Therefore system design has to make sure that the

<span id="page-41-3"></span>**[SWS\_Ea\_00099] Definition of configurable interface NvM\_JobEndNotification**

*Description* Function to be used by the underlying memory abstraction to signal end of job without error.

dThe Ea module shall call the function defined in the configuration parameter EaNv MJobEndNotification upon successful end of an asynchronous read operation after performing all necessary internal management operations. Successful end of an asyn-

dThe Ea module shall call the function defined in the configuration parameter EaNv MJobEndNotification upon successful end of an asynchronous write operation after performing all necessary internal management operations. Successful end of an asynchronous write operation implies the write job is finished, the result is OK and the block

dThe Ea module shall call the function defined in the configuration parameter EaNv MJobEndNotification upon successful end of an asynchronous erase operation after performing all necessary internal management operations. Successful end of an asynchronous erase operation implies the erase job for immediate data is finished and the

42 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

chronous read operation implies the read job is finished and the result is OK.c

configuration of the involved modules meets those requirements.

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-12-13)

*Service Name* NvM\_JobEndNotification

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* NvM\_MemIf.h

*Upstream requirements:* [RS\\_BRF\\_01064](#page-12-10)

*Upstream requirements:* [RS\\_BRF\\_01064](#page-12-10)

*Upstream requirements:* [RS\\_BRF\\_01064](#page-12-10)

result is OK (see SWS\_Ea\_00064).c

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-41-0"></span>**[SWS\_Ea\_00054]**

<span id="page-41-1"></span>**[SWS\_Ea\_00141]**

<span id="page-41-2"></span>**[SWS\_Ea\_00142]**

has been marked as valid.c

*Syntax* void NvM\_JobEndNotification ( void )

d

c

<span id="page-42-1"></span>**[SWS\_Ea\_00143]**

d

c

*Upstream requirements:* [RS\\_BRF\\_01064](#page-12-10)

*Upstream requirements:* [SRS\\_BSW\\_00385](#page-12-13)

*Service Name* NvM\_JobErrorNotification

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Available via* NvM\_MemIf.h

*Upstream requirements:* [RS\\_BRF\\_01064](#page-12-10)

*Upstream requirements:* [RS\\_BRF\\_01064](#page-12-10)

has been marked as inconsistent.c

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

<span id="page-42-0"></span>**[SWS\_Ea\_00055]**

invalid or inconsistent).c

<span id="page-42-2"></span>**[SWS\_Ea\_00144]**

*Syntax* void NvM\_JobErrorNotification ( void )

dThe Ea module shall call the function defined in the configuration parameter EaNv MJobEndNotification upon successful end of an asynchronous block invalidation operation after performing all necessary internal management operations. Successful end of an asynchronous block invalidation operation implies the block invalidation job is

<span id="page-42-3"></span>**[SWS\_Ea\_00100] Definition of configurable interface NvM\_JobErrorNotification**

*Description* Function to be used by the underlying memory abstraction to signal end of job with error.

dThe Ea module shall call the function defined in the configuration parameter EaNv MJobErrorNotification upon failure of an asynchronous read operation after performing all necessary internal management and error handling operations. Failure of an asynchronous read operation implies the read job is finished and has failed (i.e. block

dThe Ea module shall call the function defined in the configuration parameter EaNv MJobErrorNotification upon failure of an asynchronous write operation after performing all necessary internal management and error handling operations. Failure of an asynchronous write operation implies the write job is finished and has failed and block

43 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

finished and the result is OK (i.e. the block has been marked as invalid).c

<span id="page-43-0"></span>**[SWS\_Ea\_00145]**

<span id="page-43-1"></span>**[SWS\_Ea\_00146]**

finished and has failed.c

*Upstream requirements:* [RS\\_BRF\\_01064](#page-12-10)

has failed (see SWS\_Ea\_00064).c

*Upstream requirements:* [RS\\_BRF\\_01064](#page-12-10)

dThe Ea module shall call the function defined in the configuration parameter EaNv MJobErrorNotification upon failure of an asynchronous erase operation after performing all necessary internal management and error handling operations. Failure of an asynchronous erase operation implies the erase job for immediate data is finished and

dThe Ea module shall call the function defined in the configuration parameter EaNv MJobErrorNotification upon failure of an asynchronous block invalidation operation after performing all necessary internal management and error handling operations. Failure of an asynchronous block invalidation operation implies the block invalidation job is

44 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-44-0"></span>**9 Sequence diagrams**

not called via the memory abstraction interface.

«module» EcuM

<span id="page-44-1"></span>**9.1 Ea\_Init**

<span id="page-44-2"></span>**9.2 Ea\_Write**

Note: For a vendor specific library the following sequence diagrams are valid only insofar as they show the relation to the calling modules (Ecu\_StateManager resp. memory abstraction interface). The calling relations from a memory abstraction module to an

The following figure shows the call sequence for the Ea\_Init routine. It is different from that of all other services of this module as it is not called by the NVRAM manager and

> Ea\_Init(const Ea\_ConfigType\*) Ea\_Init()

**Figure 9.1: Sequence diagram of "[Ea\\_Init](#page-22-6)" service**

The following figure shows as an example the call sequence for the [Ea\\_Write](#page-25-5) service. This sequence diagram also applies to the other asynchronous services of this module.

45 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

«module» Ea

underlying driver are not relevant / binding for a vendor specific library.

Mem\_GetJobResult (Mem\_JobResultType, Mem\_InstanceIdType)

Mem\_MainFunction()

Mem\_MainFunction()

Mem\_Write()

Mem\_Write(Std\_ReturnType, Mem\_InstanceIdType, Mem\_AddressType, const Mem\_DataType\*, Mem\_LengthType)

Mem\_GetJobResult()

«module» MemAcc

«module» NvM

loop MemAcc\_MainFunction

<span id="page-45-0"></span>**9.3 Ea\_Cancel**

«module» MemIf

> Ea\_Write(Std\_ReturnType, uint16, const uint8\*)

> > Ea\_Write()

Ea\_MainFunction()

Ea\_MainFunction()

«module» Ea

MemAcc\_MainFunction()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

**Figure 9.2: Sequence diagram of "[Ea\\_Write](#page-25-5)" service**

The following figure shows as an example the call sequence for a canceled Ea\_Write service. This sequence diagram shows that Ea\_Cancel is asynchronous w.r.t. the

46 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

NvM\_JobEndNotification()

NvM\_JobEndNotification()

underlying hardware while itself being synchronous.

Ea\_JobEndNotification()

Ea\_JobEndNotification()

MemAcc\_Write()

MemAcc\_Write(Std\_ReturnType, MemAcc\_AddressAreaIdType, MemAcc\_AddressType, const MemAcc\_DataType\*, MemAcc\_LengthType)

BSW Task (OS task or cyclic call)

MemIf\_Write()

MemIf\_Write(Std\_ReturnType, uint16,

uint16, const uint8\*)

AUTOSAR CP R24-11

«module» Mem

-

Mem\_MainFunction()

Mem\_Write()

Mem\_Write(Std\_ReturnType, Mem\_InstanceIdType, Mem\_AddressType, const Mem\_DataType\*, Mem\_LengthType)

Mem\_MainFunction()

Mem\_GetJobResult (Mem\_JobResultType, Mem\_InstanceIdType)

Mem\_GetJobResult()

-

 

-

 -

 

 

 

 

-

 -

«module» Mem

«module» NvM

> BSW Task (OS task or cyclic call)

MemIf\_Write(Std\_ReturnType, uint16, uint16, const uint8\*)

MemIf\_Write()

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

MemAcc\_MainFunction()

MemAcc\_MainFunction()

Ea\_Cancel()

Ea\_Cancel()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

 

**Figure 9.3: Sequence diagram of "[Ea\\_Cancel](#page-28-5)" service (Part 1)**

47 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

MemAcc\_Cancel()

MemAcc\_Cancel (MemAcc\_AddressAreaIdType)

Ea\_JobEndNotification()

Ea\_JobEndNotification()

"#

«module» MemIf

Ea\_MainFunction()

Ea\_MainFunction()

«module» Ea

Ea\_Write(Std\_ReturnType, uint16, const uint8\*)

Ea\_Write()

«module» MemAcc

MemAcc\_Write(Std\_ReturnType, MemAcc\_AddressAreaIdType, MemAcc\_AddressType, const MemAcc\_DataType\*, MemAcc\_LengthType)

MemAcc\_Write()

AUTOSAR CP R24-11

«Peripheral» EEPROM

«module» Mem

«module» NvM

alt request pending

BSW Task (OS task or cyclic call)

[no further request until next main function cycle]

[request issued before next main function cycle is due]

uint16, const uint8\*)

MemIf\_Write(Std\_ReturnType, uint16,

MemIf\_Write()

«module» MemIf

Ea\_MainFunction()

Ea\_MainFunction()

Ea\_Write()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

**Figure 9.4: Sequence diagram of "[Ea\\_Cancel](#page-28-5)" service (Part 2)**

48 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

Ea\_Write(Std\_ReturnType, uint16, const uint8\*)

MemAcc\_MainFunction() MemAcc\_MainFunction()

«module» Ea

 

 

> MemAcc\_Write (Std\_ReturnType, MemAcc\_AddressAreaIdType, MemAcc\_AddressType, const MemAcc\_DataType\*, MemAcc\_LengthType)

MemAcc\_Write()

«module» MemAcc

AUTOSAR CP R24-11

-

 

-

-

Mem\_GetJobResult()

Mem\_GetJobResult (Mem\_JobResultType, Mem\_InstanceIdType)

Mem\_MainFunction() MemAcc\_Write()

Mem\_Write(Std\_ReturnType, Mem\_InstanceIdType, Mem\_AddressType, const Mem\_DataType\*, Mem\_LengthType)

Mem\_MainFunction()

 - 

 

 

 -

-

 

 

 

«Peripheral» EEPROM

<span id="page-48-0"></span>**10 Configuration specification**

<span id="page-48-2"></span>**10.1.1 Ea**

**Included Containers**

c

<span id="page-48-1"></span>**10.1 Containers and configuration parameters**

**[ECUC\_Ea\_00133] Definition of EcucModuleDef Ea** d

**Container Name Multiplicity Scope / Dependency**

**Supported Config Variants** VARIANT-PRE-COMPILE

**Module Name** Ea

**Post-Build Variant Support** false

The following chapters summarize all configuration parameters.

**Description** Configuration of the Ea (EEPROM Abstraction) module. The module shall

[EaBlockConfiguration](#page-54-2) 1..\* Configuration of block specific parameters for the EEPROM

[EaPublishedInformation](#page-58-2) 1 Additional published parameters not covered by Common

[EaGeneral](#page-49-1) 1 General configuration of the EEPROM abstraction module. This

49 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-48-3"></span>abstract from the device specific addressing scheme and segmentation and provide the upper layers with a virtual addressing scheme and segmentation as

container lists block independent configuration parameters.

Note that these parameters do not have any configuration class

well as a 'virtually' unlimited number of erase cycles.

abstraction module.

PublishedInformation container.

setting, since they are published information.

EaDevErrorDetect: EcucBooleanParamDef defaultValue = false

EcucFunctionNameDef lowerMultiplicity = 0

EaBufferAlignmentValue: EcucReferenceDef requiresSymbolicNameValue = true

EaBlockOverhead: EcucIntegerParamDef

min = 0

+reference

+parameter

<span id="page-49-1"></span>**Figure 10.1: Ea Configuration Layout**

**[ECUC\_Ea\_00039] Definition of EcucParamConfContainerDef EaGeneral** d

**Description** General configuration of the EEPROM abstraction module. This container lists block independent configuration parameters.

50 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

+parameter

+parameter

+parameter

EaPollingMode: EcucBooleanParamDef

Ea: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

> EaBlockConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

EaPublishedInformation: EcucParamConfContainerDef

+container

+container

+container

<span id="page-49-0"></span>**10.1.2 EaGeneral**

**Configuration Parameters**

**Container Name** EaGeneral **Parent Container** [Ea](#page-48-3)

EaGeneral: EcucParamConfContainerDef AUTOSAR CP R24-11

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

+parameter

+parameter

max = 65535 EaPageOverhead:

+parameter

upperMultiplicity = 1 EaNvmJobErrorNotification:

+parameter

**Included Parameters**

**No Included Containers**

**Parameter Name** EaDevErrorDetect **Parent Container** [EaGeneral](#page-49-1)

**Type** EcucBooleanParamDef

**Parameter Name** EaMainFunctionPeriod

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [EaGeneral](#page-49-1)

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

c

c

**Parameter Name Multiplicity ECUC ID**

[EaDevErrorDetect](#page-50-0) 1 [\[ECUC\\_Ea\\_00120\]](#page-50-1) [EaMainFunctionPeriod](#page-50-2) 1 [\[ECUC\\_Ea\\_00132\]](#page-50-3) [EaMinimumReadPageSize](#page-51-0) 1 [\[ECUC\\_Ea\\_00135\]](#page-51-1) [EaNvmJobEndNotification](#page-51-2) 0..1 [\[ECUC\\_Ea\\_00121\]](#page-51-3) [EaNvmJobErrorNotification](#page-52-0) 0..1 [\[ECUC\\_Ea\\_00122\]](#page-52-1) [EaPollingMode](#page-52-2) 1 [\[ECUC\\_Ea\\_00123\]](#page-52-3) [EaVersionInfoApi](#page-53-1) 1 [\[ECUC\\_Ea\\_00124\]](#page-53-2) [EaVirtualPageSize](#page-53-0) 1 [\[ECUC\\_Ea\\_00125\]](#page-53-3) [EaBufferAlignmentValue](#page-53-4) 1 [\[ECUC\\_Ea\\_00136\]](#page-53-5)

<span id="page-50-1"></span>**[ECUC\_Ea\_00120] Definition of EcucBooleanParamDef EaDevErrorDetect** d

<span id="page-50-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

<span id="page-50-2"></span>**Post-build time** –

<span id="page-50-3"></span>**[ECUC\_Ea\_00132] Definition of EcucFloatParamDef EaMainFunctionPeriod** d

**Description** The period between successive calls to the main function in seconds.

**Link time** –

**Post-build time** –

5

51 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

4

<span id="page-51-1"></span>**[ECUC\_Ea\_00135] Definition of EcucIntegerParamDef EaMinimumReadPageSize**

**Description** Minimum Page size will be a multiple of the minimum page size. Ea shall align read

**Link time** –

**Post-build time** –

<span id="page-51-3"></span>**[ECUC\_Ea\_00121] Definition of EcucFunctionNameDef EaNvmJobEndNotifica-**

**Description** Mapped to the job end notification routine provided by the upper layer module (NvM\_

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

52 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-51-2"></span>JobEndNotification).

**Pre-compile time** X All Variants

<span id="page-51-0"></span>requests to this size. **Tags:** atp.Status=draft

**Scope / Dependency** scope: ECU

**Parent Container** [EaGeneral](#page-49-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [EaGeneral](#page-49-1)

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** EaNvmJobEndNotification

**Type** EcucFunctionNameDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** EaMinimumReadPageSize

**Type** EcucIntegerParamDef

c

d

c

c

**tion** d

*Status:* DRAFT

<span id="page-52-1"></span>**[ECUC\_Ea\_00122] Definition of EcucFunctionNameDef EaNvmJobErrorNotifica-**

**Description** Mapped to the job error notification routine provided by the upper layer module (NvM\_

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-52-2"></span>true: Polling mode enabled, callback functions (provided to EEP module) disabled. false: Polling mode disabled, callback functions (provided to EEP module) enabled.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-52-3"></span>**[ECUC\_Ea\_00123] Definition of EcucBooleanParamDef EaPollingMode** d

**Description** Pre-processor switch to enable and disable the polling mode for this module.

**Link time** –

**Post-build time** –

53 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-52-0"></span>JobErrorNotification).

**tion** d

c

c

**Parameter Name** EaNvmJobErrorNotification

**Type** EcucFunctionNameDef

**Parent Container** [EaGeneral](#page-49-1)

**Scope / Dependency** scope: local

**Parameter Name** EaPollingMode **Parent Container** [EaGeneral](#page-49-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-53-2"></span>**[ECUC\_Ea\_00124] Definition of EcucBooleanParamDef EaVersionInfoApi** d

**Description** Pre-processor switch to enable / disable the API to read out the modules version

**Link time** –

<span id="page-53-0"></span>**Post-build time** –

<span id="page-53-3"></span>**[ECUC\_Ea\_00125] Definition of EcucIntegerParamDef EaVirtualPageSize** d

**Link time** –

**Post-build time** –

<span id="page-53-5"></span>**[ECUC\_Ea\_00136] Definition of EcucReferenceDef EaBufferAlignmentValue**

**Description** Parameter determines the alignment of the start address that Ea buffers need to have.

5

54 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

**Tags:** atp.Status=draft

**Type** Symbolic name reference to MemAccAddressAreaConfiguration

<span id="page-53-4"></span>Value shall be inherited from MemAccBufferAlignmentValue.

**Description** The size in bytes to which logical blocks shall be aligned.

true: Version info API enabled. false: Version info API disabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-53-1"></span>information.

**Parameter Name** EaVersionInfoApi **Parent Container** [EaGeneral](#page-49-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EaVirtualPageSize

**Type** EcucIntegerParamDef

**Parent Container** [EaGeneral](#page-49-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** EaBufferAlignmentValue

**Parent Container** [EaGeneral](#page-49-1)

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

*Status:* DRAFT

4

**[ECUC\_Ea\_00040] Definition of EcucParamConfContainerDef EaBlockConfigu-**

**Description** Configuration of block specific parameters for the EEPROM abstraction module.

**Parameter Name Multiplicity ECUC ID**

[EaBlockNumber](#page-54-1) 1 [\[ECUC\\_Ea\\_00130\]](#page-54-3) [EaBlockSize](#page-55-0) 1 [\[ECUC\\_Ea\\_00128\]](#page-55-1) [EaImmediateData](#page-55-2) 1 [\[ECUC\\_Ea\\_00131\]](#page-55-3) [EaNumberOfWriteCycles](#page-56-0) 1 [\[ECUC\\_Ea\\_00119\]](#page-56-1) [EaDeviceIndex](#page-56-2) 0..1 [\[ECUC\\_Ea\\_00129\]](#page-56-3) [EaMemAccAddressArea](#page-57-0) 0..1 [\[ECUC\\_Ea\\_00134\]](#page-57-1)

<span id="page-54-3"></span>**[ECUC\_Ea\_00130] Definition of EcucIntegerParamDef EaBlockNumber** d

DATASET\_SELECTION\_BITS

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-54-1"></span>0x0000 and 0xFFFF shall not be used for block numbers (see SWS\_Ea\_00006). Range: min = 2ˆNVM\_DATASET\_SELECTION\_BITS max = 0xFFFF -2ˆNVM\_

Note: Depending on the number of bits set aside for dataset selection several other

block numbers shall also be left out to ease implementation.

5

55 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

**Link time** –

<span id="page-54-2"></span>**Post-build time** –

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-54-0"></span>**10.1.3 EaBlockConfiguration**

**Parent Container** [Ea](#page-48-3)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** EaBlockConfiguration

**Parameter Name** EaBlockNumber **Parent Container** [EaBlockConfiguration](#page-54-2) **Description** Block identifier (handle).

**Multiplicity** 1

**Value Configuration Class**

c

**ration** d

4

**Link time** –

<span id="page-55-0"></span>**Post-build time** –

<span id="page-55-1"></span>**[ECUC\_Ea\_00128] Definition of EcucIntegerParamDef EaBlockSize** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-55-2"></span>true: Block contains immediate data. false: Block does not contain immediate data.

**Link time** –

**Post-build time** –

<span id="page-55-3"></span>**[ECUC\_Ea\_00131] Definition of EcucBooleanParamDef EaImmediateData** d

**Link time** –

**Post-build time** –

56 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

**Range** 1 .. 65534

**Scope / Dependency** scope: ECU

**Parameter Name** EaBlockSize

**Range** 1 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** EaImmediateData **Parent Container** [EaBlockConfiguration](#page-54-2) **Description** Marker for high priority data.

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parent Container** [EaBlockConfiguration](#page-54-2)

**Type** EcucIntegerParamDef

**Description** Size of a logical block in bytes.

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

c

c

c

<span id="page-56-1"></span>**[ECUC\_Ea\_00119] Definition of EcucIntegerParamDef EaNumberOfWriteCycles**

<span id="page-56-0"></span>**Pre-compile time** X All Variants

<span id="page-56-2"></span>This reference is mutually exclusive to EaMemAccAddressArea.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This information is needed by the NVRAM manager respectively the Memory Abstraction Interface to address a certain logical block. It is listed in this specification to give a complete overview over all block related configuration parameters. This reference is mutually exclusive to EaMemAccAddressArea.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

57 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

**Link time** –

**Post-build time** –

<span id="page-56-3"></span>**[ECUC\_Ea\_00129] Definition of EcucReferenceDef EaDeviceIndex**

**Tags:** atp.Status=obsolete

**Description** Reference to the device this block is stored in.

**Type** Symbolic name reference to EepGeneral

**Parameter Name** EaNumberOfWriteCycles **Parent Container** [EaBlockConfiguration](#page-54-2)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** EaDeviceIndex **Parent Container** [EaBlockConfiguration](#page-54-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Value Configuration Class**

*Status:* OBSOLETE

**Description** Number of write cycles required for this block.

d

c

d

c

<span id="page-57-1"></span>**[ECUC\_Ea\_00134] Definition of EcucReferenceDef EaMemAccAddressArea**

<span id="page-57-0"></span>This reference is mutually exclusive to EaDeviceIndex.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: This reference is mutually exclusive to EaDeviceIndex.

max = 4294967295 EaImmediateData:

+parameter

+parameter

min = 1 EaBlockNumber: EcucIntegerParamDef max = 65534 min = 1

+destination

symbolicNameValue = true

EcucBooleanParamDef

MemAccAddressAreaConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

MemAccAddressAreaId: EcucIntegerParamDef

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

+parameter

*Status:* DRAFT

**Parameter Name** EaMemAccAddressArea **Parent Container** [EaBlockConfiguration](#page-54-2)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

EaBlockConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

**Multiplicity Configuration Class**

**Value Configuration Class**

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

**Figure 10.2: Ea Block Configuration Layout**

58 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

min = 0

+parameter

+parameter

+reference

+reference

d

c

<span id="page-58-0"></span>**10.2 Published Information**

<span id="page-58-1"></span>**10.2.1 EaPublishedInformation**

**Parent Container** [Ea](#page-48-3)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

**Container Name** EaPublishedInformation

**Parameter Name** EaBlockOverhead **Parent Container** [EaPublishedInformation](#page-58-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** scope: local

<span id="page-58-2"></span>container.

published information.

**Parameter Name Multiplicity ECUC ID**

**Description** Management overhead per logical block in bytes.

overhead correctly.

**Value Configuration Class Published Information** X All Variants

[EaBlockOverhead](#page-58-3) 1 [\[ECUC\\_Ea\\_00126\]](#page-58-4) [EaPageOverhead](#page-59-0) 1 [\[ECUC\\_Ea\\_00127\]](#page-59-1)

<span id="page-58-4"></span>**[ECUC\_Ea\_00126] Definition of EcucIntegerParamDef EaBlockOverhead** d

59 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

**mation** d

**[ECUC\_Ea\_00043] Definition of EcucParamConfContainerDef EaPublishedInfor-**

Note that these parameters do not have any configuration class setting, since they are

<span id="page-58-3"></span>Note: If the management overhead depends on the block size or block location a formula has to be provided that allows the configurator to calculate the management

**Description** Additional published parameters not covered by CommonPublishedInformation

<span id="page-59-1"></span>**[ECUC\_Ea\_00127] Definition of EcucIntegerParamDef EaPageOverhead** d

<span id="page-59-0"></span>Note: If the management overhead depends on the block size or block location a formula has to be provided that allows the configurator to calculate the management

**Parameter Name** EaPageOverhead **Parent Container** [EaPublishedInformation](#page-58-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

c

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Description** Management overhead per page in bytes.

overhead correctly.

**Value Configuration Class Published Information** X All Variants

60 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

<span id="page-60-0"></span>**A Not applicable requirements**

wAb\_14018

dThese requirements are not applicable to this specification.c

*Upstream requirements:* SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_-

61 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction

00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_- 00433, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_- 00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00342, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_BSW\_00300, SRS\_BSW\_- 00347, SRS\_BSW\_00305, SRS\_BSW\_00307, SRS\_BSW\_00314, SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00302, SRS\_BSW\_- 00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00304, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_- 00309, SRS\_BSW\_00330, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_- 00321, SRS\_BSW\_00341, SRS\_SPAL\_12263, SRS\_SPAL\_12267, SRS\_SPAL\_12125, SRS\_SPAL\_12163, SRS\_SPAL\_12461, SRS\_- SPAL\_12462, SRS\_SPAL\_12463, SRS\_SPAL\_12068, SRS\_SPAL\_- 12069, SRS\_SPAL\_00157, SRS\_SPAL\_12063, SRS\_SPAL\_12129, SRS\_SPAL\_12064, SRS\_SPAL\_12067, SRS\_SPAL\_12077, SRS\_- SPAL\_12078, SRS\_SPAL\_12092, SRS\_SPAL\_12265, SRS\_MemH-

**[SWS\_Ea\_NA\_00999]**

<span id="page-61-0"></span>**B Change history of AUTOSAR traceable items**

**lease R24-11**

none

none

[\[ECUC\\_Ea\\_00129\]](#page-56-3)

<span id="page-61-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-61-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-61-4"></span>**B.1.3 Deleted Specification Items in R24-11**

<span id="page-61-1"></span>**B.1 Change History of this document according to AUTOSAR Re-**

62 of 62 Document ID 287: AUTOSAR\_CP\_SWS\_EEPROMAbstraction