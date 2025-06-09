1 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

**Document Change History**

**Document Title** Specification of LIN State

Manager

Editorial changes

Final to published

ISO 17987:2016 Editorial changes

Editorial changes

obsolete

General

Editorial changes

configuration

Editorial changes

 Minor bug fixes Editorial changes

documentation

Changed Document Status from

 LIN Slave support (CONC\_631) Replaced references to Lin 2.1 by

 LINSM\_E\_CONFIRMATION\_TIME OUT changed to Runtime Error

 Modified header file structure Debugging support marked as

Removed NULL pointer check

Corrections in ECU parameter

Removed chapter(s) on change

requirement and moved to BSW

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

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

**Document Identification No** 255

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

LIN wakeup and sleep mode

Added post-build configuration

 Added completion of Production error concept in Com Stack Removed local network index

Post-build configuration variant

 Module version check changed according SRS\_General

TrcvModeType definition moved

 Controlling of I-PDU groups has been moved to the BSW Mode

Interface to the LIN Transceiver

module has been introduced since LIN Transceiver driver is a new

SRS\_BSW\_00004

from LinIf to LinTrcv

Manager module

module in release 4.0 Legal disclaimer revised

Legal disclaimer revised

Initial Release

handling corrected

support

added

**Document Change History**

**Date Release Changed by Change Description**

Administration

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

2007-12-21 3.0.1 AUTOSAR

2 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

3 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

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

6 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

<span id="page-5-0"></span>**1 Introduction and functional overview**

The LIN State Manager is designed to be hardware independent.

and lower module LIN Interface [\[7\]](#page-8-4) (LinIf).

**1.1 Architectural overview**

architecture as shown below.

protocol.

specification [\[14\].](#page-8-5)

This specification specifies the functionality, API and the configuration of the

AUTOSAR Basic Software module LIN State Manager (LinSM). The LinSM together with the LIN Interface, LIN driver, LIN Transceiver driver forms the complete LIN

The LinSM is dependent on upper module Communication Manager [\[11\]](#page-8-3) (ComM)

It is assumed that the reader is familiar with the ISO 17987 specification [\[14\].](#page-8-5) This

requirements are described in text prefixed with a requirement tag (e.g. LINSM042).

document will not describe functionality already described in the ISO 17987

Note that figures in this document are not regarded as requirements. All

The Layered Software Architecture [\[1\]](#page-8-6) positions the LinSM within the BSW

<span id="page-5-1"></span>Text not prefixed with a requirement shall be seen as informative text.

7 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

**Figure 2 – AUTOSAR BSW software architecture - LIN stack scope**

Communication Hardware Abstraction

LIN Interface

PDU Router

Communication Services

AUTOSAR COM Diagnostic Com. LIN State Manager Manager

Communication Drivers

Driver for ext. LIN ASIC

LIN Driver

SCI

Switching schedule tables when requested by the upper layer(s) (for LIN

Go to sleep and wake up handling, when requested by the upper layer(s) or

The LinSM is responsible for the control flow of the LIN Bus.

Notification to upper layers when new state is entered.

<span id="page-6-0"></span>**1.2 Functional overview**

**µC**

master node only).

indicated by the lower layer(s)

LIN Transceiver Driver

This means:

8 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

found in the ISO 17987 specification [\[14\].](#page-8-5)

*Description:*

AUTOSAR Automotive Open System Architecture

DCM Diagnostic Communication Manager

API Application Program Interface

DEM Diagnostic Event Manager

ISR Interrupt Service Routine

LIN Local Interconnect Network

RAM Random Access memory RTE Run Time Environment

SWS Software Design Specification

UML Universal Modelling Language URL Uniform Resource Locator

XML Extensible Markup Language

WPII Work Package in AUTOSAR phase 2

MCAL Microcontroller Abstraction Layer

SPAL Standard Peripheral Abstraction Layer SRS Software Requirement Specification

UART Universal Asynchronous Receiver Transmitter

DET Default Error Tracer ECU Electric Control Unit

ID Identifier

LinIf LIN Interface

RX Receive

SW Software

TX Transmit

PDU Protocol Data Unit

TP Transport Protocol

BSW Basic Software BswM BSW Mode Manager ComM Communication Manager

*Abbreviation / Acronym:*

Acronyms and abbreviations used in this document. Additional abbreviations can be

Jitter Difference between longest delay and shortest delay (e.g. Worst case

execution time – Best case execution time)

LinSM LIN State Manager (the subject of this document)

9 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

<span id="page-8-5"></span>[14] ISO 17987:2016 (all parts), Road vehicles -- Local Interconnect

<span id="page-8-0"></span>**3 Related documentation**

<span id="page-8-6"></span>[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

<span id="page-8-12"></span>[2] Layered Software Architecture,

AUTOSAR\_SRS\_BSWGeneral.pdf

<span id="page-8-13"></span>[4] Specification of Standard Types AUTOSAR\_SWS\_StandardTypes.pdf

[6] Requirements on LIN AUTOSAR\_SRS\_LIN.pdf

<span id="page-8-4"></span>[7] Specification of LIN Interface AUTOSAR\_SWS\_LINInterface.pdf

<span id="page-8-9"></span>[5] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer.pdf

<span id="page-8-10"></span>[8] Specification of Diagnostic Event Manager AUTOSAR\_SWS\_ DiagnosticEventManager.pdf

<span id="page-8-3"></span>[11] Specification of Communication Manager

AUTOSAR\_SWS\_BSWModeManager.pdf

**3.2 Related standards and norms**

<span id="page-8-11"></span>[12] Specification of Basic Software Mode Manager

<span id="page-8-7"></span>[13] General Specification of Basic Software Modules

[9] Specification of ECU Configuration AUTOSAR\_TPS\_ECUConfiguration.pdf

<span id="page-8-8"></span>[10] Specification of LIN Driver AUTOSAR\_SWS\_LINDriver.pdf

AUTOSAR\_SWS\_COMManager.pdf

<span id="page-8-2"></span>AUTOSAR\_SWS\_BSWGeneral.pdf

Network (LIN)

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

<span id="page-8-1"></span>**3.1 Input documents** 

10 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

AUTOSAR provides a General Specification on Basic Software modules [\[13\]](#page-8-7) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

BSW General), which is also valid for LIN State Manager.

required specification for LIN State Manager.

<span id="page-9-0"></span>**3.3 Related specification**

11 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-2"></span>there are no schedule tables for LIN slave node.

**4.2 Applicability to car domains**

There is at most one instance of the LinSM in each ECU. If the underlying LIN Driver [\[10\]](#page-8-8) supports multiple networks, the LinSM may be LIN master or LIN slave on more

All references to (switching of) schedule tables do only apply to LIN master node;

This specification is applicable to all car domains, where LIN is used.

<span id="page-10-1"></span>**4.1 Limitations**

than one cluster.

12 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

<span id="page-11-0"></span>**5 Dependencies to other modules**

figure is complete but is not regarded as requirement.

are not listed.

**[SWS\_LinSM\_00001]** ⌈LIN Interface – LinIf⌋ (SRS\_BSW\_00384)

This section describes the relations to other modules within the basic software. It describes the services that are used from these modules. [Figure 3](#page-12-2) shows the modules that are required or optional for the realization of the LinSM module. The

To be able for the LinSM module to operate the following modules will be interfaced:

**[SWS\_LinSM\_00085]** ⌈Diagnostic Event Manager – DEM⌋ (SRS\_BSW\_00384)

**[SWS\_LinSM\_00105]** ⌈Communication Manager – ComM⌋ (SRS\_BSW\_00384)

Note that modules that are using the interface (except callbacks) from this module

**[SWS\_LinSM\_00086]** ⌈Default Error Tracer – DET⌋ (SRS\_BSW\_00384)

**[SWS\_LinSM\_00196]** ⌈BSW Mode Manager - BswM⌋ (SRS\_BSW\_00384)

**Det\_ReportError**

**LinIf\_SetTrcv Mode**

**LinIf\_LinSM**

**Det\_ReportRuntimeError**

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«mandatory»

«optional»

«optional»

**ComM\_BusSM**

**BswM\_LinSM\_CurrentState**

**BswM\_LinSM\_CurrentSchedule**

**LinIf\_Wakeup**

**LinIf\_GotoSleep**

13 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

**Figure 3 Dependencies to other modules**

In principle, there is no requirement that specific modules shall call the interfaces of

The LinSM module does contain access of shared data with above or below modules (using the API). The data that is shared will not need a help of the OS to protect the data for consistency (there are no array accesses, only simple type accesses). However, there may be reentrant functions that access the same data in the LinSM

<span id="page-12-1"></span>the LinSM module. Below, the normal users of LinSM module are listed.

module. It is up to the implementer to solve these accesses.

**LinSm**

**LinSm\_ScheduleSwitch**

**LinSm\_Cbk**

**LinSM\_SchM**

«realize»

«realize»

«realize»

<span id="page-12-2"></span><span id="page-12-0"></span>**5.1 Relation to Upper layers**

**5.1.1 Operating System**

«realize»

«realize»

«realize»

**LinSM\_Init**

**LinSM\_GotoSleepIndication**

«module» **LinSM**

14 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

<span id="page-13-0"></span>**5.1.2 Module DET (Default Error Tracer)** 

<span id="page-13-3"></span>queries the state of the LinSM module.

**5.2 Relation to Lower layers**

to LIN master node.

**5.1.5 BSW Mode Manager**

**5.1.3 Module DEM (Diagnostic Event Manager)** 

<span id="page-13-4"></span>requesting a new schedule table (LIN master node only).

<span id="page-13-5"></span>Below are the BSW modules that will be interfaced by LinSM module.

the lower layers to sleep mode (LinIf\_GotoSleep)

It is assumed that the LinIf module will call the following callbacks:

command or bus idle detection (LIN slave node)

(LinSM\_GotoSleepConfirmation)

applicable to LIN master node.

The wakeup of the Lin bus (LinIf\_Wakeup)

<span id="page-13-1"></span>runtime errors.

**5.1.4 ComM**

**5.2.1 LinIf**

module:

The Det\_ReportError – function of module DET [\[5\]](#page-8-9) will be called for development and

<span id="page-13-2"></span>Production errors will be reported to the Diagnostic Event Manager [\[8\]](#page-8-10) module.

The Com manager module requests the communication via the LIN stack and

The LinSM module will notify the BSW Mode Manager module [\[12\]](#page-8-11) when a state is changed. The BSW Mode Manager module will interface the LinSM module when

The LinSM module assumes the following primitives to be provided by the LinIf [\[7\]](#page-8-4)

Confirming that the operational mode has been entered, with or without

 Confirming that the sleep mode has been entered, after transmission of a goto-sleep command (LIN master node) or after reception of a goto-sleep

Confirming a schedule change (LinSM\_ScheduleRequestConfirmation). Only

transmission of a wakeup frame (LinSM\_WakeupConfirmation)

Transmission of the goto-sleep command (LIN master node only) and setting

Request to change schedule tables (LinIf\_ScheduleRequest). Only applicable

15 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

**[SWS\_LinSM\_00002]** ⌈The LinSM module shall not use or access the LIN driver or assume information about it any way other than what the LinIf module provides

This chapter describes the c-files that implement the LinSM module Configuration. The code file structure is not defined completely within this specification. It is up to

The pre compile and link time configuration parameters has to be kept in separate

This chapter describes the header files that will be included by the LinSM module

**[SWS\_LinSM\_00005]** ⌈A LinSM implementation shall provide a header file LinSM.h that contains all data exported from the LinSM – API declarations (except callbacks),

<span id="page-14-0"></span>through the function calls to the LinIf module listed above.⌋ ( )

each implementer to design the missing structure details.

Following header files will exist in a LinSM implementation:

**5.3 File structure**

<span id="page-14-2"></span>files:

<span id="page-14-1"></span>**5.3.1 Code file structure**

**5.3.2 Header File structure**

and possible other modules.

<span id="page-14-3"></span>**5.3.2.1 LinSM header files**

extern types, and global data.⌋ ( )

16 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

<span id="page-15-0"></span>**5.3.2.2 Included header files**

Following external header files shall be included:

**[SWS\_LinSM\_00013]** ⌈The LinSM module shall include the ComM.h file⌋ ( )

**[SWS\_LinSM\_00201]** ⌈The LinSM module shall include the BswM\_LinSM.h⌋ ( )

**[SWS\_LinSM\_00305 ]** ⌈The LinSM module shall include the ComM\_BusSM.h⌋ ( )

**[SWS\_LinSM\_00208]** ⌈The LinSM module shall perform a consistency check between code files and header files based on pre-process-checking the version

numbers of related code files and header files. ⌋ (SRS\_BSW\_00004)

SWS\_LinSM\_00208

SWS\_LinSM\_00211

SWS\_LinSM\_00211

SWS\_LinSM\_00155

SWS\_LinSM\_00211

SWS\_LinSM\_00211

SWS\_LinSM\_00073

SWS\_LinSM\_00211

SWS\_LinSM\_00211

SWS\_LinSM\_00211

SWS\_LinSM\_00211

SWS\_LinSM\_00211

SWS\_LinSM\_00211

SWS\_LinSM\_00211

SWS\_LinSM\_00211

17 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

<span id="page-16-0"></span>**6 Requirements traceability**

SRS\_BSW\_00004 All Basic SW Modules shall perform a

SRS\_BSW\_00005 Modules of the µC Abstraction Layer

horizontal interfaces

SRS\_BSW\_00010 The memory consumption of all Basic

SRS\_BSW\_00101 The Basic Software Module shall be

SRS\_BSW\_00161 The AUTOSAR Basic Software shall

SRS\_BSW\_00162 The AUTOSAR Basic Software shall

SRS\_BSW\_00167 All AUTOSAR Basic Software Modules

SRS\_BSW\_00168 SW components shall be tested by a

SRS\_BSW\_00170 The AUTOSAR SW Components shall

SRS\_BSW\_00321 The version numbers of AUTOSAR

SRS\_BSW\_00331 All Basic Software Modules shall strictly

SRS\_BSW\_00333 For each callback function it shall be

SRS\_BSW\_00341 Module documentation shall contains all needed informations

SRS\_BSW\_00343 The unit of time for specification and

context or not

SRS\_BSW\_00334 All Basic Software Modules shall

meta data

the Basis-SW

platforms.

all imported include files

This chapter contains a matrix that shows the link between the SWS requirements

**Requirement Description Satisfied by**

defined for the LinSM and the input requirement documents (SRS).

pre-processor check of the versions of

SW Modules shall be documented for a defined configuration for all supported

able to initialize variables and hardware in a separate initialization function

provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

provide a hardware abstraction layer

shall provide configuration rules and constraints to enable plausibility checks

function defined in a common API in

provide information about their dependency from faults, signal qualities, driver demands

Basic Software Modules shall be enumerated according specific rules

separate error and status information

specified if it is called from interrupt

provide an XML file that contains the

configuration of Basic SW modules

(MCAL) may not have hard coded

SWS\_LinSM\_00155

SWS\_LinSM\_00211

SWS\_LinSM\_00211

SWS\_LinSM\_00113, SWS\_LinSM\_00122, SWS\_LinSM\_00126

SWS\_LinSM\_00156

SWS\_LinSM\_00211

SWS\_LinSM\_00001, SWS\_LinSM\_00085, SWS\_LinSM\_00086, SWS\_LinSM\_00105, SWS\_LinSM\_00196

SWS\_LinSM\_00211

SWS\_LinSM\_00211

SWS\_LinSM\_00211

SWS\_LinSM\_00211

SWS\_LinSM\_00116, SWS\_LinSM\_00125, SWS\_LinSM\_00128, SWS\_LinSM\_00131, SWS\_LinSM\_00134, SWS\_LinSM\_00137

SWS\_LinSM\_00117

SWS\_LinSM\_00155

SWS\_LinSM\_00211

18 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

shall be preferably in physical time unit

implemented by AUTOSAR Basic Software Modules shall be void

callback functions shall avoid return types other than void if possible

callback functions are allowed to have

shall not return specific development

AUTOSAR Basic Software Module shall be named according the defined

specifications shall specify at least in the description which other modules

separate segment and shall be loaded

multiple sets of parameters after code

BSW module is initialized shall be initialized with value 0 before any APIs

of the BSW module is called

function to read out the version information of a dedicated module

configuration structure as single

exclusively for one module shall be separated into a dedicated header file

SRS\_BSW\_00416 The sequence of modules to be SWS\_LinSM\_00211

has been loaded and started

SRS\_BSW\_00358 The return type of init() functions

SRS\_BSW\_00359 All AUTOSAR Basic Software Modules

SRS\_BSW\_00360 AUTOSAR Basic Software Modules

SRS\_BSW\_00369 All AUTOSAR Basic Software Modules

SRS\_BSW\_00373 The main processing function of each

SRS\_BSW\_00375 Basic Software Modules shall report wake-up reasons

error codes via the API

parameters

convention

SRS\_BSW\_00384 The Basic Software Module

they require

SRS\_BSW\_00399 Parameter-sets shall be located in a

after the code

SRS\_BSW\_00400 Parameter shall be selected from

SRS\_BSW\_00404 BSW Modules shall support post-build configuration

SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets

SRS\_BSW\_00406 A static status variable denoting if a

SRS\_BSW\_00407 Each BSW module shall provide a

implementation

parameter

SRS\_BSW\_00415 Interfaces which are provided

SRS\_BSW\_00414 Init functions shall have a pointer to a

SWS\_LinSM\_00211

SWS\_LinSM\_00211

SWS\_LinSM\_00211

SWS\_LinSM\_00211

SWS\_LinSM\_00211

SWS\_LinSM\_00211

SWS\_LinSM\_00211

SWS\_LinSM\_00211

SWS\_LinSM\_00211

SWS\_LinSM\_00211

SWS\_LinSM\_00211

19 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

initialized shall be configurable

shall report error events only after the

information is done within the DEM

shall provide means to model the defined trigger conditions of

processing functions for read/receive

allowed to be called from task bodies provided by the BSW Scheduler

possibility to define RAM segments which are not to be initialized during

sleep-mode, this channel shall go back

shall only be done via defined schedule

and write/transmit data path

SRS\_BSW\_00417 Software which is not part of the SW-C

SRS\_BSW\_00425 The BSW module description template

schedulable objects

SRS\_BSW\_00432 Modules should have separate main

SRS\_BSW\_00433 Main processing functions are only

SRS\_BSW\_00437 Memory mapping shall provide the

SRS\_BSW\_00438 Configuration data shall be defined in a

SRS\_Lin\_01560 If a wakeup occurs during transition to

to the running mode

SRS\_Lin\_01577 It shall be compatible to LIN protocol specification

SRS\_Lin\_01590 The node configuration of LIN slaves

table(s) in master nodes.

startup

structure

SRS\_BSW\_00439 Enable BSW modules to handle interrupts

SRS\_BSW\_00422 Pre-de-bouncing of error status

DEM is fully operational.

20 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

<span id="page-19-0"></span>**7 Functional specification**

The main responsibilities for the LinSM are:

 Handle communication mode requests Notify of state changes to upper layers

all LIN networks

the ComM network handles.

complete, rather give an overview.

the states LINSM\_UNINIT and LINSM\_INIT. ⌋ ( )

networks. ⌋ ( )

This chapter specifies the requirements on the module LinSM module. See the Basic Software Modules document [\[2\]](#page-8-12) for an overview of the responsibilities of the LinSM.

Control the communication status (no communication or full communication) of

Handle schedule change requests (Only applicable to LIN master node)

The LinSM module will not directly implement functionality in the LIN specification. The LinSM module will support the behavior defined in the ISO 17987 specification. The LIN behavior provided by the LinSM module will allow the reuse of existing LIN

**[SWS\_LinSM\_00019]** ⌈The LinSM module shall be able to handle one or more LIN

Number of LIN networks are restricted by the LinIf specification. All networks are

The LinSM module will operate in a state-machine. Each network connected will operate in an independent sub-state-machine. Figure 4 and [Figure 5](#page-21-1) show a

simplified version of the requirements below, the intention of the figures is not to be

**[SWS\_LinSM\_00020]** ⌈The LinSM module shall have one state-machine containing

**[SWS\_LinSM\_00173]** ⌈In the LINSM\_INIT there shall be a sub-state-machine for

each network with the states LINSM\_NO\_COM and LINSM\_FULL\_COM. ⌋ ( )

**[SWS\_LinSM\_00021]** ⌈In LINSM\_INIT each network may be in the sub-states

LINSM\_NO\_COM or LINSM\_FULL\_COM independently. ⌋ ( )

The identification of the LIN networks is made using reference in the configuration to

handled via the NetworkHandleType specified by the ComM module.

<span id="page-19-1"></span>**7.1 States and transitions of the LinSM state machine**

nodes conforming to the LIN 1.3, 2.0 and 2.1 and ISO 17987 specifications.

21 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

**Figure 4: LinSM State Machine (master node)**

**LINSM\_UNINIT**

**LINSM\_INIT**

LinSM\_Init

**LINSM\_NO\_COM**

**LINSM\_FULL\_COM**

LinSM\_ScheduleRequestConfirmation

LinSM\_GotoSleepConfirmation

**LINSM\_RUN\_COMMUNICATION**

LinSM\_WakeupConfirmation [reqComMode==FULL\_COM]

**LINSM\_GOTO\_SLEEP**

[reqComMode==NO\_COM && LinIf\_GotoSleep()==E\_OK]

/Start timer

For each LIN network

LinSM\_ScheduleRequest /LinIf\_ScheduleRequest

Start timer

LinSM\_GotoSleepConfirmation

22 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

**[SWS\_LinSM\_00161]** ⌈The state LINSM\_UNINIT shall be active at start-up, before

**Figure 5: LinSM State Machine (slave node)**

**LINSM\_UNINIT**

**LINSM\_INIT**

LinSM\_Init

**LINSM\_NO\_COM**

**LINSM\_FULL\_COM**

**LINSM\_RUN\_COMMUNICATION**

LinSM\_WakeupConfirmation [reqComMode==FULL\_COM]

For each LIN network

**LINSM\_GOTO\_SLEEP**

The uninit state is the first state that is active in the LinSM module.

**[SWS\_LinSM\_00022]** ⌈There shall be a state called LINSM\_UNINIT⌋ ( )

LinSM\_GotoSleepIndication [LinIf\_GotoSleep()==E\_OK]

<span id="page-21-1"></span><span id="page-21-0"></span>**7.1.1 LINSM\_UNINIT**

any API is called. ⌋ ( )

23 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

After the initialization is made the LinSM module will activate the init state. There are

**[SWS\_LinSM\_00025]** ⌈The LinSM state-machine shall transit from any state or sub-

**[SWS\_LinSM\_00152]** ⌈The LinSM state-machine shall transit from any state or substate to sub-state LINSM\_NO\_COM for all networks when LinSM\_Init is called. ⌋ ( )

**[SWS\_LinSM\_00043]** ⌈When entering LINSM\_INIT the LinSM shall be put in an init state. Init state means that global variables, etc, shall be set to default value (reset

NULL\_SCHEDULE for each configured channel. This requirement is only applicable

To make the LinSM independent from the LinIf module the LinSM module should not call the LinIf module in when the LinSM module is in the init function. The LinSM\_Init

The no communication state is active after initialization and when the ComM module requests no communication (LIN master node) or when the LinIf indicates a bus

**[SWS\_LinSM\_00026]** ⌈There shall be a sub-state called LINSM\_NO\_COM in the

**[SWS\_LinSM\_00027]** ⌈When entering LINSM\_NO\_COM the LinSM module shall notify (with the exception **[\[SWS\\_LinSM\\_00166](#page-23-1)**) ComM of the state change by calling

**[SWS\_LinSM\_00160]** ⌈The sub-state LINSM\_NO\_COM shall be active when entering the LINSM\_INIT state, for all networks when LinSM\_Init is called. ⌋ ( )

**[SWS\_LinSM\_00216]** ⌈The LinSM\_Init function shall set the schedule type

communication is made on the LIN bus, the other is full communication where all communication is made and, for LIN master nodes, schedule tables are active. Each network may be in no communication or full communication independent of each

two sub-states in this state. One is the no communication state where no

**[SWS\_LinSM\_00024]** ⌈There shall be a state called LINSM\_INIT⌋ ( )

state to the state LINSM\_INIT when LinSM\_Init is called. ⌋ ( )

<span id="page-22-0"></span>**7.1.2 LINSM\_INIT**

other.

value). ⌋ ( )

for LIN master node. ⌋ ( )

**7.1.3 LINSM\_NO\_COM**

state LINSM\_INIT. ⌋ ( )

sleep event (LIN slave node).

<span id="page-22-1"></span>has therefore additional requirement, see [8.3.1.](#page-33-2)

24 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

The LINSM\_FULL\_COM is the only state where communication on the LIN bus is allowed. Each network can be in LINSM\_FULL\_COM independent of each other. All

**[SWS\_LinSM\_00032]** ⌈There shall be a sub-state called LINSM\_FULL\_COM for

of the following requirements are applicable for each network.

each network in the state LINSM\_INIT. ⌋ ( )

the ComM\_BusSM\_ModeIndication with the parameter

network. ⌋ ( )

shall be silent.

LinSM\_Init.

scope of the LinSM⌋ ( )

<span id="page-23-0"></span>Transceiver configuration. ⌋ ( )

**7.1.4 LINSM\_FULL\_COM**

BswM\_LinSM\_CurrentState. ⌋ ( )

COMM\_NO\_COMMUNICATION for the specific network. ⌋ ( )

**[SWS\_LinSM\_00193]** ⌈When entering LINSM\_NO\_COM the LinSM module shall notify (with the exception **[\[SWS\\_LinSM\\_00166](#page-23-1)**) BswM of the state change by calling the BswM\_LinSM\_CurrentState with the parameter LINSM\_NO\_COM for the specific

There is one exception to the above two requirements. The rationale is that the

<span id="page-23-1"></span>**[SWS\_LinSM\_00166]** ⌈The LinSM module shall not notify the state change to LINSM\_NO\_COM when the LinSM is executing the LinSM\_Init function, i.e. the

**[SWS\_LinSM\_00028]** ⌈When LINSM\_NO\_COM is active, the LinSM module shall not command the LinIf module to communicate for the selected network, i.e. bus

Note: Upon entering or exiting the LINSM\_NO\_COM state the LinSM module will not set the hardware interface or µ-controller into a new power mode. This is not in the

**[SWS\_LinSM\_00203]** ⌈When entering LINSM\_NO\_COM the transceiver shall be set

**[SWS\_LinSM\_00204]** ⌈The LinIf\_SetTrcvMode shall not be called from the function

to STANDBY if LinSMTransceiverPassiveMode is true and SLEEP otherwise by

using the LinIf\_SetTrcvMode. This requirement is applicable only when LinSMTransceiverPassiveMode is configured for the channel. ⌋ ( )

Note: There is no need to set the mode in the LinSM init function since the Transceiver will set the mode in its init function. The mode is selected in the

ComM may not be initialized when executing the LinSM\_Init function.

LinSM\_Init function shall neither call ComM\_BusSM\_ModeIndication nor

25 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

**[SWS\_LinSM\_00033]** ⌈When entering LINSM\_FULL\_COM the ComM shall be notified of the state change by calling the ComM\_BusSM\_ModeIndication with the

**[SWS\_LinSM\_00192]** ⌈When entering LINSM\_FULL\_COM the BswM shall be notified of the state change by calling the BswM\_LinSM\_CurrentState with the

**[SWS\_LinSM\_00205]** ⌈When entering LINSM\_FULL\_COM the transceiver shall be set to active by using the LinIf\_SetTrcvMode. This requirement is applicable only

In a master node, when the ComM module requests the no communication mode,

requested by ComM module is active, the bus sleep event is not forwarded to ComM,

but the wakeup process is restarted by LinSM after the goto-sleep sequence is

In all cases, the entering of the no communication mode is notified to BswM and

**[SWS\_LinSM\_00035]** ⌈ The LinSM module may only call LinIf\_GotoSleep API in

<span id="page-24-2"></span>**[SWS\_LinSM\_00046]** ⌈When LinSM\_GotoSleepConfirmation is called, and the current state/substate is LINSM\_FULL\_COM/LINSM\_GOTOSLEEP, the LinSM shall set the state to LINSM\_NO\_COM, regardless of the "success" parameter. In any other state,

**[SWS\_LinSM\_00302]** ⌈If the LinIf\_GotoSleep returns E\_OK the LinSM sets the sub-

ComM. The callback will always be made, even if there was a problem.

LinIf when the state LINSM\_FULL\_COM and the sub-state

the LinSM\_GotoSleepConfirmation shall be ignored.⌋ ( )

LINSM\_RUN\_COMMUNICATION is active.⌋ ( )

<span id="page-24-1"></span>**7.1.5.1 Goto sleep specific for master node**

This chapter is only applicable for LIN master nodes.

state LINSM\_GOTOSLEEP.⌋ ( )

the LinSM will request the goto-sleep command to be sent on the LIN bus. In a slave node, the LIN Interface indicates the bus sleep event to LinSM, either caused by reception of a goto-sleep command or by detection of a bus idle condition. If the ComM module has requested the no communication mode before, the bus sleep event is forwarded to ComM. Otherwise if the full communication mode

parameter COMM\_FULL\_COMMUNICATION for the specified network. ⌋ ( )

when LinSMTransceiverPassiveMode is configured for the channel. ⌋ ( )

**[SWS\_LinSM\_00301]** ⌈When entering LINSM\_FULL\_COM, the sub-state

The goto-sleep sequence differs between master and slave nodes.

parameter LINSM\_FULL\_COM for the specified network. ⌋ ( )

<span id="page-24-0"></span>LINSM\_RUN\_COMMUNICATION will be entered. ⌋ ( )

**7.1.5 Goto sleep**

completed.

26 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

<span id="page-25-1"></span>**[SWS\_LinSM\_10208]** ⌈If the state is LINSM\_FULL\_COM, the ComM requests COMM\_NO\_COMMUNICATION; the LinSM shall call LinIf\_GotoSleep to transmit a

**[SWS\_LinSM\_10209]** ⌈In all other cases from **[\[SWS\\_LinSM\\_10208\]](#page-25-1)** the

**[SWS\_LinSM\_00036]** ⌈If the ComM module calls LinSM\_RequestComMode

**[SWS\_LinSM\_00177]** ⌈If the LinIf\_GotoSleep returns E\_NOT\_OK the

state shall be set (so that a ComM\_BusSM\_ModeIndication and

requesting COMM\_NO\_COMMUNICATION the LinSM module shall directly call (and not wait for next main function call) the LinIf module function LinIf\_GotoSleep on the

If the LinSM module returns LinSM\_RequestComMode with E\_NOT\_OK, the same

**[SWS\_LinSM\_00230]** ⌈ If the state is LINSM\_FULL\_COM, the ComM requests COMM\_NO\_COMMUNICATION; the LinSM shall store the requested communication

<span id="page-25-2"></span>**[SWS\_LinSM\_00231]** ⌈ When LinSM\_GotoSleepIndication is called, and the current state is LINSM\_FULL\_COM, the LinSM shall directly call LinIf\_GotoSleep (and not wait for next main function call) to enter sleep mode on the requested

**[SWS\_LinSM\_00232]** ⌈ In all other cases from **[SWS\\_LinSM\\_00231](#page-25-2)** the

**[SWS\_LinSM\_00233]** ⌈ When the current state is LINSM\_FULL\_COM, the

LinIf\_GotoSleep returns E\_OK and the requested communication mode by ComM module is COMM\_NO\_COMMUNICATION, the ComM shall be notified of the bus sleep event by calling ComM\_BusSM\_BusSleepMode for the specified network. ⌋ ()

**[SWS\_LinSM\_00234]** ⌈ In the case of **[\[SWS\\_LinSM\\_00046\]](#page-24-2)** and the requested communication mode by ComM module is COMM\_FULL\_COMMUNICATION, the

goto sleep command on the requested network. ⌋ ( )

LinSM\_RequestComMode shall return E\_NOT\_OK.

BswM\_LinSM\_CurrentState are called). ⌋ ( )

<span id="page-25-0"></span>**7.1.5.2 Goto sleep specific for slave node**

This chapter is only applicable for LIN slave nodes.

mode and return E\_OK without further action. ⌋ ()

LinIf\_GotoSleep shall not be called. ⌋ ()

LinSM shall restart the wakeup up process. ⌋ ()

LinIf\_GotoSleep shall not be called. ⌋ ( )

specified network. ⌋ ( )

network. ⌋ ()

27 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

<span id="page-26-2"></span>**[SWS\_LinSM\_00047]** ⌈If the ComM requests COMM\_FULL\_COMMUNICATION the LinSM shall call LinIf\_Wakeup directly (and not wait for next main function call) to

<span id="page-26-0"></span>**7.1.6 Changing schedule table (Master only)**

next main function call. ⌋ ( )

<span id="page-26-1"></span>called⌋ ( )

network.

**7.1.7 Wake up process**

**[SWS\\_LinSM\\_00237](#page-29-3)**.⌋ ( )

LinIf will just ignore the wakeup call.

called, if not timer has elapsed. ⌋ ( )

may make a schedule switch callback. ⌋ ( )

This chapter is only applicable for LIN master nodes.

LinIf module using the function call LinIf\_ScheduleRequest. ⌋ ( )

**[SWS\_LinSM\_00079]** ⌈If the function LinSM\_ScheduleRequest is called, the LinSM module shall forward (and not wait for the next main function call) the request to the

**[SWS\_LinSM\_00168]** ⌈When the LinSM called LinIf\_ScheduleRequest from a call to

**[SWS\_LinSM\_00213]** ⌈If LinIf\_ScheduleRequest returns with E\_NOT\_OK the LinSM module shall call BswM\_LinSM\_CurrentSchedule with the old schedule table in the

**[SWS\_LinSM\_00206]** ⌈When the LinSM module gets the confirmation of setting a schedule table from the LinIf module the BswM\_LinSM\_CurrentSchedule shall be

Be aware of that the LinIf will switch to a NULL schedule when entering sleep, then it

**[SWS\_LinSM\_00207]** ⌈If the LinIf confirms a schedule switch without a preceding call to request new schedule table the BswM\_LinSM\_CurrentSchedule shall be

A LIN network will be woken up if ComM module requests a wake up through the LinSM\_RequestComMode call or if a LIN node transmits the wakeup signal on the network. The wakeup by cluster is not handled by the LinSM module, it is handled by the EcuM module and will lead to that the ComM requests the network. In both cases

the ComM will request full communication to the LinSM module for the specific

In case the LinIf is already awake (because of a LIN node waking up the bus) the

transmit a wake up signal on the requested network, except in the case of

LinSM\_ScheduleRequest, it shall forward the return value to its caller.⌋ ( )

**[SWS\_LinSM\_00214]** ⌈If timer has elapsed, the LinSM module shall call

BswM\_LinSM\_CurrentSchedule with unchanged schedule table.

28 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

**[SWS\_LinSM\_00175]** ⌈There shall be request timers for each network. One network

**[SWS\_LinSM\_00162]** ⌈The handling (countdown and expiration) of the all request timers used by the LinSM module shall be made done in the LinSM\_MainFunction. ⌋

**[SWS\_LinSM\_00178]** ⌈In all other cases from **[\[SWS\\_LinSM\\_00047](#page-26-2)** the LinSM

(success = true), the state shall be set to LINSM\_FULL\_COM. ⌋ ( )

**[SWS\_LinSM\_00176]** ⌈If the LinIf\_Wakeup returns E\_NOT\_OK the

<span id="page-27-1"></span>**[SWS\_LinSM\_00049]** ⌈When the LinIf notifies that the WakeUp is successfully sent

**[SWS\_LinSM\_00202]** ⌈In all other cases from **[\[SWS\\_LinSM\\_00049](#page-27-1)** the state shall be set same state as previous to the request (so that a mode indication callback is

<span id="page-27-0"></span>LinSM\_RequestComMode shall return E\_NOT\_OK directly with no further action⌋ ( )

After calling LinIf\_GotoSleep, LinIf\_Wakeup or LinIf\_ScheduleRequest the LinSM module is waiting for the LinIf module to confirm the transmission of the goto sleep command, the wake up on the bus or schedule is changed. There is a possibility that the confirmation is not received, and therefore the LinSM module will wait forever. The only cause for this situation is problem in the software, i.e. no bus event or

After calling LinIf\_GotoSleep or LinIf\_Wakeup, the LinSM module is waiting for the LinIf module to confirm the transition into sleep mode or the transmission of the wake

The only cause for a missing sleep mode confirmation is problem in the software, i.e.

The cause for a missing wakeup confirmation could be a problem in software, but also a bus failure or a problem in the master node. A slave node confirms a bus wakeup not after wakeup transmission like a master node, but with reception of the first LIN header from the master node. A LIN slave node shall repeat the wakeup frame transmission up to three times if the communication does not start. After three (failing) wakeup requests the node shall wait a minimum time before restarting the

up on the bus. There is a possibility that the confirmation is not received, and

module shall not call LinIf\_Wakeup. ⌋ ( )

made to BswM and ComM). ⌋ ( )

**7.1.8 Timeout of requests**

Applicable for LIN master node:

similar can cause this situation.

Applicable for LIN slave node:

wake up process.

( )

therefore the LinSM module will wait forever.

shall be independent of another network. ⌋ ( )

no bus event or similar can cause this situation.

29 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

**[SWS\_LinSM\_00159]** ⌈All request timers shall have a time that is a divisible by the

**[SWS\_LinSM\_00100]** ⌈Before the LinSM calls the LinIf\_GotoSleep, LinIf\_Wakeup or

LinSM\_MainFunction (i.e. LinSM\_MainFunction period \* m; m integer >0) ⌋ ( )

LinIf\_ScheduleRequest is called, the LinSM module shall start a timer. ⌋ ( )

parameter LinSMConfirmationTimeout, a timeout occurs. ⌋ ( )

<span id="page-28-0"></span>**[SWS\_LinSM\_00102]** ⌈ When a timeout occurs, the error code

same state. ⌋ ( )

same state. ⌋ ( )

will not happen. ⌋ ( )

confirmation is ignored. ⌋ ( )

LinIf\_Wakeup request will be sent again. ⌋ ( )

required:

**[SWS\_LinSM\_00101]** ⌈When a timer expires, i.e. greater than the configuration

**[SWS\_LinSM\_00154]** ⌈If the LinIf module calls the confirmation callback before the

timeout occurs, the active timer shall stop, so that the timeout will not occur. ⌋ ( )

LINSM\_E\_CONFIRMATION\_TIMEOUT shall be reported to the DET module. ⌋ ( )

<span id="page-28-1"></span>**[SWS\_LinSM\_00170]** ⌈If request timer elapses (i.e. module LinIf is not notifying within the timeout) and the maximum number of retries have been reached, in the case of a LinIf\_Wakeup request, the LinSM module shall notify ComM module with

<span id="page-28-2"></span>**[SWS\_LinSM\_00215]** ⌈If request timer elapses (i.e. module LinIf is not notifying within the timeout) ) and the maximum number of retries have been reached, in the case of a LinIf\_Wakeup request, the LinSM module shall notify BswM module with

Making the timeout optional enhances implementation size, if the timeout is not

**[SWS\_LinSM\_00103]** ⌈If the configuration parameter LinSMConfirmationTimeout is set to zero the timer is not used, and hence a timeout cannot occur. This means that requirements **[\[SWS\\_LinSM\\_00102](#page-28-0)**, **[\[SWS\\_LinSM\\_00170](#page-28-1)** and **[\[SWS\\_LinSM\\_00215](#page-28-2)**

**[SWS\_LinSM\_00172]** ⌈If LinIf module calls the confirmation callback after the timer has elapsed, no further notification shall be made to the ComM modules, i.e. the

**[SWS\_LinSM\_00304]** ⌈If request timout has occurred for LinIf\_Wakeup and the maximum retries (LinSMModeRequestRepetitionMax) have not been reached, the

30 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

**[SWS\_LinSM\_00307]** ⌈The timer elapses for LinIf\_Wakeup only, in the sense of **[\[SWS\\_LinSM\\_00170](#page-28-1)** and **[\[SWS\\_LinSM\\_00215](#page-28-2)**, if the maximum number of retries

**[SWS\_LinSM\_00235]** ⌈ In case of **SWS\_LinSM\_00307**, the LinSM shall start the

**[SWS\_LinSM\_00236]** ⌈ If the silence-after-wakeup timout has occurred, and the

COMM\_FULL\_COMMUNICATION, the LinSM shall restart the wakeup process. ⌋ ()

<span id="page-29-3"></span>**[SWS\_LinSM\_00237]** ⌈ If the silence-after-wakeup timer is running and the ComM

Usually only one LIN driver module (supporting multiple networks) is needed in an ECU to handle all LIN networks. However, rarely, some hardware configurations the ECU contain different LIN hardware (e.g. an advanced LIN controller and a UART). In such case, more than one different LIN drivers are required. This will not affect the LinSM module since the LIN driver only interfaces the LinIf module and not the LIN

The LinSM will only handle networks, and is not concerned to which driver the

Each network has a unique network index (LinSMComMNetworkHandleRef) in the

ComM module configuration directly. This means that no mapping between networks

**[SWS\_LinSM\_00164]** ⌈The LinSM module shall use the same NetworkHandle value, received through an API, when interfacing to the LinIf module (when LIN network is

The configuration parameter LinSMComMNetworkHandleRef is referencing the

has to be made in the LinSM module when interfacing to the LinIf module. The

network index may be used directly to the LinIf module APIs.

requests COMM\_FULL\_COMMUNICATION, the LinSM shall delay the call of LinIf\_Wakeup until the silence-after-wakeup timer has timed out. (see also

silence-after-wakeup timer with value given by configuration parameter

(LinSMModeRequestRepetitionMax) has been reached. ⌋ ( )

<span id="page-29-0"></span>**7.1.8.1 Wakeup repetition for slave nodes**

LinSMSilenceAfterWakeupTimeout. ⌋ ()

<span id="page-29-1"></span>**[SWS\\_LinSM\\_00047](#page-26-2)**) ⌋ ()

driver module directly.

**7.2.1 Multiple networks**

required as a parameter). ⌋ ( )

LinSM configuration.

This chapter is only applicable for LIN slave nodes.

requested communication mode by ComM module is

**7.2 Handling multiple networks and drivers**

<span id="page-29-2"></span>network maps to, this will be handled by the LinIf.

*[hex]*

*[hex]*

31 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

<span id="page-30-0"></span>**7.3 Error classification**

**7.3.1 Development Errors**

**[SWS\_LinSM\_00053]** ⌈

Referenced network does not exist (identification is

API service called with

API service called with

<span id="page-30-2"></span>**7.3.2 Runtime Errors**

**[SWS\_LinSM\_00224]** ⌈

Timeout of the callbacks

<span id="page-30-3"></span>**7.3.3 Transient Faults**

**[SWS\_LinSM\_00225]** ⌈

<span id="page-30-4"></span>**7.3.4 Production Errors**

**[SWS\_LinSM\_00226]** ⌈

There are no production errors.

There are no extended transient faults.

API called without initialization of LinSM

out of range)

wrong parameter

invalid pointer

⌋ ( )

from LinIf

⌋ ( )

⌋ ( )

⌋ ( )

<span id="page-30-1"></span>transient / production) and related error code.

This chapter lists and classifies errors that can be detected within this software module. Each error is classified according to relevance (development / runtime /

LINSM\_E\_UNINIT 0x00

LINSM\_E\_NONEXISTENT\_NETWORK 0x20

LINSM\_E\_PARAMETER 0x30

LINSM\_E\_PARAM\_POINTER 0x40

LINSM\_E\_CONFIRMATION\_TIMEOUT 0x00

*Type or error Related error code Value* 

Init function failed LINSM\_E\_INIT\_FAILED 0x50

*Type or error Related error code Value* 

32 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

For details refer to the chapters 7.2 "Error classification" & 7.3 "Error Detection" in

For details refer to the chapters 7.4 "Error notification" in *SWS\_BSWGeneral*

<span id="page-31-0"></span>**7.3.5 Extended Production Errors**

There are no extended production errors.

**[SWS\_LinSM\_00227]** ⌈

**7.4 Error detection**

**7.5 Error notification**

<span id="page-31-2"></span>*SWS\_BSWGeneral.*

<span id="page-31-1"></span>⌋ ( )

33 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

*Description* Type used to report the current mode to the BswM

LINSM\_FULL\_COM 0x01 Full communication

LINSM\_NO\_COM 0x02 No communication

In this chapter all types included from the following modules are listed. The standard AUTOSAR types are defined in the AUTOSAR Specification of Standard Types

<span id="page-32-0"></span>**8 API specification**

<span id="page-32-1"></span>**8.1 Imported types** 

<span id="page-32-2"></span>**8.1.1 Standard types**

**[SWS\_LinSM\_00219]**⌈

**8.2 Type definitions**

**8.2.1 LinSM\_ModeType**

*Kind* Type

*Derived from* uint8

*Available via* LinSM.h

*Range*

*Name* LinSM\_ModeType

**[SWS\_LinSM\_00220]**⌈

Following types are used by the LinSM module:

<span id="page-32-4"></span>Following types are defined by the LinSM module:

*Module Header File Imported Type*

ComM Rte\_ComM\_Type.h ComM\_ModeType

ComStack\_Types ComStack\_Types.h NetworkHandleType

LinIf LinIf.h LinIf\_SchHandleType

LinTrcv LinTrcv.h LinTrcv\_TrcvModeType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

document [\[4\].](#page-8-13)

Std

<span id="page-32-3"></span>⌋()

34 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

const LinSM\_ConfigType\* ConfigPtr

*Parameters (in)* ConfigPtr Pointer to the LinSM post-build configuration data.

<span id="page-33-0"></span>⌋()

*Elements*

<span id="page-33-1"></span>⌋()

**8.2.2 LinSM\_ConfigType**

*Name* LinSM\_ConfigType

implementation specific

<span id="page-33-2"></span>This is a list of API calls provided for upper layer modules.

void LinSM\_Init (

*Description* Data structure type for the post-build configuration parameters.

*Type* --

*Comment* --

**[SWS\_LinSM\_00221]**⌈

*Kind* Structure

*Available via* LinSM.h

**8.3 LinSM API**

**8.3.1 LinSM\_Init**

*Syntax*

**[SWS\_LinSM\_00155]**⌈

*Service Name* LinSM\_Init

*Service ID [hex]* 0x01

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* LinSM.h

*Sync/Async* Synchronous

*Reentrancy* Non reentrant

)

*Description* This function initializes the LinSM.

35 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

⌋(SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414)

<span id="page-34-0"></span>**8.3.2 LinSM\_ScheduleRequest**

*Service Name* LinSM\_ScheduleRequest

)

**[SWS\_LinSM\_00113]**⌈

*Service ID [hex]* 0x10

*(inout)* None

*Parameters (out)* None

*Return value* Std\_Return-

*Available via* LinSM.h

⌋(SRS\_BSW\_00369)

Type

*Parameters (in)*

*Parameters* 

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

*Syntax*

**[SWS\_LinSM\_00151]** ⌈No other LinSM API or other module's (e.g. LinIf) API shall be called from the LinSM\_Init function. Other modules may not be initialized. ⌋ ( )

The service LinSM\_ScheduleRequest is only applicable for LIN master node.

Std\_ReturnType LinSM\_ScheduleRequest (

network Identification of the LIN channel

initialized.

*Description* The upper layer requests a schedule table to be changed on one LIN network.

**[SWS\_LinSM\_00114]** ⌈If LinSMDevErrorDetect is enabled: If the network parameter has an invalid value then the error-code LINSM\_E\_NONEXISTENT\_NETWORK

parameter has an invalid value, then the error-code LINSM\_E\_PARAMETER shall be

shall be reported to the DET module and E\_NOT\_OK shall be returned. ⌋ ( )

**[SWS\_LinSM\_00115]** ⌈If LinSMDevErrorDetect is enabled: If the schedule

reported to the DET module and E\_NOT\_OK shall be returned. ⌋ ( )

schedule Pointer to the new Schedule table

E\_OK - Schedule table request has been accepted. E\_NOT\_OK - Not possible to perform the request, e.g. not

NetworkHandleType network, LinIf\_SchHandleType schedule

36 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

**[SWS\_LinSM\_00119]** ⌈If LinSMDevErrorDetect is enabled: If the versioninfo pointer parameter is invalid (e.g. NULL), the error-code LINSM\_E\_PARAM\_POINTER shall

be reported to the DET module and E\_NOT\_OK shall be returned. ⌋ ( )

**[SWS\_LinSM\_00116]** ⌈If LinSMDevErrorDetect is enabled: If the state

directly with E\_NOT\_OK. ⌋ ( )

**8.3.3 LinSM\_GetVersionInfo**

*Service Name* LinSM\_GetVersionInfo

)

**[SWS\_LinSM\_00117]**⌈

*Service ID [hex]* 0x02

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Available via* LinSM.h

*Description* --

⌋(SRS\_BSW\_00407)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

<span id="page-35-0"></span>configuration parameters LinSMNodeType. ⌋ ()

with E\_NOT\_OK. ⌋ ( )

the DET module and E\_NOT\_OK shall be returned. ⌋ (SRS\_BSW\_00406)

LINSM\_UNINIT is active then the error-code LINSM\_E\_UNINIT shall be reported to

**[SWS\_LinSM\_00163]** ⌈If the function LinSM\_ScheduleRequest is called and another request is in process on the same network, the LinSM\_ScheduleRequest shall return

**[SWS\_LinSM\_10211]** ⌈If the function LinSM\_ScheduleRequest is called and the state is not LINSM\_FULL\_COM, the LinSM\_ScheduleRequest shall return directly

**[SWS\_LinSM\_00241]** ⌈ The function LinSM\_ScheduleRequest is only available if the LinSM module is configured as LIN master node on at least one channel. In a pure LIN slave configuration, this function is not available. This depends on the

void LinSM\_GetVersionInfo (

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

37 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

<span id="page-36-0"></span>**8.3.4 LinSM\_GetCurrentComMode**

)

*Service Name* LinSM\_GetCurrentComMode

Std\_ReturnType LinSM\_GetCurrentComMode (

*Parameters (out)* mode Returns the active mode, see ComM\_ModeType for

E\_OK - Ok

initialized.

*Description* Function to query the current communication mode.

descriptions of the modes

**[SWS\_LinSM\_00123]** ⌈If LinSMDevErrorDetect is enabled: If the network parameter has an invalid value, then the error-code LINSM\_E\_NONEXISTENT\_NETWORK

shall be reported to the DET module and E\_NOT\_OK shall be returned. ⌋ ( )

shall be reported to the DET module and E\_NOT\_OK shall be returned. ⌋ ( )

**[SWS\_LinSM\_00125]** ⌈If LinSMDevErrorDetect is enabled: If the state

the DET module and E\_NOT\_OK shall be returned⌋ (SRS\_BSW\_00406)

**[SWS\_LinSM\_00180]** ⌈If active state is LINSM\_NO\_COM the state

**[SWS\_LinSM\_00181]** ⌈If active state is LINSM\_FULL\_COM the state

COMM\_NO\_COMMUNICATION shall be returned. ⌋ ( )

COMM\_FULL\_COMMUNICATION shall be returned. ⌋ ( )

**[SWS\_LinSM\_00124]** ⌈If LinSMDevErrorDetect is enabled: If the mode pointer parameter is invalid (e.g. NULL), then the error-code LINSM\_E\_PARAM\_POINTER

LINSM\_UNINIT is active, then the error-code LINSM\_E\_UNINIT shall be reported to

E\_NOT\_OK - Not possible to perform the request, e.g. not

NetworkHandleType network,

ComM\_ModeType\* mode

*Parameters (in)* network Identification of the LIN channel

**[SWS\_LinSM\_00122]**⌈

*Service ID [hex]* 0x11

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Return value* Std\_Return-

*Available via* LinSM.h

⌋(SRS\_BSW\_00369)

Type

*Syntax*

*Parameters* 

38 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

**[SWS\_LinSM\_00127]** ⌈If LinSMDevErrorDetect is enabled: If the network parameter has an invalid value, then the error-code LINSM\_E\_NONEXISTENT\_NETWORK

**[SWS\_LinSM\_00191]** ⌈If LinSMDevErrorDetect is enabled: If the mode parameter has an invalid value, then the error-code LINSM\_E\_PARAMETER shall be reported

shall be reported to the DET module and E\_NOT\_OK shall be returned. ⌋ ( )

**[SWS\_LinSM\_00182]** ⌈If active state is LINSM\_UNINIT the state

the DET is enabled. This is to be defensive. ⌋ ( )

**8.3.5 LinSM\_RequestComMode**

*Service Name* LinSM\_RequestComMode

)

*Sync/Async* Asynchronous

*Reentrancy* Reentrant

**[SWS\_LinSM\_00126]**⌈

*Service ID [hex]* 0x12

*(inout)* None

*(out)* None

*Available via* LinSM.h

⌋(SRS\_BSW\_00369)

*Return value* Std\_ReturnType

*Parameters (in)*

*Parameters* 

*Parameters* 

*Description*

*Syntax*

COMM\_NO\_COMMUNICATION shall be returned. This is also captured above when

<span id="page-37-0"></span>Note that COMM\_SILENT\_COMMUNICATION is not used by the LinSM module.

Std\_ReturnType LinSM\_RequestComMode (

network Identification of the LIN channel

initialized.

Requesting of a communication mode.

mode transition is made.

to the DET module and E\_NOT\_OK shall be returned. ⌋ ( )

E\_OK - Request accepted

E\_NOT\_OK - Not possible to perform the request, e.g. not

The mode switch will not be made instant. The LinSM will notify the caller when

NetworkHandleType network,

ComM\_ModeType mode

mode Request mode

39 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

functions. It should be assured that the timers operated by this function are protected

**[SWS\_LinSM\_00128]** ⌈If LinSMDevErrorDetect is enabled: If the state

function shall return E\_NOT\_OK directly without action⌋ ( )

<span id="page-38-1"></span>This chapter lists the functions that are called with a fixed period.

function has no return value, no parameter and is non-reentrant.

void LinSM\_MainFunction (

*Description* Periodic function that runs the timers of different request timeouts

Design hint: The function LinSM\_MainFunction may be interrupted by other

so that they behave correctly (e.g. by using critical sections if necessary).

intelligent will minimize execution time and jitter.

void

*Service Name* LinSM\_MainFunction

)

the return value is E\_OK.

<span id="page-38-0"></span>reqComMode. ⌋ ( )

processing the state machine.

**8.4 Scheduled Functions**

**8.4.1 LinSM\_MainFunction**

**[SWS\_LinSM\_00156]**⌈

*Service ID [hex]* 0x30

⌋(SRS\_BSW\_00373)

*Available via* SchM\_LinSm.h

*Syntax*

the DET module and E\_NOT\_OK shall be returned. ⌋ (SRS\_BSW\_00406)

LINSM\_UNINIT is active, then the error-code LINSM\_E\_UNINIT shall be reported to

**[SWS\_LinSM\_00223]** ⌈LinSM\_RequestComMode shall store the requested mode, if

The next activation of the LinSM\_MainFunction will then process this request when

Note, that the state machine definition in section [7.1](#page-19-1) refers to this stored request as

This function is directly called by the Basic Software Scheduler module. The following

There is no dependency to other main functions. This main function may be executed without considering other main functions. But scheduling the different main functions

**[SWS\_LinSM\_00183]** ⌈If COMM\_SILENT\_COMMUNICATION is requested the

40 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

LINSM\_UNINIT is active, then the error-code LINSM\_E\_UNINIT shall be reported to

**[SWS\_LinSM\_00157]** ⌈The LinSM\_MainFunction shall handle the timers that are attached to the functions LinIf\_GotoSleep, LinIf\_Wakeup or LinIf\_ScheduleRequest

The callback LinSM\_ScheduleRequestConfirmation is only applicable for LIN master

void LinSM\_ScheduleRequestConfirmation (

network Identification of the LIN channel

schedule Pointer to the new active Schedule table

*Description* The LinIf module will call this callback when the new requested schedule table

**[SWS\_LinSM\_00130]** ⌈If LinSMDevErrorDetect is enabled: If the network parameter has an invalid value, then the error-code LINSM\_E\_NONEXISTENT\_NETWORK

**[SWS\_LinSM\_00131]** ⌈If LinSMDevErrorDetect is enabled: If the state

NetworkHandleType network, LinIf\_SchHandleType schedule

<span id="page-39-0"></span>(see paragraph [7.1.8\)](#page-27-0) ⌋ ( )

**8.5 LinSM callbacks**

**[SWS\_LinSM\_00129]**⌈

*Service ID [hex]* 0x20

*(inout)* None

*Parameters (out)* None

*Return value* None

*Available via* LinSM.h

*Parameters (in)*

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Reentrancy* Reentrant

node.

*Syntax*

<span id="page-39-1"></span>**8.5.1 LinSM\_ScheduleRequestConfirmation**

*Service Name* LinSM\_ScheduleRequestConfirmation

)

is active.

shall be reported to the DET module. ⌋ ( )

DET module. ⌋ (SRS\_BSW\_00406)

41 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

The LinIf will call this callback when the go to sleep command is received on the

**[SWS\_LinSM\_00242]** ⌈ The callback function LinSM\_ScheduleRequestConfirmation is only available if the LinSM module is configured as LIN master node on at least one channel. In a pure LIN slave configuration, this function is not available. This

The callback LinSM\_GotoSleepIndication is only applicable for LIN slave node.

void LinSM\_GotoSleepIndication ( NetworkHandleType Channel

*Parameters (in)* Channel Identification of the LIN channel

network or a bus idle timeout occurs. Only applicable for LIN slave nodes.

parameter has an invalid value, then the error-code

**[SWS\_LinSM\_00239]** ⌈ If LinSMDevErrorDetect is enabled: If the network

**[SWS\_LinSM\_00240]** ⌈ If LinSMDevErrorDetect is enabled: If the state

depends on the configuration parameters LinSMNodeType.⌋ ()

LINSM\_E\_NONEXISTENT\_NETWORK shall be reported to the DET module. ⌋ ()

LINSM\_UNINIT is active, then the error-code LINSM\_E\_UNINIT shall be reported to

**[SWS\_LinSM\_00243]** ⌈ The callback function LinSM\_GotoSleepIndication is only available if the LinSM module is configured as LIN slave node on at least one channel. In a pure LIN master configuration, this function is not available. This

<span id="page-40-0"></span>depends on the configuration parameters LinSMNodeType.⌋ ()

**8.5.2 LinSM\_GotoSleepIndication**

*Service Name* LinSM\_GotoSleepIndication

)

**[SWS\_LinSM\_91000]**⌈

*Service ID [hex]* 0x03

*(inout)* None

*(out)* None

*Return value* None

*Available via* LinSM.h

DET module. ⌋ ()

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Parameters* 

*Parameters* 

*Description*

⌋()

42 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

<span id="page-41-0"></span>**8.5.3 LinSM\_GotoSleepConfirmation**

*Service Name* LinSM\_GotoSleepConfirmation

)

boolean success

void LinSM\_GotoSleepConfirmation ( NetworkHandleType network,

network Identification of the LIN channel

or not sent successfully on the network.

**[SWS\_LinSM\_00137]** ⌈If LinSMDevErrorDetect is enabled: If the state

void LinSM\_WakeupConfirmation ( NetworkHandleType network,

boolean success

success True if goto sleep was successfully sent, false otherwise

*Description* The LinIf will call this callback when the go to sleep command is sent successfully

**[SWS\_LinSM\_00136]** ⌈If LinSMDevErrorDetect is enabled: If the network parameter has an invalid value, then the error-code LINSM\_E\_NONEXISTENT\_NETWORK

LINSM\_UNINIT is active, then the error-code LINSM\_E\_UNINIT shall be reported to

**[SWS\_LinSM\_00135]**⌈

*Service ID [hex]* 0x22

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

*Available via* LinSM.h

shall be reported to the DET module. ⌋ ( )

<span id="page-41-1"></span>the DET module. ⌋ (SRS\_BSW\_00406)

**8.5.4 LinSM\_WakeupConfirmation**

)

*Service Name* LinSM\_WakeupConfirmation

**[SWS\_LinSM\_00132]**⌈

*Service ID [hex]* 0x21

*Syntax*

*Syntax*

43 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

with means of the RTE and BswM.

*Sync/Async* Synchronous

network Identification of the LIN channel

success True if wakeup was successfully sent, false otherwise

*Description* The LinIf will call this callback when the wake up signal command is sent not

**[SWS\_LinSM\_00133]** ⌈If LinSMDevErrorDetect is enabled: If the network parameter has an invalid value, then the error-code LINSM\_E\_NONEXISTENT\_NETWORK

LINSM\_UNINIT is active, then the error-code LINSM\_E\_UNINIT shall be reported to

This chapter defines all interfaces that are required to fulfill the core functionality.

table for a specific LIN channel.

bus mode is Bus-Sleep.

SM.h Function called by LinSM to indicate its current state.

Only applicable for LIN slave nodes.

Function called by LinSM to indicate the currently active schedule

Notification of the corresponding Bus State Manager that the actual

Indication of the actual bus mode by the corresponding Bus State Manager. ComM shall propagate the indicated state to the users

successfully/successfully on the network.

**[SWS\_LinSM\_00134]** ⌈If LinSMDevErrorDetect is enabled: If the state

*Reentrancy* Reentrant

*(inout)* None

*(out)* None

*Return value* None

*Available via* LinSM.h

shall be reported to the DET module. ⌋ ( )

the DET module. ⌋ (SRS\_BSW\_00406)

*File Description*

BswM\_Lin SM.h

BswM\_Lin

<span id="page-42-0"></span>**8.6 Mandatory Interfaces**

[SWS\_LinSM\_00229]⌈ **[]**⌈

*API Function Header* 

BusSleepMode ComM.h

ModeIndication ComM.h

BswM\_LinSM\_- CurrentSchedule

BswM\_LinSM\_- CurrentState

ComM\_BusSM\_-

ComM\_BusSM\_-

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

44 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

RuntimeError Det.h Service to report runtime errors. If a callout has been configured then this callout shall be called.

LinIf\_GotoSleep LinIf.h Initiates a transition into the Sleep Mode on the selected channel.

Only used for LIN master nodes.

Request LinIf.h Requests a schedule table to be executed.

This chapter defines all interfaces, which are required to fulfill an optional

Det\_ReportError Det.h Service to report development errors.

LinIf\_SetTrcvMode LinIf.h Set the given LIN transceiver to the given mode.

LinIf\_Wakeup LinIf.h Initiates the wake up process.

*API Function Header File Description*

Det\_Report-

LinIf\_Schedule-

**8.7 Optional Interfaces**

functionality of the module.

**8.8 Configurable Interfaces**

No configurable interfaces.

**[SWS\_LinSM\_00138]**⌈

<span id="page-43-0"></span>⌋()⌋ ()

<span id="page-43-1"></span>⌋()

45 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

<span id="page-44-0"></span>**9 Sequence diagrams**

UML diagram.

are shown.

more understandable.

This chapter will show use-cases for LIN communication and API usage. As the

To show the behavior of the modules in the different use-cases, there are local function calls made to show what is done and when to get information. It is not mandatory to use these local functions; they are here just to make the use-cases

communication is in real-time it is not easy to show the real-time behavior in the UML dynamic diagrams. It is advisable to read the corresponding descriptive text to each

Note that all parameters and return types are left out to make the diagrams easier to read and understand. If needed for clarification the parameter value or return value

46 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

This use-case shows the transition into the LINSM\_NO\_COM state when the gotosleep command has been received on the bus when no communication is requested.

**Figure 6 - Goto-sleep–command process (Master)**

<span id="page-45-0"></span>**9.1 Goto-sleep process**

This chapter is only applicable for LIN master nodes.

sleep command has been sent successfully on the bus.

[mode=NO\_COM]:

[mode=NO\_COM]:

CurrentState)

This chapter is only applicable for LIN slave nodes.

ComMode)

ComM\_BusSM\_ModeIndication(Channel,

BswM\_LinSM\_CurrentState(Network,

[mode=NO\_COM]:

LinSM\_RequestComMode(network, mode)

«module» ComM

This use-case shows the transition into the LINSM\_NO\_COM state when the goto-

«module» LinSM

stop\_timer()

success)

[success=true]:

setmode LINSM\_NO\_COM()

start\_timer()

LinIf\_GotoSleep(Channel): Std\_ReturnType

LinSM\_GotoSleepConfirmation(network,

<span id="page-45-1"></span>**9.1.1 Master**

«module» BswM

<span id="page-45-2"></span>**9.1.2 Slave**

AUTOSAR CP R19-11

requestedmode LINSM\_NO\_COM()

LinSM\_GotoSleepIndication(Channel)

«module» LinSM

start\_timer()

LinIf\_GotoSleep(Channel) : Std\_ReturnType

LinSM\_GotoSleepConfirmation(network,

[success=true]:

setmode LINSM\_NO\_COM()

success) stop\_timer()

47 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

**Figure 7 - Goto-sleep–command process (Slave)**

«module» ComM

[mode=NO\_COM]:

[mode=NO\_COM]:

[mode=NO\_COM]:

CurrentState)

ComMode)

ComM\_BusSM\_ModeIndication(Channel,

BswM\_LinSM\_CurrentState(Network,

LinSM\_RequestComMode(network, mode)

ComM\_BusSM\_BusSleepMode(Channel)

«module» BswM

AUTOSAR CP R19-11

48 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

The [Figure 8](#page-47-1) shows the internal wakeup. A wakeup is requested from module above

[mode=FULL\_COM]:

[mode=FULL\_COM]: BswM\_LinSM\_CurrentState(Network,

<span id="page-47-1"></span>**Figure 8 - Internal wake up**

[mode=FULL\_COM]: ComM\_BusSM\_ModeIndication (Channel, ComMode)

CurrentState)

LinSM\_RequestComMode(network, mode)

«module» LinSM

[success=true]:

setmode LINSM\_FULL\_COM()

success)

stop\_timer()

start\_timer()

LinSM\_WakeupConfirmation(network,

LinIf\_Wakeup(Channel)

«module» ComM

<span id="page-47-0"></span>**9.2 Internal wake up**

the LinSM.

«module» BswM

AUTOSAR CP R19-11

49 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

**Figure 9: Schedule Table switch**

<span id="page-48-0"></span>**9.3 Schedule switch (Master only)**

accepts the request.

«module» BswM

This chapter is only applicable for LIN master nodes.

[schedule=new\_schedule]: LinSM\_ScheduleRequest(network,

schedule)

[schedule=new\_schedule]:

<span id="page-48-1"></span>CurrentSchedule)

BswM\_LinSM\_CurrentSchedule(Network,

**[Figure 9](#page-48-1)** shows the use-cases of switching the schedule table when the LinSM

«module» LinSM

stop\_timer()

LinSM\_ScheduleRequestConfirmation(network)

LinIf\_ScheduleRequest(Channel,

start\_timer()

Schedule)

AUTOSAR CP R19-11

50 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

LinSMConfigSet 1 This container contains the configuration parameters and sub

containers of the AUTOSAR LinSm module.

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

<span id="page-49-0"></span>**10 Configuration specification**

**10.1 How to read this chapter**

**10.2Containers and configuration parameters**

meanings of the parameters describe Chapters [7](#page-19-0) and Chapter [8.](#page-32-0)

<span id="page-49-3"></span>sector may be reflashed after the ECU is placed in the vehicle.

<span id="page-49-4"></span>Development Error Detection is enabled. ⌋ (SRS\_BSW\_00167)

*Module Description* Configuration of the Lin State Manager module.

*Container Name Multiplicity Scope / Dependency* 

containers.

<span id="page-49-1"></span>LinSM module.

<span id="page-49-2"></span>*SWS\_BSWGeneral.*

**10.2.1 Configuration Tool**

**10.3LinSM\_Configuration**

*Module Name LinSM*

*Post-Build Variant Support* true

<span id="page-49-5"></span>The paragraph defines the LinSM configuration.

*SWS Item* **ECUC\_LinSM\_00209 :** 

LinSM.

**10.3.1 LinSM**

*Included Containers* 

In general, this chapter defines configuration parameters and their clustering into

The chapter [10.3](#page-49-4) specifies the structure (containers) and the parameters of the

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

Example: The LinSM\_Configuration is placed in a specific Flash sector. This flash

A configuration tool will create a configuration structure that is understood by the

**[SWS\_LinSM\_00073]** ⌈The LinSM module shall not make any consistency check of the configuration in run-time in production software. It may, however, be done if the

51 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

*Description* Timeout in seconds for the goto sleep, wakeup and schedule request calls

bus (i.e. it is bit rate dependent).

to LinIf. The timeout must be longer than a goto-sleep command on the

LinSMGeneral 1 This container contains general parameters of LIN State Manager module.

*Description* This container contains the configuration parameters and sub containers of

*Description* Specifies the maximal amount of mode request repetitions without a

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

<span id="page-50-1"></span>LinSMChannel 1..\* Describes each LIN channel the LinSM is connected to.

*Description* Describes each LIN channel the LinSM is connected to.

respective mode indication from the LinIf module until the LinSM module reports a Development Error to the Det and tries to go back to no

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

the AUTOSAR LinSm module.

<span id="page-50-0"></span>**10.3.2 LinSMConfigSet**

*Configuration Parameters* 

*Multiplicity* 1

*Included Containers* 

**10.3.3 LinSMChannel**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* --

*Range* [0 .. INF]

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_LinSM\_00207 :** 

*SWS Item* **ECUC\_LinSM\_00208 :** 

*Type* EcucIntegerParamDef

*Name* LinSMModeRequestRepetitionMax

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_LinSM\_00142 :** 

*SWS Item* **ECUC\_LinSM\_00144 :**  *Name* LinSMConfirmationTimeout

*Container Name* LinSMChannel *Parent Container* LinSMConfigSet

*Parent Container* LinSMChannel

*Type* EcucFloatParamDef

communication.

*Container Name* LinSMConfigSet

*Parent Container* LinSMConfigSet

*Parent Container* LinSM

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

dependency: This parameter is only applicable for LIN slave nodes,

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

52 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

*Post-build time* --

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* LinSMNodeType *Parent Container* LinSMChannel

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_LinSM\_00211 :** 

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_LinSM\_00210 :** 

*Parent Container* LinSMChannel

*Type* EcucFloatParamDef

*Multiplicity* 0..1

*Default value* -- *Post-Build Variant Value* false

*Range* [0 .. INF]

*Scope / Dependency* scope: local

*Parent Container* LinSMChannel

*Multiplicity* 0..1

*Default value* --

*Multiplicity Configuration* 

*Multiplicity* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_LinSM\_00202 :** 

*Type* EcucBooleanParamDef

*Name* LinSMTransceiverPassiveMode

LINSM\_NO\_COM.

*Name* LinSMSilenceAfterWakeupTimeout

process is started.

*Description* Specifies the LIN node type of this channel.

*Range* MASTER Master node

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

SLAVE Slave node

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* Timeout in seconds after a failed wakeup sequence until a new wakeup

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

depending on parameter LinSMNodeType.

*Description* Selects STANDBY (true) or SLEEP (false) transceiver mode when entering

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

> allowed to contain one direction (TX or RX). Only applicable to LIN master nodes.

The schedule references to a schedule that is located in the LinIf configuration. Moreover, the PDU groups are located in the COM configuration. Note that there are two references to PDU groups. The simple reason is that a PDU group is only

53 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

*Link time* -- *Post-build time* --

*Description* This container contains general parameters of LIN State Manager module.

 true: detection and notification is enabled. false: detection and notification is disabled.

*Description* Switches the development error detection and notification on or off.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Description* Unique handle to identify one certain LIN network. Reference to one of the network handles configured in the ComM.

*Scope / Dependency* scope: local

*Parent Container* LinSMChannel

*Multiplicity* 1

*Included Containers* 

<span id="page-52-0"></span>**10.3.4 LinSMGeneral**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

LinSMSchedule 0..\*

*SWS Item* **ECUC\_LinSM\_00145 :** 

*Name* LinSMComMNetworkHandleRef

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_LinSM\_00139 :** 

*SWS Item* **ECUC\_LinSM\_00206 :**  *Name* LinSMDevErrorDetect

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Container Name* LinSMGeneral

*Parent Container* LinSMGeneral

*Parent Container* LinSM

*Type* Symbolic name reference to [ ComMChannel ]

54 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

Only applicable to LIN master nodes.

the same as the value from the LinIf.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

The schedule references to a schedule that is located in the LinIf configuration. Moreover, the PDU groups are located in the COM configuration. Note that there are two references to PDU groups. The simple reason is that a PDU group is only allowed to contain one direction

SymbolicNameReference target. The LinSM just forwards the request from the BswM to LinIf. Note that the value of the LinSMScheduleIndex shall be

*SWS Item* **ECUC\_LinSM\_00141 :**  *Name* LinSMMainProcessingPeriod

*Description* Fixed period that the MainFunction shall be called.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Switches the LinSM\_GetVersionInfo function ON or OFF.

*Link time* -- *Post-build time* --

*Parent Container* LinSMGeneral

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_LinSM\_00140 :**  *Name* LinSMVersionInfoApi *Parent Container* LinSMGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_LinSM\_00146 :** 

*SWS Item* **ECUC\_LinSM\_00001 :**  *Name* LinSMScheduleIndex *Parent Container* LinSMSchedule

(TX or RX).

*Description* This index parameter can be used by the BswM as a

*Container Name* LinSMSchedule *Parent Container* LinSMChannel

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

<span id="page-53-0"></span>**10.3.5 LinSMSchedule**

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* --

*Description* 

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

55 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

*Post-Build Variant Value* false

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-54-0"></span>**10.4Published Information**

*Scope / Dependency* scope: local

*Parent Container* LinSMSchedule

*SWS Item* **ECUC\_LinSM\_00149 :**  *Name* LinSMScheduleIndexRef

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Reference to a schedule table in the LinIf configuration

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Type* Symbolic name reference to [ LinIfScheduleTable ]

56 of 56 Document ID 255: AUTOSAR\_SWS\_LIN\_StateManager - AUTOSAR Confidential -

<span id="page-55-0"></span>**11 Not applicable requirements**

**[SWS\_LinSM\_00211]** ⌈ These requirements are not applicable to this specification.⌋

(SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00170, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00425, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00343, SRS\_BSW\_00439, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00331, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_BSW\_00334,

SRS\_Lin\_01590, SRS\_Lin\_01560, SRS\_Lin\_01577, SRS\_BSW\_00438)