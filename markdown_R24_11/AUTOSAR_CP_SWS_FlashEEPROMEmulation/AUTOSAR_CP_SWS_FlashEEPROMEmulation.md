**Document Title** Specification of Flash EEPROM Emulation

**Document Change History**

• Removed draft status of MemAcc\_Compare in [\[SWS\\_Fee\\_00105\]](#page-40-0)

• Removed obsolete items

[\[SWS\\_Fee\\_NA\\_00999\]](#page-59-0)

**–** [\[SWS\\_Fee\\_00194\]](#page-38-0) **–** [\[SWS\\_Fee\\_00195\]](#page-20-0) **–** [\[SWS\\_Fee\\_00196\]](#page-20-1)

[\[SWS\\_Fee\\_00100\]](#page-17-0)

• Set items to valid:

• Fixed incorrect description of return value in [Fee\\_InvalidateBlock](#page-33-0) and

[Fee\\_EraseImmediateBlock](#page-35-0)

• Changed [SWS\_Fee\_00999] to

• Updated for new memory stack

• Removed return codes for Det errors

• Removed definitions of NVM functions

• Fixed inconsistency in the example of

• Removed FEE\_E\_INIT\_FAILED

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

1 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

**Document Identification No** 286

• Added limitation about parallel access to

• Changed Document Status from Final to

• Added diagrams in chapter [10](#page-48-0)

• Fixed typo in sequence diagram

• Introduction of runtime errors

• Updated tracing information

MEMIF\_BUSY\_INTERNAL reworked

• Behaviour during FEE\_BUSY\_INTERNAL

• Debugging support marked as obsolete

• Job result clarified if requested block

• Requirement for blank checking added

• Timing requirement removed from

• "const" qualifier added to prototype of

module's main function

function [Fee\\_Write](#page-26-0)

• Editorial changes

documentation

5

2 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

• New configuration parameter [FeeMainFunctionPeriod](#page-50-0)

• Removed chapter(s) on change

• Requirements linked to features, general and module specific requirements

• Range of main function adapted

• Error classification reworked

• Adjusted references

• Behaviour during

reworked

can't be found

• Editorial changes

Flash Driver

published

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

• Reworked according to the new

FeeMaximumBlockingTime

• DET errors added / removed

• Module short name changed

• Inter-module checks clarified

replaced for generated one

• Naming in [\[ECUC\\_Fee\\_00150\]](#page-54-0)

• Handling of internal management

• Consistency checking reformulated

• Sequence diagram for [Fee\\_Cancel](#page-28-0)

NVM\_DATASET\_SELECTION\_BITS

• Sequence diagram for [Fee\\_Init](#page-23-0)

• Handling of internal management

• Inter module checks detailed

• NvM\_Cbk.h added to file include structure ([SWS\_Fee\_00002])

• Ranges for [FeeBlockNumber](#page-54-1) ([\[ECUC\\_Fee\\_00150\]](#page-54-0)) and

[FeeBlockSize](#page-55-0) ([\[ECUC\\_Fee\\_00148\]](#page-55-1))

5

([SWS\_Fee\_00013])

operations refined ([\[SWS\\_Fee\\_00022\]](#page-24-0), [\[SWS\\_Fee\\_00025\]](#page-27-0), [SWS\_Fee\_00173], [\[SWS\\_Fee\\_00174\]](#page-27-1), [SWS\_Fee\_00183])

• Configuration parameter FeeIndex

• Scope attribute in tables in chapter [10](#page-48-0)

SWS\_BSWGeneral

• Published parameter

operations detailed

[SWS\_Fee\_00013]

corrected to

extended

adjusted

5

3 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

added

deprecated

deprecated

4

Administration

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

4 • Initialization might not be finished within [Fee\\_Init](#page-23-0), state machine adapted accordingly ([SWS\_Fee\_00120],

[\[SWS\\_Fee\\_00168\]](#page-23-1), [\[SWS\\_Fee\\_00169\]](#page-39-0))

operations refined ([SWS\_Fee\_00170] ..

• Handling of internal management

[SWS\_Fee\_00182] e.a.)

• Legal disclaimer revised

• Legal disclaimer revised

restricted

generation

from UML model

• Configuration variants clarified

• Job result handling re-formulated

• Range of configuration parameters

• Small reformulations resulting from table

• Tables in chapters [8](#page-22-0) and [10](#page-48-0) generated

• Document meta information extended

• API of initialization function adapted

• Various API descriptions enhanced

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

• Release Notes added

• Range of FEE block numbers adapted

• Small layout adaptations made

• File include structure updated

4

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

Administration

Administration

Administration

Administration

Administration • Initial release

4 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-9-0) 10

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements Tracing](#page-13-0) 14

[7 Functional specification](#page-15-0) 16

[8 API specification](#page-22-0) 23

6 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

[8.1 Imported types](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.2 Type definitions](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3 Function definitions](#page-23-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.3.1 Fee\\_Init](#page-23-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.3.2 Fee\\_Read](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.3.3 Fee\\_Write](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.4 Fee\\_Cancel](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3.5 Fee\\_GetStatus](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.6 Fee\\_GetJobResult](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.3.7 Fee\\_InvalidateBlock](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.3.8 Fee\\_GetVersionInfo](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.3.9 Fee\\_EraseImmediateBlock](#page-35-2) . . . . . . . . . . . . . . . . . . . . 36 [8.4 Callback notifications](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.4.1 Fee\\_JobEndNotification](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . 39

[7.1 General behavior](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.1 Addressing scheme and segmentation](#page-15-2) . . . . . . . . . . . . . 16 [7.1.2 Address calculation](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.1.3 Limitation of erase cycles](#page-18-0) . . . . . . . . . . . . . . . . . . . . . 19 [7.1.4 Handling of "immediate" data](#page-19-0) . . . . . . . . . . . . . . . . . . . 20 [7.1.5 Managing block correctness information](#page-20-2) . . . . . . . . . . . . . 21 [7.1.6 Buffer Alignment](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2 Error Classification](#page-20-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.1 Development Errors](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.2 Runtime Errors](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.3 Production Errors](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.2.4 Extended Production Errors](#page-21-3) . . . . . . . . . . . . . . . . . . . . 22

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

[8.5 Scheduled functions](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.5.1 Fee\\_MainFunction](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . . . 40 [8.6 Expected interfaces](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.6.1 Mandatory Interfaces](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . . 41 [8.6.2 Optional Interfaces](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.6.3 Configurable interfaces](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . 43

[9 Sequence diagrams](#page-44-0) 45

[10 Configuration specification](#page-48-0) 49

[A Not applicable requirements](#page-59-1) 60

[B Change history of AUTOSAR traceable items](#page-60-0) 61

7 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

[lease R24-11](#page-60-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 61 [B.1.1 Added Specification Items in R24-11](#page-60-2) . . . . . . . . . . . . . . . 61 [B.1.2 Changed Specification Items in R24-11](#page-60-3) . . . . . . . . . . . . . 61 [B.1.3 Deleted Specification Items in R24-11](#page-60-4) . . . . . . . . . . . . . . 61

[B.1 Traceable item history of this document according to AUTOSAR Re-](#page-60-1)

[10.1 Containers and configuration parameters](#page-48-1) . . . . . . . . . . . . . . . . . . 49 [10.1.1 Fee](#page-48-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [10.1.2 FeeGeneral](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [10.1.3 FeeBlockConfiguration](#page-54-2) . . . . . . . . . . . . . . . . . . . . . . 55 [10.2 Published Information](#page-57-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [10.2.1 FeePublishedInformation](#page-57-1) . . . . . . . . . . . . . . . . . . . . . 58

[9.1 Fee\\_Init](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [9.2 Fee\\_Write](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [9.3 Fee\\_Cancel](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46

<span id="page-7-0"></span>**1 Introduction and functional overview**

ROM Emulation Module.

This specification describes the functionality, API and configuration of the Flash EEP-

**Figure 1.1: Module overview of memory stack**

8 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

The Flash EEPROM Emulation (FEE) shall abstract from the device specific addressing scheme and segmentation and provide the upper layers with a virtual addressing scheme and segmentation as well as a "virtually" unlimited number of erase cycles.

9 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

that are not included in the [\[1,](#page-10-3) AUTOSAR glossary].

**Abbreviation / Acronym: Description:**

Mem Memory Driver MemAcc Memory Access

NvM NVRAM Manager

EA EEPROM Abstraction

FEE Flash EEPROM Emulation

MemIf Memory Abstraction Interface

NVRAM Non-volatile RAM (Random Access Memory) NVRAM block Management unit as seen by the NVRAM Manager

The glossary below includes acronyms and abbreviations relevant to the Fee module

Address Area Contiguous memory area in the logical address space typically multiple physical

EEPROM Electrically Erasable and Programmable ROM (Read Only Memory)

LSB Least significant bit / byte (depending on context). Here, "bit" is meant.

MSB Most significant bit / byte (depending on context). Here, "bit" is meant.

more virtual pages.

same size.

and address calculation.

(Logical) block Smallest writable / erasable unit as seen by the modules user. Consists of one or

Virtual page May consist of one or several physical pages to ease handling of logical blocks

Internal residue Unused space at the end of the last virtual page if the configured block size isn't

Virtual address Consisting of 16 bit block number and 16 bit offset inside the logical block. Physical address Address information in device specific format (depending on the underlying

Dataset Concept of the NVRAM manager: A user addressable array of blocks of the

software (e.g. door module).

reliability of data storage.

Redundant copy Concept of the NVRAM manager: Storing the same information twice to enhance

**Table 2.1: Acronyms and abbreviations used in the scope of this Document**

10 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

memory sectors are combined to one logical address area.

an integer multiple of the virtual page size (see Figure [7.2\)](#page-18-1).

EEPROM driver and device) that is used to access a logical block.

E.g. could be used to provide different configuration settings for the CAN driver (CAN IDs, filter settings, ...) to an ECU which has otherwise identical application

<span id="page-10-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-10-5"></span>[3] Specification of ECU State Manager

<span id="page-10-2"></span>**3.2 Related specification**

<span id="page-10-4"></span>[2] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-10-6"></span>[4] Specification of Memory Abstraction Interface

AUTOSAR\_CP\_SWS\_MemoryAbstractionInterface

General], which is also valid for Flash EEPROM Emulation.

quired specification for Flash EEPROM Emulation.

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-10-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

<span id="page-10-3"></span>[1] Glossary

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-0"></span>**4 Constraints and assumptions**

<span id="page-11-2"></span>**4.2 Applicability to car domains**

12 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

<span id="page-11-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

<span id="page-12-0"></span>**5 Dependencies to other modules**

configuration of the NVRAM manager.

This module depends on the capabilities of the underlying flash driver as well as the

13 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

[\[SWS\\_Fee\\_00026\]](#page-27-2) [\[SWS\\_Fee\\_00035\]](#page-31-1) [\[SWS\\_Fee\\_00057\]](#page-39-3) [\[SWS\\_Fee\\_00073\]](#page-25-0) [\[SWS\\_Fee\\_00074\]](#page-31-2) [\[SWS\\_Fee\\_00075\]](#page-40-3) [\[SWS\\_Fee\\_00091\]](#page-31-3) [\[SWS\\_Fee\\_00097\]](#page-39-4) [\[SWS\\_Fee\\_00128\]](#page-30-1) [\[SWS\\_Fee\\_00129\]](#page-30-2) [\[SWS\\_Fee\\_00133\]](#page-25-1) [\[SWS\\_Fee\\_00144\]](#page-28-2) [\[SWS\\_Fee\\_00145\]](#page-34-0) [\[SWS\\_Fee\\_00146\]](#page-36-0) [\[SWS\\_Fee\\_00155\]](#page-32-0) [\[SWS\\_Fee\\_00156\]](#page-32-1) [\[SWS\\_Fee\\_00158\]](#page-32-2) [\[SWS\\_Fee\\_00162\]](#page-26-2) [\[SWS\\_Fee\\_00163\]](#page-28-3) [\[SWS\\_Fee\\_00164\]](#page-29-0) [\[SWS\\_Fee\\_00172\]](#page-25-2) [\[SWS\\_Fee\\_00174\]](#page-27-1)

[\[SWS\\_Fee\\_00052\]](#page-38-2) [\[SWS\\_Fee\\_00055\]](#page-42-1) [\[SWS\\_Fee\\_00056\]](#page-43-0) [\[SWS\\_Fee\\_00095\]](#page-38-3) [\[SWS\\_Fee\\_00142\]](#page-38-4) [\[SWS\\_Fee\\_00194\]](#page-38-0)

[\[SWS\\_Fee\\_00085\]](#page-23-4) [\[SWS\\_Fee\\_00168\]](#page-23-1)

[\[SWS\\_Fee\\_00068\]](#page-37-1) [\[SWS\\_Fee\\_00134\]](#page-25-3) [\[SWS\\_Fee\\_00135\]](#page-25-4) [\[SWS\\_Fee\\_00136\]](#page-26-4) [\[SWS\\_Fee\\_00137\]](#page-26-5) [\[SWS\\_Fee\\_00138\]](#page-28-4) [\[SWS\\_Fee\\_00139\]](#page-28-5) [\[SWS\\_Fee\\_00140\]](#page-34-2) [\[SWS\\_Fee\\_00141\]](#page-37-2) [\[SWS\\_Fee\\_00147\]](#page-35-3)

[\[SWS\\_Fee\\_00104\]](#page-42-2) [\[SWS\\_Fee\\_00105\]](#page-40-0)

[\[SWS\\_Fee\\_00090\]](#page-30-4) [\[SWS\\_Fee\\_00122\]](#page-25-5) [\[SWS\\_Fee\\_00123\]](#page-27-3) [\[SWS\\_Fee\\_00124\]](#page-29-1) [\[SWS\\_Fee\\_00125\]](#page-32-3) [\[SWS\\_Fee\\_00126\]](#page-34-3)

[\[SWS\\_Fee\\_00187\]](#page-26-3)

[\[SWS\\_Fee\\_00193\]](#page-34-1)

[\[SWS\\_Fee\\_00169\]](#page-39-0)

[\[SWS\\_Fee\\_00010\]](#page-21-4)

[\[SWS\\_Fee\\_00010\]](#page-21-4)

[\[SWS\\_Fee\\_00127\]](#page-36-1)

[\[SWS\\_Fee\\_00093\]](#page-35-4)

[\[SWS\\_Fee\\_00188\]](#page-22-5)

<span id="page-13-0"></span>**6 Requirements Tracing**

<span id="page-13-9"></span>**[RS\_BRF\_01048]** AUTOSAR module design shall

<span id="page-13-14"></span>**[RS\_BRF\_01064]** AUTOSAR BSW shall provide

<span id="page-13-11"></span>**[RS\_BRF\_01076]** AUTOSAR basic software shall

<span id="page-13-12"></span>**[RS\_BRF\_01812]** AUTOSAR non-volatile memory

<span id="page-13-8"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-13-10"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-13-5"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

<span id="page-13-15"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-13-3"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-13-13"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-13-7"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

implementation

information

they require

detecting an error

**Requirement Description Satisfied by**

support modules to cooperate in a multitasking environment

callback functions in order to access

perform module local error recovery

functionality shall support the prioritization and asynchronous

able to initialize variables and hardware in a separate initialization

Modules shall check passed API

<span id="page-13-4"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_Fee\\_00010\]](#page-21-4)

strictly separate error and status

<span id="page-13-2"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Fee\\_00010\]](#page-21-4)

configuration and conditions for

function to read out the version information of a dedicated module

configuration structure as single

specifications shall specify at least in the description which other modules

<span id="page-13-6"></span><span id="page-13-1"></span>**[SRS\_BSW\_00392]** Parameters shall have a type [\[SWS\\_Fee\\_00016\]](#page-22-3) [\[SWS\\_Fee\\_00084\]](#page-22-4) **[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_Fee\\_00010\]](#page-21-4) [\[SWS\\_Fee\\_00034\]](#page-30-3)

5

14 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

parameters for validity

upper layer modules

to the extent possible

execution of jobs

[\[SWS\\_Fee\\_00005\]](#page-15-3) [\[SWS\\_Fee\\_00071\]](#page-16-0)

[\[SWS\\_Fee\\_00102\]](#page-18-2) [\[SWS\\_Fee\\_00103\]](#page-18-3)

[\[SWS\\_Fee\\_00007\]](#page-17-2) [\[SWS\\_Fee\\_00036\]](#page-33-2) [\[SWS\\_Fee\\_00066\]](#page-36-2) [\[SWS\\_Fee\\_00100\]](#page-17-0)

[\[SWS\\_Fee\\_00025\]](#page-27-0) [\[SWS\\_Fee\\_00026\]](#page-27-2)

[\[SWS\\_Fee\\_00009\]](#page-19-1) [\[SWS\\_Fee\\_00067\]](#page-36-3)

[\[SWS\\_Fee\\_00023\]](#page-40-4) [\[SWS\\_Fee\\_00049\]](#page-20-5) [\[SWS\\_Fee\\_00153\]](#page-20-6) [\[SWS\\_Fee\\_00154\]](#page-20-7)

[\[SWS\\_Fee\\_00037\]](#page-33-3) [\[SWS\\_Fee\\_00075\]](#page-40-3) [\[SWS\\_Fee\\_00092\]](#page-33-4) [\[SWS\\_Fee\\_00160\]](#page-32-5) [\[SWS\\_Fee\\_00165\]](#page-34-4) [\[SWS\\_Fee\\_00192\]](#page-34-5)

[\[SWS\\_Fee\\_00022\]](#page-24-0) [\[SWS\\_Fee\\_00087\]](#page-24-3)

[\[SWS\\_Fee\\_00080\]](#page-29-2) [\[SWS\\_Fee\\_00081\]](#page-29-3) [\[SWS\\_Fee\\_00089\]](#page-28-6) [\[SWS\\_Fee\\_00157\]](#page-32-6)

[\[SWS\\_Fee\\_00094\]](#page-35-5) [\[SWS\\_Fee\\_00166\]](#page-37-3)

[\[SWS\\_Fee\\_00076\]](#page-15-4)

[\[SWS\\_Fee\\_00076\]](#page-15-4)

[\[SWS\\_Fee\\_00024\]](#page-27-4)

[\[SWS\\_Fee\\_00021\]](#page-24-2)

[\[SWS\\_Fee\\_00088\]](#page-26-6)

[\[SWS\\_Fee\\_00159\]](#page-32-4)

[\[SWS\\_Fee\\_00023\]](#page-40-4)

[\[SWS\\_Fee\\_00023\]](#page-40-4)

[\[SWS\\_Fee\\_00006\]](#page-16-1)

[\[SWS\\_Fee\\_00184\]](#page-29-4)

Spreading of write access [\[SWS\\_Fee\\_00102\]](#page-18-2) [\[SWS\\_Fee\\_00103\]](#page-18-3)

4

**Requirement Description Satisfied by**

blocks

logical block

The FEE and EA modules shall allow the configuration of the alignment of the start and end addresses of logical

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

**Table 6.1: Requirements Tracing**

15 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

FFFF shall not be used

a certain alignment

blocks

operations

logical block

operation

<span id="page-14-0"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-4"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-1"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-11"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-9"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-3"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-10"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-5"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-6"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-7"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-15"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-16"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-2"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-13"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-8"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-12"></span>**[SRS\_MemHwAb\_-**

<span id="page-14-14"></span>**[SRS\_MemHwAb\_-**

**14001]**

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

<span id="page-15-0"></span>**7 Functional specification**

<span id="page-15-2"></span>**7.1.1 Addressing scheme and segmentation**

The Flash EEPROM Emulation (FEE) module provides upper layers with a 32bit virtual linear address space and uniform segmentation scheme. This virtual 32bit addresses

• a 16bit block number - allowing a (theoretical) number of 65536 logical blocks

• a 16bit block offset - allowing a (theoretical) block size of 64KByte per block

*Upstream requirements:* [SRS\\_MemHwAb\\_14001,](#page-14-0) [SRS\\_MemHwAb\\_14005](#page-14-1)

The 16bit block number represents a configurable (virtual) paging mechanism. The values for this address alignment can be derived from that of the underlying flash driver and device. This virtual paging shall be configurable via the parameter [FeeVirtual-](#page-53-0)

dThe configuration of the Fee module shall be such that the virtual page size (defined in [FeeVirtualPageSize](#page-53-0)) is an integer multiple of the physical page size, i.e. it is not

*Note: This specification requirement allows the physical start address of a logical block to be calculated rather than making a lookup table necessary for the address mapping.*

*The size of a virtual page is configured to be eight bytes, thus the address alignment is eight bytes. The logical block with block number 1 is placed at physical address x. The logical block with the block number 2 then would be placed at x+8, block number*

dEach configured logical block shall take up an integer multiple of the configured virtual

*The address alignment / virtual paging is configured to be eight bytes by setting the parameter* [FeeVirtualPageSize](#page-53-0) *accordingly. The logical block number 1 is configured to have a size of 32 bytes (see Figure* [7.1](#page-16-2)*). This logical block would use exactly 4 virtual pages. The next logical block thus would get the block number 5, since block*

16 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

page size (see also Chapter configuration parameter [FeeVirtualPageSize](#page-53-0)).c

allowed to configure a smaller virtual page than the actual physical page size.c

<span id="page-15-1"></span>**7.1 General behavior**

shall consist of

[PageSize](#page-53-0).

*Example:*

*Example:*

*3 would be placed at x+16.*

*Upstream requirements:* [SRS\\_MemHwAb\\_14001](#page-14-0)

<span id="page-15-3"></span>**[SWS\_Fee\_00005]**

<span id="page-15-4"></span>**[SWS\_Fee\_00076]**

*numbers 2, 3 and 4 are "blocked" by the first logical block. This second block is configured to have a size of 100 bytes, taking up 13 virtual pages and leaving 4 bytes of the*

<span id="page-16-2"></span>**Figure 7.1: Virtual vs. physical memory layout**

dLogical blocks must not overlap each other and must not be contained within one

dThe block numbers 0x0000 and 0xFFFF shall not be configurable for a logical block.c

17 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

<span id="page-16-0"></span>**[SWS\_Fee\_00071]**

<span id="page-16-1"></span>**[SWS\_Fee\_00006]**

another.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14001](#page-14-0)

*Upstream requirements:* [SRS\\_MemHwAb\\_14026](#page-14-2)

*last page unused. The next available logical block number thus would be 17.*

<span id="page-17-1"></span>**7.1.2 Address calculation**

*Upstream requirements:* [SRS\\_MemHwAb\\_14009](#page-14-3)

*of this module and shall therefore not be standardized.*

redundant copy shall be used for address calculation.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14009](#page-14-3)

NVM\_DATASET\_SELECTION\_BITS*.*

dDepending on the implementation of the FEE module and the exact address format used, the functions of the FEE module shall combine the 16bit block number and 16bit address offset to derive the physical flash address needed for the underlying flash

*Note: The exact address format needed by the underlying flash driver and therefore the mechanism how to derive the physical flash address from the given 16bit block number and 16bit address offset depends on the flash device and the implementation*

dOnly those bits of the 16bit block number, that do not denote a specific dataset or

*Note: Since this information is needed by the NVRAM manager, the number of bits to encode this can be configured for the NVRAM manager with the parameter*

*Dataset information is configured to be encoded in the four LSB's of the 16bit block number (allowing for a maximum of 16 datasets per NVRAM block and a total of 4094 NVRAM blocks). An implementer decides to store all datasets of a NVRAM block directly adjacent and using the length of the block and a pointer to access each dataset. To calculate the start address of the block (the address of the first dataset) she/he uses only the 12 MSB's, to access a specific dataset she/he adds the size of the block*

*multiplied by the dataset index (the four LSB's) to this start address (Figure* [7.2](#page-18-1)*)*.

18 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

<span id="page-17-2"></span>**[SWS\_Fee\_00007]**

<span id="page-17-0"></span>**[SWS\_Fee\_00100]**

*Example:*

driver.c

<span id="page-18-1"></span>**Figure 7.2: Block number and dataset index**

dThe configuration of the FEE module shall define the expected number of erase/write cycles for each logical block in the configuration parameter [FeeNumberOfWriteCy-](#page-56-0)

dIf the underlying flash device or device driver does not provide at least the configured number of erase/write cycles per physical memory cell, the FEE module shall provide mechanisms to spread the write access such that the physical device is not

19 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

*Upstream requirements:* [SRS\\_MemHwAb\\_14002,](#page-14-4) [SRS\\_MemHwAb\\_14012](#page-14-5)

*Upstream requirements:* [SRS\\_MemHwAb\\_14002,](#page-14-4) [SRS\\_MemHwAb\\_14012](#page-14-5)

<span id="page-18-0"></span>**7.1.3 Limitation of erase cycles**

<span id="page-18-2"></span>**[SWS\_Fee\_00102]**

<span id="page-18-3"></span>**[SWS\_Fee\_00103]**

[cles](#page-56-0).c

overstressed. This shall also apply to all management data used internally by the FEE

*The logical block number 1 is configured for an expected 500.000 write cycles, the underlying flash device and device driver are only specified for 100.000 erase cycles. In this case, the FEE module has to provide (at least) five separate memory areas and alternate the access between those areas internally so that each physical memory*

dBlocks containing immediate data have to be written instantaneously, i.e. the FEE module has to ensure that it can write such blocks without the need to erase the corresponding memory area (e.g. by using pre-erased memory) and that the write request

*Note: An ongoing lower priority read / erase / write or compare job shall be canceled by the NVRAM manager before immediate data is written. The FEE module has only*

*Note: A running operation on the hardware (e.g. writing one page or erasing one sector) can usually not be aborted once it has been started. The maximum time of the longest hardware operation thus has to be accepted as delay even for immediate data.*

*Three blocks with 10 bytes each have been configured for immediate data. The FEE module / configuration tool reserves these 30 bytes (plus the implementation specific overhead per block / page if needed) for use by this immediate data only. That is, this*

*Now, the NVRAM manager has requested the FEE module to write a data block of 100 bytes. While this block is being written, a situation occurs that one (or several) of the immediate data blocks need to be written. Therefore the NVRAM manager cancels the ongoing write request and subsequently issues the write request for the (first) block containing immediate data. The cancelation of the ongoing write request is performed synchronously by the FEE module and the underlying flash driver (i.e. the write request for the immediate data) can be started without any further delay. However, before the first bytes of immediate data can be written, the FEE module or rather the underlying flash driver have to wait for the end of an ongoing hardware access from the previous*

*write request (e.g. writing of a page, erasing of a sector, transfer via SPI, ...).*

20 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

is not delayed by currently running module internal management operations.c

*to ensure that this write request can be performed immediately.*

*memory area shall not be used for storage of other data blocks.*

*location is only erased for a maximum of the specified 100.000 cycles.*

<span id="page-19-0"></span>**7.1.4 Handling of "immediate" data**

*Upstream requirements:* [SRS\\_MemHwAb\\_14013](#page-14-6)

module.c

*Example:*

<span id="page-19-1"></span>**[SWS\_Fee\_00009]**

*Example:*

<span id="page-20-2"></span>**7.1.5 Managing block correctness information**

dThe FEE module shall manage for each block the information, whether this block is correct (i.e. "not corrupted") from the point of view of the FEE module or not. This information shall only concern the internal handling of the block, not the block's contents.c

dWhen a block write operation is started, the FEE module shall mark the corresponding

dUpon the successful end of the block write operation, the block shall be marked as

*Note: This internal management information should not be mixed up with the validity information of a block which can be manipulated by using the Fee\_InvalidateBlock service, i.e. the FEE shall be able to distinguish between a corrupted block and a block*

<span id="page-20-0"></span>**[SWS\_Fee\_00195]** dThe Fee shall align internal buffers to the value of [FeeBuffer-](#page-53-1)

<span id="page-20-1"></span>**[SWS\_Fee\_00196]** dThe Fee shall align read request to the value of [FeeMinimum-](#page-51-0)

Section "Error Handling" of the document [\[2\]](#page-10-4) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it

<span id="page-20-8"></span><sup>1</sup>This does not necessarily mean a write operation on the physical device, if there are other means

21 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

*Upstream requirements:* [SRS\\_MemHwAb\\_14014](#page-14-7)

*Upstream requirements:* [SRS\\_MemHwAb\\_14014](#page-14-7)

.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14014](#page-14-7)

*that has been deliberately invalidated by the upper layer.*

<span id="page-20-5"></span>**[SWS\_Fee\_00049]**

<span id="page-20-6"></span>**[SWS\_Fee\_00153]**

block as "corrupted"[1](#page-20-8)

<span id="page-20-7"></span>**[SWS\_Fee\_00154]**

"not corrupted" (again).c

<span id="page-20-3"></span>**7.1.6 Buffer Alignment**

<span id="page-20-4"></span>**7.2 Error Classification**

to detect the consistency of a logical block.

[AlignmentValue](#page-53-1)c

[ReadPageSize](#page-51-0)c

constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

*Upstream requirements:* [SRS\\_BSW\\_00406,](#page-13-1) [SRS\\_BSW\\_00337,](#page-13-2) [SRS\\_BSW\\_00386,](#page-13-3) [SRS\\_BSW\\_-](#page-13-4)

*Type of error Related error code Error value* API service called when module was not initialized FEE\_E\_UNINIT 0x01 API service called with invalid block number FEE\_E\_INVALID\_BLOCK\_NO 0x02 API service called with invalid block offset FEE\_E\_INVALID\_BLOCK\_OFS 0x03 API service called with invalid data pointer FEE\_E\_PARAM\_POINTER 0x04 API service called with invalid length information FEE\_E\_INVALID\_BLOCK\_LEN 0x05

*Type of error Related error code Error value*

22 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

Fee\_Cancel called while no job was pending. FEE\_E\_INVALID\_CANCEL 0x08

<span id="page-21-11"></span><span id="page-21-10"></span><span id="page-21-6"></span>FEE\_E\_BUSY 0x06

<span id="page-21-4"></span>**[SWS\_Fee\_00010] Definiton of development errors in module Fee**

<span id="page-21-9"></span><span id="page-21-8"></span><span id="page-21-7"></span><span id="page-21-5"></span>[00327,](#page-13-4) [SRS\\_BSW\\_00331](#page-13-5)

**[SWS\_Fee\_91002] Definiton of runtime errors in module Fee** d

BSW modules.

d

c

c

the respective subsections below.

<span id="page-21-0"></span>**7.2.1 Development Errors**

<span id="page-21-1"></span>**7.2.2 Runtime Errors**

API service called while module is busy

<span id="page-21-2"></span>**7.2.3 Production Errors**

There are no production errors.

<span id="page-21-3"></span>**7.2.4 Extended Production Errors**

There are no extended production errors.

processing a user request

<span id="page-22-0"></span>**8 API specification**

*Upstream requirements:* [SRS\\_BSW\\_00392](#page-13-6)

*Upstream requirements:* [SRS\\_BSW\\_00392](#page-13-6)

*Upstream requirements:* [SRS\\_BSW\\_00414](#page-13-7)

specific FEE module or hardware platform.c

*Module Header File Imported Type*

MemIf MemIf.h MemIf\_JobResultType

<span id="page-22-5"></span>**[SWS\_Fee\_00188] Definition of datatype Fee\_ConfigType**

<span id="page-22-6"></span>implementation specific *Type* –

*Comment* – *Description* Configuration data structure of the Fee module.

Std Std\_Types.h Std\_ReturnType

<span id="page-22-4"></span>**[SWS\_Fee\_00084] Definition of imported datatypes of module Fee**

MemAcc\_GeneralTypes.h MemAcc\_AddressAreaIdType MemAcc\_GeneralTypes.h MemAcc\_AddressType MemAcc\_GeneralTypes.h MemAcc\_DataType MemAcc\_GeneralTypes.h MemAcc\_JobResultType

MemAcc\_GeneralTypes.h MemAcc\_LengthType

MemIf.h MemIf\_StatusType

Std\_Types.h Std\_VersionInfoType

dThe types mentioned in [\[SWS\\_Fee\\_00084\]](#page-22-4) shall not be changed or extended for a

23 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

<span id="page-22-1"></span>**8.1 Imported types**

d

c

d

c

*Elements*

<span id="page-22-3"></span>**[SWS\_Fee\_00016]**

<span id="page-22-2"></span>**8.2 Type definitions**

*Name* Fee\_ConfigType *Kind* Structure

*Available via* Fee.h

MemAcc

<span id="page-23-2"></span>**8.3 Function definitions**

*Service Name* Fee\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Fee.h

<span id="page-23-1"></span>**[SWS\_Fee\_00168]**

fully finished.c

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-13-8)

)

*Description* Service to initialize the FEE module.

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-13-8)

*running operation of the FEE module.*

*Syntax* void Fee\_Init (

<span id="page-23-4"></span>**[SWS\_Fee\_00085] Definition of API function Fee\_Init**

<span id="page-23-0"></span>[const Fee\\_ConfigType\\*](#page-22-6) ConfigPtr

dIf initialization is finished within [Fee\\_Init](#page-23-0), the function [Fee\\_Init](#page-23-0) shall set the module state from MEMIF\_UNINIT to MEMIF\_IDLE once initialization has been success-

*Note: The FEE module's environment shall not call the function* [Fee\\_Init](#page-23-0) *during a*

24 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

<span id="page-23-3"></span>**8.3.1 Fee\_Init**

d

c

BlockNumber Number of logical block, also denoting start address of that block

E\_NOT\_OK: The requested job has not been accepted by the

in flash memory.

BlockOffset Read address offset inside the block

Length Number of bytes to read

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

dThe function [Fee\\_Read](#page-24-4) shall take the block start address and offset and calculate the

*Note: The address offset and length parameter can take any value within the given types range. This allows reading of an arbitrary number of bytes from an arbitrary start*

dIf the current module status is MEMIF\_IDLE or if the current module status is MEMIF\_BUSY\_INTERNAL, the function [Fee\\_Read](#page-24-4) shall accept the read request, copy the given / computed parameters to module internal variables, initiate a read job, set the FEE module status to MEMIF\_BUSY, set the job result to MEMIF\_JOB\_PENDING

25 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

<span id="page-24-1"></span>**8.3.2 Fee\_Read**

*Service Name* Fee\_Read

*Service ID [hex]* 0x02

*Parameters (inout)* None

*Available via* Fee.h

<span id="page-24-2"></span>**[SWS\_Fee\_00021]**

<span id="page-24-0"></span>**[SWS\_Fee\_00022]**

and return with E\_OK.c

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

d

c

<span id="page-24-3"></span>**[SWS\_Fee\_00087] Definition of API function Fee\_Read**

<span id="page-24-4"></span>uint16 BlockNumber, uint16 BlockOffset, uint8\* DataBufferPtr,

uint16 Length

*Parameters (out)* DataBufferPtr Pointer to data buffer

*Upstream requirements:* [SRS\\_MemHwAb\\_14029](#page-14-8)

*Syntax* Std\_ReturnType Fee\_Read (

)

*Description* Service to initiate a read job.

*Upstream requirements:* [SRS\\_MemHwAb\\_14007](#page-14-9)

*Upstream requirements:* [SRS\\_MemHwAb\\_14029](#page-14-8)

corresponding memory read address.c

*address inside a logical block.*

<span id="page-25-2"></span>**[SWS\_Fee\_00172]**

<span id="page-25-0"></span>**[SWS\_Fee\_00073]**

<span id="page-25-5"></span>**[SWS\_Fee\_00122]**

<span id="page-25-1"></span>**[SWS\_Fee\_00133]**

<span id="page-25-3"></span>**[SWS\_Fee\_00134]**

<span id="page-25-4"></span>**[SWS\_Fee\_00135]**

[BLOCK\\_NO](#page-21-7).c

module's main function.c

*Upstream requirements:* [RS\\_BRF\\_01048](#page-13-9)

*Upstream requirements:* [RS\\_BRF\\_01048](#page-13-9)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-1)

*Upstream requirements:* [RS\\_BRF\\_01048](#page-13-9)

[FEE\\_E\\_BUSY](#page-21-6) and return with E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-10)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-10)

development error [FEE\\_E\\_INVALID\\_BLOCK\\_OFS](#page-21-8).c

shall raise the development error [FEE\\_E\\_UNINIT](#page-21-5).c

[Read](#page-24-4) shall reject the job request and return with E\_NOT\_OK.c

dIf the current module status is MEMIF\_UNINIT or MEMIF\_BUSY, the function [Fee\\_-](#page-24-4)

dThe FEE module shall execute the read operation asynchronously within the FEE

dIf development error detection is enabled for the module: the function [Fee\\_Read](#page-24-4) shall check if the module state is MEMIF\_UNINIT. If this is the case, the function [Fee\\_Read](#page-24-4)

dThe function [Fee\\_Read](#page-24-4) shall check if the module state is MEMIF\_BUSY. If this is the case, the function [Fee\\_Read](#page-24-4) shall reject the read request, raise the runtime error

dIf development error detection is enabled for the module: the function [Fee\\_Read](#page-24-4) shall check that the given block number is valid (i.e. it has been configured). If this is not the case, the function [Fee\\_Read](#page-24-4) shall raise the development error [FEE\\_E\\_INVALID\\_-](#page-21-7)

dIf development error detection is enabled for the module: the function [Fee\\_Read](#page-24-4) shall check that the given block offset is valid (i.e. that it is less than the block length configured for this block). If this is not the case, the function [Fee\\_Read](#page-24-4) shall raise the

26 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

<span id="page-26-4"></span>**[SWS\_Fee\_00136]**

<span id="page-26-5"></span>**[SWS\_Fee\_00137]**

<span id="page-26-2"></span>**[SWS\_Fee\_00162]**

<span id="page-26-3"></span>**[SWS\_Fee\_00187]**

<span id="page-26-1"></span>**8.3.3 Fee\_Write**

*Service Name* Fee\_Write

*Service ID [hex]* 0x03

d

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-10)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-10)

*Upstream requirements:* [RS\\_BRF\\_01048](#page-13-9)

*Upstream requirements:* [RS\\_BRF\\_01076](#page-13-11)

development error [FEE\\_E\\_INVALID\\_BLOCK\\_LEN](#page-21-10).c

change the current module status or job result.c

dIf development error detection is enabled for the module: the function [Fee\\_Read](#page-24-4) shall check that the given data pointer is valid (i.e. that it is not NULL). If this is not the case, the function [Fee\\_Read](#page-24-4) shall raise the development error [FEE\\_E\\_PARAM\\_POINTER](#page-21-9).c

dIf development error detection is enabled for the module: the function [Fee\\_Read](#page-24-4) shall check that the given length information is valid, i.e. that the requested length information plus the block offset do not exceed the block end address (block start address plus configured block length). If this is not the case, the function [Fee\\_Read](#page-24-4) shall raise the

dIf a read request is rejected by the function [Fee\\_Read](#page-24-4), i.e. requirements [\[SWS\\_Fee\\_00122\]](#page-25-5), [\[SWS\\_Fee\\_00133\]](#page-25-1), [\[SWS\\_Fee\\_00134\]](#page-25-3), [\[SWS\\_Fee\\_00135\]](#page-25-4), [\[SWS\\_Fee\\_00136\]](#page-26-4) or [\[SWS\\_Fee\\_00137\]](#page-26-5) apply, the function [Fee\\_Read](#page-24-4) shall not

dThe function [Fee\\_Read](#page-24-4) shall call the function MemAcc\_BlankCheck to determine in advance whether a given memory area can be read without encountering e.g. ECC

5

27 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

errors due to trying to read erased but not programmed flash cells.c

<span id="page-26-6"></span>**[SWS\_Fee\_00088] Definition of API function Fee\_Write**

<span id="page-26-0"></span>uint16 BlockNumber, const uint8\* DataBufferPtr

*Upstream requirements:* [SRS\\_MemHwAb\\_14010](#page-14-10)

*Syntax* Std\_ReturnType Fee\_Write (

)

E\_NOT\_OK: The requested job has not been accepted by the

4

DataBufferPtr Pointer to data buffer

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

dThe function [Fee\\_Write](#page-26-0) shall take the block start address and calculate the corresponding memory write address. The block address offset shall be fixed to zero.c

dIf the current module status is MEMIF\_IDLE or if the current module status is MEMIF\_BUSY\_INTERNAL, the function [Fee\\_Write](#page-26-0) shall accept the write request, copy the given / computed parameters to module internal variables, initiate a write job, set the FEE module status to MEMIF\_BUSY, set the job result to MEMIF\_JOB\_-

dIf the current module status is MEMIF\_UNINIT or MEMIF\_BUSY, the function [Fee\\_-](#page-26-0)

dThe FEE module shall execute the write operation asynchronously within the FEE

dIf development error detection is enabled for the module: the function [Fee\\_Write](#page-26-0) shall check if the module state is MEMIF\_UNINIT. If this is the case, the function

28 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

[Write](#page-26-0) shall reject the job request and return with E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14010,](#page-14-10) [RS\\_BRF\\_01048](#page-13-9)

[Fee\\_Write](#page-26-0) shall raise the development error [FEE\\_E\\_UNINIT](#page-21-5).c

in EEPROM.

BlockNumber Number of logical block, also denoting start address of that block

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Description* Service to initiate a write job.

*Upstream requirements:* [SRS\\_MemHwAb\\_14006](#page-14-11)

*Upstream requirements:* [SRS\\_MemHwAb\\_14010](#page-14-10)

PENDING and return with E\_OK.c

*Upstream requirements:* [RS\\_BRF\\_01048](#page-13-9)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-1)

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fee.h

<span id="page-27-4"></span>**[SWS\_Fee\_00024]**

<span id="page-27-0"></span>**[SWS\_Fee\_00025]**

<span id="page-27-1"></span>**[SWS\_Fee\_00174]**

<span id="page-27-2"></span>**[SWS\_Fee\_00026]**

<span id="page-27-3"></span>**[SWS\_Fee\_00123]**

module's main function.c

*Parameters (in)*

c

<span id="page-28-2"></span>**[SWS\_Fee\_00144]**

<span id="page-28-4"></span>**[SWS\_Fee\_00138]**

[INVALID\\_BLOCK\\_NO](#page-21-7).c

<span id="page-28-5"></span>**[SWS\_Fee\_00139]**

<span id="page-28-3"></span>**[SWS\_Fee\_00163]**

<span id="page-28-1"></span>**8.3.4 Fee\_Cancel**

*Service Name* Fee\_Cancel

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x04

*Syntax* void Fee\_Cancel (

d

[POINTER](#page-21-9).c

*Upstream requirements:* [RS\\_BRF\\_01048](#page-13-9)

[FEE\\_E\\_BUSY](#page-21-6) and return with E\_NOT\_OK.c

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-10)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-10)

*Upstream requirements:* [RS\\_BRF\\_01048](#page-13-9)

<span id="page-28-6"></span>**[SWS\_Fee\_00089] Definition of API function Fee\_Cancel**

*Upstream requirements:* [SRS\\_MemHwAb\\_14031](#page-14-12)

<span id="page-28-0"></span>void )

dThe function [Fee\\_Write](#page-26-0) shall check if the module state is MEMIF\_BUSY. If this is the case, the function [Fee\\_Write](#page-26-0) shall reject the write request, raise the runtime error

dIf development error detection is enabled for the module: the function [Fee\\_Write](#page-26-0) shall check that the given block number is valid (i.e. it has been configured). If this is not the case, the function [Fee\\_Write](#page-26-0) shall raise the development error [FEE\\_E\\_-](#page-21-7)

dIf development error detection is enabled for the module: the function [Fee\\_Write](#page-26-0) shall check that the given data pointer is valid (i.e. that it is not NULL). If this is not the case, the function [Fee\\_Write](#page-26-0) shall raise the development error [FEE\\_E\\_PARAM\\_-](#page-21-9)

dIf a write request is rejected by the function [Fee\\_Write](#page-26-0), i.e. requirements [\[SWS\\_Fee\\_00123\]](#page-27-3), [\[SWS\\_Fee\\_00144\]](#page-28-2), [\[SWS\\_Fee\\_00138\]](#page-28-4) or [\[SWS\\_Fee\\_00139\]](#page-28-5) apply, the function [Fee\\_Write](#page-26-0) shall not change the current module status or job result.c

5

29 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

4

dIf development error detection is enabled for the module: the function [Fee\\_Cancel](#page-28-0) shall check if the module state is MEMIF\_UNINIT. If this is the case the function

dIf the current module status is MEMIF\_BUSY (i.e. the request to cancel a pending job is accepted by the function [Fee\\_Cancel](#page-28-0)), the function [Fee\\_Cancel](#page-28-0) shall call the

dIf the current module status is MEMIF\_BUSY (i.e. the request to cancel a pending job is accepted by the function [Fee\\_Cancel](#page-28-0)), the function [Fee\\_Cancel](#page-28-0) shall reset the FEE module's internal variables to make the module ready for a new job request from

dIf the current module status is not MEMIF\_BUSY (i.e. the request to cancel a pending job is rejected by the function [Fee\\_Cancel](#page-28-0)), the function [Fee\\_Cancel](#page-28-0) shall not

dIf the current module status is not MEMIF\_BUSY (i.e. there is no job to cancel and therefore the request to cancel a pending job is rejected by the function [Fee\\_Cancel](#page-28-0)), the function [Fee\\_Cancel](#page-28-0) shall raise the runtime error [FEE\\_E\\_INVALID\\_CANCEL](#page-21-11).c

30 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

*Description* Service to call the cancel function of the underlying flash driver.

[Fee\\_Cancel](#page-28-0) shall raise the development error [FEE\\_E\\_UNINIT](#page-21-5).c

the upper layer, i.e. it shall set the module status to MEMIF\_IDLE.c

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Fee.h

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-1)

*Upstream requirements:* [SRS\\_MemHwAb\\_14031](#page-14-12)

cancel function of the underlying flash driver.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14031](#page-14-12)

*Upstream requirements:* [RS\\_BRF\\_01048](#page-13-9)

change the current module status or job result.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14031](#page-14-12)

<span id="page-29-1"></span>**[SWS\_Fee\_00124]**

<span id="page-29-2"></span>**[SWS\_Fee\_00080]**

<span id="page-29-3"></span>**[SWS\_Fee\_00081]**

<span id="page-29-0"></span>**[SWS\_Fee\_00164]**

<span id="page-29-4"></span>**[SWS\_Fee\_00184]**

c

<span id="page-30-0"></span>**8.3.5 Fee\_GetStatus**

d

c

tion.c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-1)

*Description* Service to return the status.

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-1)

*Upstream requirements:* [RS\\_BRF\\_01048](#page-13-9)

*Upstream requirements:* [RS\\_BRF\\_01048](#page-13-9)

a request from the upper layer.c

*Syntax* MemIf\_StatusType Fee\_GetStatus ( void )

*Service Name* Fee\_GetStatus

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x05

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* Fee.h

<span id="page-30-3"></span>**[SWS\_Fee\_00034]**

(yet) been initialized.c

<span id="page-30-1"></span>**[SWS\_Fee\_00128]**

<span id="page-30-2"></span>**[SWS\_Fee\_00129]**

<span id="page-30-4"></span>**[SWS\_Fee\_00090] Definition of API function Fee\_GetStatus**

*Return value* MemIf\_StatusType MEMIF\_UNINIT: The FEE module has not been initialized.

dThe function [Fee\\_GetStatus](#page-30-5) shall return MEMIF\_UNINIT if the module has not

dThe function [Fee\\_GetStatus](#page-30-5) shall return MEMIF\_IDLE if the module is neither processing a request from the upper layer nor is it doing an internal management opera-

dThe function [Fee\\_GetStatus](#page-30-5) shall return MEMIF\_BUSY if it is currently processing

31 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

<span id="page-30-5"></span>MEMIF\_IDLE: The FEE module is currently idle. MEMIF\_BUSY: The FEE module is currently busy.

management operations.

MEMIF\_BUSY\_INTERNAL: The FEE module is busy with internal

MEMIF\_JOB\_PENDING: The last job is waiting for execution or

MEMIF\_JOB\_FAILED: The last job has not been finished

MEMIF\_BLOCK\_INCONSISTENT: The requested block is

MEMIF\_BLOCK\_INVALID: The requested block has been invalidated, the requested read operation can not be performed.

inconsistent, it may contain corrupted data.

MEMIF\_JOB\_CANCELED: The last job has been canceled (which

<span id="page-31-2"></span>**[SWS\_Fee\_00074]**

*least temporarily - busy.*

<span id="page-31-0"></span>**8.3.6 Fee\_GetJobResult**

d

c

*Upstream requirements:* [RS\\_BRF\\_01048](#page-13-9)

*Upstream requirements:* [RS\\_BRF\\_01048](#page-13-9)

*Service Name* Fee\_GetJobResult

*Service ID [hex]* 0x06

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Available via* Fee.h

been finished successfully.c

*Upstream requirements:* [RS\\_BRF\\_01048](#page-13-9)

<span id="page-31-1"></span>**[SWS\_Fee\_00035]**

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

management operation is currently ongoing.c

dThe function [Fee\\_GetStatus](#page-30-5) shall return MEMIF\_BUSY\_INTERNAL, if an internal

*Note: Internal management operation may e.g. be a re-organization of the used flash memory (garbage collection). This may imply that the underlying device driver is - at*

*Return value* MemIf\_JobResultType MEMIF\_JOB\_OK: The last job has been finished successfully.

*Description* Service to query the result of the last accepted job issued by the upper layer software.

dThe function [Fee\\_GetJobResult](#page-31-4) shall return MEMIF\_JOB\_OK if the last job has

32 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

currently being executed.

successfully (it failed).

means it failed).

<span id="page-31-3"></span>**[SWS\_Fee\_00091] Definition of API function Fee\_GetJobResult**

*Syntax* MemIf\_JobResultType Fee\_GetJobResult (

<span id="page-31-4"></span>void )

<span id="page-32-1"></span>**[SWS\_Fee\_00156]**

<span id="page-32-6"></span>**[SWS\_Fee\_00157]**

<span id="page-32-2"></span>**[SWS\_Fee\_00158]**

<span id="page-32-4"></span>**[SWS\_Fee\_00159]**

<span id="page-32-5"></span>**[SWS\_Fee\_00160]**

<span id="page-32-0"></span>**[SWS\_Fee\_00155]**

<span id="page-32-3"></span>**[SWS\_Fee\_00125]**

has failed.c

*Upstream requirements:* [RS\\_BRF\\_01048](#page-13-9)

*Upstream requirements:* [SRS\\_MemHwAb\\_14031](#page-14-12)

*Upstream requirements:* [SRS\\_MemHwAb\\_14014](#page-14-7)

requested block is found to be inconsistent.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14028](#page-14-13)

*Upstream requirements:* [RS\\_BRF\\_01048](#page-13-9)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-1)

shall not alter the job result.c

quested block has been invalidated by the upper layer.c

has been canceled by the upper layer.c

*Upstream requirements:* [RS\\_BRF\\_01048](#page-13-9)

dThe function [Fee\\_GetJobResult](#page-31-4) shall return MEMIF\_JOB\_PENDING if the re-

dThe function [Fee\\_GetJobResult](#page-31-4) shall return MEMIF\_JOB\_CANCELED if the last job

dThe function [Fee\\_GetJobResult](#page-31-4) shall return MEMIF\_JOB\_FAILED if the last job

dThe function [Fee\\_GetJobResult](#page-31-4) shall return MEMIF\_BLOCK\_INCONSISTENT if the

dThe function [Fee\\_GetJobResult](#page-31-4) shall return MEMIF\_BLOCK\_INVALID if the re-

dOnly those jobs which have been requested directly by the upper layer shall have influence on the job result returned by the function [Fee\\_GetJobResult](#page-31-4). I.e. jobs which are issued by the FEE module itself in the course of internal management operations

dIf development error detection is enabled for the module: the function [Fee\\_GetJo](#page-31-4)[bResult](#page-31-4) shall check if the module state is MEMIF\_UNINIT. If this is the case, the function [Fee\\_GetJobResult](#page-31-4) shall raise the development error [FEE\\_E\\_UNINIT](#page-21-5).c

33 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

The management of block inconsistency is specified in chapter [7.1.5.](#page-20-2)

quested job is still waiting for execution or is currently being executed.c

E\_NOT\_OK: The requested job has not been accepted by the

<span id="page-33-1"></span>**8.3.7 Fee\_InvalidateBlock**

d

c

*Upstream requirements:* [SRS\\_MemHwAb\\_14028](#page-14-13)

)

*Description* Service to invalidate a logical block.

*Upstream requirements:* [SRS\\_MemHwAb\\_14009](#page-14-3)

*Upstream requirements:* [SRS\\_MemHwAb\\_14028](#page-14-13)

ing some module internal management information accordingly.c

corresponding memory block address.c

*Syntax* Std\_ReturnType Fee\_InvalidateBlock (

<span id="page-33-0"></span>uint16 BlockNumber

*Service Name* Fee\_InvalidateBlock

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fee.h

<span id="page-33-2"></span>**[SWS\_Fee\_00036]**

<span id="page-33-3"></span>**[SWS\_Fee\_00037]**

*specification.*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

<span id="page-33-4"></span>**[SWS\_Fee\_00092] Definition of API function Fee\_InvalidateBlock**

*Parameters (in)* BlockNumber Number of logical block, also denoting start address of that block

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

dThe function [Fee\\_InvalidateBlock](#page-33-0) shall take the block number and calculate the

dThe function [Fee\\_InvalidateBlock](#page-33-0) shall invalidate the requested block [Block-](#page-33-5)[Number](#page-33-5) by calling the erase function of the underlying device driver and / or by chang-

*Note: How exactly the requested block is invalidated depends on the module's implementation and will not be further detailed in this specification. The internal management information has to be stored in NV memory since it has to be resistant against resets. What this information is and how it is stored will not be further detailed in this*

34 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

<span id="page-33-5"></span>in flash memory.

<span id="page-34-3"></span>**[SWS\_Fee\_00126]**

<span id="page-34-0"></span>**[SWS\_Fee\_00145]**

<span id="page-34-5"></span>**[SWS\_Fee\_00192]**

<span id="page-34-1"></span>**[SWS\_Fee\_00193]**

<span id="page-34-2"></span>**[SWS\_Fee\_00140]**

<span id="page-34-4"></span>**[SWS\_Fee\_00165]**

result.c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-1)

*Upstream requirements:* [RS\\_BRF\\_01048](#page-13-9)

*Upstream requirements:* [SRS\\_MemHwAb\\_14028](#page-14-13)

finished the internal management operation.c

*Upstream requirements:* [RS\\_BRF\\_01812](#page-13-12)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-10)

development error [FEE\\_E\\_INVALID\\_BLOCK\\_NO](#page-21-7).c

*Upstream requirements:* [SRS\\_MemHwAb\\_14028](#page-14-13)

the FEE module's main function.c

dIf development error detection is enabled for the module: the function [Fee\\_Invali](#page-33-0)[dateBlock](#page-33-0) shall check if the module status is MEMIF\_UNINIT. If this is the case, the function [Fee\\_InvalidateBlock](#page-33-0) shall raise the development error [FEE\\_E\\_UNINIT](#page-21-5).c

dThe function [Fee\\_InvalidateBlock](#page-33-0) shall check if the module status is MEMIF\_- BUSY. If this is the case, the function [Fee\\_InvalidateBlock](#page-33-0) shall reject the request,

dThe function [Fee\\_InvalidateBlock](#page-33-0) shall check if the module state is MEMIF\_- IDLE or MEMIF\_BUSY\_INTERNAL. If this is the case the module shall accept the invalidation request and shall return E\_OK to the caller. The block invalidation shall be executed asynchronously in the module's main function as soon as the module has

dThe FEE module shall execute the block invalidation request asynchronously within

dIf development error detection is enabled for the module: the function [Fee\\_Inval](#page-33-0)[idateBlock](#page-33-0) shall check that the given block number is valid (i.e. it has been configured). If this is not the case, the function [Fee\\_InvalidateBlock](#page-33-0) shall raise the

dIf an invalidation request is rejected by the function [Fee\\_InvalidateBlock](#page-33-0), i.e. requirements [\[SWS\\_Fee\\_00126\]](#page-34-3), [\[SWS\\_Fee\\_00140\]](#page-34-2) or [\[SWS\\_Fee\\_00145\]](#page-34-0) apply, the function [Fee\\_InvalidateBlock](#page-33-0) shall not change the current module status or job

35 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

raise the runtime error [FEE\\_E\\_BUSY](#page-21-6) and return with E\_NOT\_OK.c

<span id="page-35-1"></span>**8.3.8 Fee\_GetVersionInfo**

d

c

d

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-13-13)

*Syntax* void Fee\_GetVersionInfo (

)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-10)

error [FEE\\_E\\_PARAM\\_POINTER](#page-21-9).c

<span id="page-35-2"></span>**8.3.9 Fee\_EraseImmediateBlock**

*Upstream requirements:* [SRS\\_MemHwAb\\_14032](#page-14-14)

*Syntax* Std\_ReturnType Fee\_EraseImmediateBlock ( uint16 BlockNumber

*Service Name* Fee\_EraseImmediateBlock

*Service ID [hex]* 0x09

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

)

*Service Name* Fee\_GetVersionInfo

*Service ID [hex]* 0x08

*Return value* None

*Available via* Fee.h

<span id="page-35-3"></span>**[SWS\_Fee\_00147]**

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-35-4"></span>**[SWS\_Fee\_00093] Definition of API function Fee\_GetVersionInfo**

<span id="page-35-6"></span>Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out)* VersionInfoPtr Pointer to standard version information structure.

dIf development error detection is enabled for the module: the function [Fee\\_GetVer](#page-35-6)[sionInfo](#page-35-6) shall check that the given data pointer is valid (i.e. that it is not NULL). If this is not the case, the function [Fee\\_GetVersionInfo](#page-35-6) shall raise the development

<span id="page-35-5"></span>**[SWS\_Fee\_00094] Definition of API function Fee\_EraseImmediateBlock**

<span id="page-35-0"></span>5

36 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

*Description* Service to return the version information of the FEE module.

E\_NOT\_OK: The requested job has not been accepted by the

4 *Parameters (in)* BlockNumber Number of logical block, also denoting start address of that block in EEPROM.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

*Note: The function* [Fee\\_EraseImmediateBlock](#page-35-0) *shall only be called by e.g. diagnostic or similar system service to pre-erase the area for immediate data if necessary.*

dThe function [Fee\\_EraseImmediateBlock](#page-35-0) shall take the block number and calcu-

dThe function [Fee\\_EraseImmediateBlock](#page-35-0) shall ensure that the FEE module can write immediate data. Whether this involves physically erasing a memory area and therefore calling the erase function of the underlying driver depends on the implemen-

dIf development error detection is enabled for the module: the function [Fee\\_Era](#page-35-0)[seImmediateBlock](#page-35-0) shall check if the module state is MEMIF\_UNINIT. If this is the case, the function [Fee\\_EraseImmediateBlock](#page-35-0) shall raise the development error

dThe function [Fee\\_EraseImmediateBlock](#page-35-0) shall check if the module state is MEMIF\_BUSY. If this is the case, the function [Fee\\_EraseImmediateBlock](#page-35-0) shall reject the erase request, raise the runtime error [FEE\\_E\\_BUSY](#page-21-6) and return with E\_NOT\_-

37 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fee.h

<span id="page-36-2"></span>**[SWS\_Fee\_00066]**

<span id="page-36-3"></span>**[SWS\_Fee\_00067]**

tation of the module.c

<span id="page-36-1"></span>**[SWS\_Fee\_00127]**

[FEE\\_E\\_UNINIT](#page-21-5).c

<span id="page-36-0"></span>**[SWS\_Fee\_00146]**

OK.c

c

*Description* Service to erase a logical block.

*Upstream requirements:* [SRS\\_MemHwAb\\_14009](#page-14-3)

late the corresponding memory block address.c

*Upstream requirements:* [SRS\\_MemHwAb\\_14013](#page-14-6)

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-13-1)

*Upstream requirements:* [RS\\_BRF\\_01048](#page-13-9)

<span id="page-37-1"></span>**[SWS\_Fee\_00068]**

[BLOCK\\_NO](#page-21-7).c

<span id="page-37-2"></span>**[SWS\_Fee\_00141]**

<span id="page-37-3"></span>**[SWS\_Fee\_00166]**

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-10)

*Upstream requirements:* [SRS\\_BSW\\_00323](#page-13-10)

*Upstream requirements:* [SRS\\_MemHwAb\\_14032](#page-14-14)

the current module status or job result.c

<span id="page-37-0"></span>**8.4 Callback notifications**

raise the development error [FEE\\_E\\_INVALID\\_BLOCK\\_NO](#page-21-7).c

dIf development error detection is enabled for the module: the function [Fee\\_Era](#page-35-0)[seImmediateBlock](#page-35-0) shall check whether the addressed logical block is configured as containing immediate data ([FeeImmediateData](#page-55-2) == TRUE). If not, the function [Fee\\_EraseImmediateBlock](#page-35-0) shall raise the development error [FEE\\_E\\_INVALID\\_-](#page-21-7)

dIf development error detection is enabled for the module: the function [Fee\\_Era](#page-35-0)[seImmediateBlock](#page-35-0) shall check that the given block number is valid (i.e. it has been configured). If this is not the case, the function [Fee\\_EraseImmediateBlock](#page-35-0) shall

dIf a erase request is rejected by the function [Fee\\_EraseImmediateBlock](#page-35-0), i.e. requirements [\[SWS\\_Fee\\_00068\]](#page-37-1), [\[SWS\\_Fee\\_00127\]](#page-36-1), [\[SWS\\_Fee\\_00141\]](#page-37-2) or [\[SWS\\_Fee\\_00146\]](#page-36-0) apply, the function [Fee\\_EraseImmediateBlock](#page-35-0) shall not change

This chapter lists all functions provided by the Fee module to lower layer modules.

*configuration of the involved modules meets those requirements.*

*Note: Depending on the implementation of the modules making up the NV memory stack, callback routines provided by the FEE module may be called on interrupt level. The implementation of the FEE module therefore has to make sure that the runtime of those routines is reasonably short, i.e. since callbacks may be propagated upward through several software layers. Whether callback routines are allowable / feasible on interrupt level depends on the project specific needs (reaction time) and limitations (runtime in interrupt context). Therefore, system design has to make sure that the*

38 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

<span id="page-38-1"></span>**8.4.1 Fee\_JobEndNotification**

d

c

*Upstream requirements:* [RS\\_BRF\\_01064](#page-13-14)

<span id="page-38-5"></span>*Service Name* Fee\_JobEndNotification

*Service ID [hex]* 0x10

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Fee.h

<span id="page-38-2"></span>**[SWS\_Fee\_00052]**

<span id="page-38-4"></span>**[SWS\_Fee\_00142]**

<span id="page-38-0"></span>**[SWS\_Fee\_00194]**

untouched.c

layer module if configured.c

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Fee\_JobEndNotification ( void )

port the successful end of an asynchronous operation.

*Upstream requirements:* [RS\\_BRF\\_01064](#page-13-14)

*Upstream requirements:* [RS\\_BRF\\_01064](#page-13-14)

*Upstream requirements:* [RS\\_BRF\\_01064](#page-13-14)

routine of the upper layer module if configured.c

<span id="page-38-3"></span>**[SWS\_Fee\_00095] Definition of callback function Fee\_JobEndNotification**

*Description* Service to report to this module the successful end of an asynchronous operation.

The underlying flash driver shall call the function [Fee\\_JobEndNotification](#page-38-5) to re-

dThe function [Fee\\_JobEndNotification](#page-38-5) shall perform any necessary block management operations and subsequently call the job end notification routine of the upper

dIf the job result is currently MEMIF\_JOB\_PENDING, the function [Fee\\_JobEndNoti](#page-38-5)[fication](#page-38-5) shall set the job result to MEMIF\_JOB\_OK, else it shall leave the job result

dThe function [Fee\\_JobEndNotification](#page-38-5) shall perform any necessary block management and error handling operations and subsequently call the job error notification

39 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

Note: The function [Fee\\_JobEndNotification](#page-38-5) shall be callable on interrupt level.

These functions are directly called by the Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non re-

<span id="page-39-4"></span>**[SWS\_Fee\_00097] Definition of scheduled function Fee\_MainFunction**

*Description* Service to handle the requested read / write / erase jobs and the internal management

dIf the module initialization (started in the function [Fee\\_Init](#page-23-0)) is completed in the module's main function, the function [Fee\\_MainFunction](#page-39-5) shall set the module status from MEMIF\_UNINIT to MEMIF\_IDLE once initialization of the module has been success-

dThe function [Fee\\_MainFunction](#page-39-5) shall asynchronously handle the read / write / erase / invalidate jobs requested by the upper layer and internal management oper-

40 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

<span id="page-39-1"></span>**8.5 Scheduled functions**

<span id="page-39-2"></span>**8.5.1 Fee\_MainFunction**

*Upstream requirements:* [RS\\_BRF\\_01048](#page-13-9)

*Syntax* void Fee\_MainFunction ( void )

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-13-8)

*Upstream requirements:* [RS\\_BRF\\_01048](#page-13-9)

<span id="page-39-5"></span>operations.

*Service Name* Fee\_MainFunction

*Service ID [hex]* 0x12

<span id="page-39-0"></span>**[SWS\_Fee\_00169]**

fully finished.c

ations.c

<span id="page-39-3"></span>**[SWS\_Fee\_00057]**

*Available via* SchM\_Fee.h

entrant.

d

c

been configured then this callout shall be called.

the address area referenced by the addressAreaId. Cancelling affects only jobs in pending state. For any other states, the request will be ignored.

<span id="page-40-3"></span>**[SWS\_Fee\_00075]**

<span id="page-40-4"></span>**[SWS\_Fee\_00023]**

of the upper layer if configured.c

<span id="page-40-1"></span>**8.6 Expected interfaces**

<span id="page-40-2"></span>**8.6.1 Mandatory Interfaces**

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-13-15)

the module.

d

*Upstream requirements:* [RS\\_BRF\\_01048,](#page-13-9) [SRS\\_MemHwAb\\_14028](#page-14-13)

cation routine of the upper layer if configured.c

[14016](#page-14-16)

dThe function [Fee\\_MainFunction](#page-39-5) shall check, whether the block requested for reading has been invalidated by the upper layer module. If so, the function [Fee\\_Main-](#page-39-5)[Function](#page-39-5) shall set the job result to MEMIF\_BLOCK\_INVALID and call the error notifi-

*Upstream requirements:* [SRS\\_MemHwAb\\_14014,](#page-14-7) [SRS\\_MemHwAb\\_14015,](#page-14-15) [SRS\\_MemHwAb\\_-](#page-14-16)

dThe function [Fee\\_MainFunction](#page-39-5) shall check the consistency of the logical block being read before notifying the caller. If an inconsistency of the read data is detected or if the requested block can't be found, the function [Fee\\_MainFunction](#page-39-5) shall set the job result to MEMIF\_BLOCK\_INCONSISTENT and call the error notification routine

This chapter defines all interfaces which are required to fulfill the core functionality of

<span id="page-40-0"></span>**[SWS\_Fee\_00105] Definition of mandatory interfaces required by module Fee**

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

MemAcc\_Cancel MemAcc.h Triggers a cancel operation of the pending job for

5

41 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

Note: In this case, the upper layer must not use the contents of the data buffer.

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

memory content of the provided address area. The job terminates, if all bytes matched or a difference was detected. The result of this service can be retrieved using the MemAcc\_GetJobResult() API. If the compare operation determined a mismatch, the result code is MEMACC\_INCONSISTENT.

Triggers an erase job of the given area defined by targetAddress and length. The result of this service can be retrieved using the Mem\_GetJobResult API. If the erase operation was successful, the result of the job is MEM\_JOB\_OK. If the erase operation failed, e.g. due to a hardware issue, the result of the

address into the referenced destination data buffer. The result of this service can be retrieved using the MemAcc\_GetJobResult API. If the read operation was successful, the result of the job is MEMACC\_ OK. If the read operation failed, the result of the job is either MEMACC\_FAILED in case of a general error or MEMACC\_ECC\_CORRECTED/MEMACC\_ ECC\_UNCORRECTED in case of a correctable/

provided address area with given address and length. The result of this service can be retrieved using the MemAcc\_GetJobResult API. If the write operation was successful, the job result is MEMACC\_OK. If there was an issue writing the

data, the result is MEMACC\_FAILED.

job is MEM\_JOB\_FAILED.

uncorrectable ECC error.

area referenced by addressAreaId.

4

MemAcc\_Compare MemAcc.h Triggers a job to compare the passed data to the

MemAcc\_GetJobResult MemAcc.h Returns the consolidated job result of the address

MemAcc\_Read MemAcc.h Triggers a read job to copy data from the source

MemAcc\_Write MemAcc.h Triggers a write job to store the passed data to the

This chapter defines all interfaces which are required to fulfill an optional functionality

42 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

MemAcc\_Erase MemAcc.h Triggers an erase job of the given area.

*API Function Header File Description*

c

<span id="page-41-0"></span>**8.6.2 Optional Interfaces**

of the module.

erased and writeable. The result of this service can be retrieved using the MemAcc\_GetJobResult API. If the address area defined by targetAddress and length is blank, the result is MEMACC\_OK, otherwise the result is MEMACC\_INCONSISTENT.

<span id="page-42-2"></span>**[SWS\_Fee\_00104] Definition of optional interfaces requested by module Fee**

MemAcc\_BlankCheck MemAcc.h Checks if the passed address space is blank, i.e.

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

*Note: Depending on the implementation of the modules making up the NV memory stack, callback routines invoked by the FEE module may be called on interrupt level. The implementor of the module providing these routines therefore has to make sure that their runtime is reasonably short, i.e. since callbacks may be propagated upward through several software layers. Whether callback routines are allowable / feasible on interrupt level depends on the project specific needs (reaction time) and limitations (runtime in interrupt context). Therefore system design has to make sure that the*

dThe FEE module shall call the function defined in the configuration parameter [FeeN](#page-51-1)[vmJobEndNotification](#page-51-1) upon successful end of an asynchronous operation and

The function defined in the configuration parameter [FeeNvmJobEndNotification](#page-51-1)

43 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

• Erase job for immediate data finished & OK (see [\[SWS\\_Fee\\_00067\]](#page-36-3))

*configuration of the involved modules meets those requirements.*

after performing all necessary internal management operations:

• Write job finished & OK & block marked as valid

• Invalidation of memory block finished & OK

Det\_ReportError Det.h Service to report development errors.

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-13-15)

<span id="page-42-0"></span>**8.6.3 Configurable interfaces**

<span id="page-42-1"></span>**[SWS\_Fee\_00055]**

c

are not fixed because they are configurable.

*Upstream requirements:* [RS\\_BRF\\_01064](#page-13-14)

• Read job finished & OK

shall be callable on interrupt level.

*API Function Header File Description*

d

c

<span id="page-43-0"></span>**[SWS\_Fee\_00056]**

c

*Upstream requirements:* [RS\\_BRF\\_01064](#page-13-14)

shall be callable on interrupt level.

dThe FEE module shall call the function defined in the configuration parameter [FeeN](#page-51-1)[vmJobEndNotification](#page-51-1) upon failure of an asynchronous operation and after per-

forming all necessary internal management and error handling operations:

• Erase job for immediate data finished & failed (see [\[SWS\\_Fee\\_00067\]](#page-36-3))

The function defined in the configuration parameter [FeeNvmJobEndNotification](#page-51-1)

44 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

• Read job finished & failed (e.g. block invalid or inconsistent)

• Write job finished & failed & block marked as invalid

• Invalidation of memory block finished & failed

Note: For a vendor specific library, the following sequence diagrams are valid only insofar as they show the relation to the calling modules (Ecu\_StateManager[\[3\]](#page-10-5) and memory abstraction interface[\[4\]](#page-10-6)). The calling relations from a memory abstraction module to an

The following figure shows the call sequence for the [Fee\\_Init](#page-23-0) routine. It is different from that of all other services of this module as it is not called by the NVRAM manager

Fee\_MainFunction()

Fee\_MainFunction()

Fee\_MainFunction()

Fee\_MainFunction()

**Figure 9.1: Sequence diagram of [Fee\\_Init](#page-23-0)**

45 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

«module» Fee

> --

 

-

-

 --

 !"#\$"%

 --

 --

 --

 !"#\$"%

 --

 

 -

 -

 -

 

 -&-&

 - 

underlying driver are not relevant / binding for a vendor specific library.

«module» SchM

Fee\_Init()

Fee\_Init(const Fee\_ConfigType\*)

Fee\_Init(const Fee\_ConfigType\*)

Fee\_Init()

and not called via the memory abstraction interface.

<span id="page-44-0"></span>**9 Sequence diagrams**

<span id="page-44-1"></span>**9.1 Fee\_Init**

alt

«module» EcuM

[synchronous initialization]

[asynchronous initialization]

loop

«module» MemAcc

MemAcc\_Write(Std\_ReturnType, MemAcc\_AddressAreaIdType, MemAcc\_AddressType, const MemAcc\_DataType\*, MemAcc\_LengthType)

The following figure shows exemplarily the call sequence for the [Fee\\_Write](#page-26-0) service. This sequence diagram also applies to the other asynchronous services of this module.

> «module» Fee

Fee\_Write(Std\_ReturnType, uint16, const uint8\*)

Fee\_JobEndNotification()

Fee\_JobEndNotification()

MemAcc\_Write()

loop MemAcc\_MainFunction Mem\_Write(Std\_ReturnType,

MemAcc\_MainFunction()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

**Figure 9.2: Sequence diagram of [Fee\\_Write](#page-26-0)**

The following figure shows as an example the call sequence for a canceled [Fee\\_-](#page-26-0) [Write](#page-26-0) service and a subsequent new [Fee\\_Write](#page-26-0) request. This sequence diagram shows that [Fee\\_Cancel](#page-28-0) is asynchronous w.r.t. the underlying hardware while itself

46 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

Fee\_Write()

«module» MemIf

NvM\_JobEndNotification()

NvM\_JobEndNotification()

<span id="page-45-0"></span>**9.2 Fee\_Write**

BSW Task (OS task or cyclic call)

MemIf\_Write()

<span id="page-45-1"></span>**9.3 Fee\_Cancel**

being synchronous.

MemIf\_Write(Std\_ReturnType, uint16, uint16, const uint8\*)

«module» NvM

AUTOSAR CP R24-11

Mem\_InstanceIdType, Mem\_AddressType, const Mem\_DataType\*, Mem\_LengthType)

Mem\_GetJobResult(Mem\_JobResultType,

Mem\_MainFunction()

Mem\_MainFunction()

Mem\_Write()

Mem\_GetJobResult()

Mem\_InstanceIdType)

«module» Mem

Mem\_Write(Std\_ReturnType, Mem\_InstanceIdType, Mem\_AddressType, const Mem\_DataType\*, Mem\_LengthType)

«module» Mem

-

-

Mem\_GetJobResult(Mem\_JobResultType,

Mem\_InstanceIdType)

Mem\_MainFunction()

Mem\_Write()

Mem\_MainFunction()

Mem\_GetJobResult()

-

-  - 

 

-

-

 

 

 #

 ! " - -

 

 

 

 

  -

 

 

«module» MemAcc

MemAcc\_Write(Std\_ReturnType, MemAcc\_AddressAreaIdType, MemAcc\_AddressType, const MemAcc\_DataType\*, MemAcc\_LengthType)

MemAcc\_Write()

«module» Fee

**Figure 9.3: Part 1 of sequence diagram of [Fee\\_Cancel](#page-28-0)**

47 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

Fee\_JobEndNotification() Fee\_Cancel()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

Fee\_Cancel(void)

MemAcc\_MainFunction()

###

MemAcc\_Cancel()

Fee\_JobEndNotification()

MemAcc\_Cancel(MemAcc\_AddressAreaIdType)

«module» MemIf

Fee\_Write()

MemAcc\_MainFunction()

Fee\_Write(uint16, uint8\*)

BSW Task (OS task or cyclic call)

MemIf\_Write(uint8, uint16, uint8\*)

MemIf\_Write()

MemIf\_Cancel(DeviceIndex)

MemIf\_Cancel()

«module» NvM

loop MemAcc\_MainFunction

AUTOSAR CP R24-11

«Peripheral» Flash Memory

«module» Mem

«module» Fee

 

MemAcc\_Write()

**Figure 9.4: Part 2 of sequence diagram of [Fee\\_Cancel](#page-28-0)**

48 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

 

Fee\_Write(Std\_ReturnType, uint16, const uint8\*)

MemAcc\_MainFunction()

MemAcc\_MainFunction()

Fee\_Write()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

«module» MemAcc

MemAcc\_Write(Std\_ReturnType, MemAcc\_AddressAreaIdType, MemAcc\_AddressType, const MemAcc\_DataType\*, MemAcc\_LengthType)

Mem\_GetJobResult()

Mem\_MainFunction()

Mem\_Write() Mem\_MainFunction()

«module» MemIf

BSW Task (OS task or cyclic call)

[no further request until next main function cycle]

[request issued before next main function cycle is due]

MemIf\_Write(Std\_ReturnType, uint16, uint16, const uint8\*)

MemIf\_Write()

«module» NvM

alt request pending

AUTOSAR CP R24-11

-

 - 

 

-

Mem\_Write(Std\_ReturnType, Mem\_InstanceIdType, Mem\_AddressType, const Mem\_DataType\*, Mem\_LengthType)

Mem\_GetJobResult(Mem\_JobResultType, Mem\_InstanceIdType)

-

 

-

 -

 

 

 

«Peripheral» Flash Memory

<span id="page-48-0"></span>**10 Configuration specification**

of the parameters describe Chapter [7](#page-15-0) and Chapter [8.](#page-22-0)

**[ECUC\_Fee\_00154] Definition of EcucModuleDef Fee** d

**Container Name Multiplicity Scope / Dependency**

**Supported Config Variants** VARIANT-PRE-COMPILE

**Description** Configuration of the Fee (Flash EEPROM Emulation) module.

[FeeBlockConfiguration](#page-54-3) 1..\* Configuration of block specific parameters for the Flash

[FeeGeneral](#page-49-1) 1 Container for general parameters. These parameters are not

49 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

[FeePublishedInformation](#page-57-2) 1 Additional published parameters not covered by Common

<span id="page-48-3"></span>EEPROM Emulation module.

PublishedInformation container.

setting, since they are published information.

Note that these parameters do not have any configuration class

specific to a block.

**Module Name** Fee

**Post-Build Variant Support** false

<span id="page-48-2"></span>**10.1.1 Fee**

**Included Containers**

c

<span id="page-48-1"></span>**10.1 Containers and configuration parameters**

The following chapters summarize all configuration parameters. The detailed meanings

+parameter

min = 0 FeeVersionInfoApi:

+parameter

+parameter

FeeNvmJobErrorNotification: upperMultiplicity = 1

+parameter

+parameter

max = 65535 FeePageOverhead:

+parameter

FeeVirtualPageSize: EcucIntegerParamDef max = 65535

FeeMinimumReadPageSize: EcucIntegerParamDef max = 65535 min = 0

> EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

FeeBufferAlignmentValue: EcucReferenceDef requiresSymbolicNameValue = true

FeeBlockOverhead: EcucIntegerParamDef min = 0

+parameter

<span id="page-49-1"></span>**Figure 10.1: Overview of configuration parameters of Fee**

**[ECUC\_Fee\_00039] Definition of EcucParamConfContainerDef FeeGeneral** d

**Description** Container for general parameters. These parameters are not specific to a block.

50 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

+parameter

+parameter

+parameter

+reference

FeeBlockConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+container

**Container Name** FeeGeneral **Parent Container** [Fee](#page-48-3)

<span id="page-49-0"></span>**10.1.2 FeeGeneral**

**Configuration Parameters**

+container

+container

FeePublishedInformation: EcucParamConfContainerDef

FeeGeneral: EcucParamConfContainerDef

Fee: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

AUTOSAR CP R24-11

FeeMainFunctionPeriod: EcucFloatParamDef

FeeDevErrorDetect: EcucBooleanParamDef defaultValue = false

min = 0 max = INF

EcucBooleanParamDef defaultValue = false

FeeNvmJobEndNotification: EcucFunctionNameDef lowerMultiplicity = 0

FeePollingMode: EcucBooleanParamDef

MemAccAddressAreaConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+destination

EcucIntegerParamDef min = 0 max = 65535

**Included Parameters**

**No Included Containers**

**Parameter Name** FeeDevErrorDetect **Parent Container** [FeeGeneral](#page-49-1)

**Type** EcucBooleanParamDef

**Parameter Name** FeeMainFunctionPeriod

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FeeGeneral](#page-49-1)

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

c

c

**Parameter Name Multiplicity ECUC ID**

[FeeDevErrorDetect](#page-50-1) 1 [\[ECUC\\_Fee\\_00111\]](#page-50-2) [FeeMainFunctionPeriod](#page-50-0) 1 [\[ECUC\\_Fee\\_00153\]](#page-50-3) [FeeMinimumReadPageSize](#page-51-0) 1 [\[ECUC\\_Fee\\_00156\]](#page-51-2) [FeeNvmJobEndNotification](#page-51-1) 0..1 [\[ECUC\\_Fee\\_00112\]](#page-51-3) [FeeNvmJobErrorNotification](#page-52-0) 0..1 [\[ECUC\\_Fee\\_00113\]](#page-52-1) [FeePollingMode](#page-52-2) 1 [\[ECUC\\_Fee\\_00114\]](#page-52-3) [FeeVersionInfoApi](#page-53-2) 1 [\[ECUC\\_Fee\\_00115\]](#page-53-3) [FeeVirtualPageSize](#page-53-0) 1 [\[ECUC\\_Fee\\_00116\]](#page-53-4) [FeeBufferAlignmentValue](#page-53-1) 1 [\[ECUC\\_Fee\\_00157\]](#page-53-5)

<span id="page-50-2"></span>**[ECUC\_Fee\_00111] Definition of EcucBooleanParamDef FeeDevErrorDetect** d

<span id="page-50-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

<span id="page-50-0"></span>**Post-build time** –

<span id="page-50-3"></span>**[ECUC\_Fee\_00153] Definition of EcucFloatParamDef FeeMainFunctionPeriod** d

**Pre-compile time** X All Variants

**Description** The period between successive calls to the main function in seconds.

**Link time** –

**Post-build time** –

5

51 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

**Pre-compile time** X All Variants

**Description** Switches the development error detection and notification on or off.

4

<span id="page-51-2"></span>**[ECUC\_Fee\_00156] Definition of EcucIntegerParamDef FeeMinimumReadPage**

**Description** Minimum Page size will be a multiple of the minimum page size. Fee shall align read

**Link time** –

**Post-build time** –

<span id="page-51-3"></span>**[ECUC\_Fee\_00112] Definition of EcucFunctionNameDef FeeNvmJobEndNotifi-**

**Description** Mapped to the job end notification routine provided by the upper layer module (NvM\_

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

52 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

<span id="page-51-1"></span>JobEndNotification).

**Pre-compile time** X All Variants

<span id="page-51-0"></span>requests to this size. **Tags:** atp.Status=draft

**Scope / Dependency** scope: ECU

**Parent Container** [FeeGeneral](#page-49-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [FeeGeneral](#page-49-1)

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** FeeNvmJobEndNotification

**Type** EcucFunctionNameDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**Parameter Name** FeeMinimumReadPageSize

**Type** EcucIntegerParamDef

c

**Size**

d

c

**cation** d

*Status:* DRAFT

4

<span id="page-52-1"></span>**[ECUC\_Fee\_00113] Definition of EcucFunctionNameDef FeeNvmJobErrorNotifi-**

**Description** Mapped to the job error notification routine provided by the upper layer module (NvM\_

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-52-2"></span>true: Polling mode enabled, callback functions (provided to MemAcc module) disabled. false: Polling mode disabled, callback functions (provided to MemAcc module) enabled.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-52-3"></span>**[ECUC\_Fee\_00114] Definition of EcucBooleanParamDef FeePollingMode** d

**Description** Pre-processor switch to enable and disable the polling mode for this module.

**Link time** –

**Post-build time** –

53 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

<span id="page-52-0"></span>JobErrorNotification).

**Scope / Dependency** scope: local

**Parent Container** [FeeGeneral](#page-49-1)

**Scope / Dependency** scope: local

**Parameter Name** FeePollingMode **Parent Container** [FeeGeneral](#page-49-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Value Configuration Class**

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**Parameter Name** FeeNvmJobErrorNotification

**Type** EcucFunctionNameDef

c

c

c

**cation** d

<span id="page-53-3"></span>**[ECUC\_Fee\_00115] Definition of EcucBooleanParamDef FeeVersionInfoApi** d

**Description** Pre-processor switch to enable / disable the API to read out the modules version

**Link time** –

<span id="page-53-0"></span>**Post-build time** –

<span id="page-53-4"></span>**[ECUC\_Fee\_00116] Definition of EcucIntegerParamDef FeeVirtualPageSize** d

**Link time** –

**Post-build time** –

<span id="page-53-5"></span>**[ECUC\_Fee\_00157] Definition of EcucReferenceDef FeeBufferAlignmentValue**

**Description** Parameter determines the alignment of the start address that Fee buffers need to have.

<span id="page-53-1"></span>5

54 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

**Tags:** atp.Status=draft

**Type** Symbolic name reference to MemAccAddressAreaConfiguration

Value shall be inherited from MemAccBufferAlignmentValue.

**Description** The size in bytes to which logical blocks shall be aligned.

true: Version info API enabled. false: Version info API disabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-53-2"></span>information.

**Parameter Name** FeeVersionInfoApi **Parent Container** [FeeGeneral](#page-49-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

d

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FeeVirtualPageSize

**Type** EcucIntegerParamDef

**Parent Container** [FeeGeneral](#page-49-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** FeeBufferAlignmentValue

**Parent Container** [FeeGeneral](#page-49-1)

**Multiplicity** 1

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

*Status:* DRAFT

4

**[ECUC\_Fee\_00040] Definition of EcucParamConfContainerDef FeeBlockConfig-**

**Description** Configuration of block specific parameters for the Flash EEPROM Emulation module.

**Parameter Name Multiplicity ECUC ID**

[FeeBlockNumber](#page-54-1) 1 [\[ECUC\\_Fee\\_00150\]](#page-54-0) [FeeBlockSize](#page-55-0) 1 [\[ECUC\\_Fee\\_00148\]](#page-55-1) [FeeImmediateData](#page-55-2) 1 [\[ECUC\\_Fee\\_00151\]](#page-55-3) [FeeNumberOfWriteCycles](#page-56-0) 1 [\[ECUC\\_Fee\\_00110\]](#page-56-1) [FeeMemAccAddressArea](#page-56-2) 0..1 [\[ECUC\\_Fee\\_00155\]](#page-56-3)

<span id="page-54-0"></span>**[ECUC\_Fee\_00150] Definition of EcucIntegerParamDef FeeBlockNumber** d

DATASET\_SELECTION\_BITS

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

<span id="page-54-1"></span>0x0000 and 0xFFFF shall not be used for block numbers (see FEE006). Range: min = 2ˆNVM\_DATASET\_SELECTION\_BITS max = 0xFFFF -2ˆNVM\_

block numbers shall also be left out to ease implementation.

5

55 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

Note: Depending on the number of bits set aside for dataset selection several other

**Link time** –

<span id="page-54-3"></span>**Post-build time** –

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-54-2"></span>**10.1.3 FeeBlockConfiguration**

**Parent Container** [Fee](#page-48-3)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** FeeBlockConfiguration

**Parameter Name** FeeBlockNumber **Parent Container** [FeeBlockConfiguration](#page-54-3) **Description** Block identifier (handle).

**Multiplicity** 1

**Range** 1 .. 65534

**Value Configuration Class**

c

**uration** d

4

**Link time** –

<span id="page-55-0"></span>**Post-build time** –

<span id="page-55-1"></span>**[ECUC\_Fee\_00148] Definition of EcucIntegerParamDef FeeBlockSize** d

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

56 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

<span id="page-55-2"></span>true: Block contains immediate data. false: Block does not contain immediate data.

**Link time** –

**Post-build time** –

<span id="page-55-3"></span>**[ECUC\_Fee\_00151] Definition of EcucBooleanParamDef FeeImmediateData** d

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** FeeBlockSize

**Range** 1 .. 65535

**Scope / Dependency** scope: ECU

**Parameter Name** FeeImmediateData **Parent Container** [FeeBlockConfiguration](#page-54-3) **Description** Marker for high priority data.

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Value Configuration Class**

**Parent Container** [FeeBlockConfiguration](#page-54-3) **Description** Size of a logical block in bytes.

**Type** EcucIntegerParamDef

**Value Configuration Class**

c

c

c

<span id="page-56-1"></span>**[ECUC\_Fee\_00110] Definition of EcucIntegerParamDef FeeNumberOfWriteCy-**

<span id="page-56-0"></span>**Pre-compile time** X All Variants

<span id="page-56-2"></span>**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

<span id="page-56-3"></span>**[ECUC\_Fee\_00155] Definition of EcucReferenceDef FeeMemAccAddressArea**

**cles** d

c

d

c

**Parameter Name** FeeNumberOfWriteCycles **Parent Container** [FeeBlockConfiguration](#page-54-3)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** FeeMemAccAddressArea **Parent Container** [FeeBlockConfiguration](#page-54-3)

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**Description** Reference to the MemAccAddressAreaConfiguration. **Tags:** atp.Status=draft

**Type** Symbolic name reference to MemAccAddressAreaConfiguration

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

57 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

**Value Configuration Class**

*Status:* DRAFT

**Description** Number of write cycles required for this block.

FeeBlockNumber: EcucIntegerParamDef

symbolicNameValue = true

FeeImmediateData: EcucBooleanParamDef

> MemAccAddressAreaConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

MemAccAddressAreaId: EcucIntegerParamDef

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

+parameter

+destination

Note that these parameters do not have any configuration class setting, since they are

max = 65534 min = 1

+parameter

+parameter

FeeBlockConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

FeeBlockSize: EcucIntegerParamDef max = 65535 min = 1

FeeNumberOfWriteCycles: EcucIntegerParamDef

FeeMemAccAddressArea: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

**Figure 10.2: Overview of configuration parameters of FeeBlockConfiguration**

**[ECUC\_Fee\_00043] Definition of EcucParamConfContainerDef FeePublishedIn-**

58 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

**Description** Additional published parameters not covered by CommonPublishedInformation

min = 0 max = 4294967295

+parameter

+parameter

+reference

<span id="page-57-0"></span>**10.2 Published Information**

<span id="page-57-1"></span>**10.2.1 FeePublishedInformation**

**Parent Container** [Fee](#page-48-3)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** FeePublishedInformation

<span id="page-57-2"></span>container.

published information.

**Parameter Name Multiplicity ECUC ID**

[FeeBlockOverhead](#page-58-0) 1 [\[ECUC\\_Fee\\_00117\]](#page-58-1) [FeePageOverhead](#page-58-2) 1 [\[ECUC\\_Fee\\_00118\]](#page-58-3)

**formation** d

<span id="page-58-1"></span>**[ECUC\_Fee\_00117] Definition of EcucIntegerParamDef FeeBlockOverhead** d

<span id="page-58-3"></span>**[ECUC\_Fee\_00118] Definition of EcucIntegerParamDef FeePageOverhead** d

59 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

<span id="page-58-0"></span>Note: If the management overhead depends on the block size or block location a formula has to be provided that allows the configurator to calculate the management

<span id="page-58-2"></span>Note: If the management overhead depends on the block size or block location a formula has to be provided that allows the configurator to calculate the management

**Parameter Name** FeeBlockOverhead **Parent Container** [FeePublishedInformation](#page-57-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Range** 0 .. 65535

**Scope / Dependency** scope: local

c

c

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parameter Name** FeePageOverhead **Parent Container** [FeePublishedInformation](#page-57-2)

**Type** EcucIntegerParamDef

**Description** Management overhead per page in bytes.

overhead correctly.

**Value Configuration Class Published Information** X All Variants

**Description** Management overhead per logical block in bytes.

overhead correctly.

**Value Configuration Class Published Information** X All Variants

<span id="page-59-1"></span>**A Not applicable requirements**

*Upstream requirements:* SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_-

SRS\_BSW\_00341, SRS\_MemHwAb\_14017

60 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

dThese requirements are not applicable to this specification.c

00171, SRS\_BSW\_00170, SRS\_BSW\_00380, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00375, SRS\_BSW\_- 00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_- 00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_- 00417, SRS\_BSW\_00161, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00342, SRS\_BSW\_00160, SRS\_BSW\_- 00007, SRS\_BSW\_00300, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00314, SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_- 00302, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00304, SRS\_BSW\_00378, SRS\_BSW\_00306, SRS\_BSW\_- 00308, SRS\_BSW\_00309, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00330, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_- 00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321,

<span id="page-59-0"></span>**[SWS\_Fee\_NA\_00999]**

<span id="page-60-0"></span>**B Change history of AUTOSAR traceable items**

[\[SWS\\_Fee\\_00105\]](#page-40-0) Definition of mandatory interfaces required by module Fee

links in the document.

none

none

**TOSAR Release R24-11**

<span id="page-60-2"></span>**B.1.1 Added Specification Items in R24-11**

<span id="page-60-3"></span>**B.1.2 Changed Specification Items in R24-11**

<span id="page-60-4"></span>**B.1.3 Deleted Specification Items in R24-11**

**Number Heading**

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-60-1"></span>**B.1 Traceable item history of this document according to AU-**

**Table B.1: Changed Specification Items in R24-11**

61 of 61 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation