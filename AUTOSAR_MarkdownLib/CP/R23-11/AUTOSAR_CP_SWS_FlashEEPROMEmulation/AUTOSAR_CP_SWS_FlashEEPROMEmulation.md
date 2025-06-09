• Fixed incorrect description of return value in [Fee\\_InvalidateBlock](#page-29-0) and

[Fee\\_EraseImmediateBlock](#page-31-0)

• Changed [SWS\_Fee\_00999] to

• Updated for new memory stack

• Removed return codes for Det errors

• Removed definitions of NVM functions

• Fixed inconsistency in the example of

• Added limitation about parallel access to

• Changed Document Status from Final to

• Removed FEE\_E\_INIT\_FAILED

• Added diagrams in chapter [10](#page-41-0)

• Removed obsolete items

[\[SWS\\_Fee\\_NA\\_00999\]](#page-50-0)

**–** [\[SWS\\_Fee\\_00194\]](#page-33-0) **–** [\[SWS\\_Fee\\_00195\]](#page-19-0) **–** [\[SWS\\_Fee\\_00196\]](#page-19-1)

[\[SWS\\_Fee\\_00100\]](#page-17-0)

Flash Driver

published

5

1 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

• Set items to valid:

**Document Title** Specification of Flash EEPROM Emulation

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 286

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

function [Fee\\_Write](#page-24-0)

• Editorial changes

documentation

5

2 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

• New configuration parameter [FeeMainFunctionPeriod](#page-43-0)

• Removed chapter(s) on change

• Requirements linked to features, general and module specific requirements

• Range of main function adapted

• Error classification reworked

• Adjusted references

• Behaviour during

reworked

can't be found

• Editorial changes

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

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

• Naming in [\[ECUC\\_Fee\\_00150\]](#page-46-0)

• Handling of internal management

• Consistency checking reformulated

• Sequence diagram for [Fee\\_Cancel](#page-25-0)

NVM\_DATASET\_SELECTION\_BITS

• Sequence diagram for [Fee\\_Init](#page-22-0)

• Handling of internal management

• Inter module checks detailed

• NvM\_Cbk.h added to file include structure ([SWS\_Fee\_00002])

• Ranges for [FeeBlockNumber](#page-46-1) ([\[ECUC\\_Fee\\_00150\]](#page-46-0)) and

[FeeBlockSize](#page-46-2) ([\[ECUC\\_Fee\\_00148\]](#page-46-3))

5

([SWS\_Fee\_00013])

operations refined ([\[SWS\\_Fee\\_00022\]](#page-23-0), [\[SWS\\_Fee\\_00025\]](#page-24-1), [SWS\_Fee\_00173], [\[SWS\\_Fee\\_00174\]](#page-25-1), [SWS\_Fee\_00183])

• Configuration parameter FeeIndex

• Scope attribute in tables in chapter [10](#page-41-0)

SWS\_BSWGeneral

• Published parameter

operations detailed

[SWS\_Fee\_00013]

corrected to

extended

adjusted

5

3 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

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

4 • Initialization might not be finished within [Fee\\_Init](#page-22-0), state machine adapted accordingly ([SWS\_Fee\_00120],

[\[SWS\\_Fee\\_00168\]](#page-22-1), [\[SWS\\_Fee\\_00169\]](#page-33-1))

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

• Tables in chapters [8](#page-21-0) and [10](#page-41-0) generated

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

4 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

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

[8 API specification](#page-21-0) 22

6 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

[8.1 Imported types](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.2 Type definitions](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.3 Function definitions](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.1 Fee\\_Init](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.2 Fee\\_Read](#page-22-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.3 Fee\\_Write](#page-24-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.3.4 Fee\\_Cancel](#page-25-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.3.5 Fee\\_GetStatus](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.6 Fee\\_GetJobResult](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . 28 [8.3.7 Fee\\_InvalidateBlock](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.3.8 Fee\\_GetVersionInfo](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.3.9 Fee\\_EraseImmediateBlock](#page-31-1) . . . . . . . . . . . . . . . . . . . . 32 [8.4 Callback notifications](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

[7.1 General behavior](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.1.1 Addressing scheme and segmentation](#page-15-2) . . . . . . . . . . . . . 16 [7.1.2 Address calculation](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.1.3 Limitation of erase cycles](#page-18-0) . . . . . . . . . . . . . . . . . . . . . 19 [7.1.4 Handling of "immediate" data](#page-18-1) . . . . . . . . . . . . . . . . . . . 19 [7.1.5 Managing block correctness information](#page-19-2) . . . . . . . . . . . . . 20 [7.1.6 Buffer Alignment](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2 Error Classification](#page-19-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.1 Development Errors](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.2 Runtime Errors](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.3 Transient Faults](#page-20-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.4 Production Errors](#page-20-3) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.5 Extended Production Errors](#page-20-4) . . . . . . . . . . . . . . . . . . . . 21

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

[8.4.1 Fee\\_JobEndNotification](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . 33 [8.5 Scheduled functions](#page-33-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.5.1 Fee\\_MainFunction](#page-33-3) . . . . . . . . . . . . . . . . . . . . . . . . . 34 [8.6 Expected interfaces](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.6.1 Mandatory Interfaces](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . 35 [8.6.2 Optional Interfaces](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.6.3 Configurable interfaces](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . 36

[9 Sequence diagrams](#page-37-0) 38

[10 Configuration specification](#page-41-0) 42

[A Not applicable requirements](#page-50-1) 51

7 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

[10.1 Containers and configuration parameters](#page-41-1) . . . . . . . . . . . . . . . . . . 42 [10.1.1 Fee](#page-41-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [10.1.2 FeeGeneral](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [10.1.3 FeeBlockConfiguration](#page-46-4) . . . . . . . . . . . . . . . . . . . . . . 47 [10.2 Published Information](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [10.2.1 FeePublishedInformation](#page-48-1) . . . . . . . . . . . . . . . . . . . . . 49

[9.1 Fee\\_Init](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [9.2 Fee\\_Write](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [9.3 Fee\\_Cancel](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39

<span id="page-7-0"></span>**1 Introduction and functional overview**

ROM Emulation Module.

This specification describes the functionality, API and configuration of the Flash EEP-

**Figure 1.1: Module overview of memory stack**

8 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

The Flash EEPROM Emulation (FEE) shall abstract from the device specific addressing scheme and segmentation and provide the upper layers with a virtual addressing scheme and segmentation as well as a "virtually" unlimited number of erase cycles.

9 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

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

10 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

memory sectors are combined to one logical address area.

an integer multiple of the virtual page size (see Figure [7.2\)](#page-17-1).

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

11 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

<span id="page-10-3"></span>[1] Glossary

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-0"></span>**4 Constraints and assumptions**

<span id="page-11-2"></span>**4.2 Applicability to car domains**

12 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

<span id="page-11-1"></span>**4.1 Limitations**

No limitations.

No restrictions.

<span id="page-12-0"></span>**5 Dependencies to other modules**

configuration of the NVRAM manager.

This module depends on the capabilities of the underlying flash driver as well as the

13 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

[\[SWS\\_Fee\\_00026\]](#page-25-3) [\[SWS\\_Fee\\_00035\]](#page-28-0) [\[SWS\\_Fee\\_00057\]](#page-33-4) [\[SWS\\_Fee\\_00073\]](#page-23-1) [\[SWS\\_Fee\\_00074\]](#page-27-1) [\[SWS\\_Fee\\_00075\]](#page-33-5) [\[SWS\\_Fee\\_00091\]](#page-27-2) [\[SWS\\_Fee\\_00097\]](#page-33-6) [\[SWS\\_Fee\\_00128\]](#page-27-3) [\[SWS\\_Fee\\_00129\]](#page-27-4) [\[SWS\\_Fee\\_00133\]](#page-23-2) [\[SWS\\_Fee\\_00144\]](#page-25-4) [\[SWS\\_Fee\\_00145\]](#page-29-2) [\[SWS\\_Fee\\_00146\]](#page-31-2) [\[SWS\\_Fee\\_00155\]](#page-28-1) [\[SWS\\_Fee\\_00156\]](#page-28-2) [\[SWS\\_Fee\\_00158\]](#page-28-3) [\[SWS\\_Fee\\_00162\]](#page-24-3) [\[SWS\\_Fee\\_00163\]](#page-25-5) [\[SWS\\_Fee\\_00164\]](#page-26-1) [\[SWS\\_Fee\\_00172\]](#page-23-3) [\[SWS\\_Fee\\_00174\]](#page-25-1)

[\[SWS\\_Fee\\_00052\]](#page-33-7) [\[SWS\\_Fee\\_00055\]](#page-36-0) [\[SWS\\_Fee\\_00056\]](#page-36-1) [\[SWS\\_Fee\\_00095\]](#page-32-2) [\[SWS\\_Fee\\_00142\]](#page-33-8) [\[SWS\\_Fee\\_00194\]](#page-33-0)

[\[SWS\\_Fee\\_00085\]](#page-22-5) [\[SWS\\_Fee\\_00168\]](#page-22-1)

[\[SWS\\_Fee\\_00068\]](#page-31-3) [\[SWS\\_Fee\\_00134\]](#page-23-4) [\[SWS\\_Fee\\_00135\]](#page-23-5) [\[SWS\\_Fee\\_00136\]](#page-23-6) [\[SWS\\_Fee\\_00137\]](#page-24-5) [\[SWS\\_Fee\\_00138\]](#page-25-6) [\[SWS\\_Fee\\_00139\]](#page-25-7) [\[SWS\\_Fee\\_00140\]](#page-30-2) [\[SWS\\_Fee\\_00141\]](#page-31-4) [\[SWS\\_Fee\\_00147\]](#page-30-3)

[\[SWS\\_Fee\\_00104\]](#page-35-2) [\[SWS\\_Fee\\_00105\]](#page-34-2)

[\[SWS\\_Fee\\_00010\]](#page-20-5) [\[SWS\\_Fee\\_00034\]](#page-27-5) [\[SWS\\_Fee\\_00090\]](#page-26-2) [\[SWS\\_Fee\\_00122\]](#page-23-7) [\[SWS\\_Fee\\_00123\]](#page-25-8) [\[SWS\\_Fee\\_00124\]](#page-26-3) [\[SWS\\_Fee\\_00125\]](#page-28-4) [\[SWS\\_Fee\\_00126\]](#page-29-3)

[\[SWS\\_Fee\\_00187\]](#page-24-4)

[\[SWS\\_Fee\\_00193\]](#page-30-1)

[\[SWS\\_Fee\\_00169\]](#page-33-1)

[\[SWS\\_Fee\\_00010\]](#page-20-5)

[\[SWS\\_Fee\\_00010\]](#page-20-5)

[\[SWS\\_Fee\\_00127\]](#page-31-5)

[\[SWS\\_Fee\\_00093\]](#page-30-4)

[\[SWS\\_Fee\\_00188\]](#page-21-5)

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

information

they require

<span id="page-13-1"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-13-13"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-13-7"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

implementation

detecting an error

**Requirement Description Satisfied by**

support modules to cooperate in a multitasking environment

callback functions in order to access

perform module local error recovery

functionality shall support the prioritization and asynchronous

able to initialize variables and hardware in a separate initialization

Modules shall check passed API

<span id="page-13-4"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_Fee\\_00010\]](#page-20-5)

strictly separate error and status

<span id="page-13-2"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Fee\\_00010\]](#page-20-5)

configuration and conditions for

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

function to read out the version information of a dedicated module

configuration structure as single

specifications shall specify at least in the description which other modules

<span id="page-13-6"></span>**[SRS\_BSW\_00392]** Parameters shall have a type [\[SWS\\_Fee\\_00016\]](#page-21-3) [\[SWS\\_Fee\\_00084\]](#page-21-4)

5

14 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

parameters for validity

upper layer modules

to the extent possible

execution of jobs

[\[SWS\\_Fee\\_00005\]](#page-15-3) [\[SWS\\_Fee\\_00071\]](#page-16-1)

[\[SWS\\_Fee\\_00102\]](#page-18-2) [\[SWS\\_Fee\\_00103\]](#page-18-3)

[\[SWS\\_Fee\\_00007\]](#page-16-2) [\[SWS\\_Fee\\_00036\]](#page-29-4) [\[SWS\\_Fee\\_00066\]](#page-31-6) [\[SWS\\_Fee\\_00100\]](#page-17-0)

[\[SWS\\_Fee\\_00025\]](#page-24-1) [\[SWS\\_Fee\\_00026\]](#page-25-3)

[\[SWS\\_Fee\\_00009\]](#page-18-4) [\[SWS\\_Fee\\_00067\]](#page-31-7)

[\[SWS\\_Fee\\_00023\]](#page-34-3) [\[SWS\\_Fee\\_00049\]](#page-19-5) [\[SWS\\_Fee\\_00153\]](#page-19-6) [\[SWS\\_Fee\\_00154\]](#page-19-7)

[\[SWS\\_Fee\\_00037\]](#page-29-5) [\[SWS\\_Fee\\_00075\]](#page-33-5) [\[SWS\\_Fee\\_00092\]](#page-29-6) [\[SWS\\_Fee\\_00160\]](#page-28-6) [\[SWS\\_Fee\\_00165\]](#page-30-5) [\[SWS\\_Fee\\_00192\]](#page-29-7)

[\[SWS\\_Fee\\_00022\]](#page-23-0) [\[SWS\\_Fee\\_00087\]](#page-22-6)

[\[SWS\\_Fee\\_00080\]](#page-26-4) [\[SWS\\_Fee\\_00081\]](#page-26-5) [\[SWS\\_Fee\\_00089\]](#page-25-9) [\[SWS\\_Fee\\_00157\]](#page-28-7)

[\[SWS\\_Fee\\_00094\]](#page-31-8) [\[SWS\\_Fee\\_00166\]](#page-32-3)

[\[SWS\\_Fee\\_00076\]](#page-15-4)

[\[SWS\\_Fee\\_00076\]](#page-15-4)

[\[SWS\\_Fee\\_00024\]](#page-24-6)

[\[SWS\\_Fee\\_00021\]](#page-23-8)

[\[SWS\\_Fee\\_00088\]](#page-24-7)

[\[SWS\\_Fee\\_00159\]](#page-28-5)

[\[SWS\\_Fee\\_00023\]](#page-34-3)

[\[SWS\\_Fee\\_00023\]](#page-34-3)

[\[SWS\\_Fee\\_00006\]](#page-16-3)

[\[SWS\\_Fee\\_00184\]](#page-26-6)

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

**Table 6.1: RequirementsTracing**

15 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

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

The 16bit block number represents a configurable (virtual) paging mechanism. The values for this address alignment can be derived from that of the underlying flash driver and device. This virtual paging shall be configurable via the parameter [FeeVirtual-](#page-45-0)

<span id="page-15-4"></span>**[SWS\_Fee\_00076]** dThe configuration of the Fee module shall be such that the virtual page size (defined in [FeeVirtualPageSize](#page-45-0)) is an integer multiple of the physical page size, i.e. it is not allowed to configure a smaller virtual page than the actual

*Note: This specification requirement allows the physical start address of a logical block to be calculated rather than making a lookup table necessary for the address mapping.*

*The size of a virtual page is configured to be eight bytes, thus the address alignment is eight bytes. The logical block with block number 1 is placed at physical address x. The logical block with the block number 2 then would be placed at x+8, block number*

<span id="page-15-3"></span>**[SWS\_Fee\_00005]** dEach configured logical block shall take up an integer multiple of the configured virtual page size (see also Chapter configuration parameter [FeeVir-](#page-45-0)

*The address alignment / virtual paging is configured to be eight bytes by setting the parameter* [FeeVirtualPageSize](#page-45-0) *accordingly. The logical block number 1 is configured to have a size of 32 bytes (see Figure* [7.1](#page-16-4)*). This logical block would use exactly 4 virtual pages. The next logical block thus would get the block number 5, since block numbers 2, 3 and 4 are "blocked" by the first logical block. This second block is configured to have a size of 100 bytes, taking up 13 virtual pages and leaving 4 bytes of the*

16 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

*last page unused. The next available logical block number thus would be 17.*

physical page size.c*[\(SRS\\_MemHwAb\\_14001,](#page-14-0) [SRS\\_MemHwAb\\_14005\)](#page-14-1)*

<span id="page-15-1"></span>**7.1 General behavior**

shall consist of

[PageSize](#page-45-0).

*Example:*

*Example:*

*3 would be placed at x+16.*

[tualPageSize](#page-45-0)).c*[\(SRS\\_MemHwAb\\_14001\)](#page-14-0)*

<span id="page-16-4"></span>**Figure 7.1: Virtual vs. physical memory layout**

<span id="page-16-1"></span>**[SWS\_Fee\_00071]** dLogical blocks must not overlap each other and must not be con-

<span id="page-16-3"></span>**[SWS\_Fee\_00006]** dThe block numbers 0x0000 and 0xFFFF shall not be configurable

<span id="page-16-2"></span>**[SWS\_Fee\_00007]** dDepending on the implementation of the FEE module and the exact address format used, the functions of the FEE module shall combine the 16bit block number and 16bit address offset to derive the physical flash address needed for

*Note: The exact address format needed by the underlying flash driver and therefore the mechanism how to derive the physical flash address from the given 16bit block number and 16bit address offset depends on the flash device and the implementation*

17 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

tained within one another.c*[\(SRS\\_MemHwAb\\_14001\)](#page-14-0)*

the underlying flash driver.c*[\(SRS\\_MemHwAb\\_14009\)](#page-14-3)*

*of this module and shall therefore not be standardized.*

for a logical block.c*[\(SRS\\_MemHwAb\\_14026\)](#page-14-2)*

<span id="page-16-0"></span>**7.1.2 Address calculation**

<span id="page-17-0"></span>**[SWS\_Fee\_00100]** dOnly those bits of the 16bit block number, that do not denote a specific dataset or redundant copy shall be used for address calculation.c*[\(SRS\\_-](#page-14-3)*

*Note: Since this information is needed by the NVRAM manager, the number of bits to encode this can be configured for the NVRAM manager with the parameter*

*Dataset information is configured to be encoded in the four LSB's of the 16bit block number (allowing for a maximum of 16 datasets per NVRAM block and a total of 4094 NVRAM blocks). An implementer decides to store all datasets of a NVRAM block directly adjacent and using the length of the block and a pointer to access each dataset. To calculate the start address of the block (the address of the first dataset) she/he uses only the 12 MSB's, to access a specific dataset she/he adds the size of the block*

*multiplied by the dataset index (the four LSB's) to this start address (Figure* [7.2](#page-17-1)*)*.

<span id="page-17-1"></span>**Figure 7.2: Block number and dataset index**

18 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

*[MemHwAb\\_14009\)](#page-14-3)*

*Example:*

NVM\_DATASET\_SELECTION\_BITS*.*

<span id="page-18-2"></span>**[SWS\_Fee\_00102]** dThe configuration of the FEE module shall define the expected number of erase/write cycles for each logical block in the configuration parameter [FeeNumberOfWriteCycles](#page-47-0).c*[\(SRS\\_MemHwAb\\_14002,](#page-14-4) [SRS\\_MemHwAb\\_14012\)](#page-14-5)*

<span id="page-18-3"></span>**[SWS\_Fee\_00103]** dIf the underlying flash device or device driver does not provide at least the configured number of erase/write cycles per physical memory cell, the FEE module shall provide mechanisms to spread the write access such that the physical device is not overstressed. This shall also apply to all management data used internally

*The logical block number 1 is configured for an expected 500.000 write cycles, the underlying flash device and device driver are only specified for 100.000 erase cycles. In this case, the FEE module has to provide (at least) five separate memory areas and alternate the access between those areas internally so that each physical memory*

<span id="page-18-4"></span>**[SWS\_Fee\_00009]** dBlocks containing immediate data have to be written instantaneously, i.e. the FEE module has to ensure that it can write such blocks without the need to erase the corresponding memory area (e.g. by using pre-erased memory) and that the write request is not delayed by currently running module internal management

*Note: An ongoing lower priority read / erase / write or compare job shall be canceled by the NVRAM manager before immediate data is written. The FEE module has only*

*Note: A running operation on the hardware (e.g. writing one page or erasing one sector) can usually not be aborted once it has been started. The maximum time of the longest hardware operation thus has to be accepted as delay even for immediate data.*

*Three blocks with 10 bytes each have been configured for immediate data. The FEE module / configuration tool reserves these 30 bytes (plus the implementation specific overhead per block / page if needed) for use by this immediate data only. That is, this*

*Now, the NVRAM manager has requested the FEE module to write a data block of 100 bytes. While this block is being written, a situation occurs that one (or several) of the immediate data blocks need to be written. Therefore the NVRAM manager cancels the ongoing write request and subsequently issues the write request for the (first) block containing immediate data. The cancelation of the ongoing write request is performed synchronously by the FEE module and the underlying flash driver (i.e. the write request*

19 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

by the FEE module.c*[\(SRS\\_MemHwAb\\_14002,](#page-14-4) [SRS\\_MemHwAb\\_14012\)](#page-14-5)*

*location is only erased for a maximum of the specified 100.000 cycles.*

*to ensure that this write request can be performed immediately.*

*memory area shall not be used for storage of other data blocks.*

<span id="page-18-0"></span>**7.1.3 Limitation of erase cycles**

<span id="page-18-1"></span>**7.1.4 Handling of "immediate" data**

operations.c*[\(SRS\\_MemHwAb\\_14013\)](#page-14-6)*

*Example:*

*Example:*

.c*[\(SRS\\_MemHwAb\\_14014\)](#page-14-7)*

*for the immediate data) can be started without any further delay. However, before the first bytes of immediate data can be written, the FEE module or rather the underlying flash driver have to wait for the end of an ongoing hardware access from the previous*

<span id="page-19-5"></span>**[SWS\_Fee\_00049]** dThe FEE module shall manage for each block the information, whether this block is correct (i.e. "not corrupted") from the point of view of the FEE module or not. This information shall only concern the internal handling of the block,

<span id="page-19-6"></span>**[SWS\_Fee\_00153]** dWhen a block write operation is started, the FEE module shall

<span id="page-19-7"></span>**[SWS\_Fee\_00154]** dUpon the successful end of the block write operation, the block

*Note: This internal management information should not be mixed up with the validity information of a block which can be manipulated by using the Fee\_InvalidateBlock service, i.e. the FEE shall be able to distinguish between a corrupted block and a block*

<span id="page-19-0"></span>**[SWS\_Fee\_00195]** dThe Fee shall align internal buffers to the value of [FeeBuffer-](#page-45-1)

<span id="page-19-1"></span>**[SWS\_Fee\_00196]** dThe Fee shall align read request to the value of [FeeMinimum-](#page-43-1)

Section "Error Handling" of the document [\[2\]](#page-10-4) "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-19-8"></span><sup>1</sup>This does not necessarily mean a write operation on the physical device, if there are other means

20 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

shall be marked as "not corrupted" (again).c*[\(SRS\\_MemHwAb\\_14014\)](#page-14-7)*

*write request (e.g. writing of a page, erasing of a sector, transfer via SPI, ...).*

<span id="page-19-2"></span>**7.1.5 Managing block correctness information**

not the block's contents.c*[\(SRS\\_MemHwAb\\_14014\)](#page-14-7)*

*that has been deliberately invalidated by the upper layer.*

mark the corresponding block as "corrupted"[1](#page-19-8)

<span id="page-19-3"></span>**7.1.6 Buffer Alignment**

<span id="page-19-4"></span>**7.2 Error Classification**

the respective subsections below.

to detect the consistency of a logical block.

[AlignmentValue](#page-45-1)c*()*

[ReadPageSize](#page-43-1)c*()*

BSW modules.

<span id="page-20-0"></span>**7.2.1 Development Errors**

*[SRS\\_BSW\\_00331\)](#page-13-5)*

<span id="page-20-1"></span>**7.2.2 Runtime Errors**

processing a user request

<span id="page-20-2"></span>**7.2.3 Transient Faults**

There are no transient faults.

<span id="page-20-3"></span>**7.2.4 Production Errors**

There are no production errors.

<span id="page-20-4"></span>**7.2.5 Extended Production Errors**

There are no extended production errors.

c*()*

API service called while module is busy

<span id="page-20-5"></span>**[SWS\_Fee\_00010] Definiton of development errors in module Fee** d

**[SWS\_Fee\_91002] Definiton of runtime errors in module Fee** d

*Type of error Related error code Error value* API service called when module was not initialized FEE\_E\_UNINIT 0x01 API service called with invalid block number FEE\_E\_INVALID\_BLOCK\_NO 0x02 API service called with invalid block offset FEE\_E\_INVALID\_BLOCK\_OFS 0x03 API service called with invalid data pointer FEE\_E\_PARAM\_POINTER 0x04 API service called with invalid length information FEE\_E\_INVALID\_BLOCK\_LEN 0x05

c*[\(SRS\\_BSW\\_00406,](#page-13-1) [SRS\\_BSW\\_00337,](#page-13-2) [SRS\\_BSW\\_00386,](#page-13-3) [SRS\\_BSW\\_00327,](#page-13-4)*

*Type of error Related error code Error value*

21 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

Fee\_Cancel called while no job was pending. FEE\_E\_INVALID\_CANCEL 0x08

<span id="page-20-12"></span><span id="page-20-11"></span><span id="page-20-10"></span><span id="page-20-9"></span><span id="page-20-8"></span><span id="page-20-7"></span><span id="page-20-6"></span>FEE\_E\_BUSY 0x06

<span id="page-21-0"></span>**8 API specification**

<span id="page-21-4"></span>**[SWS\_Fee\_00084] Definition of imported datatypes of module Fee** d

MemAcc\_GeneralTypes.h MemAcc\_AddressAreaIdType MemAcc\_GeneralTypes.h MemAcc\_AddressType MemAcc\_GeneralTypes.h MemAcc\_DataType MemAcc\_GeneralTypes.h MemAcc\_JobResultType

MemAcc\_GeneralTypes.h MemAcc\_LengthType

MemIf.h MemIf\_StatusType

Std\_Types.h Std\_VersionInfoType

<span id="page-21-3"></span>**[SWS\_Fee\_00016]** dThe types mentioned in [\[SWS\\_Fee\\_00084\]](#page-21-4) shall not be changed or extended for a specific FEE module or hardware platform.c*[\(SRS\\_BSW\\_00392\)](#page-13-6)*

22 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

*Module Header File Imported Type*

MemIf MemIf.h MemIf\_JobResultType

<span id="page-21-5"></span>**[SWS\_Fee\_00188] Definition of datatype Fee\_ConfigType** d

<span id="page-21-6"></span>implementation specific *Type* –

*Comment* – *Description* Configuration data structure of the Fee module.

Std Std\_Types.h Std\_ReturnType

<span id="page-21-1"></span>**8.1 Imported types**

c*[\(SRS\\_BSW\\_00392\)](#page-13-6)*

<span id="page-21-2"></span>**8.2 Type definitions**

*Available via* Fee.h

c*[\(SRS\\_BSW\\_00414\)](#page-13-7)*

*Name* Fee\_ConfigType *Kind* Structure

MemAcc

*Elements*

<span id="page-22-2"></span>**8.3 Function definitions**

*Service Name* Fee\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Fee.h

c*[\(SRS\\_BSW\\_00101\)](#page-13-8)*

<span id="page-22-4"></span>**8.3.2 Fee\_Read**

*Service Name* Fee\_Read

*Service ID [hex]* 0x02

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Syntax* void Fee\_Init (

)

*Description* Service to initialize the FEE module.

*running operation of the FEE module.*

*Syntax* Std\_ReturnType Fee\_Read (

)

tion has been successfully finished.c*[\(SRS\\_BSW\\_00101\)](#page-13-8)*

<span id="page-22-6"></span>**[SWS\_Fee\_00087] Definition of API function Fee\_Read** d

<span id="page-22-7"></span>uint16 BlockNumber, uint16 BlockOffset, uint8\* DataBufferPtr,

uint16 Length

<span id="page-22-5"></span>**[SWS\_Fee\_00085] Definition of API function Fee\_Init** d

<span id="page-22-0"></span>[const Fee\\_ConfigType\\*](#page-21-6) ConfigPtr

<span id="page-22-1"></span>**[SWS\_Fee\_00168]** dIf initialization is finished within [Fee\\_Init](#page-22-0), the function [Fee\\_-](#page-22-0) [Init](#page-22-0) shall set the module state from MEMIF\_UNINIT to MEMIF\_IDLE once initializa-

*Note: The FEE module's environment shall not call the function* [Fee\\_Init](#page-22-0) *during a*

BlockNumber Number of logical block, also denoting start address of that block

in flash memory.

BlockOffset Read address offset inside the block

5

23 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

Length Number of bytes to read

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

<span id="page-22-3"></span>**8.3.1 Fee\_Init**

E\_NOT\_OK: The requested job has not been accepted by the

4

module.

<span id="page-23-8"></span>**[SWS\_Fee\_00021]** dThe function [Fee\\_Read](#page-22-7) shall take the block start address and offset and calculate the corresponding memory read address.c*[\(SRS\\_MemHwAb\\_14007\)](#page-14-9)*

*Note: The address offset and length parameter can take any value within the given types range. This allows reading of an arbitrary number of bytes from an arbitrary start*

<span id="page-23-0"></span>**[SWS\_Fee\_00022]** dIf the current module status is MEMIF\_IDLE or if the current module status is MEMIF\_BUSY\_INTERNAL, the function [Fee\\_Read](#page-22-7) shall accept the read request, copy the given / computed parameters to module internal variables, initiate a read job, set the FEE module status to MEMIF\_BUSY, set the job result to MEMIF\_-

<span id="page-23-3"></span>**[SWS\_Fee\_00172]** dIf the current module status is MEMIF\_UNINIT or MEMIF\_BUSY, the function [Fee\\_Read](#page-22-7) shall reject the job request and return with E\_NOT\_OK.c*[\(RS\\_-](#page-13-9)*

<span id="page-23-1"></span>**[SWS\_Fee\_00073]** dThe FEE module shall execute the read operation asynchronously

<span id="page-23-7"></span>**[SWS\_Fee\_00122]** dIf development error detection is enabled for the module: the function [Fee\\_Read](#page-22-7) shall check if the module state is MEMIF\_UNINIT. If this is the case, the function [Fee\\_Read](#page-22-7) shall raise the development error [FEE\\_E\\_UNINIT](#page-20-6).c*[\(SRS\\_BSW\\_-](#page-13-1)*

<span id="page-23-2"></span>**[SWS\_Fee\_00133]** dThe function [Fee\\_Read](#page-22-7) shall check if the module state is MEMIF\_BUSY. If this is the case, the function [Fee\\_Read](#page-22-7) shall reject the read request, raise the runtime error [FEE\\_E\\_BUSY](#page-20-7) and return with E\_NOT\_OK.c*[\(RS\\_BRF\\_01048\)](#page-13-9)*

<span id="page-23-4"></span>**[SWS\_Fee\_00134]** dIf development error detection is enabled for the module: the function [Fee\\_Read](#page-22-7) shall check that the given block number is valid (i.e. it has been configured). If this is not the case, the function [Fee\\_Read](#page-22-7) shall raise the development error

<span id="page-23-5"></span>**[SWS\_Fee\_00135]** dIf development error detection is enabled for the module: the function [Fee\\_Read](#page-22-7) shall check that the given block offset is valid (i.e. that it is less than the block length configured for this block). If this is not the case, the function [Fee\\_Read](#page-22-7) shall raise the development error [FEE\\_E\\_INVALID\\_BLOCK\\_OFS](#page-20-9).c*[\(SRS\\_BSW\\_00323\)](#page-13-10)*

<span id="page-23-6"></span>**[SWS\_Fee\_00136]** dIf development error detection is enabled for the module: the function [Fee\\_Read](#page-22-7) shall check that the given data pointer is valid (i.e. that it is not NULL).

24 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

JOB\_PENDING and return with E\_OK.c*[\(SRS\\_MemHwAb\\_14029\)](#page-14-8)*

within the FEE module's main function.c*[\(RS\\_BRF\\_01048\)](#page-13-9)*

[FEE\\_E\\_INVALID\\_BLOCK\\_NO](#page-20-8).c*[\(SRS\\_BSW\\_00323\)](#page-13-10)*

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

*Parameters (out)* DataBufferPtr Pointer to data buffer

*Description* Service to initiate a read job.

*Available via* Fee.h

c*[\(SRS\\_MemHwAb\\_14029\)](#page-14-8)*

*address inside a logical block.*

*[BRF\\_01048\)](#page-13-9)*

*[00406\)](#page-13-1)*

If this is not the case, the function [Fee\\_Read](#page-22-7) shall raise the development error [FEE\\_-](#page-20-10)

<span id="page-24-5"></span>**[SWS\_Fee\_00137]** dIf development error detection is enabled for the module: the function [Fee\\_Read](#page-22-7) shall check that the given length information is valid, i.e. that the requested length information plus the block offset do not exceed the block end address (block start address plus configured block length). If this is not the case, the function [Fee\\_Read](#page-22-7) shall raise the development error [FEE\\_E\\_INVALID\\_BLOCK\\_LEN](#page-20-11).c*[\(SRS\\_-](#page-13-10)*

<span id="page-24-3"></span>**[SWS\_Fee\_00162]** dIf a read request is rejected by the function [Fee\\_Read](#page-22-7), i.e. requirements [\[SWS\\_Fee\\_00122\]](#page-23-7), [\[SWS\\_Fee\\_00133\]](#page-23-2), [\[SWS\\_Fee\\_00134\]](#page-23-4), [\[SWS\\_Fee\\_00135\]](#page-23-5), [\[SWS\\_Fee\\_00136\]](#page-23-6) or [\[SWS\\_Fee\\_00137\]](#page-24-5) apply, the function [Fee\\_Read](#page-22-7) shall not change the current module status or job result.c*[\(RS\\_BRF\\_01048\)](#page-13-9)*

<span id="page-24-4"></span>**[SWS\_Fee\_00187]** dThe function [Fee\\_Read](#page-22-7) shall call the function MemAcc\_- BlankCheck to determine in advance whether a given memory area can be read without encountering e.g. ECC errors due to trying to read erased but not programmed

BlockNumber Number of logical block, also denoting start address of that block

E\_NOT\_OK: The requested job has not been accepted by the

in EEPROM.

DataBufferPtr Pointer to data buffer

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

<span id="page-24-6"></span>**[SWS\_Fee\_00024]** dThe function [Fee\\_Write](#page-24-0) shall take the block start address and calculate the corresponding memory write address. The block address offset shall be

<span id="page-24-1"></span>**[SWS\_Fee\_00025]** dIf the current module status is MEMIF\_IDLE or if the current module status is MEMIF\_BUSY\_INTERNAL, the function [Fee\\_Write](#page-24-0) shall accept the write

25 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

<span id="page-24-7"></span>**[SWS\_Fee\_00088] Definition of API function Fee\_Write** d

<span id="page-24-0"></span>uint16 BlockNumber, const uint8\* DataBufferPtr

*Syntax* Std\_ReturnType Fee\_Write (

)

*Description* Service to initiate a write job.

fixed to zero.c*[\(SRS\\_MemHwAb\\_14006\)](#page-14-11)*

[E\\_PARAM\\_POINTER](#page-20-10).c*[\(SRS\\_BSW\\_00323\)](#page-13-10)*

*[BSW\\_00323\)](#page-13-10)*

flash cells.c*[\(RS\\_BRF\\_01076\)](#page-13-11)*

*Service Name* Fee\_Write

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fee.h

c*[\(SRS\\_MemHwAb\\_14010\)](#page-14-10)*

*Parameters (in)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

<span id="page-24-2"></span>**8.3.3 Fee\_Write**

request, copy the given / computed parameters to module internal variables, initiate a write job, set the FEE module status to MEMIF\_BUSY, set the job result to MEMIF\_-

<span id="page-25-1"></span>**[SWS\_Fee\_00174]** dIf the current module status is MEMIF\_UNINIT or MEMIF\_BUSY, the function [Fee\\_Write](#page-24-0) shall reject the job request and return with E\_NOT\_OK.c*[\(RS\\_-](#page-13-9)*

<span id="page-25-3"></span>**[SWS\_Fee\_00026]** dThe FEE module shall execute the write operation asynchronously within the FEE module's main function.c*[\(SRS\\_MemHwAb\\_14010,](#page-14-10) [RS\\_-](#page-13-9)*

<span id="page-25-8"></span>**[SWS\_Fee\_00123]** dIf development error detection is enabled for the module: the function [Fee\\_Write](#page-24-0) shall check if the module state is MEMIF\_UNINIT. If this is the case, the function [Fee\\_Write](#page-24-0) shall raise the development error [FEE\\_E\\_UNINIT](#page-20-6).c*[\(SRS\\_-](#page-13-1)*

<span id="page-25-4"></span>**[SWS\_Fee\_00144]** dThe function [Fee\\_Write](#page-24-0) shall check if the module state is MEMIF\_BUSY. If this is the case, the function [Fee\\_Write](#page-24-0) shall reject the write request, raise the runtime error [FEE\\_E\\_BUSY](#page-20-7) and return with E\_NOT\_OK.c*[\(RS\\_BRF\\_01048\)](#page-13-9)*

<span id="page-25-6"></span>**[SWS\_Fee\_00138]** dIf development error detection is enabled for the module: the function [Fee\\_Write](#page-24-0) shall check that the given block number is valid (i.e. it has been configured). If this is not the case, the function [Fee\\_Write](#page-24-0) shall raise the development

<span id="page-25-7"></span>**[SWS\_Fee\_00139]** dIf development error detection is enabled for the module: the function [Fee\\_Write](#page-24-0) shall check that the given data pointer is valid (i.e. that it is not NULL). If this is not the case, the function [Fee\\_Write](#page-24-0) shall raise the development error [FEE\\_-](#page-20-10)

<span id="page-25-5"></span>**[SWS\_Fee\_00163]** dIf a write request is rejected by the function [Fee\\_Write](#page-24-0), i.e. requirements [\[SWS\\_Fee\\_00123\]](#page-25-8), [\[SWS\\_Fee\\_00144\]](#page-25-4), [\[SWS\\_Fee\\_00138\]](#page-25-6) or [\[SWS\\_Fee\\_00139\]](#page-25-7) apply, the function [Fee\\_Write](#page-24-0) shall not change the current mod-

5

26 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

JOB\_PENDING and return with E\_OK.c*[\(SRS\\_MemHwAb\\_14010\)](#page-14-10)*

error [FEE\\_E\\_INVALID\\_BLOCK\\_NO](#page-20-8).c*[\(SRS\\_BSW\\_00323\)](#page-13-10)*

<span id="page-25-9"></span>**[SWS\_Fee\_00089] Definition of API function Fee\_Cancel** d

[E\\_PARAM\\_POINTER](#page-20-10).c*[\(SRS\\_BSW\\_00323\)](#page-13-10)*

ule status or job result.c*[\(RS\\_BRF\\_01048\)](#page-13-9)*

<span id="page-25-2"></span>**8.3.4 Fee\_Cancel**

*Service Name* Fee\_Cancel

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service ID [hex]* 0x04

*Syntax* void Fee\_Cancel (

<span id="page-25-0"></span>void )

*[BRF\\_01048\)](#page-13-9)*

*[BRF\\_01048\)](#page-13-9)*

*[BSW\\_00406\)](#page-13-1)*

4

<span id="page-26-3"></span>**[SWS\_Fee\_00124]** dIf development error detection is enabled for the module: the function [Fee\\_Cancel](#page-25-0) shall check if the module state is MEMIF\_UNINIT. If this is the case the function [Fee\\_Cancel](#page-25-0) shall raise the development error [FEE\\_E\\_UNINIT](#page-20-6).c*[\(SRS\\_-](#page-13-1)*

<span id="page-26-4"></span>**[SWS\_Fee\_00080]** dIf the current module status is MEMIF\_BUSY (i.e. the request to cancel a pending job is accepted by the function [Fee\\_Cancel](#page-25-0)), the function [Fee\\_-](#page-25-0) [Cancel](#page-25-0) shall call the cancel function of the underlying flash driver.c*[\(SRS\\_MemHwAb\\_-](#page-14-12)*

<span id="page-26-5"></span>**[SWS\_Fee\_00081]** dIf the current module status is MEMIF\_BUSY (i.e. the request to cancel a pending job is accepted by the function [Fee\\_Cancel](#page-25-0)), the function [Fee\\_-](#page-25-0) [Cancel](#page-25-0) shall reset the FEE module's internal variables to make the module ready for a new job request from the upper layer, i.e. it shall set the module status to MEMIF\_-

<span id="page-26-1"></span>**[SWS\_Fee\_00164]** dIf the current module status is not MEMIF\_BUSY (i.e. the request to cancel a pending job is rejected by the function [Fee\\_Cancel](#page-25-0)), the function [Fee\\_-](#page-25-0) [Cancel](#page-25-0) shall not change the current module status or job result.c*[\(RS\\_BRF\\_01048\)](#page-13-9)*

<span id="page-26-6"></span>**[SWS\_Fee\_00184]** dIf the current module status is not MEMIF\_BUSY (i.e. there is no job to cancel and therefore the request to cancel a pending job is rejected by the function [Fee\\_Cancel](#page-25-0)), the function [Fee\\_Cancel](#page-25-0) shall raise the runtime error [FEE\\_-](#page-20-12)

<span id="page-26-7"></span>5

27 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

*Description* Service to call the cancel function of the underlying flash driver.

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Fee.h

c*[\(SRS\\_MemHwAb\\_14031\)](#page-14-12)*

IDLE.c*[\(SRS\\_MemHwAb\\_14031\)](#page-14-12)*

<span id="page-26-0"></span>**8.3.5 Fee\_GetStatus**

*Service ID [hex]* 0x05

*Parameters (in)* None

*Service Name* Fee\_GetStatus

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

[E\\_INVALID\\_CANCEL](#page-20-12).c*[\(SRS\\_MemHwAb\\_14031\)](#page-14-12)*

*Syntax* MemIf\_StatusType Fee\_GetStatus ( void )

<span id="page-26-2"></span>**[SWS\_Fee\_00090] Definition of API function Fee\_GetStatus** d

*[BSW\\_00406\)](#page-13-1)*

*[14031\)](#page-14-12)*

MEMIF\_IDLE: The FEE module is currently idle. MEMIF\_BUSY: The FEE module is currently busy.

management operations.

MEMIF\_BUSY\_INTERNAL: The FEE module is busy with internal

4

<span id="page-27-5"></span>**[SWS\_Fee\_00034]** dThe function [Fee\\_GetStatus](#page-26-7) shall return MEMIF\_UNINIT if the

<span id="page-27-3"></span>**[SWS\_Fee\_00128]** dThe function [Fee\\_GetStatus](#page-26-7) shall return MEMIF\_IDLE if the module is neither processing a request from the upper layer nor is it doing an internal

<span id="page-27-4"></span>**[SWS\_Fee\_00129]** dThe function [Fee\\_GetStatus](#page-26-7) shall return MEMIF\_BUSY if it is

<span id="page-27-1"></span>**[SWS\_Fee\_00074]** dThe function [Fee\\_GetStatus](#page-26-7) shall return MEMIF\_BUSY\_IN-TERNAL, if an internal management operation is currently ongoing.c*[\(RS\\_BRF\\_01048\)](#page-13-9)*

*Note: Internal management operation may e.g. be a re-organization of the used flash memory (garbage collection). This may imply that the underlying device driver is - at*

5

28 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

currently processing a request from the upper layer.c*[\(RS\\_BRF\\_01048\)](#page-13-9)*

<span id="page-27-2"></span>**[SWS\_Fee\_00091] Definition of API function Fee\_GetJobResult** d

*Syntax* MemIf\_JobResultType Fee\_GetJobResult (

<span id="page-27-6"></span>void )

*Return value* MemIf\_StatusType MEMIF\_UNINIT: The FEE module has not been initialized.

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fee.h

c*[\(SRS\\_BSW\\_00406\)](#page-13-1)*

*least temporarily - busy.*

<span id="page-27-0"></span>**8.3.6 Fee\_GetJobResult**

*Service ID [hex]* 0x06

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Fee\_GetJobResult

*Description* Service to return the status.

management operation.c*[\(RS\\_BRF\\_01048\)](#page-13-9)*

module has not (yet) been initialized.c*[\(SRS\\_BSW\\_00406\)](#page-13-1)*

MEMIF\_JOB\_PENDING: The last job is waiting for execution or

MEMIF\_JOB\_FAILED: The last job has not been finished

MEMIF\_BLOCK\_INCONSISTENT: The requested block is

MEMIF\_BLOCK\_INVALID: The requested block has been invalidated, the requested read operation can not be performed.

inconsistent, it may contain corrupted data.

MEMIF\_JOB\_CANCELED: The last job has been canceled (which

4 *Return value* MemIf\_JobResultType MEMIF\_JOB\_OK: The last job has been finished successfully.

*Description* Service to query the result of the last accepted job issued by the upper layer software.

the last job has been finished successfully.c*[\(RS\\_BRF\\_01048\)](#page-13-9)*

FAILED if the last job has failed.c*[\(RS\\_BRF\\_01048\)](#page-13-9)*

<span id="page-28-0"></span>**[SWS\_Fee\_00035]** dThe function [Fee\\_GetJobResult](#page-27-6) shall return MEMIF\_JOB\_OK if

<span id="page-28-2"></span>**[SWS\_Fee\_00156]** dThe function [Fee\\_GetJobResult](#page-27-6) shall return MEMIF\_JOB\_- PENDING if the requested job is still waiting for execution or is currently being exe-

<span id="page-28-7"></span>**[SWS\_Fee\_00157]** dThe function [Fee\\_GetJobResult](#page-27-6) shall return MEMIF\_JOB\_- CANCELED if the last job has been canceled by the upper layer.c*[\(SRS\\_MemHwAb\\_-](#page-14-12)*

<span id="page-28-3"></span>**[SWS\_Fee\_00158]** dThe function [Fee\\_GetJobResult](#page-27-6) shall return MEMIF\_JOB\_-

<span id="page-28-5"></span>**[SWS\_Fee\_00159]** dThe function [Fee\\_GetJobResult](#page-27-6) shall return MEMIF\_BLOCK\_- INCONSISTENT if the requested block is found to be inconsistent.c*[\(SRS\\_MemHwAb\\_-](#page-14-7)*

<span id="page-28-6"></span>**[SWS\_Fee\_00160]** dThe function [Fee\\_GetJobResult](#page-27-6) shall return MEMIF\_BLOCK\_- INVALID if the requested block has been invalidated by the upper layer.c*[\(SRS\\_MemH-](#page-14-13)*

<span id="page-28-1"></span>**[SWS\_Fee\_00155]** dOnly those jobs which have been requested directly by the upper layer shall have influence on the job result returned by the function [Fee\\_GetJobRe](#page-27-6)[sult](#page-27-6). I.e. jobs which are issued by the FEE module itself in the course of internal

<span id="page-28-4"></span>**[SWS\_Fee\_00125]** dIf development error detection is enabled for the module: the function [Fee\\_GetJobResult](#page-27-6) shall check if the module state is MEMIF\_UNINIT. If this is the case, the function [Fee\\_GetJobResult](#page-27-6) shall raise the development error [FEE\\_-](#page-20-6)

29 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

The management of block inconsistency is specified in chapter [7.1.5.](#page-19-2)

management operations shall not alter the job result.c*[\(RS\\_BRF\\_01048\)](#page-13-9)*

*Available via* Fee.h

cuted.c*[\(RS\\_BRF\\_01048\)](#page-13-9)*

*[14031\)](#page-14-12)*

*[14014\)](#page-14-7)*

*[wAb\\_14028\)](#page-14-13)*

[E\\_UNINIT](#page-20-6).c*[\(SRS\\_BSW\\_00406\)](#page-13-1)*

c*[\(RS\\_BRF\\_01048\)](#page-13-9)*

currently being executed.

successfully (it failed).

means it failed).

E\_NOT\_OK: The requested job has not been accepted by the

<span id="page-29-1"></span>**8.3.7 Fee\_InvalidateBlock**

*Service ID [hex]* 0x07

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fee.h

c*[\(SRS\\_MemHwAb\\_14028\)](#page-14-13)*

ingly.c*[\(SRS\\_MemHwAb\\_14028\)](#page-14-13)*

error [FEE\\_E\\_UNINIT](#page-20-6).c*[\(SRS\\_BSW\\_00406\)](#page-13-1)*

*[14009\)](#page-14-3)*

*specification.*

*[\(RS\\_BRF\\_01048\)](#page-13-9)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service Name* Fee\_InvalidateBlock

)

*Description* Service to invalidate a logical block.

<span id="page-29-6"></span>**[SWS\_Fee\_00092] Definition of API function Fee\_InvalidateBlock** d

*Parameters (in)* BlockNumber Number of logical block, also denoting start address of that block

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

<span id="page-29-4"></span>**[SWS\_Fee\_00036]** dThe function [Fee\\_InvalidateBlock](#page-29-0) shall take the block number and calculate the corresponding memory block address.c*[\(SRS\\_MemHwAb\\_-](#page-14-3)*

<span id="page-29-5"></span>**[SWS\_Fee\_00037]** dThe function [Fee\\_InvalidateBlock](#page-29-0) shall invalidate the requested block [BlockNumber](#page-29-8) by calling the erase function of the underlying device driver and / or by changing some module internal management information accord-

*Note: How exactly the requested block is invalidated depends on the module's implementation and will not be further detailed in this specification. The internal management information has to be stored in NV memory since it has to be resistant against resets. What this information is and how it is stored will not be further detailed in this*

<span id="page-29-3"></span>**[SWS\_Fee\_00126]** dIf development error detection is enabled for the module: the function [Fee\\_InvalidateBlock](#page-29-0) shall check if the module status is MEMIF\_UNINIT. If this is the case, the function [Fee\\_InvalidateBlock](#page-29-0) shall raise the development

<span id="page-29-2"></span>**[SWS\_Fee\_00145]** dThe function [Fee\\_InvalidateBlock](#page-29-0) shall check if the module status is MEMIF\_BUSY. If this is the case, the function [Fee\\_InvalidateBlock](#page-29-0) shall reject the request, raise the runtime error [FEE\\_E\\_BUSY](#page-20-7) and return with E\_NOT\_OK.c

<span id="page-29-7"></span>**[SWS\_Fee\_00192]** dThe function [Fee\\_InvalidateBlock](#page-29-0) shall check if the module state is MEMIF\_IDLE or MEMIF\_BUSY\_INTERNAL. If this is the case the module shall accept the invalidation request and shall return E\_OK to the caller. The block invalida-

30 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

<span id="page-29-8"></span>in flash memory.

*Syntax* Std\_ReturnType Fee\_InvalidateBlock (

<span id="page-29-0"></span>uint16 BlockNumber

tion shall be executed asynchronously in the module's main function as soon as the module has finished the internal management operation.c*[\(SRS\\_MemHwAb\\_14028\)](#page-14-13)*

<span id="page-30-1"></span>**[SWS\_Fee\_00193]** dThe FEE module shall execute the block invalidation request

<span id="page-30-2"></span>**[SWS\_Fee\_00140]** dIf development error detection is enabled for the module: the function [Fee\\_InvalidateBlock](#page-29-0) shall check that the given block number is valid (i.e. it has been configured). If this is not the case, the function [Fee\\_InvalidateBlock](#page-29-0) shall raise the development error [FEE\\_E\\_INVALID\\_BLOCK\\_NO](#page-20-8).c*[\(SRS\\_BSW\\_00323\)](#page-13-10)*

<span id="page-30-5"></span>**[SWS\_Fee\_00165]** dIf an invalidation request is rejected by the function [Fee\\_-](#page-29-0) [InvalidateBlock](#page-29-0), i.e. requirements [\[SWS\\_Fee\\_00126\]](#page-29-3), [\[SWS\\_Fee\\_00140\]](#page-30-2) or [\[SWS\\_Fee\\_00145\]](#page-29-2) apply, the function [Fee\\_InvalidateBlock](#page-29-0) shall not change the

asynchronously within the FEE module's main function.c*[\(RS\\_BRF\\_01812\)](#page-13-12)*

current module status or job result.c*[\(SRS\\_MemHwAb\\_14028\)](#page-14-13)*

<span id="page-30-4"></span>**[SWS\_Fee\_00093] Definition of API function Fee\_GetVersionInfo** d

<span id="page-30-6"></span>Std\_VersionInfoType\* VersionInfoPtr

*Parameters (out)* VersionInfoPtr Pointer to standard version information structure.

the development error [FEE\\_E\\_PARAM\\_POINTER](#page-20-10).c*[\(SRS\\_BSW\\_00323\)](#page-13-10)*

<span id="page-30-3"></span>**[SWS\_Fee\_00147]** dIf development error detection is enabled for the module: the function [Fee\\_GetVersionInfo](#page-30-6) shall check that the given data pointer is valid (i.e. that it is not NULL). If this is not the case, the function [Fee\\_GetVersionInfo](#page-30-6) shall raise

31 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

*Description* Service to return the version information of the FEE module.

<span id="page-30-0"></span>**8.3.8 Fee\_GetVersionInfo**

*Service ID [hex]* 0x08

*Return value* None

*Available via* Fee.h

c*[\(SRS\\_BSW\\_00407\)](#page-13-13)*

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* Fee\_GetVersionInfo

*Syntax* void Fee\_GetVersionInfo (

)

E\_NOT\_OK: The requested job has not been accepted by the

<span id="page-31-1"></span>**8.3.9 Fee\_EraseImmediateBlock**

*Service ID [hex]* 0x09

*Parameters (inout)* None *Parameters (out)* None

*Available via* Fee.h

c*[\(SRS\\_MemHwAb\\_14032\)](#page-14-14)*

*[14009\)](#page-14-3)*

*Sync/Async* Asynchronous *Reentrancy* Non Reentrant

*Service Name* Fee\_EraseImmediateBlock

<span id="page-31-0"></span>)

*Description* Service to erase a logical block.

*Syntax* Std\_ReturnType Fee\_EraseImmediateBlock ( uint16 BlockNumber

<span id="page-31-8"></span>**[SWS\_Fee\_00094] Definition of API function Fee\_EraseImmediateBlock** d

*Parameters (in)* BlockNumber Number of logical block, also denoting start address of that block in EEPROM.

*Return value* Std\_ReturnType E\_OK: The requested job has been accepted by the module.

module.

*Note: The function* [Fee\\_EraseImmediateBlock](#page-31-0) *shall only be called by e.g. diagnostic or similar system service to pre-erase the area for immediate data if necessary.*

<span id="page-31-6"></span>**[SWS\_Fee\_00066]** dThe function [Fee\\_EraseImmediateBlock](#page-31-0) shall take the block number and calculate the corresponding memory block address.c*[\(SRS\\_MemHwAb\\_-](#page-14-3)*

<span id="page-31-7"></span>**[SWS\_Fee\_00067]** dThe function [Fee\\_EraseImmediateBlock](#page-31-0) shall ensure that the FEE module can write immediate data. Whether this involves physically erasing a memory area and therefore calling the erase function of the underlying driver depends

<span id="page-31-5"></span>**[SWS\_Fee\_00127]** dIf development error detection is enabled for the module: the function [Fee\\_EraseImmediateBlock](#page-31-0) shall check if the module state is MEMIF\_UNINIT. If this is the case, the function [Fee\\_EraseImmediateBlock](#page-31-0) shall raise the develop-

<span id="page-31-2"></span>**[SWS\_Fee\_00146]** dThe function [Fee\\_EraseImmediateBlock](#page-31-0) shall check if the module state is MEMIF\_BUSY. If this is the case, the function [Fee\\_EraseImmedi](#page-31-0)[ateBlock](#page-31-0) shall reject the erase request, raise the runtime error [FEE\\_E\\_BUSY](#page-20-7) and

<span id="page-31-3"></span>**[SWS\_Fee\_00068]** dIf development error detection is enabled for the module: the function [Fee\\_EraseImmediateBlock](#page-31-0) shall check whether the addressed logical block is configured as containing immediate data ([FeeImmediateData](#page-47-1) == TRUE). If not, the function [Fee\\_EraseImmediateBlock](#page-31-0) shall raise the development error [FEE\\_E\\_IN-](#page-20-8)

<span id="page-31-4"></span>**[SWS\_Fee\_00141]** dIf development error detection is enabled for the module: the function [Fee\\_EraseImmediateBlock](#page-31-0) shall check that the given block number is valid (i.e.

32 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

on the implementation of the module.c*[\(SRS\\_MemHwAb\\_14013\)](#page-14-6)*

ment error [FEE\\_E\\_UNINIT](#page-20-6).c*[\(SRS\\_BSW\\_00406\)](#page-13-1)*

return with E\_NOT\_OK.c*[\(RS\\_BRF\\_01048\)](#page-13-9)*

[VALID\\_BLOCK\\_NO](#page-20-8).c*[\(SRS\\_BSW\\_00323\)](#page-13-10)*

it has been configured). If this is not the case, the function [Fee\\_EraseImmediate-](#page-31-0)[Block](#page-31-0) shall raise the development error [FEE\\_E\\_INVALID\\_BLOCK\\_NO](#page-20-8).c*[\(SRS\\_BSW\\_-](#page-13-10)*

<span id="page-32-3"></span>**[SWS\_Fee\_00166]** dIf a erase request is rejected by the function [Fee\\_Era](#page-31-0)[seImmediateBlock](#page-31-0), i.e. requirements [\[SWS\\_Fee\\_00068\]](#page-31-3), [\[SWS\\_Fee\\_00127\]](#page-31-5), [\[SWS\\_Fee\\_00141\]](#page-31-4) or [\[SWS\\_Fee\\_00146\]](#page-31-2) apply, the function [Fee\\_EraseImmediate-](#page-31-0)[Block](#page-31-0) shall not change the current module status or job result.c*[\(SRS\\_MemHwAb\\_-](#page-14-14)*

This chapter lists all functions provided by the Fee module to lower layer modules.

<span id="page-32-2"></span>**[SWS\_Fee\_00095] Definition of callback function Fee\_JobEndNotification** d

*Description* Service to report to this module the successful end of an asynchronous operation.

The underlying flash driver shall call the function [Fee\\_JobEndNotification](#page-32-4) to re-

33 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

*configuration of the involved modules meets those requirements.*

*Note: Depending on the implementation of the modules making up the NV memory stack, callback routines provided by the FEE module may be called on interrupt level. The implementation of the FEE module therefore has to make sure that the runtime of those routines is reasonably short, i.e. since callbacks may be propagated upward through several software layers. Whether callback routines are allowable / feasible on interrupt level depends on the project specific needs (reaction time) and limitations (runtime in interrupt context). Therefore, system design has to make sure that the*

*[00323\)](#page-13-10)*

*[14032\)](#page-14-14)*

<span id="page-32-0"></span>**8.4 Callback notifications**

<span id="page-32-1"></span>**8.4.1 Fee\_JobEndNotification**

*Service ID [hex]* 0x10

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Fee.h

c*[\(RS\\_BRF\\_01064\)](#page-13-14)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-32-4"></span>*Service Name* Fee\_JobEndNotification

*Syntax* void Fee\_JobEndNotification ( void )

port the successful end of an asynchronous operation.

<span id="page-33-7"></span>**[SWS\_Fee\_00052]** dThe function [Fee\\_JobEndNotification](#page-32-4) shall perform any necessary block management operations and subsequently call the job end notification

<span id="page-33-8"></span>**[SWS\_Fee\_00142]** dIf the job result is currently MEMIF\_JOB\_PENDING, the function [Fee\\_JobEndNotification](#page-32-4) shall set the job result to MEMIF\_JOB\_OK, else it shall

<span id="page-33-0"></span>**[SWS\_Fee\_00194]** dThe function [Fee\\_JobEndNotification](#page-32-4) shall perform any necessary block management and error handling operations and subsequently call the job error notification routine of the upper layer module if configured.c*[\(RS\\_BRF\\_01064\)](#page-13-14)*

Note: The function [Fee\\_JobEndNotification](#page-32-4) shall be callable on interrupt level.

These functions are directly called by the Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non re-

<span id="page-33-6"></span>**[SWS\_Fee\_00097] Definition of scheduled function Fee\_MainFunction** d

*Description* Service to handle the requested read / write / erase jobs and the internal management

<span id="page-33-1"></span>**[SWS\_Fee\_00169]** dIf the module initialization (started in the function [Fee\\_Init](#page-22-0)) is completed in the module's main function, the function [Fee\\_MainFunction](#page-33-9) shall set the module status from MEMIF\_UNINIT to MEMIF\_IDLE once initialization of the mod-

<span id="page-33-4"></span>**[SWS\_Fee\_00057]** dThe function [Fee\\_MainFunction](#page-33-9) shall asynchronously handle the read / write / erase / invalidate jobs requested by the upper layer and internal

<span id="page-33-5"></span>**[SWS\_Fee\_00075]** dThe function [Fee\\_MainFunction](#page-33-9) shall check, whether the block requested for reading has been invalidated by the upper layer module. If so, the function [Fee\\_MainFunction](#page-33-9) shall set the job result to MEMIF\_BLOCK\_INVALID and call

34 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

routine of the upper layer module if configured.c*[\(RS\\_BRF\\_01064\)](#page-13-14)*

leave the job result untouched.c*[\(RS\\_BRF\\_01064\)](#page-13-14)*

<span id="page-33-2"></span>**8.5 Scheduled functions**

<span id="page-33-3"></span>**8.5.1 Fee\_MainFunction**

*Service ID [hex]* 0x12

c*[\(RS\\_BRF\\_01048\)](#page-13-9)*

*Available via* SchM\_Fee.h

*Service Name* Fee\_MainFunction

*Syntax* void Fee\_MainFunction ( void )

<span id="page-33-9"></span>operations.

ule has been successfully finished.c*[\(SRS\\_BSW\\_00101\)](#page-13-8)*

management operations.c*[\(RS\\_BRF\\_01048\)](#page-13-9)*

entrant.

been configured then this callout shall be called.

the address area referenced by the addressAreaId. Cancelling affects only jobs in pending state. For any other states, the request will be ignored.

memory content of the provided address area. The job terminates, if all bytes matched or a difference was detected. The result of this service can be retrieved using the MemAcc\_GetJobResult() API. If the compare operation determined a mismatch, the result code is MEMACC\_INCONSISTENT.

Triggers an erase job of the given area defined by targetAddress and length. The result of this service can be retrieved using the Mem\_GetJobResult API. If the erase operation was successful, the result of the job is MEM\_JOB\_OK. If the erase operation failed, e.g. due to a hardware issue, the result of the

**Tags:** atp.Status=draft

job is MEM\_JOB\_FAILED.

area referenced by addressAreaId.

the error notification routine of the upper layer if configured.c*[\(RS\\_BRF\\_01048,](#page-13-9) [SRS\\_-](#page-14-13)*

<span id="page-34-3"></span>**[SWS\_Fee\_00023]** dThe function [Fee\\_MainFunction](#page-33-9) shall check the consistency of the logical block being read before notifying the caller. If an inconsistency of the read data is detected or if the requested block can't be found, the function [Fee\\_-](#page-33-9) [MainFunction](#page-33-9) shall set the job result to MEMIF\_BLOCK\_INCONSISTENT and call the error notification routine of the upper layer if configured.c*[\(SRS\\_MemHwAb\\_14014,](#page-14-7)*

This chapter defines all interfaces which are required to fulfill the core functionality of

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

MemAcc\_Cancel MemAcc.h Triggers a cancel operation of the pending job for

MemAcc\_Compare (draft) MemAcc.h Triggers a job to compare the passed data to the

MemAcc\_Erase MemAcc.h Triggers an erase job of the given area.

MemAcc\_GetJobResult MemAcc.h Returns the consolidated job result of the address

5

35 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

<span id="page-34-2"></span>**[SWS\_Fee\_00105] Definition of mandatory interfaces in module Fee** d

*API Function Header File Description*

Note: In this case, the upper layer must not use the contents of the data buffer.

In this chapter all interfaces required from other modules are listed.

*[MemHwAb\\_14028\)](#page-14-13)*

*[SRS\\_MemHwAb\\_14015,](#page-14-15) [SRS\\_MemHwAb\\_14016\)](#page-14-16)*

<span id="page-34-0"></span>**8.6 Expected interfaces**

<span id="page-34-1"></span>**8.6.1 Mandatory Interfaces**

the module.

address into the referenced destination data buffer. The result of this service can be retrieved using the MemAcc\_GetJobResult API. If the read operation was successful, the result of the job is MEMACC\_ OK. If the read operation failed, the result of the job is either MEMACC\_FAILED in case of a general error or MEMACC\_ECC\_CORRECTED/MEMACC\_ ECC\_UNCORRECTED in case of a correctable/

provided address area with given address and length. The result of this service can be retrieved using the MemAcc\_GetJobResult API. If the write operation was successful, the job result is MEMACC\_OK. If there was an issue writing the

erased and writeable. The result of this service can be retrieved using the MemAcc\_GetJobResult API. If the address area defined by targetAddress and length is blank, the result is MEMACC\_OK, otherwise the result is MEMACC\_INCONSISTENT.

data, the result is MEMACC\_FAILED.

uncorrectable ECC error.

4

MemAcc\_Read MemAcc.h Triggers a read job to copy data from the source

MemAcc\_Write MemAcc.h Triggers a write job to store the passed data to the

This chapter defines all interfaces which are required to fulfill an optional functionality

<span id="page-35-2"></span>**[SWS\_Fee\_00104] Definition of optional interfaces in module Fee** d

Det\_ReportError Det.h Service to report development errors.

MemAcc\_BlankCheck MemAcc.h Checks if the passed address space is blank, i.e.

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a callback function. The names of this kind of interfaces

*Note: Depending on the implementation of the modules making up the NV memory stack, callback routines invoked by the FEE module may be called on interrupt level. The implementor of the module providing these routines therefore has to make sure that their runtime is reasonably short, i.e. since callbacks may be propagated upward through several software layers. Whether callback routines are allowable / feasible on interrupt level depends on the project specific needs (reaction time) and limitations*

36 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

*API Function Header File Description*

*API Function Header File Description*

c*[\(SRS\\_BSW\\_00384\)](#page-13-15)*

c*[\(SRS\\_BSW\\_00384\)](#page-13-15)*

<span id="page-35-1"></span>**8.6.3 Configurable interfaces**

are not fixed because they are configurable.

of the module.

<span id="page-35-0"></span>**8.6.2 Optional Interfaces**

*(runtime in interrupt context). Therefore system design has to make sure that the*

<span id="page-36-0"></span>**[SWS\_Fee\_00055]** dThe FEE module shall call the function defined in the configuration parameter [FeeNvmJobEndNotification](#page-44-0) upon successful end of an asynchronous

The function defined in the configuration parameter [FeeNvmJobEndNotification](#page-44-0)

<span id="page-36-1"></span>**[SWS\_Fee\_00056]** dThe FEE module shall call the function defined in the configuration parameter [FeeNvmJobEndNotification](#page-44-0) upon failure of an asynchronous operation and after performing all necessary internal management and error handling operations:

• Erase job for immediate data finished & failed (see [\[SWS\\_Fee\\_00067\]](#page-31-7))

The function defined in the configuration parameter [FeeNvmJobEndNotification](#page-44-0)

37 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

operation and after performing all necessary internal management operations:

• Erase job for immediate data finished & OK (see [\[SWS\\_Fee\\_00067\]](#page-31-7))

• Read job finished & failed (e.g. block invalid or inconsistent)

• Write job finished & failed & block marked as invalid

• Invalidation of memory block finished & failed

*configuration of the involved modules meets those requirements.*

• Write job finished & OK & block marked as valid

• Invalidation of memory block finished & OK

• Read job finished & OK

shall be callable on interrupt level.

shall be callable on interrupt level.

c*[\(RS\\_BRF\\_01064\)](#page-13-14)*

c*[\(RS\\_BRF\\_01064\)](#page-13-14)*

Note: For a vendor specific library, the following sequence diagrams are valid only insofar as they show the relation to the calling modules (Ecu\_StateManager[\[3\]](#page-10-5) and memory abstraction interface[\[4\]](#page-10-6)). The calling relations from a memory abstraction module to an

The following figure shows the call sequence for the [Fee\\_Init](#page-22-0) routine. It is different from that of all other services of this module as it is not called by the NVRAM manager

Fee\_MainFunction()

Fee\_MainFunction()

**Figure 9.1: Sequence diagram of [Fee\\_Init](#page-22-0)**

38 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

Fee\_MainFunction()

Fee\_MainFunction()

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

Fee\_Init()

Fee\_Init(const Fee\_ConfigType\*)

and not called via the memory abstraction interface.

<span id="page-37-0"></span>**9 Sequence diagrams**

<span id="page-37-1"></span>**9.1 Fee\_Init**

alt

«module» EcuM

[synchronous initialization]

[asynchronous initialization]

loop

«module» MemAcc

MemAcc\_Write(Std\_ReturnType, MemAcc\_AddressAreaIdType, MemAcc\_AddressType, const MemAcc\_DataType\*, MemAcc\_LengthType)

Mem\_MainFunction()

Mem\_MainFunction()

Mem\_GetJobResult()

Mem\_InstanceIdType)

Mem\_Write()

Mem\_Write(Std\_ReturnType,

Mem\_InstanceIdType, Mem\_AddressType, const Mem\_DataType\*, Mem\_LengthType)

Mem\_GetJobResult(Mem\_JobResultType,

The following figure shows exemplarily the call sequence for the [Fee\\_Write](#page-24-0) service. This sequence diagram also applies to the other asynchronous services of this module.

> «module» Fee

Fee\_Write(Std\_ReturnType, uint16, const uint8\*)

«module» MemIf

MemAcc\_MainFunction()

**Figure 9.2: Sequence diagram of [Fee\\_Write](#page-24-0)**

The following figure shows as an example the call sequence for a canceled [Fee\\_-](#page-24-0) [Write](#page-24-0) service and a subsequent new [Fee\\_Write](#page-24-0) request. This sequence diagram shows that [Fee\\_Cancel](#page-25-0) is asynchronous w.r.t. the underlying hardware while itself

39 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

MemAcc\_MainFunction()

NvM\_JobEndNotification()

NvM\_JobEndNotification()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

Fee\_Write()

Fee\_JobEndNotification()

Fee\_JobEndNotification()

MemAcc\_Write()

<span id="page-38-0"></span>**9.2 Fee\_Write**

loop MemAcc\_MainFunction

<span id="page-38-1"></span>**9.3 Fee\_Cancel**

being synchronous.

BSW Task (OS task or cyclic call)

MemIf\_Write(Std\_ReturnType, uint16, uint16, const uint8\*)

MemIf\_Write()

«module» NvM

AUTOSAR CP R23-11

«module» Mem

«module» Mem

-

-

Mem\_GetJobResult(Mem\_JobResultType,

Mem\_MainFunction()

Mem\_MainFunction()

Mem\_Write()

Mem\_Write(Std\_ReturnType, Mem\_InstanceIdType, Mem\_AddressType, const Mem\_DataType\*, Mem\_LengthType)

Mem\_GetJobResult()

Mem\_InstanceIdType)

-

-

  -

 - 

 

 

-

-

 

 

 #

 ! " - -

 

 

 

 

«module» MemAcc

MemAcc\_Write(Std\_ReturnType, MemAcc\_AddressAreaIdType, MemAcc\_AddressType, const MemAcc\_DataType\*, MemAcc\_LengthType)

«module» Fee

MemAcc\_MainFunction()

Fee\_Cancel()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

MemAcc\_MainFunction()

Fee\_Write(uint16, uint8\*)

Fee\_Write()

**Figure 9.3: Part 1 of sequence diagram of [Fee\\_Cancel](#page-25-0)**

40 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

###

Fee\_JobEndNotification()

Fee\_JobEndNotification()

MemAcc\_Cancel(MemAcc\_AddressAreaIdType) Fee\_Cancel(void)

MemAcc\_Write()

MemAcc\_Cancel()

«module» MemIf

BSW Task (OS task or cyclic call)

MemIf\_Write(uint8, uint16, uint8\*)

MemIf\_Write()

MemIf\_Cancel()

MemIf\_Cancel(DeviceIndex)

«module» NvM

loop MemAcc\_MainFunction

AUTOSAR CP R23-11

«Peripheral» Flash Memory

«module» Mem

«module» Fee

MemAcc\_MainFunction()

Fee\_Write(Std\_ReturnType, uint16, const uint8\*)

MemAcc\_MainFunction()

 

MemAcc\_Write()

**Figure 9.4: Part 2 of sequence diagram of [Fee\\_Cancel](#page-25-0)**

41 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

 

MemAcc\_MainFunction()

MemAcc\_MainFunction()

Fee\_Write()

«module» MemAcc

«module» MemIf

BSW Task (OS task or cyclic call)

[no further request until next main function cycle]

[request issued before next main function cycle is due]

MemIf\_Write(Std\_ReturnType, uint16, uint16, const uint8\*)

MemIf\_Write()

«module» NvM

alt request pending

AUTOSAR CP R23-11

-

 - 

 

-

Mem\_Write(Std\_ReturnType, Mem\_InstanceIdType, Mem\_AddressType, const Mem\_DataType\*, Mem\_LengthType)

Mem\_MainFunction() Mem\_Write()

Mem\_MainFunction()

Mem\_GetJobResult()

MemAcc\_Write(Std\_ReturnType, MemAcc\_AddressAreaIdType, MemAcc\_AddressType, const MemAcc\_DataType\*, MemAcc\_LengthType)

Mem\_GetJobResult(Mem\_JobResultType, Mem\_InstanceIdType)

-

 

-

 -

 

 

 

«Peripheral» Flash Memory

<span id="page-41-0"></span>**10 Configuration specification**

of the parameters describe Chapter [7](#page-15-0) and Chapter [8.](#page-21-0)

**SWS Item [ECUC\_Fee\_00154]**

**Supported Config Variants** VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

**Module Name** Fee

**Post-Build Variant Support** false

<span id="page-41-2"></span>**10.1.1 Fee**

**Included Containers**

<span id="page-41-1"></span>**10.1 Containers and configuration parameters**

The following chapters summarize all configuration parameters. The detailed meanings

**Description** Configuration of the Fee (Flash EEPROM Emulation) module.

[FeeBlockConfiguration](#page-46-5) 1..\* Configuration of block specific parameters for the Flash

[FeeGeneral](#page-42-1) 1 Container for general parameters. These parameters are not

42 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

[FeePublishedInformation](#page-48-2) 1 Additional published parameters not covered by Common

<span id="page-41-3"></span>EEPROM Emulation module.

PublishedInformation container.

setting, since they are published information.

Note that these parameters do not have any configuration class

specific to a block.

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

+parameter

+parameter

+parameter

+reference

+parameter

<span id="page-42-1"></span>**Figure 10.1: Overview of configuration parameters of Fee**

**Description** Container for general parameters. These parameters are not specific to a block.

43 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

FeeBufferAlignmentValue: EcucReferenceDef requiresSymbolicNameValue = true

FeeBlockOverhead: EcucIntegerParamDef min = 0

FeeBlockConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+container

**SWS Item [ECUC\_Fee\_00039]**

**Container Name** FeeGeneral **Parent Container** [Fee](#page-41-3)

<span id="page-42-0"></span>**10.1.2 FeeGeneral**

**Configuration Parameters**

+container

+container

FeePublishedInformation: EcucParamConfContainerDef

FeeGeneral: EcucParamConfContainerDef

Fee: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

AUTOSAR CP R23-11

FeeMainFunctionPeriod: EcucFloatParamDef

FeeDevErrorDetect: EcucBooleanParamDef defaultValue = false

min = 0 max = INF

EcucBooleanParamDef defaultValue = false

FeeNvmJobEndNotification: EcucFunctionNameDef lowerMultiplicity = 0

FeePollingMode: EcucBooleanParamDef

MemAccAddressAreaConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

+destination

EcucIntegerParamDef min = 0 max = 65535

**SWS Item [ECUC\_Fee\_00111] Parameter Name** FeeDevErrorDetect **Parent Container** [FeeGeneral](#page-42-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FeeGeneral](#page-42-1)

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parent Container** [FeeGeneral](#page-42-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Fee\_00156] Parameter Name** FeeMinimumReadPageSize

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**SWS Item [ECUC\_Fee\_00153] Parameter Name** FeeMainFunctionPeriod

**Type** EcucFloatParamDef

**Description** Switches the development error detection and notification on or off.

• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

<span id="page-43-0"></span>**Post-build time** –

**Description** The period between successive calls to the main function in seconds.

**Link time** –

**Post-build time** –

**Description** Minimum Page size will be a multiple of the minimum page size. Fee shall align read

**Link time** –

**Post-build time** –

44 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

<span id="page-43-1"></span>requests to this size. **Tags:** atp.Status=draft

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**SWS Item [ECUC\_Fee\_00112] Parameter Name** FeeNvmJobEndNotification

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

true: Polling mode enabled, callback functions (provided to MemAcc module) disabled. false: Polling mode disabled, callback functions (provided to MemAcc module) enabled.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Pre-processor switch to enable and disable the polling mode for this module.

5

45 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

JobErrorNotification).

<span id="page-44-0"></span>JobEndNotification).

**Parent Container** [FeeGeneral](#page-42-1)

**Scope / Dependency** scope: local

**Parent Container** [FeeGeneral](#page-42-1)

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** –

**SWS Item [ECUC\_Fee\_00114] Parameter Name** FeePollingMode **Parent Container** [FeeGeneral](#page-42-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_Fee\_00113] Parameter Name** FeeNvmJobErrorNotification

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

<span id="page-45-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**Description** Parameter determines the alignment of the start address that Fee buffers need to have.

<span id="page-45-1"></span>Value shall be inherited from MemAccBufferAlignmentValue.

**Pre-compile time** X All Variants

information.

**Description** The size in bytes to which logical blocks shall be aligned.

**Tags:** atp.Status=draft

**Type** Symbolic name reference to MemAccAddressAreaConfiguration

**Link time** –

**Post-build time** –

5

46 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

**Pre-compile time** X All Variants

true: Version info API enabled. false: Version info API disabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Post-Build Variant Value** false

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [FeeGeneral](#page-42-1)

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Parent Container** [FeeGeneral](#page-42-1)

**Multiplicity** 1

**Value Configuration Class**

**Post-Build Variant Value** false

**SWS Item [ECUC\_Fee\_00157] Parameter Name** FeeBufferAlignmentValue

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Value Configuration Class**

**SWS Item [ECUC\_Fee\_00116] Parameter Name** FeeVirtualPageSize

**Type** EcucIntegerParamDef

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fee\_00115] Parameter Name** FeeVersionInfoApi **Parent Container** [FeeGeneral](#page-42-1)

**Type** EcucBooleanParamDef

**Value Configuration Class**

<span id="page-46-5"></span>4

**Description** Configuration of block specific parameters for the Flash EEPROM Emulation module.

DATASET\_SELECTION\_BITS

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

<span id="page-46-3"></span><span id="page-46-2"></span>**Post-build time** –

**Link time** –

**Post-build time** –

47 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

<span id="page-46-1"></span><span id="page-46-0"></span>0x0000 and 0xFFFF shall not be used for block numbers (see FEE006). Range: min = 2ˆNVM\_DATASET\_SELECTION\_BITS max = 0xFFFF -2ˆNVM\_

block numbers shall also be left out to ease implementation.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Note: Depending on the number of bits set aside for dataset selection several other

**Scope / Dependency** scope: local

<span id="page-46-4"></span>**10.1.3 FeeBlockConfiguration**

**Parent Container** [Fee](#page-41-3)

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

**SWS Item [ECUC\_Fee\_00148] Parameter Name** FeeBlockSize

**Parent Container** [FeeBlockConfiguration](#page-46-5) **Description** Size of a logical block in bytes.

**Type** EcucIntegerParamDef

**Configuration Parameters**

**SWS Item [ECUC\_Fee\_00040] Container Name** FeeBlockConfiguration

**SWS Item [ECUC\_Fee\_00150] Parameter Name** FeeBlockNumber **Parent Container** [FeeBlockConfiguration](#page-46-5) **Description** Block identifier (handle).

**No Included Containers**

<span id="page-47-1"></span>true: Block contains immediate data. false: Block does not contain immediate data.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

<span id="page-47-0"></span>**Post-build time** –

**Link time** –

**Post-build time** –

**SWS Item [ECUC\_Fee\_00151] Parameter Name** FeeImmediateData **Parent Container** [FeeBlockConfiguration](#page-46-5) **Description** Marker for high priority data.

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_Fee\_00155] Parameter Name** FeeMemAccAddressArea **Parent Container** [FeeBlockConfiguration](#page-46-5)

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Fee\_00110] Parameter Name** FeeNumberOfWriteCycles **Parent Container** [FeeBlockConfiguration](#page-46-5)

**Type** EcucIntegerParamDef **Range** 0 .. 4294967295

**Description** Number of write cycles required for this block.

**Description** Reference to the MemAccAddressAreaConfiguration. **Tags:** atp.Status=draft

**Type** Symbolic name reference to MemAccAddressAreaConfiguration

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

48 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

**Value Configuration Class**

FeeBlockNumber: EcucIntegerParamDef

symbolicNameValue = true

FeeImmediateData: EcucBooleanParamDef

> MemAccAddressAreaConfiguration: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 65535

MemAccAddressAreaId: EcucIntegerParamDef

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

+parameter

max = 65534 min = 1

+parameter

+parameter

+destination

Note that these parameters do not have any configuration class setting, since they are

Note: If the management overhead depends on the block size or block location a formula has to be provided that allows the configurator to calculate the management

FeeBlockConfiguration: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

FeeBlockSize: EcucIntegerParamDef max = 65535 min = 1

FeeNumberOfWriteCycles: EcucIntegerParamDef

FeeMemAccAddressArea: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

**Description** Additional published parameters not covered by CommonPublishedInformation

5

49 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

**Figure 10.2: Overview of configuration parameters of FeeBlockConfiguration**

min = 0 max = 4294967295

+parameter

+reference

<span id="page-48-2"></span>container.

**Description** Management overhead per logical block in bytes.

overhead correctly.

published information.

<span id="page-48-0"></span>**10.2 Published Information**

<span id="page-48-1"></span>**10.2.1 FeePublishedInformation**

**Parent Container** [Fee](#page-41-3)

**Multiplicity** 1

**Range** 0 .. 65535

**Configuration Parameters**

**SWS Item [ECUC\_Fee\_00043] Container Name** FeePublishedInformation

**SWS Item [ECUC\_Fee\_00117] Parameter Name** FeeBlockOverhead **Parent Container** [FeePublishedInformation](#page-48-2)

**Type** EcucIntegerParamDef

+parameter

4

50 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation

Note: If the management overhead depends on the block size or block location a formula has to be provided that allows the configurator to calculate the management

**Value Configuration Class Published Information** X All Variants

overhead correctly.

**Value Configuration Class Published Information** X All Variants

**Default value** – **Post-Build Variant Value** false

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

**No Included Containers**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Fee\_00118] Parameter Name** FeePageOverhead **Parent Container** [FeePublishedInformation](#page-48-2)

**Type** EcucIntegerParamDef

**Description** Management overhead per page in bytes.

<span id="page-50-1"></span>**A Not applicable requirements**

*BSW\_00341, SRS\_BSW\_00334, SRS\_MemHwAb\_14017)*

<span id="page-50-0"></span>**[SWS\_Fee\_NA\_00999]** dThese requirements are not applicable to this specification.c*(SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00171, SRS\_BSW\_00170, SRS\_BSW\_00380, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_- BSW\_00400, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_- BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_- BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_- BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_- BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_- BSW\_00164, SRS\_BSW\_00342, SRS\_BSW\_00160, SRS\_BSW\_00007, SRS\_- BSW\_00300, SRS\_BSW\_00347, SRS\_BSW\_00307, SRS\_BSW\_00314, SRS\_- BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00302, SRS\_BSW\_00328, SRS\_- BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00304, SRS\_BSW\_00378, SRS\_- BSW\_00306, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00359, SRS\_- BSW\_00360, SRS\_BSW\_00330, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_- BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321, SRS\_-*

51 of 51 Document ID 286: AUTOSAR\_CP\_SWS\_FlashEEPROMEmulation