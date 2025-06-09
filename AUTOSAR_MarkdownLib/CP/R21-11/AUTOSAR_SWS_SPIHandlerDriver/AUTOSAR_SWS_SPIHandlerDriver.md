1 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**Document Title** Specification of SPI

**Date Release Changed by Change Description**

Release Management

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 38

Handler/Driver

**Document Change History**

 Chapter 10 diagrams updated New configuration parameter:

 Reworked or rephrased requirements: SWS\_Spi\_00128, SWS\_Spi\_00382, SWS\_Spi\_00360, SWS\_Spi\_00170, SWS\_Spi\_00150, SWS\_Spi\_00185, SWS\_Spi\_00328, SWS\_Spi\_00329, SWS\_Spi\_00154, ECUC\_Spi\_00208, ECUC\_Spi\_00214, ECUC\_Spi\_00202, ECUC\_Spi\_00204, ECUC\_Spi\_00205, ECUC\_Spi\_00234, ECUC\_Spi\_00242, ECUC\_Spi\_00197, ECUC\_Spi\_00198, ECUC\_Spi\_00199, ECUC\_Spi\_00236

SWS\_Spi\_00108, SWS\_Spi\_00155, SWS\_Spi\_00152, SWS\_Spi\_00271, SWS\_Spi\_00008, SWS\_Spi\_00009, SWS\_Spi\_00010, SWS\_Spi\_00063, SWS\_Spi\_00064, SWS\_Spi\_00344 Editorial changes, errors descriptions updated, SpiDataWidth up to 64bits

ECUC\_Spi\_00249

Removed requirements:

2 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**Document Change History**

Error sections refactored

Removed requirements:

SWS\_Spi\_00064

published

Editorial changes

runtime errors

SWS\_Spi\_00039

SWS\_Spi\_00148 Requirements updated:

Editorial changes

Editorial changes

Requirements removed:

the values specified

SWS\_Spi\_00082 removed

New configuration parameters:

SWS\_Spi\_00247, SWS\_Spi\_00248

SWS\_Spi\_00008, SWS\_Spi\_00009, SWS\_Spi\_00010, SWS\_Spi\_00063 and

Chapter 8.2: enumeration types have

Changed Document Status from Final to

SPI\_E\_SEQ\_PENDING are migrated to

SPI\_E\_SEQ\_IN\_PROCESS and

The notion of prearranged bus is re-

Modified or removed requirements:

SWS\_Spi\_00135, SWS\_Spi\_00324,

Restored requirement: SWS\_Spi\_00035

SWS\_Spi\_00339, SWS\_Spi\_00191, SWS\_Spi\_00367, SWS\_Spi\_00239, SWS\_Spi\_00056, SWS\_Spi\_00076,

SWS\_Spi\_00999, SWS\_Spi\_00092 Improvement of the traceability with SRS BSW General requirements

Debugging support marked as obsolete

Cleanup of requirements chapter

moved to simplify the use

**Date Release Changed by Change Description**

Release Management

Release Management

Release

Release

Release

Release

Management

Management

Management

Management

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

Added SWS\_Spi\_00383,

SWS\_Spi\_00386 and ECUC\_Spi\_00243

CallbackHeaderFile

Editorial changes

Editorial changes

mentation

bytes

General Rollout

SWS\_Spi\_00384, SWS\_Spi\_00385,

New configuration parameter SpiUser-

 Description for Spi\_AsyncTransmit and Spi\_SyncTransmit development errors

for already ongoing transmission Clarification of Spi Channel width and

Removed chapter(s) on change docu-

 Added chapter 7.6 and 7.7, table from chapter 7.4 moved to chapter 7.7

 ECUC\_Spi\_00180, ECUC\_Spi\_00204 Lengh is in data elements instead of

SPI hardware error is applicable for

sync and async transmits

data access type relation

 ECUC\_Spi\_00242 (added) ECUC\_Spi\_00240 (added) SWS\_Spi\_00189 (modified)

SWS\_Spi\_00129 removed,

SWS\_Spi\_00128 reformulated

MemMap header file remname

Added Subchapter 3.x due to SWS

3 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**Document Change History**

**Date Release Changed by Change Description**

Management

Release

Release

Release Management

Administration

Management

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

SWS\_Spi\_00002, SWS\_Spi\_00046, SWS\_Spi\_00129, SWS\_Spi\_00233,

SWS\_Spi\_00172, SWS\_Spi\_00289 and SWS\_Spi\_00290, block 2 in chapter

 Removed: requirement SPI083; SPI132, SPI284 and SPI107 removed from

 Corrected:Dem\_EventStatusType in SWS\_Spi\_00191, Spi\_SyncTransmit Syn/Async changed to Synchronous,

SPI\_E\_PARAM\_POINTER in

chapter 10 - SpiCsSelection,

Modified: SWS\_Spi\_00114 and

Reference to MCU in SWS\_Spi\_00244

Added: requirement SWS\_Spi\_00140,

SWS\_Spi\_00194 - SPI\_JOB\_QUEUED state introduced, SWS\_Spi\_00195 with

SWS\_Spi\_00135, chapter 10 - SpiEna-

SWS\_Spi\_00371, SWS\_Spi\_00370

 Updated configuration: base on minmax value for defined parameter; SpiHwUnit belongs to SpiExternalDevice Container; updated

SWS\_Spi\_00371,

error table update

Added SWS\_Spi\_00369,

Removed SPI190, SPI094

SpiTimeClk2Cs

bleCs

and SWS\_Spi\_00342

4 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**Document Change History**

7.2.2

statement

Rephrased: requirement

SWS\_Spi\_00163, SPI 171,

**Date Release Changed by Change Description**

Administration

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

Administration

Splitting and refinement of several re-

 Removal of redundant requirements Introduction of new IDs to allow implementation of debugging concept Inserted UML diagram in chapter 9 Updating of Chapter 10 with the inclusion of 2 new container and the definition of the Chip Select configuration

Updated Chapter 10 with the inclusion

Document meta information extended

 Configuration Specification updating General rephrasing for clarification

Document structure adapted to common

Structure of document changed partly

Release 2.0 SWS Template. Major changes in chapter [10](#page-87-0)

Other changes see chapter 13

Small layout adaptations made

5 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**Document Change History**

quirements

Legal disclaimer revised

Legal disclaimer revised

of CS configuration

 Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

Syntax error

Initial Release

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

6 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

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

10 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

<span id="page-9-0"></span>**1 Introduction and functional overview**

configure the onchip SPI peripheral.

much as possible to ECU needs.

tures configured.

troller Abstraction layer.

the microcontroller.

The SPI Handler/Driver provides services for reading from and writing to devices connected via SPI busses. It provides access to SPI communication to several users (e.g. EEPROM, Watchdog, I/O ASICs). It also provides the required mechanism to

This specification describes the API for a monolithic SPI Handler/Driver. This software module includes handling and driving functionalities. Main objectives of this monolithic SPI Handler/Driver are to take the best of each microcontroller features and to allow implementation optimization depending on static configuration to fit as

Hence, this specification defines selectable levels of functionalities and configurable features to allow the design of a high scalable module that exploits the peculiarities of

SPI Handler/Driver Level of Functionality shall be selected and optional fea-

 SPI Channels shall be defined according to data usage, and they could be buffered inside the SPI Handler/Driver (IB) or provided by the user (EB). SPI Jobs shall be defined according to HW properties (CS), and they will con-

As a final step, Sequences of Jobs shall be defined, in order to transmit data

The SPI Handler/Driver can transmit data frames in asynchronous or synchronous way according to the API function called and the level of functionality selected.

The specification covers the Handler/Driver functionality combined in one single module. One is the SPI handling part that handles multiple access to busses that could be located in the ECU Abstraction layer. The other part is the SPI driver that accesses the microcontroller hardware directly that could be located in the Microcon-

To configure the SPI Handler/Driver these steps shall be followed:

tain a list of channels using those properties.

in a sorted way (priority sorted).

11 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

<span id="page-10-0"></span>**2 Acronyms and abbreviations**

*Acronym: Description:*

CS Chip Select

*Abbreviation: Description:*

*Definition: Description:*

ed.

MISO Master Input Slave Output MOSI Master Output Slave Input

Handler/Driver.

Handler/Driver.

taWidth.

Acronyms and abbreviations which have a local scope and therefore are not con-

DEM Diagnostic Event Manager – module to which production relevant errors are report-

EB Externally buffered channels. Buffers containing data to transfer are outside the SPI

IB Internally buffered channels. Buffers containing data to transfer are inside the SPI

Channel A Channel is a software exchange medium for data that are defined with the same

Job A Job is composed of one or several Channels with the same Chip Select (one chip

for all the Channels) or released for each data frame at SPI bus level. Sequence A Sequence is a number of consecutive Jobs to transmit but it can be rescheduled

interrupted by another Job. A Job has an assigned priority.

Data frame A data frame is the physical frame of bits on the SPI bus in relation with SpiDa-

criteria: Config. Parameters, Number of Data elements with same size and data

select = one external device). A Job is considered atomic and therefore cannot be

Depending on the configuration, the CS may be kept asserted for the whole job (so

between Jobs using a priority mechanism. A Sequence transmission is interruptible (by another Sequence transmission) or not depending on a static configuration.

SPI Serial Peripheral Interface. It is exactly defined hereafter in this document.

tained in the AUTOSAR glossary must appear in a local glossary.

DET Default Error Tracer – module to which errors are reported.

ID Identification Number of an element (Channel, Job, Sequence).

pointers (Source & Destination) or location.

12 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

<span id="page-11-0"></span>**3 Related documentation**

**[1]** Layered Software Architecture

**[2]** General Requirements on SPAL

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

**[4]** Specification of Default Error Tracer

**[5]** Specification of ECU Configuration

**[6]** Requirements on SPI Handler/Driver

AUTOSAR\_TR\_Glossary.pdf

<span id="page-11-4"></span>AUTOSAR\_SWS\_MCUDriver .pdf

AUTOSAR\_SWS\_PORTDriver

AUTOSAR\_TR\_BSWModuleList

AUTOSAR\_SWS\_StandardTypes.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-11-2"></span>**3.2 Related standards and norms**

<span id="page-11-3"></span>**[14]** General Specification of Basic Software Modules

**[11]** Basic Software Module Description Template,

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

**[9]** Specification of MCU Driver

<span id="page-11-5"></span>**[10]** Specification of PORT Driver

**[12]** List of Basic Software Modules

**[13]** Specification of Standard Types,

**[8]** Glossary

**[3]** General Requirements on Basic Software Modules

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_SRS\_SPIHandlerDriver.pdf

AUTOSAR\_SWS\_DiagnosticEventManager.pdf

**[7]** Specification of Diagnostic Event Manager

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-11-1"></span>**3.1 Input documents** 

13 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

AUTOSAR provides a General Specification on Basic Software modules [\[14\]](#page-11-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and re-

**[SWS\_Spi\_00040]** ⌈The SPI Handler/Driver handles only the Master mode.⌋()

**[SWS\_Spi\_00050]** ⌈The SPI Handler/Driver only supports full-duplex mode.⌋()

BSW General), which is also valid for SPI Handler Driver.

Not related.

<span id="page-12-2"></span>**4.1 Limitations**

No restrictions.

<span id="page-12-0"></span>**3.3 Related specification**

quired specification for SPI Handler Driver.

<span id="page-12-3"></span>**4.2 Applicability to car domains**

<span id="page-12-1"></span>**4 Constraints and assumptions**

14 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

<span id="page-13-0"></span>**5 Dependencies to other modules**

has to be done by the MCU module [\[9\].](#page-11-4)⌋()

fect the clock settings of the SPI hardware.

dler/Driver module without using APIs of DIO module.

pend on other modules.⌋()

**[SWS\_Spi\_00244]** ⌈The SPI Handler/Driver module does not take care of setting the registers which configure the clock, prescaler(s) and PLL in its init function. This

Note: SPI peripherals may depend on the system clock, prescaler(s) and PLL. Thus, any change of the system clock (e.g. PLL on / PLL off / clock dividers) may also af-

**[SWS\_Spi\_00342]** ⌈Depending on microcontrollers, the SPI peripheral could share registers with other peripherals. In this typical case, the SPI Handler/Driver has a re-

**[SWS\_Spi\_00343]** ⌈If Chip Selects are done using microcontroller pins the SPI Handler/Driver has a relationship with PORT module [\[10\].](#page-11-5) In this case, this specification assumes that these microcontroller pins are directly accessed by the SPI Han-

Anyhow, the SPI depends on ECU hardware design and for that reason it may de-

lationship with MCU module [\[9\]](#page-11-4) for initialising and de-initialising those registers.⌋()

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00013, SWS\_Spi\_00015

15 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

<span id="page-14-0"></span>**6 Requirements traceability**

SRS\_BSW\_00005 Modules of the µC Abstraction Layer

SRS\_BSW\_00006 The source code of software modules

horizontal interfaces

compiler dependent.

SRS\_BSW\_00009 All Basic SW Modules shall be docu-

SRS\_BSW\_00010 The memory consumption of all Basic

ed platforms.

tion

SRS\_BSW\_00101 The Basic Software Module shall be

SRS\_BSW\_00161 The AUTOSAR Basic Software shall

SRS\_BSW\_00164 The Implementation of interrupt ser-

SRS\_BSW\_00168 SW components shall be tested by a

SRS\_BSW\_00170 The AUTOSAR SW Components shall

driver demands

SRS\_BSW\_00172 The scheduling strategy that is built

used in the system

SRS\_BSW\_00301 All AUTOSAR Basic Software Modules

SRS\_BSW\_00302 All AUTOSAR Basic Software Modules

by other modules

SRS\_BSW\_00306 AUTOSAR Basic Software Modules

mation

pendent

the Basis-SW

modules

standard.

(MCAL) may not have hard coded

above the µC Abstraction Layer (MCAL) shall not be processor and

mented according to a common

SW Modules shall be documented for a defined configuration for all support-

able to initialize variables and hardware in a separate initialization func-

provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

vice routines shall be done by the Operating System, complex drivers or

function defined in a common API in

provide information about their dependency from faults, signal qualities,

inside the Basic Software Modules shall be compatible with the strategy

shall only import the necessary infor-

shall only export information needed

shall be compiler and platform inde-

SRS\_BSW\_00307 Global variables naming convention SWS\_Spi\_00999

**Requirement Description Satisfied by**

SWS\_Spi\_00031, SWS\_Spi\_00032,

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00060

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00048

SWS\_Spi\_00048

SWS\_Spi\_00062, SWS\_Spi\_00373

SWS\_Spi\_00021, SWS\_Spi\_00022

16 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

SRS\_BSW\_00308 AUTOSAR Basic Software Modules

SRS\_BSW\_00309 All AUTOSAR Basic Software Modules

the const keyword

SRS\_BSW\_00323 All AUTOSAR Basic Software Modules

SRS\_BSW\_00325 The runtime of interrupt service rou-

SRS\_BSW\_00328 All AUTOSAR Basic Software Modules

SRS\_BSW\_00330 It shall be allowed to use macros in-

SRS\_BSW\_00331 All Basic Software Modules shall strict-

SRS\_BSW\_00334 All Basic Software Modules shall pro-

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00341 Module documentation shall contains all needed informations

SRS\_BSW\_00342 It shall be possible to create an AU-

SRS\_BSW\_00343 The unit of time for specification and

SRS\_BSW\_00347 A Naming seperation of different in-

SRS\_BSW\_00359 All AUTOSAR Basic Software Modules

SRS\_BSW\_00360 AUTOSAR Basic Software Modules

parameters

place

mation

data

validity

shall not define global data in their header files, but in the C file

shall indicate all global data with readonly purposes by explicitly assigning

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_Spi\_00999

shall check passed API parameters for

tines and functions that are running in interrupt context shall be kept short

SRS\_BSW\_00327 Error values naming convention SWS\_Spi\_00004

stead of functions where source code

vide an XML file that contains the meta

SRS\_BSW\_00337 Classification of development errors SWS\_Spi\_00004

TOSAR ECU out of modules provided as source code and modules provided

configuration of Basic SW modules shall be preferably in physical time unit

stances of BSW drivers shall be in

callback functions shall avoid return types other than void if possible

callback functions are allowed to have

as object code, even mixed

SRS\_BSW\_00335 Status values naming convention SWS\_Spi\_00019, SWS\_Spi\_00061,

shall avoid the duplication of code

ly separate error and status infor-

is used and runtime is critical

SWS\_Spi\_00048

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00013

SWS\_Spi\_00373

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00015, SWS\_Spi\_00046,

17 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

SRS\_BSW\_00369 All AUTOSAR Basic Software Modules

SRS\_BSW\_00375 Basic Software Modules shall report wake-up reasons

SRS\_BSW\_00399 Parameter-sets shall be located in a

SRS\_BSW\_00400 Parameter shall be selected from mul-

SRS\_BSW\_00401 Documentation of multiple instances of

SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets

SRS\_BSW\_00406 A static status variable denoting if a

SRS\_BSW\_00413 An index-based accessing of the in-

SRS\_BSW\_00416 The sequence of modules to be initial-

SRS\_BSW\_00417 Software which is not part of the SW-C

SRS\_BSW\_00422 Pre-de-bouncing of error status infor-

SRS\_BSW\_00423 BSW modules with AUTOSAR inter-

SRS\_BSW\_00424 BSW module main processing func-

SRS\_BSW\_00426 BSW Modules shall ensure data con-

SRS\_BSW\_00427 ISR functions shall be defined and

scription template

SRS\_BSW\_00428 A BSW module shall state if its main

SRS\_BSW\_00432 Modules should have separate main

tween BSW modules

wait state

ized shall be configurable

DEM is fully operational.

mation is done within the DEM

faces shall be describable with the means of the SW-C Template

tions shall not be allowed to enter a

sistency of data which is shared be-

documented in the BSW module de-

processing function(s) has to be executed in a specific order or sequence

SRS\_BSW\_00429 Access to OS is restricted SWS\_Spi\_00999

processing functions for read/receive

and write/transmit data path

done

available

been loaded and started

after the code

error codes via the API

shall not return specific development

SRS\_BSW\_00385 List possible error notifications SWS\_Spi\_00004

separate segment and shall be loaded

tiple sets of parameters after code has

configuration parameters shall be

BSW module is initialized shall be initialized with value 0 before any APIs

stances of BSW modules shall be

shall report error events only after the

of the BSW module is called

SWS\_Spi\_00026, SWS\_Spi\_00038, SWS\_Spi\_00042, SWS\_Spi\_00057, SWS\_Spi\_00071, SWS\_Spi\_00073, SWS\_Spi\_00075, SWS\_Spi\_00324

SWS\_Spi\_00044, SWS\_Spi\_00054

SWS\_Spi\_00013, SWS\_Spi\_00015

SWS\_Spi\_00021, SWS\_Spi\_00025

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00053

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00013

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00999

SWS\_Spi\_00021, SWS\_Spi\_00022

SWS\_Spi\_00052, SWS\_Spi\_00053

18 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

SRS\_BSW\_00433 Main processing functions are only

SRS\_SPAL\_00157 All drivers and handlers of the AU-

ers and handlers

nism

tions

SRS\_SPAL\_12056 All driver modules shall allow the static

SRS\_SPAL\_12057 All driver modules shall implement an interface for initialization

SRS\_SPAL\_12063 All driver modules shall only support raw value mode

SRS\_SPAL\_12064 All driver modules shall raise an error if

SRS\_SPAL\_12067 All driver modules shall set their wake-

SRS\_SPAL\_12068 The modules of the MCAL shall be

SRS\_SPAL\_12069 All drivers of the SPAL that wake up

SRS\_SPAL\_12075 All drivers with random streaming ca-

SRS\_SPAL\_12077 All drivers shall provide a non blocking implementation

SRS\_SPAL\_12078 The drivers shall be coded in a way

SRS\_SPAL\_12092 The driver's API shall be accessed by its handler or manager

SRS\_SPAL\_12125 All driver modules shall only initialize

SRS\_SPAL\_12129 The ISRs shall be responsible for re-

SRS\_SPAL\_12163 All driver modules shall implement an

SRS\_SPAL\_12265 Configuration data shall be kept con-

SRS\_SPAL\_12267 Wakeup sources shall be initialized by

SRS\_Spi\_12025 The SPI Handler/Driver shall allow the

stant

the configured resources

interface for de-initialization

the wake-up reason

lected operation mode

allowed to be called from task bodies provided by the BSW Scheduler

TOSAR Basic Software shall implement notification mechanisms of driv-

configuration of notification mecha-

the change of the operation mode leads to degradation of running opera-

up conditions depending on the se-

initialized in a defined sequence

from a wake-up interrupt shall report

pabilities shall use application buffers

that is most efficient in terms of memory and runtime resources

setting the interrupt flags and calling the according notification function

MCAL drivers and/or the MCU driver

static configuration of all software and hardware properties related to SPI

SWS\_Spi\_00014, SWS\_Spi\_00059, SWS\_Spi\_00124, SWS\_Spi\_00127

SWS\_Spi\_00034, SWS\_Spi\_00041,

SWS\_Spi\_00016, SWS\_Spi\_00020, SWS\_Spi\_00162, SWS\_Spi\_00163

SWS\_Spi\_00018, SWS\_Spi\_00020, SWS\_Spi\_00162, SWS\_Spi\_00163

SWS\_Spi\_00020, SWS\_Spi\_00053, SWS\_Spi\_00058, SWS\_Spi\_00067, SWS\_Spi\_00162, SWS\_Spi\_00163

SWS\_Spi\_00025, SWS\_Spi\_00026,

SWS\_Spi\_00057, SWS\_Spi\_00118, SWS\_Spi\_00119, SWS\_Spi\_00120

SWS\_Spi\_00016, SWS\_Spi\_00134

SWS\_Spi\_00018, SWS\_Spi\_00134

SWS\_Spi\_00042, SWS\_Spi\_00084

SWS\_Spi\_00003, SWS\_Spi\_00065

SWS\_Spi\_00003, SWS\_Spi\_00065

SWS\_Spi\_00055, SWS\_Spi\_00065

SWS\_Spi\_00066

SWS\_Spi\_00066

SWS\_Spi\_00135

SWS\_Spi\_00066

SWS\_Spi\_00324

SWS\_Spi\_00093

SWS\_Spi\_00134

19 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

SRS\_Spi\_12198 The SPI Handler/Driver shall provide SWS\_Spi\_00053, SWS\_Spi\_00077

SRS\_Spi\_12032 For an SPI channel assigned to an SPI

shall be available

shall be available

SRS\_Spi\_12037 The SPI Handler/Driver shall allow a

SRS\_Spi\_12093 The SPI Handler/Driver shall be able

SRS\_Spi\_12094 The SPI Handler/Driver shall handle the chip select

SRS\_Spi\_12099 The SPI Handler/Driver shall provide

SRS\_Spi\_12101 The SPI Handler/Driver shall provide

SRS\_Spi\_12103 The SPI Handler/Driver shall provide

SRS\_Spi\_12104 The SPI Handler/Driver shall provide a

SRS\_Spi\_12108 The SPI Handler/Driver shall call the

SRS\_Spi\_12150 The SPI Handler/Driver shall allow the

chronous SPI aspects

synchronous read functionality

synchronous write functionality

synchronous write-read functionality

vide the ability to prevent a channel

linking consecutive SPI channels by

channel is performed, the SPI Handler/Driver shall use this SPI channel

SRS\_Spi\_12152 The SPI Handler/Driver shall provide a

SRS\_Spi\_12153 The SPI Handler/Driver shall provide a

SRS\_Spi\_12154 The SPI Handler/Driver shall provide a

SRS\_Spi\_12170 The SPI Handler/Driver shall not pro-

data overwrite

SRS\_Spi\_12179 The SPI Handler/Driver shall allow

static configuration

bus only for the channel

and all the linked channels

SRS\_Spi\_12180 The SPI Driver shall access the SPI

SRS\_Spi\_12181 If an SPI access request for a linked

turns any transfer status

SPI unit

cation

ity

tion

SRS\_Spi\_12033 For an SPI channel assigned to an SPI

HW Unit the chip select mode "normal"

HW Unit the chip select mode "hold"

priority controlled allocation of the HW

to handle multiple busses of communi-

an asynchronous read functionality

an asynchronous write functionality

synchronous functionality which re-

statically configured notification func-

static configuration of all software and hardware properties related to asyn-

an asynchronous read-write functional-

SWS\_Spi\_00003, SWS\_Spi\_00065

SWS\_Spi\_00003, SWS\_Spi\_00035, SWS\_Spi\_00053, SWS\_Spi\_00065,

SWS\_Spi\_00003, SWS\_Spi\_00035, SWS\_Spi\_00065, SWS\_Spi\_00077

SWS\_Spi\_00053, SWS\_Spi\_00078

SWS\_Spi\_00052, SWS\_Spi\_00078

SWS\_Spi\_00034, SWS\_Spi\_00065,

SWS\_Spi\_00003, SWS\_Spi\_00065

SWS\_Spi\_00002, SWS\_Spi\_00014, SWS\_Spi\_00059, SWS\_Spi\_00093

SWS\_Spi\_00003, SWS\_Spi\_00053,

SWS\_Spi\_00003, SWS\_Spi\_00053, SWS\_Spi\_00065, SWS\_Spi\_00078

SWS\_Spi\_00109, SWS\_Spi\_00111, SWS\_Spi\_00121, SWS\_Spi\_00122,

SWS\_Spi\_00077

SWS\_Spi\_00034

SWS\_Spi\_00066

SWS\_Spi\_00065

SWS\_Spi\_00110

SWS\_Spi\_00125

20 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

the functionality of transferring one short data sequence with variable data

the functionality of transferring any data to any devices in one transfer

one slave device using dummy send

multiple slave devices using dummy

data streams to a HW device with

the functionality of transferring one short data sequence with constant

the communication to daisy chained

one slave device using variable send

multiple slave devices using variable

scalable functionality to fit the needs of

content

sequence

SRS\_Spi\_12199 The SPI Handler/Driver shall provide

SRS\_Spi\_12200 Reading large data sequences from

SRS\_Spi\_12201 Reading large data sequences from

SRS\_Spi\_12202 The SPI Handler/Driver shall support

SRS\_Spi\_12253 The SPI Handler/Driver shall provide

SRS\_Spi\_12256 The SPI Handler/Driver shall support all controller peripherals

SRS\_Spi\_12257 The SPI Handler/Driver shall support

data content

HW devices

SRS\_Spi\_12258 Data shall be accessible from each device individually

SRS\_Spi\_12260 Different priorities of sequences shall be supported

SRS\_Spi\_12261 Reading large data sequences from

SRS\_Spi\_12262 Reading large data sequences from

SRS\_Spi\_13400 The SPI Handler/Driver shall have a

SRS\_Spi\_13401 The SPI Handler/Driver functionalities

the ECU

data shall be possible

send data shall be possible

shall be statically configurable

data shall be possible

send data shall be possible

variable number of data

21 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

This document specifies the following 3 Levels of Scalable Functionality for the SPI

Queued SPI

Feature #1

… Feature #n

DMA SPI

based on synchronous handling (using polling mechanism) and with a FIFO policy to handle multiple accesses. Buffer usage is configurable to optimize and/or to

**LEVEL 0, Simple Synchronous SPI Handler/Driver**: the communication is

**µC** Simple SPI

**SPI Handler/Driver**

Feature #1

SPI API standardized

… Feature #m

<span id="page-20-0"></span>**7 Functional specification**

<span id="page-20-1"></span>**7.1 Overall view of functionalities and features**

Feature

… Feature #k

#1

SO) and serial clock (CLOCK).

needs.

Handler/Driver:

take advantage of HW capabilities.

**MCAL**

**HAL**

The SPI (Serial Peripheral Interface) has a 4-wire synchronous serial interface. Data communication is enabled with a Chip select wire (CS). Data is transmitted with a 3 wire interface consisting of wires for serial data output (MOSI), serial data input (MI-

This specification is based on previous specification experiences and also based on predominant identified use cases. The intention of this section is to summarize how the scalability of this monolithic SPI Handler/Driver allows getting a simple software module that fits simple needs up to a smart software module that fits enhanced

Scalability of functionalities

22 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**LEVEL 1, Basic Asynchronous SPI Handler/Driver**: the communication is

cesses. Buffer usage is configurable as for "Simple Synchronous" level.

le as for other levels.

ty.⌋(SRS\_Spi\_13400)

<span id="page-21-0"></span>**7.2 General behaviour**

tional features.

[2\)](#page-10-0).⌋(SRS\_Spi\_12093)

based on asynchronous behavior (using either interrupts or polling mechanism selectable during execution time) and with a Priority policy to handle multiple ac-

 **LEVEL 2, Enhanced (Synchronous/Asynchronous) SPI Handler/Driver**: the communication is based on asynchronous behavior (using either interrupts or polling mechanism selectable during execution time), or synchronous handling, and with a Priority policy to handle multiple accesses. Buffer usage is configurab-

Even if notification functions are specified for jobs and/or sequences used in syn-

**[SWS\_Spi\_00109]** ⌈The SPI Handler/Driver's level of scalable functionality shall always be statically configurable, i.e. configured at pre-compile time to allow the best

**[SWS\_Spi\_00110]** ⌈The SpiLevelDelivered parameter shall be configured with one of the 3 authorized values according to the described levels (0, 1 or 2) to allow the selection of the SPI Handler/Driver's level of scalable functionali-

To improve the scalability, each level has optional features which are configurable

This chapter, on the one hand, introduces common behavior and configuration for all levels. On the other, it specifies the behavior of each level and also the allowed op-

**[SWS\_Spi\_00041]** ⌈The SPI Handler/Driver interface configuration shall be based on Channels, Jobs and Sequences as defined in this document (see chapter

**[SWS\_Spi\_00034]** ⌈The SPI Handler/Driver shall support one or more Channels, Jobs and Sequences to drive all kind of SPI compatible HW devic-

**[SWS\_Spi\_00255]** ⌈Data transmissions shall be done according to Channels, Jobs

es.⌋(SRS\_Spi\_12093, SRS\_Spi\_12256, SRS\_Spi\_12257)

and Sequences configuration parameters.⌋()

(ON / OFF) or selectable. These are described in detail in the dedicated chapters.

chronous transmission, these are not called in case of LEVEL0.

source code optimisation.⌋(SRS\_Spi\_13401)

23 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**[SWS\_Spi\_00066]** ⌈The Chip Select (CS) is attached to the Job defini-

Job configuration parameters.⌋()

[ECUC\\_Spi\\_00212\)](#page-103-0).⌋()

*wards set the CS inactive.*

SRS\_Spi\_12262)

statically.⌋()

user needs and this software specification.

user needs and this software specification.

specifying the order of the Channel within the Job.⌋()

SRS\_Spi\_12261, SRS\_Spi\_12201, SRS\_Spi\_12262)

tion.⌋(SRS\_Spi\_12094, SRS\_Spi\_12257, SRS\_Spi\_12032, SRS\_Spi\_12033)

**[SWS\_Spi\_00263]** ⌈Chip Select shall be handled during Job transmission and shall be released at the end of it. This Chip Select handling shall be done according to the

**[SWS\_Spi\_00370]** ⌈It shall be possible to define if the Chip Select handling is managed autonomously by the HW peripheral, without explicit chip select control by the

It is up to the implementation to decide whether the behavior of the chip select configured into SpiCsBehavior is applicable when SpiCsSelection = CS\_VIA\_GPIO.

*Example of CS handling: Set the CS active at the beginning of Job transmission; maintain it until the end of transmission of all Channels belonging to this Job after-*

A Channel is defined one time but it could belong to several Jobs according to the

**[SWS\_Spi\_00065]** ⌈A Job shall contain at least one Channel.⌋(SRS\_Spi\_12257, SRS\_Spi\_12179, SRS\_Spi\_12258, SRS\_Spi\_12180, SRS\_Spi\_12181, SRS\_Spi\_12199, SRS\_Spi\_12200, SRS\_Spi\_12261, SRS\_Spi\_12201,

**[SWS\_Spi\_00368]** ⌈Each Channel shall have an associated index which is used for

**[SWS\_Spi\_00262]** ⌈If a Job contains more than one Channel, all Channels contained have the same Job properties during transmission and shall be linked together

A Job is defined one time but it could belong to several Sequences according to the

**[SWS\_Spi\_00003]** ⌈A Sequence shall contain at least one Job.⌋(SRS\_Spi\_12179, SRS\_Spi\_12258, SRS\_Spi\_12180, SRS\_Spi\_12199, SRS\_Spi\_12200,

driver, or the SPI driver shall drive the chip select lines explicitly as DIO (see

24 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**[SWS\_Spi\_00236]** ⌈If it contains more than one, all Jobs contained have the same

A Channel used for a transmission should have its parameters configured but it is allowed to pass Null pointers as source and destination pointers to generate a dum-

D D D D D D

Channel y Channel z

linkage

Job n Job m

Sequence a

D D D D D D

Sequence properties during transmission and shall be linked together statically.⌋()

my transmission (See also [\[SWS\\_Spi\\_00028\]](#page-51-0) & [\[SWS\\_Spi\\_00030\]](#page-51-1)).

Channel x

D D D D

D D D D

after the tranceiving

data of Channel x is

finished, the next

Channel of job n is

Note: the figure above corresponds to a configuration with SpiCsBehav-

Channel data may differ from the hardware handled and user (client application) given. On the client side the data is handled in 8, 16 or 32bits mode base on SpiDataWidth (see chapter [8.2.5\)](#page-38-0). On the microcontroller side, the hardware may handle between 1 and 32bits or may handle a fixed value (8 or 16bits) and this width is con-

**[SWS\_Spi\_00149]** ⌈The SPI Handler/Driver shall take care of the differences between the frame width of channel (SpiDataWidth) and data access data type (given

tranceived without

releasing the bus

bus is released

scheduling according

to job priority is done

bus is arbitrated by

job m

bus is arbitrated by

**CLOCK**

**MOSI**

**MISO**

**CSn**

**CSm**

**CSo ...**

transmission of

Sequence a is

initiated

ior=CS\_KEEP\_ASSERTED.

by SWS\_Spi\_00437).⌋()

via API call

job n

figurable for each Channel (see SpiDataWidth)..

AUTOSAR CP R21-11

D D D D D D

D D D D D D

bus is released

25 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**[SWS\_Spi\_00289]** ⌈If data width (SpiDataWidth) are exactly same (8 or 16 or 32 bits), the SPI Handler/Driver can send and receive data without any bit changes

**[SWS\_Spi\_00290]** ⌈If data access casting type is superior to data width (for example SpiDataWidth = 12bits, data access is 16 bits), the data transmitted through the SPI Handler/Driver shall send the lower part, ignore the upper part. Receive the low-

<span id="page-24-1"></span>**[SWS\_Spi\_00437]** ⌈Data buffers are accessed as uint8, uint16 or uint32 according

In order to allow taking advantages of all microcontroller capabilities but also to allow sending/receiving of data to/from a dedicated memory location, all levels have an

Internally buffered Channels (IB): The buffer to transmit/receive data is provid-

Externally buffered Channels (EB): The buffer to transmit/receive is provided

Both channel buffering methods may be used depending on the 3 use cases de-

 Usage 0: the SPI Handler/Driver manages only Internal Buffers. Usage 1: the SPI Handler/Driver manages only External Buffers. Usage 2: the SPI Handler/Driver manages both buffers types.

**[SWS\_Spi\_00111]** ⌈The SpiChannelBuffersAllowed parameter shall be configured with one of the 3 authorized values (0, 1 or 2) according to the described us-

This ensures that the user always gets the same interface.

<span id="page-24-0"></span>**7.2.1 Common configurable feature: Allowed Channel Buffers**

optional feature with respect to the location of Channel Buffers.

by the user (statically and/or dynamically).

Hence, two main kinds of channel buffering can be used by configuration:

straightforward.⌋()

to SpiDataWidth

scribed below:

age.⌋(SRS\_Spi\_13401)

er part, extend with zero.⌋()

uint8 for SpiDataWidth < 9

independently to Spi\_DataBufferType.

uint16 for 9 =< SpiDataWidth < 17 uint32 for 17 =< SpiDataWidth⌋()

ed by the Handler/Driver.

The data access will use following casting:

26 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**[SWS\_Spi\_00112]** ⌈The size of the Channel buffer is either fixed or variable. A max-

**[SWS\_Spi\_00279]** ⌈The SpiChannelBuffersAllowed parameter shall be configured

The intention of Internal Buffer channels is to take advantage of microcontrollers including this feature by hardware. Otherwise, this feature should be simulated by

**[SWS\_Spi\_00052]** ⌈For the IB Channels, the Handler/Driver shall provide the buffering but it is not able to take care of the consistency of the data in the buffer during transmission. The size of the Channel buffer is fixed.⌋(SRS\_Spi\_12025,

**[SWS\_Spi\_00049]** ⌈The channel data received shall be stored in 1 entry deep internal buffers by channel. The SPI Handler/Driver shall not take care of the overwriting

**[SWS\_Spi\_00051]** ⌈The channel data to be transmitted shall be copied in 1 entry

**[SWS\_Spi\_00257]** ⌈The SPI Handler/Driver is not able to prevent the overwriting of

**[SWS\_Spi\_00438]** ⌈The Handler/Driver shall provide separate buffer for receive and

The intention of External Buffer channels is to reuse existing buffers that are located

**[SWS\_Spi\_00053]** ⌈For EB Channels the application shall provide the buffering and shall take care of the consistency of the data in the buffer during transmission.⌋(SRS\_SPAL\_12075, SRS\_Spi\_12025, SRS\_Spi\_12198, SRS\_Spi\_12200,

outside. That means the SPI Handler/Driver does not monitor them.

SRS\_Spi\_12261, SRS\_Spi\_12262, SRS\_Spi\_12202, SRS\_Spi\_12103)

imum size for the Channel buffer shall be defined by the configuration.⌋()

transmit to ensure that transmitted data are not overwritten by the receive data.⌋()

of these "receive" buffers by another transmission on the same channel.⌋()

to select which Channel Buffers the SPI Handler/Driver manages.⌋()

**7.2.1.1 Behaviour of IB channels**

deep internal buffers by channel.⌋()

**7.2.1.2 Behaviour of EB channels**

these "transmit" buffers by users during transmissions.⌋()

software.

SRS\_Spi\_12253)

27 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**[SWS\_Spi\_00280]** ⌈The buffer provided by the application for the SPI Handler Driv-

The following table provides information about the Channel characteristics:

It provides… A more abstracted concept (buffering mechanisms are hidden)

Daisy-chain implementation.

It provides… Efficient mechanism to support large stream communication.

 Large streams communication. EEPROM communication. Control of complex HW Chips .

types, could exceed IB HW buffer size)

For each channel, the user configures the number of IB buffers (at least 1) if IB is selected for the current channel, or the maximum of data for EB buffers if EB is se-

The intention of this functionality level is to provide a Handler/Driver with a reduced set of services to handle only simple synchronous transmissions. This is often the case for ECU including simple SPI networks but also for ECU using high speed ex-

A simple synchronous transmission means that the function calling the transmission service is blocked during the ongoing transmission until the transmission is finished.

**[SWS\_Spi\_00160]** ⌈The LEVEL 0 SPI Handler/Driver shall offer a synchronous

**[SWS\_Spi\_00161]** ⌈ For an SPI Handler/Driver operating in LEVEL 0, when there is no on going Sequence transmission, the SPI Handler/Driver shall be in the idle state

*IB Channels*

 Small data transfer devices (up to 10 Bytes). *EB Channels*

Send constant data out of ROM tables and spare RAM size.

 Send various data tables each for a different device (highly complex ASICS with several integrated peripheral devices, also mixed signal

 Actual and future optimal implementation taken profit of HW buffer facilities (Given size of 256 bytes covers nowadays requirements).

er may have a different size.⌋()

Suggested use …

Suggested use

ternal devices.

SPI\_IDLE.⌋()

lected for the current channel.

transfer service for SPI busses.⌋()

<span id="page-26-0"></span>**7.2.2 LEVEL 0, Simple Synchronous behaviour**

…

Note:

**7.2.1.3 Buffering channel usage**

28 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**[SWS\_Spi\_00294]** ⌈This monolithic SPI Handler/Driver is able to handle one to n

Then SPI buses are assigned to Jobs and not to Sequences. Consequently, Jobs, on

<span id="page-27-1"></span>**[SWS\_Spi\_00114]** ⌈The LEVEL 0 SPI Handler/Driver shall accept concurrent Spi\_SyncTransmit(), if the sequences to be transmitted use different bus and parameter SPI\_SUPPORT\_CONCURRENT\_SYNC\_TRANSMIT is enabled. This feature shall be disabled per default. That means during a Sequence on-going transmission, all

**[SWS\_Spi\_00115]** ⌈The LEVEL 0 SPI Handler/Driver behaviour shall include the

**[SWS\_Spi\_00084]** ⌈If different Jobs (and consequently also Sequences) have common Channels, the SPI Handler/Driver' environment shall ensure that read and/or

**[SWS\_Spi\_00384]**⌈ When a hardware error is detected, the SPI Handler/Driver shall stop the current sequence, report an error to the DEM as configured and set the state

Read and write functions can not guarantee the data integrity while Channel data is

The intention of this functionality level is to provide a Handler/Driver with a reduced set of services to handle asynchronous transmissions only. This is often the case for ECU with functions related to SPI networks having different priorities but also for

An asynchronous transmission means that the user calling the transmission service is not blocked when the transmission is on-going. Furthermore, the user can be noti-

Usually, depending on software design, asynchronous end transmission may be detected by polling or interrupt mechanisms. This level of functionality proposes both

different SPI buses, could belong to the same Sequence. Therefore:

requests to transmit another Sequence shall be rejected.⌋()

common feature: Allowed Channel Buffers, which is selected.⌋()

write functions are not called during transmission.⌋(SRS\_Spi\_12170)

of the Job to SPI\_JOB\_FAILED and the state of the Sequence to

<span id="page-27-0"></span>**7.2.3 LEVEL 1, Basic Asynchronous behavior**

mechanisms that are selectable during execution time.

ECU using low speed external devices.

fied at the end of transmission.

SPI\_SEQ\_FAILED.⌋()

being transmitted.

SPI buses according to the microcontroller used.⌋()

29 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**[SWS\_Spi\_00156]** ⌈Both the polling mechanism and interrupt mechanism modes for

SPI busses shall be selectable during execution time (see [SWS\_Spi\_00188]).⌋()

**[SWS\_Spi\_00162]** ⌈The LEVEL 1 SPI Handler/Driver shall offer an asynchronous transfer service for SPI buses. An asynchronous transmission means that the user calling the transmission service is not blocked when the transmission is on go-

**[SWS\_Spi\_00295]** ⌈The LEVEL 1 SPI Handler/Driver shall offer an asynchronous transfer service for SPI buses. Furthermore, the user can be notified at the end of

**[SWS\_Spi\_00163]** ⌈For an SPI Handler/Driver operating in LEVEL 1, when there is no on-going Sequence transmission, the SPI Handler/Driver shall be in the idle state

This Handler/Driver will be used by several software modules which may be independent from each other and also may belong to different layers. Therefore, priorities will be assigned to Jobs in order to figure out specific cases of multiple accesses. These cases usually occur within real time systems based on asynchronous mecha-

<span id="page-28-0"></span>**[SWS\_Spi\_00002]** ⌈Jobs have priorities assigned. Jobs linked in a Sequence shall have same or de-creasing priorities. That means the first Job shall have the equal

<span id="page-28-1"></span>**[SWS\_Spi\_00093]** ⌈Priority order of jobs shall be from the lower to the higher value defined, higher value higher priority (from 0, the lower to 3, the higher, limited to 4

With reference to Jobs priorities, this Handler/Driver needs rules to make a decision

**[SWS\_Spi\_00059]** ⌈The SPI Handler/Driver scheduling method shall schedule Jobs

This monolithic SPI Handler/Driver is able to handle one to n SPI busses according to the microcontroller used. But SPI busses are assigned to Jobs and not to Sequences. Consequently, Jobs on different SPI buses could belong to the same Se-

in order to send the highest priority Job first.⌋(SRS\_Spi\_12260, SRS\_Spi\_12037)

priority or the highest priority of all Jobs within the Sequence.⌋(SRS\_Spi\_12260)

ing.⌋(SRS\_Spi\_12099, SRS\_Spi\_12101, SRS\_Spi\_12103)

(SPI\_IDLE).⌋(SRS\_Spi\_12099, SRS\_Spi\_12101, SRS\_Spi\_12103)

priority levels.⌋(SRS\_Spi\_12260, SRS\_Spi\_12150)

in these specific cases of multiple accesses.

quence. Therefore:

transmission.⌋()

nisms.

30 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

In order to allow taking advantages of asynchronous transmission mechanism, level 1 and level 2 of this SPI Handler/Driver have an optional feature with respect to sus-

<span id="page-29-1"></span>**[SWS\_Spi\_00116]** ⌈The LEVEL 1 SPI Handler/Driver may allow transmitting more than one Sequence at the same time. That means during a Sequence transmission, all requests to transmit another Sequence shall be evaluated in order to accept to

**[SWS\_Spi\_00117]** ⌈The LEVEL 1 SPI Handler/Driver behaviour shall include the common feature: Allowed Channel Buffers, which is selected, and the configured

**[SWS\_Spi\_00267]** ⌈When a hardware error is detected, the SPI Handler/Driver shall stop the current Sequence, report an error to the DEM as configured and set the state of the Job to SPI\_JOB\_FAILED and the state of the Sequence to

<span id="page-29-2"></span>**[SWS\_Spi\_00118]** ⌈If Jobs are configured with a specific end notification function, the SPI Handler/Driver shall call this notification function at the end of the Job trans-

**[SWS\_Spi\_00281]** ⌈If Sequences are configured with a specific end notification function, the SPI Handler/Driver shall call this notification function at the end of the

**[SWS\_Spi\_00119]** ⌈When a valid notification function pointer is configured (see [\[SWS\\_Spi\\_00071\]](#page-64-0)), the SPI Handler/Driver shall call this notification function at the end of a Job transmission regardless of the result of the Job transmission being either SPI\_JOB\_FAILED or SPI\_JOB\_OK (rational: avoid deadlocks or endless

**[SWS\_Spi\_00120]** ⌈When a valid notification function pointer is configured (see [\[SWS\\_Spi\\_00073\]](#page-65-2)), the SPI Handler/Driver shall call this notification function at the end of a Sequence transmission regardless of the result of the Sequence transmission being either SPI\_SEQ\_FAILED, SPI\_SEQ\_OK or SPI\_SEQ\_CANCELLED (ra-

tional: avoid deadlocks or endless loops).⌋(SRS\_Spi\_12108)

pending the transmission of Sequences.

<span id="page-29-0"></span>**7.2.4 Asynchronous configurable feature: Interruptible Sequences**

Hence two main kinds of sequences can be used by configuration:

start a new sequence or to reject it accordingly to the lead Job.⌋()

asynchronous feature: Interruptible Sequence (see next chapter).⌋()

SPI\_SEQ\_FAILED.⌋()

mission.⌋(SRS\_Spi\_12108)

Sequence transmission.⌋()

loops).⌋(SRS\_Spi\_12108)

Non-Interruptible Sequences, every Sequence transmission started is not

 Mixed Sequences, according to its configuration, a Sequence transmission started may be suspended by the Handler/Driver between two of their consec-

**[SWS\_Spi\_00121]** ⌈The SPI Handler/Driver's environment shall configure the Spi-InterruptibleSeqAllowed parameter (ON / OFF) in order to select which kind of

The intention of the Non-Interruptible Sequences feature is to provide a simple software module based on a basic asynchronous mechanism, if only non blocking

<span id="page-30-0"></span>**[SWS\_Spi\_00122]** ⌈Interruptible Sequences are not allowed within levels 1 and 2 of the SPI/Handler/Driver when the SpiInterruptibleSeqAllowed parameter is

**[SWS\_Spi\_00123]** ⌈When the SPI Handler/Driver is configured not allowing interruptible Sequences, all Sequences declared are considered as Non-Interruptible Se-

**[SWS\_Spi\_00282]** ⌈When the SPI Handler/Driver is configured not allowing interruptible Sequences their dedicated parameter SpiInterruptibleSequence can be omit-

**[SWS\_Spi\_00124]** ⌈According to [\[SWS\\_Spi\\_00116\]](#page-29-1) and [\[SWS\\_Spi\\_00122\]](#page-30-0) requirements, the SPI Handler/Driver is not allowed to suspend a Sequence transmission

The intention of the Mixed Sequences feature is to provide a software module with specific asynchronous mechanisms, if, for instance, very long Sequences that could

suspended by the Handler/Driver until the end of transmission.

Sequences the SPI Handler/Driver manages.⌋(SRS\_Spi\_13401)

switched off (i.e. configured with value "OFF"). ⌋(SRS\_Spi\_13401)

already started in favour of another Sequence.⌋(SRS\_Spi\_12037)

or should be suspended by others with higher priority are used.

**7.2.4.1 Behavior of Non-Interruptible Sequences**

ted or the FALSE value should be used as default.⌋()

**7.2.4.2 Behavior of Mixed Sequences**

utives Jobs.

transmissions should be used.

quences<sup>1</sup>

ble Sequences.

.⌋()

31 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

<sup>1</sup> The intention of this requirement is not to enforce any implementation solution in comparison with another one. But, it is only to ensure that anyhow, all Sequences will be considered as Non Interrupti-

32 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**[SWS\_Spi\_00128]** ⌈The LEVEL 2 SPI Handler/Driver shall offer both an asynchro-

nous transfer service and a synchronous transfer service for SPI buses. ⌋()

<span id="page-31-1"></span>**[SWS\_Spi\_00125]** ⌈Interruptible Sequences are allowed within levels 1 and 2 of SPI Handler/Driver when the SpiInterruptibleSeqAllowed parameter is switched

**[SWS\_Spi\_00126]** ⌈**When** the SPI Handler/Driver is configured allowing interruptible Sequences, all Sequences declared shall have their dedicated parameter Spi-InterruptibleSequence to identify whether the Sequence can be suspended

<span id="page-31-2"></span>**[SWS\_Spi\_00014]** ⌈In case of a Sequence configured as Interruptible Sequence and according to [\[SWS\\_Spi\\_00125\]](#page-31-1) requirement, the SPI Handler/Driver is allowed to suspend an already started Sequence transmission in favour of another Sequence with a higher priority Job (see [SWS\\_Spi\\_00002](#page-28-0) & [SWS\\_Spi\\_00093\)](#page-28-1). That means, at the end of a Job transmission (that belongs to the interruptible sequence) with another Sequence transmit request pending, the SPI Handler/Driver shall perform a rescheduling in order to elect the next Job to transmit.⌋(SRS\_Spi\_12260,

**[SWS\_Spi\_00127]** ⌈In case of a Sequence configured as Non-Interruptible Sequence and according to requirement [\[SWS\\_Spi\\_00125\]](#page-31-1), the SPI Handler/Driver is not allowed to suspend this already started Sequence transmission in favour of an-

**[SWS\_Spi\_00080]** ⌈When using Interruptible Sequences, the caller must be aware that if the multiple Sequences access the same Channels, the data for these Chan-

The intention of this functionality level is to provide a Handler/Driver with a complete set of services to handle synchronous and asynchronous transmissions. This could be the case for ECU with a lot of functions related to SPI networks having different

Usually, depending on software design, asynchronous end transmission may be detected by polling or interrupt mechanisms. This level of functionality proposes both

nels may be overwritten by the highest priority Job accessing each Channel.⌋()

priorities but also for ECU using external devices with different speeds.

The requirements from LEVEL 0 apply to synchronous behaviour. The requirements ffrom LEVEL 1 apply to asynchronous behaviour.

mechanisms that are selectable during execution time.

on (i.e. configured with value "ON").⌋(SRS\_Spi\_13401)

during transmission.⌋()

SRS\_Spi\_12037)

other Sequence.⌋(SRS\_Spi\_12037)

<span id="page-31-0"></span>**7.2.5 LEVEL 2, Enhanced behaviour**

33 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

*Type of error Related error code Error* 

**[SWS\_Spi\_00283]** ⌈In LEVEL 2 if there is no on going Sequence transmission, the

For asynchronous levels, LEVEL 1 and LEVEL 2, the SPI Handler/Driver can call end notification functions at the end of a Job and/or Sequence transmission (see [\[SWS\\_Spi\\_00118\]](#page-29-2)). In a second time, in case of interruptible Sequences (that could be suspended), if another Sequence transmit request is pending, a rescheduling is also done by the SPI Handler/Driver in order to elect the next Job to transmit (see

**[SWS\_Spi\_00088]** ⌈For asynchronous levels, LEVEL 1 and LEVEL 2, the SPI Han-

**[SWS\_Spi\_00268]** ⌈For asynchronous levels, LEVEL 1 and LEVEL 2, the SPI Handler/Driver can call end notification functions at the end of a Sequence transmis-

**[SWS\_Spi\_00269]** ⌈For asynchronous levels, LEVEL 1 and LEVEL 2 in case of interruptible Sequences, if another Sequence transmit request is pending, a rescheduling is also done by the SPI Handler/Driver in order to elect the next Job to trans-

**[SWS\_Spi\_00270]** ⌈In case call end notification function and rescheduling are fully done by software, the order between these shall be first scheduling and then the call

The section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

Based on this foundation, the following section specifies particular errors arranged in

dler/Driver can call end notification functions at the end of a Job.⌋()

SPI Handler/Driver shall be in idle state (SPI\_IDLE).⌋()

<span id="page-32-0"></span>**7.3 Scheduling Advices**

of end notification function executed.⌋()

<span id="page-32-1"></span>**7.4 Error classification**

may occur in BSW modules.

<span id="page-32-2"></span>**7.4.1 Development Errors**

**[SWS\_Spi\_91001]**⌈

the respective subsections below.

[\[SWS\\_Spi\\_00014\]](#page-31-2)).

sion.⌋()

mit.⌋()

CHANNEL 0x0A

INITIALIZED 0x4A

SPI\_E\_ALREADY\_

34 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

*Short Description:* An hardware error occurred during asynchronous or synchronous SPI

*Long Description:* This Extended Production Error shall be issued when any error bit inside the SPI hardware transmit status register is raised

> Fail The SPI transmit status register information shall be reported to DEM as Dem\_SetEventStatus

> > (SPI\_E\_HARDWARE\_ERROR,

API service called with wrong channel SPI\_E\_PARAM\_

API SPI\_Init service called while the SPI driver has been

already initialized

<span id="page-33-0"></span>**7.4.2 Runtime Errors**

<span id="page-33-1"></span>**7.4.3 Transient faults**

There are no transient faults.

There are no production errors.

<span id="page-33-3"></span>**7.4.5 Extended Production Errors**

*Error Name:* SPI\_E\_HARDWARE\_ERROR

transmit

<span id="page-33-2"></span>**7.4.4 Production Errors**

**[SWS\_Spi\_00383]**⌈

*Detection Criteria:*

**[SWS\_Spi\_91002]**⌈

⌋()

⌋()

API service called with wrong job SPI\_E\_PARAM\_JOB 0x0B

API service called with wrong sequence SPI\_E\_PARAM\_SEQ 0x0C

API service called with wrong lenghth for EB SPI\_E\_PARAM\_LENGTH 0x0D

API service called with wrong hardware unit SPI\_E\_PARAM\_UNIT 0x0E

APIs called with an unexpected value for the pointer SPI\_E\_PARAM\_POINTER 0x10

API service used without module initialization SPI\_E\_UNINIT 0x1A

*Type of error Related error code Error value*

API Spi\_AsyncTransmit service called in a wrong order SPI\_E\_SEQ\_PENDING 0x2A

API Spi\_SyncTransmit service called at wrong time SPI\_E\_SEQ\_IN\_PROCESS 0x3A

AUTOSAR CP R21-11

*value*

DEM\_EVENT\_STATUS\_FAILED) when any error bit in-

DEM\_EVENT\_STATUS\_PASSED) when no error bit in-

side the SPI transmit status register is set.

Pass The SPI transmit status register information shall be reported to DEM as Dem\_SetEventStatus

side the SPI transmit status register is set.

(SPI\_E\_HARDWARE\_ERROR,

(SWS\_Spi\_00385)

(SWS\_Spi\_00386)

**[SWS\_Spi\_00385]**⌈ When any error bit inside the SPI transmit status register is set,

the SPI transmit status register information shall be reported to DEM as Dem\_SetEventStatus (SPI\_E\_HARDWARE\_ERROR,

**[SWS\_Spi\_00386]**⌈ When no error bit inside the SPI transmit status register is set,

the SPI transmit status register information shall be reported to DEM as Dem\_SetEventStatus (SPI\_E\_HARDWARE\_ERROR,

*Secondary Parameters:* N/A *Time Required:* N/A

⌋()

*Monitor Frequency* continuous

DEM\_EVENT\_STATUS\_FAILED)⌋()

DEM\_EVENT\_STATUS\_PASSED)⌋()

35 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

36 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

SPI\_UNINIT 0x00 The SPI Handler/Driver is not initialized or not usable.

SPI\_IDLE 0x01 The SPI Handler/Driver is not currently transmitting any Job.

<span id="page-35-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

Rte\_Dem\_Type.h Dem\_EventIdType

Std\_Types.h Std\_ReturnType

Rte\_Dem\_Type.h Dem\_EventStatusType

Std\_Types.h Std\_VersionInfoType

*Comment* The contents of the initialization data structure are SPI specific.

*Description* This type of the external data structure shall contain the initialization data for the SPI

*Module Header File Imported Type*

<span id="page-35-1"></span>**8.1 Imported types** 

<span id="page-35-2"></span>**8.2 Type definitions**

<span id="page-35-3"></span>**8.2.1 Spi\_ConfigType [SWS\_Spi\_00372]**⌈

*Kind* Structure

*Elements*

*Available* 

⌋()

*Range*

*via* Spi.h

<span id="page-35-4"></span>**8.2.2 Spi\_StatusType [SWS\_Spi\_00373]**⌈

*Name* Spi\_StatusType

*Kind* Enumeration

*Name* Spi\_ConfigType

Implementation Specific

*Type* --

Handler/Driver.

**[]**⌈

Dem

Std

⌋()

SPI\_BUSY 0x02 The SPI Handler/Driver is performing a SPI Job (transmit).

**[SWS\_Spi\_00061]** ⌈The type Spi\_StatusType defines a range of specific status for SPI Handler/Driver. It informs about the SPI Handler/Driver status or specified SPI

**[SWS\_Spi\_00259]** ⌈The type Spi\_StatusType can be obtained calling the API ser-

**[SWS\_Spi\_00260]** ⌈The type Spi\_StatusType can be obtained calling the API ser-

**[SWS\_Spi\_00011]** ⌈After reset, the type Spi\_StatusType shall have the default

**[SWS\_Spi\_00345]** ⌈ API service Spi\_GetStatus shall return SPI\_UNINIT when the

**[SWS\_Spi\_00346]** ⌈API service Spi\_GetStatus shall return SPI\_IDLE when The SPI

**[SWS\_Spi\_00347]** ⌈API service Spi\_GetStatus shall return SPI\_BUSY when The

**[SWS\_Spi\_00348]** ⌈Spi\_GetHWUnitStatus function shall return SPI\_IDLE when The

SPI Hardware microcontroller peripheral is not currently transmitting any Job,⌋()

**[SWS\_Spi\_00349]** ⌈Spi\_GetHWUnitStatus function shall return SPI\_BUSYwhen

The SPI Hardware microcontroller peripheral is performing a SPI Job transmit.⌋()

*Description* This type defines a range of specific status for SPI Handler/Driver.

Hardware microcontroller peripheral.⌋(SRS\_BSW\_00335)

SPI Handler/Driver is not initialized or not usable.⌋()

Handler/Driver is not currently transmitting any Job.⌋()

SPI Handler/Driver is performing a SPI Job transmit.⌋()

*Available via* Spi.h

vice Spi\_GetStatus.⌋()

value SPI\_UNINIT.⌋()

<span id="page-36-0"></span>**8.2.3 Spi\_JobResultType**

*Kind* Enumeration

*Name* Spi\_JobResultType

**[SWS\_Spi\_00374]**⌈

vice Spi\_GetHWUnitStatus.⌋()

⌋(SRS\_BSW\_00406, SRS\_BSW\_00335)

37 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

*Range* SPI\_JOB\_OK 0x00 The last transmission of the Job has been finished

38 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

by user.

*Description* This type defines a range of specific Sequences status for SPI Handler/Driver.

successfully.

successfully.

FAILED 0x02 The last transmission of the Job has failed.

**[SWS\_Spi\_00062]** ⌈The type Spi\_JobResultType defines a range of specific Jobs

dler/Driver Job status and can be obtained calling the API service Spi\_GetJobResult

**[SWS\_Spi\_00012]** ⌈After reset, the type Spi\_JobResultType shall have the de-

**[SWS\_Spi\_00350]** ⌈The function Spi\_GetJobResult shall return SPI\_JOB\_OK when

SPI\_SEQ\_OK 0x00 The last transmission of the Sequence has been finished

PENDING 0x01 The SPI Handler/Driver is performing a SPI Sequence.

CANCELED 0x03 The last transmission of the Sequence has been canceled

FAILED 0x02 The last transmission of the Sequence has failed.

The meaning of this status is equal to SPI\_BUSY.

the last transmission of the Job has been finished successfully.⌋()

**[SWS\_Spi\_00261]** ⌈The type Spi\_JobResultType it informs about a SPI Han-

*Description* This type defines a range of specific Jobs status for SPI Handler/Driver.

PENDING 0x01 The SPI Handler/Driver is performing a SPI Job. The

QUEUED 0x03 An asynchronous transmit Job has been accepted, while

meaning of this status is equal to SPI\_BUSY.

actual transmission for this Job has not started yet.

SPI\_JOB\_

SPI\_JOB\_

SPI\_JOB\_

status for SPI Handler/Driver.⌋(SRS\_BSW\_00335)

*Available* 

⌋()

*via* Spi.h

with the Job ID.⌋()

fault value SPI\_JOB\_OK.⌋()

<span id="page-37-0"></span>**8.2.4 Spi\_SeqResultType**

*Kind* Enumeration

*Name* Spi\_SeqResultType

SPI\_SEQ\_

SPI\_SEQ\_

SPI\_SEQ\_

**[SWS\_Spi\_00375]**⌈

*Range*

39 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**[SWS\_Spi\_00351]** ⌈The type Spi\_SeqResultType defines a range of specific Sequences status for SPI Handler/Driver and can be obtained calling the API service

**[SWS\_Spi\_00019]** ⌈The type Spi\_SeqResultType defines the range of specific Se-

**[SWS\_Spi\_00251]** ⌈The type Spi\_SeqResultType defines about SPI Handler/Driver

**[SWS\_Spi\_00017]** ⌈After reset, the type Spi\_SeqResultType shall have the de-

**[SWS\_Spi\_00352]** ⌈Spi\_GetSequenceResult function shall return SPI\_SEQ\_OK

SPI\_SEQ\_PENDING when the SPI Handler/Driver is performing a SPI Sequence.

when the last transmission of the Sequence has been finished successfully.⌋()

SPI\_SEQ\_FAILED when the last transmission of the Sequence has failed.⌋()

**[SWS\_Spi\_00353]** ⌈Spi\_GetSequenceResult function shall return

**[SWS\_Spi\_00354]** ⌈Spi\_GetSequenceResult function shall return

*Description* Type of application data buffer elements.

Spi\_GetSequenceResult, it shall be provided for external use.⌋()

quences status for SPI Handler/Driver.⌋(SRS\_BSW\_00335)

Sequence status and can be obtained calling the API service

Spi\_GetSequenceResult with the Sequence ID.⌋()

The meaning of this status is equal to SPI\_BUSY.⌋()

fault value SPI\_SEQ\_OK.⌋()

<span id="page-38-0"></span>**8.2.5 Spi\_DataBufferType**

*Kind* Type

*Derived from* uint8

*Available via* Spi.h

*Name* Spi\_DataBufferType

**[SWS\_Spi\_00376]**⌈

⌋()

*Available* 

⌋()

*via* Spi.h

40 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**[SWS\_Spi\_00356]** ⌈The type Spi\_ChannelType specifies the identification (ID) for a

**[SWS\_Spi\_00355]** ⌈Spi\_DataBufferType defines the type of application data buffer

elements. Type is uint8. Access to the data is selected dynamically as is described in

[SWS\\_SPI\\_00437.](#page-24-1) The data buffer has to be aligned to 32 bits. It shall be provided for

**[SWS\_Spi\_00164]** ⌈The type Spi\_DataBufferType refers to application data

*Description* Type for defining the number of data elements of the type Spi\_DataBufferType to

**[SWS\_Spi\_00165]** ⌈The type Spi\_NumberOfDataType is used for defining the

number of data elements of the type specified in [[SWS\\_SPI\\_00437](#page-24-1)] to send and / or

external use.⌋()

buffer elements.⌋()

**[SWS\_Spi\_00377]**⌈

*Kind* Type

*from* uint16

*via* Spi.h

receive by Channel.⌋()

<span id="page-39-1"></span>**8.2.7 Spi\_ChannelType**

*Kind* Type

*Derived from* uint8

*Available via* Spi.h

*Name* Spi\_ChannelType

**[SWS\_Spi\_00378]**⌈

*Derived* 

*Available* 

⌋()

⌋()

Channel.⌋()

<span id="page-39-0"></span>**8.2.6 Spi\_NumberOfDataType**

*Name* Spi\_NumberOfDataType

send and / or receive by Channel

*Description* Specifies the identification (ID) for a Channel.

41 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**[SWS\_Spi\_00358]** ⌈The type Spi\_SequenceType specifies the identification (ID) for

**[SWS\_Spi\_00168]** ⌈The type Spi\_SequenceType is used for specifying the identi-

**[SWS\_Spi\_00166]** ⌈The type Spi\_ChannelType is used for specifying the identifi-

**[SWS\_Spi\_00357]** ⌈The type Spi\_JobType specifies the identification (ID) for a

**[SWS\_Spi\_00167]** ⌈The type Spi\_JobType is used for specifying the identification

cation (ID) for a Channel.⌋()

*Name* Spi\_JobType

*Description* Specifies the identification (ID) for a Job.

*Description* Specifies the identification (ID) for a sequence of jobs.

*Kind* Type

*Derived from* uint16

*Available via* Spi.h

⌋()

⌋()

Job.⌋()

(ID) for a Job.⌋()

**[SWS\_Spi\_00380]**⌈

<span id="page-40-1"></span>**8.2.9 Spi\_SequenceType**

*Kind* Type

*Derived from* uint8

*Available via* Spi.h

a sequence of jobs.⌋()

<span id="page-40-2"></span>**8.2.10 Spi\_HWUnitType [SWS\_Spi\_00381]**⌈

*Name* Spi\_SequenceType

fication (ID) for a sequence of jobs.⌋()

<span id="page-40-0"></span>**8.2.8 Spi\_JobType [SWS\_Spi\_00379]**⌈

The asynchronous mechanism is ensured by polling, so interrupts related to SPI busses handled asynchronously

The asynchronous mechanism is ensured by interrupt, so interrupts related to SPI busses handled asynchronously

42 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

*Description* Specifies the identification (ID) for a SPI Hardware microcontroller peripheral (unit).

**[SWS\_Spi\_00359]** ⌈The type Spi\_HWUnitType specifies the identification (ID) for a

**[SWS\_Spi\_00169]** ⌈The type Spi\_HWUnitType is used for specifying the identifica-

are disabled.

are enabled.

**[SWS\_Spi\_00360]** ⌈The asynchronous mechanism is selected by the API

**[SWS\_Spi\_00170]** ⌈The type Spi\_AsyncModeType is used for specifying the asyn-

**[SWS\_Spi\_00150]** ⌈The type Spi\_AsyncModeType is made available or not depending on the pre-compile time parameter: SpiLevelDelivered. This is only rel-

*Name* Spi\_HWUnitType

<span id="page-41-0"></span>**8.2.11 Spi\_AsyncModeType**

*Name* Spi\_AsyncModeType

SPI\_

MODE

SPI\_POLLING\_

INTERRUPT\_

asynchronously.

MODE 0x00

**[SWS\_Spi\_00382]**⌈

*Range*

*Available* 

⌋()

*via* Spi.h

Spi\_SetAsyncMode. ⌋()

evant for LEVEL 1 and 2.⌋()

*Kind* Enumeration

SPI Hardware microcontroller peripheral (unit).⌋()

tion (ID) for a SPI Hardware microcontroller peripheral (unit).⌋()

0x01

*Description* Specifies the asynchronous mechanism mode for SPI busses handled

chronous mechanism mode for SPI busses handled asynchronously.⌋()

*Kind* Type

*Derived from* uint8

*Available via* Spi.h

⌋()

43 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**[SWS\_Spi\_00013]** ⌈The function Spi\_Init shall initialize all SPI relevant registers

**[SWS\_Spi\_00299]** ⌈The function Spi\_Init provides the service for SPI initializa-

<span id="page-42-2"></span>**[SWS\_Spi\_00361]** ⌈If API Spi\_SetAsyncMode function is called by the parameter value SPI\_POLLING\_MODE then asynchronous mechanism is ensured by polling.

**[SWS\_Spi\_00362]** ⌈If API Spi\_SetAsyncMode function is called by the parameter value SPI\_INTERRUPT\_MODE asynchronous mechanism is ensured by interrupt,

So interrupts related to SPI buses handled asynchronously are disabled.⌋()

so interrupts related to SPI buses handled asynchronously are enabled.⌋()

void Spi\_Init (

*Parameters (in)* ConfigPtr Pointer to configuration set

**[SWS\_Spi\_00298]** ⌈The operation Spi\_Init is Non Re-entrant.⌋()

with the values of the structure referenced by the parameter Config-

)

*Description* Service for SPI initialization.

const Spi\_ConfigType\* ConfigPtr

<span id="page-42-0"></span>**8.3 Function definitions**

*Service Name* Spi\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Spi.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

<span id="page-42-1"></span>**8.3.1 Spi\_Init**

*Syntax*

⌋()

tion.⌋()

**[SWS\_Spi\_00175]**⌈

44 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

accepted

E\_OK: de-initialisation command has been accepted E\_NOT\_OK: de-initialisation command has not been

Ptr.⌋(SRS\_BSW\_00405, SRS\_BSW\_00101, SRS\_SPAL\_12057,

**[SWS\_Spi\_00015]** ⌈After the module initialization using the function Spi\_Init, the

SPI Handler/Driver shall set its state to SPI\_IDLE, the Sequences result to

**[SWS\_Spi\_00151]** ⌈For LEVEL 2 (see chapter [7.2.5](#page-31-0) and SPI103), the function Spi\_Init shall set the SPI Handler/Driver asynchronous mechanism mode to SPI\_POLLING\_MODE by default. Interrupts related to SPI busses shall be disa-

A re-initialization of a SPI Handler/Driver by executing the Spi\_Init() function requires

Parameters of the function Spi\_Init shall be checked as it is explained in section

Std\_ReturnType Spi\_DeInit (

SPI\_SEQ\_OK and the jobs result to SPI\_JOB\_OK.⌋(SRS\_BSW\_00406,

SRS\_SPAL\_12125)

bled.⌋()

*Syntax*

[API parameter checking](#page-65-1)

<span id="page-43-0"></span>**8.3.2 Spi\_DeInit**

**[SWS\_Spi\_00176]**⌈

*Service Name* Spi\_DeInit

*Service ID [hex]* 0x01

*Parameters (in)* None

*(inout)* None

*Parameters (out)* None

*Available via* Spi.h

*Return value* Std\_Return-

Type

*Description* Service for SPI de-initialization.

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

 void )

SRS\_BSW\_00101, SRS\_SPAL\_12057)

a de-initialization before by executing a Spi\_DeInit().

45 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

const Spi\_DataBufferType\* DataBufferPtr

**[SWS\_Spi\_00300]** ⌈The operation Std\_ReturnType Spi\_DeInit( ) is Non Re-

**[SWS\_Spi\_00301]** ⌈When the API Spi\_DeInit has been accepted the return value of

**[SWS\_Spi\_00302]** ⌈When the API Spi\_DeInit has not been accepted the return val-

**[SWS\_Spi\_00303]** ⌈The function Spi\_DeInit provides the service for SPI de-

**[SWS\_Spi\_00021]** ⌈The function Spi\_DeInit shall de-initialize SPI Han-

dler/Driver.⌋(SRS\_BSW\_00336, SRS\_SPAL\_12163, SRS\_SPAL\_12064)

**[SWS\_Spi\_00022]** ⌈After the module de-initialization using the function

Spi\_DeInit, the SPI Handler/Driver shall set its state to SPI\_UNINIT.⌋(SRS\_BSW\_00336, SRS\_SPAL\_12163)

> Std\_ReturnType Spi\_WriteIB ( Spi\_ChannelType Channel,

**[SWS\_Spi\_00252]** ⌈In case of the SPI Handler/Driver state is not SPI\_BUSY, the deInitialization function shall put all already initialized microcontroller SPI peripherals

**[SWS\_Spi\_00253]** ⌈The function call Spi\_DeInit shall be rejected if the status of SPI

The SPI Handler/Driver shall have been initialized before the function Spi\_DeInit

⌋()

entrant.⌋()

initialization.⌋()

this function shall be E\_OK.⌋()

ue of this function shall be E\_NOT\_OK.⌋()

into the same state such as Power On Reset.⌋()

is called, otherwise see [\[SWS\\_Spi\\_00046\]](#page-66-1).

Handler/Driver is SPI\_BUSY.⌋()

<span id="page-44-0"></span>**8.3.3 Spi\_WriteIB**

**[SWS\_Spi\_00177]**⌈

*Syntax*

*Service Name* Spi\_WriteIB

)

Pointer to source data buffer. If this pointer is null, it is assumed that the data to be transmitted is not relevant and the default transmit

value of this channel will be used instead.

E\_OK: write command has been accepted

*Description* Service for writing one or more data to an IB SPI Handler/Driver Channel specified

**[SWS\_Spi\_00305]** ⌈When the API Spi\_WriteIB command has been accepted the

**[SWS\_Spi\_00306]** ⌈When the API Spi\_WriteIB command has not been accepted

**[SWS\_Spi\_00307]** ⌈The function Spi\_WriteIB provides the service for writing one or

**[SWS\_Spi\_00018]** ⌈The function Spi\_WriteIB shall write one or more data to an

**[SWS\_Spi\_00024]** ⌈The function Spi\_WriteIB shall take over the given parame-

ters, and save the pointed data to the internal buffer defined with the function

more data to an IB SPI Handler/Driver Channel by the respective parameter.⌋()

IB SPI Handler/Driver Channel specified by the respective parame-

**[SWS\_Spi\_00304]** ⌈The operation Spi\_WriteIB is Re-entrant.⌋()

E\_NOT\_OK: write command has not been accepted

46 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

⌋()

*(inout)* None

*(out)* None

*Available via* Spi.h

*(in)*

*[hex]* 0x02

*Sync/Async* Synchronous

Channel Channel ID.

DataBuffer

Ptr

Std\_- Return-Type

function returns the value E\_OK.⌋()

the function returns the value E\_NOT\_OK.⌋()

ter.⌋(SRS\_Spi\_12101, SRS\_Spi\_12153)

Spi\_Init.⌋()

by parameter.

*Reentrancy* Reentrant

47 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

E\_OK: Transmission command has been accepted E\_NOT\_OK: Transmission command has not been

**[SWS\_Spi\_00023]** ⌈If the given parameter "DataBufferPtr" is null, the function

default transmit value of the given channel shall be used instead.⌋()

vant for Channels with IB.⌋()

tion [API parameter checking.](#page-65-1)

<span id="page-46-0"></span>**8.3.4 Spi\_AsyncTransmit**

*Service Name* Spi\_AsyncTransmit

)

*Parameters (in)* Sequence Sequence ID.

Type

*Description* Service to transmit data on the SPI bus.

Spi\_SequenceType Sequence ) is Re-entrant.⌋()

**[SWS\_Spi\_00178]**⌈

*Service ID [hex]* 0x03

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*(inout)* None

*Parameters (out)* None

*Available via* Spi.h

*Return value* Std\_Return-

*Syntax*

*Parameters* 

⌋()

is called, otherwise see [\[SWS\\_Spi\\_00046\]](#page-66-1).

Spi\_WriteIB shall assume that the data to be transmitted is not relevant and the

**[SWS\_Spi\_00137]** ⌈The function Spi\_WriteIB shall be pre-compile time configurable by the parameter SpiChannelBuffersAllowed. This function is only rele-

Parameters of the function Spi\_WriteIB shall be checked as it is explained in sec-

The SPI Handler/Driver shall have been initialized before the function Spi\_WriteIB

Std\_ReturnType Spi\_AsyncTransmit (

accepted

**[SWS\_Spi\_00308]** ⌈The operation Std\_ReturnType Spi\_AsyncTransmit(

Spi\_SequenceType Sequence

48 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**[SWS\_Spi\_00309]** ⌈When the API Spi\_AsyncTransmit command has been accept-

**[SWS\_Spi\_00310]** ⌈When the API Spi\_AsyncTransmit command has not been ac-

**[SWS\_Spi\_00311]** ⌈The function Spi\_AsyncTransmit provides service to transmit

**[SWS\_Spi\_00020]** ⌈The function Spi\_AsyncTransmit shall take over the given parameter, initiate a transmission, set the SPI Handler/Driver status to SPI\_BUSY,

**[SWS\_Spi\_00194]** ⌈When the function Spi\_AsyncTransmit is called, shall take over the given parameter and set the Job status to SPI\_JOB\_QUEUED, which can be ob-

**[SWS\_Spi\_00157]** ⌈When the function Spi\_AsyncTransmit is called, the SPI Handler/Driver shall handle the Job results. Result shall be SPI\_JOB\_PENDING when

**[SWS\_Spi\_00292]** ⌈When the function Spi\_AsyncTransmit is called, the SPI Handler/Driver shall handle the Job results. Result shall be SPI\_JOB\_OK when the

**[SWS\_Spi\_00293]** ⌈When the function Spi\_AsyncTransmit is called, the SPI Handler/Driver shall handle the Job results. Result shall be SPI\_JOB\_FAILED when the

**[SWS\_Spi\_00081]** ⌈When the function Spi\_AsyncTransmit is called and the requested Sequence is already in state SPI\_SEQ\_PENDING, the SPI Handler/Driver shall not take in account this new request and this function shall return with value

**[SWS\_Spi\_00266]** ⌈When the function Spi\_AsyncTransmit is called and the requested Sequence is already in state SPI\_SEQ\_PENDING the SPI Handler/Driver

set the sequence result to SPI\_SEQ\_PENDING and return. ⌋(SRS\_Spi\_12099,

ed the function shall return the value E\_OK.⌋()

data on the SPI bus.⌋()

SRS\_Spi\_12101, SRS\_Spi\_12103)

the transmission of Jobs is started.⌋()

transmission of Jobs is success.⌋()

transmission of Jobs is failed.⌋()

E\_NOT\_OK, in this case.⌋()

cepted the function shall return the value E\_NOT\_OK.⌋()

tained by calling the API service Spi\_GetJobResult.⌋()

49 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

Parameters of the function Spi\_AsyncTransmit shall be checked as explained in

shall report the SPI\_E\_SEQ\_PENDING error according to [SWS\_BSW\_00042] and

SPI\_SEQ\_PENDING, the SPI Handler/Driver shall not take into account this new request and this function shall return the value E\_NOT\_OK. In this case and according to [SWS\_BSW\_00042] and [SWS\_BSW\_00045], the SPI Handler/Driver shall report

<span id="page-48-0"></span>**[SWS\_Spi\_00035]** ⌈When the function Spi\_AsyncTransmit is used with EB and the source data pointer has been provided as NULL using the Spi\_SetupEB method, the default transmit data configured for each channel shall be transmitted. (See also

<span id="page-48-1"></span>**[SWS\_Spi\_00036]** ⌈When the function Spi\_AsyncTransmit is used with EB and the destination data pointer has been provided as NULL using the Spi\_SetupEB

**[SWS\_Spi\_00055]** ⌈When the function Spi\_AsyncTransmit is used for a Sequence with linked Jobs, the function shall transmit from the first Job up to the last

**[SWS\_Spi\_00057]** ⌈ At the end of a sequence transmission initiated by the function Spi\_AsyncTransmit and if configured, the SPI Handler/Driver shall invoke the sequence notification call-back function after the last Job end notification if this one is

**[SWS\_Spi\_00133]** ⌈The function Spi\_AsyncTransmit is pre-compile time se-

**[SWS\_Spi\_00173]** ⌈The SPI Handler/Driver's environment shall call the function Spi\_AsyncTransmit after a function call of Spi\_SetupEB for EB Channels or a

function call of Spi\_WriteIB for IB Channels but before the function call

lectable by the configuration parameter SpiLevelDelivered. This function is only

method, the SPI Handler/Driver shall ignore receiving data (See also

**[SWS\_Spi\_00086]** ⌈When the function Spi\_AsyncTransmit is called and the re-

quested Sequence shares Jobs with another sequence that is in the state

[SWS\_BSW\_00045].⌋()

[\[SWS\\_Spi\\_00030\]](#page-51-1))⌋()

the SPI\_E\_SEQ\_PENDING error.⌋()

Job in the sequence.⌋(SRS\_Spi\_12181)

relevant for LEVEL 1 and LEVEL 2.⌋()

section [API parameter checking](#page-65-1)

Spi\_ReadIB.⌋()

[\[SWS\\_SPI\\_00028\]](#page-51-0))⌋(SRS\_Spi\_12200, SRS\_Spi\_12201)

also configured.⌋(SRS\_SPAL\_00157, SRS\_Spi\_12108)

50 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

The SPI Handler/Driver shall have been initialized before the function Spi\_AsyncTransmit is called otherwise see [\[SWS\\_Spi\\_00046\]](#page-66-1).

> Std\_ReturnType Spi\_ReadIB ( Spi\_ChannelType Channel,

Spi\_DataBufferType\* DataBufferPointer

*(out)* DataBufferPointer Pointer to destination data buffer in RAM

*Return value* Std\_ReturnType E\_OK: read command has been accepted

Driver Channel specified by parameter.

**[SWS\_Spi\_00312]** ⌈The operation Spi\_ReadIB is Re-entrant.⌋()

*Description* Service for reading synchronously one or more data from an IB SPI Handler/

**[SWS\_Spi\_00313]** ⌈The function Spi\_ReadIB return values E\_OK: read command

**[SWS\_Spi\_00314]** ⌈The function Spi\_ReadIB return values E\_NOT\_OK: read com-

**[SWS\_Spi\_00315]** ⌈The function Spi\_ReadIB provides the service for reading synchronously one or more data from an IB SPI Handler/Driver Channel specified by

E\_NOT\_OK: read command has not been accepted

<span id="page-49-0"></span>**8.3.5 Spi\_ReadIB**

**[SWS\_Spi\_00179]**⌈

*Service ID [hex]* 0x04

*(inout)* None

*Available via* Spi.h

has been accepted.⌋()

parameter.⌋()

mand has not been accepted.⌋()

*Syntax*

*Parameters* 

*Parameters* 

⌋()

*Service Name* Spi\_ReadIB

*Sync/Async* Synchronous

*Reentrancy* Reentrant

)

*Parameters (in)* Channel Channel ID.

51 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

BufferPtr Pointer to destination data buffer in RAM.

Length (number of data elements) of the data to be transmitted from SrcDataBufferPtr and/or received from DesDataBufferPtr Min.: 1 Max.:

Max of data specified at configuration for this channel

**[SWS\_Spi\_00016]** ⌈The function Spi\_ReadIB shall read synchronously one or more data from an IB SPI Handler/Driver Channel specified by the respective

**[SWS\_Spi\_00027]** ⌈The SPI Handler/Driver's environment shall call the function

Spi\_ReadIB after a Transmit method call to have relevant data within IB Channel.⌋()

**[SWS\_Spi\_00138]** ⌈The function Spi\_ReadIB is pre-compile time configurable by the parameter SpiChannelBuffersAllowed. This function is only relevant for

Parameters of the function Spi\_ReadIB shall be checked as it is explained in sec-

The SPI Handler/Driver shall have been initialized before the function Spi\_ReadIB

const Spi\_DataBufferType\* SrcDataBufferPtr,

Spi\_DataBufferType\* DesDataBufferPtr,

parameter.⌋(SRS\_Spi\_12099, SRS\_Spi\_12152)

Channels with IB.⌋()

<span id="page-50-0"></span>**8.3.6 Spi\_SetupEB**

**[SWS\_Spi\_00180]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*(out)* None

*(in)*

*[hex]* 0x05

*Service Name* Spi\_SetupEB

)

SrcData

Length

DesData

*Sync/Async* Synchronous

*Reentrancy* Reentrant

tion [API parameter checking.](#page-65-1)

is called otherwise see [\[SWS\\_Spi\\_00046\]](#page-66-1).

Std\_ReturnType Spi\_SetupEB ( Spi\_ChannelType Channel,

Spi\_NumberOfDataType Length

BufferPtr Pointer to source data buffer.

Channel Channel ID.

E\_OK: Setup command has been accepted

*Description* Service to setup the buffers and the length of data for the EB SPI Handler/Driver

**[SWS\_Spi\_00317]** ⌈Return values of the function Spi\_SetupEB are E\_OK: Setup command has been accepted and E\_NOT\_OK: Setup command has not been ac-

**[SWS\_Spi\_00318]** ⌈The function Spi\_SetupEB provides the service to setup the

buffers and the length of data for the EB SPI Handler/Driver Channel specified.⌋()

**[SWS\_Spi\_00058]** ⌈The function Spi\_SetupEB shall set up the buffers and the

length of data for the specific EB SPI Handler/Driver Channel.⌋(SRS\_Spi\_12103)

As these attributes are persistent, they will be used for all succeeding calls to a

<span id="page-51-0"></span>**[SWS\_Spi\_00028]** ⌈When the SPI Handler/Driver's environment is calling the function Spi\_SetupEB with the parameter SrcDataBufferPtr being a Null pointer, the function shall transmit the default transmit value configured for the channel after a

<span id="page-51-1"></span>**[SWS\_Spi\_00030]** ⌈When the function Spi\_SetupEB is called with the parameter DesDataBufferPtr being a Null pointer, the SPI Handler/Driver shall ignore the received data after a Transmit method is requested.(See also [\[SWS\\_Spi\\_00036\]](#page-48-1))⌋()

**[SWS\_Spi\_00037]** ⌈The SPI Handler/Driver's environment shall call the

Handler/Driver's environment calls a Transmit method on them.⌋()

Spi\_SetupEB function once for each Channel with EB declared before the SPI

**[SWS\_Spi\_00067]** ⌈The function Spi\_SetupEB shall update the buffer pointers and

**[SWS\_Spi\_00316]** ⌈The operation Spi\_SetupEB is Re-entrant.⌋()

length attributes of the specified Channel with the provided val-

Transmit method is requested. (See also [\[SWS\\_Spi\\_00035\]](#page-48-0))⌋()

Transmit method (for the specified Channel).

E\_NOT\_OK: Setup command has not been accepted

52 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

*Return value*

⌋()

cepted.⌋()

ues.⌋(SRS\_Spi\_12103)

*Available via* Spi.h

Std\_- Return-Type

Channel specified.

53 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**[SWS\_Spi\_00139]** ⌈The function Spi\_SetupEB is pre-compile time configurable by the parameter SpiChannelBuffersAllowed. This function is only relevant for

Parameters of the function Spi\_SetupEB shall be checked as it is explained in sec-

Channels with EB.⌋()

tion [API parameter checking.](#page-65-1)

54 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

Spi\_JobResultType Spi\_GetJobResult (

Spi\_JobType Job

The SPI Handler/Driver shall have been initialized before the function Spi\_SetupEB

Spi\_StatusType Spi\_GetStatus (

*Return value* Spi\_StatusType Spi\_StatusType

**[SWS\_Spi\_00319]** ⌈The operation Spi\_GetStatus is Re-entrant.⌋()

*Description* Service returns the SPI Handler/Driver software module status.

**[SWS\_Spi\_00320]** ⌈The function Spi\_GetStatus returns the SPI Handler/Driver

**[SWS\_Spi\_00025]** ⌈The function Spi\_GetStatus shall return the SPI Han-

dler/Driver software module status.⌋(SRS\_SPAL\_12064, SRS\_Spi\_12104)

is called otherwise see [\[SWS\\_Spi\\_00046\]](#page-66-1).

 void )

*Service Name* Spi\_GetStatus

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Spi.h

software module status.⌋()

<span id="page-53-1"></span>**8.3.8 Spi\_GetJobResult**

*Service Name* Spi\_GetJobResult

)

**[SWS\_Spi\_00182]**⌈

*Syntax*

*Service ID [hex]* 0x06

<span id="page-53-0"></span>**8.3.7 Spi\_GetStatus**

**[SWS\_Spi\_00181]**⌈

*Syntax*

⌋()

55 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

*Parameters (in)* Job Job ID. An invalid job ID will return an undefined result.

*Description* This service returns the last transmission result of the specified Job.

**[SWS\_Spi\_00321]** ⌈The operation Spi\_GetJobResult is Re-entrant.⌋()

sion result of the specified Job. ⌋(SRS\_SPAL\_00157, SRS\_Spi\_12104)

(SPI\_JOB\_OK) or failed (SPI\_JOB\_FAILED).⌋(SRS\_SPAL\_00157)

If SPI Handler/Driver has not been initialized before the function Spi\_GetJobResult is called, the return value is undefined.

*Syntax* Spi\_SeqResultType Spi\_GetSequenceResult (

**[SWS\_Spi\_00322]** ⌈The function Spi\_GetJobResult service returns the last trans-

**[SWS\_Spi\_00026]** ⌈The function Spi\_GetJobResult shall return the last transmis-

**[SWS\_Spi\_00038]** ⌈The SPI Handler/Driver's environment shall call the function Spi\_GetJobResult to inquire whether the Job transmission has succeeded

NOTE: Every new transmit job that has been accepted by the SPI Handler/Driver overwrites the previous job result with SPI\_JOB\_QUEUED or SPI\_JOB\_PENDING.

Parameters of the function Spi\_GetJobResult shall be checked as it is explained

*Service ID [hex]* 0x07

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Spi.h

mission result of the specified Job.⌋()

in section [API parameter checking.](#page-65-1)

<span id="page-54-0"></span>**8.3.9 Spi\_GetSequenceResult**

*Service Name* Spi\_GetSequenceResult

**[SWS\_Spi\_00183]**⌈

⌋()

*Return value* Spi\_JobResultType Spi\_JobResultType

*Sync/Async* Synchronous

*Reentrancy* Reentrant

56 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

Spi\_SequenceType Sequence

*Parameters (in)* Sequence Sequence ID. An invalid sequence ID will return an undefined result.

*Description* This service returns the last transmission result of the specified Sequence.

**[SWS\_Spi\_00323]** ⌈The operation Spi\_GetSequenceResult is Re-entrant.⌋()

**[SWS\_Spi\_00324]** ⌈The function Spi\_GetSequenceResult shall return the last

**[SWS\_Spi\_00042]** ⌈The SPI Handler/Driver's environment shall call the function Spi\_GetSequenceResult to inquire whether the full Sequence transmission has

succeeded (SPI\_SEQ\_OK) or failed (SPI\_SEQ\_FAILED).⌋(SRS\_SPAL\_00157,

- Every new transmit sequence that has been accepted by the SPI Han-

Parameters of the function Spi\_GetSequenceResult shall be checked as it is ex-

- If the SPI Handler/Driver has not been initialized before the function Spi\_GetSequenceResult is called, the return value is undefined.

dler/Driver overwrites the previous sequence result with SPI\_SEQ\_PENDING.

transmission result of the specified Sequence.⌋( SRS\_SPAL\_00157,

Type Spi\_SeqResultType

)

*Service ID [hex]* 0x08

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Parameters (out)* None

*Available via* Spi.h

SRS\_Spi\_12104)

SRS\_Spi\_12170)

plained in section [API parameter checking.](#page-65-1)

<span id="page-55-0"></span>**8.3.10 Spi\_GetVersionInfo**

**[SWS\_Spi\_00184]**⌈

Note:

*Return value* Spi\_SeqResult-

57 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

E\_NOT\_OK: Transmission failed

*Return value* Std\_ReturnType E\_OK: Transmission has been successful

*Service Name* Spi\_GetVersionInfo

*Service ID [hex]* 0x09

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* Spi.h

is a NULL pointer.⌋()

**[SWS\_Spi\_00185]**⌈

*Syntax*

<span id="page-56-0"></span>**8.3.11 Spi\_SyncTransmit**

*Service ID [hex]* 0x0a

*Parameters (inout)* None

*Parameters (out)* None

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* Spi\_SyncTransmit

)

*Parameters (in)* Sequence Sequence ID.

*Description* Service to transmit data on the SPI bus

*Sync/Async* Synchronous

*Reentrancy* Reentrant

)

void Spi\_GetVersionInfo (

*Description* This service returns the version information of this module.

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_Spi\_00371]** ⌈If Det is enabled, the parameter versioninfo shall be checked for being NULL. The error SPI\_E\_PARAM\_POINTER shall be reported in case the value

Std\_ReturnType Spi\_SyncTransmit (

Spi\_SequenceType Sequence

*Syntax*

⌋()

58 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

lectable by the configuration parameter SpiLevelDelivered. This function is only

*Available via* Spi.h

sion request has been successful.⌋()

transmission request failed.⌋()

data on the SPI bus.⌋()

SRS\_Spi\_12154)

**[SWS\_Spi\_00327]** ⌈The operation Spi\_SyncTransmit is Re-entrant.⌋()

**[SWS\_Spi\_00328]** ⌈The function Spi\_SyncTransmit returns E\_OK if the transmis-

**[SWS\_Spi\_00329]** ⌈The function Spi\_SyncTransmit returns E\_NOT\_OK if the

**[SWS\_Spi\_00330]** ⌈The function Spi\_SyncTransmit provides the service to transmit

**[SWS\_Spi\_00134]** ⌈When the function Spi\_SyncTransmit is called, shall take over the given parameter and set the SPI Handler/Driver status to SPI\_BUSY can be obtained calling the API service SPI\_GetStatus.⌋(SRS\_Spi\_12152, SRS\_Spi\_12153,

**[SWS\_Spi\_00285]** ⌈When the function Spi\_SyncTransmit is called, shall take over the given parameter and set the Sequence status to SPI\_SEQ\_PENDING can be

**[SWS\_Spi\_00286]** ⌈When the function Spi\_SyncTransmit is called, shall take over the given parameter and set the Job status to SPI\_JOB\_PENDING can be obtained

**[SWS\_Spi\_00135]** ⌈When the function Spi\_SyncTransmit is called while a sequence is on transmission and SPI\_SUPPORT\_CONCURRENT\_SYNC\_TRANSMIT is

dler/Driver shall not take into account this new transmission request and the function shall return the value E\_NOT\_OK (see [\[SWS\\_Spi\\_00114\]](#page-27-1)). In this case, the SPI Han-

disabled or another sequence is on transmission on same bus, the SPI Han-

**[SWS\_Spi\_00136]** ⌈The function Spi\_SyncTransmit is pre-compile time se-

dler/Driver shall report the SPI\_E\_SEQ\_IN\_PROCESS error according to

[SWS\_BSW\_00042] and [SWS\_BSW\_00045].⌋(SRS\_Spi\_12093)

obtained calling the API service Spi\_GetSequenceResult.⌋()

calling the API service Spi\_GetJobResult.⌋()

relevant for LEVEL 0 and LEVEL 2.⌋()

⌋()

59 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**[SWS\_Spi\_00142]** ⌈The function Spi\_GetHWUnitStatus is pre-compile time con-

figurable On / Off by the configuration parameter SpiHwStatusApi.⌋()

Parameters of the function Spi\_SyncTransmit shall be checked as it is explained

Spi\_StatusType Spi\_GetHWUnitStatus (

*Parameters (in)* HWUnit SPI Hardware microcontroller peripheral (unit) ID.

*Description* This service returns the status of the specified SPI Hardware microcontroller

**[SWS\_Spi\_00332]** ⌈The function Spi\_GetHWUnitStatus service returns the status of

**[SWS\_Spi\_00141]** ⌈The function Spi\_GetHWUnitStatus shall return the status of the

**[SWS\_Spi\_00287]** ⌈The SPI Handler/Driver's environment shall call this function to inquire whether the specified SPI Hardware microcontroller peripheral is SPI\_IDLE or

**[SWS\_Spi\_00331]** ⌈The operation Spi\_GetHWUnitStatus is Re-entrant.⌋()

Spi\_HWUnitType HWUnit

in section [API parameter checking](#page-65-1)

*Service Name* Spi\_GetHWUnitStatus

)

*Return value* Spi\_StatusType Spi\_StatusType

the specified SPI Hardware microcontroller peripheral.⌋()

specified SPI Hardware microcontroller peripheral.⌋()

peripheral.

<span id="page-58-0"></span>**8.3.12 Spi\_GetHWUnitStatus**

**[SWS\_Spi\_00186]**⌈

*Service ID [hex]* 0x0b

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Parameters (out)* None

*Available via* Spi.h

SPI\_BUSY.⌋()

*Syntax*

*Parameters* 

⌋()

60 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**[SWS\_Spi\_00334]** ⌈The function Spi\_Cancel service cancels the specified on-going

**[SWS\_Spi\_00144]** ⌈The function Spi\_Cancel shall cancel the specified on-going

With other words, the Spi\_Cancel function stops a Sequence transmission after a (possible) on transmission Job ended and before a (potential) next Job transmission

sequence transmission without cancelling any Job transmission and set the se-

Parameters of the function Spi\_GetHWUnitStatus shall be checked as it is ex-

If SPI Handler/Driver has not been initialized before the function Spi\_GetHWUnitStatus is called, the return value is undefined.

void Spi\_Cancel (

*Parameters (in)* Sequence Sequence ID.

**[SWS\_Spi\_00333]** ⌈The operation Spi\_Cancel is Re-entrant.⌋()

Spi\_SequenceType Sequence

*Description* Service cancels the specified on-going sequence transmission.

plained in section [API parameter checking.](#page-65-1)

)

<span id="page-59-0"></span>**8.3.13 Spi\_Cancel**

**[SWS\_Spi\_00187]**⌈

*Syntax*

⌋()

starts.

*Service Name* Spi\_Cancel

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Spi.h

sequence transmission.⌋()

quence result to SPI\_SEQ\_CANCELLED.⌋()

*Service ID [hex]* 0x0c

61 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**[SWS\_Spi\_00336]** ⌈Return value of the function Spi\_SetAsyncMode is E\_OK: Set-

**[SWS\_Spi\_00145]** ⌈When the sequence is cancelled by the function Spi\_Cancel and if configured, the SPI Handler/Driver shall call the sequence notification call-back

**[SWS\_Spi\_00146]** ⌈The function Spi\_Cancel is pre-compile time configurable On /

The SPI Handler/Driver is not responsible on external devices damages or undefined state due to cancelling a sequence transmission. It is up to the SPI Handler/Driver's

Std\_ReturnType Spi\_SetAsyncMode (

*Return value* Std\_ReturnType E\_OK: Setting command has been done

*Description* Service to set the asynchronous mechanism mode for SPI busses handled

**[SWS\_Spi\_00335]** ⌈The operation Spi\_SetAsyncMode is Non Re-entrant.⌋()

E\_NOT\_OK: setting command has not been accepted

Spi\_AsyncModeType Mode

*Parameters (in)* Mode New mode required.

asynchronously.

function instead of starting a potential next job belonging to it.⌋()

Off by the configuration parameter SpiCancelApi.⌋()

environment to be aware to what it is doing!

<span id="page-60-0"></span>**8.3.14 Spi\_SetAsyncMode**

*Service Name* Spi\_SetAsyncMode

)

**[SWS\_Spi\_00188]**⌈

*Service ID [hex]* 0x0d

*(inout)* None

*Parameters (out)* None

*Available via* Spi.h

ting command has been done.⌋()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters* 

⌋()

62 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**[SWS\_Spi\_00337]** ⌈Return value of the function Spi\_SetAsyncMode is E\_NOT\_OK:

**[SWS\_Spi\_00338]** ⌈The function Spi\_SetAsyncMode service to set the asynchro-

**[SWS\_Spi\_00171]** ⌈If the function Spi\_SetAsyncMode is called while the SPI Handler/Driver status is SPI\_BUSY and an asynchronous transmission is in progress, the SPI Handler/Driver shall not change the AsyncModeType and keep the mode type as

**[SWS\_Spi\_00172]** ⌈If Spi\_SetAsyncMode is called while a synchronous transmission is in progress, the SPI Handler/Driver shall set the AsyncModeType according to parameter 'Mode', even if the SPI Handler/Driver status is SPI\_BUSY. The function

**[SWS\_Spi\_00154]** ⌈The function Spi\_SetAsyncMode is pre-compile time se-

lectable by the configuration parameter SpiLevelDelivered. This function is only

This chapter lists all functions provided by the SPI module to lower layer modules.

The SPI Handler/Driver module belongs to the lowest layer of AUTOSAR Software Architecture hence this module specification has not identified any callback functions.

This chapter lists all functions provided by the SPI Handler/Driver and called directly

The SPI Handler/Driver module requires a scheduled function for the management of the asynchronous mode managed with polling (see [SWS\\_Spi\\_00361\)](#page-42-2). The specified

functions below exemplify how to implement them if they are needed.

nous mechanism mode for SPI buses handled asynchronously.⌋()

it is. The function shall return the value E\_NOT\_OK.⌋()

shall return the value E\_OK.⌋()

relevant for LEVEL 1 and 2.⌋()

<span id="page-61-0"></span>**8.4 Callback notifications**

<span id="page-61-1"></span>**8.5 Scheduled functions**

by the Basic Software Module Scheduler.

<span id="page-61-2"></span>**8.5.1 Spi\_MainFunction\_Handling**

*Service Name* Spi\_MainFunction\_Handling

**[SWS\_Spi\_00189]**⌈

setting command has not been accepted.⌋()

void Spi\_MainFunction\_Handling (

This function shall polls the SPI interrupts linked to HW Units allocated to the transmission of SPI sequences to enable the evolution of transmission state machine.

This chapter lists all functions that the SPI Handler/Driver requires from other mod-

The SPI Handler/Driver module requires some interfaces to fulfill its core functionali-

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then this callout shall be called.

This chapter defines all interfaces which are required to fulfill an optional functionality

Called by SW-Cs or BSW modules to report monitor status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore the return value. This API will be available only if ({Dem/DemConfigSet/Dem EventParameter/DemEventReportingType} == STANDARD\_REPORTING)

 void )

*File Description*

63 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

*Syntax*

⌋()

ules.

ty.

*Service ID [hex]* 0x10

*Available via* SchM\_Spi.h

*Description* --

<span id="page-62-0"></span>**8.6 Expected Interfaces**

<span id="page-62-1"></span>**8.6.1 Mandatory Interfaces**

**[SWS\_Spi\_00389]**⌈ **[]**⌈

Det\_Report-

⌋()⌋()

*API Function*

Dem\_Set-

Det\_-

*API Function Header* 

<span id="page-62-2"></span>**8.6.2 Optional Interfaces**

of SPI Handler/Driver module.

*Header* 

*File Description*

ReportError Det.h Service to report development errors.

**[SWS\_Spi\_00339]**⌈

EventStatus Dem.h

64 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The name of these interfaces is not

**[SWS\_Spi\_00075]** ⌈The SPI Handler/Driver shall use the callback routines Spi\_JobEndNotification to inform other software modules about certain states or

**[SWS\_Spi\_00264]** ⌈The SPI Handler/Driver shall use the callback routines Spi\_SeqEndNotification to inform other software modules about certain states or

**[SWS\_Spi\_00265]** ⌈For implement the call back function other modules are required

**[SWS\_Spi\_00044]** ⌈The SPI Handler/Driver's implementer must implement the callback notifications Spi\_JobEndNotification and Spi\_SeqEndNotification as function pointers defined within the initialization da-

**[SWS\_Spi\_00048]** ⌈The callback notifications Spi\_JobEndNotification and

**[SWS\_Spi\_00054]** ⌈If a callback notification is configured as null pointer, no callback

**[SWS\_Spi\_00085]** ⌈It is allowed to use the following API calls within the SPI callback

Spi\_SeqEndNotification shall have no parameters and no return val-

ue.⌋(SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00369)

⌋()

<span id="page-63-0"></span>**8.6.3 Configurable interfaces**

fixed because they are configurable.

state changes.⌋(SRS\_SPAL\_00157)

to provide the routines in the expected manner.⌋()

ta structure (Spi\_ConfigType).⌋(SRS\_SPAL\_12056)

All other SPI Handler/Driver API calls are not allowed.⌋()

shall be executed.⌋(SRS\_SPAL\_12056)

 Spi\_GetSequenceResult Spi\_GetHWUnitStatus

state changes.⌋()

notifications:

 Spi\_ReadIB Spi\_WriteIB Spi\_SetupEB Spi\_GetJobResult

Spi\_Cancel

65 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**8.6.3.1 Spi\_JobEndNotification**

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Spi\_Externals.h

**8.6.3.2 Spi\_SeqEndNotification**

*Sync/Async* Synchronous

*Service Name* (\*Spi\_SeqEndNotification)

 void )

**[SWS\_Spi\_00193]**⌈

*Service Name* (\*Spi\_JobEndNotification)

 void )

has been finished.

end of a Job transmission.⌋(SRS\_SPAL\_00157)

void (\*Spi\_JobEndNotification) (

*Description* Callback routine provided by the user for each Job to notify the caller that a job

<span id="page-64-0"></span>**[SWS\_Spi\_00071]** ⌈If the SpiJobEndNotification is configured (i.e. not a null pointer), the SPI Handler/Driver shall call the configured callback notification at the

Note: This routine might be called on interrupt level, depending on the calling func-

**[SWS\_Spi\_00340]** ⌈The operation SpiJobEndNotification is Re-entrant.⌋()

void (\*Spi\_SeqEndNotification) (

**[SWS\_Spi\_00192]**⌈

*Syntax*

*Parameters* 

⌋()

tion.

*Syntax*

66 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

*Description* Callback routine provided by the user for each Sequence to notify the caller that a

<span id="page-65-2"></span>**[SWS\_Spi\_00073]** ⌈If the SpiSeqEndNotification is configured (i.e. not a null pointer), the SPI Handler/Driver shall call the configured callback notification at the

Note: This routine might be called on interrupt level, depending on the calling func-

**[SWS\_Spi\_00004]** ⌈SPI Handler/driver shall be able to detect the error SPI\_E\_PARAM\_CHANNEL when API service called with wrong parame-

**[SWS\_Spi\_00237]** ⌈SPI Handler/driver shall be able to detect the error

**[SWS\_Spi\_00238]** ⌈SPI Handler/driver shall be able to detect the error

**[SWS\_Spi\_00240]** ⌈SPI Handler/driver shall be able to detect the error

**[SWS\_Spi\_00341]** ⌈The operation SpiSeqEndNotification is Re-entrant.⌋()

sequence has been finished.

end of a Sequence transmission.⌋(SRS\_SPAL\_00157)

ter.⌋(SRS\_BSW\_00327, SRS\_BSW\_00337, SRS\_BSW\_00385)

SPI\_E\_PARAM\_JOB when API service called with wrong parameter.⌋()

SPI\_E\_PARAM\_SEQ when API service called with wrong parameter.⌋()

SPI\_E\_PARAM\_LENGTH when API service called with wrong parameter.⌋()

*Reentrancy* Reentrant

*Parameters (in)* None

*(inout)* None

*(out)* None

*Return value* None

<span id="page-65-0"></span>**8.7 Error detection**

<span id="page-65-1"></span>**8.7.1 API parameter checking**

*Available via* Spi\_Externals.h

*Parameters* 

*Parameters* 

⌋()

tion.

67 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

<span id="page-66-1"></span>**[SWS\_Spi\_00242]** ⌈SPI Handler/driver shall be able to detect the error

**[SWS\_Spi\_00046]** ⌈If development error detection for the SPI module is enabled and the SPI Handler/Driver's environment calls any API function before initialization,

SPI\_E\_UNINIT when API service used without module initialization.⌋()

**[SWS\_Spi\_00241]** ⌈SPI Handler/driver shall be able to detect the error

**[SWS\_Spi\_00031]** ⌈The API parameter Channel shall have a value within the defined channels in the initialization data structure, and the correct type of channel (IB or EB) has to be used with services. Related error value: SPI\_E\_PARAM\_CHANNEL. Otherwise, the service is not done and the return value shall be E\_NOT\_OK.

**[SWS\_Spi\_00032]** ⌈The API parameters Sequence and Job shall have values within

**[SWS\_Spi\_00060]** ⌈The API parameter Length of data shall have a value within the specified buffer maximum value. Related error value:

**[SWS\_Spi\_00258]** ⌈ If the API parameter Length related service is not done and the

**[SWS\_Spi\_00143]** ⌈The API parameter HWUnit shall have a value within the speci-

**[SWS\_Spi\_00288]** ⌈If HWUnit related service is not done and the return value shall

**[SWS\_Spi\_00235]** ⌈If not applicable, the SPI Handler/Driver module's environment

fied range of values. Related error value: SPI\_E\_PARAM\_UNIT.⌋()

the specified range of values. Related errors values: SPI\_E\_PARAM\_SEQ or

SPI\_E\_PARAM\_UNIT when API service called with wrong parameter.⌋()

⌋(SRS\_BSW\_00323)

be SPI\_UNINIT.⌋()

<span id="page-66-0"></span>**8.7.2 SPI state checking**

SPI\_E\_PARAM\_JOB.⌋(SRS\_BSW\_00323)

SPI\_E\_PARAM\_LENGTH.⌋(SRS\_BSW\_00323)

shall pass a NULL pointer to the function Spi\_Init.⌋()

return value shall be E\_NOT\_OK.⌋()

68 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

an error should be reported to the DET with the error value SPI\_E\_UNINIT according

**[SWS\_Spi\_00246]** ⌈SPI Handler/driver shall be able to detect the error SPI\_E\_ALREADY\_INITIALIZED when API SPI\_Init service called while the SPI driv-

If development error detection for the SPI module is enabled, the calling of the routine SPI\_Init() while the SPI driver is already initialized will cause a development error SPI\_E\_ALREADY\_INITIALIZED and the desired functionality shall be left without

**[SWS\_Spi\_00243]** ⌈SPI Handler/driver shall be able to detect the error

**[SWS\_Spi\_00245]** ⌈SPI Handler/driver shall be able to detect the error SPI\_E\_SEQ\_IN\_PROCESS when synchronous transmission service called at wrong

**[SWS\_Spi\_00195]** ⌈SPI Handler/driver shall be able to detect the error SPI\_E\_HARDWARE\_ERROR when an hardware error occur during asynchronous or

synchronous transmit. Please see also SWS\_Spi\_00267 and SWS\_Spi\_00384.⌋()

**[SWS\_Spi\_00254]** ⌈If the Sequence and Job related service is not done and, depending on services, either the return value shall be E\_NOT\_OK or a failed result

**[SWS\_Spi\_00256]** ⌈The SPI Handler/Driver shall not process the invoked function but, depending on the invoked function, shall either return the value E\_NOT\_OK or a

SPI\_E\_SEQ\_PENDING when services called in a wrong sequence.⌋()

to the configuration.⌋(SRS\_BSW\_00406)

er has already been initialized time.⌋()

**[SWS\_Spi\_00233]** ⌈

<span id="page-67-0"></span>**8.7.3 SPI runtime checking**

(SPI\_JOB\_FAILED or SPI\_SEQ\_FAILED).⌋()

failed result (SPI\_JOB\_FAILED or SPI\_SEQ\_FAILED).⌋()

any action.⌋()

time.⌋()

«module» Spi

69 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

Spi\_Init()

The following sequence diagram shows an example of an Init / DeInit calls for a run-

Spi\_Init(const Spi\_ConfigType\*)

<span id="page-68-0"></span>**9 Sequence diagrams**

Spi User

<span id="page-68-2"></span>**9.2 Modes transitions**

ning mode transition.

<span id="page-68-1"></span>**9.1 Initialization**

Description:

«module» Spi

Spi\_GetStatus(Spi\_StatusType)

Spi\_GetStatus(Spi\_StatusType)

Spi\_GetStatus=SPI\_BUSY()

Spi\_Init()

Spi\_Init(const Spi\_ConfigType\*)

Spi\_GetStatus=SPI\_IDLE()

Spi\_DeInit(Std\_ReturnType)

Spi\_DeInit()

Spi\_Init()

Spi\_Init(const Spi\_ConfigType\*)

<span id="page-69-0"></span>**9.3 Write/AsyncTransmit/Read (IB)**

is just reading or writing respectively.

<span id="page-69-1"></span>**9.3.1 One Channel, one Job then one Sequence**

Spi User

Use of SPI Handler/Driver: Embedded software execution, time and code execution undefined during this life

Use of SPI Handler/Driver: Embedded software execution, time and code execution undefined during this life

period.

period.

Description:

Description:

mode.

to de-initialize it.

Use the get status service of SPI Handler/Driver to know its state before

Initialization of SPI Handler/Driver is performed with a specific parameter to run in another

For instance, "ReducePowerConf" is the structure containing all configurations for the

"SLEEP State" with PLL disable.

70 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

The following sequence diagram shows an example of Spi\_WriteIB / Spi\_AsyncTransmit / Spi\_ReadIB calls for a Sequence transmission with only one Job composed of only one Channel. Write or Read step could be skipped when Job

*Sequence Job Channel* ID0 ID1 ID2

Example: Channel ID 2 belongs to Job ID 1 which belongs to Sequence ID 0

AUTOSAR CP R21-11

Initialization of SPI Handler/Driver is performed synchronously with a parameter to run in a mode. For instance, "FullPowerConf" is the structure containing all configurations for the "RUN State" with PLL enable.

Description:

Description:

Description:

Description:

Description:

Description:

Sequence process is called.

called.

Channel transmission.

returns.

«module» Spi

Seq0.Job1()

Spi User

Spi\_AsyncTransmit(Std\_ReturnType,

Spi\_WriteIB()

Spi\_AsyncTransmit()

<Spi\_Job1EndNotification>()

<Spi\_Job1EndNotification>()

Spi\_ReadIB()

Spi\_ReadIB(Std\_ReturnType, Spi\_ChannelType,

Spi\_DataBufferType\*\*)

<Spi\_Seq0EndNotification>()

<Spi\_Seq0EndNotification>()

Spi\_SequenceType)

Spi\_ChannelType, const Spi\_DataBufferType\*)

Spi\_WriteIB(Std\_ReturnType,

71 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

AUTOSAR CP R21-11

Write to the Channel is done synchronously. You pass the Channel ID and the buffer.

Transmission is performing asynchronously. The SPI Handler/Driver records the sequence and

Transmission processing (writing to SPI bus) is done asynchronously according to the sequence requested and the prioritization mechanism. This case is not a Sequence of linked Jobs so the SPI Handler/Driver becomes idle at the end of the

When a Job transmission ends, if it is configured, the "End Job Notification" of the Job process is

When the Sequence transmission ends, if it is configured, the "End Seq Notification" of the

The received data will be allocated in the configured receive buffers, and can be read using

the read function for IB Channels.

72 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

<span id="page-71-0"></span>**9.3.2 Many Channels, one Job then one Sequence**

Spi\_WriteIB()

Spi\_AsyncTransmit(Std\_ReturnType,

Spi\_ChannelType, const Spi\_DataBufferType\*)

Spi\_WriteIB()

Spi\_AsyncTransmit()

<Spi\_Seq0EndNotification>()

<Spi\_Seq0EndNotification>()

Spi\_ReadIB()

Spi\_ReadIB(Std\_ReturnType, Spi\_ChannelType,

Spi\_DataBufferType\*\*)

<Spi\_Job1EndNotification>()

<Spi\_Job1EndNotification>()

just reading or writing respectively.

Spi\_WriteIB(Std\_ReturnType,

Spi\_ChannelType, const Spi\_DataBufferType\*)

Spi\_SequenceType)

Spi\_WriteIB(Std\_ReturnType,

User1: Spi User User2: Spi User

The following sequence diagram shows an example of Spi\_WriteIB / Spi\_AsyncTransmit / Spi\_ReadIB calls for a Sequence transmission with only one Job composed of many Channels. Write or Read steps could be skipped when Job is

Example: Channels ID 2 & 3 belong to Job ID 1 which belongs to Sequence ID 0

*Sequence Job Channel* ID0 ID1 ID2

> «module» Spi

Seq0.Job1()

AUTOSAR CP R21-11

ID3

Write to a Channel is done synchronously. You pass the Channel ID and the buffer. In this case, Channels are within the same Job.

Transmission is performing asynchronously. The SPI Handler/Driver records the sequence and

Transmission processing (writing to SPI bus) is done asynchronously according to the sequence requested and the prioritization mechanism. This case is not a sequence of linked Jobs. At the end of Channels transmission the SPI Handler/Driver becomes idle.

When a Job transmission ends, if it is configured, the "End Job Notification" of the Job process is

When the Sequence transmission ends, if it is configured, the "End Seq Notification" of the

The received data, if there are, will be allocated in the configured receive buffers, and can be read using the read function for IB Channels.

Description:

Description:

Description:

Description:

Description:

Description:

Sequence process is called.

called.

returns.

73 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

<span id="page-72-0"></span>**9.3.3 Many Channels, many Jobs and one Sequence**

Jobs belong to the same Sequence ID 0

ID0

tively.

The following sequence diagram shows an example of Spi\_WriteIB / Spi\_AsyncTransmit / Spi\_ReadIB calls for a Sequence transmission of linked Jobs. Write or Read steps could be skipped when Jobs are just reading or writing respec-

Example: Channels ID 0 to 3 belong to Job ID 1 (higher priority), Channels ID 4 to 10 belong to Job ID 2 (Lower priority) which has not an end notification function. These

*Sequence Job Channel Name Priority*

> ID1 High ID0…ID3 ID2 Low ID4…ID10

Description:

Description:

returns.

Description:

becomes idle.

Description:

Description:

called.

Description:

Sequence process is called.

Job.

Write to a Channel is done synchronously. You pass the Channel ID and the buffer. In this case, Channels are not within the same

Transmission is performing asynchronously. The SPI Handler/Driver records the sequence and

Transmission processing (writing to SPI bus) is done asynchronously according to the sequence requested and the prioritization mechanism. This case is a sequence of linked Jobs. At the end of Channels transmission the SPI Handler/Driver

When the Sequence transmission ends, if it is configured, the "End Seq Notification" of the

When a Job transmission ends, if it is configured, the "End Job Notification" of the Job process is

The received data, if there are, will be allocated in the configured receive buffers, and can be read using the read function for IB Channels.

Spi

74 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

Seq0.Job1()

Seq0.Job2()

Spi\_ReadIB(Std\_ReturnType, Spi\_ChannelType,

<Spi\_Job1EndNotification>()

<Spi\_Job1EndNotification>()

Spi\_AsyncTransmit(Std\_ReturnType,

Spi\_AsyncTransmit()

Spi\_WriteIB()

Spi\_WriteIB()

Spi\_WriteIB(Std\_ReturnType,

Spi\_SequenceType)

Spi\_ReadIB()

<Spi\_Seq0EndNotification>()

<Spi\_Seq0EndNotification>()

Spi\_DataBufferType\*\*)

User1: Spi User User2: Spi User «module»

Spi\_WriteIB(Std\_ReturnType,

Spi\_WriteIB()

Spi\_WriteIB()

Spi\_ChannelType, const Spi\_DataBufferType\*)

Spi\_ChannelType, const Spi\_DataBufferType\*)

loop Channel:=5...10

opt If channel needed

loop Channel:=1...3

opt If channel needed

Spi\_WriteIB(Std\_ReturnType,

Spi\_WriteIB(Std\_ReturnType,

Spi\_ChannelType, const Spi\_DataBufferType\*)

Spi\_ChannelType, const Spi\_DataBufferType\*)

75 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

<span id="page-74-0"></span>**9.3.4 Many Channels, many Jobs and many Sequences**

quence ID 1 which is configured as not interruptible.

*Name Interruptible Name Priority*

The following sequence diagram shows an example of Spi\_WriteIB / Spi\_AsyncTransmit / Spi\_ReadIB calls for Sequences transmission. Write or Read

Example: Channels ID 0 to 3 belong to Job ID 1 (high priority 2), Channels ID 4 to 10 belong to Job ID 2 (Low priority 1) which has not an end notification function. These

Channels ID 11 to 13 belong to Job ID 0 (higher priority 3) which belongs to Se-

*Sequence Job Channel*

ID2 1 ID4…ID10

ID0 Yes ID1 <sup>2</sup> ID0…ID3

ID1 No ID0 3 ID11…ID13

steps could be skipped when Jobs are just reading or writing respectively.

Jobs belong to the same Sequence ID 0 which is configured as interruptible.

Description: Write to a Channel is done synchronously. You pass the Channel ID

and the buffer.

same Job.

Description:

mechanism.

Description:

for IB Channels.

The received data, if there are, will be allocated in the configured receive buffers, and can be read using the read function

Transmission processing (writing to SPI bus) is done asynchronously according to the job requested and the prioritization

This case concerns many Sequences of many Jobs so at the end of a Job transmission SPI Handler/Driver schedule the next Job to transmit. The Job selected has the higher priority and could belong to another Sequence only if the sequence on going is configured as interruptible. At the end of all Sequences transmission SPI Handler/Driver becomes idle.

In this case, Channels are not within the

Spi

76 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

Spi\_ReadIB()

<Spi\_Seq0EndNotification>()

<Spi\_Seq0EndNotification>()

Spi\_ReadIB(Spi\_ChannelType, Spi\_DataType\*):

<Spi\_Seq1EndNotification>()

Spi\_AsyncTransmit()

<Spi\_Job1EndNotification>()

<Spi\_Job1EndNotification>()

<Spi\_Seq1EndNotification>()

Spi\_ReadIB()

Std\_ReturnType

Spi\_ReadIB(Std\_ReturnType, Spi\_ChannelType,

Seq1.Job0()

Seq0.Job2()

Seq0.Job1 (part1)

Seq0.Job1 (part2)

User1: Spi User User2: Spi User «module»

Spi\_WriteIB(Std\_ReturnType,

Spi\_WriteIB(Std\_ReturnType,

Spi\_ChannelType, const Spi\_DataBufferType\*)

Spi\_ChannelType, const Spi\_DataBufferType\*)

Spi\_WriteIB()

Spi\_WriteIB()

loop Channel:=5...10

opt If channel needed

Spi\_WriteIB(Std\_ReturnType,

Spi\_WriteIB(Std\_ReturnType,

Spi\_ChannelType, const Spi\_DataBufferType\*)

Spi\_ChannelType, const Spi\_DataBufferType\*)

Description: Transmission is performing asynchronously. The SPI Handler/Driver records the sequence

loop Channel:=12...13

opt If channel needed

and returns.

Description:

Description: When the Sequence transmission ends, if it is configured, the "End Seq Notification" of the Sequence process is called.

When a Job transmission ends, if it is configured, the "End Job

Spi\_DataBufferType\*\*)

Spi\_AsyncTransmit(Std\_ReturnType,

Spi\_AsyncTransmit(Std\_ReturnType,

Spi\_AsyncTransmit()

Spi\_WriteIB()

Spi\_WriteIB()

Spi\_SequenceType)

Spi\_SequenceType)

Notification" of the Job process is called.

77 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

<span id="page-76-0"></span>**9.4 Setup/AsyncTransmit (EB)**

SRS\_Spi\_12201)

SRS\_Spi\_12202)

<span id="page-76-1"></span>**9.4.1 Variable Number of Data / Constant Number of Data**

<span id="page-76-2"></span>**9.4.2 One Channel, one Job then one Sequence**

be skipped when Job is just reading or writing respectively.

**[SWS\_Spi\_00077]** ⌈To transmit a variable number of data, it is mandatory to call the Spi\_SetupEB function to store new parameters within SPI Handler/Driver before each Spi\_AsyncTransmit function call.⌋(SRS\_Spi\_12198, SRS\_Spi\_12200,

**[SWS\_Spi\_00078]** ⌈To transmit a constant number of data, it is only mandatory to call the Spi\_SetupEB function to store parameters within SPI Handler/Driver before the first Spi\_AsyncTransmit function call.⌋(SRS\_Spi\_12253, SRS\_Spi\_12262,

The following sequence diagram shows an example of Spi\_SetupEB / Spi\_AsyncTransmit calls for a Sequence transmission with only one Job composed of only one Channel. Write or Read accesses are "User Dependant" and could

*Sequence Job Channel* ID0 ID1 ID2

Example: Channel ID 2 belongs to Job ID 1 which belongs to Sequence ID 0

Description:

Description:

Description:

Description:

Description:

Sequence process is called.

called.

Channel transmission.

returns.

«module» Spi

Seq0.Job1()

Spi\_SetupEB()

Spi\_AsyncTransmit()

<Spi\_Seq0EndNotification>()

<Spi\_Seq0EndNotification>()

<Spi\_Job1EndNotification>()

<Spi\_Job1EndNotification>()

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Spi\_AsyncTransmit(Std\_ReturnType,

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

Spi\_SequenceType)

Spi User

78 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

AUTOSAR CP R21-11

Setup a Channel; initialize buffer pointers and length synchronously. Parameters are saved.

Transmission is performing asynchronously. The SPI Handler/Driver records the sequence and

Transmission processing (writing to SPI bus) is done asynchronously according to the sequence requested and the prioritization mechanism. This case is not a Sequence of linked Jobs so the SPI Handler/Driver becomes idle at the end of the

When a Job transmission ends, if it is configured, the "End Job Notification" of the Job process is

When the Sequence transmission ends, if it is configured, the "End Seq Notification" of the

79 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

<Spi\_Seq0EndNotification>()

<Spi\_Seq0EndNotification>()

Spi\_AsyncTransmit()

Spi\_SetupEB()

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

<Spi\_Job1EndNotification>()

<Spi\_Job1EndNotification>()

Spi\_AsyncTransmit(Std\_ReturnType,

Spi\_SetupEB()

Spi\_SequenceType)

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

<span id="page-78-0"></span>**9.4.3 Many Channels, one Job then one Sequence**

be skipped when Job is just reading or writing respectively.

User1: Spi User User2: Spi User

The following sequence diagram shows an example of Spi\_SetupEB / Spi\_AsyncTransmit calls for a Sequence transmission with only one Job composed of many Channels. Write or Read accesses are "User Dependant" and could

Example: Channels ID 2 & 3 belong to Job ID 1 which belongs to Sequence ID 0

*Sequence Job Channel* ID0 ID1 ID2

> «module» Spi

Seq0.Job1()

AUTOSAR CP R21-11

ID3

Setup a Channel; initialize buffer pointers and length synchronously. Parameters are saved. In this case, Channels are within the same Job.

Transmission is performing asynchronously. The SPI Handler/Driver records the sequence and

Transmission processing (writing to SPI bus) is done asynchronously according to the sequence requested and the prioritization

This case is not a sequence of linked Jobs. At the end of Channels transmission the SPI Handler/Driver becomes idle.

When a Job transmission ends, if it is configured, the "End Job Notification" of the

When the Sequence transmission ends, if it is configured, the "End Seq Notification" of the

The received data, if there are, will be directly stored in EB Channel receive buffer and can be

Description:

Description:

Description:

mechanism.

Description:

Description:

used such as.

Job process is called.

Sequence process is called.

returns.

80 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

81 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

<span id="page-80-0"></span>**9.4.4 Many Channels, many Jobs and one Sequence**

ing or writing respectively.

Jobs belong to the same Sequence ID 0

The following sequence diagram shows an example of Spi\_SetupEB / Spi\_AsyncTransmit calls for a Sequence transmission of linked Jobs. Write or Read accesses are "User Dependant" and could be skipped when Job is just read-

Example: Channels ID 0 to 3 belong to Job ID 1 (higher priority), Channels ID 4 to 10 belong to Job ID 2 (Lower priority) which has not an end notification function. These

*Sequence Job Channel*

ID0 ID1 ID0…ID3

ID2 ID4…ID10

Description:

Description:

Description:

Description:

used such as.

Description:

The received data will be allocated in the configured receive buffers, and can be read using

the read function for IB Channels.

returns.

Job.

Setup a Channel; initialize buffer pointers and length synchronously. Parameters are saved. In this case, Channels are not within the same

Transmission is performing asynchronously. The SPI Handler/Driver records the sequence and

Transmission processing (writing to SPI bus) is done asynchronously according to the job requested and the prioritization mechanism. This case is a Sequence of linked Jobs so at the end of a Job transmission SPI Handler/Driver schedule the next Job to transmit. At the end of Sequence transmission the SPI

When the Sequence transmission ends, if it is configured, the "End Seq Notification" of the

The received data, if there are, will be directly stored in EB Channel receive buffer and can be

Handler/Driver becomes idle.

Sequence process is called.

Spi

82 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

Seq0.Job1()

Seq0.Job2()

User1: Spi User User2: Spi User «module»

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const Spi\_DataBufferType\*, Spi\_DataBufferType\*\*,

Spi\_NumberOfDataType)

<Spi\_Job1EndNotification>()

<Spi\_Seq0EndNotification>()

<Spi\_Seq0EndNotification>()

<Spi\_Job1EndNotification>()

Spi\_AsyncTransmit(Std\_ReturnType,

Spi\_AsyncTransmit()

Spi\_SetupEB()

Spi\_SetupEB()

Spi\_SequenceType)

Spi\_SetupEB()

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

Spi\_SetupEB()

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

Description: When a Job transmission ends, if it is configured, the "End Job Notification" of the Job process is called.

loop Channel:=5...10

opt If channel needed

loop Channel:=1...3 opt If channel needed

83 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

<span id="page-82-0"></span>**9.4.5 Many Channels, many Jobs and many Sequences**

quence ID 1 which is configured as not interruptible.

*Name Interruptible Name Priority*

spectively.

ID0 Yes

The following sequence diagram shows an example of Spi\_SetupEB / Spi\_AsyncTransmit calls for Sequences transmission. Write or Read accesses are "User Dependant" and could be skipped when Job is just reading or writing re-

Example: Channels ID 0 to 3 belong to Job ID 1 (high priority 2), Channels ID 4 to 10 belong to Job ID 2 (Low priority 1) which has not an end notification function. These

Channels ID 11 to 13 belong to Job ID 0 (higher priority 3) which belongs to Se-

*Sequence Job Channel*

ID1 No ID0 3 ID11…ID13

ID1 2 ID0…ID3 ID2 1 ID4…ID10

Jobs belong to the same Sequence ID 0 which is configured as interruptible.

Description:

Description:

Description:

returns.

transmit.

interruptible.

Description:

Description:

used such as.

Job process is called.

Sequence process is called.

within the same Sequence.

Setup a Channel; initialize buffer pointers and length synchronously. Parameters are saved. In this case, Jobs of those Channels are not

Transmission processing (writing to SPI bus) is done asynchronously according to the job requested and the prioritization mechanism. This case concerns many Sequences of many Jobs so at the end of a Job transmission SPI Handler/Driver schedule the next Job to

Transmission is performing asynchronously. The SPI Handler/Driver records the sequence and

The Job selected has the higher priority and could belong to another Sequence only if the sequence on going is configured as

At the end of all Sequences transmission SPI

Handler/Driver becomes idle.

When a Job transmission ends, if it is configured, the "End Job Notification" of the

When the Sequence transmission ends, if it is configured, the "End Seq Notification" of the

The received data, if there are, will be directly stored in EB Channel receive buffer and can be

Spi

84 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

Seq1.Job0()

Seq0.Job2()

Seq0.Job1 (part2)

Seq0.Job1 (part1)

<Spi\_Seq0EndNotification>()

<Spi\_Seq0EndNotification>()

<Spi\_Job1EndNotification>()

Spi\_AsyncTransmit()

<Spi\_Job1EndNotification>()

<Spi\_Seq1EndNotification>()

<Spi\_Seq1EndNotification>()

Spi\_AsyncTransmit(Std\_ReturnType,

Spi\_AsyncTransmit()

Spi\_SetupEB()

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Spi\_SetupEB()

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

Spi\_SequenceType)

Spi\_AsyncTransmit(Std\_ReturnType,

Spi\_SequenceType)

User1: Spi User User2: Spi User «module»

Spi\_SetupEB()

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

Spi\_SetupEB()

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

loop Channel:=5...10

opt If channel needed

loop Channel:=12...13 opt If channel needed

85 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

All kind of mixed Jobs transmission is possible according to the Channels configura-

The user knows which Channels are in use. Then, according to the types of these

The following sequence diagram shows an example of Spi\_WriteIB / Spi\_SyncTransmit / Spi\_ReadIB calls for a Sequence transmission of linked Jobs. Write or Read steps could be skipped when Jobs are just reading or writing respec-

Example: Channels ID 0 to 3 belong to Job ID 1 (higher priority), Channels ID 4 to 10 belong to Job ID 2 (Lower priority). These Jobs belong to the same Sequence ID 0

*Sequence Job Channel Name Priority* ID0 ID1 High ID0…ID3

ID2 Low ID4…ID10

<span id="page-84-2"></span>**9.6.1 Write/SyncTransmit/Read (IB): Many Channels, many Jobs and one** 

<span id="page-84-0"></span>**9.5 Mixed Jobs Transmission**

**Sequence**

tively.

tion and the priority requirement inside Sequences.

Channels, the appropriate methods shall be called.

<span id="page-84-1"></span>**9.6 LEVEL 0 SyncTransmit diagrams**

Spi

86 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

Spi\_ReadIB()

The following sequence diagram shows an example of Spi\_SetupEB / Spi\_SyncTransmit calls for a Sequence transmission of linked Jobs. Write or Read accesses are "User Dependant" and could be skipped when Job is just read-

Example: Channels ID 0 to 3 belong to Job ID 1 (higher priority), Channels ID 4 to 10 belong to Job ID 2 (Lower priority). These Jobs belong to the same Sequence ID 0

*Sequence Job Channel*

ID0 ID1 ID0…ID3

Spi\_SyncTransmit()

Seq0.Job2()

ID2 ID4…ID10

Seq0.Job1()

User1: Spi User User2: Spi User «module»

Spi\_WriteIB(Std\_ReturnType,

Spi\_WriteIB(Std\_ReturnType,

Spi\_ChannelType, const Spi\_DataBufferType\*)

Spi\_WriteIB()

Spi\_WriteIB()

Spi\_WriteIB()

Spi\_WriteIB()

Spi\_SyncTransmit(Std\_ReturnType,

Spi\_ReadIB(Std\_ReturnType, Spi\_ChannelType, Spi\_DataBufferType\*\*)

<span id="page-85-0"></span>**9.6.2 Setup/SyncTransmit (EB): Many Channels, many Jobs and one** 

Spi\_SequenceType)

Spi\_ChannelType, const Spi\_DataBufferType\*)

Spi\_ChannelType, const Spi\_DataBufferType\*)

Spi\_WriteIB(Std\_ReturnType,

Spi\_WriteIB(Std\_ReturnType,

Spi\_ChannelType, const Spi\_DataBufferType\*)

loop Channel:=5...10

opt If channel needed

loop Channel:=1...3

opt If channel needed

**Sequence**

ing or writing respectively.

AUTOSAR CP R21-11

Write to a Channel is done synchronously. You pass the Channel ID and the buffer. In this case, Channels are not within the same Job.

Transmission is performing synchronously. The SPI Handler/Driver transmits the complete Sequence and it returns. At the end of Sequence transmission, the SPI Handler/Driver becomes idle.

The received data, if there are, will be allocated in the configured receive buffers, and can be read using the read function for IB

Channels.

Spi

87 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

User1: Spi User User2: Spi User «module»

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

Spi\_SetupEB()

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Spi\_SyncTransmit(Std\_ReturnType,

Spi\_SetupEB()

Spi\_SetupEB()

Spi\_SetupEB()

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Spi\_SyncTransmit()

Seq0.Job2()

Seq0.Job1()

Spi\_SequenceType)

loop Channel:=5...10

opt If channel needed

loop Channel:=1...3

opt If channel needed

AUTOSAR CP R21-11

Setup a Channel; initialize buffer pointers and length synchronously. Parameters are saved. In this case, Channels are not within the same Job.

Description:

such as.

The received data, if there are, will be directly stored in EB Channel receive buffer and can be used

Transmission is performing synchronously. The SPI Handler/Driver transmits the complete Sequence and it returns. At the end of Sequence transmission, the SPI Handler/Driver becomes idle.

88 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

<span id="page-87-0"></span>**10 Configuration specification**

<span id="page-87-2"></span>**10.2Containers and configuration parameters**

pings which are not supported by the implementation. ⌋()

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_Spi\_00103 :** 

<span id="page-87-4"></span>**10.2.2 SpiDemEventParameterRefs** *SWS Item* **ECUC\_Spi\_00240 :** 

*Parent Container* Spi

*Configuration Parameters* 

*Description* 

*Container Name* SpiDemEventParameterRefs

implementation specific parameters can be added if necessary.

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings of the parameters are described in Chapter [7](#page-20-0) and Chapter [8.](#page-35-0) Further hardware /

**[SWS\_Spi\_00390]** ⌈The SPI module shall reject configurations with partition map-

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

SpiDriver 1 This container contains the configuration parameters and sub

SpiPublishedInformation 1 Container holding all SPI specific published information pa-

containers of the AUTOSAR Spi module.

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-specific error references.

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-specific error refer-

*Module Description* Configuration of the Spi (Serial Peripheral Interface) module.

ences.

SpiGeneral 1 General configuration settings for SPI-Handler

rameters

<span id="page-87-1"></span>**10.1How to read this chapter**

*SWS\_BSWGeneral.*

<span id="page-87-3"></span>**10.2.1 Spi**

*Included Containers* 

*Module Name Spi*

*Post-Build Variant Support* true

SpiDemEventParameterRefs 0..1

89 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

*SWS Item* **ECUC\_Spi\_00241 :** 

*Multiplicity* 0..1

*plicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Spi\_00225 :** 

*SWS Item* **ECUC\_Spi\_00226 :** 

*Type* EcucBooleanParamDef

*Name* SpiCancelApi *Parent Container* SpiGeneral

*Scope / Dependency* scope: local

*Parent Container* SpiGeneral

*Multiplicity* 1

*Range* 0 .. 2

*SWS Item* **ECUC\_Spi\_00227 :**  *Name* SpiChannelBuffersAllowed

*Type* EcucIntegerParamDef

*Container Name* SpiGeneral

*Post-Build Variant Multi-*

*Multiplicity Configuration* 

*No Included Containers* 

<span id="page-88-0"></span>**10.2.3 SpiGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Parent Container* Spi

*Class* 

*Name* SPI\_E\_HARDWARE\_ERROR *Parent Container* SpiDemEventParameterRefs

*Description* Reference to configured DEM event to report "Hardware failure". If the

*Pre-compile time* X All Variants

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* General configuration settings for SPI-Handler

*Description* Switches the Spi\_Cancel function ON or OFF.

*Value Configuration Class Pre-compile time* X All Variants

delivered.

IB = 0; EB = 1; IB/EB = 2;

*Link time* -- *Post-build time* --

*Description* Selects the SPI Handler/Driver Channel Buffers usage allowed and

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

reference is not configured the error shall not be reported.

90 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

used for SPI\_LEVEL\_DELIVERED configured to 1 or 2.

dependency: This parameter depends on SPI\_LEVEL\_DELIVERED value.

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* SpiGeneral

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* SpiGeneral

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Spi\_00231 :**  *Name* SpiLevelDelivered

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Spi\_00230 :**  *Name* SpiInterruptibleSeqAllowed

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Spi\_00229 :**  *Name* SpiHwStatusApi *Parent Container* SpiGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Spi\_00228 :**  *Name* SpiDevErrorDetect

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

It is only

*Link time* -- *Post-build time* --

*Description* Switches the Spi\_GetHWUnitStatus function ON or OFF.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Switches the Interruptible Sequences handling functionality ON or OFF.

*Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

91 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

*Parent Container* SpiGeneral

*Scope / Dependency* scope: local

*Parent Container* SpiGeneral

*Multiplicity* 0..1

*Post-Build Variant Multi-*

*Multiplicity Configuration* 

*Class* 

*Range* ]0 .. INF[ *Default value* 0.01

*Scope / Dependency* scope: local

*Parent Container* SpiGeneral

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Spi\_00232 :**  *Name* SpiVersionInfoApi *Parent Container* SpiGeneral

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* false

*SWS Item* **ECUC\_Spi\_00237 :** 

*Type* EcucBooleanParamDef

*Name* SpiSupportConcurrentSyncTransmit

*plicity* false *Post-Build Variant Value* false

*SWS Item* **ECUC\_Spi\_00242 :**  *Name* SpiMainFunctionPeriod

*Type* EcucFloatParamDef

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Range* 0 .. 2 *Default value* -- *Post-Build Variant Value* false

*Description* Selects the SPI Handler/Driver level of scalable functionality that is

*Link time* -- *Post-build time* --

driver it self, but it is used by upper layer.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

quences shall be configurable.

*Link time* -- *Post-build time* --

*Description* Switches the Spi\_GetVersionInfo function ON or OFF.

*Description* Specifies whether concurrent Spi\_SyncTransmit() calls for different se-

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

Spi\_MainFunction\_Handling in seconds. The parameter is not used by the

available and delivered.

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter defines the cycle time of the function

92 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* SpiGeneral

*Scope / Dependency* scope: ECU

*Parent Container* SpiGeneral

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*No Included Containers* 

*SWS Item* **ECUC\_Spi\_00245 :**  *Name* SpiKernelEcucPartitionRef

*Type* Reference to [ EcucPartition ]

*Multiplicity* 0..\*

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Class* 

*SWS Item* **ECUC\_Spi\_00244 :**  *Name* SpiEcucPartitionRef

*Type* Reference to [ EcucPartition ]

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Maps the SPI driver to zero or multiple ECUC partitions to make the driver API available in the according partition.

*Pre-compile time* X All Variants

*Description* Maps the SPI kernel to zero or one ECUC partitions to assign the driver

ECUC partitions where the SPI driver is mapped to.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

kernel to a certain core. The ECUC partition referenced is a subset of the

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

93 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

SpiDevErrorDetect: EcucBooleanParamDef defaultValue = false

SpiMainFunctionPeriod: EcucFloatParamDef

SpiEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

SpiKernelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = INF defaultValue = 0.01 lowerMultiplicity = 0 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+reference

+reference

SpiSupportConcurrentSyncTransmit: EcucBooleanParamDef

SpiVersionInfoApi: EcucBooleanParamDef defaultValue = false

SpiInterruptibleSeqAllowed: EcucBooleanParamDef

SpiHwStatusApi: EcucBooleanParamDef

SpiCancelApi: EcucBooleanParamDef

SpiLevelDelivered: EcucIntegerParamDef

SpiChannelBuffersAllowed: EcucIntegerParamDef

min = 0 max = 2

min = 0 max = 2

SpiGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

AUTOSAR CP R21-11

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

94 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

**[SWS\_Spi\_CONSTR\_00001]** ⌈The ECUC partitions referenced by Spi-KernelEcucPartitionRef shall be a subset of the ECUC partitions referenced by

**[SWS\_Spi\_CONSTR\_00003]** ⌈If SpiEcucPartitionRef references one or more ECUC partitions, SpiKernelEcucPartitionRef shall have a multiplicity of one and reference

*Description* This parameter allows or not this Sequence to be suspended by another

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: This SPI\_INTERRUPTIBLE\_SEQ\_ALLOWED parameter as

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

SpiEcucPartitionRef.⌋()

<span id="page-93-0"></span>**10.2.4 SpiSequence**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

one of these ECUC partitions as well.⌋()

*SWS Item* **ECUC\_Spi\_00106 :**  *Container Name* SpiSequence *Parent Container* SpiDriver

*SWS Item* **ECUC\_Spi\_00222 :**  *Name* SpiInterruptibleSequence

*Type* EcucBooleanParamDef

one.

to be

configured as ON.

*Description* This parameter is a reference to a notification function.

*Parent Container* SpiSequence

*Scope / Dependency* scope: local

*Parent Container* SpiSequence

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*SWS Item* **ECUC\_Spi\_00223 :**  *Name* SpiSeqEndNotification

*Type* EcucFunctionNameDef

*Description* All data needed to configure one SPI-sequence

95 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

*SWS Item* **ECUC\_Spi\_00224 :**  *Name* SpiSequenceId *Parent Container* SpiSequence

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Scope / Dependency* scope: local

*Multiplicity* 1..\*

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*No Included Containers* 

*Class* 

*SWS Item* **ECUC\_Spi\_00221 :**  *Name* SpiJobAssignment *Parent Container* SpiSequence

*Type* Reference to [ SpiJob ]

*Description* SPI Sequence ID, used as parameter in SPI API functions.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X All Variants

nication sequence

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* A sequence references several jobs, which are executed during a commu-

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

96 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

IB Internal Buffer

SpiSequence: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

<span id="page-95-0"></span>**10.2.5 SpiChannel**

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Spi\_00201 :**  *Name* SpiChannelType *Parent Container* SpiChannel

*Multiplicity* 1

*Post-Build Variant* true

*Description* Buffer usage with EB/IB channel.

*Type* EcucEnumerationParamDef

*SWS Item* **ECUC\_Spi\_00104 :** 

*SWS Item* **ECUC\_Spi\_00200 :** 

*Container Name* SpiChannel *Parent Container* SpiDriver

*Name* SpiChannelId *Parent Container* SpiChannel

SpiInterruptibleSequence: EcucBooleanParamDef

SpiSeqEndNotification: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

SpiSequenceId: EcucIntegerParamDef symbolicNameValue = true

max = 255

*Description* All data needed to configure one SPI-channel

*Value Configuration Class Pre-compile time* X All Variants

*Range* EB External Buffer

*Description* SPI Channel ID, used as parameter in SPI API functions.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

+parameter

+parameter

+parameter

SpiJobAssignment: EcucReferenceDef upperMultiplicity = \* lowerMultiplicity = 1

+reference +destination

AUTOSAR CP R21-11

SpiJob: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

buffer) the pointer passed to Spi\_WriteIB (for internal buffer) or to

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: SPI\_CHANNEL\_BUFFERS\_ALLOWED

*Description* This parameter is the width of a transmitted data unit.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* The default data to be transmitted when (for internal buffer or external

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

Spi\_SetupEB (for external buffer) is NULL.

97 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This parameter contains the maximum size (number of data elements) of data buffers in case of EB Channels and only.

*Value* 

*ency* 

*Value Configuration Class* 

*Scope / Depend-*

*Multiplicity* 1

*Range* 1 .. 64 *Default value* 32 *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Range* 1 .. 1048576

*Multiplicity* 0..1

*Default value* 1024

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*SWS Item* **ECUC\_Spi\_00204 :**  *Name* SpiEbMaxLength *Parent Container* SpiChannel

*Type* EcucIntegerParamDef

*Class* 

*SWS Item* **ECUC\_Spi\_00203 :**  *Name* SpiDefaultData *Parent Container* SpiChannel

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

scope: local

*SWS Item* **ECUC\_Spi\_00202 :**  *Name* SpiDataWidth *Parent Container* SpiChannel

*Type* EcucIntegerParamDef

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* This parameter contains the maximum number of data buffers in case of IB

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: The SPI\_CHANNEL\_TYPE parameter has to be configured as IB for this Channel. The SPI\_CHANNEL\_BUFFERS\_ALLOWED pa-

Significant Bit first

cant Bit first

MSB Transmission starts with the Most Signifi-

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

as EB for this Channel.

ured as 1 or 2.

Channels and only.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This parameter defines the first starting bit for transmission.

rameter has to be configured as 0 or 2.

*Range* LSB Transmission starts with the Least

dependency: The SPI\_CHANNEL\_TYPE parameter has to be configured

The SPI\_CHANNEL\_BUFFERS\_ALLOWED parameter has to be config-

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* 1 *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Range* 1 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Spi\_00206 :**  *Name* SpiTransferStart *Parent Container* SpiChannel

*Type* EcucEnumerationParamDef

scope: local

*Multiplicity* 1

*Post-Build Variant Value* true

*Value Configuration Class* 

*Scope / Dependen-*

*No Included Containers* 

*cy* 

*SWS Item* **ECUC\_Spi\_00205 :**  *Name* SpiIbNBuffers *Parent Container* SpiChannel

*Type* EcucIntegerParamDef

98 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

99 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

SpiEbMaxLength: EcucIntegerParamDef

SpiChannelId: EcucIntegerParamDef symbolicNameValue = true

SpiTransferStart: EcucEnumerationParamDef

+literal +parameter

SpiDataWidth: EcucIntegerParamDef

SpiChannelType: EcucEnumerationParamDef

SpiDefaultData: EcucIntegerParamDef max = 4294967295 lowerMultiplicity = 0 upperMultiplicity = 1

SpiIbNBuffers: EcucIntegerParamDef

min = 1 max = 65535 defaultValue = 1 lowerMultiplicity = 0 upperMultiplicity = 1

min = 1 max = 1048576 defaultValue = 1024 lowerMultiplicity = 0 upperMultiplicity = 1

max = 255

*Description* References to SPI channels and their order within the Job.

min = 1 max = 64 defaultValue = 32

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

SpiChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

<span id="page-98-0"></span>**10.2.6 SpiChannelList**

*Parent Container* SpiJob

*Configuration Parameters* 

*SWS Item* **ECUC\_Spi\_00233 :**  *Container Name* SpiChannelList

*SWS Item* **ECUC\_Spi\_00234 :** 

+subContainer

lowerMultiplicity = 1 upperMultiplicity = 1

SpiDriver: EcucParamConfContainerDef

AUTOSAR CP R21-11

MSB: EcucEnumerationLiteralDef

LSB: EcucEnumerationLiteralDef

EB: EcucEnumerationLiteralDef

IB: EcucEnumerationLiteralDef

+literal

+literal

+literal

100 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

SpiChannelAssignment: EcucReferenceDef

+reference +destination

SpiChannelIndex: EcucIntegerParamDef min = 0 max = 65535 defaultValue = 0

+parameter

*Name* SpiChannelIndex *Parent Container* SpiChannelList

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Default value* 0 *Post-Build Variant Value* true

*Multiplicity* 1

*No Included Containers* 

SpiJob: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

SpiChannelList: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-99-0"></span>**10.2.7 SpiJob**

*SWS Item* **ECUC\_Spi\_00105 :** 

*Container Name* SpiJob

+subContainer

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Spi\_00215 :**  *Name* SpiChannelAssignment

*Description* A job reference to a SPI channel.

*Type* Reference to [ SpiChannel ]

*Parent Container* SpiChannelList

*Description* This parameter specifies the order of Channels within the Job.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

AUTOSAR CP R21-11

SpiChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

All data needed to configure one SPI-Job, amongst others the connection between the internal SPI unit and the special settings for an external de-

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

101 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Parent Container* SpiDriver

*Parent Container* SpiJob

*Scope / Dependency* scope: local

*Name* SpiJobId *Parent Container* SpiJob

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Spi\_00220 :**  *Name* SpiJobPriority *Parent Container* SpiJob

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 .. 3 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Spi\_00219 :** 

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*SWS Item* **ECUC\_Spi\_00218 :**  *Name* SpiJobEndNotification

*Type* EcucFunctionNameDef

*Configuration Parameters* 

vice is done.

*Description* This parameter is a reference to a notification function.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Description* Priority set accordingly to SPI093: 0, lowest, 3, highest priority

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* SPI Job ID, used as parameter in SPI API functions.

*Value Configuration Class Pre-compile time* X All Variants

*Description* 

*Class* 

102 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

*Description* The communication settings of an external device. Closely linked to Spi-

*SWS Item* **ECUC\_Spi\_00216 :**  *Name* SpiDeviceAssignment

*Description* Reference to the external device used by this job

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

> SpiJobPriority: EcucIntegerParamDef

SpiJobEndNotification: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = 1

SpiJobId: EcucIntegerParamDef symbolicNameValue = true

> SpiDeviceAssignment: EcucReferenceDef

+reference +destination

SpiChannelList: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

max = 65535

max = 3 min = 0

SpiChannelList 1..\* References to SPI channels and their order within the Job.

*Type* Reference to [ SpiExternalDevice ]

*Container Name Multiplicity Scope / Dependency* 

+parameter

+parameter

+subContainer

Job.

<span id="page-101-0"></span>**10.2.8 SpiExternalDevice**

*Parent Container* SpiDriver

*Configuration Parameters* 

*SWS Item* **ECUC\_Spi\_00207 :**  *Container Name* SpiExternalDevice

*SWS Item* **ECUC\_Spi\_00208 :** 

*Name* SpiBaudrate

+parameter

*Parent Container* SpiJob

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Multiplicity* 1

*Included Containers* 

SpiJob: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

AUTOSAR CP R21-11

SpiExternalDevice: EcucParamConfContainerDef

upperMultiplicity = \* lowerMultiplicity = 1

103 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

*Parent Container* SpiExternalDevice

*Type* EcucFloatParamDef

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* true

*Value Configuration Class* 

*Scope / Dependen-*

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Spi\_00210 :** 

*Name* SpiCsPolarity *Parent Container* SpiExternalDevice

*cy* 

*Range* ]0 .. INF[ *Default value* 1000000 *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Spi\_00249 :**  *Name* SpiCsBehavior *Parent Container* SpiExternalDevice

*Type* EcucEnumerationParamDef

*Default value* CS\_KEEP\_ASSERTED

scope: local

*SWS Item* **ECUC\_Spi\_00209 :**  *Name* SpiCsIdentifier *Parent Container* SpiExternalDevice

*Description* This parameter is the communication baudrate - This parameter allows

*Range* CS\_KEEP\_ASSERTED The chip select is kept asserted for the

*Description* This parameter is the symbolic name to identify the Chip Select (CS) allo-

*Type* EcucStringParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

cated to this Job.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

from Hz up to MHz.

*Description* This parameter is used to define the chip select behavior.

serted for the whole job.

using a range of values, from the point of view of configuration tools,

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Either the CS is toggled for each data frame (bit frame on the SPI bus in relation with SpiDataWidth) inside the channel(s) composing the job or the CS is kept as-

CS\_TOGGLE The chip select is released after each

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

whole job

data frame completion

104 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

*Description* This parameter defines the active polarity of Chip Select.

general purpose IO by Spi driver.

LOW --

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

specifies if the chip select is handled automatically by Peripheral HW engine or via

er. CS\_VIA\_PERIPHERAL\_ENGINE chip select is handled automatically by

Peripheral HW engine.

*Description* When the Chip select handling is enabled (see SpiEnableCs), then this parameter

*Range* CS\_VIA\_GPIO chip select handled via gpio by Spi driv-

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Multiplicity* 1

*Post-Build Variant Value* true

*Value Configuration Class* 

*Scope / Dependen-*

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration Class* 

*Value Configuration Class* 

*Scope / Dependen-*

*Multiplicity* 1

*Post-Build Variant Value* true

*Value Configuration Class* 

*Scope / Dependen-*

*cy* 

*cy* 

*cy* 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Spi\_00239 :**  *Name* SpiCsSelection *Parent Container* SpiExternalDevice

*Type* EcucEnumerationParamDef

*Default value* CS\_VIA\_PERIPHERAL\_ENGINE

scope: local

*SWS Item* **ECUC\_Spi\_00211 :**  *Name* SpiDataShiftEdge *Parent Container* SpiExternalDevice

*Type* EcucEnumerationParamDef

<span id="page-103-0"></span>scope: local

*SWS Item* **ECUC\_Spi\_00212 :** 

dependency: SpiEnableCs

*Description* This parameter defines the SPI data shift edge.

TRAILING --

*Range* LEADING --

*Range* HIGH --

105 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

*Description* Timing between clock and chip select (in seconds) - This parameter allows

to use a range of values from 0 up to 0.0001 seconds.

The real configuration-value used in software BSW-SPI is calculated out of

*Description* This parameter enables or not the Chip Select handling functions. If this

type of chip selection.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This parameter is the symbolic name to identify the HW SPI Hardware microcontroller peripheral allocated to this Job.

> CSIB1 -- CSIB2 -- CSIB3 --

parameter is enabled then parameter SpiCsSelection further details the

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Name* SpiEnableCs *Parent Container* SpiExternalDevice

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Spi\_00217 :** 

*Parent Container* SpiExternalDevice

*Type* EcucEnumerationParamDef

scope: local

*Description* This parameter defines the SPI shift clock idle level.

LOW --

this by the generator-tools

*Range* HIGH --

*SWS Item* **ECUC\_Spi\_00213 :**  *Name* SpiShiftClockIdleLevel *Parent Container* SpiExternalDevice

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Spi\_00214 :**  *Name* SpiTimeClk2Cs *Parent Container* SpiExternalDevice

*Range* CSIB0 --

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Name* SpiHwUnit

*Multiplicity* 1

*Post-Build Variant Value* true

*Value Configuration Class* 

*Scope / Dependen-*

*Multiplicity* 1

*Post-Build Variant Value* true

*Value Configuration Class* 

*Scope / Dependen-*

*cy* 

*cy* 

106 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

*Description* Maps an SPI external device to zero or multiple ECUC partitions to limit

*Multiplicity* 1

*Multiplicity* 1

*Multiplicity* 1

*Default value* 1E-6 *Post-Build Variant Value* true

*Multiplicity* 0..\*

*Post-Build Variant Multi-* true

*Default value* 1E-6 *Post-Build Variant Value* true

*Default value* 1E-6 *Post-Build Variant Value* true

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Spi\_00247 :**  *Name* SpiTimeCs2Clk *Parent Container* SpiExternalDevice

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Spi\_00248 :**  *Name* SpiTimeCs2Cs *Parent Container* SpiExternalDevice

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Spi\_00246 :**  *Name* SpiDeviceEcucPartitionRef

*Parent Container* SpiExternalDevice

*Type* Reference to [ EcucPartition ]

*Range* [1E-8 .. 0.01]

*Scope / Dependency* scope: local

onds.

*Range* [1E-8 .. 0.01]

*Scope / Dependency* scope: local

eter allows

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

this by the generator-tools.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

this by the generator-tools.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

to use a range of values from 10ns up to 0.01 seconds.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Timing between the negation of the chip select at the end of frame and the

The real configuration-value used in software BSW-SPI is calculated out of

assertion of the chip select at the beginning of the next frame (in seconds) - This parameter allows to use a range of values from 10ns up to 0.01 sec-

The real configuration-value used in software BSW-SPI is calculated out of

the access to this external device. The ECUC partitions referenced are a

subset of the ECUC partitions where the SPI driver is mapped to.

*Description* Timing between chip select assertion and clock (in seconds) - This param-

*Range* [1E-8 .. 0.01]

*Scope / Dependency* scope: local

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

107 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

*plicity* 

*Class* 

*Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*No Included Containers* 

CS\_VIA\_PERIPHERAL\_ENGINE: EcucEnumerationLiteralDef

CS\_VIA\_GPIO: EcucEnumerationLiteralDef

108 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

SpiCsPolarity: EcucEnumerationParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

SpiCsIdentifier: EcucStringParamDef symbolicNameValue = true

+parameter

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

SpiHwUnit: EcucEnumerationParamDef

SpiDeviceEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \* SpiTimeCs2Clk: EcucFloatParamDef min = 0.00000001 max = 0.01 defaultValue = 0.000001

> SpiTimeCs2Cs: EcucFloatParamDef min = 0.00000001 max = 0.01 defaultValue = 0.000001

+parameter

SpiEnableCs: EcucBooleanParamDef

> SpiCsSelection: EcucEnumerationParamDef defaultValue = CS\_VIA\_PERIPHERAL\_ENGINE

SpiShiftClockIdleLevel: EcucEnumerationParamDef

SpiBaudrate: EcucFloatParamDef

defaultValue = 1000000

SpiDataShiftEdge: EcucEnumerationParamDef

> SpiTimeClk2Cs: EcucFloatParamDef min = 0.00000001 max = 0.01 defaultValue = 0.000001

min = 0 max = INF

> LOW: EcucEnumerationLiteralDef

+literal

+literal

HIGH: EcucEnumerationLiteralDef

LEADING: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

TRAILING: EcucEnumerationLiteralDef

LOW: EcucEnumerationLiteralDef

HIGH: EcucEnumerationLiteralDef

CSIB0: EcucEnumerationLiteralDef CSIB1: EcucEnumerationLiteralDef CSIB2: EcucEnumerationLiteralDef CSIB3: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+literal

+literal

+destination

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

> CS\_TOGGLE: EcucEnumerationLiteralDef

> CS\_KEEP\_ASSERTED: EcucEnumerationLiteralDef

+literal

+literal

SpiCsBehavior: EcucEnumerationParamDef defaultValue = CS\_KEEP\_ASSERTED

SpiExternalDevice: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

109 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

**[SWS\_Spi\_CONSTR\_00002]** ⌈ The ECUC partitions referenced by Spi-DeviceEcucPartitionRef shall be a subset of the ECUC partitions referenced by

**[SWS\_Spi\_CONSTR\_00004]** ⌈ If SpiEcucPartitionRef references one or more ECUC partitions, SpiDeviceEcucPartitionRef shall have a multiplicity of greater than zero

*Description* This container contains the configuration parameters and sub containers of

*Description* This parameter contains the number of Channels configured. It will be

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

gathered by tools during the configuration stage.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME

and reference one or several of these ECUC partitions as well. ⌋()

the AUTOSAR Spi module.

SpiEcucPartitionRef.⌋()

<span id="page-108-0"></span>**10.2.9 SpiDriver**

*Configuration Parameters* 

*Multiplicity* 0..1

*Default value* 0 *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Class* 

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Name* SpiMaxJob *Parent Container* SpiDriver

*Range* 0 .. 65535

*Multiplicity* 0..1

*Default value* 0 *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*SWS Item* **ECUC\_Spi\_00198 :** 

*Type* EcucIntegerParamDef

*Description* Total number of Jobs configured.

*SWS Item* **ECUC\_Spi\_00091 :** 

*SWS Item* **ECUC\_Spi\_00197 :**  *Name* SpiMaxChannel *Parent Container* SpiDriver

*Type* EcucIntegerParamDef

*Container Name* SpiDriver *Parent Container* Spi

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

tings for an external device is done.

All data needed to configure one SPI-Job, amongst others the connection between the internal SPI unit and the special set-

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

SpiChannel 1..\* All data needed to configure one SPI-channel

SpiSequence 1..\* All data needed to configure one SPI-sequence

SpiExternalDevice 1..\* The communication settings of an external device. Closely linked to SpiJob.

*Scope / Dependency* scope: local

*Parent Container* SpiDriver

*Range* 0 .. 65535

*Scope / Dependency* scope: local

SpiJob 1..\*

*Included Containers* 

*Multiplicity* 0..1

*Default value* 0 *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*SWS Item* **ECUC\_Spi\_00199 :**  *Name* SpiMaxSequence

*Type* EcucIntegerParamDef

*Description* Total number of Sequences configured.

*Container Name Multiplicity Scope / Dependency* 

110 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

+subContainer

111 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

SpiDriver: EcucParamConfContainerDef

SpiExternalDevice: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

SpiChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer +subContainer +subContainer

SpiMaxJob: EcucIntegerParamDef

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

*Description* Container holding all SPI specific published information parameters

*Description* Number of different SPI hardware microcontroller peripherals

*Value Configuration Class Published Information* X All Variants

(units/busses) available and handled by this SPI Handler/Driver module.

+parameter +parameter +parameter

lowerMultiplicity = 1 upperMultiplicity = 1

SpiSequence: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

SpiMaxChannel: EcucIntegerParamDef

*Parent Container* Spi

*Configuration Parameters* 

*Multiplicity* 1

*Default value* 0 *Post-Build Variant Value* false

*No Included Containers* 

*Range* 0 .. 65535

*Scope / Dependency* scope: local

<span id="page-110-0"></span>**10.2.10 SpiPublishedInformation** *SWS Item* **ECUC\_Spi\_00235 :**  *Container Name* SpiPublishedInformation

*SWS Item* **ECUC\_Spi\_00236 :**  *Name* SpiMaxHwUnit

*Parent Container* SpiPublishedInformation

*Type* EcucIntegerParamDef

AUTOSAR CP R21-11

SpiJob: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

SpiMaxSequence: EcucIntegerParamDef

min = 0 max = 65535 defaultValue = 0 lowerMultiplicity = 0 upperMultiplicity = 1

112 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

<span id="page-111-0"></span>**10.3Published information**

<span id="page-111-1"></span>**10.4Configuration concept**

the needed tools to the user.

drawn.

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral*

There is a relationship between the SPI Handler/Driver module and the modules that use it. This relationship is resolved during the configuration stage and the result of it

The user needs to provide to the SPI Handler/Driver part of the configuration to adapt it to its necessities. The SPI Handler/Driver shall take this configuration and provide

The picture shows the information flow during the configuration of the SPI Handler/Driver. It is shown only for one user, using an External EEPROM Driver as example, but this situation is common to all users of the SPI Handler/Driver. To highlight the situation where more users are affected, several overlapping documents are

influences the proper API and behaviour between those modules.

113 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

1. The user (External EEPROM Driver) of SPI Handler/Driver edits a XML configuration file. This XML configuration file is the same used by the user to gen-

2. For each ECU, a XML HW configuration document contains information which

3. The "SPI generation tool". The Generation tool (here is reflected only the part that generates code to SPI usage) shall generate the handles to export and the instance of the configuration sets. In this step the software integrator will

4. SPI instance configuration file. As a result of the generation all the symbolic handlers needed by the user are included in the configuration header file of

should be used in order to configure some parameters.

The steps on the diagrams are:

erate its own configuration.

provide missing information.

the SPI Handler/Driver.

5. User gets the symbolic name of handlers. User imports the handle generated

to make use of them as requested by its XML configuration file.

114 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

115 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

<span id="page-114-0"></span>**11 Not applicable requirements**

SRS\_SPAL\_12078, SRS\_SPAL\_12092, SRS\_SPAL\_12265)

**[SWS\_Spi\_00999]** ⌈ These requirements are not applicable to this specification. ⌋ (SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00312, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00334, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00347, SRS\_BSW\_00375, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00401, SRS\_BSW\_00413, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00161, SRS\_BSW\_00164, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00172, SRS\_SPAL\_12267, SRS\_SPAL\_12068, SRS\_SPAL\_12069, SRS\_SPAL\_12063, SRS\_SPAL\_12129, SRS\_SPAL\_12067, SRS\_SPAL\_12077,

116 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

The table shown on the next page is just an example to help future users (and/or developers) that have to configure software modules to use the SPI Handler/Driver. This table is independent of the Spi\_ConfigType structure but contains all ele-

**EEP\_WRITE\_SEQ EEP\_READ\_SEQ**

**EEP\_CMD\_CH EEP\_ADR\_CH EEP\_DATA\_CH**

ments and aggregations like Channels, Jobs and Sequences.

**EEP\_CMD\_JOB EEP\_DATA\_JOB**

<span id="page-115-0"></span>**12 Appendix** 

EEP\_CMD \_CH <sup>0</sup>

EEP\_ADR\_ CH <sup>1</sup>

EEP\_DATA \_CH <sup>2</sup>

117 of 117 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver

**External EEPROM Write/Read Configuration for SPI Handler/Driver Sequences Jobs Channels**

3,

2, NULL,

Channels)

Channels)

SPI\_BUS\_0, CS\_EEPROM, CS\_ON, CS\_LOW, CLK\_2MHz, 1 (time in µs), Polarity 180, Falling Edge,

EEP\_CMD\_J OB <sup>0</sup>

EEP\_DATA\_ JOB <sup>1</sup>

**Name ID Attributes Symbolic** 

EEP\_vidEndOfStartWrJob, 1 (Number of Channels) {EEP\_CMD\_CH} (List of

3 (Number of Channels) {EEP\_CMD\_CH, EEP\_ADR\_CH, EEP\_DATA\_CH} (List of

SPI\_BUS\_0, CS\_EEPROM, CS\_ON, CS\_LOW, CLK\_2MHz, 1 (time in µs), Polarity 180, Falling Edge,

**Symbolic** 

EEP\_WRITE\_ SEQ <sup>0</sup>

EEP\_READ\_ SEQ <sup>1</sup>

**Name ID Attributes Symbolic** 

2 (Number of Jobs), {EEP\_CMD\_JOB, EEP\_DATA\_JOB} (List of Jobs), Not Interruptible, EEP\_vidEndOfWrit

1 (Number of Jobs), {EEP\_DATA\_JOB} (List of Jobs), Not Interruptible, EEP\_vidEndOfRea

eSeq

dSeq

AUTOSAR CP R21-11

**Name ID Attributes**

EB, 8 bits, 1 data to TxD, MSB First, Default value is 0x00

EB, 16 bits, 1 data to TxD, MSB First, Default value is 0x0000

EB, 8 bits, 32 data to TxD, MSB First, Default value is 0x00