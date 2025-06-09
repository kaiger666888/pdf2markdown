1 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

**Document Title** Specification of SPI Handler /

**Document Change History**

SWS\_Spi\_00082 removed

published

Editorial changes

runtime errors

SWS\_Spi\_00039

SWS\_Spi\_00148 Requirements updated:

Editorial changes

Editorial changes

Requirements removed:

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

Driver

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release

Release

Release

Release

Management

Management

Management

Management

**Document Identification No** 38

SWS\_Spi\_00384, SWS\_Spi\_00385,

New configuration parameter SpiUser-

SPI hardware error is applicable for

 Description for Spi\_AsyncTransmit and Spi\_SyncTransmit development errors

for already ongoing transmission Clarification of Spi Channel width and

Removed chapter(s) on change docu-

 Added chapter 7.6 and 7.7, table from chapter 7.4 moved to chapter 7.7

 ECUC\_Spi\_00180, ECUC\_Spi\_00204 Lengh is in data elements instead of

Added SWS\_Spi\_00383,

SWS\_Spi\_00386 and ECUC\_Spi\_00243

CallbackHeaderFile

Editorial changes

Editorial changes

mentation

bytes

General Rollout

sync and async transmits

data access type relation

 ECUC\_Spi\_00242 (added) ECUC\_Spi\_00240 (added) SWS\_Spi\_00189 (modified)

SWS\_Spi\_00129 removed,

SWS\_Spi\_00128 reformulated

MemMap header file remname

Added Subchapter 3.x due to SWS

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

2 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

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

3 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

Splitting and refinement of several re-

 Removal of redundant requirements Introduction of new IDs to allow implementation of debugging concept Inserted UML diagram in chapter 9 Updating of Chapter 10 with the inclusion of 2 new container and the definition of the Chip Select configuration

Updated Chapter 10 with the inclusion

Document meta information extended

 Configuration Specification updating General rephrasing for clarification

Document structure adapted to common

Structure of document changed partly

Release 2.0 SWS Template. Major changes in chapter [10](#page-82-0)

Other changes see chapter 13

Small layout adaptations made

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

4 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

5 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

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

9 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

<span id="page-8-0"></span>**1 Introduction and functional overview**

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

The general behaviour of the SPI Handler/Driver can be asynchronous or synchro-

The specification covers the Handler/Driver functionality combined in one single module. One is the SPI handling part that handles multiple access to busses that could be located in the ECU Abstraction layer. The other part is the SPI driver that accesses the microcontroller hardware directly that could be located in the Microcon-

To configure the SPI Handler/Driver these steps shall be followed:

tain a list of channels using those properties.

in a sorted way (priority sorted).

nous according to the Level of Functionality selected.

10 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

<span id="page-9-0"></span>**2 Acronyms and abbreviations**

*Acronym: Description:*

CS Chip Select

*Abbreviation: Description:*

*Definition: Description:*

ed.

MISO Master Input Slave Output MOSI Master Output Slave Input

Handler/Driver.

Handler/Driver.

Acronyms and abbreviations which have a local scope and therefore are not con-

DEM Diagnostic Event Manager – module to which production relevant errors are report-

EB Externally buffered channels. Buffers containing data to transfer are outside the SPI

IB Internally buffered channels. Buffers containing data to transfer are inside the SPI

Channel A Channel is a software exchange medium for data that are defined with the same

Job A Job is composed of one or several Channels with the same Chip Select (is not

cannot be interrupted by another Job. A Job has an assigned priority. Sequence A Sequence is a number of consecutive Jobs to transmit but it can be rescheduled

criteria: Config. Parameters, Number of Data elements with same size and data

released during the processing of Job). A Job is considered atomic and therefore

between Jobs using a priority mechanism. A Sequence transmission is interruptible (by another Sequence transmission) or not depending on a static configuration.

SPI Serial Peripheral Interface. It is exactly defined hereafter in this document.

tained in the AUTOSAR glossary must appear in a local glossary.

DET Default Error Tracer – module to which errors are reported.

ID Identification Number of an element (Channel, Job, Sequence).

pointers (Source & Destination) or location.

11 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

<span id="page-10-0"></span>**3 Related documentation**

**[1]** Layered Software Architecture

**[2]** General Requirements on SPAL

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

**[4]** Specification of Default Error Tracer

**[5]** Specification of ECU Configuration

**[6]** Requirements on SPI Handler/Driver

AUTOSAR\_TR\_Glossary.pdf

<span id="page-10-4"></span>AUTOSAR\_SWS\_MCUDriver .pdf

AUTOSAR\_SWS\_PORTDriver

AUTOSAR\_TR\_BSWModuleList

AUTOSAR\_SWS\_StandardTypes.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-10-2"></span>**3.2 Related standards and norms**

<span id="page-10-3"></span>**[14]** General Specification of Basic Software Modules

**[11]** Basic Software Module Description Template,

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

**[9]** Specification of MCU Driver

<span id="page-10-5"></span>**[10]** Specification of PORT Driver

**[12]** List of Basic Software Modules

**[13]** Specification of Standard Types,

**[8]** Glossary

Not related.

**[3]** General Requirements on Basic Software Modules

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_SRS\_SPIHandlerDriver.pdf

AUTOSAR\_SWS\_DiagnosticEventManager.pdf

**[7]** Specification of Diagnostic Event Manager

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-10-1"></span>**3.1 Input documents** 

12 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[14\]](#page-10-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and re-

**[SWS\_Spi\_00040]** ⌈ The SPI Handler/Driver handles only the Master mode.⌋ ()

**[SWS\_Spi\_00050]** ⌈ The SPI Handler/Driver only supports full-duplex mode.⌋ ()

Otherwise, using this level of functionality does not make sense.⌋ ()

<span id="page-11-4"></span>**[SWS\_Spi\_00108]** ⌈ The LEVEL 2 SPI Handler/Driver is specified for microcontrollers that have to provide, at least, two SPI busses using separated hardware units.

BSW General), which is also valid for SPI Handler Driver.

<span id="page-11-0"></span>**3.3 Related specification**

<span id="page-11-2"></span>**4.1 Limitations**

No restrictions.

quired specification for SPI Handler Driver.

<span id="page-11-3"></span>**4.2 Applicability to car domains**

<span id="page-11-1"></span>**4 Constraints and assumptions**

13 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

<span id="page-12-0"></span>**5 Dependencies to other modules**

has to be done by the MCU module [\[9\].](#page-10-4)⌋ ()

fect the clock settings of the SPI hardware.

pend on other modules.⌋ ()

dler/Driver module without using APIs of DIO module.

**[SWS\_Spi\_00244]** ⌈ The SPI Handler/Driver module does not take care of setting the registers which configure the clock, prescaler(s) and PLL in its init function. This

Note: SPI peripherals may depend on the system clock, prescaler(s) and PLL. Thus, any change of the system clock (e.g. PLL on / PLL off / clock dividers) may also af-

**[SWS\_Spi\_00342]** ⌈ Depending on microcontrollers, the SPI peripheral could share registers with other peripherals. In this typical case, the SPI Handler/Driver has a relationship with MCU module [\[9\]](#page-10-4) for initialising and de-initialising those registers.⌋ ()

**[SWS\_Spi\_00343]** ⌈ If Chip Selects are done using microcontroller pins the SPI Handler/Driver has a relationship with PORT module [\[10\].](#page-10-5) In this case, this specification assumes that these microcontroller pins are directly accessed by the SPI Han-

Anyhow, the SPI depends on ECU hardware design and for that reason it may de-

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

14 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

<span id="page-13-0"></span>**6 Requirements traceability**

SRS\_BSW\_00005 Modules of the µC Abstraction Layer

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

SRS\_BSW\_00006 The source code of software modules

**Requirement Description Satisfied by**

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

SWS\_Spi\_00009

SWS\_Spi\_00999

SWS\_Spi\_00048

SWS\_Spi\_00048

SWS\_Spi\_00062, SWS\_Spi\_00373

SWS\_Spi\_00021, SWS\_Spi\_00022

15 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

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

SRS\_BSW\_00344 BSW Modules shall support link-time configuration

SRS\_BSW\_00347 A Naming seperation of different in-

SRS\_BSW\_00359 All AUTOSAR Basic Software Modules

SRS\_BSW\_00360 AUTOSAR Basic Software Modules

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

SWS\_Spi\_00008, SWS\_Spi\_00013

SWS\_Spi\_00015, SWS\_Spi\_00046,

16 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

parameters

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

SWS\_Spi\_00009, SWS\_Spi\_00044, SWS\_Spi\_00054, SWS\_Spi\_00064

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

SWS\_Spi\_00008, SWS\_Spi\_00009,

SWS\_Spi\_00021, SWS\_Spi\_00022

SWS\_Spi\_00008, SWS\_Spi\_00063

17 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

and write/transmit data path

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

static configuration of the following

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

SRS\_Spi\_12024 The SPI Handler/Driver shall allow the

stant

options

the configured resources

interface for de-initialization

the wake-up reason

lected operation mode

SWS\_Spi\_00008, SWS\_Spi\_00009, SWS\_Spi\_00052, SWS\_Spi\_00053,

SWS\_Spi\_00009, SWS\_Spi\_00066

SWS\_Spi\_00009, SWS\_Spi\_00066

SWS\_Spi\_00014, SWS\_Spi\_00059, SWS\_Spi\_00124, SWS\_Spi\_00127

SWS\_Spi\_00009, SWS\_Spi\_00010, SWS\_Spi\_00034, SWS\_Spi\_00041,

SWS\_Spi\_00009, SWS\_Spi\_00066

SWS\_Spi\_00016, SWS\_Spi\_00020, SWS\_Spi\_00162, SWS\_Spi\_00163

SWS\_Spi\_00018, SWS\_Spi\_00020, SWS\_Spi\_00162, SWS\_Spi\_00163

SWS\_Spi\_00020, SWS\_Spi\_00053, SWS\_Spi\_00058, SWS\_Spi\_00067, SWS\_Spi\_00162, SWS\_Spi\_00163

SWS\_Spi\_00025, SWS\_Spi\_00026,

SWS\_Spi\_00057, SWS\_Spi\_00118, SWS\_Spi\_00119, SWS\_Spi\_00120

SWS\_Spi\_00009, SWS\_Spi\_00064,

SWS\_Spi\_00016, SWS\_Spi\_00134

SWS\_Spi\_00018, SWS\_Spi\_00134

SWS\_Spi\_00042, SWS\_Spi\_00084

SWS\_Spi\_00003, SWS\_Spi\_00009, SWS\_Spi\_00064, SWS\_Spi\_00065

SWS\_Spi\_00063

SWS\_Spi\_00009

SWS\_Spi\_00135

SWS\_Spi\_00324

SWS\_Spi\_00093

SWS\_Spi\_00134

18 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

SRS\_Spi\_12180 The SPI Driver shall access the SPI SWS\_Spi\_00003, SWS\_Spi\_00065

SRS\_Spi\_12025 The SPI Handler/Driver shall allow the

SRS\_Spi\_12026 The SPI Handler/Driver shall allow the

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

SRS\_Spi\_12152 The SPI Handler/Driver shall provide a

SRS\_Spi\_12153 The SPI Handler/Driver shall provide a

SRS\_Spi\_12154 The SPI Handler/Driver shall provide a

SRS\_Spi\_12170 The SPI Handler/Driver shall not pro-

data overwrite

SRS\_Spi\_12179 The SPI Handler/Driver shall allow

static configuration

turns any transfer status

SPI unit

cation

ity

tion

SRS\_Spi\_12033 For an SPI channel assigned to an SPI

number of SPI channels

static configuration of all software and hardware properties related to SPI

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

static configuration of the desired

SWS\_Spi\_00055, SWS\_Spi\_00065

SWS\_Spi\_00053, SWS\_Spi\_00077

SWS\_Spi\_00003, SWS\_Spi\_00064,

SWS\_Spi\_00003, SWS\_Spi\_00035, SWS\_Spi\_00053, SWS\_Spi\_00065,

SWS\_Spi\_00003, SWS\_Spi\_00035, SWS\_Spi\_00065, SWS\_Spi\_00077

SWS\_Spi\_00053, SWS\_Spi\_00078

SWS\_Spi\_00052, SWS\_Spi\_00078

SWS\_Spi\_00008, SWS\_Spi\_00009,

SWS\_Spi\_00008, SWS\_Spi\_00009, SWS\_Spi\_00010, SWS\_Spi\_00034, SWS\_Spi\_00063, SWS\_Spi\_00065,

SWS\_Spi\_00003, SWS\_Spi\_00009,

SWS\_Spi\_00002, SWS\_Spi\_00009, SWS\_Spi\_00014, SWS\_Spi\_00059, SWS\_Spi\_00064, SWS\_Spi\_00093

SWS\_Spi\_00003, SWS\_Spi\_00053,

SWS\_Spi\_00003, SWS\_Spi\_00053, SWS\_Spi\_00065, SWS\_Spi\_00078

SWS\_Spi\_00063

SWS\_Spi\_00065

SWS\_Spi\_00077

SWS\_Spi\_00034

SWS\_Spi\_00066

SWS\_Spi\_00065

SWS\_Spi\_00009

SWS\_Spi\_00065

SWS\_Spi\_00110

19 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

SRS\_Spi\_13401 The SPI Handler/Driver functionalities SWS\_Spi\_00109, SWS\_Spi\_00111,

bus only for the channel

and all the linked channels

channel is performed, the SPI Handler/Driver shall use this SPI channel

SPI channel shall be configurable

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

SRS\_Spi\_12181 If an SPI access request for a linked

SRS\_Spi\_12197 The transmission data width of each

SRS\_Spi\_12198 The SPI Handler/Driver shall provide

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

SRS\_Spi\_12259 Different timing and HW parameters shall be supported

SRS\_Spi\_12260 Different priorities of sequences shall be supported

SRS\_Spi\_12261 Reading large data sequences from

SRS\_Spi\_12262 Reading large data sequences from

SRS\_Spi\_13400 The SPI Handler/Driver shall have a

the ECU

data shall be possible

send data shall be possible

data shall be possible

send data shall be possible

variable number of data

content

sequence

shall be statically configurable SWS\_Spi\_00121, SWS\_Spi\_00122,

SWS\_Spi\_00125

20 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

21 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

This document specifies the following 3 Levels of Scalable Functionality for the SPI

**µC** Simple SPI

**SPI Handler/Driver**

Feature #1

SPI API standardized

… Feature #m

 LEVEL 0, *Simple Synchronous SPI Handler/Driver:* the communication is based on synchronous handling with a FIFO policy to handle multiple accesses. Buffer usage is configurable to optimize and/or to take advantage of HW

Queued SPI

Feature #1

… Feature #n

DMA SPI

<span id="page-20-0"></span>**7 Functional specification**

<span id="page-20-1"></span>**7.1 Overall view of functionalities and features**

Feature

… Feature #k

#1

SO) and serial clock (CLOCK).

needs.

Handler/Driver:

capabilities.

**MCAL**

**HAL**

The SPI (Serial Peripheral Interface) has a 4-wire synchronous serial interface. Data communication is enabled with a Chip select wire (CS). Data is transmitted with a 3 wire interface consisting of wires for serial data output (MOSI), serial data input (MI-

This specification is based on previous specification experiences and also based on predominant identified use cases. The intention of this section is to summarize how the scalability of this monolithic SPI Handler/Driver allows getting a simple software module that fits simple needs up to a smart software module that fits enhanced

Scalability of functionalities

 LEVEL 1, *Basic Asynchronous SPI Handler/Driver:* the communication is based on asynchronous behavior and with a Priority policy to handle multiple

accesses. Buffer usage is configurable as for "Simple Synchronous" level. LEVEL 2, *Enhanced (Synchronous/Asynchronous) SPI Handler/Driver:* the communication is based on asynchronous behavior or synchronous handling, using either interrupts or polling mechanism selectable during execution time and with a Priority policy to handle multiple accesses. Buffer usage is

**[SWS\_Spi\_00109]** ⌈ The SPI Handler/Driver's level of scalable functionality shall always be statically configurable, i.e. configured at pre-compile time to allow the best

**[SWS\_Spi\_00110]** ⌈ The SpiLevelDelivered parameter shall be configured with one of the 3 authorized values according to the described levels (0, 1 or 2) to allow the selection of the SPI Handler/Driver's level of scalable functionali-

To improve the scalability, each level has optional features which are configurable

This chapter, on the one hand, introduces common behavior and configuration for all levels. On the other, it specifies the behavior of each level and also the allowed op-

**[SWS\_Spi\_00041]** ⌈ The SPI Handler/Driver interface configuration shall be based on Channels, Jobs and Sequences as defined in this document (see chapter

**[SWS\_Spi\_00034]** ⌈ The SPI Handler/Driver shall support one or more Channels, Jobs and Sequences to drive all kind of SPI compatible HW devic-

**[SWS\_Spi\_00255]** ⌈ Data transmissions shall be done according to Channels, Jobs

**[SWS\_Spi\_00263]** ⌈ Chip Select shall be handled during Job transmission and shall be released at the end of it. This Chip Select handling shall be done according to the

**[SWS\_Spi\_00066]** ⌈ The Chip Select (CS) is attached to the Job defini-

tion.⌋ (SRS\_Spi\_12094, SRS\_Spi\_12257, SRS\_Spi\_12032, SRS\_Spi\_12033)

es.⌋ (SRS\_Spi\_12093, SRS\_Spi\_12256, SRS\_Spi\_12257)

and Sequences configuration parameters.⌋ ()

Job configuration parameters.⌋ ()

(ON / OFF) or selectable. These are described in detail in the dedicated chapters.

configurable as for other levels.

source code optimisation.⌋ (SRS\_Spi\_13401)

ty.⌋ (SRS\_Spi\_13400)

<span id="page-21-0"></span>**7.2 General behaviour**

tional features.

[2\)](#page-9-0).⌋ (SRS\_Spi\_12093)

22 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

**[SWS\_Spi\_00370]** ⌈ It shall be possible to define if the Chip Select handling is managed autonomously by the HW peripheral, without explicit chip select control by

23 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

the driver, or the SPI driver shall drive the chip select lines explicitly as DIO (see

*Example of CS handling: Set the CS active at the beginning of Job transmission; maintain it until the end of transmission of all Channels belonging to this Job after-*

A Channel is defined one time but it could belong to several Jobs according to the

**[SWS\_Spi\_00065]** ⌈ A Job shall contain at least one Channel.⌋ (SRS\_Spi\_12257, SRS\_Spi\_12179, SRS\_Spi\_12258, SRS\_Spi\_12180, SRS\_Spi\_12181, SRS\_Spi\_12199, SRS\_Spi\_12200, SRS\_Spi\_12261, SRS\_Spi\_12201,

**[SWS\_Spi\_00368]** ⌈ Each Channel shall have an associated index which is used

**[SWS\_Spi\_00262]** ⌈ If a Job contains more than one Channel, all Channels contained have the same Job properties during transmission and shall be linked together

A Job is defined one time but it could belong to several Sequences according to the

**[SWS\_Spi\_00003]** ⌈ A Sequence shall contain at least one Job.⌋ (SRS\_Spi\_12179, SRS\_Spi\_12258, SRS\_Spi\_12180, SRS\_Spi\_12199,

**[SWS\_Spi\_00236]** ⌈ If it contains more than one, all Jobs contained have the same Sequence properties during transmission and shall be linked together statically.⌋ ()

A Channel used for a transmission should have its parameters configured but it is allowed to pass Null pointers as source and destination pointers to generate a dum-

SRS\_Spi\_12200, SRS\_Spi\_12261, SRS\_Spi\_12201, SRS\_Spi\_12262)

my transmission (See also [\[SWS\\_Spi\\_00028\]](#page-51-0) & [\[SWS\\_Spi\\_00030\]](#page-51-1)).

[ECUC\\_Spi\\_00212\)](#page-94-0).⌋ ()

*wards set the CS inactive.*

SRS\_Spi\_12262)

statically.⌋ ()

user needs and this software specification.

user needs and this software specification.

for specifying the order of the Channel within the Job.⌋ ()

Channel y Channel z

linkage

Job n Job m

Sequence a

24 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

<span id="page-23-0"></span>**[SWS\_Spi\_00437]** ⌈ Data buffers are accessed as uint8, uint16 or uint32 according

bus is arbitrated by

**CLOCK**

**MOSI**

**MISO**

**CSn**

**CSm**

**CSo ...**

transmission of

Sequence a is

by SWS\_Spi\_00437).⌋ ()

er part, extend with zero.⌋ ()

straightforward.⌋ ()

to SpiDataWidth

initiated

via API call

job n

figurable for each Channel (see SpiDataWidth)..

This ensures that the user always gets the same interface.

Channel x

D D D D

D D D D D D

D D D D D D

D D D D

after the tranceiving

data of Channel x is

finished, the next

Channel of job n is

Channel data may differ from the hardware handled and user (client application) given. On the client side the data is handled in 8, 16 or 32bits mode base on SpiDataWidth (see chapter [8.2.5\)](#page-39-0). On the microcontroller side, the hardware may handle between 1 and 32bits or may handle a fixed value (8 or 16bits) and this width is con-

**[SWS\_Spi\_00149]** ⌈ The SPI Handler/Driver shall take care of the differences between the frame width of channel (SpiDataWidth) and data access data type (given

**[SWS\_Spi\_00289]** ⌈ If data width (SpiDataWidth) are exactly same (8 or 16 or 32 bits), the SPI Handler/Driver can send and receive data without any bit changes

**[SWS\_Spi\_00290]** ⌈ If data access casting type is superior to data width (for example SpiDataWidth = 12bits, data access is 16 bits), the data transmitted through the SPI Handler/Driver shall send the lower part, ignore the upper part. Receive the low-

tranceived without

releasing the bus

bus is released

scheduling according

to job priority is done

bus is arbitrated by

job m

AUTOSAR CP R19-11

D D D D D D

D D D D D D

bus is released

25 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

**[SWS\_Spi\_00049]** ⌈ The channel data received shall be stored in 1 entry deep internal buffers by channel. The SPI Handler/Driver shall not take care of the overwrit-

ing of these "receive" buffers by another transmission on the same channel.⌋ ()

independently to Spi\_DataBufferType.

uint16 for 9 =< SpiDataWidth < 17 uint32 for 17 =< SpiDataWidth⌋ ()

ed by the Handler/Driver.

scribed below:

software.

SRS\_Spi\_12253)

age.⌋ (SRS\_Spi\_13401)

**7.2.1.1 Behaviour of IB channels**

uint8 for SpiDataWidth < 9

The data access will use following casting:

<span id="page-24-0"></span>**7.2.1 Common configurable feature: Allowed Channel Buffers**

optional feature with respect to the location of Channel Buffers.

by the user (statically and/or dynamically).

Hence, two main kinds of channel buffering can be used by configuration:

In order to allow taking advantages of all microcontroller capabilities but also to allow sending/receiving of data to/from a dedicated memory location, all levels have an

Internally buffered Channels (IB): The buffer to transmit/receive data is provid-

Externally buffered Channels (EB): The buffer to transmit/receive is provided

Both channel buffering methods may be used depending on the 3 use cases de-

 Usage 0: the SPI Handler/Driver manages only Internal Buffers. Usage 1: the SPI Handler/Driver manages only External Buffers. Usage 2: the SPI Handler/Driver manages both buffers types.

**[SWS\_Spi\_00111]** ⌈ The SpiChannelBuffersAllowed parameter shall be configured with one of the 3 authorized values (0, 1 or 2) according to the described us-

**[SWS\_Spi\_00279]** ⌈ The SpiChannelBuffersAllowed parameter shall be configured

The intention of Internal Buffer channels is to take advantage of microcontrollers including this feature by hardware. Otherwise, this feature should be simulated by

**[SWS\_Spi\_00052]** ⌈ For the IB Channels, the Handler/Driver shall provide the buffering but it is not able to take care of the consistency of the data in the buffer during transmission. The size of the Channel buffer is fixed.⌋ (SRS\_Spi\_12025,

to select which Channel Buffers the SPI Handler/Driver manages.⌋ ()

26 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

**[SWS\_Spi\_00051]** ⌈ The channel data to be transmitted shall be copied in 1 entry

**[SWS\_Spi\_00257]** ⌈ The SPI Handler/Driver is not able to prevent the overwriting of

**[SWS\_Spi\_00438]** ⌈ The Handler/Driver shall provide separate buffer for receive and transmit to ensure that transmitted data are not overwritten by the receive da-

The intention of External Buffer channels is to reuse existing buffers that are located

**[SWS\_Spi\_00053]** ⌈ For EB Channels the application shall provide the buffering and shall take care of the consistency of the data in the buffer during transmission.⌋ (SRS\_SPAL\_12075, SRS\_Spi\_12025, SRS\_Spi\_12198, SRS\_Spi\_12200,

**[SWS\_Spi\_00112]** ⌈ The size of the Channel buffer is either fixed or variable. A

**[SWS\_Spi\_00280]** ⌈ The buffer provided by the application for the SPI Handler

maximum size for the Channel buffer shall be defined by the configuration.⌋ ()

The following table provides information about the Channel characteristics:

It provides… A more abstracted concept (buffering mechanisms are hidden)

Daisy-chain implementation.

It provides… Efficient mechanism to support large stream communication.

 Large streams communication. EEPROM communication. Control of complex HW Chips .

<span id="page-25-0"></span>**7.2.2 LEVEL 0, Simple Synchronous behaviour**

types, could exceed IB HW buffer size)

*IB Channels*

 Small data transfer devices (up to 10 Bytes). *EB Channels*

Send constant data out of ROM tables and spare RAM size.

 Send various data tables each for a different device (highly complex ASICS with several integrated peripheral devices, also mixed signal

 Actual and future optimal implementation taken profit of HW buffer facilities (Given size of 256 bytes covers nowadays requirements).

outside. That means the SPI Handler/Driver does not monitor them.

SRS\_Spi\_12261, SRS\_Spi\_12262, SRS\_Spi\_12202, SRS\_Spi\_12103)

deep internal buffers by channel.⌋ ()

**7.2.1.2 Behaviour of EB channels**

Driver may have a different size.⌋ ()

**7.2.1.3 Buffering channel usage**

Suggested use …

Suggested use

…

ta.⌋ ()

these "transmit" buffers by users during transmissions.⌋ ()

The intention of this functionality level is to provide a Handler/Driver with a reduced set of services to handle only simple synchronous transmissions. This is often the case for ECU including simple SPI networks but also for ECU using high speed ex-

A simple synchronous transmission means that the function calling the transmission service is blocked during the ongoing transmission until the transmission is finished.

**[SWS\_Spi\_00160]** ⌈ The LEVEL 0 SPI Handler/Driver shall offer a synchronous

**[SWS\_Spi\_00161]** ⌈ For an SPI Handler/Driver operating in LEVEL 0, when there is no on going Sequence transmission, the SPI Handler/Driver shall be in the idle state

**[SWS\_Spi\_00294]** ⌈ This monolithic SPI Handler/Driver is able to handle one to n

Then SPI buses are assigned to Jobs and not to Sequences. Consequently, Jobs, on

<span id="page-26-1"></span>**[SWS\_Spi\_00114]** ⌈ The LEVEL 0 SPI Handler/Driver shall accept concurrent Spi\_SyncTransmit(), if the sequences to be transmitted use different bus and parameter SPI\_SUPPORT\_CONCURRENT\_SYNC\_TRANSMIT is enabled. This feature shall be disabled per default. That means during a Sequence on-going transmission, all

**[SWS\_Spi\_00115]** ⌈ The LEVEL 0 SPI Handler/Driver behaviour shall include the

**[SWS\_Spi\_00084]** ⌈ If different Jobs (and consequently also Sequences) have common Channels, the SPI Handler/Driver' environment shall ensure that read

and/or write functions are not called during transmission.⌋ (SRS\_Spi\_12170)

state of the Job to SPI\_JOB\_FAILED and the state of the Sequence to

<span id="page-26-0"></span>**7.2.3 LEVEL 1, Basic Asynchronous behavior**

**[SWS\_Spi\_00384]**⌈ When a hardware error is detected, the SPI Handler/Driver shall stop the current sequence, report an error to the DEM as configured and set the

Read and write functions can not guarantee the data integrity while Channel data is

different SPI buses, could belong to the same Sequence. Therefore:

requests to transmit another Sequence shall be rejected.⌋ ()

common feature: Allowed Channel Buffers, which is selected.⌋ ()

ternal devices.

SPI\_IDLE.⌋ ()

SPI\_SEQ\_FAILED.⌋ ()

being transmitted.

transfer service for SPI busses.⌋ ()

SPI buses according to the microcontroller used.⌋ ()

27 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

The intention of this functionality level is to provide a Handler/Driver with a reduced set of services to handle asynchronous transmissions only. This is often the case for

ECU with functions related to SPI networks having different priorities but also for

An asynchronous transmission means that the user calling the transmission service is not blocked when the transmission is on-going. Furthermore, the user can be noti-

**[SWS\_Spi\_00162]** ⌈ The LEVEL 1 SPI Handler/Driver shall offer an asynchronous transfer service for SPI buses. An asynchronous transmission means that the user calling the transmission service is not blocked when the transmission is on go-

**[SWS\_Spi\_00295]** ⌈ The LEVEL 1 SPI Handler/Driver shall offer an asynchronous transfer service for SPI buses. Furthermore, the user can be notified at the end of

**[SWS\_Spi\_00163]** ⌈ For an SPI Handler/Driver operating in LEVEL 1, when there is no on-going Sequence transmission, the SPI Handler/Driver shall be in the idle state

This Handler/Driver will be used by several software modules which may be independent from each other and also may belong to different layers. Therefore, priorities will be assigned to Jobs in order to figure out specific cases of multiple accesses. These cases usually occur within real time systems based on asynchronous mecha-

<span id="page-27-0"></span>**[SWS\_Spi\_00002]** ⌈ Jobs have priorities assigned. Jobs linked in a Sequence shall have same or de-creasing priorities. That means the first Job shall have the equal priority or the highest priority of all Jobs within the Sequence.⌋ (SRS\_Spi\_12260)

<span id="page-27-1"></span>**[SWS\_Spi\_00093]** ⌈ Priority order of jobs shall be from the lower to the higher value defined, higher value higher priority (from 0, the lower to 3, the higher, limited to 4

With reference to Jobs priorities, this Handler/Driver needs rules to make a decision

**[SWS\_Spi\_00059]** ⌈ The SPI Handler/Driver scheduling method shall schedule Jobs in order to send the highest priority Job first.⌋ (SRS\_Spi\_12260, SRS\_Spi\_12037)

This monolithic SPI Handler/Driver is able to handle one to n SPI busses according to the microcontroller used. But SPI busses are assigned to Jobs and not to Sequences. Consequently, Jobs on different SPI buses could belong to the same Se-

priority levels see [\[SWS\\_Spi\\_00009\]](#page-36-1)).⌋ (SRS\_Spi\_12260, SRS\_Spi\_12150)

in these specific cases of multiple accesses.

.

ing.⌋ (SRS\_Spi\_12099, SRS\_Spi\_12101, SRS\_Spi\_12103)

(SPI\_IDLE).⌋ (SRS\_Spi\_12099, SRS\_Spi\_12101, SRS\_Spi\_12103)

ECU using low speed external devices.

fied at the end of transmission<sup>1</sup>

transmission.⌋ ()

nisms.

quence. Therefore:

quired for the LEVEL 1.

 1

28 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

This basic asynchronous behaviour might be implemented either by using interrupt or by polling mechanism. This software design choice is not in the scope of this document, but only solution is re-

<span id="page-28-1"></span>**[SWS\_Spi\_00116]** ⌈ The LEVEL 1 SPI Handler/Driver may allow transmitting more than one Sequence at the same time. That means during a Sequence transmission, all requests to transmit another Sequence shall be evaluated in order to accept to

**[SWS\_Spi\_00117]** ⌈ The LEVEL 1 SPI Handler/Driver behaviour shall include the common feature: Allowed Channel Buffers, which is selected, and the configured

**[SWS\_Spi\_00267]** ⌈ When a hardware error is detected, the SPI Handler/Driver shall stop the current Sequence, report an error to the DEM as configured and set the state of the Job to SPI\_JOB\_FAILED and the state of the Sequence to

<span id="page-28-2"></span>**[SWS\_Spi\_00118]** ⌈ If Jobs are configured with a specific end notification function, the SPI Handler/Driver shall call this notification function at the end of the Job trans-

**[SWS\_Spi\_00281]** ⌈ If Sequences are configured with a specific end notification function, the SPI Handler/Driver shall call this notification function at the end of the

**[SWS\_Spi\_00119]** ⌈ When a valid notification function pointer is configured (see [\[SWS\\_Spi\\_00071\]](#page-62-0)), the SPI Handler/Driver shall call this notification function at the end of a Job transmission regardless of the result of the Job transmission being either SPI\_JOB\_FAILED or SPI\_JOB\_OK (rational: avoid deadlocks or endless

**[SWS\_Spi\_00120]** ⌈ When a valid notification function pointer is configured (see [\[SWS\\_Spi\\_00073\]](#page-63-0)), the SPI Handler/Driver shall call this notification function at the end of a Sequence transmission regardless of the result of the Sequence transmission being either SPI\_SEQ\_FAILED, SPI\_SEQ\_OK or SPI\_SEQ\_CANCELLED (ra-

In order to allow taking advantages of asynchronous transmission mechanism, level 1 and level 2 of this SPI Handler/Driver have an optional feature with respect to sus-

Non-Interruptible Sequences, every Sequence transmission started is not

 Mixed Sequences, according to its configuration, a Sequence transmission started may be suspended by the Handler/Driver between two of their consec-

tional: avoid deadlocks or endless loops).⌋ (SRS\_Spi\_12108)

<span id="page-28-0"></span>**7.2.4 Asynchronous configurable feature: Interruptible Sequences**

Hence two main kinds of sequences can be used by configuration:

suspended by the Handler/Driver until the end of transmission.

start a new sequence or to reject it accordingly to the lead Job.⌋ ()

asynchronous feature: Interruptible Sequence (see next chapter).⌋ ()

SPI\_SEQ\_FAILED.⌋ ()

mission.⌋ (SRS\_Spi\_12108)

Sequence transmission.⌋ ()

loops).⌋ (SRS\_Spi\_12108)

pending the transmission of Sequences.

utives Jobs.

29 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

30 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

The intention of this requirement is not to enforce any implementation solution in comparison with another one. But, it is only to ensure that anyhow, all Sequences will be considered as Non Interrupti-

**[SWS\_Spi\_00121]** ⌈ The SPI Handler/Driver's environment shall configure the Spi-InterruptibleSeqAllowed parameter (ON / OFF) in order to select which kind of

The intention of the Non-Interruptible Sequences feature is to provide a simple software module based on a basic asynchronous mechanism, if only non blocking

<span id="page-29-0"></span>**[SWS\_Spi\_00122]** ⌈ Interruptible Sequences are not allowed within levels 1 and 2 of the SPI/Handler/Driver when the SpiInterruptibleSeqAllowed parameter is

**[SWS\_Spi\_00123]** ⌈ When the SPI Handler/Driver is configured not allowing interruptible Sequences, all Sequences declared are considered as Non-Interruptible Se-

**[SWS\_Spi\_00282]** ⌈ When the SPI Handler/Driver is configured not allowing interruptible Sequences their dedicated parameter SpiInterruptibleSequence can be omit-

**[SWS\_Spi\_00124]** ⌈ According to [\[SWS\\_Spi\\_00116\]](#page-28-1) and [\[SWS\\_Spi\\_00122\]](#page-29-0) requirements, the SPI Handler/Driver is not allowed to suspend a Sequence transmis-

The intention of the Mixed Sequences feature is to provide a software module with specific asynchronous mechanisms, if, for instance, very long Sequences that could

<span id="page-29-1"></span>**[SWS\_Spi\_00125]** ⌈ Interruptible Sequences are allowed within levels 1 and 2 of SPI Handler/Driver when the SpiInterruptibleSeqAllowed parameter is

**[SWS\_Spi\_00126]** ⌈ **When** the SPI Handler/Driver is configured allowing interruptible Sequences, all Sequences declared shall have their dedicated parameter Spi-InterruptibleSequence (see [SWS\\_Spi\\_00064](#page-36-2) & SPI106) to identify whether the

sion already started in favour of another Sequence.⌋ (SRS\_Spi\_12037)

or should be suspended by others with higher priority are used.

switched on (i.e. configured with value "ON").⌋ (SRS\_Spi\_13401)

Sequence can be suspended during transmission.⌋ ()

Sequences the SPI Handler/Driver manages.⌋ (SRS\_Spi\_13401)

switched off (i.e. configured with value "OFF"). ⌋ (SRS\_Spi\_13401)

**7.2.4.1 Behavior of Non-Interruptible Sequences**

ted or the FALSE value should be used as default.⌋ ()

**7.2.4.2 Behavior of Mixed Sequences**

transmissions should be used.

quences<sup>2</sup>

 2

ble Sequences.

.⌋ ()

<span id="page-30-1"></span>**[SWS\_Spi\_00014]** ⌈ In case of a Sequence configured as Interruptible Sequence and according to [\[SWS\\_Spi\\_00125\]](#page-29-1) requirement, the SPI Handler/Driver is allowed to suspend an already started Sequence transmission in favour of another Sequence with a higher priority Job (see [SWS\\_Spi\\_00002](#page-27-0) & [SWS\\_Spi\\_00093\)](#page-27-1). That means, at the end of a Job transmission (that belongs to the interruptible sequence) with another Sequence transmit request pending, the SPI Handler/Driver shall perform a rescheduling in order to elect the next Job to transmit.⌋ (SRS\_Spi\_12260,

**[SWS\_Spi\_00127]** ⌈ In case of a Sequence configured as Non-Interruptible Sequence and according to requirement [\[SWS\\_Spi\\_00125\]](#page-29-1), the SPI Handler/Driver is not allowed to suspend this already started Sequence transmission in favour of an-

**[SWS\_Spi\_00080]** ⌈ When using Interruptible Sequences, the caller must be aware that if the multiple Sequences access the same Channels, the data for these Chan-

The intention of this functionality level is to provide a Handler/Driver with a complete set of services to handle synchronous and asynchronous transmissions. This could be the case for ECU with a lot of functions related to SPI networks having different

Handling asynchronous and synchronous transmissions means that the microcontroller for which this software module is dedicated has to provide more than one SPI bus (see [\[SWS\\_Spi\\_00108\]](#page-11-4)). In fact, the goal is to support SPI buses using a so-called synchronous driver and to support other SPI buses using a so-called asynchronous

**[SWS\_Spi\_00128]** ⌈ The LEVEL 2 SPI Handler/Driver shall offer a synchronous transfer service for all SPI HW units configured as synchronous and it shall also offer

**[SWS\_Spi\_00283]** ⌈ In LEVEL 2 if there is no on going Sequence transmission, the

Usually, depending on software design, asynchronous end transmission may be detected by polling or interrupt mechanisms. This level of functionality proposes both

**[SWS\_Spi\_00155]** ⌈ The SPI Handler/Driver LEVEL 2 shall implement one polling mechanism mode and one interrupt mechanism mode for SPI busses handled asyn-

nels may be overwritten by the highest priority Job accessing each Channel.⌋ ()

priorities but also for ECU using external devices with different speeds.

an asynchronous transfer service for all other SPI buses.⌋ ()

SPI Handler/Driver shall be in idle state (SPI\_IDLE).⌋ ()

mechanisms that are selectable during execution time.

SRS\_Spi\_12037)

driver.

chronously.⌋ ()

other Sequence.⌋ (SRS\_Spi\_12037)

<span id="page-30-0"></span>**7.2.5 LEVEL 2, Enhanced behaviour**

31 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

**[SWS\_Spi\_00156]** ⌈ Both the polling mechanism and interrupt mechanism modes for SPI busses shall be selectable during execution time (see [SWS\_Spi\_00188]).⌋ ()

For asynchronous levels, LEVEL 1 and LEVEL 2, the SPI Handler/Driver can call end notification functions at the end of a Job and/or Sequence transmission (see [\[SWS\\_Spi\\_00118\]](#page-28-2)). In a second time, in case of interruptible Sequences (that could be suspended), if another Sequence transmit request is pending, a rescheduling is also done by the SPI Handler/Driver in order to elect the next Job to transmit (see

**[SWS\_Spi\_00088]** ⌈ For asynchronous levels, LEVEL 1 and LEVEL 2, the SPI

**[SWS\_Spi\_00268]** ⌈ For asynchronous levels, LEVEL 1 and LEVEL 2, the SPI Handler/Driver can call end notification functions at the end of a Sequence transmis-

**[SWS\_Spi\_00269]** ⌈ For asynchronous levels, LEVEL 1 and LEVEL 2 in case of interruptible Sequences, if another Sequence transmit request is pending, a rescheduling is also done by the SPI Handler/Driver in order to elect the next Job to

**[SWS\_Spi\_00270]** ⌈ In case call end notification function and rescheduling are fully done by software, the order between these shall be first scheduling and then the call

**[SWS\_Spi\_00271]** ⌈ In case call end notification function and rescheduling are fully done by hardware, the order could not be configured as required; the order shall be

**[SWS\_Spi\_00004]** ⌈ SPI Handler/driver shall be able to detect the error SPI\_E\_PARAM\_CHANNEL when API service called with wrong parame-

**[SWS\_Spi\_00237]** ⌈ SPI Handler/driver shall be able to detect the error

ter.⌋ (SRS\_BSW\_00327, SRS\_BSW\_00337, SRS\_BSW\_00385)

SPI\_E\_PARAM\_JOB when API service called with wrong parameter.⌋ ()

SPI\_E\_PARAM\_SEQ when API service called with wrong parameter.⌋ ()

Handler/Driver can call end notification functions at the end of a Job.⌋ ()

The requirements for LEVEL 0 apply to synchronous behaviour. The requirements for LEVEL 1 apply to asynchronous behaviour.

<span id="page-31-0"></span>**7.3 Scheduling Advices**

[\[SWS\\_Spi\\_00014\]](#page-30-1)).

sion.⌋ ()

transmit.⌋ ()

of end notification function executed.⌋ ()

completely documented.⌋ ()

<span id="page-31-1"></span>**7.4 Error classification**

32 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

**[SWS\_Spi\_00238]** ⌈ SPI Handler/driver shall be able to detect the error

33 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

*Type or error Related error code Value[hex]*

Services called in a wrong sequence SPI\_E\_SEQ\_PENDING 0x2A Synchronous transmission service SPI\_E\_SEQ\_IN\_PROCESS 0x3A

**[SWS\_Spi\_00240]** ⌈ SPI Handler/driver shall be able to detect the error

**[SWS\_Spi\_00241]** ⌈ SPI Handler/driver shall be able to detect the error

**[SWS\_Spi\_00242]** ⌈ SPI Handler/driver shall be able to detect the error

**[SWS\_Spi\_00243]** ⌈ SPI Handler/driver shall be able to detect the error

**[SWS\_Spi\_00245]** ⌈ SPI Handler/driver shall be able to detect the error SPI\_E\_SEQ\_IN\_PROCESS when synchronous transmission service called at wrong

**[SWS\_Spi\_00246]** ⌈ SPI Handler/driver shall be able to detect the error SPI\_E\_ALREADY\_INITIALIZED when API SPI\_Init service called while the SPI driv-

**[SWS\_Spi\_00195]** ⌈ SPI Handler/driver shall be able to detect the error SPI\_E\_HARDWARE\_ERROR when an hardware error occur during asynchronous or synchronous transmit. Please see also SWS\_Spi\_00267 and SWS\_Spi\_00384.⌋ ()

The Sections [7.4.1,](#page-32-0) 7.4.2 and [7.4.5](#page-33-2) summarize the errors that the SPI Handler/Driver

*Type or error Related error code Value[hex]*

APIs called with a Null Pointer SPI\_E\_PARAM\_POINTER 0x10

SPI\_E\_PARAM\_JOB SPI\_E\_PARAM\_SEQ SPI\_E\_PARAM\_LENGTH SPI\_E\_PARAM\_UNIT

SPI\_E\_UNINIT 0x1A

SPI\_E\_ALREADY\_INITIALIZED 0x4A

API service called with wrong parameter SPI\_E\_PARAM\_CHANNEL

SPI\_E\_PARAM\_LENGTH when API service called with wrong parameter.⌋ ()

SPI\_E\_PARAM\_UNIT when API service called with wrong parameter.⌋ ()

SPI\_E\_UNINIT when API service used without module initialization.⌋ ()

SPI\_E\_SEQ\_PENDING when services called in a wrong sequence.⌋ ()

time.⌋ ()

zation

er has already been initialized time.⌋ ()

API service used without module initiali-

API SPI\_Init service called while the SPI

driver has already been initialized

<span id="page-32-1"></span>**7.4.2 Runtime Errors**

shall be able to detect.

<span id="page-32-0"></span>**7.4.1 Development Errors**

AUTOSAR CP R19-11

0x0A 0x0B 0x0C 0x0D 0x0E

34 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

called at wrong time

<span id="page-33-0"></span>**7.4.3 Transient faults**

There are no transient faults.

There are no production errors.

<span id="page-33-2"></span>**7.4.5 Extended Production Errors**

*Error Name:* SPI\_E\_HARDWARE\_ERROR

transmit

*Short Description:* An hardware error occurred during asynchronous or synchronous SPI

*Long Description:* This Extended Production Error shall be issued when any error bit inside the SPI hardware transmit status register is raised

(SWS\_Spi\_00385)

(SWS\_Spi\_00386)

**[SWS\_Spi\_00385]**⌈ When any error bit inside the SPI transmit status register is set, the SPI transmit status register information shall be reported to DEM as Dem\_SetEventStatus (SPI\_E\_HARDWARE\_ERROR,

**[SWS\_Spi\_00386]**⌈ When no error bit inside the SPI transmit status register is set, the SPI transmit status register information shall be reported to DEM as Dem\_SetEventStatus (SPI\_E\_HARDWARE\_ERROR,

Fail The SPI transmit status register information shall be reported to DEM as Dem\_SetEventStatus

side the SPI transmit status register is set.

Pass The SPI transmit status register information shall be reported to DEM as Dem\_SetEventStatus

side the SPI transmit status register is set.

DEM\_EVENT\_STATUS\_FAILED) when any error bit in-

DEM\_EVENT\_STATUS\_PASSED) when no error bit in-

(SPI\_E\_HARDWARE\_ERROR,

(SPI\_E\_HARDWARE\_ERROR,

<span id="page-33-1"></span>**7.4.4 Production Errors**

**[SWS\_Spi\_00383]**⌈

*Detection Criteria:*

⌋ ()

*Secondary Parameters:* N/A *Time Required:* N/A

*Monitor Frequency* continuous

DEM\_EVENT\_STATUS\_FAILED)⌋ ()

DEM\_EVENT\_STATUS\_PASSED)⌋ ()

<span id="page-33-3"></span>**7.5 Error detection**

<span id="page-33-4"></span>**7.5.1 API parameter checking**

35 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

If development error detection for the SPI module is enabled, the calling of the routine SPI\_Init() while the SPI driver is already initialized will cause a development error SPI\_E\_ALREADY\_INITIALIZED and the desired functionality shall be left without

**[SWS\_Spi\_00031]** ⌈ The API parameter Channel shall have a value within the defined channels in the initialization data structure, and the correct type of channel (IB or EB) has to be used with services. Related error value: SPI\_E\_PARAM\_CHANNEL. Otherwise, the service is not done and the return value shall be E\_NOT\_OK.

**[SWS\_Spi\_00032]** ⌈ The API parameters Sequence and Job shall have values within the specified range of values. Related errors values: SPI\_E\_PARAM\_SEQ or

**[SWS\_Spi\_00254]** ⌈ If the Sequence and Job related service is not done and, depending on services, either the return value shall be E\_NOT\_OK or a failed result

**[SWS\_Spi\_00060]** ⌈ The API parameter Length of data shall have a value within the specified buffer maximum value. Related error value:

**[SWS\_Spi\_00258]** ⌈ If the API parameter Length related service is not done and

**[SWS\_Spi\_00143]** ⌈ The API parameter HWUnit shall have a value within the spec-

**[SWS\_Spi\_00288]** ⌈ If HWUnit related service is not done and the return value shall

**[SWS\_Spi\_00235]** ⌈ If not applicable, the SPI Handler/Driver module's environment

<span id="page-34-1"></span>**[SWS\_Spi\_00046]** ⌈ If development error detection for the SPI module is enabled and the SPI Handler/Driver's environment calls any API function before initialization, an error should be reported to the DET with the error value SPI\_E\_UNINIT according

**[SWS\_Spi\_00256]** ⌈ The SPI Handler/Driver shall not process the invoked function but, depending on the invoked function, shall either return the value E\_NOT\_OK or a

ified range of values. Related error value: SPI\_E\_PARAM\_UNIT.⌋ ()

⌋ (SRS\_BSW\_00323)

be SPI\_UNINIT.⌋ ()

<span id="page-34-0"></span>**7.5.2 SPI state checking**

**[SWS\_Spi\_00233]** ⌈

any action.⌋ ()

SPI\_E\_PARAM\_JOB.⌋ (SRS\_BSW\_00323)

(SPI\_JOB\_FAILED or SPI\_SEQ\_FAILED).⌋ ()

SPI\_E\_PARAM\_LENGTH.⌋ (SRS\_BSW\_00323)

shall pass a NULL pointer to the function Spi\_Init.⌋ ()

failed result (SPI\_JOB\_FAILED or SPI\_SEQ\_FAILED).⌋ ()

to the configuration.⌋ (SRS\_BSW\_00406)

the return value shall be E\_NOT\_OK.⌋ ()

36 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

SRS\_Spi\_12256, SRS\_Spi\_12257, SRS\_Spi\_12025, SRS\_Spi\_12024)

<span id="page-35-0"></span>**8 API specification**

In this chapter all types included from the following modules are listed:

Rte\_Dem\_Type.h Dem\_EventIdType

Std\_Types.h Std\_ReturnType

Rte\_Dem\_Type.h Dem\_EventStatusType

Std\_Types.h Std\_VersionInfoType

*Comment* The contents of the initialization data structure are SPI specific.

*Description* This type of the external data structure shall contain the initialization data for the SPI

**[SWS\_Spi\_00344]** ⌈ The description of the type Spi\_ConfigType is implementation

**[SWS\_Spi\_00008]** ⌈ The type Spi\_ConfigType is an external data structure and

shall contain the initialization data for the SPI Handler/Driver. It shall contain:

Definition of Sequences⌋ (SRS\_BSW\_00405, SRS\_SPAL\_12125,

*Module Header File Imported Type*

<span id="page-35-1"></span>**8.1 Imported types** 

<span id="page-35-2"></span>**8.2 Type definitions**

<span id="page-35-3"></span>**8.2.1 Spi\_ConfigType [SWS\_Spi\_00372]**⌈

*Kind* Structure

*Elements*

*Available* 

⌋()

*via* Spi.h

*Name* Spi\_ConfigType

Implementation Specific

specific and it shall be provided for external use.⌋ ()

MCU dependent properties for SPI HW units

*Type* --

Handler/Driver.

 Definition of Channels Definition of Jobs

**[]**⌈

Dem

Std

⌋()

37 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

*Range* SPI\_UNINIT 0x00 The SPI Handler/Driver is not initialized or not usable.

**[SWS\_Spi\_00063]** ⌈ For the type Spi\_ConfigType, the definition for each Chan-

Number of data buffers for IB Channels (at least 1) or it is the maximum of da-

Default transmit value⌋ (SRS\_Spi\_12257, SRS\_Spi\_12025, SRS\_Spi\_12197,

SRS\_SPAL\_12056, SRS\_SPAL\_12125, SRS\_Spi\_12093, SRS\_Spi\_12094, SRS\_Spi\_12256, SRS\_Spi\_12257, SRS\_Spi\_12025, SRS\_Spi\_12179, SRS\_Spi\_12026, SRS\_Spi\_12259, SRS\_Spi\_12258, SRS\_Spi\_12260,

<span id="page-36-2"></span>**[SWS\_Spi\_00064]** ⌈ For the type Spi\_ConfigType, the definition for each Se-

SRS\_Spi\_12179, SRS\_Spi\_12260, SRS\_Spi\_12199, SRS\_Spi\_12150)

**[SWS\_Spi\_00010]** ⌈ For the type Spi\_ConfigType, the configuration will map the

Sequence finish end notification function⌋ (SRS\_SPAL\_12056,

Jobs to the different SPI hardware units and the devices.⌋ (SRS\_Spi\_12093,

<span id="page-36-1"></span>**[SWS\_Spi\_00009]** ⌈ For the type Spi\_ConfigType, the definition for each Job

nel shall contain:

shall contain:

Baud rate

quence shall contain:

SRS\_Spi\_12257)

<span id="page-36-0"></span>**8.2.2 Spi\_StatusType [SWS\_Spi\_00373]**⌈

*Name* Spi\_StatusType

*Kind* Enumeration

 Buffer usage with EB/IB Channel Transmit data width (1 up to 32 bits)

Transfer start LSB or MSB

SRS\_Spi\_12024)

Assigned SPI HW Unit

 Chip select functionality on/off Chip select pin polarity high or low

Shift clock idle low or idle high

Timing between clock and chip select

Data shift with leading or trailing edge

Job finish end notification function

Collection of Jobs (at least one)

Interruptible or not interruptible after each Job

ta for EB Channels (a value of 0 makes no sense)

Assigned Chip Select pin (it is possible to assign no pin)

Priority (4 levels are available from 0, the lower to 3, the higher)

 MCU dependent properties for the Job (only if needed) Fixed link of Channels (at least one)⌋ (SRS\_BSW\_00344,

SRS\_Spi\_12032, SRS\_Spi\_12033, SRS\_Spi\_12150)

SPI\_IDLE 0x01 The SPI Handler/Driver is not currently transmitting any Job.

SPI\_BUSY 0x02 The SPI Handler/Driver is performing a SPI Job (transmit).

**[SWS\_Spi\_00061]** ⌈ The type Spi\_StatusType defines a range of specific status for SPI Handler/Driver. It informs about the SPI Handler/Driver status or specified SPI

**[SWS\_Spi\_00259]** ⌈ The type Spi\_StatusType can be obtained calling the API ser-

**[SWS\_Spi\_00260]** ⌈ The type Spi\_StatusType can be obtained calling the API ser-

**[SWS\_Spi\_00011]** ⌈ After reset, the type Spi\_StatusType shall have the default

**[SWS\_Spi\_00345]** ⌈ API service Spi\_GetStatus shall return SPI\_UNINIT when the

**[SWS\_Spi\_00346]** ⌈ API service Spi\_GetStatus shall return SPI\_IDLE when The

**[SWS\_Spi\_00347]** ⌈ API service Spi\_GetStatus shall return SPI\_BUSY when The

**[SWS\_Spi\_00348]** ⌈ Spi\_GetHWUnitStatus function shall return SPI\_IDLE when The SPI Hardware microcontroller peripheral is not currently transmitting any Job,⌋ ()

**[SWS\_Spi\_00349]** ⌈ Spi\_GetHWUnitStatus function shall return SPI\_BUSYwhen The SPI Hardware microcontroller peripheral is performing a SPI Job transmit.⌋ ()

*Description* This type defines a range of specific status for SPI Handler/Driver.

Hardware microcontroller peripheral.⌋ (SRS\_BSW\_00335)

SPI Handler/Driver is not initialized or not usable.⌋ ()

SPI Handler/Driver is not currently transmitting any Job.⌋ ()

SPI Handler/Driver is performing a SPI Job transmit.⌋ ()

*Available via* Spi.h

vice Spi\_GetStatus.⌋ ()

value SPI\_UNINIT.⌋ ()

<span id="page-37-0"></span>**8.2.3 Spi\_JobResultType**

*Kind* Enumeration

*Name* Spi\_JobResultType

SPI\_JOB\_

SPI\_JOB\_

PENDING --

**[SWS\_Spi\_00374]**⌈

*Range*

vice Spi\_GetHWUnitStatus.⌋ ()

⌋(SRS\_BSW\_00406, SRS\_BSW\_00335)

38 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

FAILED -- The last transmission of the Job has failed.

SPI\_JOB\_OK -- The last transmission of the Job has been finished successfully.

of this status is equal to SPI\_BUSY.

The SPI Handler/Driver is performing a SPI Job. The meaning

An asynchronous transmit Job has been accepted, while actual

The last transmission of the Sequence has been finished

The SPI Handler/Driver is performing a SPI Sequence. The

The last transmission of the Sequence has been canceled by

meaning of this status is equal to SPI\_BUSY.

transmission for this Job has not started yet.

*Description* This type defines a range of specific Jobs status for SPI Handler/Driver.

**[SWS\_Spi\_00062]** ⌈ The type Spi\_JobResultType defines a range of specific Jobs

dler/Driver Job status and can be obtained calling the API service Spi\_GetJobResult

**[SWS\_Spi\_00012]** ⌈ After reset, the type Spi\_JobResultType shall have the de-

**[SWS\_Spi\_00350]** ⌈ The function Spi\_GetJobResult shall return SPI\_JOB\_OK

successfully.

user.

Spi\_GetSequenceResult, it shall be provided for external use.⌋ ()

*Description* This type defines a range of specific Sequences status for SPI Handler/Driver.

FAILED -- The last transmission of the Sequence has failed.

when the last transmission of the Job has been finished successfully.⌋ ()

**[SWS\_Spi\_00261]** ⌈ The type Spi\_JobResultType it informs about a SPI Han-

39 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

**[SWS\_Spi\_00351]** ⌈ The type Spi\_SeqResultType defines a range of specific Sequences status for SPI Handler/Driver and can be obtained calling the API service

SPI\_JOB\_

*Available* 

⌋()

*via* Spi.h

with the Job ID.⌋ ()

fault value SPI\_JOB\_OK.⌋ ()

<span id="page-38-0"></span>**8.2.4 Spi\_SeqResultType**

*Kind* Enumeration

*Name* Spi\_SeqResultType

SPI\_SEQ\_

SPI\_SEQ\_

SPI\_SEQ\_

SPI\_SEQ\_OK --

PENDING --

CANCELED --

**[SWS\_Spi\_00375]**⌈

*Range*

*Available* 

⌋()

*via* Spi.h

QUEUED --

status for SPI Handler/Driver.⌋ (SRS\_BSW\_00335)

40 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

**[SWS\_Spi\_00355]** ⌈ Spi\_DataBufferType defines the type of application data buffer elements. Type is uint8. Access to the data is selected dynamically as is described in [SWS\\_SPI\\_00437.](#page-23-0) The data buffer has to be aligned to 32 bits. It shall be provided

**[SWS\_Spi\_00164]** ⌈ The type Spi\_DataBufferType refers to application data

**[SWS\_Spi\_00019]** ⌈ The type Spi\_SeqResultType defines the range of specific Se-

**[SWS\_Spi\_00017]** ⌈ After reset, the type Spi\_SeqResultType shall have the de-

**[SWS\_Spi\_00352]** ⌈ Spi\_GetSequenceResult function shall return SPI\_SEQ\_OK when the last transmission of the Sequence has been finished successfully.⌋ ()

SPI\_SEQ\_PENDING when the SPI Handler/Driver is performing a SPI Sequence.

SPI\_SEQ\_FAILED when the last transmission of the Sequence has failed.⌋ ()

**[SWS\_Spi\_00353]** ⌈ Spi\_GetSequenceResult function shall return

**[SWS\_Spi\_00354]** ⌈ Spi\_GetSequenceResult function shall return

**[SWS\_Spi\_00251]** ⌈ The type Spi\_SeqResultType defines about SPI Handler/Driver Sequence status and can be obtained calling the API service

quences status for SPI Handler/Driver.⌋ (SRS\_BSW\_00335)

Spi\_GetSequenceResult with the Sequence ID.⌋ ()

The meaning of this status is equal to SPI\_BUSY.⌋ ()

*Description* Type of application data buffer elements.

fault value SPI\_SEQ\_OK.⌋ ()

<span id="page-39-0"></span>**8.2.5 Spi\_DataBufferType**

*Kind* Type

*Derived from* uint8

*Available via* Spi.h

*Name* Spi\_DataBufferType

**[SWS\_Spi\_00376]**⌈

for external use.⌋ ()

buffer elements.⌋ ()

**[SWS\_Spi\_00377]**⌈

*Kind* Type

<span id="page-39-1"></span>**8.2.6 Spi\_NumberOfDataType**

*Name* Spi\_NumberOfDataType

⌋()

41 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

**[SWS\_Spi\_00357]** ⌈ The type Spi\_JobType specifies the identification (ID) for a

*Description* Type for defining the number of data elements of the type Spi\_DataBufferType to

**[SWS\_Spi\_00165]** ⌈ The type Spi\_NumberOfDataType is used for defining the number of data elements of the type specified in [\[SWS\\_SPI\\_00437\]](#page-23-0) to send and / or

**[SWS\_Spi\_00356]** ⌈ The type Spi\_ChannelType specifies the identification (ID) for

**[SWS\_Spi\_00166]** ⌈ The type Spi\_ChannelType is used for specifying the identi-

send and / or receive by Channel

*Description* Specifies the identification (ID) for a Channel.

*Description* Specifies the identification (ID) for a Job.

*Derived* 

*Available* 

⌋()

⌋()

⌋()

Job.⌋ ()

a Channel.⌋ ()

*from* uint16

*via* Spi.h

receive by Channel.⌋ ()

<span id="page-40-0"></span>**8.2.7 Spi\_ChannelType**

*Kind* Type

*Derived from* uint8

*Available via* Spi.h

fication (ID) for a Channel.⌋ ()

*Kind* Type

*Derived from* uint16

*Available via* Spi.h

*Name* Spi\_JobType

<span id="page-40-1"></span>**8.2.8 Spi\_JobType [SWS\_Spi\_00379]**⌈

*Name* Spi\_ChannelType

**[SWS\_Spi\_00378]**⌈

42 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

*Range* SPI\_POLLING\_ -- The asynchronous mechanism is ensured by polling, so

**[SWS\_Spi\_00167]** ⌈ The type Spi\_JobType is used for specifying the identification

**[SWS\_Spi\_00358]** ⌈ The type Spi\_SequenceType specifies the identification (ID)

**[SWS\_Spi\_00168]** ⌈ The type Spi\_SequenceType is used for specifying the identi-

*Description* Specifies the identification (ID) for a SPI Hardware microcontroller peripheral (unit).

**[SWS\_Spi\_00359]** ⌈ The type Spi\_HWUnitType specifies the identification (ID) for

**[SWS\_Spi\_00169]** ⌈ The type Spi\_HWUnitType is used for specifying the identifi-

*Description* Specifies the identification (ID) for a sequence of jobs.

(ID) for a Job.⌋ ()

**[SWS\_Spi\_00380]**⌈

<span id="page-41-0"></span>**8.2.9 Spi\_SequenceType**

*Kind* Type

*Derived from* uint8

*Available via* Spi.h

for a sequence of jobs.⌋ ()

<span id="page-41-1"></span>**8.2.10 Spi\_HWUnitType [SWS\_Spi\_00381]**⌈

*Kind* Type

*Derived from* uint8

*Available via* Spi.h

⌋()

*Name* Spi\_HWUnitType

<span id="page-41-2"></span>**8.2.11 Spi\_AsyncModeType**

*Name* Spi\_AsyncModeType

**[SWS\_Spi\_00382]**⌈

*Kind* Enumeration

fication (ID) for a sequence of jobs.⌋ ()

a SPI Hardware microcontroller peripheral (unit).⌋ ()

cation (ID) for a SPI Hardware microcontroller peripheral (unit).⌋ ()

⌋()

*Name* Spi\_SequenceType

MODE interrupts related to SPI busses handled asynchronously are

The asynchronous mechanism is ensured by interrupt, so interrupts related to SPI busses handled asynchronously are

disabled.

enabled.

**[SWS\_Spi\_00360]** ⌈ The type Spi\_AsyncModeType specifies the asynchronous mechanism mode for SPI buses handled asynchronously in LEVEL 2 and obtained

**[SWS\_Spi\_00170]** ⌈ The type Spi\_AsyncModeType is used for specifying the asynchronous mechanism mode for SPI busses handled asynchronously in LEVEL

**[SWS\_Spi\_00150]** ⌈ The type Spi\_AsyncModeType is made available or not depending on the pre-compile time parameter: SpiLevelDelivered. This is only rel-

<span id="page-42-2"></span>**[SWS\_Spi\_00361]** ⌈ If API Spi\_SetAsyncMode function is called by the parameter value SPI\_POLLING\_MODE then asynchronous mechanism is ensured by polling.

**[SWS\_Spi\_00362]** ⌈ If API Spi\_SetAsyncMode function is called by the parameter value SPI\_INTERRUPT\_MODE asynchronous mechanism is ensured by interrupt,

So interrupts related to SPI buses handled asynchronously are disabled.⌋ ()

so interrupts related to SPI buses handled asynchronously are enabled.⌋ ()

void Spi\_Init (

)

*Description* Specifies the asynchronous mechanism mode for SPI busses handled

--

SPI\_

MODE

by the API Spi\_SetAsyncMode.⌋ ()

*Available* 

⌋()

2.⌋ ()

*via* Spi.h

evant for LEVEL 2.⌋ ()

<span id="page-42-0"></span>**8.3 Function definitions**

*Service Name* Spi\_Init

*Service ID [hex]* 0x00

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

<span id="page-42-1"></span>**8.3.1 Spi\_Init**

*Syntax*

**[SWS\_Spi\_00175]**⌈

INTERRUPT\_

asynchronously in LEVEL 2.

43 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

const Spi\_ConfigType\* ConfigPtr

44 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

Std\_ReturnType Spi\_DeInit (

*Parameters (in)* ConfigPtr Pointer to configuration set

**[SWS\_Spi\_00298]** ⌈ The operation Spi\_Init is Non Re-entrant.⌋ ()

**[SWS\_Spi\_00299]** ⌈ The function Spi\_Init provides the service for SPI initializati-

**[SWS\_Spi\_00013]** ⌈ The function Spi\_Init shall initialize all SPI relevant regis-

**[SWS\_Spi\_00015]** ⌈ After the module initialization using the function Spi\_Init, the

ters with the values of the structure referenced by the parameter Config-

SPI Handler/Driver shall set its state to SPI\_IDLE, the Sequences result to SPI\_SEQ\_OK and the jobs result to SPI\_JOB\_OK.⌋ (SRS\_BSW\_00406,

**[SWS\_Spi\_00151]** ⌈ For LEVEL 2 (see chapter [7.2.5](#page-30-0) and SPI103), the function Spi\_Init shall set the SPI Handler/Driver asynchronous mechanism mode to SPI\_POLLING\_MODE by default. Interrupts related to SPI busses shall be disa-

A re-initialization of a SPI Handler/Driver by executing the Spi\_Init() function requires

Parameters of the function Spi\_Init shall be checked as it is explained in section

Ptr.⌋ (SRS\_BSW\_00405, SRS\_BSW\_00101, SRS\_SPAL\_12057,

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Spi.h

⌋()

on.⌋ ()

bled.⌋ ()

SRS\_SPAL\_12125)

[API parameter checking](#page-33-4)

<span id="page-43-0"></span>**8.3.2 Spi\_DeInit**

**[SWS\_Spi\_00176]**⌈

*Syntax*

*Service Name* Spi\_DeInit

 void )

SRS\_BSW\_00101, SRS\_SPAL\_12057)

a de-initialization before by executing a Spi\_DeInit().

*Description* Service for SPI initialization.

E\_OK: de-initialisation command has been accepted E\_NOT\_OK: de-initialisation command has not been

45 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

The SPI Handler/Driver shall have been initialized before the function Spi\_DeInit

*Service ID [hex]* 0x01

*Parameters (in)* None

*(inout)* None

*Parameters (out)* None

*Available via* Spi.h

*Return value* Std\_Return-

of this function shall be E\_OK.⌋ ()

Type

*Description* Service for SPI de-initialization.

value of this function shall be E\_NOT\_OK.⌋ ()

into the same state such as Power On Reset.⌋ ()

Spi\_DeInit, the SPI Handler/Driver shall set its state to SPI\_UNINIT.⌋ (SRS\_BSW\_00336, SRS\_SPAL\_12163)

SPI Handler/Driver is SPI\_BUSY.⌋ ()

is called, otherwise see [\[SWS\\_Spi\\_00046\]](#page-34-1).

accepted

**[SWS\_Spi\_00300]** ⌈ The operation Std\_ReturnType Spi\_DeInit( ) is Non Re-

**[SWS\_Spi\_00301]** ⌈ When the API Spi\_DeInit has been accepted the return value

**[SWS\_Spi\_00302]** ⌈ When the API Spi\_DeInit has not been accepted the return

**[SWS\_Spi\_00252]** ⌈ In case of the SPI Handler/Driver state is not SPI\_BUSY, the deInitialization function shall put all already initialized microcontroller SPI peripherals

**[SWS\_Spi\_00253]** ⌈ The function call Spi\_DeInit shall be rejected if the status of

**[SWS\_Spi\_00303]** ⌈ The function Spi\_DeInit provides the service for SPI de-

**[SWS\_Spi\_00021]** ⌈ The function Spi\_DeInit shall de-initialize SPI Handler/Driver.⌋ (SRS\_BSW\_00336, SRS\_SPAL\_12163, SRS\_SPAL\_12064)

**[SWS\_Spi\_00022]** ⌈ After the module de-initialization using the function

*Parameters* 

⌋()

entrant.⌋ ()

initialization.⌋ ()

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

46 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

<span id="page-45-0"></span>**8.3.3 Spi\_WriteIB**

**[SWS\_Spi\_00177]**⌈

*[hex]* 0x02

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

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

*Service Name* Spi\_WriteIB

)

Std\_ReturnType Spi\_WriteIB ( Spi\_ChannelType Channel,

Channel Channel ID.

DataBuffer

Ptr

Std\_- Return-Type

by parameter.

function returns the value E\_OK.⌋ ()

the function returns the value E\_NOT\_OK.⌋ ()

const Spi\_DataBufferType\* DataBufferPtr

value of this channel will be used instead.

E\_OK: write command has been accepted

*Description* Service for writing one or more data to an IB SPI Handler/Driver Channel specified

**[SWS\_Spi\_00305]** ⌈ When the API Spi\_WriteIB command has been accepted the

**[SWS\_Spi\_00306]** ⌈ When the API Spi\_WriteIB command has not been accepted

**[SWS\_Spi\_00307]** ⌈ The function Spi\_WriteIB provides the service for writing one or more data to an IB SPI Handler/Driver Channel by the respective parameter.⌋ ()

**[SWS\_Spi\_00304]** ⌈ The operation Spi\_WriteIB is Re-entrant.⌋ ()

E\_NOT\_OK: write command has not been accepted

Pointer to source data buffer. If this pointer is null, it is assumed that the data to be transmitted is not relevant and the default transmit

47 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

accepted

E\_OK: Transmission command has been accepted E\_NOT\_OK: Transmission command has not been

**[SWS\_Spi\_00018]** ⌈ The function Spi\_WriteIB shall write one or more data to an

**[SWS\_Spi\_00024]** ⌈ The function Spi\_WriteIB shall take over the given parame-

ters, and save the pointed data to the internal buffer defined with the function

**[SWS\_Spi\_00023]** ⌈ If the given parameter "DataBufferPtr" is null, the function Spi\_WriteIB shall assume that the data to be transmitted is not relevant and the

**[SWS\_Spi\_00137]** ⌈ The function Spi\_WriteIB shall be pre-compile time configurable by the parameter SpiChannelBuffersAllowed. This function is only rele-

Parameters of the function Spi\_WriteIB shall be checked as it is explained in sec-

The SPI Handler/Driver shall have been initialized before the function Spi\_WriteIB

Std\_ReturnType Spi\_AsyncTransmit (

Spi\_SequenceType Sequence

IB SPI Handler/Driver Channel specified by the respective parame-

default transmit value of the given channel shall be used instead.⌋ ()

ter.⌋ (SRS\_Spi\_12101, SRS\_Spi\_12153)

Spi\_Init.⌋ ()

vant for Channels with IB.⌋ ()

tion [API parameter checking.](#page-33-4)

<span id="page-46-0"></span>**8.3.4 Spi\_AsyncTransmit**

*Service Name* Spi\_AsyncTransmit

)

*Parameters (in)* Sequence Sequence ID.

Type

*Description* Service to transmit data on the SPI bus.

**[SWS\_Spi\_00178]**⌈

*Service ID [hex]* 0x03

*(inout)* None

*Parameters (out)* None

*Available via* Spi.h

*Return value* Std\_Return-

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

is called, otherwise see [\[SWS\\_Spi\\_00046\]](#page-34-1).

48 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

**[SWS\_Spi\_00308]** ⌈ The operation Std\_ReturnType Spi\_AsyncTransmit(

**[SWS\_Spi\_00309]** ⌈ When the API Spi\_AsyncTransmit command has been ac-

**[SWS\_Spi\_00310]** ⌈ When the API Spi\_AsyncTransmit command has not been ac-

**[SWS\_Spi\_00311]** ⌈ The function Spi\_AsyncTransmit provides service to transmit

**[SWS\_Spi\_00020]** ⌈ The function Spi\_AsyncTransmit shall take over the given parameter, initiate a transmission, set the SPI Handler/Driver status to SPI\_BUSY, set the sequence result to SPI\_SEQ\_PENDING and return. ⌋ (SRS\_Spi\_12099,

**[SWS\_Spi\_00194]** ⌈ When the function Spi\_AsyncTransmit is called, shall take over the given parameter and set the Job status to SPI\_JOB\_QUEUED, which can be ob-

**[SWS\_Spi\_00157]** ⌈ When the function Spi\_AsyncTransmit is called, the SPI Handler/Driver shall handle the Job results. Result shall be SPI\_JOB\_PENDING when

**[SWS\_Spi\_00292]** ⌈ When the function Spi\_AsyncTransmit is called, the SPI Handler/Driver shall handle the Job results. Result shall be SPI\_JOB\_OK when the

**[SWS\_Spi\_00293]** ⌈ When the function Spi\_AsyncTransmit is called, the SPI Handler/Driver shall handle the Job results. Result shall be SPI\_JOB\_FAILED when the

**[SWS\_Spi\_00081]** ⌈ When the function Spi\_AsyncTransmit is called and the requested Sequence is already in state SPI\_SEQ\_PENDING, the SPI Handler/Driver shall not take in account this new request and this function shall return with value

**[SWS\_Spi\_00266]** ⌈ When the function Spi\_AsyncTransmit is called and the requested Sequence is already in state SPI\_SEQ\_PENDING the SPI Handler/Driver shall report the SPI\_E\_SEQ\_PENDING error according to [SWS\_BSW\_00042] and

Spi\_SequenceType Sequence ) is Re-entrant.⌋ ()

cepted the function shall return the value E\_OK.⌋ ()

data on the SPI bus.⌋ ()

SRS\_Spi\_12101, SRS\_Spi\_12103)

the transmission of Jobs is started.⌋ ()

transmission of Jobs is success.⌋ ()

transmission of Jobs is failed.⌋ ()

E\_NOT\_OK, in this case.⌋ ()

[SWS\_BSW\_00045].⌋ ()

cepted the function shall return the value E\_NOT\_OK.⌋ ()

tained by calling the API service Spi\_GetJobResult.⌋ ()

⌋()

49 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

**[SWS\_Spi\_00086]** ⌈ When the function Spi\_AsyncTransmit is called and the re-

SPI\_SEQ\_PENDING, the SPI Handler/Driver shall not take into account this new request and this function shall return the value E\_NOT\_OK. In this case and according to [SWS\_BSW\_00042] and [SWS\_BSW\_00045], the SPI Handler/Driver shall report

<span id="page-48-1"></span>**[SWS\_Spi\_00035]** ⌈ When the function Spi\_AsyncTransmit is used with EB and the source data pointer has been provided as NULL using the Spi\_SetupEB method, the default transmit data configured for each channel shall be transmitted. (See also

<span id="page-48-2"></span>**[SWS\_Spi\_00036]** ⌈ When the function Spi\_AsyncTransmit is used with EB and the destination data pointer has been provided as NULL using the Spi\_SetupEB

**[SWS\_Spi\_00055]** ⌈ When the function Spi\_AsyncTransmit is used for a Sequence with linked Jobs, the function shall transmit from the first Job up to the last

**[SWS\_Spi\_00057]** ⌈ At the end of a sequence transmission initiated by the function Spi\_AsyncTransmit and if configured, the SPI Handler/Driver shall invoke the sequence notification call-back function after the last Job end notification if this one is

**[SWS\_Spi\_00133]** ⌈ The function Spi\_AsyncTransmit is pre-compile time selectable by the configuration parameter SpiLevelDelivered. This function is only

**[SWS\_Spi\_00173]** ⌈ The SPI Handler/Driver's environment shall call the function Spi\_AsyncTransmit after a function call of Spi\_SetupEB for EB Channels or a

Parameters of the function Spi\_AsyncTransmit shall be checked as explained in

function call of Spi\_WriteIB for IB Channels but before the function call

The SPI Handler/Driver shall have been initialized before the function Spi\_AsyncTransmit is called otherwise see [\[SWS\\_Spi\\_00046\]](#page-34-1).

quested Sequence shares Jobs with another sequence that is in the state

[\[SWS\\_SPI\\_00028\]](#page-51-0))⌋ (SRS\_Spi\_12200, SRS\_Spi\_12201)

also configured.⌋ (SRS\_SPAL\_00157, SRS\_Spi\_12108)

method, the SPI Handler/Driver shall ignore receiving data (See also

the SPI\_E\_SEQ\_PENDING error.⌋ ()

Job in the sequence.⌋ (SRS\_Spi\_12181)

relevant for LEVEL 1 and LEVEL 2.⌋ ()

section [API parameter checking](#page-33-4)

[\[SWS\\_Spi\\_00030\]](#page-51-1))⌋ ()

Spi\_ReadIB.⌋ ()

<span id="page-48-0"></span>**8.3.5 Spi\_ReadIB**

**[SWS\_Spi\_00179]**⌈

*Service Name* Spi\_ReadIB

*Syntax* Std\_ReturnType Spi\_ReadIB (

E\_NOT\_OK: read command has not been accepted

50 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

**[SWS\_Spi\_00138]** ⌈ The function Spi\_ReadIB is pre-compile time configurable by the parameter SpiChannelBuffersAllowed. This function is only relevant for

Spi\_ChannelType Channel,

)

*Parameters (in)* Channel Channel ID.

*Service ID [hex]* 0x04

*(inout)* None

*Available via* Spi.h

has been accepted.⌋ ()

parameter.⌋ ()

nel.⌋ ()

Channels with IB.⌋ ()

command has not been accepted.⌋ ()

parameter.⌋ (SRS\_Spi\_12099, SRS\_Spi\_12152)

*Parameters* 

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Reentrancy* Reentrant

Spi\_DataBufferType\* DataBufferPointer

*(out)* DataBufferPointer Pointer to destination data buffer in RAM

*Return value* Std\_ReturnType E\_OK: read command has been accepted

Driver Channel specified by parameter.

**[SWS\_Spi\_00312]** ⌈ The operation Spi\_ReadIB is Re-entrant.⌋ ()

*Description* Service for reading synchronously one or more data from an IB SPI Handler/

**[SWS\_Spi\_00313]** ⌈ The function Spi\_ReadIB return values E\_OK: read command

**[SWS\_Spi\_00315]** ⌈ The function Spi\_ReadIB provides the service for reading synchronously one or more data from an IB SPI Handler/Driver Channel specified by

**[SWS\_Spi\_00016]** ⌈ The function Spi\_ReadIB shall read synchronously one or more data from an IB SPI Handler/Driver Channel specified by the respective

**[SWS\_Spi\_00027]** ⌈ The SPI Handler/Driver's environment shall call the function Spi\_ReadIB after a Transmit method call to have relevant data within IB Chan-

**[SWS\_Spi\_00314]** ⌈ The function Spi\_ReadIB return values E\_NOT\_OK: read

51 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

Parameters of the function Spi\_ReadIB shall be checked as it is explained in sec-

The SPI Handler/Driver shall have been initialized before the function Spi\_ReadIB

const Spi\_DataBufferType\* SrcDataBufferPtr,

Length (number of data elements) of the data to be transmitted from SrcDataBufferPtr and/or received from DesDataBufferPtr Min.: 1 Max.:

Max of data specified at configuration for this channel

E\_NOT\_OK: Setup command has not been accepted

E\_OK: Setup command has been accepted

*Description* Service to setup the buffers and the length of data for the EB SPI Handler/Driver

**[SWS\_Spi\_00316]** ⌈ The operation Spi\_SetupEB is Re-entrant.⌋ ()

Spi\_DataBufferType\* DesDataBufferPtr,

tion [API parameter checking.](#page-33-4)

<span id="page-50-0"></span>**8.3.6 Spi\_SetupEB**

**[SWS\_Spi\_00180]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters (inout)*

*Parameters* 

*Return value*

⌋()

*(out)* None

*Available via* Spi.h

*(in)*

*[hex]* 0x05

*Service Name* Spi\_SetupEB

)

SrcData

Length

DesData

Std\_- Return-Type

Channel specified.

*Sync/Async* Synchronous

*Reentrancy* Reentrant

is called otherwise see [\[SWS\\_Spi\\_00046\]](#page-34-1).

Std\_ReturnType Spi\_SetupEB ( Spi\_ChannelType Channel,

Spi\_NumberOfDataType Length

BufferPtr Pointer to source data buffer.

BufferPtr Pointer to destination data buffer in RAM.

Channel Channel ID.

52 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

**[SWS\_Spi\_00317]** ⌈ Return values of the function Spi\_SetupEB are E\_OK: Setup command has been accepted and E\_NOT\_OK: Setup command has not been ac-

**[SWS\_Spi\_00318]** ⌈ The function Spi\_SetupEB provides the service to setup the buffers and the length of data for the EB SPI Handler/Driver Channel specified.⌋ ()

**[SWS\_Spi\_00058]** ⌈ The function Spi\_SetupEB shall set up the buffers and the length of data for the specific EB SPI Handler/Driver Channel.⌋ (SRS\_Spi\_12103)

**[SWS\_Spi\_00067]** ⌈ The function Spi\_SetupEB shall update the buffer pointers

As these attributes are persistent, they will be used for all succeeding calls to a

<span id="page-51-0"></span>**[SWS\_Spi\_00028]** ⌈ When the SPI Handler/Driver's environment is calling the function Spi\_SetupEB with the parameter SrcDataBufferPtr being a Null pointer, the function shall transmit the default transmit value configured for the channel after a

<span id="page-51-1"></span>**[SWS\_Spi\_00030]** ⌈ When the function Spi\_SetupEB is called with the parameter DesDataBufferPtr being a Null pointer, the SPI Handler/Driver shall ignore the received data after a Transmit method is requested.(See also [\[SWS\\_Spi\\_00036\]](#page-48-2))⌋ ()

**[SWS\_Spi\_00037]** ⌈ The SPI Handler/Driver's environment shall call the

Handler/Driver's environment calls a Transmit method on them.⌋ ()

Spi\_SetupEB function once for each Channel with EB declared before the SPI

**[SWS\_Spi\_00139]** ⌈ The function Spi\_SetupEB is pre-compile time configurable by the parameter SpiChannelBuffersAllowed. This function is only relevant for

Parameters of the function Spi\_SetupEB shall be checked as it is explained in sec-

and length attributes of the specified Channel with the provided val-

Transmit method is requested. (See also [\[SWS\\_Spi\\_00035\]](#page-48-1))⌋ ()

cepted.⌋ ()

ues.⌋ (SRS\_Spi\_12103)

Channels with EB.⌋ ()

tion [API parameter checking.](#page-33-4)

Transmit method (for the specified Channel).

53 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

The SPI Handler/Driver shall have been initialized before the function Spi\_SetupEB

Spi\_StatusType Spi\_GetStatus (

*Return value* Spi\_StatusType Spi\_StatusType

**[SWS\_Spi\_00319]** ⌈ The operation Spi\_GetStatus is Re-entrant.⌋ ()

**[SWS\_Spi\_00320]** ⌈ The function Spi\_GetStatus returns the SPI Handler/Driver

**[SWS\_Spi\_00025]** ⌈ The function Spi\_GetStatus shall return the SPI Handler/Driver software module status.⌋ (SRS\_SPAL\_12064, SRS\_Spi\_12104)

Spi\_JobResultType Spi\_GetJobResult (

Spi\_JobType Job

*Description* Service returns the SPI Handler/Driver software module status.

is called otherwise see [\[SWS\\_Spi\\_00046\]](#page-34-1).

 void )

*Service Name* Spi\_GetStatus

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service ID [hex]* 0x06

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Spi.h

software module status.⌋ ()

<span id="page-52-1"></span>**8.3.8 Spi\_GetJobResult**

*Service ID [hex]* 0x07

*Sync/Async* Synchronous

*Service Name* Spi\_GetJobResult

)

**[SWS\_Spi\_00182]**⌈

*Syntax*

<span id="page-52-0"></span>**8.3.7 Spi\_GetStatus**

**[SWS\_Spi\_00181]**⌈

*Syntax*

⌋()

54 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

Spi\_SeqResultType Spi\_GetSequenceResult (

*Parameters (in)* Job Job ID. An invalid job ID will return an undefined result.

*Description* This service returns the last transmission result of the specified Job.

**[SWS\_Spi\_00321]** ⌈ The operation Spi\_GetJobResult is Re-entrant.⌋ ()

**[SWS\_Spi\_00322]** ⌈ The function Spi\_GetJobResult service returns the last trans-

**[SWS\_Spi\_00026]** ⌈ The function Spi\_GetJobResult shall return the last trans-

**[SWS\_Spi\_00038]** ⌈ The SPI Handler/Driver's environment shall call the function Spi\_GetJobResult to inquire whether the Job transmission has succeeded

NOTE: Every new transmit job that has been accepted by the SPI Handler/Driver overwrites the previous job result with SPI\_JOB\_QUEUED or SPI\_JOB\_PENDING.

Parameters of the function Spi\_GetJobResult shall be checked as it is explained

mission result of the specified Job. ⌋ (SRS\_SPAL\_00157, SRS\_Spi\_12104)

(SPI\_JOB\_OK) or failed (SPI\_JOB\_FAILED).⌋ (SRS\_SPAL\_00157)

If SPI Handler/Driver has not been initialized before the function Spi\_GetJobResult is called, the return value is undefined.

Spi\_SequenceType Sequence

*Reentrancy* Reentrant

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Spi.h

mission result of the specified Job.⌋ ()

in section [API parameter checking.](#page-33-4)

<span id="page-53-0"></span>**8.3.9 Spi\_GetSequenceResult**

*Service Name* Spi\_GetSequenceResult

)

**[SWS\_Spi\_00183]**⌈

*Service ID [hex]* 0x08

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

⌋()

*Return value* Spi\_JobResultType Spi\_JobResultType

55 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

*Parameters (in)* Sequence Sequence ID. An invalid sequence ID will return an undefined result.

*Description* This service returns the last transmission result of the specified Sequence.

**[SWS\_Spi\_00323]** ⌈ The operation Spi\_GetSequenceResult is Re-entrant.⌋ ()

**[SWS\_Spi\_00324]** ⌈ The function Spi\_GetSequenceResult shall return the last

**[SWS\_Spi\_00042]** ⌈ The SPI Handler/Driver's environment shall call the function Spi\_GetSequenceResult to inquire whether the full Sequence transmission has succeeded (SPI\_SEQ\_OK) or failed (SPI\_SEQ\_FAILED).⌋ (SRS\_SPAL\_00157,

- Every new transmit sequence that has been accepted by the SPI Han-

Parameters of the function Spi\_GetSequenceResult shall be checked as it is ex-

- If the SPI Handler/Driver has not been initialized before the function Spi\_GetSequenceResult is called, the return value is undefined.

void Spi\_GetVersionInfo (

Std\_VersionInfoType\* versioninfo

dler/Driver overwrites the previous sequence result with SPI\_SEQ\_PENDING.

transmission result of the specified Sequence.⌋ ( SRS\_SPAL\_00157,

Type Spi\_SeqResultType

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Available via* Spi.h

SRS\_Spi\_12104)

SRS\_Spi\_12170)

plained in section [API parameter checking.](#page-33-4)

<span id="page-54-0"></span>**8.3.10 Spi\_GetVersionInfo**

*Service Name* Spi\_GetVersionInfo

)

**[SWS\_Spi\_00184]**⌈

*Service ID [hex]* 0x09

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

Note:

*Return value* Spi\_SeqResult-

56 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

**[SWS\_Spi\_00328]** ⌈ Return value of the function Spi\_SyncTransmit is E\_OK: when

E\_OK: Transmission command has been accepted E\_NOT\_OK: Transmission command has not been

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_Spi\_00371]** ⌈ If Det is enabled, the parameter versioninfo shall be checked for being NULL. The error SPI\_E\_PARAM\_POINTER shall be reported in case the

Std\_ReturnType Spi\_SyncTransmit (

accepted

**[SWS\_Spi\_00327]** ⌈ The operation Spi\_SyncTransmit is Re-entrant.⌋ ()

Spi\_SequenceType Sequence

*Description* This service returns the version information of this module.

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* Spi.h

value is a NULL pointer.⌋ ()

<span id="page-55-0"></span>**8.3.11 Spi\_SyncTransmit**

*Service Name* Spi\_SyncTransmit

)

*Parameters (in)* Sequence Sequence ID.

Type

*Description* Service to transmit data on the SPI bus

Transmission command has been accepted.⌋ ()

**[SWS\_Spi\_00185]**⌈

*Service ID [hex]* 0x0a

*(inout)* None

*Parameters (out)* None

*Available via* Spi.h

*Return value* Std\_Return-

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

⌋()

⌋()

57 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

**[SWS\_Spi\_00329]** ⌈ Return value of the function Spi\_SyncTransmit is E\_NOT\_OK:

**[SWS\_Spi\_00330]** ⌈ The function Spi\_SyncTransmit provides the service to trans-

**[SWS\_Spi\_00134]** ⌈ When the function Spi\_SyncTransmit is called, shall take over the given parameter and set the SPI Handler/Driver status to SPI\_BUSY can be obtained calling the API service SPI\_GetStatus.⌋ (SRS\_Spi\_12152, SRS\_Spi\_12153,

**[SWS\_Spi\_00285]** ⌈ When the function Spi\_SyncTransmit is called, shall take over the given parameter and set the Sequence status to SPI\_SEQ\_PENDING can be

**[SWS\_Spi\_00286]** ⌈ When the function Spi\_SyncTransmit is called, shall take over the given parameter and set the Job status to SPI\_JOB\_PENDING can be obtained

**[SWS\_Spi\_00135]** ⌈ When the function Spi\_SyncTransmit is called while a sequence is on transmission and SPI\_SUPPORT\_CONCURRENT\_SYNC\_TRANSMIT is

dler/Driver shall not take into account this new transmission request and the function shall return the value E\_NOT\_OK (see [\[SWS\\_Spi\\_00114\]](#page-26-1)). In this case, the SPI Han-

disabled or another sequence is on transmission on same bus, the SPI Han-

**[SWS\_Spi\_00136]** ⌈ The function Spi\_SyncTransmit is pre-compile time selectable by the configuration parameter SpiLevelDelivered. This function is only

Parameters of the function Spi\_SyncTransmit shall be checked as it is explained

Spi\_StatusType Spi\_GetHWUnitStatus (

Spi\_HWUnitType HWUnit

dler/Driver shall report the SPI\_E\_SEQ\_IN\_PROCESS error according to

[SWS\_BSW\_00042] and [SWS\_BSW\_00045].⌋ (SRS\_Spi\_12093)

When Transmission command has not been accepted.⌋ ()

obtained calling the API service Spi\_GetSequenceResult.⌋ ()

calling the API service Spi\_GetJobResult.⌋ ()

relevant for LEVEL 0 and LEVEL 2.⌋ ()

in section [API parameter checking](#page-33-4)

*Service Name* Spi\_GetHWUnitStatus

)

<span id="page-56-0"></span>**8.3.12 Spi\_GetHWUnitStatus**

**[SWS\_Spi\_00186]**⌈

*Service ID [hex]* 0x0b

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

mit data on the SPI bus.⌋ ()

SRS\_Spi\_12154)

58 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

*Parameters (in)* HWUnit SPI Hardware microcontroller peripheral (unit) ID.

*Description* This service returns the status of the specified SPI Hardware microcontroller

**[SWS\_Spi\_00331]** ⌈ The operation Spi\_GetHWUnitStatus is Re-entrant.⌋ ()

of the specified SPI Hardware microcontroller peripheral.⌋ ()

the specified SPI Hardware microcontroller peripheral.⌋ ()

plained in section [API parameter checking.](#page-33-4)

)

**[SWS\_Spi\_00332]** ⌈ The function Spi\_GetHWUnitStatus service returns the status

**[SWS\_Spi\_00141]** ⌈ The function Spi\_GetHWUnitStatus shall return the status of

**[SWS\_Spi\_00287]** ⌈ The SPI Handler/Driver's environment shall call this function to inquire whether the specified SPI Hardware microcontroller peripheral is SPI\_IDLE or

**[SWS\_Spi\_00142]** ⌈ The function Spi\_GetHWUnitStatus is pre-compile time

Parameters of the function Spi\_GetHWUnitStatus shall be checked as it is ex-

configurable On / Off by the configuration parameter SpiHwStatusApi.⌋ ()

If SPI Handler/Driver has not been initialized before the function Spi\_GetHWUnitStatus is called, the return value is undefined.

void Spi\_Cancel (

Spi\_SequenceType Sequence

*Parameters* 

⌋()

*(inout)* None

*Parameters (out)* None

*Available via* Spi.h

SPI\_BUSY.⌋ ()

<span id="page-57-0"></span>**8.3.13 Spi\_Cancel**

**[SWS\_Spi\_00187]**⌈

*Syntax*

*Service Name* Spi\_Cancel

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*Service ID [hex]* 0x0c

*Return value* Spi\_StatusType Spi\_StatusType

peripheral.

59 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

Std\_ReturnType Spi\_SetAsyncMode (

Spi\_AsyncModeType Mode

*Parameters (in)* Sequence Sequence ID.

*Description* Service cancels the specified on-going sequence transmission.

**[SWS\_Spi\_00334]** ⌈ The function Spi\_Cancel service cancels the specified on-

sequence transmission without cancelling any Job transmission and set the se-

**[SWS\_Spi\_00144]** ⌈ The function Spi\_Cancel shall cancel the specified on-going

With other words, the Spi\_Cancel function stops a Sequence transmission after a (possible) on transmission Job ended and before a (potential) next Job transmission

**[SWS\_Spi\_00145]** ⌈ When the sequence is cancelled by the function Spi\_Cancel and if configured, the SPI Handler/Driver shall call the sequence notification call-back

**[SWS\_Spi\_00146]** ⌈ The function Spi\_Cancel is pre-compile time configurable On

The SPI Handler/Driver is not responsible on external devices damages or undefined state due to cancelling a sequence transmission. It is up to the SPI Handler/Driver's

**[SWS\_Spi\_00333]** ⌈ The operation Spi\_Cancel is Re-entrant.⌋ ()

function instead of starting a potential next job belonging to it.⌋ ()

/ Off by the configuration parameter SpiCancelApi.⌋ ()

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Spi.h

going sequence transmission.⌋ ()

quence result to SPI\_SEQ\_CANCELLED.⌋ ()

environment to be aware to what it is doing!

<span id="page-58-0"></span>**8.3.14 Spi\_SetAsyncMode**

*Service Name* Spi\_SetAsyncMode

)

**[SWS\_Spi\_00188]**⌈

*Service ID [hex]* 0x0d

*Sync/Async* Synchronous

*Syntax*

⌋()

starts.

E\_NOT\_OK: setting command has not been accepted

60 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

*Reentrancy* Non Reentrant

*(inout)* None

*Parameters (out)* None

*Available via* Spi.h

ting command has been done.⌋ ()

behave asynchronously.⌋ ()

relevant for LEVEL 2.⌋ ()

<span id="page-59-0"></span>**8.4 Callback notifications**

function shall return the value E\_OK.⌋ ()

*Parameters* 

⌋()

*Parameters (in)* Mode New mode required.

asynchronously.

*Return value* Std\_ReturnType E\_OK: Setting command has been done

*Description* Service to set the asynchronous mechanism mode for SPI busses handled

**[SWS\_Spi\_00335]** ⌈ The operation Spi\_SetAsyncMode is Non Re-entrant.⌋ ()

**[SWS\_Spi\_00337]** ⌈ Return value of the function Spi\_SetAsyncMode is

nous mechanism mode for SPI buses handled asynchronously.⌋ ()

type as it is. The function shall return the value E\_NOT\_OK.⌋ ()

E\_NOT\_OK: setting command has not been accepted.⌋ ()

**[SWS\_Spi\_00336]** ⌈ Return value of the function Spi\_SetAsyncMode is E\_OK: Set-

**[SWS\_Spi\_00338]** ⌈ The function Spi\_SetAsyncMode service to set the asynchro-

**[SWS\_Spi\_00152]** ⌈ The function Spi\_SetAsyncMode according to the given parameter shall set the asynchronous mechanism mode for SPI channels configured to

**[SWS\_Spi\_00171]** ⌈ If the function Spi\_SetAsyncMode is called while the SPI Handler/Driver status is SPI\_BUSY and an asynchronous transmission is in progress, the SPI Handler/Driver shall not change the AsyncModeType and keep the mode

**[SWS\_Spi\_00172]** ⌈ If Spi\_SetAsyncMode is called while a synchronous transmission is in progress, the SPI Handler/Driver shall set the AsyncModeType according to parameter 'Mode', even if the SPI Handler/Driver status is SPI\_BUSY. The

**[SWS\_Spi\_00154]** ⌈ The function Spi\_SetAsyncMode is pre-compile time selectable by the configuration parameter SpiLevelDelivered. This function is only

61 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

Det\_Report- Det.h Service to report runtime errors. If a callout has been configured

This chapter lists all functions provided by the SPI module to lower layer modules.

<span id="page-60-0"></span>**8.5 Scheduled functions**

by the Basic Software Module Scheduler.

<span id="page-60-1"></span>**8.5.1 Spi\_MainFunction\_Handling**

*Service ID [hex]* 0x10

*Available via* SchM\_Spi.h

*Description* --

<span id="page-60-2"></span>**8.6 Expected Interfaces**

<span id="page-60-3"></span>**8.6.1 Mandatory Interfaces**

**[SWS\_Spi\_00389]**⌈ **[]**⌈

*API Function Header* 

*Service Name* Spi\_MainFunction\_Handling

 void )

*File Description*

**[SWS\_Spi\_00189]**⌈

*Syntax*

⌋()

ules.

ty.

The SPI Handler/Driver module belongs to the lowest layer of AUTOSAR Software Architecture hence this module specification has not identified any callback functions.

This chapter lists all functions provided by the SPI Handler/Driver and called directly

The SPI Handler/Driver module requires a scheduled function for the management of the asynchronous mode managed with polling (see [SWS\\_Spi\\_00361\)](#page-42-2). The specified

void Spi\_MainFunction\_Handling (

This function shall polls the SPI interrupts linked to HW Units allocated to the transmission of SPI sequences to enable the evolution of transmission state machine.

This chapter lists all functions that the SPI Handler/Driver requires from other mod-

The SPI Handler/Driver module requires some interfaces to fulfill its core functionali-

functions below exemplify how to implement them if they are needed.

62 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

**[SWS\_Spi\_00048]** ⌈ The callback notifications Spi\_JobEndNotification and

Spi\_SeqEndNotification shall have no parameters and no return val-

ue.⌋ (SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00369)

RuntimeError then this callout shall be called.

*File Description*

the return value.

Error Det.h Service to report development errors.

quired to provide the routines in the expected manner.⌋ ()

ta structure (Spi\_ConfigType).⌋ (SRS\_SPAL\_12056)

This chapter defines all interfaces which are required to fulfill an optional functionality

In this chapter all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The name of these interfaces is not

**[SWS\_Spi\_00075]** ⌈ The SPI Handler/Driver shall use the callback routines Spi\_JobEndNotification to inform other software modules about certain states or

**[SWS\_Spi\_00264]** ⌈ The SPI Handler/Driver shall use the callback routines Spi\_SeqEndNotification to inform other software modules about certain states or

**[SWS\_Spi\_00265]** ⌈ For implement the call back function other modules are re-

**[SWS\_Spi\_00044]** ⌈ The SPI Handler/Driver's implementer must implement the callback notifications Spi\_JobEndNotification and Spi\_SeqEndNotification as function pointers defined within the initialization da-

Called by SW-Cs or BSW modules to report monitor status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely ignore

⌋()⌋ ()

<span id="page-61-0"></span>**8.6.2 Optional Interfaces**

of SPI Handler/Driver module.

<span id="page-61-1"></span>**8.6.3 Configurable interfaces**

fixed because they are configurable.

state changes.⌋ (SRS\_SPAL\_00157)

**[SWS\_Spi\_00339]**⌈

Dem\_Set-

Det\_Report-

⌋()

*API Function Header* 

EventStatus Dem.h

state changes.⌋ ()

**[SWS\_Spi\_00054]** ⌈ If a callback notification is configured as null pointer, no

**[SWS\_Spi\_00085]** ⌈ It is allowed to use the following API calls within the SPI

callback shall be executed.⌋ (SRS\_SPAL\_12056)

All other SPI Handler/Driver API calls are not allowed.⌋ ()

void (\*Spi\_JobEndNotification) (

callback notifications: Spi\_ReadIB Spi\_WriteIB Spi\_SetupEB Spi\_GetJobResult

Spi\_Cancel

**[SWS\_Spi\_00192]**⌈

*Syntax*

*Parameters* 

⌋()

tion.

 Spi\_GetSequenceResult Spi\_GetHWUnitStatus

**8.6.3.1 Spi\_JobEndNotification**

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Spi\_Externals.h

*Service Name* (\*Spi\_JobEndNotification)

 void )

has been finished.

end of a Job transmission.⌋ (SRS\_SPAL\_00157)

63 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

Note: This routine might be called on interrupt level, depending on the calling func-

<span id="page-62-0"></span>**[SWS\_Spi\_00071]** ⌈ If the SpiJobEndNotification is configured (i.e. not a null pointer), the SPI Handler/Driver shall call the configured callback notification at the

*Description* Callback routine provided by the user for each Job to notify the caller that a job

**[SWS\_Spi\_00340]** ⌈ The operation SpiJobEndNotification is Re-entrant.⌋ ()

64 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

*Description* Callback routine provided by the user for each Sequence to notify the caller that a

<span id="page-63-0"></span>**[SWS\_Spi\_00073]** ⌈ If the SpiSeqEndNotification is configured (i.e. not a null pointer), the SPI Handler/Driver shall call the configured callback notification at the

Note: This routine might be called on interrupt level, depending on the calling func-

**[SWS\_Spi\_00341]** ⌈ The operation SpiSeqEndNotification is Re-entrant.⌋ ()

**8.6.3.2 Spi\_SeqEndNotification**

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Parameters (in)* None

*(inout)* None

*(out)* None

*Return value* None

*Available via* Spi\_Externals.h

*Parameters* 

*Parameters* 

⌋()

tion.

*Service Name* (\*Spi\_SeqEndNotification)

 void )

void (\*Spi\_SeqEndNotification) (

sequence has been finished.

end of a Sequence transmission.⌋ (SRS\_SPAL\_00157)

**[SWS\_Spi\_00193]**⌈

*Syntax*

«module» Spi

The following sequence diagram shows an example of an Init / DeInit calls for a run-

65 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

<span id="page-64-0"></span>**9 Sequence diagrams**

Spi\_Init()

Spi\_Init(const Spi\_ConfigType\*)

<span id="page-64-1"></span>**9.1 Initialization**

Spi User

<span id="page-64-2"></span>**9.2 Modes transitions**

ning mode transition.

Description:

«module» Spi

Spi User

Spi\_GetStatus(Spi\_StatusType)

Spi\_Init()

Spi\_Init(const Spi\_ConfigType\*)

Spi\_GetStatus=SPI\_BUSY()

Spi\_GetStatus(Spi\_StatusType)

Spi\_GetStatus=SPI\_IDLE()

Spi\_DeInit(Std\_ReturnType)

Spi\_DeInit()

Spi\_Init()

Spi\_Init(const Spi\_ConfigType\*)

<span id="page-65-0"></span>**9.3 Write/AsyncTransmit/Read (IB)**

is just reading or writing respectively.

<span id="page-65-1"></span>**9.3.1 One Channel, one Job then one Sequence**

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

66 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

The following sequence diagram shows an example of Spi\_WriteIB / Spi\_AsyncTransmit / Spi\_ReadIB calls for a Sequence transmission with only one Job composed of only one Channel. Write or Read step could be skipped when Job

*Sequence Job Channel* ID0 ID1 ID2

Example: Channel ID 2 belongs to Job ID 1 which belongs to Sequence ID 0

AUTOSAR CP R19-11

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

Spi\_AsyncTransmit()

<Spi\_Job1EndNotification>()

<Spi\_Job1EndNotification>()

<Spi\_Seq0EndNotification>()

<Spi\_Seq0EndNotification>()

Spi\_ReadIB()

Spi\_ReadIB(Std\_ReturnType, Spi\_ChannelType,

Spi\_DataBufferType\*\*)

Spi\_WriteIB()

Spi\_AsyncTransmit(Std\_ReturnType,

Spi\_SequenceType)

Spi\_ChannelType, const Spi\_DataBufferType\*)

Spi\_WriteIB(Std\_ReturnType,

67 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

AUTOSAR CP R19-11

Write to the Channel is done synchronously. You pass the Channel ID and the buffer.

Transmission is performing asynchronously. The SPI Handler/Driver records the sequence and

Transmission processing (writing to SPI bus) is done asynchronously according to the sequence requested and the prioritization mechanism. This case is not a Sequence of linked Jobs so the SPI Handler/Driver becomes idle at the end of the

When a Job transmission ends, if it is configured, the "End Job Notification" of the Job process is

When the Sequence transmission ends, if it is configured, the "End Seq Notification" of the

The received data will be allocated in the configured receive buffers, and can be read using

the read function for IB Channels.

68 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

Spi\_ReadIB(Std\_ReturnType, Spi\_ChannelType,

Spi\_ReadIB()

<Spi\_Seq0EndNotification>()

<Spi\_Seq0EndNotification>()

<Spi\_Job1EndNotification>()

<Spi\_Job1EndNotification>()

Spi\_DataBufferType\*\*)

<span id="page-67-0"></span>**9.3.2 Many Channels, one Job then one Sequence**

just reading or writing respectively.

Spi\_WriteIB(Std\_ReturnType,

Spi\_ChannelType, const Spi\_DataBufferType\*)

Spi\_SequenceType)

Spi\_WriteIB(Std\_ReturnType,

User1: Spi User User2: Spi User

The following sequence diagram shows an example of Spi\_WriteIB / Spi\_AsyncTransmit / Spi\_ReadIB calls for a Sequence transmission with only one Job composed of many Channels. Write or Read steps could be skipped when Job is

Example: Channels ID 2 & 3 belong to Job ID 1 which belongs to Sequence ID 0

Spi\_WriteIB()

Spi\_AsyncTransmit()

Spi\_ChannelType, const Spi\_DataBufferType\*)

Spi\_WriteIB()

Spi\_AsyncTransmit(Std\_ReturnType,

*Sequence Job Channel* ID0 ID1 ID2

> «module» Spi

Seq0.Job1()

AUTOSAR CP R19-11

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

69 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

<span id="page-68-0"></span>**9.3.3 Many Channels, many Jobs and one Sequence**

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

70 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

User1: Spi User User2: Spi User «module»

Spi\_WriteIB(Std\_ReturnType,

Spi\_WriteIB(Std\_ReturnType,

Spi\_WriteIB()

Spi\_AsyncTransmit(Std\_ReturnType,

Spi\_WriteIB()

<Spi\_Job1EndNotification>()

<Spi\_Job1EndNotification>()

Spi\_ReadIB(Std\_ReturnType, Spi\_ChannelType,

Spi\_DataBufferType\*\*)

Spi\_AsyncTransmit()

Spi\_ReadIB()

<Spi\_Seq0EndNotification>()

<Spi\_Seq0EndNotification>()

Seq0.Job1()

Seq0.Job2()

Spi\_SequenceType)

Spi\_ChannelType, const Spi\_DataBufferType\*)

Spi\_WriteIB()

Spi\_WriteIB()

Spi\_ChannelType, const Spi\_DataBufferType\*)

loop Channel:=5...10

opt If channel needed

loop Channel:=1...3

opt If channel needed

Spi\_WriteIB(Std\_ReturnType,

Spi\_WriteIB(Std\_ReturnType,

Spi\_ChannelType, const Spi\_DataBufferType\*)

Spi\_ChannelType, const Spi\_DataBufferType\*)

71 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

<span id="page-70-0"></span>**9.3.4 Many Channels, many Jobs and many Sequences**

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

72 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

Seq1.Job0()

Seq0.Job2()

Seq0.Job1 (part2)

Seq0.Job1 (part1)

<Spi\_Seq0EndNotification>()

<Spi\_Seq0EndNotification>()

Spi\_ReadIB()

Spi\_ReadIB()

Spi\_ReadIB(Spi\_ChannelType, Spi\_DataType\*):

Spi\_ReadIB(Std\_ReturnType, Spi\_ChannelType,

Std\_ReturnType

<Spi\_Seq1EndNotification>()

<Spi\_Seq1EndNotification>()

<Spi\_Job1EndNotification>()

<Spi\_Job1EndNotification>()

Spi\_AsyncTransmit()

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

Spi\_AsyncTransmit(Std\_ReturnType,

Spi\_SequenceType)

Spi\_WriteIB()

Spi\_WriteIB()

Spi\_SequenceType)

Spi\_AsyncTransmit(Std\_ReturnType,

Spi\_AsyncTransmit()

Description: Transmission is performing asynchronously. The SPI Handler/Driver records the sequence

loop Channel:=12...13

opt If channel needed

and returns.

Description:

Description: When the Sequence transmission ends, if it is configured, the "End Seq Notification" of the Sequence process is called.

When a Job transmission ends, if it is configured, the "End Job

Spi\_DataBufferType\*\*)

Notification" of the Job process is called.

73 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

<span id="page-72-0"></span>**9.4 Setup/AsyncTransmit (EB)**

SRS\_Spi\_12201)

SRS\_Spi\_12202)

<span id="page-72-1"></span>**9.4.1 Variable Number of Data / Constant Number of Data**

<span id="page-72-2"></span>**9.4.2 One Channel, one Job then one Sequence**

be skipped when Job is just reading or writing respectively.

**[SWS\_Spi\_00077]** ⌈ To transmit a variable number of data, it is mandatory to call the Spi\_SetupEB function to store new parameters within SPI Handler/Driver before each Spi\_AsyncTransmit function call.⌋ (SRS\_Spi\_12198, SRS\_Spi\_12200,

**[SWS\_Spi\_00078]** ⌈ To transmit a constant number of data, it is only mandatory to call the Spi\_SetupEB function to store parameters within SPI Handler/Driver before the first Spi\_AsyncTransmit function call.⌋ (SRS\_Spi\_12253, SRS\_Spi\_12262,

The following sequence diagram shows an example of Spi\_SetupEB / Spi\_AsyncTransmit calls for a Sequence transmission with only one Job composed of only one Channel. Write or Read accesses are "User Dependant" and could

Example: Channel ID 2 belongs to Job ID 1 which belongs to Sequence ID 0

*Sequence Job Channel* ID0 ID1 ID2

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

74 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

<Spi\_Seq0EndNotification>()

<Spi\_Seq0EndNotification>()

<Spi\_Job1EndNotification>()

<Spi\_Job1EndNotification>()

Spi\_AsyncTransmit()

Spi\_SetupEB()

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

Spi\_SequenceType)

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Spi\_AsyncTransmit(Std\_ReturnType,

AUTOSAR CP R19-11

Setup a Channel; initialize buffer pointers and length synchronously. Parameters are saved.

Transmission is performing asynchronously. The SPI Handler/Driver records the sequence and

Transmission processing (writing to SPI bus) is done asynchronously according to the sequence requested and the prioritization mechanism. This case is not a Sequence of linked Jobs so the SPI Handler/Driver becomes idle at the end of the

When a Job transmission ends, if it is configured, the "End Job Notification" of the Job process is

When the Sequence transmission ends, if it is configured, the "End Seq Notification" of the

75 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

<span id="page-74-0"></span>**9.4.3 Many Channels, one Job then one Sequence**

be skipped when Job is just reading or writing respectively.

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Spi\_SequenceType)

Spi\_SetupEB()

Spi\_AsyncTransmit(Std\_ReturnType,

User1: Spi User User2: Spi User

The following sequence diagram shows an example of Spi\_SetupEB / Spi\_AsyncTransmit calls for a Sequence transmission with only one Job composed of many Channels. Write or Read accesses are "User Dependant" and could

Example: Channels ID 2 & 3 belong to Job ID 1 which belongs to Sequence ID 0

Spi\_SetupEB()

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

<Spi\_Job1EndNotification>()

<Spi\_Job1EndNotification>()

<Spi\_Seq0EndNotification>()

<Spi\_Seq0EndNotification>()

Spi\_AsyncTransmit()

*Sequence Job Channel* ID0 ID1 ID2

> «module» Spi

Seq0.Job1()

AUTOSAR CP R19-11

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

76 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

<span id="page-75-0"></span>**9.4.4 Many Channels, many Jobs and one Sequence**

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

77 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

<Spi\_Seq0EndNotification>()

Spi\_AsyncTransmit()

Seq0.Job2()

Seq0.Job1()

<Spi\_Seq0EndNotification>()

<Spi\_Job1EndNotification>()

<Spi\_Job1EndNotification>()

Spi\_SetupEB()

Spi\_SetupEB()

Spi\_AsyncTransmit(Std\_ReturnType,

Spi\_SequenceType)

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const Spi\_DataBufferType\*, Spi\_DataBufferType\*\*,

Spi\_NumberOfDataType)

User1: Spi User User2: Spi User «module»

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

Spi\_SetupEB()

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

Spi\_SetupEB()

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Description: When a Job transmission ends, if it is configured, the "End Job Notification" of the Job process is called.

loop Channel:=5...10

opt If channel needed

loop Channel:=1...3 opt If channel needed

78 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

<span id="page-77-0"></span>**9.4.5 Many Channels, many Jobs and many Sequences**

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

79 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

Seq0.Job2()

Seq1.Job0()

Seq0.Job1 (part1)

Seq0.Job1 (part2)

<Spi\_Seq0EndNotification>()

<Spi\_Seq0EndNotification>()

<Spi\_Job1EndNotification>()

<Spi\_Job1EndNotification>()

Spi\_AsyncTransmit()

Spi\_AsyncTransmit()

<Spi\_Seq1EndNotification>()

<Spi\_Seq1EndNotification>()

Spi\_SetupEB()

Spi\_AsyncTransmit(Std\_ReturnType,

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Spi\_SequenceType)

User1: Spi User User2: Spi User «module»

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

Spi\_AsyncTransmit(Std\_ReturnType,

Spi\_SequenceType)

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Spi\_SetupEB()

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

Spi\_SetupEB()

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType) Spi\_SetupEB()

loop Channel:=5...10

opt If channel needed

loop Channel:=12...13 opt If channel needed

80 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

<span id="page-79-0"></span>**9.5 Mixed Jobs Transmission**

**Sequence**

tively.

tion and the priority requirement inside Sequences.

Channels, the appropriate methods shall be called.

<span id="page-79-1"></span>**9.6 LEVEL 0 SyncTransmit diagrams**

All kind of mixed Jobs transmission is possible according to the Channels configura-

The user knows which Channels are in use. Then, according to the types of these

The following sequence diagram shows an example of Spi\_WriteIB / Spi\_SyncTransmit / Spi\_ReadIB calls for a Sequence transmission of linked Jobs. Write or Read steps could be skipped when Jobs are just reading or writing respec-

Example: Channels ID 0 to 3 belong to Job ID 1 (higher priority), Channels ID 4 to 10 belong to Job ID 2 (Lower priority). These Jobs belong to the same Sequence ID 0

*Sequence Job Channel Name Priority* ID0 ID1 High ID0…ID3

ID2 Low ID4…ID10

<span id="page-79-2"></span>**9.6.1 Write/SyncTransmit/Read (IB): Many Channels, many Jobs and one** 

Spi

81 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

Spi\_ReadIB()

The following sequence diagram shows an example of Spi\_SetupEB / Spi\_SyncTransmit calls for a Sequence transmission of linked Jobs. Write or Read accesses are "User Dependant" and could be skipped when Job is just read-

Example: Channels ID 0 to 3 belong to Job ID 1 (higher priority), Channels ID 4 to 10 belong to Job ID 2 (Lower priority). These Jobs belong to the same Sequence ID 0

*Sequence Job Channel* ID0 ID1 ID0…ID3

Spi\_SyncTransmit()

Spi\_WriteIB()

Spi\_WriteIB()

Spi\_ReadIB(Std\_ReturnType, Spi\_ChannelType, Spi\_DataBufferType\*\*)

<span id="page-80-0"></span>**9.6.2 Setup/SyncTransmit (EB): Many Channels, many Jobs and one** 

User1: Spi User User2: Spi User «module»

loop Channel:=5...10

opt If channel needed

loop Channel:=1...3

opt If channel needed

**Sequence**

ing or writing respectively.

Spi\_WriteIB(Std\_ReturnType,

Spi\_WriteIB(Std\_ReturnType,

Spi\_ChannelType, const Spi\_DataBufferType\*)

Spi\_SequenceType)

Spi\_WriteIB()

Spi\_WriteIB()

Spi\_ChannelType, const Spi\_DataBufferType\*)

Spi\_ChannelType, const Spi\_DataBufferType\*)

Spi\_SyncTransmit(Std\_ReturnType,

Spi\_ChannelType, const Spi\_DataBufferType\*)

Spi\_WriteIB(Std\_ReturnType,

Spi\_WriteIB(Std\_ReturnType,

AUTOSAR CP R19-11

Write to a Channel is done synchronously. You pass the Channel ID and the buffer. In this case, Channels are not within the same Job.

Transmission is performing synchronously. The SPI Handler/Driver transmits the complete Sequence and it returns. At the end of Sequence transmission, the SPI Handler/Driver becomes idle.

The received data, if there are, will be allocated in the configured receive buffers, and can be read using the read function for IB

Channels.

Seq0.Job2()

ID2 ID4…ID10

Seq0.Job1()

Spi

82 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

User1: Spi User User2: Spi User «module»

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

Spi\_SyncTransmit(Std\_ReturnType,

Spi\_SyncTransmit()

Spi\_SetupEB()

Spi\_SetupEB()

Spi\_SetupEB()

Spi\_SequenceType)

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

Spi\_SetupEB(Std\_ReturnType, Spi\_ChannelType, const

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Spi\_DataBufferType\*, Spi\_DataBufferType\*\*, Spi\_NumberOfDataType)

Spi\_SetupEB()

loop Channel:=5...10

opt If channel needed

loop Channel:=1...3

opt If channel needed

AUTOSAR CP R19-11

Setup a Channel; initialize buffer pointers and length synchronously. Parameters are saved. In this case, Channels are not within the same Job.

Description:

Seq0.Job2()

Seq0.Job1()

such as.

The received data, if there are, will be directly stored in EB Channel receive buffer and can be used

Transmission is performing synchronously. The SPI Handler/Driver transmits the complete Sequence and it returns. At the end of Sequence transmission, the SPI Handler/Driver becomes idle.

83 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

<span id="page-82-0"></span>**10 Configuration specification**

<span id="page-82-2"></span>**10.2Containers and configuration parameters**

pings which are not supported by the implementation. ⌋ ()

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_Spi\_00103 :** 

*Module Name Spi*

*Post-Build Variant Support* true

SpiDemEventParameterRefs 0..1

<span id="page-82-4"></span>**10.2.2 SpiDemEventParameterRefs** *SWS Item* **ECUC\_Spi\_00240 :** 

*SWS Item* **ECUC\_Spi\_00241 :** 

*Name* SPI\_E\_HARDWARE\_ERROR

*Parent Container* Spi

*Configuration Parameters* 

*Description* 

*Container Name* SpiDemEventParameterRefs

*Included Containers* 

implementation specific parameters can be added if necessary.

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed meanings of the parameters are described in Chapter [7](#page-20-0) and Chapter [8.](#page-35-0) Further hardware /

[SWS\_Spi\_00390] ⌈ The SPI module shall reject configurations with partition map-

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

<span id="page-82-1"></span>**10.1How to read this chapter**

*SWS\_BSWGeneral.*

<span id="page-82-3"></span>**10.2.1 Spi**

84 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Parent Container* SpiDemEventParameterRefs

*Multiplicity* 0..1

*plicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Container Name* SpiGeneral

*Parent Container* Spi

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Spi\_00225 :** 

*SWS Item* **ECUC\_Spi\_00226 :** 

*Type* EcucBooleanParamDef

*Name* SpiCancelApi *Parent Container* SpiGeneral

*Scope / Dependency* scope: local

*Parent Container* SpiGeneral

*Multiplicity* 1

*Range* 0 .. 2 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Spi\_00227 :**  *Name* SpiChannelBuffersAllowed

*Type* EcucIntegerParamDef

*Post-Build Variant Multi-*

*Multiplicity Configuration* 

*No Included Containers* 

<span id="page-83-0"></span>**10.2.3 SpiGeneral**

*Class* 

*Description* Reference to configured DEM event to report "Hardware failure". If the

*Pre-compile time* X All Variants

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X All Variants

*Description* General configuration settings for SPI-Handler

*Description* Switches the Spi\_Cancel function ON or OFF.

*Value Configuration Class Pre-compile time* X All Variants

delivered.

*Value Configuration Class Pre-compile time* X All Variants

IB = 0; EB = 1; IB/EB = 2;

*Link time* -- *Post-build time* --

*Description* Selects the SPI Handler/Driver Channel Buffers usage allowed and

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

reference is not configured the error shall not be reported.

85 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

*Description* Selects the SPI Handler/Driver level of scalable functionality that is

available and delivered.

*SWS Item* **ECUC\_Spi\_00228 :**  *Name* SpiDevErrorDetect

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

It is only

*Link time* -- *Post-build time* --

*Description* Switches the Spi\_GetHWUnitStatus function ON or OFF.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Switches the Interruptible Sequences handling functionality ON or OFF.

dependency: This parameter depends on SPI\_LEVEL\_DELIVERED value.

used for SPI\_LEVEL\_DELIVERED configured to 1 or 2.

*Description* Switches the development error detection and notification on or off.

 true: detection and notification is enabled. false: detection and notification is disabled.

*Parent Container* SpiGeneral

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Parent Container* SpiGeneral

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Spi\_00231 :**  *Name* SpiLevelDelivered *Parent Container* SpiGeneral

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 0 .. 2 *Default value* --

*SWS Item* **ECUC\_Spi\_00230 :**  *Name* SpiInterruptibleSeqAllowed

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Spi\_00229 :**  *Name* SpiHwStatusApi *Parent Container* SpiGeneral

*Type* EcucBooleanParamDef

Spi\_MainFunction\_Handling in seconds. The parameter is not used by the

86 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

*Post-Build Variant Value* false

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

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Spi\_00244 :**  *Name* SpiEcucPartitionRef

*SWS Item* **ECUC\_Spi\_00237 :** 

*Type* EcucBooleanParamDef

*Name* SpiSupportConcurrentSyncTransmit

*plicity* false *Post-Build Variant Value* false

*SWS Item* **ECUC\_Spi\_00242 :**  *Name* SpiMainFunctionPeriod

*Type* EcucFloatParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter defines the cycle time of the function

*Link time* -- *Post-build time* --

driver it self, but it is used by upper layer.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

quences shall be configurable.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Switches the Spi\_GetVersionInfo function ON or OFF.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Specifies whether concurrent Spi\_SyncTransmit() calls for different se-

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Maps the SPI driver to zero or multiple ECUC partitions to make the driver API available in the according partition.

*Pre-compile time* X All Variants

*Description* Maps the SPI kernel to zero or one ECUC partitions to assign the driver

ECUC partitions where the SPI driver is mapped to.

*Pre-compile time* X All Variants

**[SWS\_Spi\_CONSTR\_00001]** ⌈The ECUC partitions referenced by Spi-KernelEcucPartitionRef shall be a subset of the ECUC partitions referenced by

**[SWS\_Spi\_CONSTR\_00003]** ⌈If SpiEcucPartitionRef references one or more ECUC partitions, SpiKernelEcucPartitionRef shall have a multiplicity of one and reference

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Description* All data needed to configure one SPI-sequence

kernel to a certain core. The ECUC partition referenced is a subset of the

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

87 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

*Parent Container* SpiGeneral

*Scope / Dependency* scope: ECU

*Parent Container* SpiGeneral

*Scope / Dependency* scope: ECU

one of these ECUC partitions as well.⌋()

*SWS Item* **ECUC\_Spi\_00106 :**  *Container Name* SpiSequence *Parent Container* SpiDriver

*SWS Item* **ECUC\_Spi\_00222 :**

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*No Included Containers* 

SpiEcucPartitionRef.⌋()

<span id="page-86-0"></span>**10.2.4 SpiSequence**

*Configuration Parameters* 

*SWS Item* **ECUC\_Spi\_00245 :**  *Name* SpiKernelEcucPartitionRef

*Type* Reference to [ EcucPartition ]

*Type* Reference to [ EcucPartition ]

*Multiplicity* 0..\*

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*Class* 

88 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

*Description* A sequence references several jobs, which are executed during a commu-

*Name* SpiInterruptibleSequence

*Type* EcucBooleanParamDef

one.

to be

configured as ON.

*Description* This parameter is a reference to a notification function.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* SPI Sequence ID, used as parameter in SPI API functions.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

nication sequence

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* This parameter allows or not this Sequence to be suspended by another

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: This SPI\_INTERRUPTIBLE\_SEQ\_ALLOWED parameter as

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Parent Container* SpiSequence

*Scope / Dependency* scope: local

*Parent Container* SpiSequence

*Scope / Dependency* scope: local

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Spi\_00221 :**  *Name* SpiJobAssignment *Parent Container* SpiSequence

*SWS Item* **ECUC\_Spi\_00224 :**  *Name* SpiSequenceId *Parent Container* SpiSequence

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Class* 

*SWS Item* **ECUC\_Spi\_00223 :**  *Name* SpiSeqEndNotification

*Type* EcucFunctionNameDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

89 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

*Multiplicity* 1..\*

*Scope / Dependency* scope: local

*Container Name* SpiChannel *Parent Container* SpiDriver

*Name* SpiChannelId *Parent Container* SpiChannel

*SWS Item* **ECUC\_Spi\_00104 :** 

*SWS Item* **ECUC\_Spi\_00200 :** 

*Description* All data needed to configure one SPI-channel

*Value Configuration Class Pre-compile time* X All Variants

*Range* EB External Buffer

*Description* SPI Channel ID, used as parameter in SPI API functions.

*Link time* -- *Post-build time* --

IB Internal Buffer

dependency: SPI\_CHANNEL\_BUFFERS\_ALLOWED

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*No Included Containers* 

<span id="page-88-0"></span>**10.2.5 SpiChannel**

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Spi\_00201 :**  *Name* SpiChannelType *Parent Container* SpiChannel

*Multiplicity* 1

*Post-Build Variant Value* true

*Value Configuration Class* 

*Scope / Depend-*

*ency* 

*Description* Buffer usage with EB/IB channel.

scope: local

*SWS Item* **ECUC\_Spi\_00202 :**  *Name* SpiDataWidth

*Type* EcucEnumerationParamDef

*Class* 

*Type* Reference to [ SpiJob ]

90 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

*Description* This parameter contains the maximum number of data buffers in case of IB

*Parent Container* SpiChannel

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Spi\_00205 :**  *Name* SpiIbNBuffers *Parent Container* SpiChannel

*SWS Item* **ECUC\_Spi\_00204 :**  *Name* SpiEbMaxLength *Parent Container* SpiChannel

*Type* EcucIntegerParamDef

*Class* 

*SWS Item* **ECUC\_Spi\_00203 :**  *Name* SpiDefaultData *Parent Container* SpiChannel

*Type* EcucIntegerParamDef *Range* 0 .. 4294967295

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Range* 1 .. 32 *Default value* -- *Post-Build Variant Value* true

*Description* This parameter is the width of a transmitted data unit.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* The default data to be transmitted when (for internal buffer or external

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

as EB for this Channel.

ured as 1 or 2.

*Description* This parameter contains the maximum size (number of data elements) of data buffers in case of EB Channels and only.

Spi\_SetupEB (for external buffer) is NULL.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

buffer) the pointer passed to Spi\_WriteIB (for internal buffer) or to

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: The SPI\_CHANNEL\_TYPE parameter has to be configured

The SPI\_CHANNEL\_BUFFERS\_ALLOWED parameter has to be config-

91 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Channels and only.

*Description* This parameter defines the first starting bit for transmission.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

rameter has to be configured as 0 or 2.

*Range* LSB Transmission starts with the Least

*Description* References to SPI channels and their order within the Job.

*Description* This parameter specifies the order of Channels within the Job.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: The SPI\_CHANNEL\_TYPE parameter has to be configured as IB for this Channel. The SPI\_CHANNEL\_BUFFERS\_ALLOWED pa-

Significant Bit first

cant Bit first

MSB Transmission starts with the Most Signifi-

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Spi\_00206 :**  *Name* SpiTransferStart *Parent Container* SpiChannel

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Spi\_00233 :**  *Container Name* SpiChannelList

*SWS Item* **ECUC\_Spi\_00234 :**  *Name* SpiChannelIndex *Parent Container* SpiChannelList

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Post-Build Variant Value* true

*Value Configuration Class* 

*Scope / Dependen-*

*No Included Containers* 

<span id="page-90-0"></span>**10.2.6 SpiChannelList**

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* SpiJob

*cy* 

*Type* EcucIntegerParamDef

92 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*SWS Item* **ECUC\_Spi\_00215 :**  *Name* SpiChannelAssignment

*Description* A job reference to a SPI channel.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

All data needed to configure one SPI-Job, amongst others the connection between the internal SPI unit and the special settings for an external de-

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Type* Reference to [ SpiChannel ]

*Parent Container* SpiChannelList

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

<span id="page-91-0"></span>**10.2.7 SpiJob**

*Description* 

*Class* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Container Name* SpiJob *Parent Container* SpiDriver

*Parent Container* SpiJob

*Scope / Dependency* scope: local

*Name* SpiJobId *Parent Container* SpiJob

*Range* 0 .. 65535

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Spi\_00219 :** 

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*SWS Item* **ECUC\_Spi\_00105 :** 

*SWS Item* **ECUC\_Spi\_00218 :**  *Name* SpiJobEndNotification

*Type* EcucFunctionNameDef

vice is done.

*Description* This parameter is a reference to a notification function.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* SPI Job ID, used as parameter in SPI API functions.

*Value Configuration Class Pre-compile time* X All Variants

93 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* -- *Post-build time* --

*Description* Priority set accordingly to SPI093: 0, lowest, 3, highest priority

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* -- *Post-build time* --

SpiChannelList 1..\* References to SPI channels and their order within the Job.

*Description* The communication settings of an external device. Closely linked to Spi-

*Description* This parameter is the communication baudrate - This parameter allows

from Hz up to MHz.

using a range of values, from the point of view of configuration tools,

*Description* Reference to the external device used by this job

*Value Configuration Class Pre-compile time* X All Variants

*Type* Reference to [ SpiExternalDevice ]

*Container Name Multiplicity Scope / Dependency*

Job.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Scope / Dependency* scope: local

*Multiplicity* 1

*Range* 0 .. 3 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* SpiJob

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Spi\_00207 :**  *Container Name* SpiExternalDevice

*SWS Item* **ECUC\_Spi\_00208 :** 

*Type* EcucFloatParamDef

*Name* SpiBaudrate *Parent Container* SpiExternalDevice

*Multiplicity* 1

*Included Containers* 

<span id="page-92-0"></span>**10.2.8 SpiExternalDevice**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* [0 .. INF]

*Parent Container* SpiDriver

*SWS Item* **ECUC\_Spi\_00216 :**  *Name* SpiDeviceAssignment

*SWS Item* **ECUC\_Spi\_00220 :**  *Name* SpiJobPriority *Parent Container* SpiJob

*Type* EcucIntegerParamDef

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* This parameter is the symbolic name to identify the Chip Select (CS) allo-

*Type* EcucStringParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

cated to this Job.

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter defines the active polarity of Chip Select.

general purpose IO by Spi driver.

LOW --

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

specifies if the chip select is handled automatically by Peripheral HW engine or via

CS\_VIA\_PERIPHERAL\_ENGINE chip select is handled automatically

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME

driver.

by Peripheral HW engine.

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Spi\_00210 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Spi\_00239 :**  *Name* SpiCsSelection *Parent Container* SpiExternalDevice

*Type* EcucEnumerationParamDef

*Default value* CS\_VIA\_PERIPHERAL\_ENGINE

*Range* HIGH --

*Name* SpiCsPolarity *Parent Container* SpiExternalDevice

*Multiplicity* 1

*Post-Build Variant Value* true

*Value Configuration Class* 

*Scope / Dependen-*

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true

*Multiplicity Configuration Class* 

*cy* 

*Multiplicity* 1

*Default value* - *maxLength* - *minLength* - *regularExpression* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Spi\_00209 :**  *Name* SpiCsIdentifier *Parent Container* SpiExternalDevice

94 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

*Description* When the Chip select handling is enabled (see SpiEnableCs), then this parameter

*Range* CS\_VIA\_GPIO chip select handled via gpio by Spi

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

parameter is enabled then parameter SpiCsSelection further details the

*Description* This parameter enables or not the Chip Select handling functions. If this

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class* 

*Scope / Depend-*

*Multiplicity* 1

*Post-Build Variant Value* true

*Value Configuration Class* 

*Scope / Dependen-*

*cy* 

scope: local

*Type* EcucEnumerationParamDef

<span id="page-94-0"></span>scope: local

*SWS Item* **ECUC\_Spi\_00212 :** 

*Type* EcucBooleanParamDef

*Name* SpiEnableCs *Parent Container* SpiExternalDevice

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Spi\_00217 :** 

*Parent Container* SpiExternalDevice

*Type* EcucEnumerationParamDef

scope: local

*Range* CSIB0 --

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Name* SpiHwUnit

*Multiplicity* 1

*Post-Build Variant Value* true

*Value Configuration Class* 

*Scope / Dependen-*

*cy* 

*SWS Item* **ECUC\_Spi\_00211 :**  *Name* SpiDataShiftEdge *Parent Container* SpiExternalDevice

dependency: SpiEnableCs

*Description* This parameter defines the SPI data shift edge.

TRAILING --

type of chip selection.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This parameter is the symbolic name to identify the HW SPI Hardware microcontroller peripheral allocated to this Job.

> CSIB1 -- CSIB2 -- CSIB3 --

*Range* LEADING --

*ency* 

95 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

96 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

*SWS Item* **ECUC\_Spi\_00213 :**  *Name* SpiShiftClockIdleLevel *Parent Container* SpiExternalDevice

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Spi\_00214 :**  *Name* SpiTimeClk2Cs *Parent Container* SpiExternalDevice

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Spi\_00246 :**  *Name* SpiDeviceEcucPartitionRef

*Parent Container* SpiExternalDevice

*Type* Reference to [ EcucPartition ]

*Multiplicity* 1

*Post-Build Variant Value* true

*Value Configuration Class* 

*Scope / Dependen-*

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 0..\*

*Scope / Dependency* scope: ECU

*Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*No Included Containers* 

*Class* 

*Range* [0 .. 1E-4]

*Scope / Dependency* scope: local

*cy* 

*Description* This parameter defines the SPI shift clock idle level.

LOW --

this by the generator-tools

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Maps an SPI external device to zero or multiple ECUC partitions to limit

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Timing between clock and chip select (in seconds) - This parameter allows

to use a range of values from 0 up to 0.0001 seconds.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

The real configuration-value used in software BSW-SPI is calculated out of

the access to this external device. The ECUC partitions referenced are a

subset of the ECUC partitions where the SPI driver is mapped to.

*Range* HIGH --

97 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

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

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

and reference one or several of these ECUC partitions as well. ⌋()

the AUTOSAR Spi module.

SpiEcucPartitionRef.⌋()

<span id="page-96-0"></span>**10.2.9 SpiDriver**

*Configuration Parameters* 

*Multiplicity* 0..1

*Class* 

*Class* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Name* SpiMaxJob *Parent Container* SpiDriver

*Range* 0 .. 65535

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*SWS Item* **ECUC\_Spi\_00198 :** 

*Type* EcucIntegerParamDef

*Description* Total number of Jobs configured.

*SWS Item* **ECUC\_Spi\_00091 :** 

*SWS Item* **ECUC\_Spi\_00197 :**  *Name* SpiMaxChannel *Parent Container* SpiDriver

*Type* EcucIntegerParamDef

*Container Name* SpiDriver *Parent Container* Spi

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

tings for an external device is done.

(units/busses) available and handled by this SPI Handler/Driver module.

All data needed to configure one SPI-Job, amongst others the connection between the internal SPI unit and the special set-

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

SpiChannel 1..\* All data needed to configure one SPI-channel

SpiSequence 1..\* All data needed to configure one SPI-sequence

*Description* Container holding all SPI specific published information parameters

*Description* Number of different SPI hardware microcontroller peripherals

18446744073709551615

*Value Configuration Class Published Information* X All Variants

SpiExternalDevice 1..\* The communication settings of an external device. Closely linked to SpiJob.

98 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

*Scope / Dependency* scope: local

*Parent Container* SpiDriver

*Multiplicity* 0..1

*Class* 

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

SpiJob 1..\*

*Parent Container* Spi

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 ..

*Scope / Dependency* scope: local

*Default value* -- *Post-Build Variant Value* false

*No Included Containers* 

<span id="page-97-0"></span>**10.2.10 SpiPublishedInformation** *SWS Item* **ECUC\_Spi\_00235 :**  *Container Name* SpiPublishedInformation

*SWS Item* **ECUC\_Spi\_00236 :**  *Name* SpiMaxHwUnit

*Parent Container* SpiPublishedInformation

*Type* EcucIntegerParamDef

*Included Containers* 

*SWS Item* **ECUC\_Spi\_00199 :**  *Name* SpiMaxSequence

*Type* EcucIntegerParamDef

*Description* Total number of Sequences configured.

*Container Name Multiplicity Scope / Dependency* 

99 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

<span id="page-98-0"></span>**10.3Published information**

<span id="page-98-1"></span>**10.4Configuration concept**

the needed tools to the user.

drawn.

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral*

There is a relationship between the SPI Handler/Driver module and the modules that use it. This relationship is resolved during the configuration stage and the result of it

The user needs to provide to the SPI Handler/Driver part of the configuration to adapt it to its necessities. The SPI Handler/Driver shall take this configuration and provide

The picture shows the information flow during the configuration of the SPI Handler/Driver. It is shown only for one user, using an External EEPROM Driver as example, but this situation is common to all users of the SPI Handler/Driver. To highlight the situation where more users are affected, several overlapping documents are

influences the proper API and behaviour between those modules.

100 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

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

101 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

102 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

<span id="page-101-0"></span>**11 Not applicable requirements**

SRS\_SPAL\_12078, SRS\_SPAL\_12092, SRS\_SPAL\_12265)

**[SWS\_Spi\_00999]** ⌈ These requirements are not applicable to this specification. ⌋ (SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00312, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00334, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00347, SRS\_BSW\_00375, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00401, SRS\_BSW\_00413, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00161, SRS\_BSW\_00164, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00172, SRS\_SPAL\_12267, SRS\_SPAL\_12068, SRS\_SPAL\_12069, SRS\_SPAL\_12063, SRS\_SPAL\_12129, SRS\_SPAL\_12067, SRS\_SPAL\_12077,

103 of 105 Document ID 38: AUTOSAR\_SWS\_SPIHandlerDriver - AUTOSAR confidential -

The table shown on the next page is just an example to help future users (and/or developers) that have to configure software modules to use the SPI Handler/Driver. This table is independent of the Spi\_ConfigType structure but contains all ele-

**EEP\_WRITE\_SEQ EEP\_READ\_SEQ**

**EEP\_CMD\_CH EEP\_ADR\_CH EEP\_DATA\_CH**

ments and aggregations like Channels, Jobs and Sequences.

**EEP\_CMD\_JOB EEP\_DATA\_JOB**

<span id="page-102-0"></span>**12 Appendix** 

EB, 8 bits, 1 data to TxD, MSB First, Default value is

0x00

EB, 16 bits, 1 data to TxD, MSB First, Default value is 0x0000

EB, 8 bits, 32 data to TxD, MSB First, Default value is

0x00

EEP\_CMD\_CH 0

EEP\_ADR\_CH 1

EEP\_DATA\_CH 2

104 of 105 AUTOSAR\_SWS\_SPIHandler\_Driver - AUTOSAR confidential -

**External EEPROM Write/Read Configuration for SPI Handler/Driver**

**Symbolic Name ID Attributes Symbolic Name ID Attributes Symbolic Name ID Attributes**

EEP\_CMD\_JOB 0

EEP\_DATA\_JOB 1

EEP\_WRITE\_SEQ 0

EEP\_READ\_SEQ 1

2 (Number of Jobs), {EEP\_CMD\_JOB, EEP\_DATA\_JOB} (List of

Not Interruptible, EEP\_vidEndOfWriteSeq

1 (Number of Jobs), {EEP\_DATA\_JOB} (List of

Not Interruptible, EEP\_vidEndOfReadSeq

Jobs),

Jobs),

**Sequences Jobs Channels**

3,

nels)

2, NULL,

nels)

SPI\_BUS\_0, CS\_EEPROM, CS\_ON, CS\_LOW, CLK\_2MHz, 1 (time in µs), Polarity 180, Falling Edge,

SPI\_BUS\_0, CS\_EEPROM, CS\_ON, CS\_LOW, CLK\_2MHz, 1 (time in µs), Polarity 180, Falling Edge,

EEP\_vidEndOfStartWrJob, 1 (Number of Channels) {EEP\_CMD\_CH} (List of Chan-

3 (Number of Channels) {EEP\_CMD\_CH, EEP\_ADR\_CH, EEP\_DATA\_CH} (List of Chan-

105 of 105 AUTOSAR\_SWS\_SPIHandler\_Driver - AUTOSAR confidential -