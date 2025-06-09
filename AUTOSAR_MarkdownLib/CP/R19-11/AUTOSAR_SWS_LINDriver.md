1 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of LIN Driver

MCALMulticoreDistribution

Changed Document Status from

LIN Slave support (CONC\_634)

Replace references to LIN 2.1 by

Minor corrections / clarifications /

Minor corrections / clarifications /

Resolve inconsistency on channel

ISO 17987:2016 (with no functional

editorial changes; For details please refer to the ChangeDocumentation

 MCALMulticoreDistribution (CONC\_639) as DRAFT

(CONC\_639)

modification) Header file cleanup

editorial changes

state upon initialization

 Chapter 6 "Requirements traceability" clean up

 Reference to DET are named as "Default" Error Tracer instead of

"Development" Error Tracer

in Chapter 5 is linked to SWS\_Lin\_00048 instead of

SWS\_Lin\_00052

Dependency on Module DET listed

 Updated tracing information Removed chapter 'Variants'

Final to published

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 72

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

Replaced SWS\_Lin\_00064 with

SWS\_Lin\_00058, SWS\_Lin\_00266, SWS\_Lin\_00255, SWS\_Lin\_00256, SWS\_Lin\_00258, SWS\_Lin\_00259,

SWS\_Lin\_00034 from chapter 6.

 Import of SWS\_Lin\_184 from R3.2.2 Wake-up LIN Functionality updated

SWS\_Lin\_00109, SWS\_Lin\_00136

 Removed SWS\_Lin\_00243. Modified SWS\_Lin\_00237,

SWS\_Lin\_00268

SWS\_Lin\_00260. Updated Figure 7-1. Removed references to SWS\_Lin\_00073 and

Removed outdated

and SWS\_Lin\_00132.

Lin\_FrameCsModelType

Lin\_FrameResponseType

Removed chapter(s) on change

Specified LIN\_E\_TIMEOUT as

Shifted all types used by other

modules to Lin\_GeneralTypes.h Revised configuration container LinDemEventParamterRefs

 Lin\_FrameDlType Lin\_FramePidType

documentation

production error

Some minor updates

 Lin\_PduType Lin\_StatusType Editorial changes

 New API Lin\_WakeupInternal added. See chapter 8.3.2.5 Added the following type definition (with SWS item ID) to chapter 8:

2 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Administration

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

 Changed error reporting Improved wake-up handling Corrected call of Lin\_Init

pointer error)

"Wakeup"

chapter 12

chapter 11

Editorial Changes

extended

10

Lin\_SendFrame)

Introduce Lin\_GeneralTypes.h

Correct naming of "WakeUp" to

Further maintenance for R4.0.2: see

 Support of advanced LIN controllers (combination of Lin\_SendHeader

Integrating LIN channel initialization

Further maintenance for R4.0: see

Tables generated in Chapter 8 and

Document meta information

Small layout adaptations made

and Lin\_SendResponse to

in LIN module initialization

Legal disclaimer revised

Legal disclaimer revised

 Remove instance ID from Lin\_GetVersionInfo API

Add missing DET error code (NULL

3 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

Lin Transceiver Wake Up validation

Updated Chapter 10.2 according to

function added

Validator2

Initial release

Incorporate Feedback from

the Specification of ECU Configuration Parameters

 Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

4 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

5 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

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

8 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

<span id="page-7-0"></span>**1 Introduction and functional overview**

<span id="page-7-1"></span>AUTOSAR Basic Software module LIN driver.

**1.1 Scope**

17987 LIN functionality again.

<span id="page-7-2"></span>see chapter [2.3.](#page-10-0)⌋ (SRS\_Lin\_01547)

**1.2 Architectural overview**

hardware unit.

This specification specifies the functionality, API and the configuration of the

The base for this document is the ISO 17987 specifications [\[16\].](#page-11-3) It is assumed that the reader is familiar with this specification. This document will not describe ISO

behavior on the LIN bus. It is the intention to be able to reuse all existing LIN nodes

**[SWS\_Lin\_00063]** ⌈ It is intended to support the complete range of LIN hardware from a simple SCI/UART to a complex LIN hardware controller. Using a SW-UART implementation is out of the scope. For a closer description of the LIN hardware unit,

The LIN driver is part of the microcontroller abstraction layer (MCAL), performs the hardware access and offers a hardware independent API to the upper layer. The only

A LIN driver can support more than one channel. This means that the LIN driver can handle one or more LIN channels as long as they are belonging to the same LIN

In the example below three different LIN drivers are connected to the LIN interface.

The LIN driver applies to ISO 17987 master and slave nodes. The LIN

together with the AUTOSAR LIN implementation (i.e. the LIN driver).

upper layer, which has access to the LIN driver, is the LIN Interface.

However, one LIN driver is the most common configuration.

implementation in AUTOSAR deviates from the ISO 17987 specifications as described in this specification of LIN driver, but there will be no change in the

LIN Hardware Unit **Type C**

> (e.g.: Multi-channel LIN Controller)

> > **Transceiver IC**

**Transceiver IC**

LIN driver **Vendor C**

9 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

**Figure 10-1: Overview LIN Software Architecture Layering**

**µC**

I/O drivers

Communication Hardware Abstraction

LIN interface

("LIN Communication Stack") LIN TP

LIN driver **Vendor B**

LIN HW Unit **Type B**

(e.g.: Enhanced LIN-SCI/UART)

> **Transceiver IC**

Frame Processing

> LIN HW Unit **Type B**

(e.g.: Enhanced LIN-SCI/UART)

> **Transceiver IC**

Frame Processing

LIN HW Unit **Type A**

(e.g.: Standard SCI/UART)

> **Transceiver IC**

LIN driver **Vendor A**

Frame Processing

 LIN Scheduler (Master only)

10 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

LIN channel The LIN channel entity interlinks the ECUs of a LIN cluster physically: An ECU is

part of a LIN cluster if it contains one LIN controller that is connected to one LIN channel of the LIN cluster. An ECU is allowed to connect to a particular LIN cluster

Besides AUTOSAR terminology this document also uses terms defined in the ISO

<span id="page-9-0"></span>**2 Acronyms, abbreviations and glossary**

Acronyms, abbreviations and definitions that have a local scope for the LIN driver

and therefore are not contained in the AUTOSAR glossary must appear here.

PDU Protocol Data Unit. Consists of Identifier, data length and Data (SDU)

SDU Service Data Unit. Data that is transported inside the PDU

17987 specifications [\[16\],](#page-11-3) e.g. LIN frame, header and message.

through one channel only.

enumeration This can be in "C" programming language an enum or a #define.

LIN cluster As defined by [\[16\]:](#page-11-3) "A cluster is the LIN bus wire plus all the nodes."

<span id="page-9-1"></span>**2.1 Acronyms and abbreviations**

AUTOSAR Automotive Open System Architecture

LIN Local Interconnect Network (as defined by [\[16\]\)](#page-11-3)

*Acronym: Description:*

COM Communication ECU Electronic Control Unit

EcuM ECU Manager

<span id="page-9-5"></span><span id="page-9-4"></span>DEM Diagnostic Event Manager DET Default Error Tracer ISR Interrupt Service Routine

<span id="page-9-3"></span>MCU Micro Controller Unit OS Operating System

PLL Phase-Locked Loop RAM Random Access Memory

RX Reception

SW Software

<span id="page-9-2"></span>*Abbreviation Description:* Id Identifier

*Glossary: Description:*

**2.2 Glossary**

MCAL MicroController Abstraction Layer

PID Protected ID (as defined by [\[16\]\)](#page-11-3)

SCI Serial Communication Interface

SPAL Standard Peripheral Abstraction Layer SRS Software Requirement Specification

UART Universal Asynchronous Receiver Transmitter

SFR Special Function Register

SWS Software Specification TP Transport Layer TX Transmission

XML Extensible Markup Language

> LIN cluster B

> LIN cluster A

LIN cluster N

LIN cluster N+4

LIN cluster N+3

LIN cluster N+2

LIN cluster N+1

11 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

**Figure 2-1: LIN hardware unit classification**

RxD 1

RxD 0

RxD 1

RxD 0

TxD1 **Transceiver** 

TxD 0 **Transceiver** 

TxD 1 **Transceiver** 

TxD 0 **Transceiver** 

**IC N+4**

**IC N+3**

**IC N+2**

**IC N+1**

LIN controller A dedicated LIN hardware with a build Frame processing state machine. A

LIN frame As defined by [\[16\]:](#page-11-3) "All information is sent packed as frames; a frame consist of the

LIN header As defined by [\[16\]:](#page-11-3) "A header is the first part of a frame; it is always sent by the

may be connected to multiple LIN clusters."

The on-chip LIN hardware unit combines one or several LIN channels.

LIN node As defined by [\[16\]:](#page-11-3) "Loosely speaking, a node is an ECU. However, a single ECU

<span id="page-10-0"></span>LIN response As defined by [\[16\]:](#page-11-3) "A LIN frame consists of a header and a response. Also called a

The following figure shows a classification of different LIN hardware types connected

**...**

RxD n

RxD 1

RxD 0

**...**

**IC N**

**IC B**

**IC A**

TxD 1 **Transceiver** 

TxD 0 **Transceiver** 

TxD n **Transceiver** 

LIN controllers.

LIN frame processor

unit

LIN hardware

header and a response."

multiple LIN clusters.

Frame response."

**2.3 LIN hardware unit classification**

**µCtr** LIN Hardware Unit A

> **LIN Controller 1 LIN Controller 0**

> ... **LIN Controller n**

LIN Hardware Unit B **SCI/UART 0**

LIN Hardware Unit C **Enhanced SCI/UART 0**

**SCI/UART 1**

**Enhanced SCI/UART 1**

to multiple LIN physical channels:

master."

hardware which is capable to connect to several LIN clusters is treated as several

Frame processing implies the complete LIN frame handling. Implementation could be achieved as software emulated solution or with a dedicated LIN controller.

A LIN hardware unit may drive one or multiple LIN channels to control one or

12 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

<span id="page-11-3"></span>[16] ISO 17987:2016 (all parts), Road vehicles – Local Interconnect Network (LIN)

<span id="page-11-0"></span>**3 Related documentation**

[1] List of Basic Software Modules

[2] Layered Software Architecture

[4] Specification of Standard Types

[6] General Requirements on SPAL

<span id="page-11-5"></span>AUTOSAR\_SRS\_LIN.pdf [8] Specification of LIN Interface

<span id="page-11-6"></span>[10] Specification of MCU driver

[7] Requirements on LIN

<span id="page-11-7"></span>[5] Specification of Default Error Tracer

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_StandardTypes.pdf

AUTOSAR\_SRS\_SPALGeneral.pdf

AUTOSAR\_SWS\_LINInterface.pdf

AUTOSAR\_SWS\_MCUDriver.pdf

[12] Specification of ECU State Manager

[14] Specification of LIN Transceiver Driver,

AUTOSAR\_SWS\_BSWGeneral.pdf

**3.2 Related standards and norms**

<span id="page-11-8"></span>[11] Specification of Diagnostic Event Manager

AUTOSAR\_SWS\_ECUStateManager.pdf [13] Basic Software Module Description Template,

AUTOSAR\_SWS\_LINTransceiverDriver.pdf

<span id="page-11-4"></span><span id="page-11-2"></span>[15] General Specification of Basic Software Modules

AUTOSAR\_SWS\_DiagnosticEventManager.pdf

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

AUTOSAR\_TPS\_ECUConfiguration.pdf

[9] Specification of ECU Configuration

AUTOSAR\_SWS\_DefaultErrorTracer.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-11-9"></span>[3] General Requirements on Basic Software Modules

<span id="page-11-1"></span>**3.1 Input documents**

13 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[15\]](#page-11-4) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-12-0"></span>**3.3 Related specification**

required specification for LIN Driver.

BSW General), which is also valid for LIN Driver.

14 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

<span id="page-13-0"></span>**4 Constraints and assumptions**

channels is equal to the number of LIN clusters.

Only one LIN channel of an ECU is allowed to connect to a particular LIN cluster. Unless there are unused (not connected) channels in the ECU, the number of LIN

**[SWS\_Lin\_00045]** ⌈ One LIN driver provides access to one LIN hardware unit type (simple UART or dedicated LIN hardware) that may consist of several LIN channels.

**[SWS\_Lin\_00201]** ⌈ For different LIN hardware units a separate LIN driver needs to

be implemented. It is up to the implementer to adapt the driver to the different

**[SWS\_Lin\_00177]** ⌈ In case several LIN driver instances (of same or different vendor) are implemented in one ECU the file names, API names, and published parameters must be modified such that no two definitions with the same name are generated. The name shall be extended according to SRS\_BSW\_00347 with a Vendor Id (needed to distinguish LIN drivers from different vendors) and a Vendor specific name (needed to distinguish different hardware units implemented by one

Vendor): <Module abbreviation>\_<Vendor Id>\_<Vendor specific name>.⌋ ()

This specification is applicable to all car domains, where LIN is used.

The LIN Interface is responsible for calling the correct function. The necessary

information shall be given in an XML file during configuration. See [\[8\]](#page-11-5) for description

<span id="page-13-1"></span>**4.1 Limitations**

**Driver scope**

⌋ (SRS\_BSW\_00347)

instances of similar LIN channels.⌋ ()

<span id="page-13-2"></span>how the LIN Interface handles several LIN drivers.

**4.2 Applicability to car domains**

15 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

**[SWS\_Lin\_00054]** ⌈ The file Lin.h only contains external declarations of constants, global data, type definitions and services that are specified in the LIN driver SWS. ⌋

<span id="page-14-0"></span>**5 Dependencies to other modules**

The hardware of the internal LIN hardware unit depends on the system clock, prescaler(s) and PLL. Hence, the length of the LIN bit timing depends on the clock

The LIN driver module will not take care of setting the registers that configure the clock, prescaler(s) and PLL (e.g. switching on/off the PLL) in its init functions. The

The Port driver configures the port pins used for the LIN driver as input or output. Hence, the Port driver has to be initialized prior to the use of LIN functions.

In development mode, the Lin module reports development error through the

The Lin module reports production errors to the Diagnostic Event Manager. (see

The LIN driver uses interrupts and therefore there is a dependency on the OS, which

<span id="page-14-1"></span>The LIN Interface (specified by [\[8\]\)](#page-11-5) is the only user of the LIN driver services.

[**SWS\_Lin\_00268**]⌈ The code file structure shall not be defined within this

Otherwise, LIN driver functions will exhibit undefined behavior.

Det\_ReportError function of module [DET.](#page-9-4) (see [SWS\\_Lin\\_00048\)](#page-32-1)

**Module MCU** [\[10\]](#page-11-6)

**Module Port**

[SWS\\_Lin\\_00058\)](#page-34-3)

**LIN driver Users**

specification.⌋ ()

(SRS\_BSW\_00302)

**5.1 File structure**

<span id="page-14-2"></span>**5.1.1 Code file structure**

<span id="page-14-3"></span>**5.1.2 Header file structure**

**OS (Operating System)**

configures the interrupt sources.

settings made in module [MCU.](#page-9-3)

**Module DET (Default Error Tracer)** [\[5\]](#page-11-7)

**Module DEM (Diagnostic Event Manager)** [\[11\]](#page-11-8)

MCU module must do this.

16 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

**[SWS\_Lin\_00207]** ⌈ Constants, global data types and functions that are only used

by LIN driver internally, are declared in Lin.c.⌋ ()

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00006

SWS\_Lin\_00029

SWS\_Lin\_00999

SWS\_Lin\_00155

SWS\_Lin\_00039

SWS\_Lin\_00999

SWS\_Lin\_00054

SWS\_Lin\_00055

SWS\_Lin\_00055

SWS\_Lin\_00055

SWS\_Lin\_00048

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

17 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

<span id="page-16-0"></span>**6 Requirements traceability**

Document: AUTOSAR requirements on Basic Software, general [\[3\]](#page-11-9)

SRS\_BSW\_00005 Modules of the µC Abstraction Layer (MCAL)

SRS\_BSW\_00101 The Basic Software Module shall be able to

SRS\_BSW\_00159 All modules of the AUTOSAR Basic Software

SRS\_BSW\_00162 The AUTOSAR Basic Software shall provide a hardware abstraction layer

SRS\_BSW\_00164 The Implementation of interrupt service routines

SRS\_BSW\_00167 All AUTOSAR Basic Software Modules shall

enable plausibility checks

SRS\_BSW\_00168 SW components shall be tested by a function

SRS\_BSW\_00306 AUTOSAR Basic Software Modules shall be

SRS\_BSW\_00308 AUTOSAR Basic Software Modules shall not

SRS\_BSW\_00309 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00323 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00325 The runtime of interrupt service routines and

SRS\_BSW\_00328 All AUTOSAR Basic Software Modules shall avoid the duplication of code

SRS\_BSW\_00330 It shall be allowed to use macros instead of

is critical

shall be kept short

C file

SRS\_BSW\_00302 All AUTOSAR Basic Software Modules shall only

compiler and platform independent

initialization function

drivers or modules

SRS\_BSW\_00007 All Basic SW Modules written in C language shall

**Requirement Description Satisfied by**

may not have hard coded horizontal interfaces

initialize variables and hardware in a separate

shall be done by the Operating System, complex

provide configuration rules and constraints to

defined in a common API in the Basis-SW

export information needed by other modules

SRS\_BSW\_00307 Global variables naming convention SWS\_Lin\_00999

define global data in their header files, but in the

indicate all global data with read-only purposes by explicitly assigning the const keyword

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_Lin\_00999

check passed API parameters for validity

functions that are running in interrupt context

SRS\_BSW\_00327 Error values naming convention SWS\_Lin\_00048

functions where source code is used and runtime

conform to the MISRA C 2012 Standard.

shall support a tool based configuration

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00013

SWS\_Lin\_00045

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00098

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

18 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

SRS\_BSW\_00331 All Basic Software Modules shall strictly separate error and status information

SRS\_BSW\_00342 It shall be possible to create an AUTOSAR ECU

preferably in physical time unit

SRS\_BSW\_00343 The unit of time for specification and

configuration

SRS\_BSW\_00345 BSW Modules shall support pre-compile

single type header

if possible

SRS\_BSW\_00347 A Naming seperation of different instances of BSW drivers shall be in place

SRS\_BSW\_00357 For success/failure of an API call a standard return type shall be defined

SRS\_BSW\_00360 AUTOSAR Basic Software Modules callback

SRS\_BSW\_00361 All mappings of not standardized keywords of

SRS\_BSW\_00373 The main processing function of each AUTOSAR

the defined convention

SRS\_BSW\_00375 Basic Software Modules shall report wake-up

SRS\_BSW\_00383 The Basic Software Module specifications shall

SRS\_BSW\_00395 The Basic Software Module specifications shall

SRS\_BSW\_00397 The configuration parameters in pre-compile time are fixed before compilation starts

SRS\_BSW\_00398 The link-time configuration is achieved on object

SRS\_BSW\_00399 Parameter-sets shall be located in a separate

before linking

keyword header

reasons

SRS\_BSW\_00359 All AUTOSAR Basic Software Modules callback

SRS\_BSW\_00353 All integer type definitions of target and compiler

SRS\_BSW\_00336 Basic SW module shall be able to shutdown SWS\_Lin\_00999 SRS\_BSW\_00337 Classification of development errors SWS\_Lin\_00048 SRS\_BSW\_00339 Reporting of production relevant error status SWS\_Lin\_00999

> out of modules provided as source code and modules provided as object code, even mixed

configuration of Basic SW modules shall be

specific scope shall be placed and organized in a

functions shall avoid return types other than void

functions are allowed to have parameters

compiler specific scope shall be placed and organized in a compiler specific type and

Basic Software Module shall be named according

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type SWS\_Lin\_00999

specify which other configuration files from other modules they use at least in the description

SRS\_BSW\_00385 List possible error notifications SWS\_Lin\_00048

list all configuration parameter dependencies

code basis in the stage after compiling and

segment and shall be loaded after the code

SWS\_Lin\_00999

SWS\_Lin\_00013

SWS\_Lin\_00011, SWS\_Lin\_00013

SWS\_Lin\_00006

SWS\_Lin\_00001

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

19 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

SRS\_BSW\_00400 Parameter shall be selected from multiple sets of

SRS\_BSW\_00406 A static status variable denoting if a BSW module

SRS\_BSW\_00407 Each BSW module shall provide a function to

SRS\_BSW\_00413 An index-based accessing of the instances of BSW modules shall be done

SRS\_BSW\_00415 Interfaces which are provided exclusively for one

SRS\_BSW\_00416 The sequence of modules to be initialized shall

SRS\_BSW\_00417 Software which is not part of the SW-C shall

SRS\_BSW\_00422 Pre-de-bouncing of error status information is done within the DEM

SRS\_BSW\_00423 BSW modules with AUTOSAR interfaces shall be

SRS\_BSW\_00424 BSW module main processing functions shall not be allowed to enter a wait state

conditions of schedulable objects

SRS\_BSW\_00425 The BSW module description template shall

SRS\_BSW\_00426 BSW Modules shall ensure data consistency of

SRS\_BSW\_00427 ISR functions shall be defined and documented

SRS\_BSW\_00428 A BSW module shall state if its main processing

SRS\_BSW\_00432 Modules should have separate main processing

SRS\_BSW\_00433 Main processing functions are only allowed to be

SRS\_Lin\_01502 The LIN Interface shall support an API for RX/TX

or sequence

path

Scheduler

notifications.

module implementation

header file

be configurable

operational.

Template

any APIs of the BSW module is called

started

SRS\_BSW\_00404 BSW Modules shall support post-build configuration

SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets

parameters after code has been loaded and

is initialized shall be initialized with value 0 before

read out the version information of a dedicated

module shall be separated into a dedicated

report error events only after the DEM is fully

describable with the means of the SW-C

provide means to model the defined trigger

data which is shared between BSW modules

function(s) has to be executed in a specific order

SRS\_BSW\_00429 Access to OS is restricted SWS\_Lin\_00999

functions for read/receive and write/transmit data

called from task bodies provided by the BSW

in the BSW module description template

SWS\_Lin\_00024, SWS\_Lin\_00025, SWS\_Lin\_00274, SWS\_Lin\_00283

SWS\_Lin\_00005

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00053, SWS\_Lin\_00060, SWS\_Lin\_00283

SWS\_Lin\_00999

SWS\_Lin\_00032

SWS\_Lin\_00053

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00063

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00024, SWS\_Lin\_00274, SWS\_Lin\_00275

SWS\_Lin\_00008, SWS\_Lin\_00190

SWS\_Lin\_00999

SWS\_Lin\_00033

20 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

mode, this channel shall go back to the running

SRS\_Lin\_01561 The LIN Interface shall define a main function per SWS\_Lin\_00999

SRS\_Lin\_01503 An API shall exist that enables the LIN driver to

SRS\_Lin\_01504 The usage of AUTOSAR architecture shall be applicable for LIN master nodes

SRS\_Lin\_01514 The LIN Interface shall inform an upper layer about wake-up events

SRS\_Lin\_01515 The LIN Interface shall provide an API to wakeup a LIN channel cluster

SRS\_Lin\_01523 There shall be an API call to set the LIN bus to

SRS\_Lin\_01524 The LIN Driver shall be able to put the LIN

SRS\_Lin\_01526 The LIN Driver shall provide a status for error

SRS\_Lin\_01539 The Transport connection properties shall be statically configured.

SRS\_Lin\_01540 The LIN Transport Layer shall provide an API for

SRS\_Lin\_01545 The LIN Transport Layer services shall not be

SRS\_Lin\_01546 The LIN Interface shall contain a Schedule Table Handler for LIN master nodes.

SRS\_Lin\_01547 The LIN Driver shall support standard UART and

SRS\_Lin\_01549 The LIN Interface needs to use a timer service

SRS\_Lin\_01551 One LIN Interface shall support one or more LIN

SRS\_Lin\_01555 The LIN driver shall have an interface to retrieve transmit / receive notifications.

SRS\_Lin\_01556 One LIN driver shall be able to handle more than

SRS\_Lin\_01558 The LIN Interface shall check for successful data transfer for LIN master nodes

SRS\_Lin\_01560 If a wakeup occurs during transition to sleep-

for scheduling for LIN master nodes

LIN optimized HW

one LIN channel

Drivers.

mode

events on the bus.

initialization.

SRS\_Lin\_01534 The AUTOSAR LIN Transport Layer shall

sleep-mode.

needed

frame buffers.

directly copy up to 8 byte directly from/to the

SRS\_Lin\_01522 LIN-SDU shall be copied consistently for transfer SWS\_Lin\_00025,

hardware to a reduced power operation mode if

SRS\_Lin\_01544 Errors shall be handled SWS\_Lin\_00999

operational before initializing the module.

support half-duplex physical connections.

SWS\_Lin\_00098

SWS\_Lin\_00999

SWS\_Lin\_00266

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00011

SWS\_Lin\_00011

SWS\_Lin\_00999

SWS\_Lin\_00005

SWS\_Lin\_00005

SWS\_Lin\_00272, SWS\_Lin\_00273

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

SWS\_Lin\_00999

21 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

channel

hardware.

SRS\_Lin\_01563 The LIN Driver shall provide a notification for

SRS\_Lin\_01564 A Schedule Table Manager shall be available for

SRS\_Lin\_01568 The LIN Interface implementation and interface

SRS\_Lin\_01569 The LIN Interface shall support initialization of each LIN channel separately

of configuration sets.

configuration sets.

far as possible

nodes.

nodes.

nodes.

SRS\_Lin\_01577 It shall be compatible to LIN protocol specification

SRS\_Lin\_01570 The LIN Interface shall support dynamic selection

SRS\_Lin\_01572 The LIN Driver shall support the initialization of each LIN channel separately

SRS\_Lin\_01573 The LIN Driver shall support dynamic selection of

SRS\_Lin\_01574 It shall be possible to have one instance of the TP for each channel

SRS\_Lin\_01576 The ISO 17987 specifications shall be reused as

SRS\_Lin\_01590 The node configuration of LIN slaves shall only

SRS\_Lin\_01594 LIN slave shall support the node configuration

SRS\_Lin\_01595 The LIN Interface shall support the setting and

SRS\_Lin\_01596 The LIN Interface shall provide bus idle condition observation for slave nodes.

SRS\_Lin\_01597 The Lin Interface shall take care of the behavior

SRS\_Lin\_01566 Transition to sleep-mode shall be handled SWS\_Lin\_00033,

SRS\_Lin\_01571 Transmission request service shall be provided SWS\_Lin\_00999

SRS\_Lin\_01578 It shall be compatible to LIN Datalinklayer SWS\_Lin\_00017,

be done via defined schedule table(s) in master

clearing of the response error signal for LIN slave

of the slavenode transmission handler for slave

and identification services for slave nodes.

shall be independent from underlying LIN

wake-up events

LIN master nodes.

22 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

<span id="page-21-0"></span>**7 Functional specification**

<span id="page-21-1"></span>entering and exiting from that state is included.

**7.1 General Requirements**

SRS\_Lin\_01504, SRS\_Lin\_01577)

intended for the node.

resources.

SRS\_BSW\_00309)

disabled. ⌋ ()

<span id="page-21-3"></span>**7.2 Version Check**

**7.2.1 Requirements**

<span id="page-21-2"></span>entry.

The LIN driver module is required to manage the hardware dependent aspects of

This includes accepting header data for transmission onto the bus, response frame data to transmit, the retrieval of header information and of response frame data

The need for sleep mode management of both the node and of the cluster exists. This implies the ability to detect and generate a 'wake-up' pulse as defined in the ISO 17987 specifications. If the underlying hardware supports a low-power mode then

The Lin module is a Basic Software Module that has direct access to hardware

**[SWS\_Lin\_00055]** ⌈ The Lin module shall fulfill all design and implementation

guidelines as described in [\[3\].](#page-11-9)⌋ (SRS\_BSW\_00306, SRS\_BSW\_00308,

unit interrupts that are needed. ⌋ (SRS\_BSW\_00164)

ISR (if not done automatically by hardware). ⌋ ()

**[SWS\_Lin\_00005]** ⌈ The Lin module shall conform to the ISO 17987 specifications [\[16\].](#page-11-3) This applies to ISO 17987 LIN Master and Slave nodes. ⌋ (SRS\_Lin\_01576,

**[SWS\_Lin\_00155]** ⌈ The Lin module shall implement the ISRs for all LIN hardware

**[SWS\_Lin\_00156]** ⌈ The Lin module shall ensure that all unused interrupts are

**[SWS\_Lin\_00157]** ⌈ The Lin module shall reset the interrupt flag at the end of the

The Lin module shall not configure the interrupt (i.e. priority) nor set the vector table

communication via any LIN cluster attached to the node the driver resides in.

23 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

<span id="page-22-0"></span>**7.3 LIN driver and Channel Initialization**

Before communication can be started on a LIN bus, both the LIN driver and the

The driver initialization (see [Lin\\_Init\)](#page-40-3) handles all aspects of initialization that are of relevance to all channels present in the LIN hardware unit. This may include any static variables or hardware register settings common to all LIN channels that are available. Additionally each channel must also be initialized according to the configuration supplied. This will for example include (but is not limited to) the baud

**[SWS\_Lin\_00225]** ⌈ There must be at least one statically defined configuration set available for the LIN driver. When the EcuM invokes the initialization function, it has

The Lin module shall not initialize or configure LIN channels, which are not used. The Lin module shall allow the environment to select between different static

communication rate set as defined by static configuration data.⌋ (SRS\_BSW\_00405,

**[SWS\_Lin\_00013]** ⌈ The Lin module's configuration data, intended for hardware

**[SWS\_Lin\_00014]** ⌈ Each LIN PID shall be associated with a checksum model (either 'enhanced' where the PID is included in the checksum, or 'classic' where only

**[SWS\_Lin\_00015]** ⌈ Each LIN PID shall be associated with a response data length

registers, shall be stored as hardware specific data structures in ROM (see [Lin\\_ConfigType\)](#page-36-0).⌋ (SRS\_BSW\_00345, SRS\_BSW\_00404, SRS\_BSW\_00405)

the response data is check-summed) (see [Lin\\_PduType\)](#page-38-1).⌋ ()

The LIN driver has a state machine that is shown in Figure 7-1.

<span id="page-22-2"></span>to provide a specific pointer to the configuration that it wishes to use.⌋ ()

**[SWS\_Lin\_00011]** ⌈ The Lin module's configuration shall include a data

<span id="page-22-1"></span>**7.3.1 Background & Rationale**

rate over the bus.

**7.3.2 Requirements**

configuration data at runtime.

SRS\_Lin\_01572, SRS\_Lin\_01573)

<span id="page-22-3"></span>in bytes (see [Lin\\_PduType\)](#page-38-1).⌋ ()

**7.3.3 State diagrams**

relevant LIN channel must be initialized.

for each channel

Reset

LIN\_UNINIT

LIN\_INIT

Lin\_Init

Lin\_GetStatus

Lin\_GoToSleepInternal

Lin\_Wakeup Lin\_WakeupInternal

**Figure 7-1: LIN driver states**

**LIN\_UNINIT** The state LIN\_UNINIT means that the Lin module has not been initialized yet and cannot be used. **LIN\_INIT** The LIN\_INIT state indicates that the LIN driver has been initialized,

**LIN\_CH\_OPERATIONAL** The individual channel has been initialized (using at least one

**LIN\_CH\_SLEEP** The detection of a 'wake-up' pulse is enabled. The LIN hardware is

making each available channel ready for service.

statically configured data set) and is able to participate in the LIN

into a low power mode if such a mode is provided by the hardware.

Master only

**Module State Meaning / Activities in the state**

**Channel State Meaning / Activities in the state**

state to LIN\_UNINIT.⌋ ()

cluster.

LIN\_CH\_SLEEP\_PENDING

Lin\_GoToSleep

LIN\_CH\_OPERATIONAL LIN\_CH\_SLEEP

24 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

**[SWS\_Lin\_00145]** ⌈ **Reset -> LIN\_UNINIT:** After reset, the Lin module shall set its

25 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

**[SWS\_Lin\_00184]** ⌈ A mode switch request to the current mode is allowed and shall

**[SWS\_Lin\_00146]** ⌈ **LIN\_UNINIT -> LIN\_INIT:** The Lin module shall transition from

The LIN module's environment shall call the function Lin\_Init only once during

**[SWS\_Lin\_00171]** ⌈ On entering the state LIN\_INIT, the Lin module shall set each channel into state LIN\_CH\_SLEEP, enable the wake-up detection (if enabled by LinChannelWakeupSupport), and optionally set the LIN hardware unit to reduced

[**SWS\_Lin\_00263**] ⌈ **LIN\_CH\_OPERATIONAL -> LIN\_CH\_SLEEP\_PENDING through Lin\_GoToSleep:** If a go to sleep is requested by the LIN interface, the Lin module shall ensure that the rest of the LIN cluster goes to sleep also. This is achieved by issuing a go-to-sleep-command on the bus before entering the LIN\_CH\_SLEEP\_PENDING state. This requirement is only applicable for LIN master

[**SWS\_Lin\_00264**] ⌈ **LIN\_CH\_SLEEP\_PENDING -> LIN\_CH\_SLEEP:** When Lin\_GetStatus is called, the LIN driver shall directly enter the LIN\_CH\_SLEEP state, even if the go-to-sleep-command has not yet been sent. This requirement is only

[**SWS\_Lin\_00265**] ⌈ **LIN\_CH\_OPERATIONAL -> LIN\_CH\_SLEEP through Lin\_GoToSleepInternal:** If an internal go to sleep is requested by the LIN interface,

**[SWS\_Lin\_00174]** ⌈ **LIN\_CH\_SLEEP -> LIN\_CH\_OPERATIONAL through Lin\_Wakeup:** If a LIN channel is in the state LIN\_CH\_SLEEP, the function Lin\_Wakeup shall put the LIN channel into the state LIN\_CH\_OPERATIONAL. ⌋ ()

**[SWS\_Lin\_00261]** ⌈ **LIN\_CH\_SLEEP -> LIN\_CH\_OPERATIONAL through Lin\_WakeupInternal:** If a LIN channel is in the state LIN\_CH\_SLEEP, the function Lin\_WakeupInternal shall put the LIN channel into the state

<span id="page-24-0"></span>**[SWS\_Lin\_00209]** ⌈ Lin\_Wakeup: During the state transition from LIN\_CH\_SLEEP to LIN\_CH\_OPERATIONAL the LIN Driver shall ensure that the rest of the cluster is awake. This is achieved by issuing a wake-up request, forcing the bus to the

the LIN driver shall directly enter the LIN\_CH\_SLEEP state.⌋ ()

LIN\_UNINIT to LIN\_INIT when the function Lin\_Init is called.⌋ ()

power operation mode (if supported by HW).⌋ ()

applicable for LIN master nodes. ⌋ ()

LIN\_CH\_OPERATIONAL. ⌋ ()

dominant state for 250 μs to 5 ms.⌋ ()

not lead to an error, even if DET is enabled.⌋ ()

runtime.

nodes. ⌋ ()

26 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

27 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

Following requirements are only appicable for LIN master nodes.

<span id="page-26-0"></span>**7.4 Frame processing**

the implemented node type:

<span id="page-26-2"></span>without blocking.

**7.4.2 Requirements**

**7.4.2.1 LIN Master specific**

<span id="page-26-1"></span>**7.4.1 Background & Rationale**

A LIN frame is composed of two parts, the LIN header and the LIN response.

1.3 master is not able to communicate with LIN 2.0 or newer slaves.

The LIN header is always transmitted by the LIN master node and indicates the start of frame, including the LIN PID. The LIN response is transmitted on the bus after the LIN header and can be transmitted by either the master or one of the slaves [\[16\].](#page-11-3)

The driver must also be able to access data concerning the checksum model and data length for each LIN PID. LIN 2.0 and newer versions have a different checksum model compared to LIN 1.3, but the LIN master must be able to communicate with all slave node types (LIN 1.3, LIN 2.0, LIN 2.1, LIN 2.2 and ISO 17987). However, a LIN

The checksum is a part of the response, and may or may not include the PID depending upon the checksum model for the PID in question. The LIN ID's 60 (0x3c) to 63 (0x3f) must always use the classic (response data only) checksum model [\[16\].](#page-11-3)

The LIN driver module works with LIN frames as its basic building block. From the LIN driver module point of view, the frame handling significantly differs depending on

 For a LIN master node, the LIN interface layer requests a particular frame to be sent during one of its scheduler time-slots. Any response from the frame

 A LIN slave node waits for the reception of a LIN header. A received LIN header is indicated to the LIN interface that evaluates the PID and returns information about the response. In the case that the slave is responsible for sending the frame response, the transmission data is also directly provided.

The LIN driver module must be able to retrieve data from the response and make it available to the LIN interface module. It must retrieve all data from the response

In the case that the master is also responsible for sending the frame response, an indication (PduInfoPtr->Drc= LIN\_FRAMERESPONSE\_TX) will be given at

should be available latest before the next frame will be sent.

the same time as the request to send the frame.

28 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

**[SWS\_Lin\_00016]** ⌈ The LIN driver shall interpret the supplied identifier as PID. The identifier is then transmitted *as-supplied* within the LIN header (see [Lin\\_SendFrame\)](#page-44-1).

**[SWS\_Lin\_00017]** ⌈ The LIN driver shall be able to send a LIN header. This is composed of the break field, synch byte field, and protected identifier byte field as

**[SWS\_Lin\_00018]** ⌈ The LIN driver shall be able to send a LIN header and

**[SWS\_Lin\_00021]** ⌈ The LIN driver shall abort the current frame transmission if a new frame transmission is requested by the LIN interface (see [Lin\\_SendFrame\)](#page-44-1), also if an ongoing transmission may be still in progress or unsuccessfully completed.⌋ ()

**[SWS\_Lin\_00022]** ⌈ The function [Lin\\_GetStatus](#page-50-0) shall return the status of the current

**[SWS\_Lin\_00024]** ⌈ The LIN driver shall make received data available to the LIN interface module. After successful reception of a whole LIN frame, the received data

**[SWS\_Lin\_00025]** ⌈ The LIN driver shall send response data as provided by the LIN

**[SWS\_Lin\_00272]** ⌈ The LIN driver shall be able to receive a LIN header at any time in LIN\_CH\_OPERATIONAL state. The header is composed of the break field, synch byte field, and protected identifier byte field as detailed in [\[16\].](#page-11-3)⌋ (SRS\_Lin\_01578)

**[SWS\_Lin\_00280]** ⌈ On LIN header reception, the LIN driver shall call the header indication callback function LinIf\_HeaderIndication with PduPtr->Pid set to the

LIN driver, to which the slave response shall be written by the upper layer. ⌋ ()

Note: If the LIN hardware unit provides the ID (frame identifier without parity bits) instead of the PID, the LIN driver is responsible to calculate the PID from the ID to

received PID value and PduPtr->SduPtr set to the (hardware or shadow) buffer of the

shall be prepared for function call of the LIN interface (see [Lin\\_GetStatus\)](#page-50-0).⌋

interface module (see [Lin\\_SendFrame\)](#page-44-1).⌋ ( SRS\_Lin\_01522, SRS\_Lin\_01503)

Following requirements are only appicable for LIN Slave nodes.

detailed in [\[16\]](#page-11-3) (see [Lin\\_SendFrame\)](#page-44-1).⌋ (SRS\_Lin\_01578)

frame transmission request for the channel.⌋ ()

(SRS\_Lin\_01555, SRS\_Lin\_01503)

**7.4.2.2 LIN Slave specific**

comply with the callback interface.

⌋ ()

response.⌋ ()

29 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

**[SWS\_Lin\_00271]** ⌈ If the LIN hardware unit cannot detect invalid PIDs, the LIN driver shall not evaluate the PID value (i.e. it shall not verify parity bits in software). The LIN driver shall provide the PID *as-received* to the LIN interface module. ⌋ ()

error indication callback function LinIf\_LinErrorIndication with error parameter LIN\_ERR\_HEADER when it detects bus events that do not comply to a valid LIN

**[SWS\_Lin\_00284]** ⌈ If the LIN response is going to be received

set to the reception data. ⌋ (SRS\_Lin\_01555, SRS\_Lin\_01503)

**[SWS\_Lin\_00283]** ⌈ If the LIN response is going to be transmitted

value E\_OK) to setup and transmit the LIN response. ⌋ (SRS\_Lin\_01503,

**[SWS\_Lin\_00275]** ⌈ After successful transmission of a LIN response, the

confirmation callback function LinIf\_TxConfirmation. ⌋ ( SRS\_Lin\_01555)

**[SWS\_Lin\_00273]** ⌈ The LIN driver shall be able to send, receive or ignore a LIN

**[SWS\_Lin\_00282]** ⌈ After the call of LinIf\_HeaderIndication when the return value is E\_OK, the LIN driver shall evaluate the PduPtr->Drc to determine the type of LIN

(LIN\_FRAMERESPONSE\_RX), the LIN driver shall evaluate the Cs and Dl members in parameter PduPtr (after the call of LinIf\_HeaderIndication with return value E\_OK)

**[SWS\_Lin\_00274]** ⌈ After successful reception of a LIN response, the LIN driver shall directly make the received data available to the LIN interface module by calling the Rx indication callback function LinIf\_RxIndication with the Lin\_SduPtr parameter

(LIN\_FRAMERESPONSE\_TX), the LIN driver shall evaluate the Cs, Dl and SduPtr members in parameter PduPtr (after the call of LinIf\_HeaderIndication with return

**[SWS\_Lin\_00286]** ⌈ If the return value of LinIf\_HeaderIndication is E\_NOT\_OK or the returned PduPtr->Drc is LIN\_FRAMERESPONSE\_IGNORE, the LIN driver shall

transmission shall be directly confirmed to the LIN Interface module by calling the Tx

**[SWS\_Lin\_00276]** ⌈ The LIN driver shall not report any events to the LIN interface module if the LIN response is ignored until the reception of a new LIN header. ⌋ ()

**[SWS\_Lin\_00277]** ⌈ The LIN driver shall detect communication errors during response transmission and response reception. Once an error is detected, the current frame handling shall be aborted and the error indication callback function

header (e.g incomplete LIN header). ⌋ ()

to configure the LIN response reception. ⌋ ()

response. ⌋ (SRS\_Lin\_01578)

response. ⌋ ()

SRS\_Lin\_01522)

ignore the response. ⌋ ()

LinIf\_LinErrorIndication shall be called. ⌋ ()

**[SWS\_Lin\_00281]** ⌈ While waiting for a new LIN header, the LIN driver shall call the

30 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

For the LIN response reception the bytes of the SDU buffer shall be allocated in increasingly consecutive address order. The LIN frame data length information

**[SWS\_Lin\_00285]** ⌈ The handling of each relevant (i.e. not ignored) LIN response must be completed by a call to either LinIf\_RxIndication, LinIf\_TxConfirmation or LinIf\_LinErrorIndication, latest before a new LIN header reception is indicated by a

**[SWS\_Lin\_00019]** ⌈ The LIN driver shall be able to calculate either a 'classic' or an 'enhanced' checksum depending upon the checksum model for the current LIN PDU.

**[SWS\_Lin\_00026]** ⌈ If the LIN hardware unit cannot queue the bytes for

transmission or reception (e.g. simple UART implementation), the LIN driver shall

**[SWS\_Lin\_00027]** ⌈ The LIN driver shall initiate transmission without blocking, including the check of the next byte transmission only upon successful reception of

<span id="page-29-0"></span>**[SWS\_Lin\_00028]** ⌈ The LIN driver shall receive data without blocking.⌋ ()

**[SWS\_Lin\_00053]** ⌈ The LIN driver shall directly copy the data from the upper layer

**[SWS\_Lin\_00210]** ⌈ For LIN Master nodes, the upper layer of the LIN Driver has to

For LIN Slave nodes, the upper layer of the LIN Driver has to keep the buffer data

call of Lin\_HeaderIndication. ⌋ ()

provide a temporary communication buffer.⌋ ()

the previous one (receive-back).⌋ ()

**7.4.3.1 Transmit Data Consistency:**

**7.4.3.2 Receive Data Consistency:**

defines the minimum SDU buffer length.

buffers. ⌋ ( SRS\_Lin\_01522, SRS\_Lin\_01526)

consistent until end of response transmission. ⌋ ()

keep the buffer data consistent until return of function call.

**Following is applicable for LIN master and LIN slave nodes:**

**7.4.3 Data Consistency**

**7.4.2.3 Common**

⌋ ()

31 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

The LIN slave can be awakened either by a wake-up signal generated by the master node or any other slave node on the same channel, or by a request from the higher

**[SWS\_Lin\_00060]** ⌈ The complete LIN frame receive processing (including copying to destination layer) can be implemented in an ISR. The received data shall be consistent until either next LIN frame has been received successfully or LIN channel

As long as it is guaranteed that neither the ISRs nor Lin\_GetStatus (Master only) can be interrupted by itself, the LIN hardware (or shadow) buffer is always consistent, because it is written and read in sequence in exactly one function that is never

**[SWS\_Lin\_00211]** ⌈ The complete LIN frame receive processing (including copying to destination layer) can be implemented in the Lin\_GetStatus function. The received data shall be consistent until either next LIN frame has been received successfully or

**[SWS\_Lin\_00096]** ⌈ Data mapping between memory and the LIN frame is defined in a way that the array element 0 is containing the LSB (the data byte to send/receive first) and the array element (n-1) is containing the MSB (the data byte to send/receive

The LIN Master node can be awakened either by a wake-up signal generated by one

[SWS\\_Lin\\_00209\)](#page-24-0). The LIN interface controls the message schedule table and so must be able to instruct the LIN driver to put the hardware unit to sleep, or to wake it

For this purpose, the LIN driver provides functions to put the LIN channel into its

of the slaves, or by a request from the higher layer (LIN interface) (see

LIN\_CH\_SLEEP state (see [Lin\\_GoToSleep](#page-45-0)[/Lin\\_GoToSleepInternal\)](#page-44-2).

state has changed. ⌋ (SRS\_Lin\_01522)

LIN channel state has changed.⌋ ()

<span id="page-30-0"></span>**7.4.4 Data byte mapping**

<span id="page-30-1"></span>last).⌋ ()

**7.4.3.2.1 Receive data consistency (Master only)**

**7.5 Sleep and wake-up functionality**

**Following is applicable for LIN master nodes only:**

up (see SWS\_LinIf\_00296, SWS\_LinIf\_00488).

**Following is applicable for LIN slave nodes only:**

layer (LIN interface) (see [SWS\\_Lin\\_00209\)](#page-24-0).

<span id="page-30-2"></span>**7.5.1 Background & Rationale**

interrupted by itself.

32 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

Those errors shall be detected and fixed during development phase. In most cases, those errors are software errors. The detection of errors that shall only

The LIN Interface detects the conditions to enter sleep mode and instructs the LIN driver to put the hardware unit to sleep, or to wake it up (see SWS\_LinIf\_00296,

For this purpose, the LIN driver provides a function to put the LIN channel into its LIN\_CH\_SLEEP state (see [Lin\\_GoToSleepInternal\)](#page-47-0). Because the slave node cannot transmit a go-to-sleep-command, the function [Lin\\_GoToSleep](#page-45-0) is not applicable for

Upon sleep or wake-up the master must communicate the status change with the

**[SWS\_Lin\_00032]** ⌈ When the LIN channel enters sleep mode, it shall perform the

**[SWS\_Lin\_00033]** ⌈ Each LIN channel shall be able to accept a sleep request

[Lin\\_GoToSleep](#page-45-0)[/Lin\\_GoToSleepInternal\)](#page-44-2).⌋ (SRS\_Lin\_01560, SRS\_Lin\_01566)

**[SWS\_Lin\_00037]** ⌈ When a LIN channel is in LIN\_CH\_SLEEP state and wake-up detection is supported by configuration parameter LinChannelWakeupSupport, the LIN hardware unit shall monitor the bus for a wake-up request on that channel. ⌋ ()

**[SWS\_Lin\_00043]** ⌈ Lin\_Wakeup: If the LIN driver receives a wake-up request from the LIN interface, the requested channel shall send a wake-up pulse to the LIN bus.

**[SWS\_Lin\_00262]** ⌈ Lin\_WakeupInternal: If the LIN driver receives an internal wake-up request from the LIN interface, the requested channel shall send no wake-

For LIN Master nodes, the function [Lin\\_GetStatus](#page-50-0) returns the current state of a given

The error classification depends on the time of error occurrence according to product

transition to low-power mode of the LIN hardware unit (if available) (see

[Lin\\_GoToSleep](#page-45-0)[/Lin\\_GoToSleepInternal\)](#page-47-0).⌋ ( SRS\_Lin\_01524)

independently of the other channel states (see

up pulse to the LIN bus. (see [Lin\\_WakeupInternal\)](#page-49-0) ⌋ ()

**Following is applicable for LIN master and LIN slave nodes:**

SWS\_LinIf\_00488).

<span id="page-31-0"></span>rest of the network.

**7.5.2 Requirements**

(see [Lin\\_Wakeup\)](#page-48-0) ⌋ ()

**7.6 Error classification**

Development Errors

<span id="page-31-1"></span>LIN channel.

life cycle:

slave nodes.

33 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

"LIN\_E\_PARAM\_POINTER (0x05)", when API Service is called with a NULL pointer. In case of this error, the API service shall return immediately without any further

**[SWS\_Lin\_00249]** ⌈ The LIN Driver module shall report the development error

occur during development can be switched off for production code (by static

Those errors are hardware errors and software exceptions that cannot be avoided

<span id="page-32-1"></span>**[SWS\_Lin\_00048]** ⌈ The following errors and exceptions shall be detectable by the LIN driver depending on its build version (development/production mode) ⌋ (SRS\_BSW\_00323, SRS\_BSW\_00327, SRS\_BSW\_00337, SRS\_BSW\_00385)

*Type or error Relevance Related error code Value [hex]*

Default LIN\_E\_UNINIT 0x00

Default LIN\_E\_INVALID\_CHANNEL 0x02

Default LIN\_E\_INVALID\_POINTER 0x03

Default LIN\_E\_STATE\_TRANSITION 0x04

Default LIN\_E\_PARAM\_POINTER 0x05

LIN\_E\_TIMEOUT Assigned by

DEM

configuration namely pre-processor switches).

and are also expected to occur in production code.

Production / Default

software module. For each error, a value shall be defined.

action, beside reporting this development error.⌋ ()

This chapter shall list all Development Errors that can be detected within this

**[SWS\_Lin\_00213]** ⌈ The LIN Driver module shall report the development error "LIN\_E\_STATE\_TRANSITION (0x04)", when Invalid state transition occurs from the

**[SWS\_Lin\_00215]** ⌈ The LIN Driver module shall report the development error "LIN\_E\_INVALID\_CHANNEL (0x02)", when API Service used with an invalid or

**[SWS\_Lin\_00216]** ⌈ The LIN Driver module shall report the development error "LIN\_E\_INVALID\_POINTER (0x03)", when API Service is called with invalid

Production Errors

API service used without module initialization

API service used with an invalid or inactive channel

configuration pointer

current state.⌋ ()

API service called with invalid

Invalid state transition for the

API service called with a NULL

Timeout caused by hardware

**7.6.1 Development Errors**

inactive channel parameter.⌋ ()

configuration pointer.⌋ ()

parameter

current state

pointer

<span id="page-32-0"></span>error

34 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

*Short Description:* This error is reported when time out caused by hardware error occurs. *Long Description:* If a change to the LIN hardware control registers results in the need to

*Detection Criteria:* Fail A LIN hardware control register has changed and the

[LinTimeoutDuration\)](#page-58-1). *Secondary Parameters:* The LIN\_E\_TIMEOUT is only used (Fail/Pass detection is active) if a

wait for a status change, this shall be protected by a configurable time out mechanism. If such a time out is detected the LIN\_E\_TIMEOUT error shall be raised. This situation should only arise in the event of a LIN hardware unit fault and should be communicated to the rest of the

configured time (see [LinTimeoutDuration\)](#page-58-1) has elapsed

without a status change of the LIN Hardware. Pass A LIN hardware control register has changed and the status change is done within the configured time (see

change in the LIN hardware control registers does not immediately result in a status change, but it needs some time and time is

mechanism is stopped and reset, when the status change is successfully done (Pass detection) or the configured time (see

[LinTimeoutDuration\)](#page-58-1) has elapsed (Fail detection).

measureable. For such hardware, it means, the timeout mechanism is started whenever the LIN hardware register is changed. The timeout

**[SWS\_Lin\_00218]** ⌈ The LIN Driver module shall report the production or development error "LIN\_E\_TIMEOUT (value assigned by DEM)", when Timeout

caused by hardware error.⌋ ()

<span id="page-33-0"></span>**7.6.2 Runtime Errors**

<span id="page-33-1"></span>There are no runtime errors.

**7.6.3 Transient Faults** 

There are no transient faults.

<span id="page-33-2"></span>**7.6.4 Production Errors**

**7.6.4.1 LIN\_E\_TIMEOUT**

*Recommended DTC:* -

*Time Required:* 1s

*MIL illumniation:* -

⌋ ()

*Monitor Frequency:* once-per-trip

*Error Name:* LIN\_E\_TIMEOUT

system.

**[SWS\_Lin\_00290]** ⌈

35 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

**[SWS\_Lin\_00097]** ⌈ If a change to the LIN hardware control registers results in the need to wait for a status change, this shall be protected by a configurable time out

LIN\_E\_TIMEOUT error shall be raised to the [DET](#page-9-4) or [DEM.](#page-9-5) This situation should only arise in the event of a LIN hardware unit fault, and should be communicated to the

A LIN\_E\_TIMEOUT will affect the complete LIN stack in a way that the LIN driver

<span id="page-34-3"></span>**[SWS\_Lin\_00058]** ⌈ The only production error that can be reported by the LIN

mechanism (LinTimeoutDuration). If such a time out is detected the

<span id="page-34-2"></span>must be re-initialized or the LIN functionality must be switched off.

<span id="page-34-0"></span>**7.6.5 Extended Production Errors** 

<span id="page-34-1"></span>There are no extended production errors.

**7.7 Error detection**

rest of the system.⌋ ()

**7.8 Error notification**

driver is the LIN\_E\_TIMEOUT error. ⌋ ()

36 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

**[SWS\_Lin\_00245]** ⌈ The content of Lin\_GeneralTypes.h shall be protected by a

**[SWS\_Lin\_00246]** ⌈ If different LIN drivers are used, only one instance of this file has to be included in the source tree. For implementation all Lin\_GeneralTypes.h

related types in the documents mentioned before shall be considered.⌋ ()

<span id="page-35-0"></span>**8 API specification**

In this chapter all types included from other modules are listed:

*Module Header File Imported Type*

ComStack\_Types ComStack\_Types.h NetworkHandleType

Icu Icu.h Icu\_ChannelType

EcuM EcuM.h EcuM\_WakeupSourceType

Rte\_Dem\_Type.h Dem\_EventIdType

Rte\_Dem\_Type.h Dem\_EventStatusType

Lin\_GeneralTypes.h Lin\_FrameCsModelType

Lin\_GeneralTypes.h Lin\_FrameResponseType

Lin\_GeneralTypes.h Lin\_FrameDlType

Lin\_GeneralTypes.h Lin\_FramePidType

Lin\_GeneralTypes.h Lin\_SlaveErrorType

Lin\_GeneralTypes.h Lin\_StatusType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

Lin\_GeneralTypes.h Lin\_PduType

<span id="page-35-1"></span>**8.1 Imported types**

**[SWS\_Lin\_00226]**⌈

Lin\_GeneralTypes

**8.2 Type definitions**

LIN\_GENERAL\_TYPES define.⌋ ()

Dem

Std

<span id="page-35-2"></span>⌋()

37 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

LIN\_CLASSIC\_CS -- Classic checksum model

LIN\_ENHANCED\_CS -- Enhanced checksum model

<span id="page-36-0"></span>**8.2.1 Lin\_ConfigType**

*Name* Lin\_ConfigType

*Type* --

Hardware and Implementation dependent structure

specific

driver, LIN hardware unit and LIN hardware channels.

*Range* 0...0xFE -- The LIN identifier (0...0x3F) together with its two parity bits.

*Description* Represents all valid protected identifier used by Lin\_SendFrame().

*Comment* The contents of the initialization data structure are LIN hardware

This is the type of the external data structure containing the overall initialization data for the LIN driver and the SFR settings affecting the LIN channels. A pointer to such a structure is provided to the LIN driver initialization routine for configuration of the

**[SWS\_Lin\_00227]**⌈

*Kind* Structure

*Elements*

*Description*

*Available* 

<span id="page-36-1"></span>⌋()

<span id="page-36-2"></span>⌋()

*Range*

*via* Lin.h

**[SWS\_Lin\_00228]**⌈

*Kind* Type

*Derived from* uint8

**[SWS\_Lin\_00229]**⌈

*Kind* Enumeration

**8.2.2 Lin\_FramePidType**

*Name* Lin\_FramePidType

*Available via* Lin\_GeneralTypes.h

**8.2.3 Lin\_FrameCsModelType**

*Name* Lin\_FrameCsModelType

Response is generated from another node and is

Response is generated from another node and is

38 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

*Description* This type is used to specify the Checksum model to be used for the LIN Frame.

LIN\_FRAMERESPONSE\_TX -- Response is generated from this node

*Description* This type is used to specify whether the frame processor is required to transmit the

Note: For LIN master nodes, the mapping to the previous definition is as follows:

relevant for this node.

irrelevant for this node

*Available via* Lin\_GeneralTypes.h

<span id="page-37-0"></span>**8.2.4 Lin\_FrameResponseType**

*Name* Lin\_FrameResponseType

LIN\_FRAMERESPONSE\_RX --

LIN\_FRAMERESPONSE\_ IGNORE --

response part of the LIN frame.

LIN\_MASTER\_RESPONSE <-> LIN\_FRAMERESPONSE\_TX LIN\_SLAVE\_RESPONSE <-> LIN\_FRAMERESPONSE\_RX LIN\_SLAVE\_TO\_SLAVE <-> LIN\_FRAMERESPONSE\_IGNORE

*Range* 1...8 -- Data length of a LIN Frame

*Description* This type is used to specify the number of SDU data bytes to copy.

**[SWS\_Lin\_00230]**⌈

*Kind* Enumeration

*via* Lin\_GeneralTypes.h

<span id="page-37-1"></span>**8.2.5 Lin\_FrameDlType**

*Name* Lin\_FrameDlType

*Available via* Lin\_GeneralTypes.h

**[SWS\_Lin\_00231]**⌈

*Kind* Type

*Derived from* uint8

⌋()

*Range*

*Available* 

⌋()

⌋()

39 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

*Description* This Type is used to provide PID, checksum model, data length and SDU pointer from

<span id="page-38-0"></span>**8.2.6 Lin\_PduType**

<span id="page-38-1"></span>**[SWS\_Lin\_00232]**⌈

*Name* Lin\_PduType

Pid

Cs

Drc

Dl

SduPtr

*via* Lin\_GeneralTypes.h

*Type* Lin\_FramePidType

*Type* Lin\_FrameCsModelType

*Type* Lin\_FrameResponseType

*Type* Lin\_FrameDlType

Description for each element of Lin\_PduType is given in: - Section 8.2.2 for Lin\_FramePidType

> - Section 8.2.3 for Lin\_FrameCsModelType - Section 8.2.4 for Lin\_FrameResponseType

- Section 8.2.5 for Lin\_FrameDlType

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Type* uint8\*

the LIN Interface to the LIN driver.

*Kind* Structure

*Elements*

*Available* 

⌋()

LIN frame operation return value. Development or production

LIN frame operation return value. Ongoing transmission

LIN frame operation return value. Erroneous header

LIN frame operation return value. Erroneous response

LIN frame operation return value. Reception of correct

LIN frame operation return value. Ongoing reception: at least one response byte has been received, but the checksum

LIN frame operation return value. Erroneous response

LIN frame operation return value. No response byte has

LIN channel state return value. Normal operation; the related LIN channel is ready to transmit next header. No data from

LIN channel state return value. Sleep state operation; in this

previous frame available (e.g. after initialization)

state wake-up detection from slave nodes is enabled.

Mismatch between sent and read back data

Mismatch between sent and read back data

40 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

*Description* LIN operation states for a LIN channel or frame, as returned by the API service Lin\_

<span id="page-39-0"></span>**8.2.7 Lin\_StatusType**

*Name* Lin\_StatusType

LIN\_NOT\_OK --

LIN\_TX\_BUSY --

HEADER\_ERROR --

LIN\_TX\_ERROR --

LIN\_RX\_OK --

LIN\_RX\_BUSY --

LIN\_RX\_ERROR --

RESPONSE --

OPERATIONAL --

LIN\_CH\_SLEEP --

LIN\_RX\_NO\_

LIN\_

LIN\_TX\_

error occurred

LIN\_TX\_OK -- LIN frame operation return value. Successful transmission.

Identifier parity error or

Physical bus error

Physical bus error

byte has not been received.

Framing error

Overrun error

Checksum error or

Short response

been received so far.

reception such as:

(Header or Response).

transmission such as:

transmission such as:

response.

*Kind* Enumeration

**[SWS\_Lin\_00233]**⌈

*Range*

Monitoring error of transmitted data bit in

41 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

GetStatus().

*via* Lin\_GeneralTypes.h

**8.2.8 Lin\_SlaveErrorType**

*Name* Lin\_SlaveErrorType

*via* Lin\_GeneralTypes.h

**8.3 Function definitions**

LIN\_ERR\_HEADER -- Error in header

LIN\_ERR\_RESP\_CHKSUM -- Checksum error

LIN\_ERR\_NO\_RESP -- No response

LIN\_ERR\_INC\_RESP -- Incomplete response

*Description* This type represents the slave error types that are detected during header reception

LIN\_ERR\_RESP\_DATABIT --

and response transmission / reception.

<span id="page-40-2"></span>This is a list of functions provided for upper layer modules.

<span id="page-40-3"></span>**8.3.1 Services affecting the complete LIN hardware unit**

LIN\_ERR\_RESP\_STOPBIT -- Framing error in response

response

*Kind* Enumeration

**[SWS\_Lin\_91140]**⌈

*Available* 

<span id="page-40-0"></span>⌋()

*Range*

*Available* 

**8.3.1.1 Lin\_Init**

**[SWS\_Lin\_00006]**⌈

*Service Name* Lin\_Init

*Syntax* void Lin\_Init (

<span id="page-40-1"></span>⌋()

const Lin\_ConfigType\* Config

)

*Parameters (in)* Config Pointer to LIN driver configuration set.

**[SWS\_Lin\_00084]** ⌈ The function Lin\_Init shall initialize the Lin module (i.e. static variables, including flags and LIN HW Unit global hardware settings), as well as the

**[SWS\_Lin\_00150]** ⌈ The function Lin\_Init shall initialize the module according to the

**[SWS\_Lin\_00008]** ⌈ The function Lin\_Init shall invoke initializations for relevant hardware register settings common to all channels available on the LIN hardware

**[SWS\_Lin\_00190]** ⌈ The function Lin\_Init shall also invoke initializations for LIN

Lin module before having called Lin\_Init except Lin\_GetVersionInfo.⌋ ()

**[SWS\_Lin\_00106]** ⌈ The Lin module's environment shall not call any function of the

**[SWS\_Lin\_00099]** ⌈ If development error detection for the Lin module is enabled: the function Lin\_Init shall check the parameter Config for being within the allowed range. If Config is not in the allowed range, the function Lin\_Init shall raise the

**[SWS\_Lin\_00105]** ⌈ If development error detection for the Lin module is enabled: the function Lin\_Init shall check the Lin driver for being in the state LIN\_UNINIT. If the Lin driver is not in the state LIN\_UNINIT, the function Lin\_Init shall raise the

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Lin.h

LIN channels. ⌋ ()

unit.⌋ ( SRS\_Lin\_01556)

⌋(SRS\_BSW\_00406, SRS\_BSW\_00101)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Description* Initializes the LIN module.

Different sets of static configuration may have been configured.

configuration set pointed to by the parameter Config.⌋ ()

channel specific settings.⌋ ( SRS\_Lin\_01556)

development error LIN\_E\_INVALID\_POINTER.⌋ ()

development error LIN\_E\_STATE\_TRANSITION.⌋ ()

42 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

E\_OK: No error has occurred during execution of the API E\_NOT\_OK: An error has occurred during execution of the

43 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

**8.3.1.2 Lin\_CheckWakeup**

*Service Name* Lin\_CheckWakeup

)

Std\_ReturnType Lin\_CheckWakeup (

API

*Description* This function checks if a wakeup has occurred on the addressed LIN channel.

There are two methods in which wake up detection shall happen, one is from LIN controller hardware [Micro peripheral device] and/or another from LinTranceiver.

After a wake up caused by LIN bus Transceiver the function Lin\_CheckWakeup will be called by the LIN Interface module to identify the corresponding LIN channel (e.g. in case of multiple transceivers are physically connected to one MCU wake up pin) (see SWS\_LinIf\_00503). In this case, LIN Driver only plays a role on validation of this

**[SWS\_Lin\_00098]** ⌈ The function Lin\_CheckWakeup shall evaluate the wakeup on the addressed LIN channel. When a wake-up event on the addressed LIN channel (e.g. RxD pin has constant low level) is detected, the function Lin\_CheckWakeup

EcuM\_SetWakeupEvent and the Lin Interface module via LinIf\_WakeupConfirmation

**[SWS\_Lin\_00251]** ⌈ If development error detection for the LIN module is enabled: if

the channel parameter is invalid, the function Lin\_CheckWakeup shall raise the development error LIN\_E\_INVALID\_CHANNEL otherwise (if DET is disabled) return

shall notify the ECU State Manager module immediately via the

callback function.⌋ (SRS\_BSW\_00375, SRS\_Lin\_01563)

uint8 Channel

*Parameters (in)* Channel LIN channel to be addressed

**[SWS\_Lin\_00160]**⌈

*Service ID [hex]* 0x0a

*(inout)* None

*Parameters (out)* None

*Available via* Lin.h

wake up signal.

E\_NOT\_OK.⌋ ()

*Return value* Std\_Return-

Type

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Parameters* 

⌋()

44 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

**[SWS\_Lin\_00248]** ⌈ If development error detection for the LIN module is enabled: If the parameter versioninfo is a NULL pointer, the function Lin\_GetVersionInfo shall

**[SWS\_Lin\_00107]** ⌈ If development error detection for the LIN module is enabled: if the function Lin\_CheckWakeup is called before the LIN module was initialized, the function Lin\_CheckWakeup shall raise the development error LIN\_E\_UNINIT.⌋ ()

void Lin\_GetVersionInfo (

*Description* Returns the version information of this module.

information of the LIN module. The version information includes:

API.⌋ (SRS\_BSW\_00407)

 Two bytes for the vendor ID Two byte for the module ID

module.

raise the error LIN\_E\_PARAM\_POINTER.⌋ ()

consists of:

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where is stored the version information of this module.

**[SWS\_Lin\_00001]** ⌈ The function Lin\_GetVersionInfo shall return the version

Three bytes version number The numbering shall be vendor specific; it

- The major, the minor and the patch version number of the

- The AUTOSAR specification version number shall not be included. The AUTOSAR specification version number is checked during compile time and therefore not required in this

**8.3.1.3 Lin\_GetVersionInfo**

*Service Name* Lin\_GetVersionInfo

)

**[SWS\_Lin\_00161]**⌈

*Service ID [hex]* 0x01

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* Lin.h

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

⌋()

45 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

**[SWS\_Lin\_00193]** ⌈ In case of receiving data the LIN Interface has to wait for the

**[SWS\_Lin\_00192]** ⌈ The function Lin\_SendFrame shall send the header part (Break Field, Synch Byte Field and PID Field) and, depending on the direction of the frame

response, a complete LIN response part of a LIN frame on the addressed LIN

corresponding response part of the LIN frame by polling with the function

Lin\_GetStatus() after using the function Lin\_SendFrame().⌋ ()

<span id="page-44-2"></span><span id="page-44-0"></span>**8.3.2 Services affecting a single LIN channel**

Note: This service is only applicable for LIN master node (available only if the ECU

Std\_ReturnType Lin\_SendFrame (

const Lin\_PduType\* PduInfoPtr

Channel LIN channel to be addressed

PduInfoPtr Pointer to PDU containing the PID, checksum model, response

development or production error occurred.

Sends a LIN header and a LIN response, if necessary. The direction of the frame response (master response, slave response, slave-to-slave communication) is

E\_OK: Send command has been accepted. E\_NOT\_OK: Send command has not been accepted,

type, Dl and SDU data pointer

uint8 Channel,

**8.3.2.1 Lin\_SendFrame**

<span id="page-44-1"></span>**[SWS\_Lin\_00191]**⌈

*Syntax*

*Service ID [hex]* 0x04

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

channel.⌋ ()

⌋()

*(inout)* None

*(out)* None

*Available via* Lin.h

*Return value* Std\_Return-

Type

provided by the PduInfoPtr. Only used for LIN master nodes.

*(in)*

has any LIN master channel).

*Service Name* Lin\_SendFrame

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

46 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

Note: This service is only applicable for LIN master node (available only if the ECU

**[SWS\_Lin\_00194]** ⌈ The Lin module's environment shall only call Lin\_SendFrame on a channel which is in state LIN\_CH\_OPERATIONAL or in one of the sub-states of

**[SWS\_Lin\_00239]** ⌈ In case of errors during header transmission, it is up to the implementer how to handle these errors (stop/continue transmission) and to decide if

**[SWS\_Lin\_00240]** ⌈ In case of response transmission errors, the ISO 17987

not later than after the completion of the byte field containing the mismatch.

specifications describe within the frame processor state machine how to handle such errors. It is stated that a mismatch between sent and readback data shall be detected

Furthermore, ISO 17987 specifications specify that the transmission shall be aborted.

**[SWS\_Lin\_00195]** ⌈ If development error detection for the LIN module is enabled: if the function Lin\_SendFrame is called before the LIN module was initialized, the function Lin\_SendFrame shall raise the development error LIN\_E\_UNINIT otherwise

**[SWS\_Lin\_00197]** ⌈ If development error detection for the LIN module is enabled: if

development error LIN\_E\_INVALID\_CHANNEL otherwise (if DET is disabled) return

**[SWS\_Lin\_00198]** ⌈ If development error detection for the LIN module is enabled: the function Lin\_SendFrame shall check the parameter PduInfoPtr for not being a NULL pointer. If PduInfoPtr is a NULL pointer, the function Lin\_SendFrame shall raise the development error LIN\_E\_PARAM\_POINTER otherwise (if DET is disabled)

**[SWS\_Lin\_00199]** ⌈ If development error detection for the LIN module is enabled: if

**[SWS\_Lin\_00287]** ⌈ The function Lin\_SendFrame is only available if the Lin module

the LIN channel state-machine is in the state LIN\_CH\_SLEEP, the function Lin\_SendFrame shall raise the development error LIN\_E\_STATE\_TRANSITION

is configured as LIN master node on at least one channel. In a pure LIN slave configuration, this function is not available. This depends on the configuration

otherwise (if DET is disabled) return E\_NOT\_OK.⌋ ()

the channel parameter is invalid, the function Lin\_SendFrame shall raise the

LIN\_CH\_OPERATIONAL.⌋ ()

⌋ ()

E\_NOT\_OK.⌋ ()

return E\_NOT\_OK.⌋ ()

<span id="page-45-0"></span>parameters LinNodeType. ⌋ ()

has any LIN master channel).

**8.3.2.2 Lin\_GoToSleep**

**[SWS\_Lin\_00166]**⌈

the corresponding response is valid or not. ⌋ ()

(if DET is disabled) return E\_NOT\_OK.⌋ ()

E\_OK: Sleep command has been accepted E\_NOT\_OK: Sleep command has not been accepted,

development or production error occurred

The service instructs the driver to transmit a go-to-sleep-command on the

47 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

**[SWS\_Lin\_00074]** ⌈ The function Lin\_GoToSleep shall terminate ongoing frame

transmission of prior transmission requests, even if the transmission is

*Service Name* Lin\_GoToSleep

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Return value* Std\_ReturnType

sleep-command.⌋ (SRS\_Lin\_01566)

goto-sleep-command on the bus.⌋ ()

unsuccessfully completed.⌋ ()

*Service ID [hex]* 0x06

*(inout)* None

*Parameters (out)* None

*Available via* Lin.h

)

Std\_ReturnType Lin\_GoToSleep (

uint8 Channel

*Parameters (in)* Channel LIN channel to be addressed

addressed LIN channel.

Only used for LIN master nodes.

**[SWS\_Lin\_00089]** ⌈ The function Lin\_GoToSleep shall send a go-to-sleepcommand on the addressed LIN channel as defined in LIN Specification 2.1.⌋ ()

[**SWS\_Lin\_00266**]⌈ The function Lin\_GoToSleep shall set the channel state to LIN\_CH\_SLEEP\_PENDING, even in case of an erroneous transmission of the go-to-

**[SWS\_Lin\_00220]** ⌈ If wake-up detection is supported by configuration parameter LinChannelWakeupSupport , then the function Lin\_GoToSleep shall enable the wake-up detection, even in case of an erroneous transmission of the go-to-sleep-

**[SWS\_Lin\_00221]** ⌈ The function Lin\_GoToSleep shall optionally set the LIN

of an erroneous transmission of the go-to-sleep-command.⌋ ()

hardware unit to reduced power operation mode (if supported by HW), even in case

[**SWS\_Lin\_00255**]⌈ The LIN channel shall enter the state LIN\_CH\_SLEEP the next time Lin\_GetStatus is called, independent of the success of the transmission of the

*Syntax*

*Parameters* 

*Description*

command.⌋ ()

⌋()

48 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

**[SWS\_Lin\_00095]** ⌈ The function Lin\_GoToSleepInternal shall set the channel state

E\_OK: Command has been accepted E\_NOT\_OK: Command has not been accepted,

development or production error occurred

Sets the channel state to LIN\_CH\_SLEEP, enables the wake-up detection and optionally sets the LIN hardware unit to reduced power operation mode (if

**[SWS\_Lin\_00129]** ⌈ If development error detection for the LIN module is enabled: if

**[SWS\_Lin\_00131]** ⌈ If development error detection for the LIN module is enabled:

**[SWS\_Lin\_00288]** ⌈ The function Lin\_GotoSleep is only available if the Lin module

is configured as LIN master node on at least one channel. In a pure LIN slave configuration, this function is not available. This depends on the configuration

Std\_ReturnType Lin\_GoToSleepInternal (

the function Lin\_GoToSleep is called before the LIN module was initialized, the function Lin\_GoToSleep shall raise the development error LIN\_E\_UNINIT.⌋ ()

the function Lin\_GoToSleep shall raise the development error LIN\_E\_INVALID\_CHANNEL if the channel parameter is invalid.⌋ ()

<span id="page-47-0"></span>parameters LinNodeType. ⌋ ()

**8.3.2.3 Lin\_GoToSleepInternal**

*Service Name* Lin\_GoToSleepInternal

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Return value* Std\_ReturnType

supported by HW).

uint8 Channel

*(in)* Channel LIN channel to be addressed

**[SWS\_Lin\_00167]**⌈

*Syntax*

*Service ID [hex]* 0x09

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

⌋()

*(inout)* None

*(out)* None

*Available via* Lin.h

to LIN\_CH\_SLEEP.⌋ ()

49 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

**[SWS\_Lin\_00137]** ⌈ If development error detection for the LIN module is enabled: if the function Lin\_Wakeup is called before the LIN module was initialized, the function

Lin\_Wakeup shall raise the development error LIN\_E\_UNINIT.⌋ ()

*Description* Generates a wake up pulse and sets the channel state to LIN\_CH\_

E\_OK: Wake-up request has been accepted E\_NOT\_OK: Wake-up request has not been accepted,

development or production error occurred

**[SWS\_Lin\_00222]** ⌈ The function Lin\_GoToSleepInternal shall enable the wake-up.

**[SWS\_Lin\_00223]** ⌈ The function Lin\_GoToSleepInternal shall optionally set the LIN

**[SWS\_Lin\_00133]** ⌈ If development error detection for the LIN module is enabled: if the function Lin\_GoToSleepInternal is called before the LIN module was initialized,

**[SWS\_Lin\_00135]** ⌈ If development error detection for the LIN module is enabled:

hardware unit to reduced power operation mode (if supported by HW).⌋ ()

the function Lin\_GoToSleepInternal shall raise the development error

the function Lin\_GoToSleepInternal shall raise the development error LIN\_E\_INVALID\_CHANNEL if the channel parameter is invalid.⌋ ()

Std\_ReturnType Lin\_Wakeup (

uint8 Channel

*Parameters (in)* Channel LIN channel to be addressed

OPERATIONAL.

⌋ ()

LIN\_E\_UNINIT.⌋ ()

<span id="page-48-0"></span>**8.3.2.4 Lin\_Wakeup**

**[SWS\_Lin\_00169]**⌈

*Service ID [hex]* 0x07

*(inout)* None

*Parameters (out)* None

*Available via* Lin.h

*Syntax*

*Parameters* 

⌋()

*Service Name* Lin\_Wakeup

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

*Return value* Std\_ReturnType

)

50 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

[**SWS\_Lin\_00257**] ⌈The function Lin\_WakeupInternal sets the addressed LIN channel to state LIN\_CH\_OPERATIONAL without generating a wake up pulse.⌋()

E\_OK: Wake-up request has been accepted E\_NOT\_OK: Wake-up request has not been accepted,

development or production error occurred

*Description* Sets the channel state to LIN\_CH\_OPERATIONAL without generating a wake up

**[SWS\_Lin\_00139]** ⌈ If development error detection for the LIN module is enabled:

**[SWS\_Lin\_00140]** ⌈ If development error detection for the LIN module is enabled:

LIN\_E\_STATE\_TRANSITION if the LIN channel state-machine is not in the state

Std\_ReturnType Lin\_WakeupInternal (

**Note:** The Lin driver's environment shall only call Lin\_Wakeup when the LIN channel

LIN\_E\_INVALID\_CHANNEL if the channel parameter is invalid or the channel is

the function Lin\_Wakeup shall raise the development error

the function Lin\_Wakeup shall raise the development error

uint8 Channel

*Parameters (in)* Channel LIN channel to be addressed

inactive.⌋ ()

LIN\_CH\_SLEEP. ⌋ ()

<span id="page-49-0"></span>**[SWS\_Lin\_00256]**⌈

*Service ID [hex]* 0x0b

*(inout)* None

*(out)* None

*Available via* Lin.h

*Return value* Std\_Return-

Type

pulse.

*Syntax*

*Parameters* 

*Parameters* 

⌋()

is in state LIN\_CH\_SLEEP.

**8.3.2.5 Lin\_WakeupInternal**

*Service Name* Lin\_WakeupInternal

)

*Sync/Async* Asynchronous

*Reentrancy* Non Reentrant

51 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

*(out)* Lin\_SduPtr Pointer to pointer to a shadow buffer or memory mapped LIN

LIN\_TX\_OK: Successful transmission

Hardware receive buffer where the current SDU is stored.

LIN\_NOT\_OK: Development or production error occurred

LIN\_TX\_BUSY: Ongoing transmission (Header or Response)

LIN\_TX\_HEADER\_ERROR: Erroneous header transmission such

- Mismatch between sent and read back data

**[SWS\_Lin\_00258]** ⌈ If development error detection for the LIN module is enabled: if the function Lin\_WakeupInternal is called before the LIN module was initialized, the function Lin\_WakeupInternal shall raise the development error LIN\_E\_UNINIT.⌋ ()

**[SWS\_Lin\_00259]** ⌈ If development error detection for the LIN module is enabled:

**[SWS\_Lin\_00260]** ⌈ If development error detection for the LIN module is enabled:

LIN\_E\_STATE\_TRANSITION if the LIN channel state-machine is not in the state

**Note:** The Lin driver's environment shall only call Lin\_WakeupInternal when the LIN

Note: This service is only applicable for LIN master node (available only if the ECU

LIN\_E\_INVALID\_CHANNEL if the channel parameter is invalid or the channel is

the function Lin\_WakeupInternal shall raise the development error

the function Lin\_WakeupInternal shall raise the development error

Lin\_StatusType Lin\_GetStatus (

uint8 Channel, uint8\*\* Lin\_SduPtr

*(in)* Channel LIN channel to be checked

as:

inactive.⌋ ()

LIN\_CH\_SLEEP. ⌋ ()

<span id="page-50-0"></span>**8.3.2.6 Lin\_GetStatus**

**[SWS\_Lin\_00168]**⌈

*Syntax*

*Service ID [hex]* 0x08

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*Return value* Lin\_Status-

Type

has any LIN master channel).

*Service Name* Lin\_GetStatus

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

channel is in state LIN\_CH\_SLEEP.

52 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

- Identifier parity error or Physical bus error

LIN\_RX\_OK: Reception of correct response

- Checksum error or Short response

detection from slave nodes is enabled.

- Physical bus error

far

Only used for LIN master nodes.

**[SWS\_Lin\_00091]** ⌈ The function Lin\_GetStatus shall return the current

LIN\_TX\_HEADER\_ERROR, LIN\_TX\_ERROR, LIN\_RX\_OK, LIN\_RX\_BUSY, LIN\_RX\_ERROR , LIN\_RX\_NO\_RESPONSE and LIN\_OPERATIONAL are sub-

**[SWS\_Lin\_00092]** ⌈ If a SDU has been successfully received, the function Lin\_GetStatus shall store the SDU in a shadow buffer or memory mapped LIN Hardware receive buffer referenced by Lin\_SduPtr. The buffer will only be valid and

**[SWS\_Lin\_00238]** ⌈ The function Lin\_GetStatus shall return LIN\_TX\_OK, when - A Master Response Type frame is send and LIN header as well as LIN

- A Slave to Slave Response Type frame is send and the LIN header of the frame

**[SWS\_Lin\_00141]** ⌈ If development error detection for the LIN module is enabled: if

function Lin\_GetStatus shall raise the development error LIN\_E\_UNINIT otherwise (if

**[SWS\_Lin\_00143]** ⌈ If development error detection for the LIN module is enabled: if the channel parameter is invalid or the channel is inactive, the function Lin\_GetStatus shall raise the development error LIN\_E\_INVALID\_CHANNEL otherwise (if DET is

the function Lin\_GetStatus is called before the LIN module was initialized, the

**[SWS\_Lin\_00200]** ⌈ The return states LIN\_TX\_OK, LIN\_TX\_BUSY,

transmission, reception or operation status of the LIN driver.⌋ ()

states of the channel state LIN\_CH\_OPERATIONAL.⌋ ()

must be read until the next [Lin\\_SendFrame](#page-44-1) function call.⌋ ()

response of the frame are transmitted successfully or

is transmitted successfully.⌋ ()

DET is disabled) return LIN\_NOT\_OK.⌋ ()

disabled) return LIN\_NOT\_OK. ⌋ ()

*Description* Gets the status of the LIN driver.

*Available via* Lin.h

⌋()

LIN\_TX\_ERROR: Erroneous response transmission such as: - Mismatch between sent and read back data

LIN\_RX\_BUSY: Ongoing reception: at least one response byte has

LIN\_RX\_ERROR: Erroneous response reception such as: - Framing error - Overrun error

LIN\_RX\_NO\_RESPONSE: No response byte has been received so

LIN\_OPERATIONAL: Normal operation; the related LIN channel is woken up from the LIN\_CH\_SLEEP and no data has been sent. LIN\_CH\_SLEEP: Sleep state operation; in this state wake-up

been received, but the checksum byte has not been received

53 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

during CheckWakeup or after power on by bus.

This chapter defines all interfaces which are required to fulfill the core functionality of

can safely ignore the return value.

Called by SW-Cs or BSW modules to report monitor status information to the Dem. BSW modules calling Dem\_SetEventStatus

The LIN Driver or LIN Transceiver Driver will call this function to report the wake up source after the successful wakeup detection

**[SWS\_Lin\_00144]** ⌈ If development error detection for the LIN module is enabled: the function Lin\_GetStatus shall check the parameter Lin\_SduPtr for not being a NULL pointer. If Lin\_SduPtr is a NULL pointer, the function Lin\_GetStatus shall raise the development error LIN\_E\_PARAM\_POINTER otherwise (if DET is disabled)

**[SWS\_Lin\_00289]** ⌈ The function Lin\_GetStatus is only available if the Lin module is

configured as LIN master node on at least one channel. In a pure LIN slave configuration, this function is not available. This depends on the configuration

return LIN\_NOT\_OK.⌋ ()

<span id="page-52-0"></span>parameters LinNodeType. ⌋ ()

**8.4 Call-back notifications**

**8.5 Scheduled functions**

**8.6 Expected Interfaces**

**8.6.1 Mandatory Interfaces**

the module.

Dem\_SetEvent-

EcuM\_Set-

LinIf\_Wakeup-

⌋()

**[SWS\_Lin\_00234]**⌈

*API Function Header* 

Status Dem.h

Confirmation LinIf.h

<span id="page-52-1"></span>There are no callback functions within the LIN driver.

<span id="page-52-2"></span>There are no scheduled functions within the LIN driver

*File Description*

WakeupEvent EcuM.h Sets the wakeup event.

<span id="page-52-3"></span>In this chapter all interfaces required from other modules are listed.

54 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

There is no configurable target for the LIN driver. The LIN driver always reports to

This chapter defines all interfaces which are required to fulfill an optional functionality

This callout is called by the EcuM to poll a wakeup source. It shall also be called by the ISR of a wakeup source to set up the PLL and check other wakeup sources that may be connected to the same

The LIN Driver will call this function to report a received LIN header. This function is only applicable for LIN slave nodes (available only if

The LIN Driver will call this function to report a detected error event during header or response processing. This function is only applicable for LIN slave nodes (available only if the ECU has any

The LIN Driver will call this function to report a successfully received response and provides the reception data to the LIN Interface. This function is only applicable for LIN slave nodes (available only if the

The LIN Driver will call this function to report a successfully transmitted response. This function is only applicable for LIN slave

nodes (available only if the ECU has any LIN slave channel).

<span id="page-53-0"></span>**8.6.2 Optional Interfaces**

*API Function Header File Description*

EcuM\_ Externals.h

Error Det.h Service to report development errors.

interrupt.

Notification Icu.h This function disables the notification of a channel.

LIN slave channel).

**[SWS\_Lin\_00176]** ⌈ The Lin module shall invoke the callback function

when a valid LIN wake-up pulse has been detected.⌋ ()

<span id="page-53-1"></span>(see configuration parameter LinChannelWakeUpSupport).

Notification Icu.h This function enables the notification on the given channel.

the ECU has any LIN slave channel).

ECU has any LIN slave channel).

EcuM\_CheckWakeup from within the wake-up ISR of the corresponding LIN channel

A wake-up ISR can only be raised if supported by the LIN hardware. Therefore, EcuM\_CheckWakeup is supported if at least for one channel wake-up is supported

of the module.

Det\_Report-

EcuM\_Check-Wakeup

Icu\_Disable-

Icu\_Enable-

LinIf\_Header-

LinIf\_LinError-

LinIf\_Rx-

LinIf\_Tx-

Restrictions:

LIN interface.

⌋()

Indication LinIf.h

Indication LinIf.h

Indication LinIf.h

Confirmation LinIf.h

**8.6.3 Configurable interfaces**

**[SWS\_Lin\_00235]**⌈

> «Peripheral» LinController/UART

Interrupt()

Copy byte from UART Hardware to buffer()

[Complete frame for this ECU has been received]:Set flag()

[If HW Buffer is not accessible from COM]:Copy Data from Hardware to frame

buffer in RAM()

Interrupt()

55 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

Check Flag()

**Figure 9-1: LIN Frame Receiving Sequence Chart for LIN Master**

Complete sequence diagrams for transmission, reception and error handling can be

«module» Lin

loop Per received byte

Lin\_GetStatus()

Lin\_GetStatus(Lin\_StatusType, uint8, uint8\*\*\*)

Lin\_GetStatus()

Lin\_GetStatus(Lin\_StatusType, uint8, uint8\*\*\*)

<span id="page-54-0"></span>**9 Sequence diagrams**

**9.1 Receiving a LIN Frame**

<span id="page-54-2"></span>**9.1.1 LIN Master**

User

alt Hardware support [Hardware LIN Controller]

[Simple UART]

<span id="page-54-1"></span>found in the LIN Interface Specification [\[8\].](#page-11-5)

> «Peripheral» LinController/UART

Interrupt()

[If HW Buffer is not accessible from COM]:Copy Data from Hardware to frame buffer in RAM()

Copy byte from UART Hardware to buffer()

Interrupt()

[Complete frame for this ECU has been received]:Set flag()

56 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

**Figure 9-2: LIN Frame Receiving Sequence Chart for LIN Slave**

«module» Lin

<span id="page-55-0"></span>**9.1.2 LIN Slave**

alt Hardware support [Hardware LIN Controller]

[Simple UART]

loop Per received byte

opt Last byte received

LinIf\_RxIndication(Lin\_SduPtr)

LinIf\_RxIndication(Lin\_SduPtr)

User

57 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

<span id="page-56-0"></span>**10 Configuration specification**

**10.1How to read this chapter**

specific.⌋ (SRS\_BSW\_00159)

(SRS\_BSW\_00167)

driver etc.)⌋()

fundamentals.

*SWS\_BSWGeneral.*

LIN driver.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter 10.1 describes

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

**[SWS\_Lin\_00029]** ⌈ The code configurator of the LIN driver is LIN hardware Unit

**[SWS\_Lin\_00039]** ⌈ Values that can be configured are hardware dependent. Therefore, the rules and constraints cannot be given in the standard. ⌋

**[SWS\_Lin\_00224]** ⌈ The configuration tool is responsible to do a static configuration checking, also regarding dependencies between modules (e.g. Port driver, MCU

**[SWS\_Lin\_00269]** ⌈The Lin Driver module shall reject configurations with partition

<span id="page-56-1"></span>Chapter 10.3 specifies published information of the module LIN driver.

<span id="page-56-2"></span>**10.2 Containers and configuration parameters**

The following chapters summarize all configuration parameters. The described parameters are inputs for the LIN driver configurator.

mappings which are not supported by the implementation.⌋()

> LinChannelBaudRate: EcucIntegerParamDef max = 20000 min = 1000

+parameter

LinClockRef: EcucReferenceDef

McuClockReferencePoint: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1 *(from MCU)*

+destination

LinChannel: EcucParamConfContainerDef

+subContainer

+parameter

LinGlobalConfig: EcucParamConfContainerDef

+container

LinChannelWakeupSupport: EcucBooleanParamDef

LinChannelEcuMWakeupSource: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

EcuMWakeupSource: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 32 *(from EcuM)*

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-specific error

+destination

+reference

upperMultiplicity = \* lowerMultiplicity = 1

58 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

references.

LinGeneral 1 This container contains the parameters related to each LIN Driver Unit.

LinGlobalConfig 1 This container contains the global configuration parameter of the Lin driver.

Lin: EcucModuleDef

LinDemEventParameterRefs: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

LIN\_E\_TIMEOUT: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

+reference

MASTER: EcucEnumerationLiteralDef

+literal

LinChannelId: EcucIntegerParamDef symbolicNameValue = true min = 0 max = 65535

> LinNodeType: EcucEnumerationParamDef

> > +literal

**Figure 10-1: Configuration structure for the LIN driver**

+parameter

+parameter

SLAVE: EcucEnumerationLiteralDef

LinChannelEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1

+reference

upperMultiplicity = \* lowerMultiplicity = 0

LinGeneral: EcucParamConfContainerDef

LinDevErrorDetect: EcucBooleanParamDef defaultValue = false

+parameter

EcucPartition: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \* *(from EcucPartition)*

*Module Name Lin*

*Post-Build Variant Support* true

LinDemEventParameterRefs 0..1

*Included Containers* 

LinIndex: EcucIntegerParamDef min = 0 max = 255

+parameter

+reference

LinEcucPartitionRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

<span id="page-57-0"></span>**10.2.1 Lin**

LinVersionInfoApi: EcucBooleanParamDef defaultValue = false

+parameter

LinTimeoutDuration: EcucIntegerParamDef min = 0 max = 65535

+parameter

+destination

*SWS Item* **ECUC\_Lin\_00190 :** 

*Module Description* Configuration of the Lin (LIN driver) module.

*Container Name Multiplicity Scope / Dependency* 

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

+container +container

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1 *(from Dem)*

+destination

59 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

<span id="page-58-0"></span>**10.2.2 LinGeneral**

*SWS Item* **ECUC\_Lin\_00183 :** 

*SWS Item* **ECUC\_Lin\_00066 :**  *Name* LinDevErrorDetect

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* This container contains the parameters related to each LIN Driver Unit.

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

present it shall have the Id 0.

*Link time* -- *Post-build time* --

*Description* Specifies the maximum number of loops for blocking function until a timeout is raised in short term wait loops

> *Link time* -- *Post-build time* --

*Description* Specifies the InstanceId of this module instance. If only one instance is

true: detection and notification is enabled.

false: detection and notification is disabled.

*Container Name* LinGeneral

*Parent Container* LinGeneral

*Parent Container* Lin

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* LinIndex *Parent Container* LinGeneral

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* LinGeneral

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Lin\_00067 :** 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

<span id="page-58-1"></span>*SWS Item* **ECUC\_Lin\_00093 :**  *Name* LinTimeoutDuration

*Type* EcucIntegerParamDef

*Multiplicity* 1

*SWS Item* **ECUC\_Lin\_00179 :** 

*Type* EcucIntegerParamDef

60 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

*Name* LinVersionInfoApi *Parent Container* LinGeneral

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* LinGeneral

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Lin\_00069 :** 

*SWS Item* **ECUC\_Lin\_00180 :**  *Name* LinChannelBaudRate

*Type* EcucIntegerParamDef

*Container Name* LinChannel *Parent Container* LinGlobalConfig

*Parent Container* LinChannel

*Range* 1000 .. 20000

*Post-Build Variant* 

*No Included Containers* 

<span id="page-59-0"></span>**10.2.3 LinChannel**

*Configuration Parameters* 

*Multiplicity* 1

*Class* 

in. ⌋()

*SWS Item* **ECUC\_Lin\_00192 :**  *Name* LinEcucPartitionRef

*Type* Reference to [ EcucPartition ]

*Description* Switches the Lin\_GetVersionInfo function ON or OFF.

*Link time* -- *Post-build time* --

*Description* Maps the Lin driver to zero or multiple ECUC partitions to make the

independent instance in each of the partitions.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

**[SWS\_Lin\_CONSTR\_00270]** ⌈The module will operate as an independent instance in each of the partitions, means the called API will only target the partition it is called

*Description* This container contains the configuration (parameters) of the LIN

Controller(s).

*Description* Specifies the baud rate of the LIN channel

*Value Configuration Class Pre-compile time* X All Variants

modules API available in this partition. The Lin driver will operate as an

*Value Configuration Class Pre-compile time* X All Variants

61 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

*Description* Maps one single Lin channel to zero or one ECUC partitions. The ECUC

partition referenced is a subset of the ECUC partitions where the Lin driver

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* LinChannelId *Parent Container* LinChannel

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Parent Container* LinChannel

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Lin\_00191 :** 

*Type* EcucEnumerationParamDef

scope: local

*Name* LinChannelEcucPartitionRef

*SWS Item* **ECUC\_Lin\_00193 :** 

*Parent Container* LinChannel

*Name* LinNodeType *Parent Container* LinChannel

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Lin\_00182 :**  *Name* LinChannelWakeupSupport

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Lin\_00181 :** 

the LIN SWS.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Range* MASTER Master node

*Description* Specifies the LIN node type of this channel.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Post-build time* X VARIANT-POST-BUILD

*Description* Identifies the LIN channel. Replaces LIN\_CHANNEL\_INDEX\_NAME from

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Description* Specifies if the LIN hardware channel supports wake up functionality

*Link time* -- *Post-build time* --

SLAVE Slave node

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

62 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

The configuration parameter LinChannelWakeupSupport can be ignored during

is mapped to.

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* This parameter contains a reference to the Wakeup Source for this

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Type* Symbolic name reference to [ EcuMWakeupSource ]

*Value Configuration Class Pre-compile time* X All Variants

driver configuration.

*Type* Reference to [ McuClockReferencePoint ]

controller as defined in the ECU State Manager.

*Pre-compile time* X All Variants

dependency: ECU State Manager Wakeup Sources

*Post-build time* X VARIANT-POST-BUILD

dependency: LIN clock source configuration in MCU Driver

*Description* Reference to the LIN clock source configuration, which is set in the MCU

*Type* Reference to [ EcucPartition ]

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*Parent Container* LinChannel

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* LinClockRef *Parent Container* LinChannel

*Scope / Dependency* scope: local

*Multiplicity* 1

*No Included Containers* 

validation of wakeup signal.

*Post-Build Variant Value* true

*SWS Item* **ECUC\_Lin\_00094 :** 

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Lin\_00185 :** 

*Name* LinChannelEcuMWakeupSource

*Post-Build Variant* 

*Class* 

63 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* Reference to the DemEventParameter which shall be issued when the

**[SWS\_Lin\_CONSTR\_00278]** ⌈The ECUC partitions referenced by

**[SWS\_Lin\_CONSTR\_00279]** ⌈LinChannel and LinTrcvChannel of one communication channel shall all reference the same ECUC partition. ⌋ ()

LinEcucPartitionRef. ⌋()

<span id="page-62-0"></span>**10.2.4 LinGlobalConfig**

*Parent Container* Lin

*Configuration Parameters* 

*Included Containers* 

one of these ECUC partitions as well.⌋()

*SWS Item* **ECUC\_Lin\_00184 :**  *Container Name* LinGlobalConfig

<span id="page-62-1"></span>**10.2.5 LinDemEventParameterRefs**

*Parent Container* Lin

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Description* 

*SWS Item* **ECUC\_Lin\_00188 :** 

*SWS Item* **ECUC\_Lin\_00189 :**  *Name* LIN\_E\_TIMEOUT

*Parent Container* LinDemEventParameterRefs

*Container Name* LinDemEventParameterRefs

specific error references.

*Type* Symbolic name reference to [ DemEventParameter ]

*Container Name Multiplicity Scope / Dependency* 

LinChannelEcucPartitionRef shall be a subset of the ECUC partitions referenced by

**[SWS\_Lin\_CONSTR\_00291]** ⌈If LinEcucPartitionRef references one or more ECUC partitions, LinChannelEcucPartitionRef shall have a multiplicity of one and reference

*Description* This container contains the global configuration parameter of the Lin driver.

LinChannel 1..\* This container contains the configuration (parameters) of the LIN Controller(s).

> Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

> error "Timeout caused by hardware error" has occurred. If the reference is

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

error occurs. The EventId is taken from the referenced

not configured the error shall be reported as DET error.

64 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

**10.3Published Information**

<span id="page-63-0"></span>*No Included Containers* 

*Link time* -- *Post-build time* --

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

65 of 65 Document ID 72: AUTOSAR\_SWS\_LINDriver - AUTOSAR confidential -

<span id="page-64-0"></span>**11 Not applicable requirements**

SRS\_Lin\_01596, SRS\_Lin\_01597)

**[SWS\_Lin\_00999]** ⌈ These requirements are not applicable to this specification. ⌋ (SRS\_BSW\_00307, SRS\_BSW\_00312, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00353, SRS\_BSW\_00357, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00361, SRS\_BSW\_00373, SRS\_BSW\_00378, SRS\_BSW\_00383, SRS\_BSW\_00395, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00413, SRS\_BSW\_00415, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00005, SRS\_BSW\_00007, SRS\_BSW\_00162,

SRS\_BSW\_00168, SRS\_Lin\_01551, SRS\_Lin\_01568, SRS\_Lin\_01569, SRS\_Lin\_01570, SRS\_Lin\_01564, SRS\_Lin\_01546, SRS\_Lin\_01561, SRS\_Lin\_01549, SRS\_Lin\_01571, SRS\_Lin\_01514, SRS\_Lin\_01515, SRS\_Lin\_01502, SRS\_Lin\_01558, SRS\_Lin\_01523, SRS\_Lin\_01540, SRS\_Lin\_01545, SRS\_Lin\_01534, SRS\_Lin\_01574, SRS\_Lin\_01539, SRS\_Lin\_01544, SRS\_Lin\_01590, SRS\_Lin\_01594, SRS\_Lin\_01595,