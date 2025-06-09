Enhanced multi core usage support Changed Document Status from

Final to published

(DRAFT)

Editorial changes

Editorial changes

default errors

parameters

production errors

 Supports BusMirror concept Enhanced multi core usage

 Removed references to HIS Renamed "default error" to "development error"

minor corrections / clarifications /

Added TX conflict detectionsupport

Changed development errors to

Removed obsolete configuration

Improved description of extended

editorial changes; for details please refer to the ChangeDocumentation

1 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

**Document Title** Specification of FlexRay Driver

**Document Change History**

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 26

Removed NULL\_PTR Det check for

FrBufferReconfig into 3 config

FrReconfigLPduSupport and

Replaced Dem events by genuine

Removed integrator requirement for

FR\_E\_INV\_FRAMELIST\_SIZE

Removed chapter(s) on change

Clarifications and corrections of

 Reclassification of production errors to extended production errors.

Small corrections and clarification

 New service for reading the FlexRay configuration parameters at runtime Update of configuration parameters according to the FlexRay Protocol

 Added support for FlexRay Protocol 3.0 compliant FlexRay controllers

 Added receive-FIFO support including Message-ID filtering New services to retrieve diagnosticand status information (clock correction, sync frame tables, aggregated channel status, slot

Added transmission cancelation

Removed relative timer support

Legal disclaimer revised

existing requirements

on existing features

Specification 3.0

status)

support.

parameters FrPrepareLPduSupport,

Splitted config parameter

FrDisableLPduSupport.

uppercase letters

Fr\_GeneralTypes.h

Added new DET error

Editorial changes

documentation

2 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

**Document Change History**

Fr\_Init().

**Date Release Changed by Change Description**

Release Management

Release Management

Administration

Administration

Administration

Administration

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

Legal disclaimer revised

 Added NM-Vector Support Added dynamic frame length support for dynamic FlexRay

Added API service for coldstart

Document meta information

Renamed members of

 Renamed API function Fr\_TransmitTxLSdu(),

 Added new API function Fr\_PrepareLPdu() Added new API function

Small layout adaptations made

Fr\_CheckTxLSduSTatus(),

Fr\_POCStatusType according to FlexRay Protocol Specification 2.1

Fr\_ReceiveRxLSdu() and related

Added reference to BSW Scheduler

Reworked API function DET and

 Reworked DET error codes Updated traceability table Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

segment

control

extended

API types.

Fr\_StopMTS()

DEM reporting

Second release

Initial release

SWS

3 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

Administration

Administration

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

4 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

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

6 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

11 Not applicable requirements [........................................................................](#page-112-0) 113

7 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

<span id="page-6-0"></span>**1 Introduction and functional overview**

are executed only in the context of the FrIf.

CCs using one or several FlexRay Drivers.

among different types is used to access a particular CC.

parameters to Fr module specific configuration data structures.

The FlexRay Driver (Fr) abstracts the hardware related implementation details of specific FlexRay Communication Controllers (CC). This specification basically relies on FlexRay CCs compliant to the FlexRay specification [\[13\].](#page-10-3) Additionally older FlexRay controllers compliant to FlexRay specification [\[14\]](#page-11-1) are supported by this specification. Different behaviours in this SWS resulting from the different supported FlexRay specifications are pointed out as footnotes or remarks where applicable.

All supported features of a FlexRay controller are encapsulated within the Fr module and shall be accessed via this uniform interface only. The APIs provide abstract functional operations that are mapped to a sequence of hardware accesses depending on the actual implemented Fr module. Thus, the FlexRay Interface (FrIf), as the user of the Fr module, is independent of the underlying FlexRay CC hardware. The Fr module doesn't have a main-function or an ISR. All Fr module API functions

A single Fr module supports only a single type of FlexRay CC hardware implementation. The Fr supports multiple FlexRay CCs of this single hardware implementation. The FlexRay Driver's prefix is uniquely assigned per Fr module to allow usage of different FlexRay Drivers, the names of which are separated by namespace. The FrIf can access different FlexRay CC hardware implementations using different FlexRay Drivers. The FrIf configuration determines which driver from

The configuration of the Fr module shall be done at system configuration time, with the Fr module's specific configuration being generated by a Module Configuration Generator (MCG), which translates the parameters out of the ECU configuration

[Figure 1](#page-7-0) depicts the basic structure of the FlexRay stack. One FrIf accesses several

8 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

<span id="page-7-0"></span>CC 1 Type A

CC 2 Type A

FlexRay Driver A (Fr\_1\_A)

> CC 3 TypeA

CC 1 Type B

FlexRay Physical Medium

**Figure 1: FlexRay stack module overview**

FlexRay Driver B (Fr\_2\_B)

FlexRay Interface (FrIf)

CC 1 Type C

CC 2 Type C

FlexRay Driver C (Fr\_3\_C)

AUTOSAR CP R19-11

Hardware

Software

9 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

Synchronized A FlexRay CC is considered synchronized, to the FlexRay cluster connected to, as

((!vPOC!Freeze) && (vPOC!State == NORMAL\_ACTIVE) ||

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

API Application Programming Interface AUTOSAR Automotove Open Systems Architecture

MCG Module Configuration Generator CC Communication Controller CHI Controller Host Interface FIFO First In First Out buffer

Fr Autosar Module: FlexRay Driver FrIf Autosar Module: FlexRay Interface

ISR Interrupt Service Routine

NIT FlexRay Network Idle Time

MCU Microcontroller Unit

n/a Not Applicable OS Operating System PLL Phase Locked Loop

SW SoftWare

<span id="page-8-1"></span>**2.1 Glossary of terms**

*Term: Definition:*

SW-C SoftWare Component

XML Extensible Markup Language

FlexRay cluster.

DEM/Dem Autosar Module: Diagnostic Event Manager DET/Det Autosar Module: Default Error Tracer

FrTp Autosar Module: FlexRay Transport Protocol FrTrcv Autosar Module: FlexRay Transceiver Driver

MISRA Motor Industry Software Reliability Association

POC Protocol Operation Control (see [\[13\]](#page-10-3) for details)

POCState Actual CC internal state of the POC. This state might differ from vPOC!State in

vPOC Data structure provided from the CC to the host at the CHI, which contains the

absolute timer An absolute timer is set to and triggered by an absolute global time of a FlexRay

buffer A buffer in the context of the Fr SWS describes a hardware transmit/receive

Macrotick The macrotick represents the smallest unit of the global synchronized time of a

cluster A communication system of multiple nodes connected to each other.

cycle for transmission or reception.

long as the following condition holds true:

(vPOC!State == NORMAL\_PASSIVE))

cluster. The FlexRay global time consists of a cycle and a macrotick offset

resource, part of the FlexRay controller that is mapped to a FlexRay slot, channel,

actual POC status of the CC (see [\[13\]](#page-10-3) for details).

certain cases, e.g., after FREEZE command invocation (see [\[13\]](#page-10-3) for details).

LPdu Datalink layer Protocol Datagram Unit MCAL Microcontroller Abstraction Layer

SchM Autosar Module: Schedule Manager SRS System Requirements Specification

*Abbreviation: Description:*

BSW Basic Software

ID/Id Identifier

ECU Electronic Control Unit

10 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

11 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

<span id="page-10-3"></span>[13] ISO 17458-2:2013, Road vehicles -- FlexRay communications system --

<span id="page-10-0"></span>**3 Related documentation**

[1] List of Basic Software Modules, AUTOSAR\_TR\_BSWModuleList.pdf

[2] Layered Software Architecture,

AUTOSAR\_SRS\_BSWGeneral.pdf

[4] Specification of ECU Configuration, AUTOSAR\_TPS\_ECUConfiguration.pdf

<span id="page-10-5"></span>[5] Specification of Standard Types, AUTOSAR\_SWS\_StandardTypes.pdf

[6] Specification of Platform Types, AUTOSAR\_SWS\_PlatformTypes.pdf

<span id="page-10-6"></span>[7] Specification of FlexRay Interface, AUTOSAR\_SWS\_FlexRayInterface.pdf

[8] Specification of FlexRay Transceiver Driver,

[11] AUTOSAR Basic Software Module Description Template

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-10-4"></span>[12] General Specification of Basic Software Modules

Part 2: Data link layer specification, 2013-01-21

AUTOSAR\_SWS\_FlexRayTransceiver.pdf

[9] Specification of BSW Scheduler, AUTOSAR\_SWS\_BSW\_Scheduler.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-10-2"></span>**3.2 Related standards and norms**

[10] Specification of Memory Mapping AUTOSAR\_SWS\_MemoryMapping.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules,

<span id="page-10-1"></span>**3.1 Input documents** 

12 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

<span id="page-11-1"></span>[14] 2005, FlexRay Consortium, FlexRay Communication Systems Protocol

AUTOSAR provides a General Specification on Basic Software modules [\[12\]](#page-10-4) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

Specification, Version 2.1 Revision A.

required specification for FlexRay Driver.

BSW General), which is also valid for FlexRay Driver.

<span id="page-11-0"></span>**3.3 Related specification**

13 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

**[SWS\_Fr\_00449]** ⌈ In the dynamic segment of each FlexRay Communication Cycle, a transmit/receive buffer of a FlexRay Communication Controller shall be used only one particular LPdu. This limits the reconfiguration possibilities and thus restricts the number of transmittable (sent and received) LPdus per dynamic segment to the accumulated number (over all CCs on one ECU) of transmit/receive buffers connected to one cluster. This limitation results from the unpredictability of the time of transmission of an LPdu within the dynamic segment. Because of that a point in time for the reconfiguration of a certain buffer for multiple usages within the dynamic

The FlexRay Communication stack can be used wherever high data rates and fault tolerant communication (in conjunction with [\[13\]\)](#page-10-3) are required. Furthermore it enables

<span id="page-12-0"></span>**4 Constraints and assumptions**

segment cannot be predetermined. ⌋ ()

<span id="page-12-2"></span>**4.2 Applicability to car domains**

the synchronized operation of several ECUs within a car.

<span id="page-12-1"></span>**4.1 Limitations**

14 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

**[SWS\_Fr\_00464]** ⌈ The file *Fr.h* shall contain all types and function prototypes

**[SWS\_Fr\_00116]** ⌈ The code file structure shall not be completely defined within

this specification. ⌋ (SRS\_BSW\_00346, SRS\_BSW\_00380, SRS\_BSW\_00158)

<span id="page-13-0"></span>**5 Dependencies to other modules**

Modules that use Fr module:

Modules used by the Fr module:

Other Module dependencies:

initialization. ⌋ ()

<span id="page-13-1"></span>**5.1 File structure**

presented in this section.

**5.1.1 Code file structure**

**5.1.2 Header file structure**

required by the Fr module's environment. ⌋ ()

This chapter lists the modules interacting with the Fr module.

The EcuM initializes the Fr module by calling Fr\_Init.

mechanisms for data consistency when required. ⌋ ()

Controllers in a uniform and abstract way.

 The FrIf is the only user of the Fr module (except initialization by EcuM). It uses the Fr module(s) to access possibly different FlexRay Communication

**[SWS\_Fr\_00453]** ⌈ The Fr module shall use the BSW Scheduler

 **[SWS\_Fr\_00454]** ⌈ On certain systems the CC might share resources with other components (e.g., the MCU), and might depend on their configurations. If those resources are within the scope of the other modules (e.g., PLL configuration, memory mapping), then the Fr module doesn't configure those components but requires that their initialization precede the Fr module's

This section gives an overview about the files and their relations required for a proper implementation of the Fr module. Please note that the file structure is not completely specified but the implementation shall use at least the files and the file structure

15 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

**[SWS\_Fr\_00117]** ⌈ *Fr\_GeneralTypes.h* shall contain all types and constants that

are shared among the AUTOSAR FlexRay modules Fr, FrIf and FrTrcv. ⌋ ()

SWS\_Fr\_00080

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

16 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

<span id="page-15-0"></span>**6 Requirements traceability**

SRS\_BSW\_00003 All software modules shall provide

SRS\_BSW\_00005 Modules of the µC Abstraction Layer

horizontal interfaces

SRS\_BSW\_00010 The memory consumption of all Basic SW

SRS\_BSW\_00006 The source code of software modules

dependent.

SRS\_BSW\_00009 All Basic SW Modules shall be

standard.

platforms.

SRS\_BSW\_00161 The AUTOSAR Basic Software shall

SRS\_BSW\_00162 The AUTOSAR Basic Software shall

SRS\_BSW\_00164 The Implementation of interrupt service

SRS\_BSW\_00168 SW components shall be tested by a

SRS\_BSW\_00170 The AUTOSAR SW Components shall

SRS\_BSW\_00172 The scheduling strategy that is built inside

SRS\_BSW\_00306 AUTOSAR Basic Software Modules shall

driver demands

Basis-SW

system

to higher software layers

**Requirement Description Satisfied by**

BSW101 - SWS\_Fr\_00032

version and identification information

(MCAL) may not have hard coded

above the µC Abstraction Layer (MCAL) shall not be processor and compiler

documented according to a common

Modules shall be documented for a defined configuration for all supported

SRS\_BSW\_00158 - SWS\_Fr\_00116

provide a hardware abstraction layer

routines shall be done by the Operating System, complex drivers or modules

function defined in a common API in the

dependency from faults, signal qualities,

the Basic Software Modules shall be compatible with the strategy used in the

SRS\_BSW\_00305 Data types naming convention SWS\_Fr\_00077

be compiler and platform independent

SRS\_BSW\_00307 Global variables naming convention SWS\_Fr\_00098 SRS\_BSW\_00308 AUTOSAR Basic Software Modules shall SWS\_Fr\_00102

provide information about their

provide a microcontroller abstraction layer which provides a standardized interface

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00080

SWS\_Fr\_00014

SWS\_Fr\_00602

SWS\_Fr\_00097

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00027

SWS\_Fr\_00116

SWS\_Fr\_00076

SWS\_Fr\_00099

SWS\_Fr\_00099

17 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

not define global data in their header files,

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_Fr\_00602

the interrupt frame definition from the

and functions that are running in interrupt

SRS\_BSW\_00327 Error values naming convention SWS\_Fr\_00602

of functions where source code is used

separate error and status information

specified if it is called from interrupt

an XML file that contains the meta data

SRS\_BSW\_00335 Status values naming convention SWS\_Fr\_00602

AUTOSAR ECU out of modules provided as source code and modules provided as

configuration of Basic SW modules shall be preferably in physical time unit

shall provide at least a basic set of

instances of BSW drivers shall be in

in a standard type header file

constants shall be placed and organized

compiler specific scope shall be placed

shall avoid the duplication of code

but in the C file

service routine

SRS\_BSW\_00314 All internal driver modules shall separate

SRS\_BSW\_00325 The runtime of interrupt service routines

SRS\_BSW\_00328 All AUTOSAR Basic Software Modules

SRS\_BSW\_00330 It shall be allowed to use macros instead

and runtime is critical

SRS\_BSW\_00331 All Basic Software Modules shall strictly

SRS\_BSW\_00334 All Basic Software Modules shall provide

SRS\_BSW\_00341 Module documentation shall contains all needed informations

object code, even mixed

SRS\_BSW\_00343 The unit of time for specification and

SRS\_BSW\_00344 BSW Modules shall support link-time configuration

configuration

module files

SRS\_BSW\_00347 A Naming seperation of different

SRS\_BSW\_00348 All AUTOSAR standard types and

SRS\_BSW\_00353 All integer type definitions of target and

place

SRS\_BSW\_00345 BSW Modules shall support pre-compile

SRS\_BSW\_00346 All AUTOSAR Basic Software Modules

SRS\_BSW\_00333 For each callback function it shall be

context or not

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

SRS\_BSW\_00342 It shall be possible to create an

context shall be kept short

SWS\_Fr\_00032

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00099

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00080

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00080

SWS\_Fr\_00116

SWS\_Fr\_00602

SWS\_Fr\_00032

SWS\_Fr\_00070

SWS\_Fr\_00602

SWS\_Fr\_00027, SWS\_Fr\_00032

SWS\_Fr\_00070, SWS\_Fr\_00340

18 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

and organized in a single type header

callback functions shall avoid return types

callback functions are allowed to have

keywords of compiler specific scope shall be placed and organized in a compiler specific type and keyword header

parameter is forbidden for all AUTOSAR

AUTOSAR Basic Software Module shall

a readable module vendor identification

module identifier in the header file and in

memory shall be placed into separate c-

the module XML description file.

function to read out the version information of a dedicated module

shall apply a naming rule for

enabling/disabling the existence of the

SRS\_BSW\_00413 An index-based accessing of the SWS\_Fr\_00075

be named according the defined

implemented by AUTOSAR Basic Software Modules shall be void

SRS\_BSW\_00358 The return type of init() functions

SRS\_BSW\_00359 All AUTOSAR Basic Software Modules

SRS\_BSW\_00360 AUTOSAR Basic Software Modules

parameters

SRS\_BSW\_00361 All mappings of not standardized

SRS\_BSW\_00371 The passing of function pointers as API

SRS\_BSW\_00373 The main processing function of each

SRS\_BSW\_00374 All Basic Software Modules shall provide

SRS\_BSW\_00375 Basic Software Modules shall report wake-up reasons

SRS\_BSW\_00377 A Basic Software Module can return a module specific types

SRS\_BSW\_00379 All software modules shall provide a

files

SRS\_BSW\_00380 Configuration parameters being stored in

SRS\_BSW\_00386 The BSW shall specify the configuration for detecting an error

SRS\_BSW\_00404 BSW Modules shall support post-build configuration

SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets

SRS\_BSW\_00407 Each BSW module shall provide a

implementation

values

API

SRS\_BSW\_00410 Compiler switches shall have defined

SRS\_BSW\_00411 All AUTOSAR Basic Software Modules

convention

Basic Software Modules

other than void if possible

SWS\_Fr\_00032

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00137

SWS\_Fr\_00602

SWS\_Fr\_00505, SWS\_Fr\_00506, SWS\_Fr\_00507, SWS\_Fr\_00508,

19 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

instances of BSW modules shall be done

for one module shall be separated into a

shall report error events only after the

information is done within the DEM

shall be describable with the means of

shall not be allowed to enter a wait state

shall provide means to model the defined trigger conditions of schedulable objects

processing function(s) has to be executed

SRS\_BSW\_00429 Access to OS is restricted SWS\_Fr\_00602

processing functions for read/receive and

possibility to define RAM segments which are not to be initialized during startup

SRS\_BSW\_00439 Enable BSW modules to handle interrupts SWS\_Fr\_00602

BSW module shall follow the signature provided by RTE to invoke servers via

allowed to be called from task bodies provided by the BSW Scheduler

consistency of data which is shared

documented in the BSW module

in a specific order or sequence

configuration structure as single

SRS\_BSW\_00414 Init functions shall have a pointer to a

SRS\_BSW\_00415 Interfaces which are provided exclusively

dedicated header file

SRS\_BSW\_00416 The sequence of modules to be initialized shall be configurable

DEM is fully operational.

SRS\_BSW\_00423 BSW modules with AUTOSAR interfaces

the SW-C Template

SRS\_BSW\_00424 BSW module main processing functions

SRS\_BSW\_00425 The BSW module description template

between BSW modules

description template

SRS\_BSW\_00428 A BSW module shall state if its main

SRS\_BSW\_00432 Modules should have separate main

SRS\_BSW\_00433 Main processing functions are only

SRS\_BSW\_00437 Memory mapping shall provide the

structure

SRS\_BSW\_00438 Configuration data shall be defined in a

SRS\_BSW\_00440 The callback function invocation by the

SRS\_BSW\_00441 Naming convention for type, macro and

Rte\_Call API

function

write/transmit data path

SRS\_BSW\_00426 BSW Modules shall ensure data

SRS\_BSW\_00427 ISR functions shall be defined and

SRS\_BSW\_00417 Software which is not part of the SW-C

SRS\_BSW\_00422 Pre-de-bouncing of error status

parameter

SWS\_Fr\_00509, SWS\_Fr\_00511, SWS\_Fr\_00512, SWS\_Fr\_00514

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00597

SWS\_Fr\_00593

SWS\_Fr\_00017

SWS\_Fr\_00148

SWS\_Fr\_00610

SWS\_Fr\_00035

SWS\_Fr\_00036

SWS\_Fr\_00602

SWS\_Fr\_00602

SWS\_Fr\_00106

SWS\_Fr\_00093, SWS\_Fr\_00094

SWS\_Fr\_00593, SWS\_Fr\_00594, SWS\_Fr\_00595, SWS\_Fr\_00596,

SWS\_Fr\_00005, SWS\_Fr\_00092, SWS\_Fr\_00093, SWS\_Fr\_00094, SWS\_Fr\_00440, SWS\_Fr\_00441,

20 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

SRS\_BSW\_00447 Standardizing Include file structure of

SRS\_BSW\_00449 BSW Service APIs used by Autosar

Std\_ReturnType

SRS\_Fr\_05000 Synchronous SW Modules shall be supported

SRS\_Fr\_05001 Asynchronous SW Modules shall be supported

SRS\_Fr\_05002 FlexRay Interface and FlexRay Driver

SRS\_Fr\_05005 The CC Hardware FIFO Mechanism shall

SRS\_Fr\_05006 Abstraction of FlexRay-Specific Features shall be provided

SRS\_Fr\_05011 Initialization of the Low-Level Parameters shall be available

SRS\_Fr\_05024 The software interface of the Driver shall

Transmit/Receive Buffers shall be

be independent of the CC buffers'

SRS\_Fr\_05019 FlexRay Global Time shall be provided SWS\_Fr\_00042

SRS\_Fr\_05033 Tick Conversion shall be provided SWS\_Fr\_00602

SRS\_Fr\_05046 Absolute Alarms of a CC shall be enabled SWS\_Fr\_00034

provide a software interface to apply rate and offset correction terms to a specific

SRS\_Fr\_05044 CC's Absolute Timer shall be provided SWS\_Fr\_00033, SWS\_Fr\_00095

be supported

SRS\_Fr\_05012 Initialization of the FlexRay CC

configuration

SRS\_Fr\_05047 Absolute Alarms of a CC shall be disabled

SRS\_Fr\_05048 Absolute Alarms of a CC shall be acknowledged

SRS\_Fr\_05052 Cycle Length in Macroticks shall be provided

SRS\_Fr\_05053 The FlexRay software modules shall

SRS\_Fr\_05055 Timer Interrupts during Shutdown shall be

Cluster

avoided

available

time

SRS\_BSW\_00450 A Main function of a un-initialized module shall return immediately

Service

BSW Modules Implementing Autosar

Application Software shall return a

shall operated synchronized to the global

SRS\_Fr\_05003 Slot/Cycle Multiplexing shall be supported SWS\_Fr\_00005, SWS\_Fr\_00092,

SWS\_Fr\_00148, SWS\_Fr\_00524,

SWS\_Fr\_00465, SWS\_Fr\_00466

SWS\_Fr\_00480

SWS\_Fr\_00539

SWS\_Fr\_00467

SWS\_Fr\_00044

SWS\_Fr\_00107

SWS\_Fr\_00010

SWS\_Fr\_00011

SWS\_Fr\_00014

SWS\_Fr\_00017

SWS\_Fr\_00012

SWS\_Fr\_00152

SWS\_Fr\_00009, SWS\_Fr\_00091

SWS\_Fr\_00034, SWS\_Fr\_00035, SWS\_Fr\_00036, SWS\_Fr\_00108

21 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

SRS\_Fr\_05058 The configuration of the FlexRay Driver

SRS\_Fr\_05059 The Driver shall be configure the CC's transmit/receive buffers

SRS\_Fr\_05064 Abstraction of FlexRay CC-specific

SRS\_Fr\_05065 The FlexRay Driver shall be able to

is Out of Sync

SRS\_Fr\_05106 The Buffer of a specific CC in Normal

SRS\_Fr\_05114 A FlexRay CC Communication shall be aborted when wanted

SRS\_Fr\_05115 The FlexRay CC Communication shall be halted when wanted

SRS\_Fr\_05116 Initialization of FlexRay CC shall be available

SRS\_Fr\_05117 A Wake-Up Pattern shall be sent on a specific channel of a CC

SRS\_Fr\_05125 The FlexRay Driver shall provide services

SRS\_Fr\_05169 Timer Interrupts during Start-up shall be

to handle interrupts of a FlexRay Communication Controller.

SRS\_Fr\_05120 FlexRay CC POC Status shall be provided

avoided

SRS\_Fr\_05109 The FlexRay Driver shall provide a

FlexRay CC

CCs of the same type

SRS\_Fr\_05072 The FlexRay Driver shall raise an error if

time.

shall be defined at system configuration

communicate with at least four FlexRay

the FlexRay Time Services function is called after the communication of the CC

Active Mode shall be reconfigurable

software interface to start-up a specific

Implementation shall be provided

22 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

**[SWS\_Fr\_00465]** ⌈ A single Fr module offers a uniform way to use features of FlexRay CCs independent of the CC implementation, thus hiding the actual hardware

**[SWS\_Fr\_00466]** ⌈ The Fr module maps abstract functional requests to sequences

This chapter lists requirements that shall be fulfilled by Fr module implementations.

<span id="page-21-4"></span>**[SWS\_Fr\_00076]** ⌈ The Fr module's implementer shall replace all prefixes Fr within the Fr specification by a vendor specific prefix Fr\_<Vendor Id>\_<Vendor specific name> during implementation to allow the usage of different FlexRay Drivers within one build system. The Fr module's implementer shall apply this rule to all prefixes within filenames, Fr module specific datatypes, Fr module specific constants, Fr module specific global variables and API functions.

<span id="page-21-3"></span>**[SWS\_Fr\_00097]** ⌈ The Fr module shall implement the API functions specified by the Fr SWS as real C-code functions and shall not implement the API functions as

**[SWS\_Fr\_00479]** ⌈ The rationale of [SWS\\_Fr\\_00097](#page-21-3) is to allow object code module

**[SWS\_Fr\_00102]** ⌈ None of the Fr module's header files shall define global

**[SWS\_Fr\_00106]** ⌈ The Fr module or the underlying hardware or both shall stop

FlexRay timers in case of loss of synchronization. ⌋ (SRS\_Fr\_05055)

implementation (registers, buffers, etc.) from upper layers. ⌋ (SRS\_Fr\_05064)

of CC specific hardware accesses. ⌋ (SRS\_Fr\_05064)

<span id="page-21-2"></span>**7.2 Implementation Requirements**

⌋ (SRS\_BSW\_00347)

integration. ⌋ ()

macros. ⌋ (SRS\_BSW\_00342)

variables. ⌋ (SRS\_BSW\_00308)

The implementation may assume that

A detailed description for all API services can be found in chapter [8.](#page-29-0)

<span id="page-21-0"></span>**7 Functional specification**

<span id="page-21-1"></span>**7.1 General description**

 The Fr module's environment shall call all LPdu-based services (Fr\_TransmitTxLPdu(), Fr\_ReceiveRxLPdu(), Fr\_CheckLPduTxStatus(), Fr\_PrepareLPdu()) synchronous to the FlexRay global time (at predefined determined points in time) in case of proper

The Fr module's environment may call all non LPdu-based services at any

Users of the Fr identify Fr resources by using an indexing scheme as depicted in

**Figure 2 FlexRay Driver indexing scheme**

**[SWS\_Fr\_00075]** ⌈ CCs are identified via controller indices (Fr\_CtrlIdx).

**[SWS\_Fr\_00467]** ⌈ Each driver's CCs are identified by controller indices 0 to (n-1)

**[SWS\_Fr\_00344]** ⌈ For each FlexRay CC the connected channels are identified by

**[SWS\_Fr\_00468]** ⌈ A dedicated type that holds the enumerations FR\_CHANNEL\_A,

**[SWS\_Fr\_00469]** ⌈ Channel indices are only valid within a tuple <Fr\_CtrlIdx,

FR\_CHANNEL\_B or FR\_CHANNEL\_AB represents the channel index. ⌋ ()

by an LPdu index (Fr\_LPduIdx).⌋ (SRS\_Fr\_05003, SRS\_Fr\_05024)

where n is the number of CCs controlled by the particular Fr. ⌋ (SRS\_Fr\_05065)

time independent from the FlexRay global time.

system operation.

<span id="page-22-0"></span>**7.3 Indexing Scheme**

<span id="page-22-1"></span>The following Fr resources are available:

channel indices (Fr\_ChnlIdx).⌋ ()

⌋ (SRS\_BSW\_00413)

Fr\_ChnlIdx>. ⌋ ()

[Figure 2.](#page-22-1)

23 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

**[SWS\_Fr\_00005]** ⌈ Each FlexRay frame processed by Fr API functions is identified

24 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

[Figure 3](#page-24-1) shows the POC states of the FlexRay CC and the transitions applicable to

**[SWS\_Fr\_00438]** ⌈ All API functions other than those listed above shall not change

**[SWS\_Fr\_00470]** ⌈ Each LPdu carries the LSdu. Each controller's LPdus are

**[SWS\_Fr\_00471]** ⌈ LPdu indices are only valid within a tuple <Fr\_CtrlIdx,

a FlexRay frame as a key: {Slot ID, Channel, cycle repetition, base cycle,

timers are identified via absolute timer indices (Fr\_AbsTimerIdx).⌋ ()

**[SWS\_Fr\_00474]** ⌈ Absolute timer indices are only valid within a tuple

by the corresponding CC. ⌋ ()

Fr\_LPduIdx>. ⌋ ()

transmit/receive}. ⌋ ()

particular CC. ⌋ ()

<Fr\_CtrlIdx, Fr\_AbsTimerIdx>. ⌋ ()

<span id="page-23-0"></span>**7.4 POC state machine control**

 Fr\_StartCommunication() Fr\_HaltCommunication() Fr\_AbortCommunication()

Fr\_ControllerInit() ⌋ ()

the POC state of the FlexRay CC.

the Fr module API functions. Note that

state of a FlexRay CC are:

Fr\_SendWUP()

these FlexRay CCs within the context of this Fr module.

passed by the host at the CHI (see [\[13\]](#page-10-3) for details). ⌋ ()

identified by LPdu indices from 0 to (n-1) where n is the number of LPdus processed

**[SWS\_Fr\_00472]** ⌈ An Fr\_LPduIdx uniquely identifies the following parameters of

**[SWS\_Fr\_00345]** ⌈ Each FlexRay CC contains absolute timers. Absolute FlexRay

The FlexRay Driver numbering scheme [\(Figure 2\)](#page-22-1) assigns indices to these items on a per-driver basis. Note that only the FlexRay CCs handled by one specific Fr module (i.e., the FlexRay CCs of type A in the example given) are being assigned indices within the context of this Fr module. All other CCs (e.g., the FlexRay CC of type B) are not handled by this Fr module and thus no indices have been assigned to

**[SWS\_Fr\_00477]** ⌈ Since a FlexRay CC is condition-based, it internally maintains a state machine, the Protocol Operation Control (POC) state machine. The state transitions are driven both by hardware related events as well as by commands

**[SWS\_Fr\_00478]** ⌈ The CHI commands driving the POC state machine are incorporated into several Fr module API functions. API functions affecting the POC

**[SWS\_Fr\_00473]** ⌈ Each CC's absolute timers are identified by absolute timer indices from 0 to (n-1), where n is the number of absolute timers controlled by the

certain transitions (marked with \*) ) are performed by the invocation of a single

certain transitions might be implicitly performed by the FlexRay CC without

certain transitions specified cannot be performed by the current Fr module API

API function call (Fr\_ControllerInit()).

external command invocation (dotted arrow)

(not drawn in [Figure 3](#page-24-1) – compare to [\[5\]\)](#page-10-5).

<span id="page-24-1"></span><span id="page-24-0"></span>**7.5 FIFO support and message ID filtering**

SRS\_Fr\_05006)

25 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

**Figure 3 FlexRay Driver POC state machine control** ⌋ ()

To efficiently support reception in certain use-cases, FlexRay controllers might support receive-FIFOs. The receive-FIFOs accept FlexRay frames based on a set of configured filter criterias which match FlexRay specific properties such as frameID,

**[SWS\_Fr\_00593]** ⌈ The hardware receive-FIFO shall be used if the FIFO filtercriterias as configured can be applied to the hardware FIFO. ⌋ (SRS\_Fr\_05005,

cycle, channel, as well as protocol add-ons like the message ID, in hardware.

26 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

The CC configuration parameters related to frame transmission and reception shall be derived from the communication matrix the CC is mapped to within the FrIf. ⌋ ()

**[SWS\_Fr\_00594]** ⌈ All LPdus (as configured within FrIf) matching a receive-FIFO's filter-criteria shall be assigned to the respective receive-FIFO. ⌋ (SRS\_Fr\_05005)

**[SWS\_Fr\_00595]** ⌈ No specific buffers shall be assigned to LPdus that are

**[SWS\_Fr\_00596]** ⌈ If Fr\_ReceiveRxLPdu() is called for an LPdu assigned to the receive FIFO, the service Fr\_ReceiveRxPdu() consumes the first valid frame out of the respective FIFO and returns it as received frame. There is no receive-FIFO

**Hint:** This restricted implementation of the receive-FIFO covers a very typical use-

All received (L)Pdus assigned to the FIFO shall be processed by a single

The upper layer does not care about the specific assignment of (L)Pdus to

**[SWS\_Fr\_00597]** ⌈ LPdus received via the FIFO shall be returned in the same

**[SWS\_Fr\_00080]** ⌈ The Fr module shall provide an XML file that contains the data, which is required for the SW identification and configuration parameters. This file shall describe vendor specific configuration parameters if applicable. ⌋ (SRS\_BSW\_00003, SRS\_BSW\_00334, SRS\_BSW\_00374, SRS\_BSW\_00379)

**[SWS\_Fr\_00480]** ⌈ A driver MCG reads the ECU configuration parameters of the Fr and the FrIf modules. While cluster related configuration parameters are contained in the FrIf module's configuration, CC related configuration parameters are contained in the Fr module's configuration. The Fr module's specific configuration tool shall read both ECU module configurations to derive the configuration parameters for all

**[SWS\_Fr\_00481]** ⌈ All frame transmission/reception related configuration parameters are located only in the FrIf module description (within configuration containers 'FrIfLPdu' and 'FrIfFrameTriggering'). The Fr must be able to handle all transmission/reception requests of all related LPdus. The LPdus within the FrIf configuration contain both an LPduIdx which is passed to the Fr API as well as a link to a frame triggering that holds the link of the LPdu to the FlexRay network

specific API, thus keeping the upper layers unaffected. ⌋ (SRS\_Fr\_05005)

order as they were received on the FlexRay network. ⌋ (SRS\_Fr\_05005)

FlexRay CCs mapped to the Fr module. ⌋ (SRS\_Fr\_05058)

assigned to a receive-FIFO. ⌋ (SRS\_Fr\_05005)

case (FrTp):

upper layer module.

FlexRay FrameTriggerings.

<span id="page-25-0"></span>**7.6 Configuration description**

(assignment to Slot, channel, cycle).

27 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

configuration to the particular device is not supported (e.g. configuration features supported in [\[13\],](#page-10-3) but

This can result from either from running out of resources (e.g. buffers) or the mapping of the

**[SWS\_Fr\_00482]** ⌈ For optimization purposes the Fr MCG shall read the FrIf job list for detecting the points in time certain actions on the Fr will be synchronously

**[SWS\_Fr\_00483]** ⌈ Based on those invocation times the Fr MCG might decide certain resource alignment optimizations for transmission and reception (share

**[SWS\_Fr\_00003]** ⌈ If the FrIf job list contains dedicated buffer reconfiguration entries that allow for optimization, then the Fr module's MCG may decide to share

**[SWS\_Fr\_00624]** ⌈ If an LPdu is dynamically reconfigurable ('FrIfReconfigurable' set to true) the MCG shall decide to assign a single

**[SWS\_Fr\_00484]** ⌈ The Fr MCG shall have knowledge about the capabilities of the CC and the corresponding driver, therefore this tool is called driver dependent. ⌋ ()

**[SWS\_Fr\_00485]** ⌈ If an Fr MCG is unable to map all required communication

**[SWS\_Fr\_00486]** ⌈ The number of supported FlexRay CCs is defined at

**[SWS\_Fr\_00027]** ⌈ The Fr module shall support the pre-compile-time and post-

An assignment of those configuration classes to configuration parameters can be

**Hint:** The description of the software configuration itself is not part of this

A detailed description of all Fr related configuration parameters is specified in chapter [10](#page-91-0) of this document. Additionally the configuration parameters of the FrIf (see

**[SWS\_Fr\_00487]** ⌈ The MCG shall ensure the consistency of the generated

build-time configuration classes. ⌋ (SRS\_BSW\_00345, SRS\_BSW\_00404)

chapter 10 of [\[7\]\)](#page-10-6) shall be evaluated for Fr module configuration.

operations to the available resources, then it has to report that conflict<sup>1</sup>

invoked by the FrIf (see [\[7\]](#page-10-6) for the FrIf configuration parameters). ⌋ ()

one buffer for several LPdus within the static segment. ⌋ ()

exclusive hardware message buffer to those LPdus. ⌋ ()

buffers among different LPdus). ⌋ ()

configuration time. ⌋ ()

configuration. ⌋ ()

found in chapter [10.](#page-91-0)

<span id="page-26-0"></span>**7.7 Error classification**

the device is is compliant to [\[14\]\)](#page-11-1).

 1

specification but very implementation specific.

AUTOSAR CP R19-11

. ⌋ ()

28 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Long Description:* This extended production error indicates hardware errors of the FlexRay

communication controller. Please note that this extended production

<span id="page-27-0"></span>**7.7.1 Development Errors**

parameter timer index exceeds number of available timers

Payload length parameter has an

invalid value passed as parameter

<span id="page-27-1"></span>**7.7.2 Runtime Errors**

Fr CC is not in the expected POC

<span id="page-27-2"></span>**7.7.3 Transient Faults** There are no transient faults.

<span id="page-27-3"></span>**7.7.4 Production Errors** There are no production errors

[SWS\_Fr\_00498]⌈

<span id="page-27-4"></span>**7.7.5 Extended Production Errors**

*Error Name:* FR\_E\_CTRL\_TESTRESULT [\_<Fr\_CtrlIdx>]

*Short Description:* FlexRay Controller hardware error

state

invalid value

Fr\_ConfigParamIdx

*Type or error Related error code Value [hex]*

invalid pointer in parameter list FR\_E\_PARAM\_POINTER 0x02 parameter offset exceeds bounds FR\_E\_INV\_OFFSET 0x03 invalid controller index FR\_E\_INV\_CTRL\_IDX 0x04 invalid channel index FR\_E\_INV\_CHNL\_IDX 0x05 parameter cycle exceeds 63 FR\_E\_INV\_CYCLE 0x06 Fr module was not initialized FR\_E\_INIT\_FAILED 0x08

invalid LPdu index FR\_E\_INV\_LPDU\_IDX 0x0B invalid FlexRay header CRC FR\_E\_INV\_HEADERCRC 0x0C

invalid framelist size value FR\_E\_INV\_FRAMELIST\_SIZE 0x0E

[SWS\_Fr\_00025] ⌈ Development error FR\_E\_INV\_TIMER\_IDX ⌋ () [SWS\_Fr\_00488] ⌈ Development error FR\_E\_PARAM\_POINTER⌋ ()

*Type or error Related error code Value [hex]*

[SWS\_Fr\_00489] ⌈ Development error FR\_E\_INV\_OFFSET⌋ () [SWS\_Fr\_00490] ⌈ Development error FR\_E\_INV\_CTRL\_IDX⌋ () [SWS\_Fr\_00491] ⌈ Development error FR\_E\_INV\_CHNL\_IDX⌋ () [SWS\_Fr\_00492] ⌈ Development error FR\_E\_INV\_CYCLE⌋ () [SWS\_Fr\_00494] ⌈ Development error FR\_E\_INIT\_FAILED⌋ () [SWS\_Fr\_00496] ⌈ Development error FR\_E\_INV\_LENGTH⌋ () [SWS\_Fr\_00497] ⌈ Development error FR\_E\_INV\_LPDU\_IDX ⌋ () [SWS\_Fr\_00633] ⌈ Development error FR\_E\_INV\_HEADERCRC⌋ () [SWS\_Fr\_00669] ⌈ Development error FR\_E\_INV\_CONFIG\_IDX⌋ () [SWS\_Fr\_00668] ⌈ Development error FR\_E\_INV\_FRAMELIST\_SIZE⌋ ()

The flexray driver raise the following runtime errors:

FR\_E\_INV\_TIMER\_IDX 0x01

FR\_E\_INV\_LENGTH 0x0A

FR\_E\_INV\_CONFIG\_IDX 0x0D

FR\_E\_INV\_POCSTATE 0x09

error does not address Flexray protocol errors detected on the network.

device compared to the device specification.

FlexRay controller might detect a missbehavior of the

[SWS\\_Fr\\_00147,](#page-40-0) [SWS\\_Fr\\_00176,](#page-41-0) [SWS\\_Fr\\_00181,](#page-42-0) [SWS\\_Fr\\_00520,](#page-43-0) [SWS\\_Fr\\_00186,](#page-45-0) [SWS\\_Fr\\_00190,](#page-46-0) [SWS\\_Fr\\_00195,](#page-47-0) [SWS\\_Fr\\_00201,](#page-48-0) [SWS\\_Fr\\_00216,](#page-50-0) [SWS\\_Fr\\_00223,](#page-52-0) [SWS\\_Fr\\_00613,](#page-53-0) [SWS\\_Fr\\_00232,](#page-56-0) [SWS\\_Fr\\_00243,](#page-58-0) [SWS\\_Fr\\_00248,](#page-60-0) [SWS\\_Fr\\_00529,](#page-62-0) [SWS\\_Fr\\_00543,](#page-64-0) [SWS\\_Fr\\_00255,](#page-66-0) [SWS\\_Fr\\_00261,](#page-67-0) [SWS\\_Fr\\_00552,](#page-69-0) [SWS\\_Fr\\_00560,](#page-71-0) [SWS\\_Fr\\_00568,](#page-72-0) [SWS\\_Fr\\_00580,](#page-74-0) [SWS\\_Fr\\_00589,](#page-76-0) [SWS\\_Fr\\_00272,](#page-78-0) [SWS\\_Fr\\_00286,](#page-79-0) [SWS\\_Fr\\_00297,](#page-80-0) [SWS\\_Fr\\_00308,](#page-82-0) [SWS\\_Fr\\_00319,](#page-83-0) [SWS\\_Fr\\_00331,](#page-84-0) [SWS\\_Fr\\_00652](#page-86-0)

(function Fr\_ControllerInit()) the proper operation of the

Fail Every API function accessing hardware registers of the

Pass During FlexRay communication controller initialization

If a FlexRay Controller hardware error occurs it shall be immediately

Fail Each time FlexRay slot status with at least one of the following FlexRay protocol errors active:

The time for detecting an evident FlexRay protocol error in a particular slot strongly depends on the period of the actual FlexRay slot and thus

- vSS!SyntaxError - vSS!ContentError - vSS!Bviolation For details see requirements: [SWS\\_Fr\\_00605,](#page-56-1) [SWS\\_Fr\\_00606,](#page-58-1) Pass Each time FlexRay slot status with none one of the following FlexRay protocol errors active:

> - vSS!SyntaxError - vSS!ContentError - vSS!Bviolation For details see requirements: [SWS\\_Fr\\_00627,](#page-56-2) [SWS\\_Fr\\_00629,](#page-59-0)

For details see requirements:

In case of successful device operation verification (function

[SWS\\_Fr\\_00598,](#page-40-1)

*Long Description:* This production error indicates Flexray protocol communication errors on

Fr\_ControllerInit()) report PASS. In case of an error always report FAIL.

the network for a particular LPdu.

reported as error.

*Error Name:* FR\_E\_LPDU\_SLOTSTATUS [\_<LPduIdx>] *Short Description:* FlexRay Protocol communication error

hardware registers is successfully verified.

For details see requirements:

*Detection Criteria:*

*Secondary Parameters:*

*Monitor Frequency* continuous

*Time Required:*

[SWS\_Fr\_00600]⌈

*Detection Criteria:*

*Time Required:*

⌋ ()

*Monitor Frequency* continuous

⌋ ()

29 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

on the FlexRay protocol configuration parameters.

*Secondary Parameters:* Detection of production error events is active only during ongoing

FlexRay communication.

30 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

**[SWS\_Fr\_00098]** ⌈ All API functions or global variables, whether they are specified or not shall follow the naming scheme Fr\_<name>, where the first letter of each word in <name> is written uppercase and the remainder of the word lowercase.

In this chapter all types included from the following files are listed:

Rte\_Dem\_Type.h Dem\_EventIdType

Std\_Types.h Std\_ReturnType

Rte\_Dem\_Type.h Dem\_EventStatusType

Std\_Types.h Std\_VersionInfoType

The following table lists macros which list symbolic names that can be passed into API function Fr\_ReadCCConfig as parameter Fr\_ConfigParamIdx (see chapter

Each macro (index) uniquely identifies a configuration parameter which value can be

*Macro name Value Mapps to configuration parameter*

*Module Header File Imported Type*

⌋(SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00361)

read out of the controller's configuration using Fr\_ReadCCConfig.

FR\_CIDX\_GDCYCLE 0 FrIfGdCycle FR\_CIDX\_PMICROPERCYCLE 1 FrPMicroPerCycle FR\_CIDX\_PDLISTENTIMEOUT 2 FrPdListenTimeout FR\_CIDX\_GMACROPERCYCLE 3 FrIfGMacroPerCycle FR\_CIDX\_GDMACROTICK 4 FrIfGdMacrotick

FR\_CIDX\_GDNIT 7 FrIfGdNit FR\_CIDX\_GDSTATICSLOT 8 FrIfGdStaticSlot

FR\_CIDX\_GNUMBEROFMINISLOTS 5 FrIfGNumberOfMinislots FR\_CIDX\_GNUMBEROFSTATICSLOTS 6 FrIfGNumberOfStaticSlots

FR\_CIDX\_GDWAKEUPRXWINDOW 9 FrIfGdWakeupRxWindow

<span id="page-29-3"></span>**8.2.1 Configuration parameter index macros**

<span id="page-29-0"></span>**8 API specification**

⌋ (SRS\_BSW\_00307)

<span id="page-29-1"></span>**8.1 Imported types** 

<span id="page-29-2"></span>**8.2 Macro definitions**

**[SWS\_Fr\_00099]**⌈

Dem

Std

[8.4.32\)](#page-85-0).

31 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

FR\_CIDX\_PKEYSLOTID 10 FrPKeySlotId FR\_CIDX\_PLATESTTX 11 FrPLatestTx

FR\_CIDX\_POFFSETCORRECTIONOUT 12 FrPOffsetCorrectionOut FR\_CIDX\_POFFSETCORRECTIONSTART 13 FrPOffsetCorrectionStart FR\_CIDX\_PRATECORRECTIONOUT 14 FrPRateCorrectionOut FR\_CIDX\_PSECONDKEYSLOTID 15 FrPSecondKeySlotId FR\_CIDX\_PDACCEPTEDSTARTUPRANGE 16 FrPdAcceptedStartupRange FR\_CIDX\_GCOLDSTARTATTEMPTS 17 FrIfGColdStartAttempts FR\_CIDX\_GCYCLECOUNTMAX 18 FrIfGCycleCountMax FR\_CIDX\_GLISTENNOISE 19 FrIfGListenNoise

FR\_CIDX\_GMAXWITHOUTCLOCKCORRECTFATAL 20 FrIfGMaxWithoutClockCorrectFatal FR\_CIDX\_GMAXWITHOUTCLOCKCORRECTPASSIVE 21 FrIfGMaxWithoutClockCorrectPassive FR\_CIDX\_GNETWORKMANAGEMENTVECTORLENGTH 22 FrIfGNetworkManagementVectorLength

FR\_CIDX\_GPAYLOADLENGTHSTATIC 23 FrIfGPayloadLengthStatic FR\_CIDX\_GSYNCFRAMEIDCOUNTMAX 24 FrIfGSyncFrameIDCountMax FR\_CIDX\_GDACTIONPOINTOFFSET 25 FrIfGdActionPointOffset

FR\_CIDX\_GDCASRXLOWMAX 27 FrIfGdCasRxLowMax

FR\_CIDX\_GDDYNAMICSLOTIDLEPHASE 28 FrIfGdDynamicSlotIdlePhase FR\_CIDX\_GDMINISLOTACTIONPOINTOFFSET 29 FrIfGdMiniSlotActionPointOffset

FR\_CIDX\_GDSAMPLECLOCKPERIOD 31 FrIfGdSampleClockPeriod FR\_CIDX\_GDSYMBOLWINDOW 32 FrIfGdSymbolWindow

FR\_CIDX\_GDTSSTRANSMITTER 34 FrIfGdTssTransmitter FR\_CIDX\_GDWAKEUPRXIDLE 35 FrIfGdWakeupRxIdle FR\_CIDX\_GDWAKEUPRXLOW 36 FrIfGdWakeupRxLow FR\_CIDX\_GDWAKEUPTXACTIVE 37 FrIfGdWakeupTxActive FR\_CIDX\_GDWAKEUPTXIDLE 38 FrIfGdWakeupTxIdle FR\_CIDX\_PALLOWPASSIVETOACTIVE 39 FrPAllowPassiveToActive

FR\_CIDX\_GDSYMBOLWINDOWACTIONPOINTOFFSET 33 FrIfGdSymbolWindowActionPointOffset

FR\_CIDX\_GDBIT 26 FrIfGdBit

FR\_CIDX\_GDMINISLOT 30 FrIfGdMinislot

FR\_CIDX\_PCHANNELS 40 FrPChannels

FR\_CIDX\_PEXTERNALSYNC 56 FrPExternalSync FR\_CIDX\_PFALLBACKINTERNAL 57 FrPFallBackInternal FR\_CIDX\_PKEYSLOTONLYENABLED 58 FrPKeySlotOnlyEnabled FR\_CIDX\_PKEYSLOTUSEDFORSTARTUP 59 FrPKeySlotUsedForStartup FR\_CIDX\_PKEYSLOTUSEDFORSYNC 60 FrPKeySlotUsedForSync FR\_CIDX\_PNMVECTOREARLYUPDATE 61 FrPNmVectorEarlyUpdate

FR\_CIDX\_PCLUSTERDRIFTDAMPING 41 FrPClusterDriftDamping FR\_CIDX\_PDECODINGCORRECTION 42 FrPDecodingCorrection FR\_CIDX\_PDELAYCOMPENSATIONA 43 FrPDelayCompensationA FR\_CIDX\_PDELAYCOMPENSATIONB 44 FrPDelayCompensationB FR\_CIDX\_PMACROINITIALOFFSETA 45 FrPMacroInitialOffsetA FR\_CIDX\_PMACROINITIALOFFSETB 46 FrPMacroInitialOffsetB FR\_CIDX\_PMICROINITIALOFFSETA 47 FrPMicroInitialOffsetA FR\_CIDX\_PMICROINITIALOFFSETB 48 FrPMicroInitialOffsetB FR\_CIDX\_PPAYLOADLENGTHDYNMAX 49 FrPPayloadLengthDynMax FR\_CIDX\_PSAMPLESPERMICROTICK 50 FrPSamplesPerMicrotick FR\_CIDX\_PWAKEUPCHANNEL 51 FrPWakeupChannel FR\_CIDX\_PWAKEUPPATTERN 52 FrPWakeupPattern FR\_CIDX\_PDMICROTICK 53 FrPdMicrotick FR\_CIDX\_GDIGNOREAFTERTX 54 FrIfGdIgnoreAfterTx FR\_CIDX\_PALLOWHALTDUETOCLOCK 55 FrPAllowHaltDueToClock

32 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Range* FR\_POCSTATE\_CONFIG 0x00 Represents literal CONFIG of formal type

definition T\_POCState.

FR\_CIDX\_PTWOKEYSLOTMODE 62 FrPTwoKeySlotMode

**[SWS\_Fr\_00499]** ⌈ The content of *Fr\_GeneralTypes.h* shall be protected by a

**[SWS\_Fr\_00500]** ⌈ If different FlexRay drivers are used, only one instance of this file has to be included in the source tree. For implementation all *Fr\_GeneralTypes.h*

**[SWS\_Fr\_00077]** ⌈ All types whether they are specified or implementation dependant shall follow the naming scheme Fr\_<name>Type, where the first letter of each word in <name> is written uppercase and the remainder of the word is written

*Description* This type contains the implementation-specific post build configuration structure.

**[SWS\_Fr\_00648]** ⌈ Rules of [SWS\\_Fr\\_00076](#page-21-4) shall be applied to Fr\_ConfigType.

related types in the documents mentioned before shall be considered. ⌋ ()

<span id="page-31-0"></span>**8.3 Type definitions**

FR\_GENERAL\_TYPES define. ⌋ ()

lowercase. ⌋ (SRS\_BSW\_00305)

**8.3.1 Fr\_ConfigType**

*Name* Fr\_ConfigType

*Available via* Fr\_GeneralTypes.h

**8.3.2 Fr\_POCStateType**

*Kind* Enumeration

*Name* Fr\_POCStateType

**[SWS\_Fr\_00505]**⌈

**[SWS\_Fr\_91001]**⌈

*Kind* Type

*Derived from* void

⌋()

⌋ ()

DEFAULT\_CONFIG 0x01 Represents literal DEFAULT\_CONFIG of formal

FR\_POCSTATE\_HALT 0x02 Represents literal HALT of formal type definition T\_POCState.

NORMAL\_ACTIVE 0x03 Represents literal NORMAL\_ACTIVE of formal

NORMAL\_PASSIVE 0x04 Represents literal NORMAL\_PASSIVE of formal

FR\_POCSTATE\_READY 0x05 Represents literal READY of formal type

STARTUP 0x06 Represents literal STARTUP of formal type

FR\_POCSTATE\_WAKEUP 0x07 Represents literal WAKEUP of formal type

KEYSLOT 0x00 Represents literal KEYSLOT of formal type definition T\_SlotMode.

PENDING 0x01 Represents literal ALL\_PENDING of formal type definition T\_SlotMode.

FR\_SLOTMODE\_ALL 0x02 Represents literal ALL of formal type definition T\_ SlotMode.

*Description* This formal definition refers to the description of type T\_POCState in chapter 2.2.1.3

type definition T\_POCState.

type definition T\_POCState.

type definition T\_POCState.

definition T\_POCState.

definition T\_POCState.

definition T\_POCState.

33 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

For FlexRay 2.1 Rev A compliant FlexRay controllers see literal SINGLESLOT instead of KEYSLOT

*Description* This formal definition refers to the description of type T\_SlotMode in chapter 2.2.1.3

FR\_POCSTATE\_

FR\_POCSTATE\_

FR\_POCSTATE\_

FR\_POCSTATE\_

POC status of [12].

FR\_SLOTMODE\_

POC status of [12].

*via* Fr\_GeneralTypes.h

⌋(SRS\_BSW\_00441)

FR\_SLOTMODE\_ALL\_

*via* Fr\_GeneralTypes.h

⌋(SRS\_BSW\_00441)

**[SWS\_Fr\_00506]**⌈

**8.3.3 Fr\_SlotModeType**

*Kind* Enumeration

*Name* Fr\_SlotModeType

*Available* 

**2**

*Range*

*Available* 

 2

in [\[14\].](#page-11-1)

ACTIVE 0x00 Represents literal ACTIVE of formal type

PASSIVE 0x01 Represents literal PASSIVE of formal type

COMM\_HALT 0x02 Represents literal COMM\_HALT of formal type

UNDEFINED 0x00 Represents literal UNDEFINED of formal type

RECEIVED\_HEADER 0x01 Represents literal RECEIVED\_HEADER of

RECEIVED\_WUP 0x02 Represents literal RECEIVED\_WUP of formal

COLLISION\_HEADER 0x03 Represents literal COLLISION\_HEADER of

COLLISION\_WUP 0x04 Represents literal COLLISION\_WUP of formal

COLLISION\_UNKNOWN 0x05 Represents literal COLLISION\_UNKNOWN of

TRANSMITTED 0x06 Represents literal TRANSMITTED of formal type

definition T\_WakeupStatus.

formal type definition T\_WakeupStatus.

formal type definition T\_WakeupStatus.

formal type definition T\_WakeupStatus.

type definition T\_WakeupStatus.

type definition T\_WakeupStatus.

definition T\_WakeupStatus.

*Description* This formal definition refers to the description of type T\_ErrorMode in chapter 2.2.1.3

definition T\_ErrorMode.

definition T\_ErrorMode.

definition T\_ErrorMode.

34 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Description* This formal definition refers to the description of type T\_WakeupStatus in chapter

**8.3.4 Fr\_ErrorModeType**

*Kind* Enumeration

*Name* Fr\_ErrorModeType

*via* Fr\_GeneralTypes.h

**8.3.5 Fr\_WakeupStatusType**

*Name* Fr\_WakeupStatusType

FR\_WAKEUP\_

FR\_WAKEUP\_

FR\_WAKEUP\_

FR\_WAKEUP\_

FR\_WAKEUP\_

FR\_WAKEUP\_

FR\_WAKEUP\_

*via* Fr\_GeneralTypes.h

2.2.1.3 POC status of [12].

⌋(SRS\_BSW\_00441)

**[SWS\_Fr\_00508]**⌈

*Kind* Enumeration

FR\_ERRORMODE\_

FR\_ERRORMODE\_

FR\_ERRORMODE\_

POC status of [12].

**[SWS\_Fr\_00507]**⌈

*Range*

*Available* 

*Range*

*Available* 

FR\_STARTUP\_UNDEFINED 0x00 Represents literal UNDEFINED of formal

LISTEN 0x01 Represents literal COLDSTART\_LISTEN of

JOIN 0x03 Represents literal COLDSTART\_JOIN of

INTEGRATION\_LISTEN 0x06 Represents literal INTEGRATION\_LISTEN of

SCHEDULE 0x07 Represents literal INITIALIZE\_SCHEDULE of

GAP 0x09 Represents literal COLDSTART\_GAP of

STARTUP 0x0a Represents literal EXTERNAL\_STARTUP of

StartupState.

0x08

*Description* This formal definition refers to the description of type T\_StartupState in chapter

0x02

type definition T\_StartupState.

definition T\_StartupState.

definition T\_StartupState.

definition T\_StartupState.

formal type definition T\_StartupState.

formal type definition T\_StartupState.

formal type definition T\_StartupState.

formal type definition T\_StartupState.

formal type definition T\_StartupState.

formal type definition T\_StartupState.

Represents literal INTEGRATION\_CONSI-STENCY\_CHECK of formal type definition T\_

Represents literal INTEGRATION\_- COLDSTART\_CHECK of formal type

Represents literal COLDSTART\_- COLLISION\_RESOLUTION of formal type

Represents literal COLDSTART\_- CONSISTENCY\_CHECK of formal type

35 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

**Note:** Fr\_StartupStateType contains the superset of FlexRay 2.1 and FlexRay 3.0 specification. Thus state FR\_STARTUP\_EXTERNAL\_STARTUP canot be reached

⌋(SRS\_BSW\_00441)

**[SWS\_Fr\_00509]**⌈

*Range*

*Available* 

*via* Fr\_GeneralTypes.h

⌋(SRS\_BSW\_00441)

**8.3.6 Fr\_StartupStateType**

*Name* Fr\_StartupStateType

FR\_STARTUP\_COLDSTART\_

FR\_STARTUP\_COLDSTART\_

FR\_STARTUP\_COLDSTART\_ COLLISION\_RESOLUTION 0x04

FR\_STARTUP\_COLDSTART\_ CONSISTENCY\_CHECK 0x05

FR\_STARTUP\_INITIALIZE\_

CONSISTENCY\_CHECK

FR\_STARTUP\_COLDSTART\_

FR\_STARTUP\_EXTERNAL\_

2.2.1.3 POC status of [12].

on FlexRay 2.1 compliant FlexRay controllers.

FR\_STARTUP\_ INTEGRATION\_ COLDSTART\_CHECK

FR\_STARTUP\_

FR\_STARTUP\_ INTEGRATION\_

*Kind* Enumeration

36 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

**8.3.7 Fr\_POCStatusType**

*Name* Fr\_POCStatusType

CHIHaltRequest

ColdstartNoise

ErrorMode

Freeze

SlotMode

StartupState

WakeupStatus

CHIReadyRequest

State

*Type* boolean

*Type* boolean

*Type* Fr\_ErrorModeType

*Type* Fr\_SlotModeType

*Type* Fr\_StartupStateType

*Type* Fr\_POCStateType

*Type* Fr\_WakeupStatusType

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Type* boolean

*Type* boolean

**[SWS\_Fr\_00510]**⌈

*Elements*

*Kind* Structure

37 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Description* This formal definition refers to the description of type T\_POCStatus in chapter 2.2.1.3

FR\_TRANSMITTED 0x00 LPdu has been transmitted

FR\_NOT\_TRANSMITTED 0x02 LPdu has not been transmitted

*Description* These values are used to determine whether a LPdu has been transmitted or not.

FR\_RECEIVED 0x00 LPdu has been received

*Description* These values are used to determine if a LPdu has been received or not.

*Range* FR\_CHANNEL\_A 0x01 Refers to channel A of a CC.

FR\_NOT\_RECEIVED 0x01 LPdu has not been received

DATA\_AVAILABLE 0x02 LPdu has been received. More instances of

this LPdu are available (FIFO usage).

FR\_TRANSMITTED\_CONFLICT 0x01 A transmission conflict has occurred.

POC status of [12].

*via* Fr\_GeneralTypes.h

**8.3.8 Fr\_TxLPduStatusType**

*Name* Fr\_TxLPduStatusType

*Available via* Fr\_GeneralTypes.h

**8.3.9 Fr\_RxLPduStatusType**

*Name* Fr\_RxLPduStatusType

*via* Fr\_GeneralTypes.h

*Name* Fr\_ChannelType

*Kind* Enumeration

⌋(SRS\_BSW\_00441) **8.3.10 Fr\_ChannelType**

**[SWS\_Fr\_00514]**⌈

FR\_RECEIVED\_MORE\_

⌋(SRS\_BSW\_00441)

**[SWS\_Fr\_00512]**⌈

*Kind* Enumeration

*Kind* Enumeration

**[SWS\_Fr\_00511]**⌈

*Available* 

⌋()

*Range*

*Range*

*Available* 

38 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

During specification of the API functions the following guidelines were applied:

The API functions of the Fr module shall have the return type

 If an API function of the Fr module has the return type Std\_ReturnType, and if the function performs its service successfully, then it shall return E\_OK

 If the Fr module's environment is passing input parameters by a reference, then the Fr SWS shall use the const qualifier (const type \*) to guarantee

FR\_CHANNEL\_B 0x02 Refers to channel B of a CC.

*Comment* Cycle in which the frame is transmitted / received.

*Description* This structure contains information about the assignment of a FlexRay frame to a

*Description* The values are used to reference channels on a CC.

*Available via* Fr\_GeneralTypes.h

**8.3.11 Fr\_SlotAssignmentType**

*Name* Fr\_SlotAssignmentType

Cycle

SlotId

channelId

*via* Fr\_GeneralTypes.h

<span id="page-37-0"></span>**8.4 Function definitions**

otherwise E\_NOT\_OK.

cycle and a slot ID.

*Type* uint8

*Type* uint16

*Comment* Slot ID of the frame.

*Type* Fr\_ChannelType

*Comment* Channel of the frame.

Std\_ReturnType or void (no return code).

that it doesn't change the input parameter.

⌋(SRS\_BSW\_00441)

**[SWS\_Fr\_91002]**⌈

*Elements*

*Available* 

⌋()

*Kind* Structure

FR\_CHANNEL\_AB 0x03 Refers to both channels (A and B) of a CC.

For output parameters, a memory address to store the parameter is passed as

If API functions of the Fr module successfully finish (return E\_OK), then all

 If API functions of the Fr module erroneously finish (return E\_NOT\_OK), then no output parameter shall be written. Output parameters shall keep their

Address to an Fr dependant configuration structure that contains all

information for operating the Fr subsequently.

output parameters shall be written with with valid values.

const Fr\_ConfigType\* Fr\_ConfigPtr

an argument.

**8.4.1 Fr\_Init**

*Syntax*

**[SWS\_Fr\_00032]**⌈

*Service ID [hex]* 0x1c

*Parameters* 

*Parameters* 

BSW101)

*Service Name* Fr\_Init

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Ptr

*Parameters (in)* Fr\_Config

*(inout)* None

*(out)* None

*Return value* None

*Available via* Fr.h

⌋ (SRS\_BSW\_00438)

**8.4.2 Fr\_ControllerInit**

**[SWS\_Fr\_00017]**⌈

*Description* Initializes the Fr.

CC precondition for the function Fr\_Init: None.

original values in this case.

void Fr\_Init (

39 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

⌋(SRS\_BSW\_00358, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00414,

**[SWS\_Fr\_00137]** ⌈ The function Fr\_Init shall internally store the configuration address to enable subsequent API calls to access the configuration.

40 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Service Name* Fr\_ControllerInit

*Service ID [hex]* 0x00

*(inout)* None

*Parameters (out)* None

*Available via* Fr.h

on FlexRay CC Fr\_CtrIdx:

POCState 'POC:ready'.

requests are pending. ⌋ ()

indications are pending. ⌋ ()

disabled. ⌋ (SRS\_Fr\_05169)

pending. ⌋ ()

*Return value* Std\_Return-

Type

*Description* Initialzes a FlexRay CC.

length, macrotick duration).

4. Switch CC into 'POC:ready'

⌋(SRS\_Fr\_05116, SRS\_Fr\_05011)

*Sync/Async* Synchronous

)

*Reentrancy* Non Reentrant for the same device

Std\_ReturnType Fr\_ControllerInit (

Driver.

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay

**[SWS\_Fr\_00148]** ⌈ The function Fr\_ControllerInit shall perform the following tasks

2. Configure all FlexRay cluster and node configuration parameters (e.g., cycle

3. Configure all transmit/receive resources (e.g., buffer initialization) according to

CC post condition for the function Fr\_ControllerInit: CC Fr\_CtrlIdx shall be left in

**[SWS\_Fr\_00149]** ⌈ The function Fr\_ControllerInit shall ensure that no transmission

**[SWS\_Fr\_00150]** ⌈ The function Fr\_ControllerInit shall ensure that no reception

**[SWS\_Fr\_00151]** ⌈ The function Fr\_ControllerInit shall ensure that no interrupts are

**[SWS\_Fr\_00152]** ⌈ The function Fr\_ControllerInit shall ensure that all timers are

the frame triggering configuration parameters contained in the FrIf.

1. Switch CC into 'POC:config' (from any other POCState).

5. Return E\_OK. ⌋ (SRS\_Fr\_05059, SRS\_Fr\_05012)

E\_OK: API call finished successfully.

E\_NOT\_OK: API call aborted due to errors.

uint8 Fr\_CtrlIdx

*Syntax*

*Parameters* 

41 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay

Driver.

Std\_ReturnType Fr\_StartCommunication (

**[SWS\_Fr\_00153]** ⌈ The function Fr\_ControllerInit shall ensure that all interrupts are

**[SWS\_Fr\_00515]** ⌈ The function Fr\_ControllerInit shall disable all LPdus which are

<span id="page-40-0"></span>**[SWS\_Fr\_00147]** ⌈ If the function Fr\_ControllerInit detects errors while testing the CC (CC test), then it shall repeat the test procedure a configurable number (*FrCtrlTestCount*) of times. If all tests fail, then it calls Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT, DEM\_EVENT\_STATUS\_FAILED) and returns

**[SWS\_Fr\_00647]** ⌈ The CC test as described in [SWS\\_Fr\\_00147](#page-40-0) shall verify (read back and compare to reference values held in the configuration) that the node and

<span id="page-40-1"></span>**[SWS\_Fr\_00598]** ⌈ If the function Fr\_ControllerInit passes the CC test within a number of configurable (*FrCtrlTestCount*) times, then it calls Dem\_SetEventStatus

**[SWS\_Fr\_00143]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_ControllerInit is called before the successful initialization of Fr, then the function Fr\_ControllerInit shall raise the development error FR\_E\_INIT\_FAILED.

**[SWS\_Fr\_00144]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_ControllerInit shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_ControllerInit shall raise the development

cluster FlexRay parameters were written properly into the FlexRay CC. ⌋ ()

(FR\_E\_CTRL\_TESTRESULT, DEM\_EVENT\_STATUS\_PASSED). ⌋ ()

dynamically reconfigurable (see [Fr\\_ReconfigLPdu](#page-61-0), [Fr\\_DisableLPdu](#page-63-0)). ⌋ ()

disabled. ⌋ ()

E\_NOT\_OK. ⌋ ()

⌋ ()

error FR\_E\_INV\_CTRL\_IDX. ⌋ ()

**8.4.3 Fr\_StartCommunication**

*Service Name* Fr\_StartCommunication

)

*Reentrancy* Non Reentrant for the same device

uint8 Fr\_CtrlIdx

**[SWS\_Fr\_00010]**⌈

*Service ID [hex]* 0x03

*Parameters* None

*Sync/Async* Asynchronous

*Syntax*

E\_OK: API call finished successfully.

E\_NOT\_OK: API call aborted due to errors.

**Note:** The Fr module's environment shall only call the function

**[SWS\_Fr\_00177]** ⌈ The function Fr\_StartCommunication shall perform the following

1. Invoke the CC CHI command 'RUN', which initiates the startup procedure

The function call of Fr\_StartCommunication changes the CC POCState to POC:startup which is a transitional state. In the case when communication startup succeeds, the CC wil change the POCState to 'POC:normal active' or 'POC:normal passive'. It is not guaranteed that the FlexRay CC will reside in the 'POC:normal active' or 'POC:normal passive' state after a call of the function

<span id="page-41-0"></span>**[SWS\_Fr\_00176]** ⌈ If the function Fr\_StartCommunication is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00173]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_StartCommunication is called before successful initialization of the Fr, then the function Fr\_StartCommunication shall raise the development error

**[SWS\_Fr\_00174]** ⌈ If development error detection for the Fr module is enabled, and the function Fr\_StartCommunication shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_StartCommunication shall

**[SWS\_Fr\_00175]** ⌈ The function Fr\_StartCommunication shall check whether the CC Fr\_CtrlIdx's POCState is in POC:ready. If the POCState is not POC:ready, then the function Fr\_StartCommunication shall raise the runtime error

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

raise the development error FR\_E\_INV\_CTRL\_IDX. ⌋ ()

Fr\_StartCommunication when CC Fr\_CtrlIdx is in POCState 'POC:ready'.

42 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*(inout)*

*Parameters (out)* None

*Available via* Fr.h

⌋(SRS\_Fr\_05109)

*Return value* Std\_Return-

tasks on FlexRay CC Fr\_CtrIdx:

2. Return E\_OK. ⌋ ()

Fr\_StartCommunication.

FR\_E\_INIT\_FAILED. ⌋ ()

FR\_E\_INV\_POCSTATE. ⌋ ()

within the FlexRay CC.

Type

*Description* Starts communication.

43 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

**[SWS\_Fr\_00179]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_AllowColdstart shall check the validity of the parameter

**8.4.4 Fr\_AllowColdstart**

*Service ID [hex]* 0x23

*(inout)* None

*Parameters (out)* None

*Available via* Fr.h

on FlexRay CC Fr\_CtrIdx:

FR\_E\_INIT\_FAILED. ⌋ ()

2. Return E\_OK. ⌋ ()

*Return value* Std\_Return-

Type

*Sync/Async* Asynchronous

*Service Name* Fr\_AllowColdstart

)

*Reentrancy* Non Reentrant for the same device

Std\_ReturnType Fr\_AllowColdstart (

Driver.

*Description* Invokes the CC CHI command 'ALLOW\_COLDSTART'.

when the CC Fr\_CtrlIdx is in POCState 'POC:ready or POC:startup.

1. Invoke the CC CHI command 'ALLOW\_COLDSTART'.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay

**Note:** The Fr Module's environment shall only call the function Fr\_AllowColdstart

**[SWS\_Fr\_00182]** ⌈ The function Fr\_AllowColdstart shall perform the following tasks

<span id="page-42-0"></span>**[SWS\_Fr\_00181]** ⌈ If the function Fr\_AllowColdstart is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00178]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_AllowColdstart is called before the successful initialization of Fr, then the function Fr\_AllowColdstart shall raise the development error

E\_OK: API call finished successfully.

E\_NOT\_OK: API call aborted due to errors.

uint8 Fr\_CtrlIdx

**[SWS\_Fr\_00114]**⌈

*Syntax*

*Parameters* 

⌋()

44 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

**Note:** The function Fr\_AllSlots requests to switch from key slot only mode to all slots

<span id="page-43-0"></span>**[SWS\_Fr\_00520]** ⌈ If the function Fr\_AllSlots is able to and detects a hardware error while performing the requested functionality, then it shall call

transmission mode at the beginning of the next communication cycle.

Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_AllowColdstart shall raise the

**[SWS\_Fr\_00180]** ⌈ The function Fr\_AllowColdstart shall check the CC Fr\_CtrlIdx's POCState. If the POCState is POC:default config, POC:config, or POC:halt, then the function Fr\_AllowColdstart shall raise the runtime error FR\_E\_INV\_POCSTATE. ⌋ ()

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay

**Note:** The Fr module's environment shall only call the function Fr\_AllSlots when CC

1. Invoke the CC CHI command 'ALL\_SLOTS', which requests a switch from key slot only mode to all slots transmission mode at the beginning of the next

**[SWS\_Fr\_00518]** ⌈ The function Fr\_AllSlots shall perform the following tasks on

E\_OK: API call finished successfully.

E\_NOT\_OK: API call aborted due to errors.

Driver.

Std\_ReturnType Fr\_AllSlots (

uint8 Fr\_CtrlIdx

development error FR\_E\_INV\_CTRL\_IDX. ⌋ ()

**8.4.5 Fr\_AllSlots**

**[SWS\_Fr\_00516]**⌈

*Syntax*

*Parameters* 

⌋()

*Service Name* Fr\_AllSlots

*Service ID [hex]* 0x24

*(inout)* None

*Parameters (out)* None

*Available via* Fr.h

FlexRay CC Fr\_CtrIdx:

communication cycle.

2. Return E\_OK. ⌋ ()

*Return value* Std\_Return-

Type

*Description* Invokes the CC CHI command 'ALL\_SLOTS'.

Fr\_CtrlIdx is synchronous to the FlexRay global time.

*Sync/Async* Asynchronous

)

*Reentrancy* Non Reentrant for the same device

45 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

**Note:** The Fr module's environment shall only call the function Fr\_HaltCommunication when CC Fr\_CtrlIdx is synchronous to the FlexRay global

Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00521]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_AllSlots is called before the successful initialization of Fr, then the

**[SWS\_Fr\_00522]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_AllSlots shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_AllSlots shall raise the development error

**[SWS\_Fr\_00523]** ⌈ The function Fr\_AllSlots shall check whether the CC Fr\_CtrlIdx is synchronous to the FlexRay global time. If the CC Fr\_CtrlIdx is not synchronous to the FlexRay global time, then the function Fr\_AllSlots shall raise the runtime error

Std\_ReturnType Fr\_HaltCommunication (

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay

E\_OK: API call finished successfully.

E\_NOT\_OK: API call aborted due to errors.

Driver.

*Description* Invokes the CC CHI command 'DEFERRED\_HALT'.

function Fr\_AllSlots shall raise the development error FR\_E\_INIT\_FAILED. ⌋ ()

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

FR\_E\_INV\_CTRL\_IDX. ⌋ ()

FR\_E\_INV\_POCSTATE. ⌋ ()

**8.4.6 Fr\_HaltCommunication**

*Service Name* Fr\_HaltCommunication

)

*Reentrancy* Non Reentrant for the same device

uint8 Fr\_CtrlIdx

**[SWS\_Fr\_00014]**⌈

*Service ID [hex]* 0x04

*(inout)* None

*Parameters (out)* None

*Available via* Fr.h

*Return value* Std\_Return-

Type

⌋(SRS\_BSW\_00336, SRS\_Fr\_05115)

*Sync/Async* Asynchronous

*Syntax*

*Parameters* 

time.

3 .

46 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay

Driver.

**[SWS\_Fr\_00187]** ⌈ The function Fr\_HaltCommunication shall perform the following

**Note:** The function Fr\_HaltCommunication requests the halt state which shall be reached by the end of the current FlexRay communication cycle but might not be

<span id="page-45-0"></span>**[SWS\_Fr\_00186]** ⌈ If the function Fr\_HaltCommunication is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00183]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_HaltCommunication is called before the successful initialization of Fr, then the function Fr\_HaltCommunication shall raise the development error

**[SWS\_Fr\_00184]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_HaltCommunication shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_HaltCommunication shall raise

**[SWS\_Fr\_00185]** ⌈ The function Fr\_HaltCommunication shall check whether the CC Fr\_CtrlIdx is synchronous to the FlexRay global time. If the CC Fr\_CtrlIdx is not synchronous to the FlexRay global time, then the function Fr\_HaltCommunication

Std\_ReturnType Fr\_AbortCommunication (

1. Invoke the CC CHI command 'DEFERRED\_HALT'

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

the development error FR\_E\_INV\_CTRL\_IDX. ⌋ ()

shall raise the runtime error FR\_E\_INV\_POCSTATE. ⌋ ()

uint8 Fr\_CtrlIdx

Invoke the command 'HALT' for FlexRay Controllers compliant to [\[14\].](#page-11-1)

tasks on FlexRay CC Fr\_CtrIdx:

2. Return E\_OK. ⌋ ()

reached immediately.

FR\_E\_INIT\_FAILED. ⌋ ()

**8.4.7 Fr\_AbortCommunication**

*Service Name* Fr\_AbortCommunication

)

*Reentrancy* Non Reentrant for the same device

**[SWS\_Fr\_00011]**⌈

*Service ID [hex]* 0x05

*(inout)* None

*Sync/Async* Synchronous

*Syntax*

*Parameters* 

 3

E\_OK: API call finished successfully.

E\_NOT\_OK: API call aborted due to errors.

47 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Parameters (out)* None

*Available via* Fr.h

⌋(SRS\_Fr\_05114)

*Return value* Std\_Return-

Type

following tasks on FlexRay CC Fr\_CtrIdx:

previous POCState. 2. Return E\_OK. ⌋ ()

POC:halt (vPOC!Freeze is set).

FR\_E\_INIT\_FAILED. ⌋ ()

**8.4.8 Fr\_SendWUP**

*Service ID [hex]* 0x06

*Service Name* Fr\_SendWUP

*Sync/Async* Asynchronous

)

*Reentrancy* Non Reentrant for the same device

**[SWS\_Fr\_00009]**⌈

*Syntax*

*Description* Invokes the CC CHI command 'FREEZE'.

**[SWS\_Fr\_00191]** ⌈ The function Fr\_AbortCommunication shall perform the

1. Invoke the CC CHI command 'FREEZE', which immediately aborts

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

raise the development error FR\_E\_INV\_CTRL\_IDX. ⌋ ()

Std\_ReturnType Fr\_SendWUP (

uint8 Fr\_CtrlIdx

communication (if active) and changes to the POC:halt state from any

**Note:** The function Fr\_AbortCommunication leaves the CC Fr\_CtrlIdx in POCState

<span id="page-46-0"></span>**[SWS\_Fr\_00190]** ⌈ If the function Fr\_AbortCommunication is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00188]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_AbortCommunication is called before the successful initialization of Fr, then the function Fr\_AbortCommunication shall raise the development error

**[SWS\_Fr\_00189]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_AbortCommunication shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_AbortCommunication shall

E\_OK: API call finished successfully.

E\_NOT\_OK: API call aborted due to errors.

48 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

function Fr\_SendWUP shall raise the runtime error FR\_E\_INV\_POCSTATE. ⌋ ()

**[SWS\_Fr\_00194]** ⌈ The function Fr\_SendWUP shall check whether the CC Fr\_CtrlIdx's POCState is POC:ready. If the POCState is not POC:ready, then the

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay

**Note:** The Fr module's environment shall only call Fr\_SendWUP when CC Fr\_CtrlIdx

**[SWS\_Fr\_00196]** ⌈ The function Fr\_SendWUP shall perform the following tasks on

**Note:** The function Fr\_SendWUP changes the CC Fr\_CtrlIdx POCState to POC:wakeup, which is a transitional state. After wakeup procedure completion, the

**Note:** Sending a wakeup pattern does not necessarily cause all cluster nodes to be awoken afterwards. The function Fr\_SendWUP just invokes the wakeup symbol

<span id="page-47-0"></span>**[SWS\_Fr\_00195]** ⌈ If the function Fr\_SendWUP is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00192]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_SendWUP is called before the successful initialization of Fr, then the function Fr\_SendWUP shall raise the development error FR\_E\_INIT\_FAILED.

**[SWS\_Fr\_00193]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_SendWUP shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_SendWUP shall raise the development error

transmission procedure on the configured FlexRay channel.

1. Invoke the CC CHI command 'WAKEUP', which initiates the wakeup

Driver.

*Parameters* 

*(inout)* None

*Parameters (out)* None

*Available via* Fr.h

FlexRay CC Fr\_CtrIdx:

⌋ ()

is in POCState 'POC:ready'.

2. Return E\_OK. ⌋ ()

CC will reach POC:ready again.

FR\_E\_INV\_CTRL\_IDX. ⌋ ()

transmission procedure on a certain FlexRay CC.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

⌋(SRS\_Fr\_05117)

*Return value* Std\_Return-

Type

*Description* Invokes the CC CHI command 'WAKEUP'.

49 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

**[SWS\_Fr\_00197]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_SetWakeupChannel is called before the successful initialization of

**8.4.9 Fr\_SetWakeupChannel**

*Service Name* Fr\_SetWakeupChannel

)

*Sync/Async* Synchronous

uint8 Fr\_CtrlIdx,

*Reentrancy* Non Reentrant for the same device

Fr\_ChannelType Fr\_ChnlIdx

Std\_ReturnType Fr\_SetWakeupChannel (

Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

E\_NOT\_OK: API call aborted due to errors.

**[SWS\_Fr\_00202]** ⌈ The function Fr\_SetWakeupChannel shall perform the following

1. Change the CC's POCState to POC:config by invoking the CHI command

<span id="page-48-0"></span>**[SWS\_Fr\_00201]** ⌈ If the function Fr\_SetWakeupChannel is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

2. Configure the wakeup channel according to parameter Fr\_ChnlIdx. 3. Change the CC's POCState to POC:ready again by invoking the CHI

Fr\_ChnlIdx Index of FlexRay channel within the context of the FlexRay CC Fr\_

CtrlIdx. Valid values are FR\_CHANNEL\_A and FR\_CHANNEL\_B.

E\_OK: API call finished successfully.

**[SWS\_Fr\_00091]**⌈

*Service ID [hex]* 0x07

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(inout)* None

*(out)* None

*Available via* Fr.h

⌋(SRS\_Fr\_05117)

Std\_- Return-Type

*Description* Sets a wakeup channel.

tasks on FlexRay CC Fr\_CtrIdx:

command 'CONFIG\_COMPLETE'.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

'CONFIG'.

4. Return E\_OK. ⌋ ()

*(in)*

*Syntax*

50 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

Fr, then the function Fr\_SetWakeupChannel shall raise the development error

**[SWS\_Fr\_00198]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_SetWakeupChannel shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_SetWakeupChannel shall raise

**[SWS\_Fr\_00199]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_SetWakeupChannel shall check the validity of the parameter Fr\_ChnlIdx. If Fr\_ChnlIdx is invalid, then the function Fr\_SetWakeupChannel shall

**[SWS\_Fr\_00200]** ⌈ The function Fr\_SetWakeupChannel shall check whether the CC Fr\_CtrlIdx's POCState is POC:ready. If the POCState is not 'POC:ready', then the function Fr\_SetWakeupChannel shall raise the runtime error

Std\_ReturnType Fr\_GetPOCStatus (

Fr\_POCStatusType\* Fr\_POCStatusPtr

Driver.

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay

Ptr Address the output value is stored to.

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

E\_NOT\_OK: API call aborted due to errors.

uint8 Fr\_CtrlIdx,

CC precondition for the function Fr\_GetPOCStatus: None.

FR\_E\_INIT\_FAILED. ⌋ ()

FR\_E\_INV\_POCSTATE. ⌋ ()

*Service Name* Fr\_GetPOCStatus

)

*Reentrancy* Non Reentrant for the same device

**8.4.10 Fr\_GetPOCStatus**

*Service ID [hex]* 0x0a

*(inout)* None

*Available via* Fr.h

⌋(SRS\_Fr\_05120)

*Parameters (out)* Fr\_POCStatus

*Description* Gets the POC status.

*Sync/Async* Synchronous

**[SWS\_Fr\_00012]**⌈

*Syntax*

*Parameters* 

the development error FR\_E\_INV\_CTRL\_IDX. ⌋ ()

raise the development error FR\_E\_INV\_CHNL\_IDX. ⌋ ()

51 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

Fr\_LPduIdx This index is used to uniquely identify a FlexRay frame.

Fr\_SlotAssignmentType\* Fr\_SlotAssignmentPtr

**[SWS\_Fr\_00217]** ⌈ The function Fr\_GetPOCStatus shall perform the following

write the result to parameter Fr\_POCStatusPtr.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

Std\_ReturnType Fr\_TransmitTxLPdu (

 uint8 Fr\_CtrlIdx, uint16 Fr\_LPduIdx,

*Reentrancy* Non Reentrant for the same device

 const uint8\* Fr\_LSduPtr, uint8 Fr\_LSduLength,

development error FR\_E\_INV\_CTRL\_IDX. ⌋ ()

1. Query the CC's actual POC status by reading the CHI variable 'vPOC' and

<span id="page-50-0"></span>**[SWS\_Fr\_00216]** ⌈ If the function Fr\_GetPOCStatus is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00213]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_GetPOCStatus is called before the successful initialization of Fr, then the function Fr\_GetPOCStatus shall raise the development error

**[SWS\_Fr\_00214]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetPOCStatus shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_GetPOCStatus shall raise the

**[SWS\_Fr\_00215]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetPOCStatus shall check whether the parameter Fr\_POCStatusPtr is a NULL pointer (NULL\_PTR). If Fr\_POCStatusPtr is a NULL pointer, then the function Fr\_GetPOCStatus shall raise the development error

tasks on FlexRay CC Fr\_CtrIdx:

2. Return E\_OK. ⌋ ()

FR\_E\_INIT\_FAILED. ⌋ ()

FR\_E\_PARAM\_POINTER. ⌋ ()

*Name* Fr\_TransmitTxLPdu

)

*Sync/Async* Asynchronous

**8.4.11 Fr\_TransmitTxLPdu**

**[SWS\_Fr\_00092]**⌈

*Service* 

*Syntax*

*Service ID [hex]* 0x0b

*Parameters* 

*(in)*

Fr\_LSduPtr This reference points to a buffer where the assembled LSdu to be

This reference points to the memory location where the actual cycle, slot ID, and channel of the frame identified by Fr\_LPduIdx shall be stored. A NULL\_PTR indicates that the information is not

E\_OK: API call finished successfully.

transmitted within this LPdu is stored at.

required by the caller.

**[SWS\_Fr\_00224]** ⌈ The function Fr\_TransmitTxLPdu shall perform the following

1. Figure out the physical resource (e.g., a buffer) mapped to the transmission of

2. If FrExtendedLPduReporting is enabled and Fr\_SlotAssignment is not a NULL pointer, copy expected cycle and slot ID of the transmitted frame to

3. If the transmit Lpdu supports dynamic payload length (configuration parameter FrIfAllowDynamicLSduLength is set to true), then the transmission resource shall be reconfigured to match the payload length Fr\_LsduLength passed to the API. Note that the dynamic payload length is only applicable to

4. Copy Fr\_LsduLength bytes from address Fr\_LsduPtr into the FlexRay CC's

**[SWS\_Fr\_00440]** ⌈ If a transmit resource is shared between more than 1 Lpdu (using the reconfiguration mechanism of Fr\_PrepareLPdu), then the function Fr\_TransmitTxLPdu must ensure that the transmit resource is correctly configured to match the properties of Fr\_LpduIdx. This means that if a transmit operation (Fr\_TransmitTxLPdu) is called for a particular Fr\_LpduIdx and the Lpdu shares a single buffer with another Lpdu, then it shall check at the time of service invocation

Length Determines the length of the data (in Bytes) to be transmitted.

E\_NOT\_OK: API call aborted due to errors.

Fr\_LSdu

Fr\_Slot Assignment

Ptr

Type

⌋(SRS\_Fr\_05003, SRS\_Fr\_05024)

tasks on FlexRay CC Fr\_CtrIdx:

Fr\_SlotAssignment.

5. Return E\_OK. ⌋ ()

*Description* Transmits data on the FlexRay network.

CC precondition for the function Fr\_TransmitTxLPdu: None.

the FlexRay frame identified by Fr\_LPduIdx.

frames within the dynamic FlexRay segment.

transmission resource and then activate it for transmission.

whether the buffer is configured according to the Lpdu to be processed.

execution if a wrong buffer configuration is detected. ⌋ (SRS\_Fr\_05024)

*Return value* Std\_Return-

*Available via* Fr.h

*Parameters* 

*Parameters* 

*(out)*

*(inout)* None

52 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

The function Fr\_TransmitTxLPdu shall return E\_NOT\_OK and abort the function

**[SWS\_Fr\_00225]** ⌈ The Fr module shall ensure that the payload data is transmitted on the FlexRay network in the same byte order as was passed by the parameter

53 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

Std\_ReturnType Fr\_CancelTxLPdu (

 uint8 Fr\_CtrlIdx, uint16 Fr\_LPduIdx

Fr\_LsduPtr in the function Fr\_TransmitTxLPdu. (first byte = lowest address, last byte

<span id="page-52-0"></span>**[SWS\_Fr\_00223]** ⌈ If the function Fr\_TransmitTxLPdu is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00218]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_TransmitTxLPdu is called before the successful initialization of Fr, then the function Fr\_TransmitTxLPdu shall raise the development error

**[SWS\_Fr\_00219]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_TransmitTxLPdu shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_TransmitTxLPdu shall raise the

**[SWS\_Fr\_00220]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_TransmitTxLPdu shall check the validity of the parameter Fr\_LpduIdx. If Fr\_LpduIdx is invalid, then the function Fr\_TransmitTxLPdu shall raise

**[SWS\_Fr\_00221]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_TransmitTxLPdu shall check the validity of the parameter Fr\_LsduLength. If Fr\_LsduLength is invalid, then the function

**[SWS\_Fr\_00222]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_TransmitTxLPdu shall check whether the parameter Fr\_LsduPtr is a NULL pointer (NULL\_PTR). If Fr\_LsduPtr is a NULL pointer, then the function Fr\_TransmitTxLPdu shall raise the development error FR\_E\_PARAM\_POINTER.

Fr\_TransmitTxLPdu shall raise the development error FR\_E\_INV\_LENGTH. ⌋ ()

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

development error FR\_E\_INV\_CTRL\_IDX. ⌋ ()

the development error FR\_E\_INV\_LPDU\_IDX. ⌋ ()

= highest address). ⌋ ()

FR\_E\_INIT\_FAILED. ⌋ ()

⌋ ()

*Syntax*

**8.4.12 Fr\_CancelTxLPdu**

*Service Name* Fr\_CancelTxLPdu

)

*Sync/Async* Synchronous

**[SWS\_Fr\_00610]**⌈

*Service ID [hex]* 0x2d

Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

E\_NOT\_OK: API call aborted due to errors.

Fr\_LPduIdx This index is used to uniquely identify a FlexRay frame

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

*Description* Cancels the already pending transmission of a LPdu contained in a controllers

**[SWS\_Fr\_00611]** ⌈ The function Fr\_CancelTxLPdu shall perform the following tasks

1. Figure out the physical resource (e.g., a buffer) mapped to the transmission of

2. If the physical resource figured out is actively pending for transmission, then the transmit request of this particular resource shall be terminated and E\_OK returned. If no transmission is pending E\_NOT\_OK shall be returned,

**[SWS\_Fr\_00612]** ⌈ If a transmit resource is shared between more than 1 Lpdu (using reconfiguration mechanism of Fr\_PrepareLPdu), then the function Fr\_CancelTxLPdu must ensure that the transmit resource is correctly configured to match the properties of Fr\_LpduIdx. This means that if a cancel transmit operation (Fr\_CancelTxLPdu) is called for a particular Fr\_LpduIdx and the Lpdu shares a single buffer with another Lpdu, then it shall check at the time of service invocation that the

The function Fr\_CancelTxLPdu shall return E\_NOT\_OK and abort the function

<span id="page-53-0"></span>**[SWS\_Fr\_00613]** ⌈ If the function Fr\_CancelTxLPdu is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00614]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_CancelTxLPdu is called before the successful initialization of Fr, then the function Fr\_CancelTxLPdu shall raise the development error

physical transmit resource (e.g. message buffer).

CC precondition for the function Fr\_CancelTxLPdu: None.

the FlexRay frame identified by Fr\_LpduIdx.

indicating that no such cancelation took place. ⌋ ()

buffer is configured according to the Lpdu to be processed.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

execution if a wrong configuration is detected. ⌋ ()

54 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Reentrancy* Non Reentrant for the same device

*Parameters (in)*

*(inout)* None

*(out)* None

*Available via* Fr.h

on FlexRay CC Fr\_CtrIdx:

FR\_E\_INIT\_FAILED. ⌋ ()

⌋(SRS\_Fr\_05024)

*Parameters* 

*Parameters* 

55 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

**[SWS\_Fr\_00615]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_CancelTxLPdu shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_CancelTxLPdu shall raise the

**[SWS\_Fr\_00616]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_CancelTxLPdu shall check the validity of the parameter Fr\_LpduIdx. If Fr\_LpduIdx is invalid, then the function Fr\_CancelTxLPdu shall raise

development error FR\_E\_INV\_CTRL\_IDX. ⌋ ()

the development error FR\_E\_INV\_LPDU\_IDX. ⌋ ()

 uint8 Fr\_CtrlIdx, uint16 Fr\_LPduIdx, uint8\* Fr\_LSduPtr,

*Reentrancy* Non Reentrant for the same device

Fr\_LPdu StatusPtr

Fr\_LSdu LengthPtr

Fr\_Slot Assignment

Ptr

Type

*Return value* Std\_Return-

uint8\* Fr\_LSduLengthPtr,

Std\_ReturnType Fr\_ReceiveRxLPdu (

Fr\_RxLPduStatusType\* Fr\_LPduStatusPtr,

shall be stored.

the LPdu shall be stored

required by the caller.

Fr\_SlotAssignmentType\* Fr\_SlotAssignmentPtr

Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

Fr\_LSduPtr This reference points to the buffer where the LSdu to be received

This reference points to the memory location where the status of

This reference points to the memory location where the length of the LSdu (in bytes) shall be stored. This length represents the

This reference points to the memory location where the actual cycle, slot ID, and channel of the frame identified by Fr\_LPduIdx shall be stored. A NULL\_PTR indicates that the information is not

E\_OK: API call finished successfully.

Fr\_LPduIdx This index is used to uniquely identify a FlexRay frame.

number of bytes copied to Fr\_LSduPtr.

E\_NOT\_OK: API call aborted due to errors.

**8.4.13 Fr\_ReceiveRxLPdu**

*Name* Fr\_ReceiveRxLPdu

)

*Sync/Async* Synchronous

**[SWS\_Fr\_00093]**⌈

*Service* 

*Syntax*

*Service ID [hex]* 0x0c

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

*(inout)* None

*(in)*

56 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

**[SWS\_Fr\_00603]**⌈ If stringent check is enabled by configuration parameter (FrRxStringentCheck is true), then received data is accepted only if the SlotStatus

*Description* Receives data from the FlexRay network.

CC precondition for the function Fr\_ReceiveRxLPdu: None.

then consume the first element out of the FIFO.

FR\_NOT\_RECEIVED to Fr\_RxLPduStatusPtr.

of the frame to Fr\_SlotAssignment.

to Fr\_RxLPduStatusPtr.

6. Return E\_OK. ⌋ ()

**[SWS\_Fr\_00233]** ⌈ The function Fr\_ReceiveRxLPdu shall perform the following

reception of the FlexRay frame as identified by Fr\_LpduIdx.

1. Figure out the physical resource (e.g., a buffer, a receive-FIFO) mapped to the

3. If FrExtendedLPduReporting is enabled and Fr\_SlotAssignment is not a NULL pointer and a new FlexRay frame has been accepted, copy cycle and slot ID

4. If a new FlexRay frame has been accepted, then copy the received payload

5. If no new frame has been accepted, then do not copy any payload data to Fr\_LsduPtr, write 0 to the parameter Fr\_LsduLengthPtr and store the status

**[SWS\_Fr\_00441]** ⌈ If a receive resource is shared between more than 1 LPdus (using reconfiguration mechanism of Fr\_PrepareLPdu), then the function Fr\_ReceiveRxLPdu must ensure that the receive resource is correctly configured to match the properties of Fr\_LpduIdx. This means that if a receive operation (Fr\_ReceiveRxLPdu) is called for a particular FrLPduIdx and the LPdu shares a single buffer with another LPdu, then it shall check that at the time of service

The function Fr\_ReceiveRxLPdu shall return E\_NOT\_OK and abort the function

**[SWS\_Fr\_00234]** ⌈ The function Fr\_ReceiveRxLPdu shall ensure that the payload data is copied to Fr\_LSduPtr in the same byte order as it was received on the

**[SWS\_Fr\_00604]**⌈ If stringent check is disabled by configuration parameter (FrRxStringentCheck is false), then received data is accepted if the SlotStatus shows a valid frame (vSS!ValidFrame). Otherwise FR\_NOT\_RECEIVED is written to

Fr\_RxLPduStatusPtr. If a FIFO is used as received resource and the FIFO is not empty, then store the status FR\_RECEIVED\_MORE\_DATA\_AVAILABLE

data to address Fr\_LsduPtr, store the number of bytes copied to

Fr\_LsduLengthPtr and store the status FR\_RECEIVED to

invocation the buffer is configured according to the Lpdu to be processed.

execution if a wrong buffer configuration is detected. ⌋ (SRS\_Fr\_05024)

FlexRay bus. (first byte = lowest address, last byte = highest address). ⌋ ()

Fr\_RxLPduStatusPtr and 0 is written to Fr\_LSduLengthPtr.⌋ ()

2. Figure out whether a new FlexRay frame instance has been received within the receive resource as figured in bullet 1. If the receive resource is a FIFO,

*Available via* Fr.h

⌋(SRS\_Fr\_05003, SRS\_Fr\_05024)

tasks on FlexRay CC Fr\_CtrIdx:

57 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

**[SWS\_Fr\_00628]** ⌈ Dem\_SetEventStatus() shall only be called if the optional

shows a valid frame (vSS!ValidFrame) and there was no single SlotStatus error bit set (vSS!SyntaxError, vSS!ContentError, vSS!Bviolation). Otherwise FR\_NOT\_RECEIVED is written to Fr\_RxLPduStatusPtr and 0 is written to

**[SWS\_Fr\_00236]** ⌈ The function Fr\_ReceiveRxLPdu shall ensure that

**[SWS\_Fr\_00237]** ⌈ The function Fr\_ReceiveRxLPdu shall ensure that the function

**[SWS\_Fr\_00645]** ⌈ If stringent length check is enabled by configuration parameter (*FrRxStringentLengthCheck* is *true*), then received data is accepted only if the received payload length exactly matches the expected payload length as provided by configuration parameter FrIfLSduLength. Otherwise FR\_NOT\_RECEIVED is

**[SWS\_Fr\_00239]** ⌈ The function Fr\_ReceiveRxLPdu shall ensure that the number of payload bytes copied to Fr\_LsduPtr, and therefore the payload length stored to Fr\_LSduLengthPtr are limited both by the received payload length as well as by the

o the partly reception of large FlexRay frames (e.g., enables local

<span id="page-56-0"></span>**[SWS\_Fr\_00232]** ⌈ If the function Fr\_ReceiveRxLPdu is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (*FR\_E\_CTRL\_TESTRESULT*,

<span id="page-56-1"></span>**[SWS\_Fr\_00605]** ⌈ If the optional configuration parameter *FrIfDemFTSlotStatusRef* exists and a single slot status error bit (vSS!SyntaxError, vSS!ContentError, vSS!Bviolation) is set, then the slot status information shall be reported to DEM as Dem\_SetEventStatus (FR\_E\_LPDU\_SLOTSTATUS,

<span id="page-56-2"></span>**[SWS\_Fr\_00627]** ⌈ If the optional configuration parameter *FrIfDemFTSlotStatusRef* exists and no single slot status error bit (vSS!SyntaxError, vSS!ContentError, vSS!Bviolation) is set, then the slot status information shall be reported to DEM as Dem\_SetEventStatus (FR\_E\_LPDU\_SLOTSTATUS,

resource optimizations, support for transparent frame extensions). o the reception of short FlexRay frames. (e.g., frames with dynamic

written to Fr\_RxLPduStatusPtr and 0 is written to Fr\_LSduLengthPtr .⌋ ()

configuration parameter FrIfLSduLength configured in the FrIf.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

configuration parameter *FrIfDemFTSlotStatusRef* exists. ⌋ ()

payload length).⌋ ()

DEM\_EVENT\_STATUS\_FAILED).⌋ ()

DEM\_EVENT\_STATUS\_PASSED). ⌋ ()

FR\_RECEIVED is returned only for non-Nullframes. ⌋ ()

returns FR\_RECEIVED only once per received frame. ⌋ ()

Fr\_LsduLengthPtr.⌋ ()

This enables

58 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

Std\_ReturnType\* Fr\_CheckTxLPduStatus (

 Fr\_TxLPduStatusType\* Fr\_TxLPduStatusPtr, Fr\_SlotAssignmentType\* Fr\_SlotAssignmentPtr

**[SWS\_Fr\_00226]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_ReceiveRxLPdu is called before the successful initialization of Fr, then the function Fr\_ReceiveRxLPdu shall raise the development error

**[SWS\_Fr\_00227]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_ReceiveRxLPdu shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_ReceiveRxLPdu shall raise the

**[SWS\_Fr\_00228]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_ReceiveRxLPdu shall check the validity of the parameter Fr\_LpduIdx. If Fr\_LpduIdx is invalid, then the function Fr\_ReceiveRxLPdu shall raise

**[SWS\_Fr\_00229]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_ReceiveRxLPdu shall check whether the parameter Fr\_LsduPtr is a NULL pointer (NULL\_PTR). If Fr\_LsduPtr is a NULL pointer, then the function Fr\_ReceiveRxLPdu shall raise the development error FR\_E\_PARAM\_POINTER. ⌋ ()

**[SWS\_Fr\_00230]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_ReceiveRxLPdu shall check whether the parameter Fr\_RxLPduStatusPtr is a NULL pointer (NULL\_PTR). If Fr\_RxLPduStatusPtr is a NULL pointer, then the function Fr\_ReceiveRxLPdu shall raise the development error

**[SWS\_Fr\_00231]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_ReceiveRxLPdu shall check whether the parameter Fr\_LsduLengthPtr is a NULL pointer (NULL\_PTR). If Fr\_LsduLengthPtr is a NULL pointer, then the function Fr\_ReceiveRxLPdu shall raise the development error

FR\_E\_INIT\_FAILED. ⌋ ()

FR\_E\_PARAM\_POINTER. ⌋ ()

FR\_E\_PARAM\_POINTER. ⌋ ()

**8.4.14 Fr\_CheckTxLPduStatus**

*Name* Fr\_CheckTxLPduStatus

)

*Sync/Async* Synchronous

 uint8 Fr\_CtrlIdx, uint16 Fr\_LPduIdx,

**[SWS\_Fr\_00094]**⌈

*Service* 

*Syntax*

*Service ID [hex]* 0x0d

development error FR\_E\_INV\_CTRL\_IDX.⌋ ()

the development error FR\_E\_INV\_LPDU\_IDX. ⌋ ()

Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

StatusPtr This reference is used to store the transmit status of the LPdu

E\_NOT\_OK: API call aborted due to errors.

**[SWS\_Fr\_00244]** ⌈ The function Fr\_CheckTxLPduStatus shall perform the following

1. Figure out the physical resource (e.g., a buffer) mapped to the transmission of

2. Check whether the transmission resource as figured in bullet 1 is pending for

3. If FrExtendedLPduReporting is enabled and Fr\_SlotAssignment is not a NULL pointer, copy cycle and slot ID of the checked frame to Fr\_SlotAssignment.

5. If no transmission request is pending and no TX conflict occurred, then store

6. If no transmission request is pending and a TX conflict occurred, then store the status FR\_TRANSMITTED\_CONFLICT to Fr\_TxLPduStatusPtr.

<span id="page-58-0"></span>**[SWS\_Fr\_00243]** ⌈ If the function Fr\_CheckTxLPduStatus is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (*FR\_E\_CTRL\_TESTRESULT*,

<span id="page-58-1"></span>**[SWS\_Fr\_00606]** ⌈ If the optional configuration parameter *FrIfDemFTSlotStatusRef* exists and a single slot status error bit (vSS!SyntaxError, vSS!ContentError,

and if a TX conflict (vss!TxConflict) occurred for this resource.

This reference points to the memory location where the actual cycle, slot ID, and channel of the frame identified by Fr\_LPduIdx shall be stored. A NULL\_PTR indicates that the information is not

E\_OK: API call finished successfully.

Fr\_LPduIdx This index is used to uniquely identify a FlexRay frame

required by the caller.

CC precondition for the function Fr\_CheckTxLPduStatus: None.

4. If a transmission request is pending, then store the status FR\_NOT\_TRANSMITTED to Fr\_TxLPduStatusPtr.

the status FR\_TRANSMITTED to Fr\_TxLPduStatusPtr.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

the FlexRay frame identified by Fr\_LpduIdx.

59 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

The returned status does not check whether a transmission has been really performed, but returns

*Reentrancy* Non Reentrant for the same device

Fr\_TxLPdu

Fr\_Slot Assignment

Ptr

Type\*

⌋(SRS\_Fr\_05003, SRS\_Fr\_05024)

tasks on FlexRay CC Fr\_CtrIdx:

transmission<sup>4</sup>

7. Return E\_OK. ⌋ ()

whether a transmission resource is empty or not.

 4

*Description* Checks the transmit status of the LSdu.

*Return value* Std\_Return-

*Available via* Fr.h

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

*(inout)* None

*(in)*

60 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

Std\_ReturnType Fr\_PrepareLPdu (

 uint8 Fr\_CtrlIdx, uint16 Fr\_LPduIdx

vSS!Bviolation) is set, then the slot status information shall be reported to DEM as Dem\_SetEventStatus (FR\_E\_LPDU\_SLOTSTATUS,

<span id="page-59-0"></span>**[SWS\_Fr\_00629]** ⌈ If the optional configuration parameter *FrIfDemFTSlotStatusRef* exists and no single slot status error bit (vSS!SyntaxError, vSS!ContentError, vSS!Bviolation) is set, then the slot status information shall be reported to DEM as Dem\_SetEventStatus (FR\_E\_LPDU\_SLOTSTATUS,

**[SWS\_Fr\_00630]** ⌈ Dem\_SetEventStatus() shall be called only if the optional

**[SWS\_Fr\_00240]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_CheckTxLPduStatus is called before the successful initialization of Fr, then the function Fr\_CheckTxLPduStatus shall raise the development error

**[SWS\_Fr\_00241]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_CheckTxLPduStatus shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_CheckTxLPduStatus shall

**[SWS\_Fr\_00242]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_CheckTxLPduStatus shall check the validity of the parameter Fr\_LpduIdx. If Fr\_LpduIdx is invalid, then the function Fr\_CheckTxLPduStatus shall

**[SWS\_Fr\_00343]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_CheckTxLPduStatus shall check whether the parameter Fr\_TxLPduStatusPtr is a NULL pointer (NULL\_PTR). If Fr\_TxLPduStatusPtr is a NULL pointer, then the function Fr\_CheckTxLPduStatus shall raise the development

DEM\_EVENT\_STATUS\_FAILED). ⌋ ()

DEM\_EVENT\_STATUS\_PASSED). ⌋ ()

FR\_E\_INIT\_FAILED. ⌋ ()

configuration parameter *FrIfDemFTSlotStatusRef* exists. ⌋ ()

raise the development error FR\_E\_INV\_CTRL\_IDX. ⌋ ()

raise the development error FR\_E\_INV\_LPDU\_IDX. ⌋ ()

error FR\_E\_PARAM\_POINTER. ⌋ ()

*Service Name* Fr\_PrepareLPdu

)

*Reentrancy* Non Reentrant for the same device

**8.4.15 Fr\_PrepareLPdu**

*Service ID [hex]* 0x1f

*Sync/Async* Synchronous

**[SWS\_Fr\_00107]**⌈

*Syntax*

Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay

E\_NOT\_OK: API call aborted due to errors.

E\_OK: API call finished successfully.

Fr\_LPduIdx This index is used to uniquely identify a FlexRay frame

Driver.

**[SWS\_Fr\_00249]** ⌈ The function Fr\_PrepareLPdu shall perform the following tasks

2. Configure the physical resource (a buffer) appropriate for Fr\_LpduIdx

.

configurable On/Off by the configuration parameter: *FrPrepareLPduSupport*. ⌋ ()

1. Figure out the physical resource (e.g., a buffer) mapped to the processing of

operation (SlotId, Cycle filter, payload length, header CRC, etc.) if the MCG

**[SWS\_Fr\_00250]** ⌈ The function Fr\_PrepareLPdu shall be pre compile time

<span id="page-60-0"></span>**[SWS\_Fr\_00248]** ⌈ If the function Fr\_PrepareLPdu is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00245]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_PrepareLPdu is called before the successful initialization of Fr, then the function Fr\_PrepareLPdu shall raise the development error FR\_E\_INIT\_FAILED.

**[SWS\_Fr\_00246]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_PrepareLPdu shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_PrepareLPdu shall raise the

61 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

FrameTriggering configuration which contains the slot/cycle/channel assignment. Depending whether LPdu A or B is passed to Fr\_PrepareLPdu, the message buffer X is configured according to the

If the MCG decides to save message buffers using message buffer reconfiguration it assigns two

different LPdus ( A and B) a single message buffer X. Each LPdu is linked to a (different)

*Parameters (in)*

*Parameters* 

*(inout)* None

*Parameters (out)* None

*Available via* Fr.h

on FlexRay CC Fr\_CtrIdx:

3. Return E\_OK. ⌋ ()

⌋(SRS\_Fr\_05106)

⌋ ()

 5

*Return value* Std\_Return-

*Description* Prepares a LPdu.

Type

CC precondition for the function Fr\_PrepareLPdu: None.

the FlexRay frame identified by Fr\_LpduIdx.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

uses the reconfiguration feature<sup>5</sup>

development error FR\_E\_INV\_CTRL\_IDX. ⌋ ()

slot/cycle/Channel assignment of the related LPdu.

62 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

Fr\_CycleOffset Cycle Offset part of the cycle filter mechanism FrIf\_LPdu shall

E\_NOT\_OK: API call aborted due to errors.

Cycle Repetition part of the cycle filter mechanism FrIf\_LPdu

Payloadlength in units of bytes the FrIf\_LPduIdx shall be

Fr\_LPduIdx This index is used to uniquely identify a FlexRay frame

Fr\_FrameId FlexRay Frame ID the FrIf\_LPdu shall be configured to.

Fr\_ChnlIdx FlexRay Channel the FrIf\_LPdu shall be configured to.

shall be configured to.

Fr\_HeaderCRC Header CRC the FrIf\_LPdu shall be configured to.

be configured to.

configured to.

**[SWS\_Fr\_00247]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_PrepareLPdu shall check the validity of the parameter Fr\_LpduIdx. If Fr\_LpduIdx is invalid, then the function Fr\_PrepareLPdu shall raise the

development error FR\_E\_INV\_LPDU\_IDX. ⌋ ()

 uint8 Fr\_CtrlIdx, uint16 Fr\_LPduIdx, uint16 Fr\_FrameId,

Std\_ReturnType Fr\_ReconfigLPdu (

 Fr\_ChannelType Fr\_ChnlIdx, uint8 Fr\_CycleRepetition, uint8 Fr\_CycleOffset, uint8 Fr\_PayloadLength, uint16 Fr\_HeaderCRC

<span id="page-61-0"></span>**8.4.16 Fr\_ReconfigLPdu**

*Service Name* Fr\_ReconfigLPdu

)

*Reentrancy* Non Reentrant for the same device

Fr\_Cycle Repetition

Fr\_Payload Length

*Sync/Async* Synchronous

**[SWS\_Fr\_00524]**⌈

*Syntax*

*Service ID [hex]* 0x25

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*(in)*

63 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Description* Reconfigures a given LPdu according to the parameters (FrameId, Channel, Cycle Repetition, CycleOffset, PayloadLength, HeaderCRC) at runtime.

**[SWS\_Fr\_00525]** ⌈ The function Fr\_ReconfigLPdu shall perform the following tasks

1. Figure out the physical resource (e.g., a buffer) mapped to the processing of

2. Configure the physical resource (a buffer) according to the parameters given at the API. The Lpdu direction is statically associated with the Lpdu and

**[SWS\_Fr\_00526]** ⌈ Whether an Lpdu is dynamically reconfigurable is determined via the configuration parameter *FrIfReconfigurable* which is a property of the

**[SWS\_Fr\_00527]** ⌈ Since FlexRay supports only even number of bytes as payload length, the parameter Fr\_PayloadLength must be internally rounded to the next

**[SWS\_Fr\_00528]** ⌈ The function Fr\_ReconfigLPdu shall be pre compile time configurable On/Off by the configuration parameter: *FrReconfigLPduSupport*. ⌋ ()

<span id="page-62-0"></span>**[SWS\_Fr\_00529]** ⌈ If the function Fr\_ReconfigLPdu is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00530]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_ReconfigLPdu is called before the successful initialization of Fr, then the function Fr\_ReconfigLPdu shall raise the development error

**[SWS\_Fr\_00531]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_ReconfigLPdu shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_ReconfigLPdu shall raise the

**[SWS\_Fr\_00532]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_ReconfigLPdu shall check the validity of the parameter Fr\_LpduIdx. If Fr\_LpduIdx is invalid, then the function Fr\_ReconfigLPdu shall raise

CC precondition for the function Fr\_ReconfigLPdu: None.

the FlexRay frame as identified by Fr\_LpduIdx.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

cannot be changed by this service.

FrIfLPdu configuration parameter container. ⌋ ()

development error FR\_E\_INV\_CTRL\_IDX. ⌋ ()

the development error FR\_E\_INV\_LPDU\_IDX. ⌋ ()

*Available via* Fr.h

⌋(SRS\_Fr\_05059)

on FlexRay CC Fr\_CtrIdx:

3. Return E\_OK. ⌋ ()

higher even number if it is odd. ⌋ ()

FR\_E\_INIT\_FAILED. ⌋ ()

for parameter Fr\_CycleRepetition are 1, 2, 4, 5, 8,

64 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

For FlexRay Controllers compliant to [\[14\]](#page-11-1) only cycle repetition values 1, 2, 4, 8, 16, 32 and 64 shall

This does not mean that the CRC shall be recalculated. Instead the CRC shall be checked whether it

**[SWS\_Fr\_00533]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_ReconfigLPdu shall check the validity of the parameter Fr\_ChnlIdx. If Fr\_ChnlIdx is invalid, then the function Fr\_ReconfigLPdu shall raise the

**[SWS\_Fr\_00534]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_ReconfigLPdu shall check the validity of the parameter Fr\_CycleRepetition. If Fr\_CycleRepetition is invalid, then the function

**[SWS\_Fr\_00536]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_ReconfigLPdu shall check the parameter Fr\_CycleOffset for being valid. If Fr\_CycleOffset is invalid, then the function Fr\_ReconfigLPdu shall raise

**[SWS\_Fr\_00537]** ⌈ Valid values for parameter Fr\_CycleOffset are 0 to

**[SWS\_Fr\_00538]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_ReconfigLPdu shall check the validity of the parameter Fr\_PayloadLength. If Fr\_PayloadLength is invalid, then the function

**[SWS\_Fr\_00634]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_ReconfigLPdu shall check the parameter Fr\_HeaderCRC for

. If Fr\_HeaderCRC is invalid, then the function Fr\_ReconfigLPdu shall

Fr\_ReconfigLPdu shall raise the development error FR\_E\_INV\_LENGTH. ⌋ ()

Std\_ReturnType Fr\_DisableLPdu (

raise the development error FR\_E\_INV\_HEADERCRC. ⌋ ()

 uint8 Fr\_CtrlIdx, uint16 Fr\_LPduIdx

Fr\_ReconfigLPdu shall raise the development error FR\_E\_INV\_CYCLE. ⌋ ()

development error FR\_E\_INV\_CHNL\_IDX. ⌋ ()

the development error FR\_E\_INV\_CYCLE. ⌋ ()

**[SWS\_Fr\_00535]** ⌈ Valid values<sup>6</sup>

10, 16, 20, 32, 40, 50 and 64. ⌋ ()

(Fr\_CycleRepetition – 1). ⌋ ()

being valid<sup>7</sup>

<span id="page-63-0"></span>**8.4.17 Fr\_DisableLPdu**

*Service ID [hex]* 0x26

*Sync/Async* Synchronous

*Service Name* Fr\_DisableLPdu

)

fits in the allowed value range (0 – 2047) or not.

**[SWS\_Fr\_00539]**⌈

*Syntax*

be supported.

 6

7

Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay

E\_NOT\_OK: API call aborted due to errors.

E\_OK: API call finished successfully.

Fr\_LPduIdx This index is used to uniquely identify a FlexRay frame

65 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Reentrancy* Non Reentrant for the same device

Driver.

*Description* Disables the hardware resource of a LPdu for transmission/reception.

**[SWS\_Fr\_00540]** ⌈ The function Fr\_DisableLPdu shall perform the following tasks

1. Figure out the physical resource (e.g., a buffer) mapped to the processing of

2. Configure the physical resource (a buffer) in a way that it doesn't take part in

**[SWS\_Fr\_00541]** ⌈ Only Lpdus that can be dynamically reconfigured can be

**[SWS\_Fr\_00542]** ⌈ The function Fr\_DisableLPdu shall be pre compile time

<span id="page-64-0"></span>**[SWS\_Fr\_00543]** ⌈ If the function Fr\_DisableLPdu is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00544]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_DisableLPdu is called before the successful initialization of Fr, then the function Fr\_DisableLPdu shall raise the development error FR\_E\_INIT\_FAILED

**[SWS\_Fr\_00545]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_DisableLPdu shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_DisableLPdu shall raise the development

configurable On/Off by the configuration parameter: *FrDisableLPduSupport*. ⌋ ()

*Parameters (in)*

*Parameters* 

*(inout)* None

*Parameters (out)* None

*Available via* Fr.h

on FlexRay CC Fr\_CtrIdx:

3. Return E\_OK. ⌋ ()

and return E\_NOT\_OK. ⌋ ()

error FR\_E\_INV\_CTRL\_IDX. ⌋ ()

⌋(SRS\_Fr\_05059)

*Return value* Std\_Return-

Type

CC precondition for the function Fr\_DisableLPdu: None.

the FlexRay frame identified by Fr\_LpduIdx.

the transmission/reception process.

disabled by this service (see [Fr\\_ReconfigLPdu\)](#page-61-0). ⌋ ()

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

66 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

**[SWS\_Fr\_00257]** ⌈ The function Fr\_GetGlobalTime shall ensure that the time information is consistent and valid. This means that the values returned of both parameters (Fr\_CyclePtr and Fr\_MacrotickPtr) must be taken from a single point in

**[SWS\_Fr\_00546]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_DisableLPdu shall check the validity of the parameter Fr\_LpduIdx. If Fr\_LpduIdx is invalid, then the function Fr\_DisableLPdu shall raise the

Std\_ReturnType Fr\_GetGlobalTime (

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

shall be stored.

**Note:** The Fr module's environment shall only call Fr\_GetGlobalTime if the CC

**[SWS\_Fr\_00256]** ⌈ The function Fr\_GetGlobalTime shall perform the following

1. Read the current global FlexRay time and write it to the output parameters

Fr\_CyclePtr Address where the current FlexRay communication cycle value

E\_OK: API call finished successfully.

Ptr Address where the current macrotick value shall be stored.

E\_NOT\_OK: API call aborted due to errors.

Important Note: Fr\_GetGlobalTime may be called within an exclusive area.

 uint8 Fr\_CtrlIdx, uint8\* Fr\_CyclePtr, uint16\* Fr\_MacroTickPtr

development error FR\_E\_INV\_LPDU\_IDX. ⌋ ()

**8.4.18 Fr\_GetGlobalTime**

*Service Name* Fr\_GetGlobalTime

)

*Reentrancy* Non Reentrant for the same device

Fr\_MacroTick

*Description* Gets the current global FlexRay time.

Fr\_CtrlIdx is synchronous to FlexRay global time.

Fr\_CyclePtr and Fr\_MacrotickPtr.

Type

**[SWS\_Fr\_00042]**⌈

*Service ID [hex]* 0x10

*(inout)* None

*Return value* Std\_Return-

tasks on FlexRay CC Fr\_CtrIdx:

2. Return E\_OK. ⌋ ()

*Available via* Fr.h

⌋(SRS\_Fr\_05019)

*Sync/Async* Synchronous

*Syntax*

*Parameters* 

*Parameters (out)*

67 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

Std\_ReturnType Fr\_GetNmVector (

 uint8 Fr\_CtrlIdx, uint8\* Fr\_NmVectorPtr

time. The resulting global time shall always strictly increase over time (until it wraps

**[SWS\_Fr\_00044]** ⌈ The function Fr\_GetGlobalTime shall ensure that the time information is valid and up to date (synchronized CC), – otherwise the output

<span id="page-66-0"></span>**[SWS\_Fr\_00255]** ⌈ If the function Fr\_GetGlobalTime is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00251]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_GetGlobalTime is called before the successful initialization of Fr, then the function Fr\_GetGlobalTime shall raise the development error

**[SWS\_Fr\_00252]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetGlobalTime shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_GetGlobalTime shall raise the

**[SWS\_Fr\_00253]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetGlobalTime shall check whether the parameter Fr\_CyclePtr is a NULL pointer (NULL\_PTR). If Fr\_CyclePtr is a NULL pointer, the function Fr\_GetGlobalTime shall raise the development error FR\_E\_PARAM\_POINTER. ⌋ ()

**[SWS\_Fr\_00254]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetGlobalTime shall check whether the parameter Fr\_MacroTickPtr is a NULL pointer (NULL\_PTR). If Fr\_MacroTickPtr is a NULL pointer, the function Fr\_GetGlobalTime shall raise the development error

parameters shall not be written and E\_NOT\_OK returned. ⌋ (SRS\_Fr\_05072)

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

development error FR\_E\_INV\_CTRL\_IDX. ⌋ ()

around at the time-boundary). ⌋ ()

FR\_E\_INIT\_FAILED. ⌋ ()

FR\_E\_PARAM\_POINTER. ⌋ ()

*Service Name* Fr\_GetNmVector

)

*Reentrancy* Non Reentrant for the same device

**8.4.19 Fr\_GetNmVector**

**[SWS\_Fr\_00113]**⌈

*Service ID [hex]* 0x22

*Sync/Async* Synchronous

*Syntax*

Address where the NmVector of the last communication cycle

E\_OK: API call finished successfully.

E\_NOT\_OK: API call aborted due to errors.

68 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

shall be stored.

*Description* Gets the network management vector of the last communication cycle.

when the CC Fr\_CtrlIdx is synchronous to FlexRay global time.

parameters shall not be written and E\_NOT\_OK returned. ⌋ ()

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

**Note:** The Fr module's environment shall only call the function Fr\_GetNmVector

**Note:** The NM-Vector will be updated at a defined point in time (see [\[13\]\)](#page-10-3). At this point of time the service Fr\_GetNmVector shall not be called, in order to ensure a

**[SWS\_Fr\_00262]** ⌈ The function Fr\_GetNmVector shall perform the following tasks

1. Read the current accrued network management vector out of the FlexRay CC and then write it to the output parameter Fr\_NmVectorPtr. The number of bytes written to the output parameter is constant and is known at configuration time (FrIf configuration parameter *FrIfGNetworkManagementVectorLength*).

**[SWS\_Fr\_00263]** ⌈ The function Fr\_GetNmVector shall ensure that the FlexRay CC is synchronous to global time when the data is read – otherwise the output

**[SWS\_Fr\_00264]** ⌈ The function Fr\_GetNmVector shall ensure that the payload data is copied to Fr\_NmVectorPtr in the same byte order as they were received on

<span id="page-67-0"></span>**[SWS\_Fr\_00261]** ⌈ If the function Fr\_GetNmVector is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00258]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_GetNmVector is called before the successful initialization of Fr, then the function Fr\_GetNmVector shall raise the development error FR\_E\_INIT\_FAILED.

the FlexRay bus. (first byte = lowest address, last byte = highest address). ⌋ ()

*Parameters* 

⌋()

⌋ ()

*(inout)* None

*Available via* Fr.h

*Parameters (out)* Fr\_NmVector

*Return value* Std\_Return-

consistent NM-Vector value.

on FlexRay CC Fr\_CtrIdx:

2. Return E\_OK. ⌋ ()

Ptr

Type

69 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

FlexRay 2.1 Rev A compliant controllers do not support vStartupPairs. See FR550 for FlexRay 2.1

**[SWS\_Fr\_00259]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetNmVector shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_GetNmVector shall raise the

**[SWS\_Fr\_00260]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetNmVector shall check whether the parameter Fr\_NmVectorPtr is a NULL pointer (NULL\_PTR). If Fr\_NmVectorPtr is a NULL pointer, then the function Fr\_GetNmVector shall raise the development error

Std\_ReturnType Fr\_GetNumOfStartupFrames (

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

*Description* Gets the current number of startup frames seen on the cluster. See variable v

**Note:** The Fr module's environment shall only call Fr\_GetNumOfStartupFrames if the

Address where the number of startup frames seen within the

last even/odd cycle pair shall be stored.

E\_NOT\_OK: API call aborted due to errors.

uint8\* Fr\_NumOfStartupFramesPtr

Driver.

development error FR\_E\_INV\_CTRL\_IDX. ⌋ ()

FR\_E\_PARAM\_POINTER. ⌋ ()

**[SWS\_Fr\_00547]**⌈

**8**

*Syntax*

*Service ID [hex]* 0x27

*Parameters* 

*Parameters* 

*(out)*

⌋()

 8

*(inout)* None

*Available via* Fr.h

**8.4.20 Fr\_GetNumOfStartupFrames**

)

*Sync/Async* Synchronous

*Service Name* Fr\_GetNumOfStartupFrames

*Reentrancy* Non Reentrant for the same device

Fr\_NumOfStartup FramesPtr

StartupPairs of [12] for details.

CC Fr\_CtrlIdx is synchronous to FlexRay global time.

Rev A controllers implementation constraints.

uint8 Fr\_CtrlIdx,

70 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

Std\_ReturnType Fr\_GetChannelStatus (

 uint16\* Fr\_ChannelAStatusPtr, uint16\* Fr\_ChannelBStatusPtr

uint8 Fr\_CtrlIdx,

**[SWS\_Fr\_00549]** ⌈ The function Fr\_GetNumOfStartupFrames shall perform the

1. Read the number of aligned startup frame pairs received or transmitted during the previous double cycle, aggregated across both channels and write it to the

**[SWS\_Fr\_00550]** ⌈ If the hardware doesn't support accumulating the number of startupframes, (FlexRay 2.1 Rev A compliant hardware), then the driver shall always

**[SWS\_Fr\_00551]** ⌈ The function Fr\_GetNumOfStartupFrames shall ensure that the information is valid and up to date (synchronized CC) – otherwise the output

<span id="page-69-0"></span>**[SWS\_Fr\_00552]** ⌈ If the function Fr\_GetNumOfStartupFrames is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00553]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_GetNumOfStartupFrames is called before the successful initialization of Fr, then the function Fr\_GetNumOfStartupFrames shall raise the

**[SWS\_Fr\_00554]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetNumOfStartupFrames shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_GetNumOfStartupFrames shall raise the development error

**[SWS\_Fr\_00555]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetNumOfStartupFrames shall check whether the parameter Fr\_NumOfStartupFramesPtr is a NULL pointer (NULL\_PTR). If Fr\_NumOfStartupFramesPtr is a NULL pointer, then the function Fr\_GetNumOfStartupFrames shall raise the development error

following tasks on FlexRay CC Fr\_CtrIdx:

assume 2 startup frames available. ⌋ ()

development error FR\_E\_INIT\_FAILED. ⌋ ()

FR\_E\_INV\_CTRL\_IDX. ⌋ ()

FR\_E\_PARAM\_POINTER. ⌋ ()

**8.4.21 Fr\_GetChannelStatus**

*Service Name* Fr\_GetChannelStatus

)

**[SWS\_Fr\_00556]**⌈

*Syntax*

2. Return E\_OK. ⌋ ()

output parameter Fr\_NumOfStartupFramesPtr.

parameters shall not be written and E\_NOT\_OK returned. ⌋ ()

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

Address where the bitcoded channel A status information

Address where the bitcoded channel B status information

E\_NOT\_OK: API call aborted due to errors.

:

71 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

Bit 5 and Bit 11 shall be set to 0 for FlexRay 2.1 compliant controllers, since vSS!TxConflict is not

*Service ID [hex]* 0x28

*(inout)* None

*Available via* Fr.h

tasks on FlexRay CC Fr\_CtrIdx:

⌋()

 9

*Parameters* 

*Parameters (out)*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant for the same device

Fr\_Channel AStatusPtr

Fr\_Channel BStatusPtr

*Description* Gets the channel status information.

Fr\_CtrlIdx is synchronous to FlexRay global time.

communication

Bit 6: Not used (0) Bit 7: Not used (0)

Bit 14: Not used (0)

supported on this hardware.

the following meaning (Bit 0 = LSB, Bit 15 = MSB)<sup>9</sup>

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay

shall be stored.

shall be stored.

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

**Note:** The Fr module's environment shall only call Fr\_GetChannelStatus if the CC

**[SWS\_Fr\_00558]** ⌈ The function Fr\_GetChannelStatus shall perform the following

1. Read the aggregated channel status, NIT status, symbol window status and

Bit 0: Channel A/B aggregated channel status vSS!ValidFrame Bit 1: Channel A/B aggregated channel status vSS!SyntaxError Bit 2: Channel A/B aggregated channel status vSS!ContentError

Bit 3: Channel A/B aggregated channel status additional

Bit 4: Channel A/B aggregated channel status vSS!Bviolation Bit 5: Channel A/B aggregated channel status vSS!TxConflict

Bit 8: Channel A/B symbol window status data vSS!ValidMTS Bit 9: Channel A/B symbol window status data vSS!SyntaxError Bit 10: Channel A/B symbol window status data vSS!Bviolation Bit 11: Channel A/B symbol window status data vSS!TxConflict

Bit 12: Channel A/B NIT status data vSS!SyntaxError Bit 13: Channel A/B NIT status data vSS!Bviolation

write it to the output parameter Fr\_ChannelAStatusPtr/ Fr\_ChannelBStatusPtr. The value of \*Fr\_ChannelAStatusPtr/\*Fr\_ChannelBStatusPtr is bitcoded with

Driver.

72 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

<sup>10</sup> vInterimRate Correction maps to vRateCorrection for FlexRay 2.1 compliant controllers, see [\[14\]](#page-11-1) <sup>11</sup> vInterimOffsetCorrection maps to vOffsetCorrection for FlexRay 2.1 compliant controllers, see [\[14\]](#page-11-1)

Std\_ReturnType Fr\_GetClockCorrection (

 sint16\* Fr\_RateCorrectionPtr, sint32\* Fr\_OffsetCorrectionPtr

Bit 15: Not used (0)

parameters shall not be written and E\_NOT\_OK returned. ⌋ ()

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

the development error FR\_E\_INV\_CTRL\_IDX. ⌋ ()

error FR\_E\_PARAM\_POINTER. ⌋ ()

error FR\_E\_PARAM\_POINTER. ⌋ ()

*Service Name* Fr\_GetClockCorrection

uint8 Fr\_CtrlIdx,

**8.4.22 Fr\_GetClockCorrection**

<span id="page-71-2"></span><sup>11</sup> **[SWS\_Fr\_00564]**⌈

<span id="page-71-1"></span>10 **,**

*Syntax*

3. Return E\_OK. ⌋ ()

FR\_E\_INIT\_FAILED. ⌋ ()

2. Reset the aggregated channel status information within the FlexRay controller.

**[SWS\_Fr\_00559]** ⌈ The function Fr\_GetChannelStatus shall ensure that the information is valid and up to date (synchronized CC) – otherwise the output

<span id="page-71-0"></span>**[SWS\_Fr\_00560]** ⌈ If the function Fr\_GetChannelStatus is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00561]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_GetChannelStatus is called before the successful initialization of Fr, then the function Fr\_GetChannelStatus shall raise the development error

**[SWS\_Fr\_00562]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetChannelStatus shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_GetChannelStatus shall raise

**[SWS\_Fr\_00563]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetChannelStatus shall check whether the parameter Fr\_ChannelAStatusPtr is a NULL pointer (NULL\_PTR). If Fr\_ChannelAStatusPtr is a NULL pointer, then the function Fr\_GetChannelStatus shall raise the development

**[SWS\_Fr\_00607]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetChannelStatus shall check whether the parameter Fr\_ChannelBStatusPtr is a NULL pointer (NULL\_PTR). If Fr\_ChannelBStatusPtr is a NULL pointer, then the function Fr\_GetChannelStatus shall raise the development

73 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

)

*Reentrancy* Non Reentrant for the same device

*Parameters (in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

stored.

be stored.

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

*Description* Gets the current clock correction values. See variables vInterimRateCorrection

**[SWS\_Fr\_00566]** ⌈ The function Fr\_GetClockCorrection shall perform the following

<span id="page-72-0"></span>**[SWS\_Fr\_00568]** ⌈ If the function Fr\_GetClockCorrection is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00569]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_GetClockCorrection is called before the successful initialization of Fr, then the function Fr\_GetClockCorrection shall raise the development error

**[SWS\_Fr\_00570]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetClockCorrection shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_GetClockCorrection shall raise

signed integer to the output parameter Fr\_RateCorrectionPtr. Read the offset correction value (vInterimOffsetCorrection[11](#page-71-2)) and write it as signed integer to

1. Read the rate correction value (vInterimRateCorrection[10](#page-71-1)) and write it as

and vInterimOffsetCorrection of [12] for details.

the output parameter Fr\_OffsetCorrectionPtr

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

the development error FR\_E\_INV\_CTRL\_IDX. ⌋ ()

Fr\_RateCorrectionPtr Address where the current rate correction value shall be

Fr\_OffsetCorrectionPtr Address where the current offset correction value shall

E\_NOT\_OK: API call aborted due to errors.

*Sync/Async* Synchronous

*Service ID [hex]* 0x29

*Parameters* 

*Parameters* 

*(out)*

⌋()

*(inout)* None

*Available via* Fr.h

tasks on FlexRay CC Fr\_CtrIdx:

2. Return E\_OK. ⌋ ()

FR\_E\_INIT\_FAILED. ⌋ ()

74 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

arrays than granted by this parameter.

Size of the arrays passed via parameters: Fr\_ChannelAEvenListPtr Fr\_ChannelBEvenListPtr Fr\_ChannelAOddListPtr Fr\_ChannelBOdd ListPtr. The service must ensure to not write more entries into those

Address the list of syncframes on channel A within the even communication cycle is written to. The exact number of elements written to the list is limited by parameter Fr\_ListSize. Unused list elements are filled with the value '0' to indicate that no more syncframe

Address the list of syncframes on channel B within the even communication cycle is written to. The exact number of elements written to the list is limited by parameter Fr\_ListSize. Unused list elements are filled with the value '0' to indicate that no more syncframe

**[SWS\_Fr\_00571]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetClockCorrection shall check whether the parameter Fr\_RateCorrectionPtr is a NULL pointer (NULL\_PTR). If Fr\_RateCorrectionPtr is a NULL pointer, then the function Fr\_GetClockCorrection shall raise the development

**[SWS\_Fr\_00572]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetClockCorrection shall check whether the parameter Fr\_OffsetCorrectionPtr is a NULL pointer (NULL\_PTR). If Fr\_OffsetCorrectionPtr is a NULL pointer, then the function Fr\_GetClockCorrection shall raise the development

Std\_ReturnType Fr\_GetSyncFrameList (

 uint16\* Fr\_ChannelAEvenListPtr, uint16\* Fr\_ChannelBEvenListPtr, uint16\* Fr\_ChannelAOddListPtr, uint16\* Fr\_ChannelBOddListPtr

has been seen.

has been seen.

error FR\_E\_PARAM\_POINTER. ⌋ ()

error FR\_E\_PARAM\_POINTER. ⌋ ()

**8.4.23 Fr\_GetSyncFrameList**

*Name* Fr\_GetSyncFrameList

)

*Sync/Async* Synchronous

 uint8 Fr\_CtrlIdx, uint8 Fr\_ListSize,

*Reentrancy* Non Reentrant for the same device

Fr\_ListSize

Fr\_Channel AEvenList Ptr

Fr\_Channel BEvenList Ptr

**[SWS\_Fr\_00573]**⌈

*Service* 

*Syntax*

*Service ID [hex]* 0x2a

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

*(inout)* None

*(in)*

Address the list of syncframes on channel A within the odd communication cycle is written to. The exact number of elements written to the list is limited by parameter Fr\_ListSize. Unused list elements are filled with the value '0' to indicate that no more syncframe

Address the list of syncframes on channel B within the odd communication cycle is written to. The exact number of elements written to the list is limited by parameter Fr\_ListSize. Unused list elements are filled with the value '0' to indicate that no more syncframe

E\_OK: API call finished successfully.

E\_NOT\_OK: API call aborted due to errors.

**[SWS\_Fr\_00575]** ⌈ The function Fr\_ GetSyncFrameList shall perform the following

1. Read the list of syncframes received in the last even communication cycle on

Read the list of syncframes received in the last even communication cycle on

Read the list of syncframes received in the last odd communication cycle on

Read the list of syncframes received in the last odd communication cycle on

**[SWS\_Fr\_00576]** ⌈ The size of the array written to Fr\_ChannelAEvenListPtr, Fr\_ChannelBEvenListPtr, Fr\_ChannelAOddListPtr and Fr\_ChannelBOddListPtr shall

**[SWS\_Fr\_00577]** ⌈ Unused array elements shall be set to 0, indicating no valid

**[SWS\_Fr\_00578]** ⌈ A maximum number of 15 syncframes shall be supported. ⌋ ()

<span id="page-74-0"></span>**[SWS\_Fr\_00580]** ⌈ If the function Fr\_GetSyncFrameList is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

Gets a list of syncframes received or transmitted on channel A and channel B via the even and odd communication cycle. See variables vsSyncIdListA and vsSyncIdListB

75 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

Fr\_Channel AOddList Ptr

Fr\_Channel BOddList Ptr

ReturnType

tasks on FlexRay CC Fr\_CtrIdx:

Fr\_ChannelAEvenListPtr.

Fr\_ChannelBEvenListPtr.

Fr\_ChannelAOddListPtr.

Fr\_ChannelBOddListPtr.

2. Return E\_OK. ⌋ ()

sync frame. ⌋ ()

of [12] for details.

*Return value* Std\_-

*Available via* Fr.h

*Description*

⌋()

has been seen.

has been seen.

channel A and write it as array to the memory location

channel B and write it as array to the memory location

channel A and write it as array to the memory location

channel B and write it as array to the memory location

be limited to Fr\_ListSize (array elements 0 to (Fr\_ListSize – 1)). ⌋ ()

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

76 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

Std\_ReturnType Fr\_GetWakeupRxStatus (

uint8\* Fr\_WakeupRxStatusPtr

**[SWS\_Fr\_00581]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_GetSyncFrameList is called before the successful initialization of Fr, then the function Fr\_GetSyncFrameList shall raise the development error

**[SWS\_Fr\_00582]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetSyncFrameList shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_GetSyncFrameList shall raise

**[SWS\_Fr\_00667]**⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetSyncFrameList shall check the validity of the parameter Fr\_ListSize. If Fr\_ListSize is larger than 15, then the function Fr\_GetSyncFrameList

**[SWS\_Fr\_00583]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetSyncFrameList shall check whether the parameter Fr\_ChannelAEvenListPtr is a NULL pointer (NULL\_PTR). If Fr\_ChannelAEvenListPtr is a NULL pointer, then the function Fr\_GetSyncFrameList shall raise the

**[SWS\_Fr\_00584]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetSyncFrameList shall check whether the parameter Fr\_ChannelBEvenListPtr is a NULL pointer (NULL\_PTR). If Fr\_ChannelBEvenListPtr is a NULL pointer, then the function Fr\_GetSyncFrameList shall raise the

**[SWS\_Fr\_00585]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetSyncFrameList shall check whether the parameter Fr\_ChannelAOddListPtr is a NULL pointer (NULL\_PTR). If Fr\_ChannelAOddListPtr is a NULL pointer, then the function Fr\_GetSyncFrameList shall raise the development

**[SWS\_Fr\_00586]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetSyncFrameList shall check whether the parameter Fr\_ChannelBOddListPtr is a NULL pointer (NULL\_PTR). If Fr\_ChannelBOddListPtr is a NULL pointer, then the function Fr\_GetSyncFrameList shall raise the development

shall raise the development error FR\_E\_INV\_FRAMELIST\_SIZE. ⌋ ()

FR\_E\_INIT\_FAILED. ⌋ ()

the development error FR\_E\_INV\_CTRL\_IDX. ⌋ ()

development error FR\_E\_PARAM\_POINTER. ⌋ ()

development error FR\_E\_PARAM\_POINTER. ⌋ ()

error FR\_E\_PARAM\_POINTER. ⌋ ()

error FR\_E\_PARAM\_POINTER. ⌋ ()

*Service Name* Fr\_GetWakeupRxStatus

uint8 Fr\_CtrlIdx,

**8.4.24 Fr\_GetWakeupRxStatus**

)

**[SWS\_Fr\_00587]**⌈

*Syntax*

77 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Service ID [hex]* 0x2b

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

⌋()

*(inout)* None

*Available via* Fr.h

*Return value* Std\_Return-

Bit 7 = MSB):

controller.

FR\_E\_INIT\_FAILED. ⌋ ()

3. Return E\_OK. ⌋ ()

Type

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant for the same device

Fr\_Wakeup RxStatusPtr

following tasks on FlexRay CC Fr\_CtrIdx:

Bit 2: Not used (always 0) Bit 3: Not used (always 0) Bit 4: Not used (always 0) Bit 5: Not used (always 0) Bit 6: Not used (always 0) Bit 7: Not used (always 0)

*(in)* Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

*Description* Gets the wakeup received information from the FlexRay controller.

**[SWS\_Fr\_00588]** ⌈ The function Fr\_GetWakeupRxStatus shall perform the

Address where bitcoded wakeup reception status shall be stored. Bit 0: Wakeup received on channel A indicator Bit 1: Wakeup

E\_OK: API call finished successfully.

received on channel B indicator Bit 2-7: Unused

E\_NOT\_OK: API call aborted due to errors.

1. Read the wakeup pattern received indicators for channel A and channel B and

\*Fr\_WakeupRxStatusPtr is bitcoded with the following meaning (Bit 0 = LSB,

Bit 0: Wakeup pattern received on channel A (1), otherwise (0) Bit 1: Wakeup pattern received on channel B (1), otherwise (0)

2. Reset the wakeup received indication status information within the FlexRay

<span id="page-76-0"></span>**[SWS\_Fr\_00589]** ⌈ If the function Fr\_GetWakeupRxStatus is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00590]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_GetWakeupRxStatus is called before the successful initialization of Fr, then the function Fr\_GetWakeupRxStatus shall raise the development error

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

write it to the output parameter Fr\_WakeupRxStatusPtr. The value of

78 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

Fr\_Cycle Absolute cycle the timer shall elapse in.

elapse at.

**[SWS\_Fr\_00591]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetWakeupRxStatus shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_GetWakeupRxStatus shall

**[SWS\_Fr\_00592]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetWakeupRxStatus shall check whether the parameter Fr\_WakeupRxStatusPtr is a NULL pointer (NULL\_PTR). If Fr\_WakeupRxStatusPtr is a NULL pointer, then the function Fr\_GetWakeupRxStatus shall raise the

Std\_ReturnType Fr\_SetAbsoluteTimer (

Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

Idx Index of absolute timer within the context of the FlexRay CC.

Fr\_Offset Offset within cycle Fr\_Cycle in units of macrotick the timer shall

E\_NOT\_OK: API call aborted due to errors.

E\_OK: API call finished successfully.

raise the development error FR\_E\_INV\_CTRL\_IDX. ⌋ ()

development error FR\_E\_PARAM\_POINTER. ⌋ ()

 uint8 Fr\_CtrlIdx, uint8 Fr\_AbsTimerIdx,

 uint8 Fr\_Cycle, uint16 Fr\_Offset

*Reentrancy* Non Reentrant for the same device

Fr\_AbsTimer

**8.4.25 Fr\_SetAbsoluteTimer**

*Service Name* Fr\_SetAbsoluteTimer

)

**[SWS\_Fr\_00033]**⌈

*Service ID [hex]* 0x11

*Parameters (in)*

*Parameters* 

*(inout)* None

*Parameters (out)* None

*Available via* Fr.h

⌋(SRS\_Fr\_05044)

*Return value* Std\_Return-

Type

*Description* Sets the absolute FlexRay timer.

*Sync/Async* Synchronous

*Syntax*

79 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

**Note:** The Fr module's environment shall only call Fr\_SetAbsoluteTimer when the CC Fr\_CtrlIdx is synchronous to FlexRay global time (at the moment of timer

**[SWS\_Fr\_00273]** ⌈ The function Fr\_SetAbsoluteTimer shall perform the following

<span id="page-78-0"></span>**[SWS\_Fr\_00272]** ⌈ If the function Fr\_SetAbsoluteTimer is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00267]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_SetAbsoluteTimer is called before the successful initialization of Fr, then the function Fr\_SetAbsoluteTimer shall raise the development error

**[SWS\_Fr\_00268]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_SetAbsoluteTimer shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_SetAbsoluteTimer shall raise

**[SWS\_Fr\_00269]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_SetAbsoluteTimer shall check the validity of the parameter Fr\_AbsTimerIdx. If Fr\_AbsTimerIdx is invalid, then the function Fr\_SetAbsoluteTimer

**[SWS\_Fr\_00270]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_SetAbsoluteTimer shall check the validity of the parameter Fr\_Cycle. If Fr\_Cycle is invalid, then the function Fr\_SetAbsoluteTimer shall raise the

**[SWS\_Fr\_00271]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_SetAbsoluteTimer shall check the validity of the parameter Fr\_Offset. If Fr\_Offset is invalid, then the function Fr\_SetAbsoluteTimer shall raise

**[SWS\_Fr\_00436]** ⌈ The function Fr\_SetAbsoluteTimer shall check whether the CC Fr\_CtrlIdx is synchronous to the FlexRay global time. If the CC Fr\_CtrlIdx is not synchronous to the FlexRay global time, then the function Fr\_SetAbsoluteTimer shall

1. Program the absolute FlexRay timer Fr\_AbsTimerIdx according to the

parameters Fr\_Cycle and Fr\_Offset.

the development error FR\_E\_INV\_CTRL\_IDX. ⌋ ()

development error FR\_E\_INV\_CYCLE. ⌋ ()

the development error FR\_E\_INV\_OFFSET. ⌋ ()

raise the runtime error FR\_E\_INV\_POCSTATE. ⌋ ()

**8.4.26 Fr\_CancelAbsoluteTimer**

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

shall raise the development error FR\_E\_INV\_TIMER\_IDX. ⌋ ()

2. Return E\_OK. ⌋ ()

FR\_E\_INIT\_FAILED. ⌋ ()

activation).

tasks:

80 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

**[SWS\_Fr\_00095]**⌈

*Service ID [hex]* 0x13

*(inout)* None

*Parameters (out)* None

*Available via* Fr.h

⌋(SRS\_Fr\_05044)

following tasks:

*Return value* Std\_Return-

2. Return E\_OK. ⌋ ()

FR\_E\_INIT\_FAILED. ⌋ ()

Type

*Description* Stops an absolute timer.

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Syntax*

*Service Name* Fr\_CancelAbsoluteTimer

)

*Reentrancy* Non Reentrant for the same device

 uint8 Fr\_CtrlIdx, uint8 Fr\_AbsTimerIdx

Std\_ReturnType Fr\_CancelAbsoluteTimer (

Driver.

CC precondition for the function Fr\_CancelAbsoluteTimer: None.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

raise the development error FR\_E\_INV\_CTRL\_IDX. ⌋ ()

1. Stop the absolute timer Fr\_AbsTimerIdx.

**[SWS\_Fr\_00287]** ⌈ The function Fr\_CancelAbsoluteTimer shall perform the

<span id="page-79-0"></span>**[SWS\_Fr\_00286]** ⌈ If the function Fr\_CancelAbsoluteTimer is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00283]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_CancelAbsoluteTimer is called before the successful initialization of Fr, then the function Fr\_CancelAbsoluteTimer shall raise the development error

**[SWS\_Fr\_00284]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_CancelAbsoluteTimer shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_CancelAbsoluteTimer shall

Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay

Fr\_AbsTimerIdx Index of absolute timer within the context of the FlexRay CC.

E\_NOT\_OK: API call aborted due to errors.

E\_OK: API call finished successfully.

81 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

<span id="page-80-0"></span>**[SWS\_Fr\_00297]** ⌈ If the function Fr\_EnableAbsoluteTimerIRQ is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00285]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_CancelAbsoluteTimer shall check the validity of the parameter Fr\_AbsTimerIdx. If Fr\_AbsTimerIdx is invalid, then the function Fr\_CancelAbsoluteTimer shall raise the development error FR\_E\_INV\_TIMER\_IDX.

Std\_ReturnType Fr\_EnableAbsoluteTimerIRQ (

Driver.

Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay

Fr\_AbsTimerIdx Index of absolute timer within the context of the FlexRay CC.

E\_NOT\_OK: API call aborted due to errors.

E\_OK: API call finished successfully.

⌋ ()

*Syntax*

**[SWS\_Fr\_00034]**⌈

*Service ID [hex]* 0x15

*(inout)* None

*Parameters (out)* None

*Available via* Fr.h

following tasks:

*Return value* Std\_Return-

⌋(SRS\_Fr\_05125, SRS\_Fr\_05046)

2. Return E\_OK. ⌋ ()

Type

*Description* Enables the interrupt line of an absolute timer.

CC precondition for the function Fr\_EnableAbsoluteTimerIRQ: None.

1. Enable the interrupt line related to timer Fr\_AbsTimerIdx.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

**[SWS\_Fr\_00298]** ⌈ The function Fr\_EnableAbsoluteTimerIRQ shall perform the

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

**8.4.27 Fr\_EnableAbsoluteTimerIRQ**

*Service Name* Fr\_EnableAbsoluteTimerIRQ

*Reentrancy* Non Reentrant for the same device

)

 uint8 Fr\_CtrlIdx, uint8 Fr\_AbsTimerIdx

82 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

**[SWS\_Fr\_00294]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_EnableAbsoluteTimerIRQ is called before the successful initialization of Fr, then the function Fr\_EnableAbsoluteTimerIRQ shall raise the

**[SWS\_Fr\_00295]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_EnableAbsoluteTimerIRQ shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_EnableAbsoluteTimerIRQ shall raise the development error

**[SWS\_Fr\_00296]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_EnableAbsoluteTimerIRQ shall check the validity of the parameter Fr\_AbsTimerIdx. If Fr\_AbsTimerIdx is invalid, then the function Fr\_EnableAbsoluteTimerIRQ shall raise the development error

Std\_ReturnType Fr\_AckAbsoluteTimerIRQ (

Driver.

Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay

Fr\_AbsTimerIdx Index of absolute timer within the context of the FlexRay CC.

E\_NOT\_OK: API call aborted due to errors.

E\_OK: API call finished successfully.

development error FR\_E\_INIT\_FAILED. ⌋ ()

FR\_E\_INV\_CTRL\_IDX. ⌋ ()

FR\_E\_INV\_TIMER\_IDX. ⌋ ()

**[SWS\_Fr\_00036]**⌈

*Service ID [hex]* 0x17

*(inout)* None

*Parameters (out)* None

*Available via* Fr.h

*Return value* Std\_Return-

⌋(SRS\_Fr\_05125, SRS\_Fr\_05048)

Type

*Description* Resets the interrupt condition of an absolute timer.

CC precondition for the function Fr\_AckAbsoluteTimerIRQ: None.

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

*Syntax*

**8.4.28 Fr\_AckAbsoluteTimerIRQ**

*Service Name* Fr\_AckAbsoluteTimerIRQ

)

*Reentrancy* Non Reentrant for the same device

 uint8 Fr\_CtrlIdx, uint8 Fr\_AbsTimerIdx

83 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

Driver.

**[SWS\_Fr\_00309]** ⌈ The function Fr\_AckAbsoluteTimerIRQ shall perform the

<span id="page-82-0"></span>**[SWS\_Fr\_00308]** ⌈ If the function Fr\_AckAbsoluteTimerIRQ is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00305]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_AckAbsoluteTimerIRQ is called before the successful initialization of Fr, then the function Fr\_AckAbsoluteTimerIRQ shall raise the development error

**[SWS\_Fr\_00306]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_AckAbsoluteTimerIRQ shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_AckAbsoluteTimerIRQ shall

**[SWS\_Fr\_00307]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_AckAbsoluteTimerIRQ shall check the validity of the parameter Fr\_AbsTimerIdx. If Fr\_AbsTimerIdx is invalid, then the function Fr\_AckAbsoluteTimerIRQ shall raise the development error FR\_E\_INV\_TIMER\_IDX.

Std\_ReturnType Fr\_DisableAbsoluteTimerIRQ (

Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay

Fr\_AbsTimerIdx Index of absolute timer within the context of the FlexRay CC.

1. Reset the interrupt condition of absolute timer Fr\_AbsTimerIdx.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

raise the development error FR\_E\_INV\_CTRL\_IDX. ⌋ ()

**8.4.29 Fr\_DisableAbsoluteTimerIRQ**

)

*Service Name* Fr\_DisableAbsoluteTimerIRQ

*Reentrancy* Non Reentrant for the same device

 uint8 Fr\_CtrlIdx, uint8 Fr\_AbsTimerIdx

following tasks:

2. Return E\_OK. ⌋ ()

FR\_E\_INIT\_FAILED. ⌋ ()

⌋ ()

*Syntax*

**[SWS\_Fr\_00035]**⌈

*Service ID [hex]* 0x19

*(inout)* None

*Parameters (out)* None

*Parameters (in)*

*Parameters* 

*Sync/Async* Synchronous

E\_OK: API call finished successfully.

E\_NOT\_OK: API call aborted due to errors.

84 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

Std\_ReturnType Fr\_GetAbsoluteTimerIRQStatus (

*Return value* Std\_Return-

⌋(SRS\_Fr\_05125, SRS\_Fr\_05047)

2. Return E\_OK. ⌋ ()

FR\_E\_INV\_CTRL\_IDX. ⌋ ()

FR\_E\_INV\_TIMER\_IDX. ⌋ ()

**[SWS\_Fr\_00108]**⌈

*Service ID [hex]* 0x20

*Syntax*

**8.4.30 Fr\_GetAbsoluteTimerIRQStatus**

)

*Service Name* Fr\_GetAbsoluteTimerIRQStatus

 uint8 Fr\_CtrlIdx, uint8 Fr\_AbsTimerIdx, boolean\* Fr\_IRQStatusPtr

*Available via* Fr.h

following tasks:

Type

*Description* Disables the interrupt line of an absolute timer.

CC precondition for the function Fr\_DisableAbsoluteTimerIRQ: None.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

development error FR\_E\_INIT\_FAILED. ⌋ ()

**[SWS\_Fr\_00320]** ⌈ The function Fr\_DisableAbsoluteTimerIRQ shall perform the

<span id="page-83-0"></span>**[SWS\_Fr\_00319]** ⌈ If the function Fr\_DisableAbsoluteTimerIRQ is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00316]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_DisableAbsoluteTimerIRQ is called before the successful initialization of Fr, then the function Fr\_DisableAbsoluteTimerIRQ shall raise the

**[SWS\_Fr\_00317]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_DisableAbsoluteTimerIRQ shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_DisableAbsoluteTimerIRQ shall raise the development error

**[SWS\_Fr\_00318]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_DisableAbsoluteTimerIRQ shall check the validity of the parameter Fr\_AbsTimerIdx. If Fr\_AbsTimerIdx is invalid, then the function Fr\_DisableAbsoluteTimerIRQ shall raise the development error

1. Disable the interrupt line related to absolute timer Fr\_AbsTimerIdx.

Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay

Fr\_AbsTimerIdx Index of absolute timer within the context of the FlexRay

E\_NOT\_OK: API call aborted due to errors.

85 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

**[SWS\_Fr\_00329]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetAbsoluteTimerIRQStatus shall check the validity of the parameter Fr\_AbsTimerIdx. If Fr\_AbsTimerIdx is invalid, then the function

*Sync/Async* Synchronous

*Parameters (in)*

*Parameters* 

*(inout)* None

*Available via* Fr.h

⌋(SRS\_Fr\_05125)

following tasks:

*Parameters (out)* Fr\_IRQStatus

*Reentrancy* Non Reentrant for the same device

*Description* Gets IRQ status of an absolute timer.

pending, FALSE otherwise.

development error FR\_E\_INIT\_FAILED. ⌋ ()

2. Return E\_OK. ⌋ ()

FR\_E\_INV\_CTRL\_IDX. ⌋ ()

Driver.

CC.

CC precondition for the function Fr\_GetAbsoluteTimerIRQStatus: None.

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

Ptr Address the output value is stored to.

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

**[SWS\_Fr\_00332]** ⌈ The function Fr\_GetAbsoluteTimerIRQStatus shall perform the

1. Check whether the interrupt of absolute timer Fr\_AbsTimerIdx is pending. Write TRUE to output parameter Fr\_IRQStatusPtr in case the interrupt is

<span id="page-84-0"></span>**[SWS\_Fr\_00331]** ⌈ If the function Fr\_GetAbsoluteTimerIRQStatus is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00327]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_GetAbsoluteTimerIRQStatus is called before the successful initialization of Fr, then the function Fr\_GetAbsoluteTimerIRQStatus shall raise the

**[SWS\_Fr\_00328]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetAbsoluteTimerIRQStatus shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_GetAbsoluteTimerIRQStatus shall raise the development error

86 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

**[SWS\_Fr\_00340]**⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetVersionInfo shall check whether the parameter VersioninfoPtr is a NULL pointer (NULL\_PTR). If VersioninfoPtr is a NULL pointer, then the function Fr\_GetVersionInfo shall raise the development error FR\_E\_PARAM\_POINTER and

Fr\_GetAbsoluteTimerIRQStatus shall raise the development error

**[SWS\_Fr\_00330]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_GetAbsoluteTimerIRQStatus shall check whether the parameter Fr\_IRQStatusPtr is a NULL pointer (NULL\_PTR). If Fr\_IRQStatusPtr is a NULL pointer, then the function Fr\_GetAbsoluteTimerIRQStatus shall raise the

FR\_E\_INV\_TIMER\_IDX. ⌋ ()

**8.4.31 Fr\_GetVersionInfo**

*Service ID [hex]* 0x1b

*Parameters (in)* None

*(inout)* None

*Return value* None

*Available via* Fr.h

*Parameters (out)* Versioninfo

return. ⌋ (SRS\_BSW\_00411)

*Service Name* Fr\_ReadCCConfig

*Syntax* Std\_ReturnType Fr\_ReadCCConfig (

<span id="page-85-0"></span>**8.4.32 Fr\_ReadCCConfig**

**[SWS\_Fr\_00651]**⌈

Ptr

⌋(SRS\_BSW\_00407, SRS\_BSW\_00411)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* Fr\_GetVersionInfo

)

**[SWS\_Fr\_00070]**⌈

*Syntax*

*Parameters* 

development error FR\_E\_PARAM\_POINTER. ⌋ ()

void Fr\_GetVersionInfo (

Std\_VersionInfoType\* VersioninfoPtr

module.

*Description* Returns the version information of this module.

Pointer to where to store the version information of this

87 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

uint8 Fr\_CtrlIdx,

*Reentrancy* Non Reentrant for the same device

Fr\_ConfigParam

Fr\_ConfigParam

\*Fr\_ConfigParamValuePtr.

development error FR\_E\_INV\_CTRL\_IDX. ⌋ ()

)

Idx

*Sync/Async* Synchronous

*Service ID [hex]* 0x2e

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*Available via* Fr.h

2. Return E\_OK.

FR\_E\_INIT\_FAILED. ⌋ ()

*(in)*

*(out)*

⌋()

uint8 Fr\_ConfigParamIdx,

uint32\* Fr\_ConfigParamValuePtr

ValuePtr Address the output value is stored to.

controller out of the module's configuration.

The function Fr\_ReadCCConfig shall perform the following tasks: 1. Read the value of the configuration parameter requested by

DEM\_EVENT\_STATUS\_FAILED) and return E\_NOT\_OK. ⌋ ()

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

*Description* Reads a FlexRay protocol configuration parameter for a particular FlexRay

Fr\_ConfigParamIdx from the configuration and write it to output parameter

<span id="page-86-0"></span>**[SWS\_Fr\_00652]** ⌈ If the function Fr\_ReadCCConfig is able to and detects a hardware error while performing the requested functionality, then it shall call Dem\_SetEventStatus (FR\_E\_CTRL\_TESTRESULT,

**[SWS\_Fr\_00653]** ⌈ If development error detection for the Fr module is enabled, and if the function Fr\_ReadCCConfig is called before the successful initialization of Fr, then the function Fr\_ReadCCConfig shall raise the development error

**[SWS\_Fr\_00654]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_ReadCCConfig shall check the validity of the parameter Fr\_CtrlIdx. If Fr\_CtrlIdx is invalid, then the function Fr\_ReadCCConfig shall raise the

Fr\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

macros FR\_CIDX\_<config\_parameter\_name>.

E\_NOT\_OK: API call aborted due to errors.

Index that identifies the configuration parameter to read. See

88 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

<sup>12</sup> Valid values are listed in chapter [8.2.1](#page-29-3) [Configuration parameter index macros](#page-29-3) and and in

**[SWS\_Fr\_00655]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_ReadCCConfig shall check the validity of the parameter Fr\_ConfigParamIdx. If Fr\_ConfigParamIdxIdx is invalid<sup>12</sup>, then the function Fr\_ReadCCConfig shall raise the development error FR\_E\_INV\_CONFIG\_IDX. ⌋ ()

**[SWS\_Fr\_00656]** ⌈ If development error detection for the Fr module is enabled, then the function Fr\_ReadCCConfig shall check whether the parameter Fr\_ConfigParamValuePtr is a NULL pointer (NULL\_PTR). If Fr\_ConfigParamValuePtr is a NULL pointer, then the function Fr\_ReadCCConfig shall raise the development

Configuration parameters values are specified as integer, float, enumeration or boolean. In order to map those values to the output parameter of type uint32, the

**[SWS\_Fr\_00659]** ⌈ *floats* (units of seconds) are converted to units of

nanoseconds (with nanosecond granularity) and converted to uint32. ⌋ () **[SWS\_Fr\_00661]** ⌈ *booleans* shall output 1 for true and 0 for false. ⌋ ()

For configuration parameters specified as enumeration type, the following mappings

FR\_CIDX\_PSAMPLESPERMICROTICK (FrPSamplesPerMicrotick) then the value stored at Fr\_ConfigParamValuePtr shall be interpreted as the following literals

FR\_CIDX\_PWAKEUPCHANNEL (FrPWakeupChannel) then the value stored at

following generic rules for conversion shall be applied for integer and float:

**[SWS\_Fr\_00658]**⌈ *integers* are mapped 1 to 1. ⌋ ()

**[SWS\_Fr\_00662]** ⌈ If parameter Fr\_ConfigParamIdx is set to FR\_CIDX\_PCHANNELS (FrPChannels) then the value stored at Fr\_ConfigParamValuePtr shall be interpreted as the following literals

**[SWS\_Fr\_00663]** ⌈ If parameter Fr\_ConfigParamIdx is set to

**[SWS\_Fr\_00664]** ⌈ If parameter Fr\_ConfigParamIdx is set to

Fr\_ConfigParamValuePtr shall be interpreted as the following literals

error FR\_E\_PARAM\_POINTER. ⌋ ()

shall be applied:

⌋ ()

⌋ ()

⌋ ()

0 FR\_CHANNEL\_A 1 FR\_CHANNEL\_B 2 FR\_CHANNEL\_AB

0 N1SAMPLES 1 N2SAMPLES 2 N4SAMPLES

0 FR\_CHANNEL\_A 1 FR\_CHANNEL\_B

requirements FR662, FR663, FR664, FR665, FR666.

89 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

Det\_Report- Det.h Service to report runtime errors. If a callout has been configured then

Called by SW-Cs or BSW modules to report monitor status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely

This chapter defines all interfaces that are required to fulfill the core functionality of

**[SWS\_Fr\_00665]** ⌈ If parameter Fr\_ConfigParamIdx is set to FR\_CIDX\_PDMICROTICK (FrPdMicrotick) then the value stored at Fr\_ConfigParamValuePtr shall be interpreted as the following literals

**[SWS\_Fr\_00666]** ⌈ If parameter Fr\_ConfigParamIdx is set to

FR\_CIDX\_GDSAMPLECLOCKPERIOD (FrIfGdSampleClockPeriod) then the value

The FlexRay driver, which is executed in the context of the FlexRay Interface has no

In this chapter, all interfaces required from other modules are listed.

ignore the return value.

*File Description*

stored at Fr\_ConfigParamValuePtr shall be interpreted as the following literals

0 T12\_5NS 1 T25NS 2 T50NS 3 T100NS 4 T200NS

0 T12\_5NS 1 T25NS 2 T50NS

<span id="page-88-0"></span>**8.5 Call-back notifications**

<span id="page-88-1"></span>**8.6 Scheduled functions**

<span id="page-88-2"></span>**8.7 Expected Interfaces**

**8.7.1 Mandatory Interfaces**

the module.

Dem\_Set-

**[SWS\_Fr\_00390]**⌈

*API Function Header* 

EventStatus Dem.h

function to be scheduled.

The FlexRay driver does not call any callbacks.

⌋ ()

⌋ ()

90 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

RuntimeError this callout shall be called.

*API Function Header File Description*

SchM\_Enter\_Fr <none> --

SchM\_Exit\_Fr <none> --

This chapter defines all interfaces that are required to fulfill an optional functionality of

Further optional interfaces might be accessed in case the Fr uses other modules for

Det\_ReportError Det.h Service to report development errors.

There are no configurable interfaces related to the FlexRay driver.

**8.7.2 Optional Interfaces**

accessing the CC hardware.

**8.7.3 Configurable interfaces**

⌋()

⌋()

the module.

**[SWS\_Fr\_00391]**⌈

91 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

<span id="page-90-0"></span>**9 Sequence diagrams**

Interface.

The usage of the driver is depicted in the Sequence diagrams of the FlexRay

92 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter 10.1 describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

Chapter 10.3 specifies published information of the module FlexRay Driver.

For details refer to the chapter 10.1 "Introduction to configuration specification" in

[[**SWS\_Fr\_00670**] ⌈ The Flexray Driver module shall reject configurations with

partition mappings which are not supported by the implementation.

<span id="page-91-0"></span>**10 Configuration specification**

<span id="page-91-1"></span>**10.1How to read this chapter**

comprehension.

FlexRay Driver.

*SWS\_BSWGeneral.*

⌋ ()

93 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Link time* --

<span id="page-92-0"></span>**10.2Containers and configuration parameters**

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_Fr\_00456 :** 

*SWS Item* **ECUC\_Fr\_00392 :** 

*SWS Item* **ECUC\_Fr\_00001 :**  *Name* FrCtrlTestCount *Parent Container* FrGeneral

*Type* EcucIntegerParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

true: detection and notification is enabled.

false: detection and notification is disabled.

*Container Name* FrGeneral

*Parent Container* Fr

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 255 *Default value* 1 *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FrGeneral

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*SWS Item* **ECUC\_Fr\_00393 :**  *Name* FrDevErrorDetect

*Type* EcucBooleanParamDef

*Module Name Fr*

*Included Containers* 

**10.2.2 FrGeneral**

*Post-Build Variant Support* true

**10.2.1 Fr**

The following chapters summarize all configuration parameters.

*Module Description* Configuration of the Fr (FlexRay driver) module.

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

FrGeneral 1 General configuration (parameters) of the FlexRay Driver module.

*Description* General configuration (parameters) of the FlexRay Driver module.

*Description* Maxmimum number of iterations the FlexRay controller hardware test is performed during controller initialization.

FrMultipleConfiguration 1 This container contains the configuration parameters and sub

containers of the AUTOSAR Fr module.

94 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Description* Determines the maximum number of communication controllers that the

*Post-build time* --

*Link time* -- *Post-build time* --

*Description* Enables or disables reporting of actual cycle and slot ID by

*Link time* -- *Post-build time* --

present it shall have the Id 0.

*Link time* -- *Post-build time* --

*Description* Specifies the InstanceId of this module instance. If only one instance is

Fr\_TransmitTxLPdu, Fr\_ReceiveRxLPdu, and Fr\_CheckTxLPduStatus.

*Description* Enables or disabled API function Fr\_DisableLPdu.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

driver supports.

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Parent Container* FrGeneral

*Scope / Dependency* scope: local

*Parent Container* FrGeneral

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* FrIndex *Parent Container* FrGeneral

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FrGeneral

*Range* 1 .. 256 *Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*SWS Item* **ECUC\_Fr\_00394 :**  *Name* FrNumCtrlSupported

*Type* EcucIntegerParamDef

*Multiplicity* 1

*SWS Item* **ECUC\_Fr\_00439 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Fr\_00459 :** 

*Name* FrExtendedLPduReporting

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Fr\_00455 :**  *Name* FrDisableLPduSupport

*Type* EcucBooleanParamDef

95 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Description* If stringent check is enabled (true), received frames are accepted only if

the received payload length matches the configured payload length.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

slot status error occurred.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* If stringent check is enabled (true), received frames are accepted only if no

*Description* Enables or disables API function Fr\_PrepareLPdu.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enables or disabled API function Fr\_ReconfigLPdu.

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: local

*Parent Container* FrGeneral

*Scope / Dependency* scope: local

*Parent Container* FrGeneral

*Scope / Dependency* scope: local

*Parent Container* FrGeneral

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FrGeneral

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*SWS Item* **ECUC\_Fr\_00016 :** 

*Name* FrRxStringentLengthCheck

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Fr\_00002 :**  *Name* FrRxStringentCheck

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Fr\_00454 :**  *Name* FrReconfigLPduSupport

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_Fr\_00453 :**  *Name* FrPrepareLPduSupport

*Type* EcucBooleanParamDef

96 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FrGeneral

*Multiplicity* 0..\*

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Fr\_00083 :**  *Container Name* FrController

*SWS Item* **ECUC\_Fr\_00400 :** 

*Name* FrCtrlIdx *Parent Container* FrController

*Range* 0 .. 255

*Parent Container* FrMultipleConfiguration

*Description* Configuration of the individual controller.

*Description* Determines index of CC within Fr.

*Post-Build Variant* 

*No Included Containers* 

(see FrEcucPartitionRef)

*Configuration Parameters* 

*Multiplicity* 1

**10.2.3 FrController**

*Class* 

*SWS Item* **ECUC\_Fr\_00457 :**  *Name* FrEcucPartitionRef

*Type* Reference to [ EcucPartition ]

*SWS Item* **ECUC\_Fr\_00396 :**  *Name* FrVersionInfoApi *Parent Container* FrGeneral

*Type* EcucBooleanParamDef

*Description* Enables/disables the existence of the Fr\_GetVersionInfo API.

*Link time* -- *Post-build time* --

*Description* Maps the Flexray driver to zero or multiple ECUC partitions to make the

an independent instance in each of the partitions.

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

[**SWS\_Fr\_CONSTR\_001**] The module will operate as an independent instance in each of the partitions, means the called API will only target the partition it is called in.

*Value Configuration Class Pre-compile time* X All Variants

modules API available in this partition. The Flexray driver will operate as

*Value Configuration Class Pre-compile time* X All Variants

97 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Range* 0 .. 31 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fr\_00404 :**  *Name* FrPChannels *Parent Container* FrController

*Type* EcucEnumerationParamDef

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Scope / Dependency* scope: local

*Parent Container* FrController

*Scope / Dependency* scope: local

*Parent Container* FrController

*SWS Item* **ECUC\_Fr\_00403 :**  *Name* FrPAllowPassiveToActive

*Type* EcucIntegerParamDef

active

*Description* Channels to which the node is connected.

*SWS Item* **ECUC\_Fr\_00402 :**  *Name* FrPAllowHaltDueToClock

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

still be possible)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

Implementation Type: Fr\_ChannelType

*Range* FR\_CHANNEL\_A Cluster uses channel A

*Link time* --

*Description* Number of consecutive even/odd cycle pairs that must have valid clock

*Description* Boolean flag that controls the transition to the POC:halt state due to a

clock synchronization errors. If set to true, the CC is allowed to transition to POC:halt. If set to false, the CC will not transition to the POC:halt state but will enter or remain in the POC:normal passive state (self healing would

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

FR\_CHANNEL\_AB Cluster uses channel A and B FR\_CHANNEL\_B Cluster uses channel B

*Pre-compile time* X VARIANT-PRE-COMPILE

correction terms before the CC will be allowed to transition from the POC:normal passive state to POC:normal active state. If set to zero, the CC is not allowed to transition from POC:normal passive to POC:normal

98 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Class Post-build time* X VARIANT-POST-BUILD

*Description* Local cluster drift damping factor used for rate correction [Microticks].

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

during integration [Microticks].

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Value used by the receiver to calculate the difference between primary

Upper limit 136 for FlexRay Protocol 3.0 compliance.

*Post-build time* X VARIANT-POST-BUILD

*Description* Expanded range of measured clock deviation allowed for startup frames

Remark: Upper limit 10 for FlexRay Protocol 3.0 compliance.

*Post-build time* X VARIANT-POST-BUILD

Remark: Upper limit 1875 for FlexRay Protocol 2.1 Rev A compliance.

Remark: Lower limit 29 for FlexRay Protocol 3.0 compliance.

*Post-build time* X VARIANT-POST-BUILD

time reference point and secondary time reference point [Microticks]. Remark: Lower limit 14 for FlexRay Protocol 2.1 Rev. A compliance.

scope: local

*SWS Item* **ECUC\_Fr\_00405 :**  *Name* FrPClusterDriftDamping

*Type* EcucIntegerParamDef

*Parent Container* FrController

*Scope / Dependency* scope: local

*Parent Container* FrController

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* 12 .. 143

*Scope / Dependency* scope: local

*Parent Container* FrController

*SWS Item* **ECUC\_Fr\_00407 :**  *Name* FrPDelayCompensationA

*Range* 0 .. 2743

*Scope / Dependency* scope: local

*Parent Container* FrController

*SWS Item* **ECUC\_Fr\_00406 :**  *Name* FrPDecodingCorrection

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Fr\_00428 :** 

*Type* EcucIntegerParamDef

*Name* FrPdAcceptedStartupRange

*Multiplicity* 1

*Range* 0 .. 20 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* 

99 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Description* Value used to compensate for reception delays on the indicated channel.

*Description* Value used to compensate for reception delays on the indicated channel.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Value for the startup listen timeout and wakeup listen timeout. Although

be the same for all nodes in the cluster [Microticks].

*Multiplicity* 1

*Range* 0 .. 211 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* FrController

*Multiplicity* 1

*Range* 0 .. 211 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* FrController

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fr\_00431 :**  *Name* FrPdMicrotick *Parent Container* FrController

*Description* Duration of a microtick.

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*SWS Item* **ECUC\_Fr\_00429 :**  *Name* FrPdListenTimeout

*Type* EcucIntegerParamDef *Range* 1284 .. 2567692

*SWS Item* **ECUC\_Fr\_00408 :**  *Name* FrPDelayCompensationB

*Type* EcucIntegerParamDef

*Type* EcucIntegerParamDef

microticks in the range of 0.0125us to 0.05us [Microticks]. Remark: Lower limit 4 for FlexRay Protocol 3.0 compliance.

*Post-build time* X VARIANT-POST-BUILD

microticks in the range of 0.0125us to 0.05us [Microticks]. Remark: Lower limit 4 for FlexRay Protocol 3.0 compliance.

*Post-build time* X VARIANT-POST-BUILD

This covers assumed propagation delay up to cPropagationDelayMax for

This covers assumed propagation delay up to cPropagationDelayMax for

this is a node local parameter, the real time equivalent of this value should

Remark: Lower limit 1926 for FlexRay Protocol 3.0 compliance. Upper limit 1283846 for FlexRay Protocol 2.1 Rev. A compliance.

*Post-build time* X VARIANT-POST-BUILD

Remark: Allowed range T12\_5NS, T25NS, T50NS for FlexRay Protocol 3.0

Remark: Upper limit 200 for FlexRay Protocol 2.1 Rev A compliance.

Remark: Upper limit 200 for FlexRay Protocol 2.1 Rev A compliance.

100 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Description* ID of the key slot, i.e., the slot used to transmit the startup frame, sync

compliance.

scope: local

*SWS Item* **ECUC\_Fr\_00448 :**  *Name* FrPExternalSync *Parent Container* FrController

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* FrController

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fr\_00411 :**  *Name* FrPKeySlotId *Parent Container* FrController

*SWS Item* **ECUC\_Fr\_00447 :**  *Name* FrPFallBackInternal

*Type* EcucBooleanParamDef

*Range* T100NS 100 ns

set to 'true'.

T12\_5NS 12.5 ns T200NS 200 ns T25NS 25 ns T50NS 50 ns

*Link time* --

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

time gateway sink in an TT-E cluster) or locally synchronized.

*Post-build time* X VARIANT-POST-BUILD

(FrPFallBackInternal = true) or will instead go to POC:ready

*Post-build time* X VARIANT-POST-BUILD

Remarks: Set to 'false' for FlexRay Protocol 2.1 Rev. A compliance.

frame, or designated key slot frame. If this parameter is set to zero the

If FrPExternalSync is set to 'true' then FrPTwoKeySlotMode must also be

operation when synchronization with the time gateway source node is lost

Remarks: Set to 'false' for FlexRay Protocol 2.1 Rev. A compliance.

*Description* Flag indicating whether the node is externally synchronized (operating as

*Description* Flag indicating whether a time gateway sink node will switch to local clock

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

(FrPFallBackInternal =false).

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

node does not have a key slot.

*Type* EcucEnumerationParamDef

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

For Fr3.0: if the value is not provided in System Description it shall be

For Fr2.1: if the value is not provided in System Description it is driver

Remarks: This parameter maps to FlexRay Protocol 2.1 Rev. A parameter

If FrPKeySlotUsedForStartup is set to true then FrPKeySlotUsedForSync must also be set to true. If FrPTwoKeySlotMode is set to true then both FrPKeySlotUsedForSync and FrPKeySlotUsedForStartup must also be set

If FrPKeySlotUsedForStartup is set to true then FrPKeySlotUsedForSync must also be set to true. If FrPTwoKeySlotMode is set to true then both FrPKeySlotUsedForSync and FrPKeySlotUsedForStartup must also be set

implementation specific which value to configure.

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Flag indicating whether or not the node shall enter key slot only mode

configured to 0.

following startup.

pSingleSlotEnabled.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Flag indicating whether the key slot is used to transmit a startup frame.

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Range* 0 .. 1023

*Scope / Dependency* scope: local

*Parent Container* FrController

*Scope / Dependency* scope: local

*Parent Container* FrController

*Scope / Dependency* scope: local

*Parent Container* FrController

*SWS Item* **ECUC\_Fr\_00413 :**  *Name* FrPKeySlotUsedForSync

*SWS Item* **ECUC\_Fr\_00412 :** 

*Name* FrPKeySlotUsedForStartup

*Type* EcucBooleanParamDef

to true.

to true.

*SWS Item* **ECUC\_Fr\_00425 :**  *Name* FrPKeySlotOnlyEnabled

*Type* EcucBooleanParamDef

*Type* EcucIntegerParamDef

101 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Description* Flag indicating whether the key slot is used to transmit a sync frame.

102 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Integer number of macroticks between the static slot boundary and the

on the nominal macrotick duration [Macroticks].

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Integer number of macroticks between the static slot boundary and the

on the nominal macrotick duration [Macroticks].

dynamic segment.

*Description* Number of the last minislot in which a frame transmission can start in the

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

Remark: Upper limit 7980 for FlexRay Protocol 2.1 Rev A compliance.

following macrotick boundary of the secondary time reference point based

following macrotick boundary of the secondary time reference point based

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Range* 2 .. 68 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* FrController

*Multiplicity* 1

*Range* 2 .. 68 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fr\_00416 :**  *Name* FrPMacroInitialOffsetB

*Type* EcucIntegerParamDef

*Range* 0 .. 7988

*Scope / Dependency* scope: local

*Parent Container* FrController

*SWS Item* **ECUC\_Fr\_00415 :**  *Name* FrPMacroInitialOffsetA

*Type* EcucIntegerParamDef

*Scope / Dependency* scope: local

*Name* FrPLatestTx *Parent Container* FrController

*SWS Item* **ECUC\_Fr\_00414 :** 

*Type* EcucIntegerParamDef

103 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*SWS Item* **ECUC\_Fr\_00417 :**  *Name* FrPMicroInitialOffsetA

*Type* EcucIntegerParamDef

*Description* Number of microticks between the secondary time reference point

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Number of microticks between the secondary time reference point

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Nominal number of microticks in the communication cycle of the local

640000 for FlexRay Protocol 2.1 Rev A compliance.

*Post-build time* X VARIANT-POST-BUILD

from node to node [Microticks].

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

reference point.

time reference point.

and the macrotick boundary immediately following the secondary

to be set independently for each channel [Microticks].

*Post-build time* X VARIANT-POST-BUILD

to be set independently for each channel [Microticks].

*Post-build time* X VARIANT-POST-BUILD

node. If nodes have different microtick durations this number will differ

Remark: Lower limit 960 for FlexRay Protocol 3.0 compliance. Upper limit

and the macrotick boundary immediately following the secondary time

The parameter depends on FrPDelayCompensationB and therefore it has

The parameter depends on FrPDelayCompensationA and therefore it has

*Parent Container* FrController

*Multiplicity* 1

*Range* 0 .. 239 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* FrController

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* 0 .. 239 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fr\_00419 :**  *Name* FrPMicroPerCycle *Parent Container* FrController

*Type* EcucIntegerParamDef

*Range* 640 .. 1280000

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fr\_00444 :**  *Name* FrPNmVectorEarlyUpdate

*SWS Item* **ECUC\_Fr\_00418 :**  *Name* FrPMicroInitialOffsetB

*Type* EcucIntegerParamDef

104 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Parent Container* FrController

*Scope / Dependency* scope: local

*Parent Container* FrController

*Range* 13 .. 16082

*Scope / Dependency* scope: local

*Parent Container* FrController

*Range* 7 .. 15999

*Scope / Dependency* scope: local

*Parent Container* FrController

*SWS Item* **ECUC\_Fr\_00422 :** 

*Type* EcucIntegerParamDef

*Name* FrPPayloadLengthDynMax

*SWS Item* **ECUC\_Fr\_00450 :**  *Name* FrPOffsetCorrectionStart

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Fr\_00421 :**  *Name* FrPOffsetCorrectionOut

*Type* EcucIntegerParamDef

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Range* 0 .. 127

*Description* Flag indicating when the update of the Network Management Vector

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Start of the offset correction phase within the NIT, expressed as the

gOffsetCorrectionStart.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Maximum payload length for dynamic frames [16 bit words].

in the CHI shall take place. If FrPNmVectorEarlyUpdate is set to false, the update shall take place after the NIT. If FrPNmVectorEarlyUpdate is set to true, the update shall take place after the end of the static segment. Remarks: Set to 'false' for FlexRay Protocol 2.1 Rev. A compliance.

*Post-build time* X VARIANT-POST-BUILD

Remark: Lower limit 15 for FlexRay Protocol 3.0 compliance.

*Post-build time* X VARIANT-POST-BUILD

number of macroticks from the start of cycle [Macroticks].

*Post-build time* X VARIANT-POST-BUILD

Remark: This parameter maps to FlexRay Protocol 2.1 Rev. A parameter

Remark: Lower limit 9 for FlexRay Protocol 2.1 Rev A compliance.

Remark: Upper limit 15567 for FlexRay Protocol 2.1 Rev A compliance.

*Description* Magnitude of the maximum permissible offset correction value [Microticks].

105 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Description* ID of the second key slot, in which a second startup frame shall be sent

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* 2 .. 3846

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fr\_00424 :**  *Name* FrPSamplesPerMicrotick

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Fr\_00445 :**  *Name* FrPSecondKeySlotId

*Type* EcucIntegerParamDef

*Parent Container* FrController

*Multiplicity* 1

*Default value* --

*Range* 0 .. 1023

*Parent Container* FrController

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Scope / Dependency* scope: local

*Parent Container* FrController

*SWS Item* **ECUC\_Fr\_00423 :**  *Name* FrPRateCorrectionOut

*Type* EcucIntegerParamDef

compliance.

*Range* N1SAMPLES 1 sample

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Magnitude of the maximum permissible rate correction value and the

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Number of samples per microtick. Remark: Allowed range N1SAMPLES, N2SAMPLES for FlexRay Protocol 3.0 compliance.

> N2SAMPLES 2 samples N4SAMPLES 4 samples

*Link time* --

clocks for one communication cycle [Microticks].

pdMaxDrift. Lower limit 3 for FlexRay Protocol

*Post-build time* X VARIANT-POST-BUILD

maximum drift offset between two nodes operating with unsynchronized

3.0 compliance. Upper limit 1923 for FlexRay Protocol 2.1 Rev A

*Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

when operating as a coldstart node in a TT-L or TT-D cluster. If this parameter is set to zero the node does not have a second key slot. Remark: Set to 0 for FlexRay Protocol 2.1 Rev A compliance.

Remarks: This parameter maps to FlexRay Protocol 2.1 Rev. A parameter

106 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Number of repetitions of the wakeup symbol that are combined to form a

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* FrController

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fr\_00426 :**  *Name* FrPWakeupChannel

*Parent Container* FrController

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*SWS Item* **ECUC\_Fr\_00446 :**  *Name* FrPTwoKeySlotMode

*Type* EcucBooleanParamDef

FrPChannels.

scope: local

*SWS Item* **ECUC\_Fr\_00427 :**  *Name* FrPWakeupPattern

*Type* EcucIntegerParamDef

*Parent Container* FrController

*Multiplicity* 1

*Range* 0 .. 63 *Default value* -- *Post-Build Variant Value* true

*Range* FR\_CHANNEL\_A --

*Type* EcucEnumerationParamDef

L cluster.

*Description* Channel used by the node to send a wakeup pattern.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

FR\_CHANNEL\_B --

*Link time* --

*Post-build time* X VARIANT-POST-BUILD

to true then pTwoKeySlotMode must also be set to true.

*Post-build time* X VARIANT-POST-BUILD

FrPWakeupChannel must be selected from among the channels configured by

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

wakeup pattern when the node enters the POC:wakeup send state. Remark: Lower limit 2 for FlexRay Protocol 2.1 Rev A compliance.

*Post-build time* X VARIANT-POST-BUILD

Remark: Set to false for FlexRay Protocol 2.1 Rev A compliance.

If pTwoKeySlotMode is set to true then both pKeySlotUsedForSync and pKeySlotUsedForStartup must also be set to true. If pExternalSync is set

*Description* Flag indicating whether node operates as a coldstart node in a TT-E or TT-

107 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Description* Specifies the absolute timer configuration parameters of the Fr.

*Scope / Dependency* scope: local

*Parent Container* FrController

*Scope / Dependency* scope: ECU

FrControllerDemEventParameterRef

these ECUC partitions as well.

*SWS Item* **ECUC\_Fr\_00432 :**  *Container Name* FrAbsoluteTimer *Parent Container* FrController

**10.2.4 FrAbsoluteTimer**

*Configuration Parameters* 

FrFifo 0..\*

channel shall all reference the same ECUC partition.

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

s

*SWS Item* **ECUC\_Fr\_00458 :**  *Name* FrCtrlEcucPartitionRef

*Type* Reference to [ EcucPartition ]

*Description* Maps one single Flexray controller to zero or one ECUC partitions. The

*Pre-compile time* X All Variants

FrAbsoluteTimer 1..\* Specifies the absolute timer configuration parameters of the Fr.

references.

[**SWS\_Fr\_CONSTR\_002**] The ECUC partitions referenced by FrCtrlEcucPartitionRef

[**SWS\_Fr\_CONSTR\_003**] FrController and FrTrcvChannel of one communication

[**SWS\_Fr\_CONSTR\_004**] If FrEcucPartitionRef references one or more ECUC

partitions, FrCtrlEcucPartitionRef shall have a multiplicity of one and reference one of

shall be a subset of the ECUC partitions referenced by FrEcucPartitionRef.

Flexray driver is mapped to.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

0..1

*Value Configuration Class Pre-compile time* X All Variants

*Container Name Multiplicity Scope / Dependency* 

ECUC partition referenced is a subset of the ECUC partitions where the

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container

One First In First Out (FIFO) queued receive structure, defining the admittance criteria to the FIFO, and mandating the ability to admit messages into the FIFO

and can be extended by vendor-specific error

based on Message Id filtering criteria.

108 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*SWS Item* **ECUC\_Fr\_00433 :**  *Name* FrAbsTimerIdx *Parent Container* FrAbsoluteTimer

*Multiplicity* 1

*No Included Containers* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Container Name* FrFifo

*SWS Item* **ECUC\_Fr\_00009 :** 

*No Included Containers* 

**10.2.6 FrFifo**

*Post-Build Variant* 

*Class* 

*Description* 

*Range* 0 .. 254 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FrController

**10.2.5 FrControllerDemEventParameterRefs**

*Container Name* FrControllerDemEventParameterRefs

specific error references.

*Description* Reference to DEM event Id that is reported for FlexRay

event reporting happens.

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Type* Symbolic name reference to [ DemEventParameter ]

*SWS Item* **ECUC\_Fr\_00452 :** 

*SWS Item* **ECUC\_Fr\_00005 :** 

*Name* FR\_E\_CTRL\_TESTRESULT

*Parent Container* FrControllerDemEventParameterRefs

*Description* Contains the index of an absolute timer contained in Fr on a certain

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

controller hardware test failure. If this parameter is not configured, no

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

error occurs. The EventId is taken from the referenced

*Link time* -- *Post-build time* --

FlexRay CC.

*Value Configuration Class Pre-compile time* X All Variants

One First In First Out (FIFO) queued receive structure, defining the admittance criteria to the FIFO, and mandating the ability to admit messages into the FIFO based on Message Id filtering criteria.

*Description* Determines whether or not frames received in the dynamic segment that

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Range* FR\_CHANNEL\_A Frames received on channel A

*Link time* --

*Description* FIFO cycle counter acceptance criteria. Valid values are 1,2,4,5,8,10,16,20,32,40,50,64.

don't contain a message ID will be admitted into the FIFO.

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

FR\_CHANNEL\_AB Frames received on channel A and B FR\_CHANNEL\_B Frames received on channel B

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

109 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Parent Container* FrController

*SWS Item* **ECUC\_Fr\_00006 :** 

*Name* FrAdmitWithoutMessageId

*Type* EcucBooleanParamDef

*Description* 

*Configuration Parameters* 

*Parent Container* FrFifo

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Range* 0 .. 63 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fr\_00449 :** 

*Name* FrChannels *Parent Container* FrFifo

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Fr\_00007 :**  *Name* FrBaseCycle *Parent Container* FrFifo

*Type* EcucIntegerParamDef

*Description* FIFO channel admittance criteria.

scope: local

*SWS Item* **ECUC\_Fr\_00008 :**  *Name* FrCycleRepetition

*Parent Container* FrFifo

*Type* EcucEnumerationParamDef

*Description* FIFO cycle counter acceptance criteria.

Remark: Values 1,2,4,8,16,32,64 are valid only for FlexRay Protocol 2.1

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

Rev A compliance.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

contained in the FIFO.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* FIFO message identifier acceptance criteria (Mask filter).

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* FIFO message identifier acceptance criteria (Match filter).

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* FrFifoDepth configures the maximum number of rx-frames which can be

*Multiplicity* 1

*Range* 1 .. 64 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* FrFifoDepth *Parent Container* FrFifo

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* 1 .. 2048

*Scope / Dependency* scope: local

*Parent Container* FrFifo

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Parent Container* FrFifo

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Included Containers* 

*SWS Item* **ECUC\_Fr\_00012 :**  *Name* FrMsgIdMatch

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*SWS Item* **ECUC\_Fr\_00011 :**  *Name* FrMsgIdMask

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Fr\_00010 :** 

*Type* EcucIntegerParamDef

*Type* EcucIntegerParamDef

110 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

111 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

*Description* This container contains the configuration parameters and sub containers of

*Container Name Multiplicity Scope / Dependency* 

*Description* FIFO Frame Id range acceptance criteria.

*SWS Item* **ECUC\_Fr\_00013 :** 

*SWS Item* **ECUC\_Fr\_00014 :**  *Name* FrRangeMax *Parent Container* FrRange

*Type* EcucIntegerParamDef

*Container Name* FrRange *Parent Container* FrFifo

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*No Included Containers* 

*Range* 0 .. 2047

*Scope / Dependency* scope: local

*Name* FrRangeMin *Parent Container* FrRange

*Range* 0 .. 2047

*Scope / Dependency* scope: local

**10.2.8 FrMultipleConfiguration**

*Parent Container* Fr

*Configuration Parameters* 

*Included Containers* 

*SWS Item* **ECUC\_Fr\_00397 :**  *Container Name* FrMultipleConfiguration

*SWS Item* **ECUC\_Fr\_00015 :** 

*Type* EcucIntegerParamDef

**10.2.7 FrRange**

FrRange 1..\* FIFO Frame Id range acceptance criteria.

*Description* Last FrameId of this range that will be accepted by the FIFO.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* First FrameId of this range that will be accepted by the FIFO.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

the AUTOSAR Fr module.

FrController 1..\* Container to hold multiple configuration sets.

*Container Name Multiplicity Scope / Dependency* 

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

112 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

<span id="page-111-0"></span>**10.3Published Information**

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

113 of 113 Document ID 26: AUTOSAR\_SWS\_FlexRayDriver - AUTOSAR confidential -

<span id="page-112-0"></span>**11 Not applicable requirements**

[SWS\_Fr\_00602]⌈ These requirements are not applicable to this specification.⌋ ( SRS\_BSW\_00306, SRS\_BSW\_00312, SRS\_BSW\_00314, SRS\_BSW\_00325, SRS\_BSW\_00327, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00333, SRS\_BSW\_00335, SRS\_BSW\_00341, SRS\_BSW\_00343, SRS\_BSW\_00344, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00371, SRS\_BSW\_00373, SRS\_BSW\_00375, SRS\_BSW\_00377, SRS\_BSW\_00386, SRS\_BSW\_00410, SRS\_BSW\_00415, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00437, SRS\_BSW\_00439, SRS\_BSW\_00440, SRS\_BSW\_00447, SRS\_BSW\_00449, SRS\_BSW\_00450, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00168,

SRS\_BSW\_00170, SRS\_BSW\_00172, SRS\_Fr\_05000, SRS\_Fr\_05001,

SRS\_Fr\_05002, SRS\_Fr\_05033, SRS\_Fr\_05053, SRS\_Fr\_05052)