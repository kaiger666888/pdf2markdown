Clarification on handling of dynamic length LSdus

 Added bus mirroring support Changed behavior for TxConflict

Final to published

Minor corrections

requirements

Several bug fixes

 Minor corrections Editorial changes

Minor corrections

Editorial Changes

 Minor corrections Editorial changes

documentation

Support for

Errors

Runtime error rollout

 New feature to get the "TxConflictState"

Changed Document Status from

 UL\_TxConfirmation replaced with UL\_TriggerTransmit in affected

 Introduce reliable TxConfirmation Unused bit handling reworked

GlobalTimeSynchronization added

Added Chapter for Production

Removed chapter(s) on change

1 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

**Document Title** Specification of FlexRay

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

**Document Identification No** 27

Interface

**Document Change History**

Traceability requirements added

communication operations

 Configuration parameter "FrIfByteOrder" added

Added support for FlexRay 3.0

Added functionalities to get

communications bus

Legal disclaimer revised

Legal disclaimer revised

Correction of Figure 5.1

hardware (CCs and transceivers)

detailed (error) information of the

Added support for single/key-slot

Added "cancel transmission"

 API "FrIf\_GetCycleLength" added API "FrIf\_ReadCCConfig" added

FrIf\_EnableTransceiverWakeup / FrIf\_DisableTransceiverWakeup

 Several Bug fixes Editorial Changes

APIs

removed

mode

support

Added User-defined

2 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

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

2008-02-01 3.0.2 AUTOSAR

Simplification of the FlexRay

SWS FlexRay State Manager Cluster-based APIs were removed due to the introduced AUTOSAR SWS FlexRay State Manager The FlexRay Interface does not initialize any other modules any more due to the introduction of the "flat initialization" for AUTOSAR

release 3.0Document meta

Small layout adaptations made

"Revision Information" added

information extended

 "Advice for users" revised Legal disclaimer added

Release Notes added

Second Release

Initial Release

Interface State Machine due to the introduction of the new AUTOSAR

3 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

4 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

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

8 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

11 Not applicable requirements [........................................................................](#page-175-0) 176

9 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

<span id="page-8-0"></span>**1 Introduction and Functional Overview**

AUTOSAR Basic Software module "FlexRay Interface".

Interface:

communication system.

hardware-specific Driver modules.

This specification specifies the functionality, API and the configuration of the

In the AUTOSAR Layered Software Architecture Layered Software Architecture, the FlexRay Interface belongs to the *ECU Abstraction Layer*, or more precisely, to the *Communication Hardware Abstraction*. This indicates the main task of the FlexRay

Provide to upper layers an abstract interface to the FlexRay Communication System. At least as far as data transmission (i.e. data sending and reception) is concerned, this interface shall be uniform for all bus systems in Autosar (FlexRay, CAN, LIN). Thus, the upper layer (Communication Services like PDU Router, Transport Protocol, and Network Management and others) may access all underlying bus systems for data transmission in a uniform manner. The configuration of the FlexRay Interface however is bus-specific, since it takes into account the specific features of the

The FlexRay Interface does not directly access the FlexRay hardware (FlexRay Communication Controller and FlexRay Transceiver), but by means of one or more

In order to access the FlexRay Communication Controller(s), the FlexRay Interface uses one or multiple FlexRay Driver modules, which abstract the specific features

Likewise, in order to access the FlexRay Transceiver(s), the FlexRay Interface shall use one or multiple FlexRay Transceiver Driver module(s), which abstract the specific

Therefore, the FlexRay Interface executable code (however, not the configuration used during runtime) shall be completely independent of the FlexRay Communication

Note: The FlexRay Interface is specified in a way that allows for object code delivery of the code module, following the "one-fits-all" principle, i.e. the entire configuration of the FlexRay Interface can be carried out without modifying any source code. Thus, the configuration of the FlexRay Interface can be carried out largely without detailed

The FlexRay Interface provides to upper layer AUTOSAR [BSW](#page-10-2) modules the

and interfaces [\(CHI\)](#page-10-1) of the respective FlexRay Communication Controller(s).

features and interfaces of the respective FlexRay Transceiver(s)

Controller(s) and the FlexRay Transceiver(s).

data transmission (sending and reception)

FlexRay specific functions (e.g. send wake-up pattern)

knowledge of the underlying hardware.

start/halt/abort communication

following groups of functions:

 set operation mode get status information various timer functions

initialization

10 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

<span id="page-9-0"></span>**2 Information about this Document**

AUTOSAR Com (I-PDU) via the PDU-Router, or

AUTOSAR FlexRay TP (N-PDU), or

mentioned. They are being used as follows:

Driver, respectively.

implementation-specific.

In general, the FlexRay Interface has no knowledge of the origin of a PDU passed to

In addition to the above-mentioned AUTOSAR BSW modules, the FrIf shall, with the

functionality described within the specification in hand, also support other non-AUTOSAR upper layer software modules (Complex Drivers), provided that these modules interact with the FrIf in the same manner as the upper layer AUTOSAR

Throughout this document, several scenarios for changing configuration data are

Interface, since the code generation depends on this setting.

Everything not explicitly mentioned in this document, should be considered as

*before* the first execution of the FlexRay Interface code.

"**pre compile time**" = carried out *before* compiling the code of the FlexRay

<span id="page-9-2"></span> "**at system configuration time**" = static configuration parameters stored in the FlexRay Interface; may be defined *after* compilation of the code of the FlexRay Interface ("**link time**" or "**post build time**"), but have to be defined

 "**during runtime**" = dynamically switching (in *[POC:](#page-10-3)normal active* state of the FlexRay [CC,](#page-10-4) if supported) between different configuration parameter sets stored in the static configuration of the FlexRay Interface, or the FlexRay

Therefore, throughout this document, the term "PDU" is being used for PDUs

<span id="page-9-1"></span>**2.1 General Hints**

it in an API service call.

originating from or sent to:

AUTOSAR XCP

BSW modules.

AUTOSAR FlexRay NM

11 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

<span id="page-10-0"></span>**2.2 Acronyms and Abbreviations**

<span id="page-10-2"></span>BSW (AUTOSAR) Basic Software CAS Collision Avoidance Symbol

<span id="page-10-7"></span>ISR Interrupt Service Routine

<span id="page-10-3"></span>POC Protocol Operation Control WUDOP Wake-Up During Operation

WUP Wake-Up Pattern WUS Wake-Up Symbol

Abbreviation: Description:

N/A not applicable

i.e. [lat.] id est = [eng.] that is

e.g. [lat.] exempli gratia = [eng.] for example

MCG Module Configuration Generator

PduR PDU Router (AUTOSAR BSW module)

<span id="page-10-4"></span>CC (FlexRay) Communication Controller

<span id="page-10-5"></span><span id="page-10-1"></span>CHI Controller Host Interface of a FlexRay [CC](#page-10-4) COM Communication (AUTOSAR BSW module)

ComM Communication Manager (AUTOSAR BSW module) DEM Diagnostic Event Manager (AUTOSAR BSW module)

FrTp FlexRay Transport Layer (AUTOSAR BSW module)

FrNm FlexRay Network Management (AUTOSAR BSW module)

<span id="page-10-6"></span>System Designer The person responsible for the configuration of all system

parameters that do not influence the **executable code** itself (i.e. the sequence of instructions executed during runtime), but the **data** used to **configure** *which operations* this executable code

performs on *which data* and at *which points in time*.

DET Default Error Tracer (AUTOSAR BSW module) FrIf FlexRay Interface (AUTOSAR BSW module)

Acronym: Description:

CDD Complex Driver

The following acronyms and abbreviations are used throughout this document:

12 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

<span id="page-11-0"></span>**3 Related Documentation**

<span id="page-11-1"></span>**3.1 Input Documents**

[1] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList.pdf

<span id="page-11-2"></span>[2] Layered Software Architecture

AUTOSAR\_SRS\_BSWGeneral.pdf

[6] Requirements on FlexRay AUTOSAR\_SRS\_FlexRay.pdf

[7] Specification of FlexRay Driver AUTOSAR\_SWS\_FlexRay.pdf

[12] Specification of PDU Router AUTOSAR\_SWS\_PDURouter

[13] Specification of [BSW](#page-10-2) Scheduler AUTOSAR\_SWS\_BSW\_Scheduler

AUTOSAR\_TPS\_ECUConfiguration

[14] Specification of ECU Configuration

[15] Specification of Memory Mapping AUTOSAR\_SWS\_MemoryMapping

[8] Specification of FlexRay State Manager AUTOSAR\_SWS\_FlexRayStateManager.pdf

[9] Specification of FlexRay Transceiver Driver AUTOSAR\_SWS\_FlexRayTransceiverDriver.pdf

[10] Specification of FlexRay Transport Layer AUTOSAR\_SWS\_FlexRayTransportLayer.pdf

[11] Specification of FlexRay Network Management AUTOSAR\_SWS\_FlexRayNetworkManagement.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules

[4] Input for API Specification of AUTOSAR COM Stack

[5] Specification of Communication Stack Types AUTOSAR\_SWS\_CommunicationStackTypes.pdf

13 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

<span id="page-12-2"></span>[16] General Specification of Basic Software Modules

BSW General), which is also valid for FlexRay Interface.

required specification for FlexRay Interface.

<span id="page-12-3"></span>[17] FlexRay Communications System Protocol Specification Version 2.1

[18] FlexRay Communications System Electrical Physical Layer Specification

[19] FlexRay Communications System Protocol Specification Version 3.0

[20] Flexray Communications System Electrical Physical Layer Specification 3.0

AUTOSAR provides a General Specification on Basic Software modules [\[16\]](#page-12-2) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-12-0"></span>**3.2 Related Standards and Norms**

Version 2.1 Revision A

<span id="page-12-1"></span>**3.3 Related specification**

Revision A

14 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

For 3.0 FlexRay Hardware, the Cycle Counter Filtering shall be possible as described

<span id="page-13-0"></span>**4 Constraints and Assumptions**

The FlexRay [BSW](#page-10-2) modules are only able to handle a single thread of execution per Cluster. The execution for a particular Cluster must not be pre-empted by itself for the same Cluster. The same applies to the execution of the [FlexRay Job List](#page-35-0) 

It is not possible to transmit signals, PDUs, and/or L-SDUs, which exceed the available buffer size of the used FlexRay [CC](#page-10-4) during normal operation. Longer signals, PDUs, and/or L-SDUs have to be transmitted using the FlexRay Transport

Note: The FlexRay Interface does not make any PDU payload-dependent routing

transmit/receive buffers to support the Cycle Counter Filter Criterion / (Support of

be able to control a FlexRay [CC,](#page-10-4) this [CC](#page-10-4) must allow for configuring its

For 2.1 FlexRay Hardware, the following Cycle Counter Filtering is possible

Note: In order for the AUTOSAR FlexRay [BSW](#page-10-2) (FrIf and FlexRay Driver) modules to

<span id="page-13-1"></span>**4.1 Limitations**

[Execution Function.](#page-35-0)

Slot/Cycle Muliplexing)

**B** < **2R**

in [19]

**Cycle Number = (B + n \* 2R)mod64**

Variable **n** = 0 … 63

Base Cycle **B** [0 … 63]

with **exactly one tuple** of values for **B** and **2R**, where:

Cycle Repetition **2R** ; R [0 … 6]

Protocol.

decisions.

15 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

<span id="page-14-0"></span>**4.2 Applicability to Car Domains**

several ECUs within a car.

The [FlexRay BSW Stack](#page-21-1) can be used wherever high data rates and fault tolerant communication (in conjunction with AUTOSAR [COM\)](#page-10-5) are required. Of course, it can

also be used for less-demanding use cases, i.e. for low data rates or non-faulttolerant communication. Furthermore, it enables the synchronized operation of

16 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

<span id="page-15-0"></span>**5 Dependencies to Other Modules**

**[SWS\_FrIf\_05099]** ⌈There is one dedicated [FlexRay Job List Execution Function](#page-35-0) for

**[SWS\_FrIf\_05100]** ⌈The FlexRay Interface module shall execute the Flexray Job List

Note: It is up to the implementer whether the FlexRay Job List Execution Functions

**[SWS\_FrIf\_05050]** ⌈The calling of the [FlexRay Job List Execution Function](#page-35-0) by the FlexRay Interface module synchronously to the FlexRay Global Time shall ensure that both the indication (to an upper layer [BSW](#page-10-2) module) of received data and the request (to an upper layer [BSW](#page-10-2) module) for data to be sent occur synchronously to

<span id="page-15-4"></span>**[SWS\_FrIf\_05148]** ⌈The FlexRay Interface module shall ensure data consistency in

Rationale for [SWS\\_FrIf\\_05148:](#page-15-4) If the respective upper layer [BSW](#page-10-2) module does not

The FrIf module declares and calls some callback functions of the PDU-Router in

operate synchronously to the FlexRay Global Time, these occurrences are

<span id="page-15-1"></span>**5.1 AUTOSAR Operating System**

each FlexRay Cluster. ⌋ ()

Execution Function. ⌋ ()

its buffers. ⌋ ()

<span id="page-15-2"></span>run in a task context or in an ISR.

the FlexRay Global Time. ⌋ (SRS\_Fr\_05000)

<span id="page-15-3"></span>**5.3 AUTOSAR PDU-Router**

**5.2 All Upper Layer AUTOSAR BSW Modules**

asynchronous to the code execution of this [BSW](#page-10-2) module.

order to confirm transmission and notify reception of PDUs.

17 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

The FrIf module has a tight relation to the FlexRay Transceiver Driver since calls of API services of the FlexRay Transceiver Driver are also routed through the FrIf module in order to abstract the communication hardware specific information (e.g.

<span id="page-16-0"></span>**5.4 AUTOSAR FlexRay Network Management**

**5.5 AUTOSAR FlexRay Transport Protocol**

<span id="page-16-2"></span>**5.6 AUTOSAR Bus Mirroring**

**5.7 AUTOSAR FlexRay Driver**

<span id="page-16-3"></span>the FrIf module to acquire the network state.

The FrIf module declares and calls some callback functions of the FlexRay Network

The FrIf module declares and calls some callback functions of the FlexRay Transport

The FrIf module calls a callback function of the Bus Mirroring module in order to report received and transmitted frames, which in turn calls some service functions of

The FrIf module has a tight relation to the FlexRay Driver since many of the FlexRayrelated services offered by the FrIf module to upper layer [BSW](#page-10-2) modules are actually carried out by the FlexRay Driver [BSW](#page-10-2) module. For those services, the FrIf module

information (e.g. the topology of the FlexRay Communication System) and then calls

mainly performs only an abstraction of the communication hardware specific

The FlexRay Driver module has to be the only BSW module which has to run

the respective FlexRay Driver with the appropriate parameters.

<span id="page-16-4"></span>necessarily synchronous to the FlexRay Interface.

**5.8 AUTOSAR FlexRay Transceiver Driver**

the topology of the FlexRay Communication System).

<span id="page-16-1"></span>Management in order to confirm transmission and notify reception of PDUs.

Protocol in order to confirm transmission and notify reception of PDUs.

18 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

Please refer to the chapter 5.1.7 Header file structure in "SWS\_BSWGeneral" [16].

**[SWS\_FrIf\_05087]** ⌈The FrIf module source code file(s) shall include *SchM\_FrIf.h* if data consistency mechanisms of the BSW scheduler are required as described in

**[SWS\_FrIf\_05090]** ⌈The header file *FrIf.h* shall contain a software and specification

**[SWS\_FrIf\_05095]** ⌈ *Mirror.h* contains the declaration of the API service the Bus Mirroring module offers to the FlexRay Interface. This header is only included if Bus

Mirroring is enabled (see FrIfBusMirroringSupport).⌋ (SRS\_BSW\_00004)

<span id="page-17-0"></span>**5.9 File Structure**

[13]. ⌋ ()

<span id="page-17-1"></span>**5.9.1 Header File Structure**

version number. ⌋ (SRS\_BSW\_00004)

19 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

<span id="page-18-0"></span>**6 Requirements Traceability**

function

compile-time

header

**Requirement Description Satisfied by**

check of the versions of all imported include files

variables and hardware in a separate initialization

information about their dependency from faults, signal

not required in the ECU shall be configurable at pre-

following data types instead of native C data types

SRS\_BSW\_00336 Basic SW module shall be able to shutdown SWS\_FrIf\_05006

modules provided as source code and modules provided

SRS\_BSW\_00345 BSW Modules shall support pre-compile configuration SWS\_FrIf\_05069

placed and organized in a standard type header file

scope shall be placed and organized in a single type

AUTOSAR Basic Software Modules shall be void

specific scope shall be placed and organized in a compiler specific type and keyword header

SRS\_BSW\_00375 Basic Software Modules shall report wake-up reasons SWS\_FrIf\_05036 SRS\_BSW\_00378 AUTOSAR shall provide a boolean type SWS\_FrIf\_05001 SRS\_BSW\_00404 BSW Modules shall support post-build configuration SWS\_FrIf\_05069 SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets SWS\_FrIf\_05003

SRS\_BSW\_00004 All Basic SW Modules shall perform a pre-processor

SRS\_BSW\_00101 The Basic Software Module shall be able to initialize

SRS\_BSW\_00171 Optional functionality of a Basic-SW component that is

SRS\_BSW\_00304 All AUTOSAR Basic Software Modules shall use the

SRS\_BSW\_00334 All Basic Software Modules shall provide an XML file that

SRS\_BSW\_00342 It shall be possible to create an AUTOSAR ECU out of

SRS\_BSW\_00348 All AUTOSAR standard types and constants shall be

SRS\_BSW\_00358 The return type of init() functions implemented by

SRS\_BSW\_00353 All integer type definitions of target and compiler specific

SRS\_BSW\_00361 All mappings of not standardized keywords of compiler

SRS\_BSW\_00407 Each BSW module shall provide a function to read out

SRS\_BSW\_00411 All AUTOSAR Basic Software Modules shall apply a

SRS\_BSW\_00414 Init functions shall have a pointer to a configuration structure as single parameter

SRS\_Fr\_05007 The FlexRay Interface shall be able to communicate with

implementation

API

the version information of a dedicated module

naming rule for enabling/disabling the existence of the

SRS\_Fr\_05000 Synchronous SW Modules shall be supported SWS\_FrIf\_05050

at least four FlexRay CCs via the appropriate FlexRay

as object code, even mixed

SRS\_BSW\_00170 The AUTOSAR SW Components shall provide

qualities, driver demands

contains the meta data

AUTOSAR CP R19-11

SWS\_FrIf\_05090, SWS\_FrIf\_05095

SWS\_FrIf\_05003

SWS\_FrIf\_05089

SWS\_FrIf\_05089

SWS\_FrIf\_05001

SWS\_FrIf\_05089

SWS\_FrIf\_05078

SWS\_FrIf\_05001

SWS\_FrIf\_05001

SWS\_FrIf\_05003

SWS\_FrIf\_05001

SWS\_FrIf\_05002

SWS\_FrIf\_05002

SWS\_FrIf\_05003

SWS\_FrIf\_05053

20 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

Abstraction of FlexRay Transceivers FrIf05105,

Driver(s)

wanted

set

wanted

Driver.

buffer queues

available

<span id="page-19-0"></span>**6.1 Specification Items**

**Functional Specification**

SRS\_Fr\_05010 Each PDU shall have one PDU-ID SWS\_FrIf\_05052 SRS\_Fr\_05013 The local Memory Space shall be initialized SWS\_FrIf\_05003

SRS\_Fr\_05022 FlexRay CC POC Status shall be available SWS\_FrIf\_05014

SRS\_Fr\_05031 A FlexRay CC shall be initialized and configured SWS\_FrIf\_05004

configuration to another one in Normal Active Mode

SRS\_Fr\_05126 PDU Update/Valid Information shall be handled SWS\_FrIf\_05056

SRS\_Fr\_05015 The FlexRay Interface shall provide a software interface to start-up a specific FlexRay CC

SRS\_Fr\_05016 A FlexRay CC Communication shall be aborted when

SRS\_Fr\_05018 The FlexRay Interface shall provide a software interface

SRS\_Fr\_05039 The Operation Mode of a FlexRay Transceiver shall be

SRS\_Fr\_05042 The FlexRay Interface shall allow switching from one

SRS\_Fr\_05056 Configuration of the FlexRay Interface shall be done at

SRS\_Fr\_05096 Communication controllers shall be assigned to FlexRay

SRS\_Fr\_05097 The FlexRay Interface shall be able to communicate with

SRS\_Fr\_05130 The FlexRay Interface shall support PDU transmission

SRS\_Fr\_05157 The Operation Mode of a FlexRay Transceiver shall be

SRS\_Fr\_05158 The wake-up reason of a specific FlexRay Transceiver

SRS\_Fr\_05170 PDUs received via the FlexRay communication system

SRS\_Fr\_05161 Pending Wake-up Events of a Transceiver shall be

device shall be available

cleared if necessary

The following Items shall be seen as implementation hints only!

shall be retrieved

SRS\_Fr\_05063 A FlexRay CC Communication shall be halted when

System Configuration Time

at least four FlexRay Drivers

SRS\_Fr\_05027 A PDU shall be transmitted via the FlexRay communication system

to send a wake-up pattern on a channel or CC

AUTOSAR CP R19-11

SWS\_FrIf\_05005

SWS\_FrIf\_05007

SWS\_FrIf\_05011

SWS\_FrIf\_05063

SWS\_FrIf\_05034

SWS\_FrIf\_05061

SWS\_FrIf\_05054

SWS\_FrIf\_05006

SWS\_FrIf\_05060

SWS\_FrIf\_05057

SWS\_FrIf\_05058

SWS\_FrIf\_05035

SWS\_FrIf\_05036

SWS\_FrIf\_05039

SWS\_FrIf\_05062

FrIf05106

21 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

Usage of Controller and Channel Index FrIf05106

Usage of FR Cluster Index FrIf05108 Configuration Data FrIf05109

**FlexRay Interface State Machine**

**FlexRay Interface Main Function**

**Data Communication via FlexRay**

Usage of zero-based index SWS\_FrIf\_05107

Usage of PDU index SWS\_FrIf\_05110 Support one of both or both FlexRay Channels SWS\_FrIf\_05111 Support of at least four FlexRay Clusters SWS\_FrIf\_05112 Support of at least one absolute timer per FlexRay CCs SWS\_FrIf\_05113

One State Machine per Cluster SWS\_FrIf\_05115 FrIf\_State offline during initialization SWS\_FrIf\_05117

One Main Function for each FlexRay Cluster SWS\_FrIf\_05119

Packaging of multible PDUs in one FR Frame SWS\_FrIf\_05121 Frame construction plan (layout) SWS\_FrIf\_05122 Frame construction plan (config) SWS\_FrIf\_05123 Transmission rule SWS\_FrIf\_05124 Update Information per PDU SWS\_FrIf\_05125 Location of Update Information SWS\_FrIf\_05126 Configuration of Update Information SWS\_FrIf\_05127 Indication in case of no update information SWS\_FrIf\_05128 Transmission with Immediate Buffer Access SWS\_FrIf\_05129 Ensure synchronous buffer access SWS\_FrIf\_05130 Sortation of Communication Job SWS\_FrIf\_05131

Main Function tasks FrIf05120

Communication Job properties FrIf05368

Communication Operation properties FrIf05369

Communication Job execution start time SWS\_FrIf\_05133 Actions specified by Communication Operation SWS\_FrIf\_05134

Job List Execution Function nameing SWS\_FrIf\_05136 Job List synchronously to global time SWS\_FrIf\_05137 Job List Execution Function actions SWS\_FrIf\_05138

**FlexRay Driver Vendor C**

> FlexRay CC Type C

FlexRay CC Type C

22 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

<span id="page-21-1"></span><span id="page-21-0"></span>**7 Functional Specification**

As part of the AUTOSAR Layered Software Architecture according to [\[2\],](#page-11-2) the

[Figure 7-1](#page-21-4) depicts the basic structure of this FlexRay [BSW](#page-10-2) stack. The FrIf module accesses several [CCs](#page-10-4) using the FlexRay Driver layer, which can be made up of several FlexRay Drivers modules. The FlexRay Transceivers are not shown in this figure; however, the structure that applies to the FlexRay Drivers and the FlexRay [CCs](#page-10-4) analogously applies to the FlexRay Transceiver Drivers and the FlexRay

> **FlexRay Driver Vendor B**

**FlexRay Interface**

FlexRay CC Type B

FlexRay physical medium

FlexRay [BSW](#page-10-2) modules also form a layered software stack.

<span id="page-21-4"></span>**Figure 7-1: Basic Structure of the [FlexRay BSW Stack](#page-21-1)**

FlexRay CC Type A

<span id="page-21-2"></span>**7.2 Indexing Scheme**

**FlexRay Driver Vendor A**

<span id="page-21-3"></span>**7.2.1 Principle**

**7.1 FlexRay BSW Stack**

Transceivers.

FlexRay CC Type A

AUTOSAR CP R19-11

Software

Hardware

23 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

FlexRay Drivers, FlexRay Communication Controllers, FlexRay Transceiver Drivers, and FlexRay

Most of the FrIf module's API services used for accessing the numerous (hardware and software) resources1 map to corresponding API services of the underlying

In order to select those resources spread over the various entities2 accessed via the FrIf module, the FlexRay-related AUTOSAR [BSW](#page-10-2) modules use an indexing scheme

**Definition** ControllerIndex: The ConctrollerIndex is an abstract, unique, zero-based

consecutive index to achieve the abstraction of the FlexRay Clusters, independent of

**Definition** ChannelIndex: The ChannelIndex has either the value FR\_CHANNEL\_A or FR\_CHANNEL\_B. In combination with the ControlerIndex, the corresponding

**[SWS\_FrIf\_05052]** ⌈The FrIf module shall achieve the abstraction (of the CCs and Drivers) by providing to the upper layer [BSW](#page-10-2) modules an abstract, unique, zerobased consecutive index for each sort of resource, independent of their type,

**Rationale:** The FrIf module achieves the abstraction (of the CCs and Drivers) by

The FrIf module API service uses the abstract index passed to it by the upper layer

Since this static configuration data table contains function pointers to the lower layer BSW module's API services, it obviously has to be linked against the linked and

The FrIf module then calls the corresponding lower layer [BSW](#page-10-2) module's API service

The function descriptions in chapter 8 specify the required calls of corresponding

via the function pointer and passes the translated index in the API call.

1. **the function pointer to a corresponding lower layer BSW module's API service** from a static configuration data table containing function pointers to all API services of all lower layer [BSW](#page-10-2) modules called by the FrIf module, and 2. **the translated index used in the call to the lower layer BSW module's API** 

providing these abstract indices to the upper layer BSW modules.

**service** from a static configuration data table.

located code of the lower layer BSW modules.

lower layer [BSW](#page-10-2) module's API services in detail.

E.g. timers, configuration data sets, etc.

consecutive index to achieve the abstraction of the FlexRay Communication

**Definition** ClusterIndex: The ClusterIndex is an abstract, unique, zero-based

Controllers, independent of their type, location, and access method.

FlexRay Driver(s), or FlexRay Transceiver Driver(s), respectively.

that is exemplarily described in [Figure 7-2](#page-23-0) and [Figure 7-3.](#page-24-0)

their type, location, and access method.

location, and access method. ⌋ (SRS\_Fr\_05010)

FlexRay Transceiver is identified.

[BSW](#page-10-2) module to retrieve:

 1

2

Transceivers

Fr\_ChnlIdx = FR\_CHANNEL\_B

Fr\_AbsTimerIdx = 1 Fr\_AbsTimerIdx = 0

RT Fr\_RelTimerIdx = 0

Fr\_CtrlIdx = 1

FlexRay CC Type A AT AT

Fr #0

24 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

**[SWS\_FrIf\_05060]** ⌈In order to abstract for upper layer [BSW](#page-10-2) modules the various CCs, which the FrIf module controls via the FlexRay Driver modules, the FrIf module offers an abstract, unique, zero-based consecutive index FrIfCtrlIdx as configuration parameter, which maps to a tuple of FlexRay Driver API Service function pointer and

AT Fr\_AbsTimerIdx = 0

FrIf\_CtrlIdx = 0 FrIf\_CtrlIdx = 1 FrIf\_CtrlIdx = 2

Fr\_CtrlIdx = 0

FlexRay CC Type B

FrIf\_ClstIdx = 0 FrIf\_ClstIdx = 1

Fr #1

<span id="page-23-0"></span>**Figure 7-2: CC [Indexing Scheme](#page-21-2) of the FlexRay Interface**

CC index Fr\_CtrlIdx. ⌋ (SRS\_Fr\_05096)

Fr #0

FlexRay CC Type A

> AT AT

Fr\_CtrlIdx = 0

RT Fr\_RelTimerIdx = 0

Fr\_ChnlIdx = FR\_CHANNEL\_A

Fr\_AbsTimerIdx = 1 Fr\_AbsTimerIdx = 0

ECU

FrIf

FrTrcv #1

FrIf\_ChnlIdx = FR\_CHANNEL\_A FR\_CHANNEL\_B

FlexRay Transceiver

FrTrcv\_TrcvIdx = 1

Type B

FR\_CHANNEL\_B

25 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

<span id="page-24-0"></span>**Figure 7-3: Flexray Transceiver [Indexing Scheme](#page-21-2) of the FlexRay Interface**

in detail."

FrTrcv #0

FlexRay Transceiver

FrIf\_ChnlIdx = FR\_CHANNEL\_A FR\_CHANNEL\_B

FrTrcv\_TrcvIdx = 0

Type A

FR\_CHANNEL\_A

ECU

FrIf

FrIf\_ChnlIdx). ⌋ ()

unique, zero-based consecutive index.

In order to abstract for upper layer [BSW](#page-10-2) modules the various FlexRay Transceiver modules, which the FrIf module accesses via the FlexRay Transceiver Driver

FrIf\_CtrlIdx = 0 FrIf\_CtrlIdx = 1 FrIf\_CtrlIdx = 2

FrIf\_ChnlIdx = FR\_CHANNEL\_A FR\_CHANNEL\_B

FrTrcv #0

FlexRay Transceiver

FrTrcv\_TrcvIdx = 1

Type A

FrIf\_ClstIdx = 0 FrIf\_ClstIdx = 1

FrTrcv #1

FlexRay Transceiver

FrTrcv\_TrcvIdx = 0

Type B

modules, the FrIf module takes advantage of the fact that each FlexRay Transceiver module is unambiguously assigned to a specific Channel on a specific FlexRay [CC.](#page-10-4)

The function descriptions in chapter 8 specify the required mapping of upper layer BSW module's parameters to corresponding lower layer [BSW](#page-10-2) module's API services

**[SWS\_FrIf\_05107]** ⌈Besides hardware and software resources, the FrIf module also

specifies which FlexRay [CC](#page-10-4) modules and which FlexRay Transceiver modules are connected to which Clusters, or in other words, that maps each value of FrIf\_ClstIdx

numbers the logical structure elements presented by FlexRay with an abstract,

The static configuration data of the FrIf module contains a data structure that

to (one, or in general) a set of values for FrIf\_CtrlIdx and tuples of (FrIfCtrlIIdx,

Therefore, the FrIf module abstracts the various FlexRay Transceivers by **a combination** of the two indices FrIf\_CtrlIdx (Controller Index) and FrIf\_ChnlIdx (Channel Index) and maps this to a tuple of FlexRay Transceiver Driver API Service function pointer and FlexRay Transceiver index FrTrcv\_TrcvIdx. (Transceiver Index)

26 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

(3)

FRIF\_STATE\_OFFLINE FRIF\_STATE\_ONLINE (2)

**[SWS\_FrIf\_05110]** ⌈The FrIf module shall number all PDUs to be transmitted with an

Note:This index is used in the FrIf API service [FrIf\\_Transmit\(](#page-73-0)) and allows the FrIf module to quickly identify (e.g. by a table look-up) the PDU that is passed to it by an

**[SWS\_FrIf\_05057]** ⌈It shall be possible that the FrIf module can be configured to support at least four (possibly different) **FlexRay Drivers** to access the FlexRay

**[SWS\_FrIf\_05053]** ⌈It shall be possible that the FrIf module can be configured using the parameter FRIF\_CTRL\_IDX to support at least four (possibly different) **FlexRay** 

**[SWS\_FrIf\_05111]** ⌈It shall be possible that the FrIf module can be configured to

the parameter FRIF\_CLST\_IDX to support at least four **FlexRay Clusters**. ⌋ ()

**[SWS\_FrIf\_05112]** ⌈It shall be possible that the FrIf module can be configured using

**[SWS\_FrIf\_05113]** ⌈It shall be possible that the FrIf module can be configured using the parameter FRIF\_ABS\_TIMER\_IDX to support at least one **absolute timer** per

In order to allow to control the communication operations of the FlexRay system, the

FrIf module shall implement a behavior, which is defined using a simple state machine (one per FlexRay cluster), called [FlexRay Interface State Machine](#page-25-1)

support one of both or both **FlexRay Channels** as specified in [\[17\].](#page-12-3) ⌋ ()

abstract, unique, zero-based consecutive index TxPduId. ⌋ ()

<span id="page-25-0"></span>upper layer [BSW](#page-10-2) module, and to process it accordingly.

**7.2.2 Supported Indexed Resources**

Communication Controllers. ⌋ (SRS\_Fr\_05097)

**7.3 FlexRay Interface State Machine**

(1)

Initial

**[CCs](#page-10-4)**. ⌋ (SRS\_Fr\_05007)

<span id="page-25-1"></span>FlexRay [CCs.](#page-10-4) ⌋ ()

**[SWS\_FrIf\_05115]** ⌈

27 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

<span id="page-26-0"></span>**Figure 7-4: FlexRay Interface State Machine**

**State** *Description*

⌋ ()

transsition (2)).

transition (3)).

*Transition Name*

⌋ ()

[Figure 7-4](#page-26-0) shows the states and transistions that are visible to the user of a FrIf module. The two different states, which are defined as FrIf type FrIf\_StateType (see

FRIF\_STATE\_OFFLINE No communication services are executed (see chapter [7.6](#page-30-1)

transmission confirmation) are executed (see chapter [7.6](#page-30-1)

FRIF\_STATE\_ONLINE All communication services (reception, transmission,

**[SWS\_FrIf\_05117]** ⌈During initialization of the FrIf by executing FrIf\_Init() the FrIf\_State for each cluster shall be initialized with state 'FRIF\_STATE\_OFFLINE'.

The transitions are requested by an API service FrIf\_SetState() which takes the

If the FrIf module's environment calls the function FrIf\_SetState with parameter FrIf\_StateTransition = FRIF\_GOTO\_ OFFLINE and if the current state for the requested cluster is FRIF\_STATE\_ONLINE, the FrIf module shall take the current state of the requested cluster to FRIF\_STATE\_OFFLINE." (refer to figure 7-4

*Transitions (see*Figure

FRIF\_GOTO\_ONLINE (2) Transition resulting in FrIf\_State

FRIF\_GOTO\_OFFLINE (3) Transition resulting in FrIf\_State

*Description*

FRIF\_STATE\_ONLINE

FRIF\_STATE\_OFFLINE

7-4*)*

**[SWS\_FrIf\_05118]** ⌈If the FrIf module's environment calls the function FrIf\_SetState with parameter FrIf\_StateTransition = FRIF\_GOTO\_ONLINE and if the current state for the requested cluster is FRIF\_STATE\_OFFLINE, the FrIf module shall take the current state of the requested cluster to FRIF\_STATE\_ONLINE." (refer to figure 7-4

[8.2.2\)](#page-51-2), represent the communication capabilities of a FrIf module.

for details)

for details).

Cluster to process on and the Transistion name to invoke. ⌋ ()

Otherwise, do not perform a state transition.

28 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

**[SWS\_FrIf\_25120]** ⌈If one of the optional cluster-specific configuration parameters FRIF\_E\_NIT\_CH\_A, FRIF\_E\_NIT\_CH\_B, FRIF\_E\_SW\_CH\_A, FRIF\_E\_SW\_CH\_B

**[SWS\_FrIf\_05501]** ⌈If the API FrIf\_SetState with parameter FRIF\_STATE\_OFFLINE is called, the FlexRay Interface module shall check the parameter "TxConfCounter" for every PDU. If the value for the corresponding PDU is greater than 0, the FlexRay

Interface shall call the upper layer using the API <UL>\_TxConfirmation(id,

TxConfCounter values at the point in time the API FrIf\_SetState with parameter

The FlexRay Interface Main Function needs to be called cyclically from a task body

Since the Cycle length of each Cluster is independent, the desired calling period of the FlexRay Interface Main Function might differ from Cluster to Cluster, except for

**[SWS\_FrIf\_05119]** ⌈The FrIf module shall provide one dedicated FlexRay Interface Main Function for each FlexRay Cluster that is controlled by that FrIf module. ⌋ ()

**[SWS\_FrIf\_05283]** ⌈The API names of the FlexRay Interface Main Functions shall

FrIf\_MainFunction\_<FrIfCluster.ShortName> where FrIfCluster.ShortName is the

FrIfBusMirroringSupport), then call Fr\_GetChannelStatus for all controllers of each

FrIf\_EnableBusMirroring(), merge the states reported for the controllers of one cluster with a binary OR, and then call Mirror\_ReportFlexRayChannelStatus() with

the cluster, Fr\_ChannelAStatusPtr, and Fr\_ChannelBStatusPtr to report the

**[SWS\_FrIf\_15120]** ⌈The Main Function monitors and controls the continuous

execution of the [FlexRay Job List Execution Function](#page-35-0) including the (re)synchronization if the current FlexRay Interface State Machine is

FlexRay cluster for which mirroring has been activated with a call to

**[SWS\_FrIf\_01124]** ⌈If Bus Mirroring is enabled globally (see

aggregated channel states to the Bus Mirroring module.⌋ ()

or FRIF\_E\_ACS\_CH\_A, FRIF\_E\_ACS\_CH\_B exists, then call

(FRIF\_MAINFUNCTION\_PERIOD) depending on the FlexRay Cycle length and

Note: It has to be ensured that the FlexRay Interface does not lose the

E\_NOT\_OK). ⌋ ()

<span id="page-27-0"></span>FRIF\_STATE\_OFFLINE is called.

**7.3.1 FlexRay Interface Main Function**

configurable [at system configuration time.](#page-9-2)

"Transmission with Immediate Buffer Access".

Short Name of the corresponding FrIfCluster. ⌋ ()

obey the following pattern:

FRIF\_STATE\_ONLINE. ⌋ ()

provided by the [BSW](#page-10-2) Scheduler with a calling period

29 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

Dem\_SetEventStatus (FRIF\_E\_ACS\_CH\_B, DEM\_EVENT\_STATUS\_PREFAILED) when any of the error bits of a single controller (Channel B aggregated channel status vSS!SyntaxError, vSS!ContentError, vSS!Bviolation, vSS!TxConflict) is set or

FrIf\_GetChannelStatus for each FlexRay controller of the cluster and report the

<span id="page-28-0"></span>**[SWS\_FrIf\_35120]** ⌈If the optional configuration parameter FRIF\_E\_NIT\_CH\_A

Dem\_SetEventStatus (FRIF\_E\_NIT\_CH\_A, DEM\_EVENT\_STATUS\_PREFAILED)

(FRIF\_E\_NIT\_CH\_A, DEM\_EVENT\_STATUS\_PREPASSED) when none of these

<span id="page-28-1"></span>**[SWS\_FrIf\_45120]** ⌈If the optional configuration parameter FRIF\_E\_NIT\_CH\_B

Dem\_SetEventStatus (FRIF\_E\_NIT\_CH\_B, DEM\_EVENT\_STATUS\_PREFAILED)

(FRIF\_E\_NIT\_CH\_B, DEM\_EVENT\_STATUS\_PREPASSED) when none of these

<span id="page-28-2"></span>**[SWS\_FrIf\_55120]** ⌈If the optional configuration parameter FRIF\_E\_SW\_CH\_A

Dem\_SetEventStatus (FRIF\_E\_SW\_CH\_A, DEM\_EVENT\_STATUS\_PREFAILED) when any of the error bits of a single controller (Channel A symbol window status

Dem\_SetEventStatus (FRIF\_E\_SW\_CH\_A, DEM\_EVENT\_STATUS\_PREPASSED)

<span id="page-28-3"></span>**[SWS\_FrIf\_65120]** ⌈If the optional configuration parameter FRIF\_E\_SW\_CH\_B

Dem\_SetEventStatus (FRIF\_E\_SW\_CH\_B, DEM\_EVENT\_STATUS\_PREFAILED) when any of the error bits of a single controller (Channel B symbol window status

Dem\_SetEventStatus (FRIF\_E\_SW\_CH\_B, DEM\_EVENT\_STATUS\_PREPASSED)

Dem\_SetEventStatus (FRIF\_E\_ACS\_CH\_A , DEM\_EVENT\_STATUS\_PREFAILED)

<span id="page-28-4"></span>**[SWS\_FrIf\_75120]** ⌈If the optional configuration parameter FRIF\_E\_ACS\_CH\_A

when any of the error bits of a single controller (Channel A aggregated channel status vSS!SyntaxError, vSS!ContentError, vSS!Bviolation, vSS!TxConflict) is set or

DEM\_EVENT\_STATUS\_PREPASSED) when none of these error bits is set. ⌋ ()

<span id="page-28-5"></span>**[SWS\_FrIf\_85120]** ⌈If the optional configuration parameter FRIF\_E\_ACS\_CH\_B

exists, then the channel status information shall be reported to DEM as

exists, then the channel status information shall be reported to DEM as

exists, then the channel status information shall be reported to DEM as

exists, then the channel status information shall be reported to DEM as

exists, then the channel status information shall be reported to DEM as

exists, then the channel status information shall be reported to DEM as

data vSS!SyntaxError, vSS!Bviolation vSS!TxConflict) is set or as

data vSS!SyntaxError, vSS!Bviolation, vSS!TxConflict) is set or as

vSS!SyntaxError, vSS!Bviolation) is set or as Dem\_SetEventStatus

when any of the error bits of a single controller (Channel B NIT status data

vSS!SyntaxError, vSS!Bviolation) is set or as Dem\_SetEventStatus

when any of the error bits of a single controller (Channel A NIT status data

status to DEM as described below. ⌋ ()

when none of these error bits is set. ⌋ ()

when none of these error bits is set. ⌋ ()

as Dem\_SetEventStatus (FRIF\_E\_ACS\_CH\_A,

error bits is set. ⌋ ()

error bits is set. ⌋ ()

30 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

The FrIf module shall pad transmitted PDUs that are located on a FrIf L-Sdu where FrIfAllowDynamicLSduLength is set to false, if the size is smaller than the configured

size of the PDU. Padding shall be done with the configured FrIfUnusedBitValue.

as Dem\_SetEventStatus (FRIF\_E\_ACS\_CH\_B,

1. Get the global time (FrIf\_GetGlobalTime())

5. clear the JobListAsyncFlag

<span id="page-29-0"></span>⌋ ()

6. Enable the absolute timer interrupt

**7.4 Implementation Requirements**

DEM\_EVENT\_STATUS\_PREPASSED) when none of these error bits is set. ⌋ ()

or a miss of execution was detected, the following steps shall be performed:

- If FrIf\_GetGlobalTime() returns E\_NOT\_OK, stop here - If FrIf\_GetGlobalTime() returns E\_OK, continue with step 2 2. add some 'time buffer' (i.e. some timespan which takes jitter into account)

invocation time (now the FlexRay Job List is synchronized again)

**[SWS\_FrIf\_05096]** ⌈The FlexRay Interface executable code (however, not the configuration used during runtime) shall be completely independent of the FlexRay

**[SWS\_FrIf\_05069]** ⌈The FrIf module shall support pre-compile time, link-time and

**[SWS\_FrIf\_05284]** ⌈The FrIf module shall implement link-time and post-build-time

<span id="page-29-1"></span>**[SWS\_FrIf\_05078]** ⌈The FrIf module shall implement the API functions specified by the FrIf SWS as real C code functions and shall not implement the API functions as

**Note:**The rationale of [SWS\\_FrIf\\_05078](#page-29-1) is to allow object code module integration.

**[SWS\_FrIf\_05285]** ⌈The FrIf module shall immediately reference link-time

Communication Controller(s) and the FlexRay Transceiver(s). ⌋ ( )

post-build-time configuration. ⌋ (SRS\_BSW\_00404, SRS\_BSW\_00345)

configuration data as read-only data structures. ⌋ ()

configuration data by the implementation, ⌋ ()

macros. ⌋ (SRS\_BSW\_00342)

**[SWS\_FrIf\_05244]** ⌈

⌋ ()

time greater than the current global time + 'time buffer'.

**[SWS\_FrIf\_95120]** ⌈If a loss of the JobList's synchronization (see [JobListAsyncFlag\)](#page-36-1)

3. search the FlexRay Job List for the next job, i.e. that job with an invocation

4. set the JobListPointer to that job and program the absolute timer with this job's

31 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

**[SWS\_FrIf\_05089]** ⌈The FrIf module shall provide an XML file that contains the data which is required for the SW identification (it shall contain the vendor identification, module ID and software version information), configuration and integration process. This file should describe vendor specific configuration parameters as well as it should

The description of the configuration and initialization data itself is not part of this specification but very implementation specific. ⌋ (SRS\_BSW\_00171, SRS\_BSW\_00170,

FlexRay in general is a deterministic time-driven communication system.

This even holds true for data that - from the application's point of view - are

Each datum that should be transmitted or received has to be scheduled [at system](#page-9-2) 

Note: When looking only at specific instances of the AUTOSAR FlexRay software modules running on a specific ECU it is not possible to "anticipate" the **exact point in time** when a certain FlexRay frame is being sent (or received, respectively) in the

**[SWS\_FrIf\_05054]** ⌈The FrIf module shall define the resources (e.g. a buffer in the FlexRay Communication Controller or FlexRay Driver) needed for data transmission

Note: There is no true spontaneous event-driven data communication on FlexRay. Even application data that occur at unpredictable points in time (i.e. "event-driven"), and that should be transmitted via FlexRay, have to be scheduled for transmission [at](#page-9-2) 

(or reception, respectively) [at system configuration time](#page-9-2) specifically for data

transmission (or reception, respectively). ⌋ (SRS\_Fr\_05056)

<span id="page-30-0"></span>**7.5 Configuration description**

<span id="page-30-1"></span>SRS\_BSW\_00334)

[configuration time.](#page-9-2)

considered *event-driven*.

[system configuration time.](#page-9-2)

contain recommended configuration parameter values.

**7.6 Data Communication via FlexRay**

Dynamic Segment of the FlexRay Cycle.

32 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

FrIfPduUpdateBitOffset, see FrIf06071) for each PDU a dedicated PDU update bits in the FlexRay Frame.The FrIf module shall identify the position of the PDU update bits

<span id="page-31-0"></span>**7.6.1 PDU Packing, PDU update bits, and Frame Construction Plans**

PDU-based.

[time](#page-9-2) ⌋ ()

FrIf05370). ⌋ ()

random data).

one FlexRay Frame. ⌋ ()

bytes of payload data.

In accordance with basic AUTOSAR rules, the API services that the FrIf module provides to upper layer [BSW](#page-10-2) modules for data transmission and data reception are

<span id="page-31-1"></span>**[SWS\_FrIf\_05121]** ⌈The FrIf module shall be capable of packing multiple PDUs into

Rationale for [SWS\\_FrIf\\_05121:](#page-31-1) Bus-independent AUTOSAR PDUs have a maximal length of 8 bytes, but according to [\[17\]](#page-12-3) a FlexRay Frame can contain as many as 254

**[SWS\_FrIf\_05122]** ⌈The FrIf module shall take the information on how to pack PDUs

defining how to pack PDUs into FlexRay Frames are defined [at system configuration](#page-9-2) 

**[SWS\_FrIf\_05124]** ⌈If multiple PDUs are packed into a single FlexRay Frame and if the FrIf module recognizes the update of at least one of the contained PDUs, then

Note: As a result, the space associated with PDUs in this FlexRay Frame that have not been updated by the upper layer BSW module will also be transmitted. This does not necessarily mean that the previous values of those PDUs are transmitted. On the contrary, in case the parameter 'FrIfUnusedBitValue' does not exist, arbitrary values

**[SWS\_FrIf\_05723]** ⌈In case the parameter 'FrIfUnusedBitValue' exists, all the unused bits within the Frame Construction Plan shall be set to the configured value

**[SWS\_FrIf\_05725]** ⌈The FlexRayInterface shall ensure that unused spaces within the frame construction plan only contain deterministic values (instead of possible

For this purpose, the value given by the parameter 'FrIfUnusedBitValue' shall be

**[SWS\_FrIf\_05125]** ⌈It shall be possible to configure (configuration parameter

'FrIfUnusedBitValue' while assembling the frame on sender side. ⌋ ()

Note: It is also allowed to define PDUs which are larger than 8 bytes. Please be

into FlexRay Frames from the so-called Frame Construction Plans. The rules

**[SWS\_FrIf\_05123]** ⌈The Frame Construction Plan shall be stored in the static configuration of the FrIf module (configuration parameter FrIfFrameStructure, see

the FrIf module shall transmit this FlexRay Frame. ⌋ ()

for those PDUs will be transmitted.

used to fill unused spaces with this value.⌋ ()

aware that PDUs greater than 8 bytes are not bus independent any more!

33 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

for each PDU using the information stored in configuration parameter

**[SWS\_FrIf\_05056]** ⌈The receiving FrIf module shall evaluate the PDU Update-bit (if configured) to recognize the update of the PDU associated with this PDU update bits

Rationale: In order for the receiving FrIf module to be able to determine which of the PDUs in a received FlexRay Frame have actually been updated by the upper layer BSW module (by a call of [FrIf\\_Transmit\(](#page-73-0))) on the transmitter side, additional update

Communication Operation, chapter 7.6.3.1 "TransmitWithDecoupledBufferAccess"

**[SWS\_FrIf\_05126]** ⌈This PDU update bits shall be located at an arbitrary bit position

**[SWS\_FrIf\_05127]** ⌈The configuration of update bitss for the PDUs and the definition of the location of the update bitss within the FlexRay Frame are performed [at system](#page-9-2)  [configuration time](#page-9-2) [Configuration Parameter FrIfPduUpdateBitOffset, see FrIf06071] ⌋

**[SWS\_FrIf\_05128]** ⌈If no update bit is configured for a specific PDU, the FrIf module shall assume this PDU to be always valid and the FrIf module shall always indicate

**[SWS\_FrIf\_05758]** ⌈In case the parameter 'FrIfAllowDynamicLSduLength' exists and

**[SWS\_FrIf\_05129]** ⌈If [Transmission with Immediate Buffer Access](#page-44-0) is used, only one

Note: Therefore, PDU update bits can be omitted for [Transmission with Immediate](#page-44-0) 

is set to TRUE for the associated frame triggering for reception, PDUs in nonreceived areas (PDU offset > actual L-SDU length) shall not be indicated to upper

information, so called **PDU update bits** within the FlexRay Frame, shall be

Note: A details description of the update bits handling is described in the

in the Frame Construction Plan that is not occupied by any PDU. ⌋ ()

its reception to the upper layer BSW module on the receiver side. ⌋ ()

PDU is allowed per FlexRay Frame (L-SDU). ⌋ ()

FrIfPduUpdateBitOffset. ⌋ ()

transmitted to the receiving FrIf module.

⌋ (SRS\_Fr\_05126)

()

layer(s).

[Buffer Access.](#page-44-0)

⌋ ()

34 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

in general, the transmit mode of a FlexRay [CC](#page-10-4) can be configured ("continuous

**[SWS\_FrIf\_05093]** ⌈In case the parameter 'FrIfAllowDynamicLSduLength' (see FrIf06049) is set to true for the associated frame triggering, the FrIf module passes the actual used L-PDU length to the driver (Fr\_TransmitTxLPdu()), taking into

If FrIfImmediate equals TRUE, the actual length of the respective PDU shall be as

If FrIfImmediate equals FALSE, the actual length of the respective PDU shall be as

Note: If FrIfAllowDynamicLSduLength is set to false, the FrIf module just passes the length information according to the frame construction plan to the FlexRay driver.

**[SWS\_FrIf\_05094]** ⌈The FrIf shall only indicate PDUs in received areas (PDU offset

Note: According to [\[17\],](#page-12-3) a FlexRay [CC](#page-10-4) might **only** support the so-called "continuous transmission mode" where a message is transmitted continuously until the host explicitly invalidates the transmit buffer. If such a FlexRay [CC](#page-10-4) is being used for transmission, and the receiving FrIf should still be able to determine which of the PDUs in a received FlexRay Frame have actually been updated by an upper layer

FrIfAlwaysTransmit, see ECUC\_FrIf\_06050). If AlwaysTransmit is enabled for an L-

Fr\_TransmitTxLPdu() is always called for this L-PDU, independent from any PDUs in

resetting the PDU update bits in the FlexRay [CC's](#page-10-4) transmit buffer, even if none of the PDUs in the FlexRay Frame have actually been updated by an upper layer [BSW](#page-10-2) module, and thus ensures the correct interpretation of the received Frame contents

this L-PDU having been updated by an upper layer [BSW](#page-10-2) module. This enables

[BSW](#page-10-2) module on the transmitter side, a special mechanism is needed in the

transmitting FrIf, called **AlwaysTransmit** (configuration parameter

DECOUPLED\_TRANSMISSION, the FlexRay Driver's API service

PDU that is transmitted using the Communication Operation

mode" / "single shot mode"), and

- the position of the update-bit information (if configured)

<span id="page-33-0"></span>**7.6.2 Dynamic PDU length**

passed via FrIf\_Transmit().

<span id="page-33-1"></span>**7.6.3 AlwaysTransmit**

by the receiving FrIf.

**Note:** Since:

⌋ ()

passed via <UL\_TriggerTransmit>()

<= actual L-PDU length) to upper layer(s). ⌋ ()

account the following parameters for each PDU:

- the position of the PDU within the L-PDU

35 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

AlwaysTransmit can be configured independently per L-PDU, and

however, it is the responsibility of the [System Designer](#page-10-6) to select the correct

the FrIf module can be tailored to exhibit exactly the behavior required by a certain

configuration of all these parameters. An incorrect configuration will lead to undesired

According to [\[17\],](#page-12-3) a FlexRay [CC](#page-10-4) is **not** required to provide mechanisms in hardware to ensure asynchronous access to its transmit and receive buffers e.g. by providing shadow buffers that may be accessed asynchronously by the AUTOSAR FlexRay

<span id="page-34-1"></span>**[SWS\_FrIf\_05130]** ⌈The FrIf module shall call all functions accessing the transmit and receive buffers (i.e. performing data transmission or reception, respectively)

Rationale for [SWS\\_FrIf\\_05130:](#page-34-1) The access of FrIf module functions to transmit and receive buffers only at well-defined points in time3 avoids concurrent access to the

Note: In order to provide this necessary synchronicity, the FrIf module defines for

The Cluster's [FlexRay Job List](#page-34-2) is executed by its Job List Execution Function (see [8.5.1\)](#page-106-1) using an absolute timer [Configuration Parameter FrIfAbsTimerRef, see

**[SWS\_FrIf\_05131]** ⌈Definition: A FlexRay Job List is a list of (maybe different) Communication Jobs sorted according to their respective execution start time.

Each Communication Job [Configuration Parameter FrIfJob, see FrIf05368] contains

o FlexRay Communication Cycle [Configuration Parameter FrIfCycle, see

o Macrotick Offset within the Communication Cycle [Configuration

each Cluster a FlexRay Job List [Configuration Parameter FrIfJobList, see

update bits can be configured independently per PDU,

<span id="page-34-0"></span>**7.6.4 Realization of the Time-Driven FlexRay Schedule**

synchronously (i.e. synchronized to the FlexRay Global Time) ⌋ ()

FrIf06063] of a FlexRay [CC](#page-10-4) connected to the respective Cluster.

Parameter FrIfMacrotick, see FrIf06065].

buffers by the hardware and the software.

use case,

results.

software modules.

FrIf05367].

 3

<span id="page-34-2"></span>**7.6.4.1 FlexRay Job List**

the following properties:

In FlexRay Global Time

Job start time by means of

FrIf06064]

 A list of Communication Operations [Configuration Parameter FrIfCommunicationOperation, see FrIf05369] sorted according to a configurable Communication operation index [Configuration Parameter FrIfCommunicationOperationIdx, see FrIf06068]. The sorting order defines the order of execution of the Communication Operations within a FlexRay

**[SWS\_FrIf\_05133]** ⌈The FrIf module shall call the respective Cluster's [FlexRay Job](#page-35-0) 

**[SWS\_FrIf\_05134]** ⌈The FrIf module shall process the actions determined by the

Each Communication Operation (see FrIf05369) contains the following properties:

 Communication Operation Index [Configuration Parameter FrIfCommunicationOperationIdx, see ECUC\_FrIf\_06068], which determines

 Communication Action [Configuration Parameter FrIfCommunicationAction, see FrIf06067], which specifies the actual action to perform (see [7.6.5\)](#page-36-0):

 A reference to a frame triggering (L-PDU) which is associated with the Communication Action to perform [Configuration parameter FrIfLPduIdx, see

Since the Communication Schedule of each FlexRay Cluster is independent, there is

one dedicated [FlexRay Job List](#page-34-2) and one dedicated FlexRay Job List Execution Function for each FlexRay Cluster that is controlled by the FlexRay Interface.

The Copy Operation into/from the FlexRay CCs are scheduled within the FlexRay

**[SWS\_FrIf\_05136]** ⌈The API names of the FlexRay Job List Execution Functions

FrIf\_JobListExec\_<FrIfCluster.ShortName> where FrIfCluster.ShortName is the Short

[List Execution Function](#page-35-0) to execute each FlexRay Communication Job at the

Communication Operations assigned to each FlexRay Communication Job

the execution order of the Communication Operations.

o DECOUPLED\_TRANSMISSION

o RECEIVE\_AND\_INDICATE

<span id="page-35-0"></span>**7.6.4.2 FlexRay Job List Execution Function**

o TX\_CONFIRMATION o RECEIVE\_AND\_STORE

o RX\_INDICATION

o PREPARE\_LPDU

FrIf06058]4. ⌋ ()

JobLists' communication operations

Name of the corresponding FrIfCluster. ⌋ ()

shall obey the following pattern:

 4

execution start time assigned to that Communication Job⌋ ()

Communication Job.

⌋ ()

36 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

The LPDU is identified by a LPdu Index, which has a 1:1 association to a frame triggering for historical reasons. To obtain compatibility this configuration structure is not changed here. The L-PDU

index is identified with a zero-based and dense index, which shall be used as the parameter

Fr\_LPduIdx passed to the AUTOSAR FlexRay Driver when processing LPdus.

37 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

This chapter describes each Communication Operation that is executed within the

**[SWS\_FrIf\_05137]** ⌈The FlexRay Job List Execution Function shall execute the Cluster's [FlexRay Job List](#page-34-2) Jobs synchronously to the Cluster's global time (i.e. at

**[SWS\_FrIf\_05138]** ⌈Upon invocation, the FlexRay Job List Execution Function shall

1. Retrieve the FlexRay Global Time from the FlexRay [CC](#page-10-4) providing the Cluster's

2. If the FlexRay Global Time cannot be retrieved or the global time delay compared to the jobs start time is larger than a maximum delay [Configuration Parameter FrIfMaxIsrDelay, see FrIf06004], the execution of the [FlexRay Job List](#page-34-2) is considered to be asynchronous to the FlexRay Global Time and thus the following

Either set a flag (JobListAsyncFlag) indicating that the execution of the

Otherwise, the FlexRay Job List Execution Function continues with step 3.

3. Retrieve the ordered list of Communication Operations of the current Job pointed

4. Forward the current job-pointer to the next job-list entry. If the job-pointer was pointed at the end of the job-list, wrap around and set it to the first job-list entry.

5. Retrieve the execution start time of the job marked by the job-pointer and set the absolute timer to this job's start time in order to invoke the FlexRay Job List

Note: In order to keep the runtime of the JLEF short, it is acceptable to implement the described functionality of the JLEF into a separate, high priority task which has to be

the Joblist as described in SWS\_FrIf\_95120

Terminate the execution of this FlexRay Job.

If the JobListAsyncFlag was set, call the Runtime error

<span id="page-36-1"></span>[FlexRay Job List](#page-34-2) of this Cluster is asynchronous or directly resynchronize

well-defined points in time). ⌋ ()

perform the following steps:

absolute timer interrupt.

actions are performed:

FRIF\_E\_JLE\_SYNC

to by the current job-pointer.

Execution Function again.

<span id="page-36-0"></span>activeded immediately in the JLEF.

**7.6.5 Communication Operations**

Job List Execution Function.

⌋ ()

Disable absolute Timer Interrupt

6. Execute the retrieved Communication Operations.

38 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

a. Fr\_CtrlIdx is derived according to the indexing scheme descibed in [7.2](#page-21-2) b. Fr\_LPduIdx is set to the configured L-PDU index [Configuration Parameter

Fr\_TransmitTxLPdu() is called:

called, reset the update-bit to "not updated". 2. If at least one PDU was requested for transmission or for at least one PDU FrIfNoneMode == true and <UL>\_TriggerTransmit returned E\_OK or the frame is configured to be always transmitted [Configuration Parameter FrIfAlwaysTransmit == true] then the FlexRay Driver's API service

**7.6.5.1 TransmitWithDecoupledBufferAccess**

<span id="page-37-0"></span>**[SWS\_FrIf\_05287]** ⌈For a Communication Operation

following steps

by using the [TrigTxCounter.](#page-74-1) ⌋ (SRS\_Fr\_05130)

**[SWS\_FrIf\_05058]** ⌈The FrIf module shall be capable of Transmit Request queuing

**[SWS\_FrIf\_05063]** ⌈If the related CC is in FrIf\_State FRIF\_STATE\_ONLINE for a Communication Operation DECOUPLED\_TRANSMISSION, then the Job List

Execution Function shall execute this Communication Operation. Otherwise, the Job List Execution Function shall ignore this Communication Operation. ⌋ (SRS\_Fr\_05027)

DECOUPLED\_TRANSMISSION the Job List Execution Function shall perform the

the associated frame triggering of this Communication Operation and

of TrigTxCounter = 0, do not decrement.

otherwise continue with the following steps:

1. Iterate over all PDUs contained in the FrIfFrameStructure (see FrIf05370) of

a. Check whether [TrigTxCounter](#page-74-1) is > 0 or FrIfNoneMode == true for the PDU. If not, clear the update-bit for this PDU [Configuration Parameter FrIfPduUpdateBitOffset, see FrIf06071] and proceed with the next PDU,

i. Decrement [TrigTxCounter](#page-74-1) only if TrigTxCounter > 0. If the value

ii. Call the upper layer's function <UL>\_TriggerTransmit() with the associated PDUId (defined by the upper layer) and pass a pointer to a temporary buffer within the FrIf that assembles the L-SDU. The pointer shall consider the byte offset [Configuration Parameter FrIfPduOffset, see FrIf06070]] of the PDU within the frame. If <UL>\_TriggerTransmit() returns E\_NOT\_OK, the TrigTxCounter value has to be rolled back to the previous value. iii. Remember that a transmission for this PDU is pending if a transmission confirmation is needed for this PDU [Configuration Parameter FrIfConfirm, see FrIf06075] increment TxConfCounter, where the maximum value is limited by static configuration [Configuration Parameter FrIfCounterLimit, see FrIf06076]. If the FrIfCounterLimit has been reached, the FrIfCounterLimit value is kept and not incremented any more. iv. Set the update-bit if configured for this PDU [Configuration Parameter FrIfPduUpdateBitOffset, see FrIf06071]. In case the API <UL>\_TriggerTransmit() does not return E\_OK, or the API FrIf\_CancelTransmit ()for the corresponding PDU has been

Note: Only the amount of transmit requests are stored, not the data itself.

FrIfLPduIdx, see FrIf06058] associated with the Communication Operation

e. Fr\_SlotAssignmentPtr is set to a temporary slot assignment buffer if Bus Mirroring is enabled globally (see FrIfBusMirroringSupport), otherwise to the

been activated with a call to FrIf\_EnableBusMirroring() for the Fr\_CtrlIdx and

Fr\_CtrlIdx, , "slotId", "cycle", and "channel" taken from Fr\_SlotAssignmentPtr, "frame" constructed from Fr\_LSduPtr and Fr\_LSduLength, and "txConflict" set

4. In case the Driver's API Fr\_TransmitTxLPdu() returned E\_NOT\_OK (indicating that the transmission failed) changes on [TrigTxCounter](#page-74-1) and TxConfCounter must be rolled back (see 4. and 5.) for each PDU contained in the FlexRay L-

All described actions in [SWS\\_FrIf\\_05287](#page-37-0) are depicted in detail in the sequence chart

In case the parameter 'FrIfAllowDynamicLSduLength' exists and is set to TRUE for the associated frame triggering, the actual L-SDU length, that is passed to the driver (Fr\_TransmitTxLPdu()), shall be determined (i.e. shortened as much as possible) taking into account the following for those PDUs only, which have been indicated via

- the actual length of the respective PDU as passed via <UL\_TriggerTransmit>()

This ensures that on one hand all the needed information for disassembling the L-SDU is available on receiver side (PDU(s) itself and the corresponding update-bit(s) if configured), and on the other hand that the payload can be reduced as much as possible by talking the position of all the required data for disassembling contained in the frame construction plan into account when shortening the L-SDU to be passed to

The shortened L-Sdu shall always contain all configured update bits.

3. If Bus Mirroring is enabled globally (see FrIfBusMirroringSupport) and has

Fr\_TransmitTxLPdu() returned E\_OK (indicating that the transmission succeeded), call Mirror\_ReportFlexRayFrame() with "controllerId" set to

c. Fr\_LSduPtr is set to the temporary FrIf L-SDU assembling buffer. d. Fr\_LSduLength is set to the L-SDU length [Configuration Parameter

FrIfLSduLength, see FrIf06054]

NULL\_PTR.

to false.

SDU.

in chapter [9.1.2.](#page-122-0)

the driver. ⌋ ()

**7.6.5.2 ProvideTxConfirmation** 

occurrence of a Tx conflict.

<UL\_TriggerTransmit>():

- the position of the respective PDU within the L-SDU

39 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

**[SWS\_FrIf\_05064]** ⌈If the related CC is in FrIf\_State FRIF\_STATE\_ONLINE for a Communication Operation TX\_CONFIRMATION, then the Job List Execution

This Communication Operation provides a Tx confirmation and optionally checks the

40 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

**[SWS\_FrIf\_05289]** ⌈If the related CC is in FrIf\_State FRIF\_STATE\_ONLINE for a Communication Operation RECEIVE\_AND\_STORE, then the Job List Execution Function shall execute this Communication Operation. Otherwise, the Job List

Function shall execute this Communication Operation. Otherwise, the Job List

1. Call the FlexRay Driver's API function Fr\_CheckTxLPduStatus():

**[SWS\_FrIf\_05288]** ⌈ "For a Communication Operation TX\_CONFIRMATION the Job

a. Fr\_CtrlIdx is derived according to the indexing scheme descibed in [7.2](#page-21-2) b. Fr\_LPduIdx is set to the configured L-PDU buffer index [Configuration Parameter FrIfLPduIdx, see FrIf06058] associated with the

c. Fr\_SlotAssignmentPtr is set to a temporary slot assignment buffer if Bus Mirroring is enabled globally (see FrIfBusMirroringSupport),

<UL\_TxConfirmation(E\_OK)> with the asociated PDUId (defined by the

<UL\_TxConfirmation(E\_NOT\_OK)> with the asociated PDUId (defined

2. If the transmission was performed (output parameter \*Fr\_TxLPduStatusPtr is set to FR\_TRANSMITTED) then iterate over all PDUs contained in the FrIfFrameStructure (see FrIf05370) of the associated frame triggering. If

3. If the transmission was performed but a TxConflict occurred (output parameter \*Fr\_TxLPduStatusPtr is set to FR\_TRANSMITTED\_CONFLICT) then iterate over all PDUs contained in the FrIfFrameStructure (see FrIf05370) of the associated frame triggering. If TxConfCounter for a PDU is

4. If Bus Mirroring is enabled globally (see FrIfBusMirroringSupport) and has

call Mirror\_ReportFlexRayFrame() with "controllerId" set to Fr\_CtrlIdx,

been activated with a call to FrIf\_EnableBusMirroring() for the Fr\_CtrlIdx and the API Fr\_CheckTxLpduStatus() returns "FR\_TRANSMITTED\_CONFLICT",

"slotId", "cycle", and "channel" taken from Fr\_SlotAssignmentPtr, "frame" set

5. If the API Fr\_CheckTxLpduStatus() returns "FR\_TRANSMITTED\_CONFLICT" and the <UL\_TxConflictNotification> is configured via FrIfTxConflictNotificationName (ECUC\_FrIf\_06122), call this

TxConfCounter for a PDU is 0 proceed with the next PDU, otherwise

a. If FrIfConfirm == true, call the upper layer's function

b. If FrIfConfirm == true , decrement TxConfCounter.

a. If FrIfConfirm == true, call the upper layer's function

b. If FrIfConfirm == true , decrement TxConfCounter.

Execution Function shall ignore this Communication Operation. ⌋ ()

List Execution Function shall perform the following steps:

Communication Operation.

otherwise to the NULL\_PTR.

0 proceed with the next PDU, otherwise

to the NULL\_PTR, and "txConflict" set to true.

Execution Function shall ignore this Communication Operation. ⌋ ()

function for the same LPduIdx. ⌋ ()

**7.6.5.3 ReceiveAndStore**

by the upper layer).

upper layer).

41 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

**[SWS\_FrIf\_05290]** ⌈For a Communication Operation RECEIVE\_AND\_STORE the

2. If Bus Mirroring is enabled globally (see FrIfBusMirroringSupport) and has

an L-PDU was received (Output parameter \*Fr\_LPduStatusPtr !=

Fr\_SlotAssignmentPtr, "frame" constructed from Fr\_LSduPtr and

is not set, continue with the next PDU. Otherwise,

FrIf06070] into a FrIf PDU-related static buffer.

d. Mark the PDU-related static buffer as up-to-date.

Function shall ignore this Communication Operation. ⌋ (SRS\_Fr\_05170)

PDU. Otherwise if the buffer is marked up-to-date,

Execution Function shall perform the following steps:

set to Fr\_CtrlIdx, "slotId", "cycle", and "channel" taken from

been activated with a call to FrIf\_EnableBusMirroring() for the Fr\_CtrlIdx and

FR\_NOT\_RECEIVED), call Mirror\_ReportFlexRayFrame() with "controllerId"

3. If a L-PDU was received (Output parameter \*Fr\_LPduStatusPtr != FR\_NOT\_RECEIVED) iterate over all PDUs contained in the FrIfFrameStructure (see FrIf05370) of the associated frame triggering and:

4. if \*Fr\_LPduStatusPtr == FR\_RECEIVED\_MORE\_DATA\_AVAILABLE restart at number 1 again. Otherwise the communication operation has finished. ⌋ ()

**[SWS\_FrIf\_05062]** ⌈If the related CC is in FrIf\_State FRIF\_STATE\_ONLINE for a Communication Operation RX\_INDICATION, then the Job List Execution Function shall execute this Communication Operation. Otherwise, the Job List Execution

**[SWS\_FrIf\_05291]** ⌈For a Communication Operation RX\_INDICATION the Job List

FrIfFrameStructure (see FrIf05370) of the associated frame triggering

1. Iterate over all PDU-related static buffers of PDUs contained in the

2. If the PDU-related static buffer is marked as outdated, continue with the next

a. If an update bit was configured for the PDU [Configuration Parameter FrIfPduUpdateBitOffset, see FrIf06071] and the update bit for the PDU

b. Copy the PDU Payload from the temporary buffer considering the PDU offset within the L-SDU [Configuration Parameter FrIfPduOffset, see

a. Fr\_CtrlIdx is derived according to the indexing scheme descibed in [7.2](#page-21-2) b. Fr\_LPduIdx is set to the configured L-PDU index [Configuration Parameter FrIfLPduIdx, see FrIf06058] associated with the

d. Fr\_SlotAssignmentPtr is set to a temporary slot assignment buffer if Bus Mirroring is enabled globally (see FrIfBusMirroringSupport),

Job List Execution Function shall perform the following steps:

c. Fr\_LSduPtr is set to a temporary buffer.

Communication Operation.

otherwise to the NULL\_PTR.

Fr\_LSduLengthPtr, and "txConflict" set to false.

c. Store the actual received PDU length

**7.6.5.4 ProvideRxIndication**

1. Call the FlexRay Driver's API function Fr\_ReceiveRxLPdu():

a. Call the upper layer's function <UL>\_RxIndication() with the PDU Id the receiving module expects and PduInfoPtr which contains the received

data address and received data length.

Execution Function shall ignore this Communication Operation. ⌋ ()

1) Calculate values for input parameters:

c) Fr\_LSduPtr is set to a temporary buffer.

2) Initialize ComOpLoopCounter to 0.

Otherwise, continue at 3)d).

associated frame triggering do

FrIf06070]] as parameters.

the communication operation has finished.

set, continue with the next PDU. Otherwise

**7.6.5.5 ReceiveAndIndicate**

NULL\_PTR.

b. Mark the PDU-related static buffer as outdated. ⌋ ()

**[SWS\_FrIf\_05292]** ⌈If the related CC is in FrIf\_State FRIF\_STATE\_ONLINE for a Communication Operation RECEIVE\_AND\_INDICATE, then the Job List Execution Function shall execute this Communication Operation. Otherwise, the Job List

the Job List Execution Function shall perform the following steps:

a) Fr\_CtrlIdx is derived according to the indexing scheme descibed in 7.2

3) As long as ComOpLoopCounter < FrIfRxComOpMaxLoop do a) Call Fr\_ReceiveRxLPdu with the parameters calculated in 1)

**[SWS\_FrIf\_05293]** ⌈For a Communication Operation RECEIVE\_AND\_INDICATE

b) Fr\_LPduIdx is set to the configured L-PDU index [Configuration Parameter FrIfLPduIdx, see FrIf06058] associated with the Communication Operation.

d) Fr\_SlotAssignmentPtr is set to a temporary slot assignment buffer if Bus Mirroring is enabled globally (see FrIfBusMirroringSupport), otherwise to the

b) If \*Fr\_LPduStatusPtr != FR\_NOT\_RECEIVED then continue at 3)c), otherwise

d) For each Pdu contained in the FrIfFrameStructure (see FrIf05370) of the

 -) If an update bit was configured for the PDU [Configuration Parameter FrIfPduUpdateBitOffset, see FrIf06071] and the update bit for the PDU is not

 -) Call the upper layer's function <UL>\_RxIndication() with the PDU Id the receiving module expects and a pointer to the Pdu-Info structure containing the Pdu length and a reference to the temporary buffer considering the PDU offset within the L-SDU [Configuration Parameter FrIfPduOffset, see

 c) If Bus Mirroring is enabled globally (see FrIfBusMirroringSupport) and has been activated with a call to FrIf\_EnableBusMirroring() for the Fr\_CtrlIdx, call Mirror\_ReportFlexRayFrame() with "controllerId" set to Fr\_CtrlIdx, "slotId", "cycle", and "channel" taken from Fr\_SlotAssignmentPtr, "frame" constructed

from Fr\_LSduPtr and Fr\_LSduLengthPtr, and "txConflict" set to false.

42 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

e) if \*Fr\_LPduStatusPtr == FR\_RECEIVED\_MORE\_DATA\_AVAILABLE then increment ComOpLoopCounter and restart at 3)a), otherwise the

communication operation has finished.

⌋ ()

43 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

44 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

The Communication Operation PREPARE\_LPDU enables hardware optimization

**[SWS\_FrIf\_05294]** ⌈The Communication Operation PREPARE\_LPDU performs the

The Communication Operation PREPARE\_LPDU enables hardware optimization purposes. Its purpose is to enable certain FlexRay CC hardware resources (e.g. a CC's message buffer) to be prepared (configured) for the transmission/reception of a

This Communication Operation enables the FlexRay Driver to optimize the usage of hardware resources if available at appropriate point of times. However, it is the responsibility of the FlexRay Driver to decide and validate ressource allocation optimizations based on the PREPARE\_LPDU Communication Operations. Practically the usage of this Communication Operation will introduce some runtime-overhead even if the FlexRay Driver does not use the opportunity for reconfiguration. ⌋

User-defined communication operation in order to support hardware specific or

User-defined communication operation in order to support hardware specific or

communication controllers with serial connection or DMA-transfers.

communication controllers with serial connection or DMA-transfers.

additional communication controller features to increase performance. Use cases are

additional communication controller features to increase performance. Use cases are

a. Fr\_CtrlIdx is derived according to the indexing scheme descibed in [7.2](#page-21-2) b. Fr\_LPduIdx is set to the configured L-PDU index [Configuration Parameter FrIfLPduIdx, see FrIf06058] associated with the

1. Call the FlexRay Driver's API function Fr\_PrepareLPdu():

Communication Operation. ⌋ ()

**7.6.5.6 PREPARE\_LPDU**

following steps:

**[SWS\_FrIf\_05061]** ⌈

certain L-PDU.

(SRS\_Fr\_05042)

**7.6.3.7 FREE\_OP\_A**

**7.6.3.8 FREE\_OP\_B**

purposes (hardware buffer re-configuration)

45 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

In case the Driver's API Fr\_TransmitTxLPdu() returned E\_NOT\_OK do not modify

<span id="page-44-0"></span>**7.6.6 Transmission with Immediate Buffer Access**

The [FlexRay Job List Execution Function](#page-35-0) does not initiate transmission with

immediate buffer access. Instead, the actions described here are carried out in the context of the [FrIf\\_Transmit\(](#page-73-0)) API service, which in turn is called by an upper layer

**[SWS\_FrIf\_05295]** ⌈The FlexRay Interface shall perform a PDU transmission with immediate buffer access (see 9.1), only if the following restriction regarding static

between this PDU and the respective L-SDU is a 1:1 association).

**[SWS\_FrIf\_05296]** ⌈If an upper layer module calls FrIf\_Transmit() with TxPduId being configured for an immediate PDU, the AUTOSAR module FlexRay Interface shall perform the following steps for an immediate PDU transmission within the

PduInfoPtr passed as parameter to FrIf\_Transmit.

otherwise to the NULL\_PTR.

the current counter value of TxConfCounter. ⌋ ()

Fr\_LSduPtr and Fr\_LSduLength, and "txConflict" set to false.

context of the FrIf\_Transmit() API service Driver's API function Fr\_TransmitTxLPdu():

a. Fr\_CtrlIdx is derived according to the indexing scheme descibed in [7.2](#page-21-2) b. Fr\_LPduIdx is set to the configured L-PDU index [Configuration Parameter FrIfLPduIdx, see FrIf06058] associated with the TxPduId. c. Fr\_LSduPtr is set to the Pdu Payload pointer contained in the

d. If the parameter FrIfAllowDynamicLSduLength=TRUE, the actual length

e. Fr\_SlotAssignmentPtr is set to a temporary slot assignment buffer if Bus Mirroring is enabled globally (see FrIfBusMirroringSupport),

of the respective PDU shall be as passed via FrIf\_Transmit().

In case the Driver's API Fr\_TransmitTxLPdu() returned E\_OK (indicating that the transmission request succeeded) the TxConfCounter is incremented for the respective PDU. The maximum value of TxConfCounter is limited by static configuration [Configuration Parameter FrIfCounterLimit, see FrIf06076]). If Bus Mirroring is enabled globally (see FrIfBusMirroringSupport) and has been activated with a call to FrIf\_EnableBusMirroring() for the Fr\_CtrlIdx, call Mirror\_ReportFlexRayFrame() with "controllerId" set to Fr\_CtrlIdx, , "slotId", "cycle", and "channel" taken from Fr\_SlotAssignmentPtr, "frame" constructed from

 The PDU must be located **at the beginning** of the L-SDU. There is no update-bit for immediate PDUs configured. ⌋ ()

 The PDU must be **the only** PDU in a FlexRay Frame (L-SDU). It is **not** packed into a FlexRay Frame together with other PDUs (i.e., the mapping

**[SWS\_FrIf\_15295]** ⌈

[BSW](#page-10-2) module. ⌋ ()

configuration apply:

46 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Type or error Related error code Value* 

Invalid pointer FRIF\_E\_PARAM\_POINTER 0x01 Invalid Controller index FRIF\_E\_INV\_CTRL\_IDX 0x02 Invalid Cluster index FRIF\_E\_INV\_CLST\_IDX 0x03 Invalid Channel index FRIF\_E\_INV\_CHNL\_IDX 0x04 Invalid timer index FRIF\_E\_INV\_TIMER\_IDX 0x05 Invalid FrIf\_TxPdu Index FRIF\_E\_INV\_TXPDUID 0x06 Invalid LPdu Index FRIF\_E\_INV\_LPDU\_IDX 0x07 FrIf not initialized FRIF\_E\_UNINIT 0x08 Invalid parametFrIf state FRIF\_E\_INV\_FRIF\_STATE 0x0A Invalid Frame ID FRIF\_E\_INV\_FRAME\_ID 0x0B Initialization failed FRIF\_E\_INIT\_FAILED 0x0C Invalid Pdu length FRIF\_E\_INV\_PDULENGTH 0x0D

**Table 7-1: Definition of Development Errors**

*Type or error Related error code Value* 

**Table 7-2: Definition of Runtime Errors**

<span id="page-45-0"></span>**7.7 Error Classification**

<span id="page-45-1"></span>**7.7.1 Development Errors**

**[SWS\_FrIf\_05145]** ⌈

⌋ ()

⌋ ()

<span id="page-45-2"></span>**7.7.2 Runtime Errors**

Job List Execution lost synchronization to the

**[SWS\_FrIf\_05432]** ⌈

FlexRay Global Time

<span id="page-45-3"></span>**7.7.3 Transient Faults**

Therer are no transient faults.

AUTOSAR CP R19-11

*[hex]*

*[hex]*

FRIF\_E\_JLE\_SYNC 0x01

47 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Long Description:* This production error shall be issued when an error in NIT on

<span id="page-46-0"></span>**7.7.4 Production Errors**

*Type or error Related error code Value [hex]*

error detection in NIT on channel A FRIF\_E\_NIT\_CH\_A Assigned by DEM error detection in NIT on channel B FRIF\_E\_NIT\_CH\_B Assigned by DEM error detection in SW on channel A FRIF\_E\_SW\_CH\_A Assigned by DEM error detection in SW on channel B FRIF\_E\_SW\_CH\_B Assigned by DEM error detection in ACS on channel A FRIF\_E\_ACS\_CH\_A Assigned by DEM error detection in ACS on channel B FRIF\_E\_ACS\_CH\_B Assigned by DEM

**Table 7-3: Definition of Production Errors** 

*Long Description:* This production error shall be issued when an error in NIT on

(FRIF\_E\_NIT\_CH\_A,

(FRIF\_E\_NIT\_CH\_A,

Fail The channel status information shall be reported to DEM as Dem\_SetEventStatus

NIT status data vSS!SyntaxError,

vSS!Bviolation) is set [\(SWS\\_FrIf\\_35120\)](#page-28-0) Pass The channel status information shall be reported to DEM as Dem\_SetEventStatus

> DEM\_EVENT\_STATUS\_PREPASSED) when none of the error bits of a single controller (Channel A NIT status data vSS!SyntaxError, vSS!Bviolation) is set [\(SWS\\_FrIf\\_35120\)](#page-28-0)

DEM\_EVENT\_STATUS\_PREFAILED) when any of the error bits of a single controller (Channel A

**[SWS\_FrIf\_05146]** ⌈

**[SWS\_FrIf\_05426]**⌈

*Recommended DTC:* N/A

*Secondary Parameters:* N/A *Time Required:* N/A

*MIL illumination:* N/A

**[SWS\_FrIf\_05427]**⌈

⌋ ()

*Monitor Frequency* continuous

*Error Name:* FRIF\_E\_NIT\_CH\_B

*Short Description:* Error detection in NIT on channel B

*Detection Criteria:*

*Error Name:* FRIF\_E\_NIT\_CH\_A

*Short Description:* Error detection in NIT on channel A

channel A was detected

⌋ ()

Fail The channel status information shall be reported to DEM as Dem\_SetEventStatus

NIT status data vSS!SyntaxError,

vSS!Bviolation) is set [\(SWS\\_FrIf\\_45120\)](#page-28-1) Pass The channel status information shall be reported to DEM as Dem\_SetEventStatus

> DEM\_EVENT\_STATUS\_PREPASSED) when none of the error bits of a single controller (Channel B NIT status data vSS!SyntaxError, vSS!Bviolation) is set [\(SWS\\_FrIf\\_45120\)](#page-28-1)

DEM\_EVENT\_STATUS\_PREFAILED) when any of the error bits of a single controller (Channel B

(FRIF\_E\_NIT\_CH\_B,

(FRIF\_E\_NIT\_CH\_B,

*Long Description:* This production error shall be issued when an error in SW on

(FRIF\_E\_SW\_CH\_A,

[\(SWS\\_FrIf\\_55120\)](#page-28-2)

(FRIF\_E\_SW\_CH\_A,

Fail The channel status information shall be reported to DEM as Dem\_SetEventStatus

vSS!Bviolation, vSS!TxConflict) is set

Pass The channel status information shall be reported to DEM as Dem\_SetEventStatus

vSS!SyntaxError, vSS!Bviolation,

vSS!TxConflict) is set [\(SWS\\_FrIf\\_55120\)](#page-28-2)

DEM\_EVENT\_STATUS\_PREFAILED) when any of the error bits of a single controller (Channel A symbol window status data vSS!SyntaxError,

DEM\_EVENT\_STATUS\_PREPASSED) when none of the error bits of a single controller (Channel A symbol window status data

48 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

channel B was detected

*Recommended DTC:* N/A

*Secondary Parameters:* N/A *Time Required:* N/A

*MIL illumination:* N/A

*Recommended DTC:* N/A

*Secondary Parameters:* N/A *Time Required:* N/A

*MIL illumination:* N/A

⌋ ()

*Monitor Frequency* continuous

**[SWS\_FrIf\_05428]**⌈

*Detection Criteria:*

⌋ ()

*Monitor Frequency* continuous

*Error Name:* FRIF\_E\_SW\_CH\_A

*Short Description:* Error detection in SW on channel A

channel A was detected.

*Detection Criteria:*

49 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Long Description:* This production error shall be issued when an error in ACS

on channel A was detected

**[SWS\_FrIf\_05429]**⌈

*Detection Criteria:*

*Recommended DTC:* N/A

*Secondary Parameters:* N/A *Time Required:* N/A

*MIL illumination:* N/A

*Recommended DTC:* N/A

**[SWS\_FrIf\_05431]**⌈

*Detection Criteria:*

⌋ ()

*Monitor Frequency* continuous

*Error Name:* FRIF\_E\_ACS\_CH\_A

*Short Description:* Error detection in ACS on channel A

*Error Name:* FRIF\_E\_SW\_CH\_B

*Short Description:* Error detection in SW on channel B

channel B was detected.

*Long Description:* This production error shall be issued when an error in SW on

(FRIF\_E\_SW\_CH\_B,

[\(SWS\\_FrIf\\_65120\)](#page-28-3)

(FRIF\_E\_SW\_CH\_B,

Fail The channel status information shall be reported to DEM as Dem\_SetEventStatus

vSS!Bviolation, vSS!TxConflict) is set

Pass The channel status information shall be reported to DEM as Dem\_SetEventStatus

vSS!SyntaxError, vSS!Bviolation,

vSS!TxConflict) is set [\(SWS\\_FrIf\\_65120\)](#page-28-3)

Fail The channel status information shall be reported to DEM as Dem\_SetEventStatus

vSS!ContentError, vSS!Bviolation,

vSS!TxConflict) is set [\(SWS\\_FrIf\\_75120\)](#page-28-4) Pass The channel status information shall be reported to DEM as Dem\_SetEventStatus

> DEM\_EVENT\_STATUS\_PREPASSED) when none of the error bits of a single controller (Channel A aggregated channel status

DEM\_EVENT\_STATUS\_PREFAILED) when any of the error bits of a single controller (Channel A aggregated channel status vSS!SyntaxError,

(FRIF\_E\_ACS\_CH\_A ,

(FRIF\_E\_ACS\_CH\_A ,

DEM\_EVENT\_STATUS\_PREFAILED) when any of the error bits of a single controller (Channel B symbol window status data vSS!SyntaxError,

DEM\_EVENT\_STATUS\_PREPASSED) when none of the error bits of a single controller (Channel B symbol window status data

vSS!SyntaxError, vSS!ContentError, vSS!Bviolation, vSS!TxConflict) is set

Fail The channel status information shall be reported to DEM as Dem\_SetEventStatus

vSS!Bviolation, vSS!TxConflict) is set

Pass The channel status information shall be reported to DEM as Dem\_SetEventStatus

DEM\_EVENT\_STATUS\_PREFAILED) when any of the error bits of a single controller (Channel B symbol window status data vSS!SyntaxError,

DEM\_EVENT\_STATUS\_PREPASSED) when none of the error bits of a single controller (Channel B aggregated channel status vSS!SyntaxError, vSS!ContentError, vSS!Bviolation, vSS!TxConflict) is set

[\(SWS\\_FrIf\\_75120\)](#page-28-4)

*Long Description:* This production error shall be issued when an error in ACS

(FRIF\_E\_SW\_CH\_B,

[\(SWS\\_FrIf\\_85120\)](#page-28-5)

[\(SWS\\_FrIf\\_85120\)](#page-28-5)

(FRIF\_E\_ACS\_CH\_B ,

on channel B was detected

*Secondary Parameters:* N/A *Time Required:* N/A

*MIL illumination:* N/A

*Recommended DTC:* N/A

**[SWS\_FrIf\_05430]**⌈

*Detection Criteria:*

*Secondary Parameters:* N/A *Time Required:* N/A

*MIL illumination:* N/A

⌋ ()

*Monitor Frequency* continuous

<span id="page-49-0"></span>**7.7.5 Extended Production Errors**

There are no extended production errors.

⌋ ()

*Monitor Frequency* continuous

*Error Name:* FRIF\_E\_ACS\_CH\_B

*Short Description:* Error detection in ACS on channel B

50 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

51 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

⌋(SRS\_BSW\_00348, SRS\_BSW\_00353, SRS\_BSW\_00361, SRS\_BSW\_00304,

<span id="page-50-0"></span>**8 API Service Specification**

In this chapter all types included from the following files are listed:

*Module Header File Imported Type*

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

Rte\_Dem\_Type.h Dem\_EventIdType

Fr\_GeneralTypes.h Fr\_ChannelType

Fr\_GeneralTypes.h Fr\_ErrorModeType

Fr\_GeneralTypes.h Fr\_POCStateType

Fr\_GeneralTypes.h Fr\_POCStatusType

Fr\_GeneralTypes.h Fr\_SlotModeType

Fr\_GeneralTypes.h Fr\_StartupStateType

Fr\_GeneralTypes.h Fr\_TxLPduStatusType

Fr\_GeneralTypes.h Fr\_WakeupStatusType

Fr\_GeneralTypes.h FrTrcv\_TrcvModeType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

Fr\_GeneralTypes.h FrTrcv\_TrcvWUReasonType

Fr\_GeneralTypes.h Fr\_RxLPduStatusType

Fr\_GeneralTypes.h Fr\_SlotAssignmentType

Rte\_Dem\_Type.h Dem\_EventStatusType

<span id="page-50-1"></span>**8.1 Imported types**

**[SWS\_FrIf\_05001]**⌈

ComStack\_Types

Dem

Fr

FrTrcv

Std

SRS\_BSW\_00378)

52 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

Ray cluster is not synchronized.

cluster is synchronized.

*Description* Variables of this type are used to represent the FrIf\_State of a FlexRay CC.

The FlexRay CC is not ready for communication, the Flex

The FlexRay CC is ready for communication, the FlexRay

<span id="page-51-0"></span>**8.2 Type Definitions**

<span id="page-51-1"></span>**8.2.1 FrIf\_ConfigType**

*Name* FrIf\_ConfigType

Implementation specific

Only pointers of this type are allowed.

**[SWS\_FrIf\_05301]**⌈

*Kind* Structure

*Elements*

*Available* 

⌋()

*Range*

*Available* 

⌋()

*via* FrIf.h

*via* FrIf.h

<span id="page-51-2"></span>**8.2.2 FrIf\_StateType**

**[SWS\_FrIf\_05755]**⌈

*Name* FrIf\_StateType

FRIF\_STATE\_ OFFLINE --

FRIF\_STATE\_ ONLINE --

*Kind* Enumeration

This chapter lists the data types that the FlexRay Interface defines.

*Type* --

*Comment* --

*Description* This type contains the implementation-specific post build time configuration structure.

Literal for requesting transition into FRIF\_STATE\_

Literal for requesting transition into FRIF\_STATE\_

53 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

<span id="page-52-0"></span>**8.2.3 FrIf\_StateTransitionType**

*Name* FrIf\_StateTransitionType

FRIF\_GOTO\_

FRIF\_GOTO\_

OFFLINE --

ONLINE --

OFFLINE

*Description* Variables of this type are used to represent the FrIf\_State of a FlexRay CC.

ONLINE state.

**[SWS\_FrIf\_05303]**⌈

*Range*

*Available* 

⌋()

*via* FrIf.h

*Kind* Enumeration

54 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

1) Configure the FlexRay Interface module: initialize the local memory space used to store the PDU data and the PDU properties and state variables and the FlexRay Interface State

⌋(SRS\_BSW\_00405, SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414,

The AUTOSAR ECU StateManager calls this FlexRay Interface API service with the

address of the static configuration structure of the FrIf module in parameter

**[SWS\_FrIf\_05156]** ⌈The function FrIf\_Init shall carry out the following actions:

This is a list of API services (functions) the FrIf module provides to upper layer [BSW](#page-10-2)

const FrIf\_ConfigType\* FrIf\_ConfigPtr

Interface.

Base pointer to the configuration structure of the FlexRay

<span id="page-53-0"></span>**8.3 Function Definitions**

modules.

*Syntax*

*Parameters* 

<span id="page-53-1"></span>**8.3.1 FrIf\_Init**

**[SWS\_FrIf\_05003]**⌈

*Service Name* FrIf\_Init

*Service ID [hex]* 0x02

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Return value* void --

*Parameters (in)* FrIf\_Config

*(inout)* None

*Parameters (out)* None

*Available via* FrIf.h

SRS\_Fr\_05013)

FrIf\_ConfigPtr.

**Note:**

)

Ptr

*Description* Initializes the FlexRay Interface.

Machine.

void FrIf\_Init (

2) The initialization of the memory space has to make sure that the PDU-related static buffer status is set to "outdated"⌋ ()

55 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

56 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

**[SWS\_FrIf\_05158]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_ControllerInit has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals

FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module. ⌋ ()

**[SWS\_FrIf\_05159]** ⌈The function FrIf\_ControllerInit shall wrap the FlexRay Driver

ON), the function FrIf\_ControllerInit shall report development error code

specific [CC](#page-10-4) index Fr\_CtrlIdx).

<span id="page-55-0"></span>**8.3.2 FrIf\_ControllerInit**

*Service Name* FrIf\_ControllerInit

)

If\_CtrlIdx

Std\_- Return-Type

*Description* Initialized a FlexRay CC.

API function Fr\_ControllerInit() by:

Std\_ReturnType FrIf\_ControllerInit (

*Reentrancy* non reentrant for identical values of FrIf\_CtrlIdx, reentrant for different values of Fr

E\_OK: The call of the FlexRay Driver's API service has returned E\_

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in development

-1) Translating (based on static FrIf module configuration) the FlexRay [CC](#page-10-4) index FrIf\_CtrlIdx into a tuple (FlexRay Driver | Driver-

-2) Calling Fr\_ControllerInit() of the determined FlexRay Driver module with the parameters determined as described above. ⌋ ()

uint8 FrIf\_CtrlIdx

*(in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

OK.

mode.

**[SWS\_FrIf\_05004]**⌈

*[hex]* 0x03

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(inout)* None

*(out)* None

*Available via* FrIf.h

⌋(SRS\_Fr\_05031)

57 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

**[SWS\_FrIf\_05234]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_SetAbsoluteTimer has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals

ON), the function FrIf\_SetAbsoluteTimer shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module. ⌋ ()

E\_OK: The call of the FlexRay Driver's API service has returned E\_

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in development

**[SWS\_FrIf\_05160]** ⌈Caveats of FrIf\_ControllerInit: The FlexRay Interface module has to be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service may be called, see

Std\_ReturnType FrIf\_SetAbsoluteTimer (

*Reentrancy* non reentrant for the same FlexRay CC, reentrant for different FlexRay CCs

FrIf\_CtrlIdx Index of the FlexRay CC to address.

TimerIdx Index of the absolute timer to address.

FrIf\_Cycle FlexRay Cycle number to be set.

FrIf\_Offset Number of Macroticks to be set.

uint8 FrIf\_CtrlIdx, uint8 FrIf\_AbsTimerIdx,

uint8 FrIf\_Cycle, uint16 FrIf\_Offset

SWS\_FrIf\_05003⌋ ()

**[SWS\_FrIf\_05021]**⌈

*[hex]* 0x19

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_-

*Available via* FrIf.h

*(in)*

⌋()

<span id="page-56-0"></span>**8.3.3 FrIf\_SetAbsoluteTimer**

*Service Name* FrIf\_SetAbsoluteTimer

)

FrIf\_Abs

ReturnType

OK.

mode.

*Description* Wraps the FlexRay Driver API function Fr\_SetAbsoluteTimer().

58 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

E\_OK: The call of the FlexRay Driver's API service has returned E\_

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in development

**[SWS\_FrIf\_05235]** ⌈The function FrIf\_SetAbsoluteTimer shall wrap This API service

-1) Translating (based on static FrIf module configuration) the FlexRay [CC](#page-10-4) index FrIf\_CtrlIdx into a tuple (FlexRay Driver | Driver-

-6) Calling Fr\_SetAbsoluteTimer() of the determined FlexRay Driver module with the parameters determined as described

of the FlexRay Interface wraps the FlexRay Driver API function

specific [CC](#page-10-4) index Fr\_CtrlIdx).

-3) Fr\_AbsTimerIdx to FrIf\_AbsTimerIdx

**[SWS\_FrIf\_05236]** ⌈Caveats of FrIf\_SetAbsoluteTimer: The FlexRay Interface module has to be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service may be

Std\_ReturnType FrIf\_EnableAbsoluteTimerIRQ (

*Reentrancy* non reentrant for the same FlexRay CC, reentrant for different FlexRay CCs

FrIf\_CtrlIdx Index of the FlexRay CC to address.

TimerIdx Index of the absolute timer to address.

-2) Setting parameters

above. ⌋ ()

<span id="page-57-0"></span>called, see SWS\_FrIf\_05003. ⌋ ()

)

FrIf\_Abs

ReturnType

OK.

mode.

**[SWS\_FrIf\_05025]**⌈

*[hex]* 0x1d

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_-

*(in)*

**8.3.4 FrIf\_EnableAbsoluteTimerIRQ**

*Service Name* FrIf\_EnableAbsoluteTimerIRQ

uint8 FrIf\_CtrlIdx, uint8 FrIf\_AbsTimerIdx

-4) Fr\_Cycle to FrIf\_Cycle -5) Fr\_Offset to FrIf\_Offset

Fr\_SetAbsoluteTimer() by:

59 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Description* Wraps the FlexRay Driver API function Fr\_EnableAbsoluteTimerIRQ().

an invalid value and if development error detection is enabled (i.e.

FlexRay Driver API function Fr\_EnableAbsoluteTimerIRQ() by:

with the parameters determined as described above. ⌋ ()

Fr\_AbsTimerIdx to FrIf\_AbsTimerIdx

may be called, see SWS\_FrIf\_05003. ⌋ ()

<span id="page-58-0"></span>**8.3.5 FrIf\_AckAbsoluteTimerIRQ**

*Service Name* FrIf\_AckAbsoluteTimerIRQ

FrIf\_Abs

)

uint8 FrIf\_CtrlIdx, uint8 FrIf\_AbsTimerIdx

**[SWS\_FrIf\_05246]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_EnableAbsoluteTimerIRQ has

FrIfDevErrorDetect equals ON), the function FrIf\_EnableAbsoluteTimerIRQ shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError

**[SWS\_FrIf\_05247]** ⌈The function FrIf\_EnableAbsoluteTimerIRQ shall wrap the

1. Translating (based on static FrIf module configuration) the FlexRay [CC](#page-10-4) index FrIf\_CtrlIdx into a tuple (FlexRay Driver | Driver-specific [CC](#page-10-4) index Fr\_CtrlIdx).

3. Calling Fr\_EnableAbsoluteTimerIRQ() of the determined FlexRay Driver module

Interface module has to be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service

**[SWS\_FrIf\_05248]** ⌈Caveats of FrIf\_EnableAbsoluteTimerIRQ: The FlexRay

Std\_ReturnType FrIf\_AckAbsoluteTimerIRQ (

*Reentrancy* non reentrant for the same FlexRay CC, reentrant for different FlexRay CCs

FrIf\_CtrlIdx Index of the FlexRay CC to address.

TimerIdx Index of the absolute timer to address.

*Available via* FrIf.h

service of the DET module. ⌋ ()

2. Setting parameters

**[SWS\_FrIf\_05029]**⌈

*[hex]* 0x21

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(inout)* None

*(in)*

⌋()

E\_OK: The call of the FlexRay Driver's API service has returned E\_

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in development

60 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Reentrancy* non reentrant for identical values of FrIf\_CtrlIdx, reentrant for different values of Fr

Std\_ReturnType FrIf\_StartCommunication (

*Parameters* 

*(out)* None

*Return value* Std\_-

*Available via* FrIf.h

2. Setting parameters

called, see SWS\_FrIf\_05003. ⌋ ()

<span id="page-59-0"></span>**8.3.6 FrIf\_StartCommunication**

*Service Name* FrIf\_StartCommunication

If\_CtrlIdx

)

*Sync/Async* Asynchronous

**[SWS\_FrIf\_05005]**⌈

*[hex]* 0x04

*Syntax*

*Service ID* 

⌋()

ReturnType

OK.

mode.

Driver API function Fr\_AckAbsoluteTimerIRQ() by:

Fr\_AbsTimerIdx to FrIf\_AbsTimerIdx

the parameters determined as described above. ⌋ ()

uint8 FrIf\_CtrlIdx

*Description* Wraps the FlexRay Driver API function Fr\_AckAbsoluteTimerIRQ()

**[SWS\_FrIf\_05258]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_AckAbsoluteTimerIRQ has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_AckAbsoluteTimerIRQ shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module. ⌋ ()

**[SWS\_FrIf\_05259]** ⌈The function FrIf\_AckAbsoluteTimerIRQ shall wrap the FlexRay

3. Calling Fr\_AckAbsoluteTimerIRQ() of the determined FlexRay Driver module with

**[SWS\_FrIf\_05260]** ⌈Caveats of FrIf\_AckAbsoluteTimerIRQ: The FlexRay Interface module has to be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service may be

1. Translating (based on static FrIf module configuration) the FlexRay [CC](#page-10-4) index FrIf\_CtrlIdx into a tuple (FlexRay Driver | Driver-specific [CC](#page-10-4) index Fr\_CtrlIdx).

E\_OK: The call of the FlexRay Driver's API service has returned E\_

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in development

-1) Translating (based on static FrIf module configuration) the FlexRay [CC](#page-10-4) index FrIf\_CtrlIdx into a tuple (FlexRay Driver | Driver-

-2) Calling Fr\_StartCommunication() of the determined FlexRay Driver module with the parameters determined as described

61 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

Std\_ReturnType FrIf\_HaltCommunication (

uint8 FrIf\_CtrlIdx

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(inout)* None

*(out)* None

*Available via* FrIf.h

⌋(SRS\_Fr\_05015)

Std\_- Return-Type

*(in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

OK.

mode.

Driver API function Fr\_StartCommunication() by:

above. ⌋ ()

called, see SWS\_FrIf\_05003⌋ ()

<span id="page-60-0"></span>**8.3.7 FrIf\_HaltCommunication**

*Service Name* FrIf\_HaltCommunication

)

**[SWS\_FrIf\_05006]**⌈

*Service ID* 0x05

*Syntax*

*Description* Wraps the FlexRay Driver API function Fr\_StartCommunication().

specific [CC](#page-10-4) index Fr\_CtrlIdx).

**[SWS\_FrIf\_05161]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_StartCommunication has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_StartCommunication shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module. ⌋ ()

**[SWS\_FrIf\_05162]** ⌈The function FrIf\_StartCommunication shall wrap the FlexRay

**[SWS\_FrIf\_05163]** ⌈Caveats of FrIf\_StartCommunication: The FlexRay Interface module has to be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service may be

62 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Reentrancy* non reentrant for identical values of FrIf\_CtrlIdx, reentrant for different values of Fr

E\_OK: The call of the FlexRay Driver's API service has returned E\_

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in development

-1) Translating (based on static FrIf module configuration) the FlexRay [CC](#page-10-4) index FrIf\_CtrlIdx into a tuple (FlexRay Driver | Driver-

-2) Calling Fr\_HaltCommunication() of the determined FlexRay Driver module with the parameters determined as described

*[hex]*

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(inout)* None

*(out)* None

*Available via* FrIf.h

*Sync/Async* Asynchronous

If\_CtrlIdx

Std\_- Return-Type

⌋(SRS\_BSW\_00336, SRS\_Fr\_05063)

Driver API function Fr\_HaltCommunication() by:

above. ⌋ ()

called, see SWS\_FrIf\_05003⌋ ()

<span id="page-61-0"></span>**8.3.8 FrIf\_AbortCommunication**

**[SWS\_FrIf\_05007]**⌈

*(in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

OK.

mode.

*Description* Wraps the FlexRay Driver API function Fr\_HaltCommunication().

specific [CC](#page-10-4) index Fr\_CtrlIdx).

**[SWS\_FrIf\_05164]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_HaltCommunication has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_HaltCommunication shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module. ⌋ ()

**[SWS\_FrIf\_05165]** ⌈The function FrIf\_HaltCommunication shall wrap the FlexRay

**[SWS\_FrIf\_05166]** ⌈Caveats of FrIf\_HaltCommunication: The FlexRay Interface module has to be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service may be

63 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

**[SWS\_FrIf\_05169]** ⌈Caveats of FrIf\_AbortCommunication: The FlexRay Interface module has to be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service may be

*Service Name* FrIf\_AbortCommunication

If\_CtrlIdx

Std\_- Return-Type

)

uint8 FrIf\_CtrlIdx

*(in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

OK.

mode.

Driver API function Fr\_AbortCommunication() by:

above. ⌋ ()

called, see SWS\_FrIf\_05003⌋ ()

*Description* Wraps the FlexRay Driver API function Fr\_AbortCommunication().

specific [CC](#page-10-4) index Fr\_CtrlIdx).

**[SWS\_FrIf\_05167]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_AbortCommunication has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_AbortCommunication shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module. ⌋ ()

**[SWS\_FrIf\_05168]** ⌈The function FrIf\_AbortCommunication shall wrap the FlexRay

Std\_ReturnType FrIf\_AbortCommunication (

*Reentrancy* non reentrant for identical values of FrIf\_CtrlIdx, reentrant for different values of Fr

E\_OK: The call of the FlexRay Driver's API service has returned E\_

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in development

-1) Translating (based on static FrIf module configuration) the FlexRay [CC](#page-10-4) index FrIf\_CtrlIdx into a tuple (FlexRay Driver | Driver-

-2) Calling Fr\_AbortCommunication() of the determined FlexRay Driver module with the parameters determined as described

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(inout)* None

*(out)* None

*Available via* FrIf.h

⌋(SRS\_Fr\_05016)

*[hex]* 0x06

*Sync/Async* Synchronous

64 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

<span id="page-63-0"></span>**8.3.9 FrIf\_GetState**

**[SWS\_FrIf\_05170]**⌈

*[hex]* 0x07

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

⌋()

*Service Name* FrIf\_GetState

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*(inout)* None

*Available via* FrIf.h

SWS\_FrIf\_05003⌋ ()

*Return value* Std\_Return-

Type

*Description* Get current FrIf state.

)

Std\_ReturnType FrIf\_GetState (

FrIf\_StateType\* FrIf\_StatePtr

*(out)* FrIf\_StatePtr Pointer to a memory location where the retrieved FrIfState will be

**[SWS\_FrIf\_05171]** ⌈If parameter FrIf\_ClstIdx of FrIf\_GetState has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON),

FRIF\_E\_INV\_CLST\_IDX to the Det\_ReportError service of the DET module. ⌋ ()

**[SWS\_FrIf\_05172]** ⌈If parameter FrIf\_StatePtr of FrIf\_GetState equals NULL\_PTR and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON),

FRIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET module. ⌋ ()

**[SWS\_FrIf\_05173]** ⌈Caveats of FrIf\_GetState: The FlexRay Interface module has to

be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service may be called, see

State transition request was not accepted.

request was accepted.

E\_OK: Function was successfully executed. State transition

E\_NOT\_OK: Function execution failed due to detected errors.

uint8 FrIf\_ClstIdx,

*Parameters (in)* FrIf\_ClstIdx Index of the cluster addressed.

stored

the function FrIf\_GetState shall report development error code

the function FrIf\_GetState shall report development error code

65 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

<span id="page-64-0"></span>**8.3.10 FrIf\_SetState**

**[SWS\_FrIf\_05174]**⌈

*[hex]* 0x08

*Syntax*

*Service ID* 

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Available via* FrIf.h

SWS\_FrIf\_05003⌋ ()

*Return value* Std\_Return-

Type

*Description* Requests FrIf state machine transition.

the function FrIf\_SetState shall report development error code

ON), the function FrIf\_SetState shall report development error code

*Service Name* FrIf\_SetState

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

FrIf\_State

)

Std\_ReturnType FrIf\_SetState (

FrIf\_ClstIdx Index of the cluster addressed.

Transition Requested FrIf state transition.

request was accepted.

**[SWS\_FrIf\_05175]** ⌈If parameter FrIf\_ClstIdx of FrIf\_SetState has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON),

FRIF\_E\_INV\_CLST\_IDX to the Det\_ReportError service of the DET module. ⌋ ()

**[SWS\_FrIf\_05037]** ⌈If parameter FrIf\_StateTransition of FrIf\_SetState has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals

FRIF\_E\_INV\_FRIF\_STATE to the Det\_ReportError service of the DET module.⌋ ()

be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service may be called, see

**[SWS\_FrIf\_05176]** ⌈Caveats of FrIf\_SetState: The FlexRay Interface module has to

FrIf\_StateTransitionType FrIf\_StateTransition

E\_OK: Function was successfully executed. State transition

State transition request was not accepted.

E\_NOT\_OK: Function execution failed due to detected errors.

uint8 FrIf\_ClstIdx,

66 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

<span id="page-65-0"></span>**8.3.11 FrIf\_SetWakeupChannel**

*Service Name* FrIf\_SetWakeupChannel

If\_CtrlIdx

FrIf\_Chnl Idx

Std\_- Return-Type

)

Std\_ReturnType FrIf\_SetWakeupChannel (

FrIf\_CtrlIdx Index of the FlexRay CC to address.

controller FrIf\_CtrlIdx.

*Reentrancy* non reentrant for identical values of FrIf\_CtrlIdx, reentrant for different values of Fr

*Description* Wraps the FlexRay Driver API function Fr\_SetWakeupChannel(). The enum value

**[SWS\_FrIf\_05500]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_SetWakeupChannel has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_SetWakeupChannel shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module. ⌋ ()

**[SWS\_FrIf\_05177]** ⌈If parameter FrIf\_ChnlIdx of FrIf\_SetWakeupChannel has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_SetWakeupChannel shall report development error code FRIF\_E\_INV\_CHNL\_IDX to the Det\_ReportError service of the DET module. ⌋

Index of the FlexRay Channel to address in scope of the FlexRay

E\_OK: The call of the FlexRay Driver's API service has returned E\_

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in development

Fr\_ChannelType FrIf\_ChnlIdx

uint8 FrIf\_CtrlIdx,

OK.

mode.

"FR\_CHANNEL\_AB" shall not be used.

**[SWS\_FrIf\_05010]**⌈

*[hex]* 0x09

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

⌋()

()

*(inout)* None

*(out)* None

*Available via* FrIf.h

*(in)*

67 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Reentrancy* non reentrant for identical values of FrIf\_CtrlIdx, reentrant for different values of Fr

E\_OK: The call of the FlexRay Driver's API service has returned E\_

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in development

**[SWS\_FrIf\_05178]** ⌈The function FrIf\_SetWakeupChannel shall wrap the FlexRay

-2) Setting parameters Fr\_ChnlIdx to FrIf\_ChnlIdx

**[SWS\_FrIf\_05179]** ⌈Caveats of FrIf\_SetWakeupChannel: The FlexRay Interface module has to be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service may be

specific [CC](#page-10-4) index Fr\_CtrlIdx).

Std\_ReturnType FrIf\_SendWUP (

uint8 FrIf\_CtrlIdx

*(in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

OK.

mode.

*Description* Wraps the FlexRay Driver API function Fr\_SendWUP().

-1) Translating (based on static FrIf module configuration) the FlexRay [CC](#page-10-4) index FrIf\_CtrlIdx into a tuple (FlexRay Driver | Driver-

-3) Calling Fr\_SetWakeupChannel() of the determined FlexRay Driver module with the parameters determined as described

Driver API function Fr\_SetWakeupChannel() by:

above. ⌋ ()

called, see SWS\_FrIf\_05003. ⌋ ()

<span id="page-66-0"></span>**8.3.12 FrIf\_SendWUP**

**[SWS\_FrIf\_05011]**⌈

*[hex]* 0x0a

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(inout)* None

*(out)* None

*Available via* FrIf.h

⌋(SRS\_Fr\_05018)

*Service Name* FrIf\_SendWUP

*Sync/Async* Asynchronous

)

If\_CtrlIdx

Std\_- Return-Type

68 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

development mode.

POCStatusPtr Pointer to a memory location where output value will be stored.

E\_OK: The call of the FlexRay Driver's API service has returned

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in

*Reentrancy* non reentrant for identical values of FrIf\_CtrlIdx, reentrant for different values of Fr

**[SWS\_FrIf\_05180]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_SendWUP has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON),

**[SWS\_FrIf\_05181]** ⌈The function FrIf\_SendWUP shall wrap the FlexRay Driver API

Driver | Driver-specific [CC](#page-10-4) index Fr\_CtrlIdx).

**[SWS\_FrIf\_05182]** ⌈Caveats of FrIf\_SendWUP: The FlexRay Interface module has to be initialized with a call of [FrIf\\_Init](#page-53-1)() before this API service may be called, see

Std\_ReturnType FrIf\_GetPOCStatus (

Fr\_POCStatusType\* FrIf\_POCStatusPtr

uint8 FrIf\_CtrlIdx,

*(in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

E\_OK.

- 1) Translating (based on static FrIf module configuration) the FlexRay [CC](#page-10-4) index FrIf\_CtrlIdx into a tuple (FlexRay

- 2) Calling Fr\_SendWUP() of the determined FlexRay Driver module with the parameters determined as described above.

FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module. ⌋ ()

the function FrIf\_SendWUP shall report development error code

⌋ ()

function Fr\_SendWUP() by:

SWS\_FrIf\_05003. ⌋ ()

**[SWS\_FrIf\_05014]**⌈

*[hex]* 0x0d

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

*(inout)* None

*Return value* Std\_Return-

<span id="page-67-0"></span>**8.3.13 FrIf\_GetPOCStatus**

*Service Name* FrIf\_GetPOCStatus

)

If\_CtrlIdx

FrIf\_

Type

69 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Description* Wraps the FlexRay Driver API function Fr\_GetPOCStatus().

**[SWS\_FrIf\_05190]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_GetPOCStatus has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals

FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module. ⌋ ()

**[SWS\_FrIf\_05192]** ⌈The function FrIf\_GetPOCStatus shall wrap the FlexRay Driver

**[SWS\_FrIf\_05193]** ⌈Caveats of FrIf\_GetPOCStatus: The FlexRay Interface module has to be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service may be called, see

- 1) Translating (based on static FrIf module configuration) the FlexRay [CC](#page-10-4) index FrIf\_CtrlIdx into a tuple (FlexRay Driver | Driver-

- 2) Setting parameters Fr\_POCStatusPtr to FrIf\_POCStatusPtr - 3) Calling Fr\_GetPOCStatus() of the determined FlexRay Driver module with the parameters determined as described above. ⌋ ()

ON), the function FrIf\_GetPOCStatus shall report development error code

specific [CC](#page-10-4) index Fr\_CtrlIdx).

*Available via* FrIf.h

SWS\_FrIf\_05003. ⌋ ()

API function Fr\_GetPOCStatus() by:

⌋(SRS\_Fr\_05022)

70 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

**[SWS\_FrIf\_05194]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_GetGlobalTime has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals

FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module. ⌋ ()

ON), the function FrIf\_GetGlobalTime shall report development error code

<span id="page-69-0"></span>**8.3.14 FrIf\_GetGlobalTime**

*Service Name* FrIf\_GetGlobalTime

)

If\_CtrlIdx

FrIf\_Cycle

FrIf\_Macro

Type

Std\_ReturnType FrIf\_GetGlobalTime (

*Reentrancy* non reentrant for identical values of FrIf\_CtrlIdx, reentrant for different values of Fr

Ptr Pointer to a memory location where output value will be stored.

TickPtr Pointer to a memory location where output value will be stored.

Important Note: FrIf\_GetGlobalTime may be called within an exclusive area.

E\_OK: The call of the FlexRay Driver's API service has returned E\_

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in development

uint8 FrIf\_CtrlIdx, uint8\* FrIf\_CyclePtr, uint16\* FrIf\_MacroTickPtr

*(in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

OK.

mode.

*Description* Wraps the FlexRay Driver API function Fr\_GetGlobalTime().

**[SWS\_FrIf\_05015]**⌈

*[hex]* 0x0e

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

⌋()

*(inout)* None

*Return value* Std\_Return-

*Available via* FrIf.h

71 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

E\_OK: The call of the FlexRay Driver's API service has returned E\_

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in development

**[SWS\_FrIf\_05195]** ⌈The function FrIf\_GetGlobalTime shall wrap the FlexRay Driver

specific [CC](#page-10-4) index Fr\_CtrlIdx).

-3) Fr\_CylcePtr to FrIf\_CyclePtr

Std\_ReturnType FrIf\_AllowColdstart (

*Reentrancy* non reentrant for identical values of FrIf\_CtrlIdx, reentrant for different values of Fr

uint8 FrIf\_CtrlIdx

*(in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

OK.

mode.

*Description* Wraps the FlexRay Driver API function Fr\_AllowColdstart().

Fr\_MacroTickPtr to FrIf\_MacroTickPtr

**[SWS\_FrIf\_05196]** ⌈Caveats of FrIf\_GetGlobalTime: The FlexRay Interface module has to be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service may be called, see

-2) Setting parameters

-1) Translating (based on static FrIf module configuration) the FlexRay [CC](#page-10-4) index FrIf\_CtrlIdx into a tuple (FlexRay Driver | Driver-

-4) Calling Fr\_GetGlobalTime() of the determined FlexRay Driver module with the parameters determined as described above. ⌋ ()

API function Fr\_GetGlobalTime() by:

SWS\_FrIf\_05003. ⌋ ()

**[SWS\_FrIf\_05017]**⌈

*[hex]* 0x10

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*(inout)* None

*(out)* None

*Available via* FrIf.h

<span id="page-70-0"></span>**8.3.15 FrIf\_AllowColdstart**

*Service Name* FrIf\_AllowColdstart

)

If\_CtrlIdx

Std\_- Return-Type

*Sync/Async* Asynchronous

72 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

**[SWS\_FrIf\_05200]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_AllowColdstart has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals

FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module. ⌋ ()

**[SWS\_FrIf\_05201]** ⌈The function FrIf\_AllowColdstart shall wrap the FlexRay Driver

**[SWS\_FrIf\_05202]** ⌈Caveats: The FlexRay Interface module has to be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service may be called, see SWS\_FrIf\_05003. ⌋ ()

uint16 FrIf\_GetMacroticksPerCycle (

uint8 FrIf\_CtrlIdx

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

*Return value* uint16 Number of Macroticks per Cycle

*Description* Retrieves the amount of Macroticks per Cycle

-1) Translating (based on static FrIf module configuration) the FlexRay [CC](#page-10-4) index FrIf\_CtrlIdx into a tuple (FlexRay Driver | Driver-

-2) Calling Fr\_AllowColdstart() of the determined FlexRay Driver module with the parameters determined as described above. ⌋ ()

ON), the function FrIf\_AllowColdstart shall report development error code

specific [CC](#page-10-4) index Fr\_CtrlIdx).

⌋()

API function Fr\_AllowColdstart() by:

<span id="page-71-0"></span>**8.3.16 FrIf\_GetMacroticksPerCycle**

*Service ID [hex]* 0x11

*Parameters (inout)* None

*Parameters (out)* None

*Available via* FrIf.h

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* FrIf\_GetMacroticksPerCycle

)

**[SWS\_FrIf\_05018]**⌈

*Syntax*

⌋()

73 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

**[SWS\_FrIf\_05191]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_GetMacrotickDuration: has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_GetMacrotickDuration: shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module.

This API service of the FlexRay Interface retrieves duration of one Macrotick in nanoseconds of the FlexRay Cluster with index FrIf\_CtrlIdx out of the static

**[SWS\_FrIf\_05203]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_GetMacroticksPerCycle has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_GetMacroticksPerCycle shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module.

This API service of the FlexRay Interface retrieves the number of Macroticks per FlexRay Cycle of the FlexRay Cluster with index FrIf\_CtrlIdx out of the static

**[SWS\_FrIf\_05204]** ⌈Caveats of FrIf\_GetMacroticksPerCycle: The FlexRay Interface module has to be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service may be

uint16 FrIf\_GetMacrotickDuration (

uint8 FrIf\_CtrlIdx

*Parameters (in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

*Return value* uint16 Duration of one Macrotick in ns

*Description* Retrieves the Duration of a Macrotick in ns

configuration. ⌋ ()

**[SWS\_FrIf\_05019]**⌈

*Syntax*

⌋()

configuration. ⌋ ()

<span id="page-72-0"></span>called, see SWS\_FrIf\_05003. ⌋ ()

**8.3.17 FrIf\_GetMacrotickDuration**

*Service ID [hex]* 0x31

*Parameters (inout)* None

*Parameters (out)* None

*Available via* FrIf.h

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name* FrIf\_GetMacrotickDuration

)

74 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

**[SWS\_FrIf\_05207]** ⌈If the parameter FrIfAllowedDynamicSduLength is set to false and/or if the parameter FrIfImmediate is set to true for the passed TxPduId, the

**[SWS\_FrIf\_05205]** ⌈If parameter TxPduId of FrIf\_Transmit has an invalid value and if

development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_Transmit shall report development error code FRIF\_E\_INV\_TXPDUID

**[SWS\_FrIf\_05754]** ⌈Caveats of FrIf\_GetMacrotickDuration: The FlexRay Interface module has to be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service may be

Std\_ReturnType FrIf\_Transmit (

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Data.

FrIf\_Transmit() shall return E\_NOT\_OK in case the FrIf's state is

to the Det\_ReportError service of the DET module. ⌋ ()

TxPduId Identifier of the PDU to be transmitted

PduInfoPtr Length of and pointer to the PDU data and pointer to Meta

E\_OK: Transmit request has been accepted.

E\_NOT\_OK: Transmit request has not been accepted.

PduIdType TxPduId,

called, see SWS\_FrIf\_05003⌋ ()

*Service Name* FrIf\_Transmit

*Sync/Async* Synchronous

)

<span id="page-73-0"></span>**8.3.18 FrIf\_Transmit**

**[SWS\_FrIf\_05033]**⌈

*Service ID [hex]* 0x49

*(inout)* None

*Parameters (out)* None

*Available via* FrIf.h

FRIF\_STATE\_OFFLINE.

**[SWS\_FrIf\_05318]**

*Return value* Std\_Return-

Type

*Description* Requests transmission of a PDU.

*Parameters (in)*

*Parameters* 

⌋()

*Syntax*

75 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

Std\_ReturnType FrIf\_SetTransceiverMode (

Limited by static configuration [Configuration Parameter [FrIfCounterLimit,](#page-165-1) see FrIf06076]

Fr\_ChannelType FrIf\_ChnlIdx,

uint8 FrIf\_CtrlIdx,

passed SduDataPtr in parameter PduInfoPtr of FrIf\_Transmit shall be checked for NULL\_PTR in case development error detection is enabled (i.e. FrIfDevErrorDetect equals ON). If in this case the passed SduDataPtr equals NULL\_PTR, the function FrIf\_Transmit shall report the development error code FRIF\_E\_PARAM\_POINTER to

In case of decoupled transmission the PDU with index TxPduId is **not yet** passed to the underlying FlexRay Driver module for transmission. FrIf only remembers the

PDU's transmission request (increment TrigTxCounter5). This decoupling mechanism between the call of [FrIf\\_Transmit](#page-73-0)() and the execution of the FrIfCommunicationAction

<span id="page-74-1"></span> The upper layer [BSW](#page-10-2) module may operate asynchronously to the FlexRay Communication System and thus may call [FrIf\\_Transmit](#page-73-0)() at any point in time. The upper layer [BSW](#page-10-2) module must permanently buffer the PDU's payload date and must be able to handle a call of its [<UL\\_TriggerTransmit>](#page-117-0)() API service at

(from the [BSW'](#page-10-2)s point of view) any arbitrary point in time. ⌋ ()

PduInfoPtr shall be compared with the static configured length (see

**[SWS\_FrIf\_05208]** ⌈In case of immediate transmission the function FrIf\_Transmit shall pass the PDU (single PDU, no Update bit) to the underlying FlexRay Driver

"If parameter TxPduId is configured for an immediate PDU, and if configuration parameter FrIfAllowDynamicLSduLength is set to FALSE, the provided length in

If the length information does not match, FrIf\_Transmit() shall return E\_NOT\_OK and shall not perform the immediate PDU transmission. If development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_Transmit() shall report development error code FRIF\_E\_INV\_PDULENGTH to the Det\_ReportError service

**[SWS\_FrIf\_05209]** ⌈Caveats of FrIf\_Transmit: The FlexRay Interface module has to

be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service may be called, see

the Det\_ReportError service of the DET module.

(see FrIf06067) has some implications:

module immediately for transmission. ⌋ ()

**[SWS\_FrIf\_05757]** ⌈

ECUC\_FrIf\_06054).

of the DET module. ⌋ ()

SWS\_FrIf\_05003⌋ ()

**[SWS\_FrIf\_05034]**⌈

*Syntax*

 5

<span id="page-74-0"></span>**8.3.19 FrIf\_SetTransceiverMode**

*Service Name* FrIf\_SetTransceiverMode

76 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

FrTrcv\_TrcvModeType FrIf\_TrcvMode

FrIf\_CtrlIdx Index of the FlexRay CC to address.

controller FrIf\_CtrlIdx.

has returned E\_OK.

The enum value "FR\_CHANNEL\_AB" shall not be used.

**[SWS\_FrIf\_05210]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_SetTransceiverMode has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_SetTransceiverMode shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module. ⌋ ()

**[SWS\_FrIf\_05211]** ⌈If parameter FrIf\_ChnlIdx of FrIf\_SetTransceiverMode has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_SetTransceiverMode shall report development error code FRIF\_E\_INV\_CHNL\_IDX to the Det\_ReportError service of the DET module. ⌋

**[SWS\_FrIf\_05212]** ⌈The function FrIf\_SetTransceiverMode shall wrap the FlexRay

1. Translating (based on static FrIf module configuration) the tuple (FlexRay [CC](#page-10-4) index FrIf\_CtrlIdx | FlexRay Channel index FrIf\_ChnlIdx) into a tuple (FlexRay

Transceiver Driver | Driver-specific Transceiver index FrTrcv\_TrcvIdx).

Transceiver Driver API function FrTrcv\_SetTransceiverMode() by:

service has returned E\_NOT\_OK.

*Description* Wraps the FlexRay Transceiver Driver API function FrTrcv\_SetTransceiverMode().

Mode Transceiver mode to be set.

FrIf\_ChnlIdx Index of the FlexRay Channel to address in scope of the FlexRay

E\_OK: The call of the FlexRay Transceiver Driver's API service

E\_NOT\_OK: The call of the FlexRay Transceiver Driver's API

)

FrIf\_Trcv

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* FrIf.h

2. Setting parameters

FrTrcv\_TrcvMode to FrIf\_TrcvMode

⌋(SRS\_Fr\_05039)

()

*Return value* Std\_Return-

Type

*(in)*

*[hex]* 0x13

*Sync/Async* Synchronous

*Reentrancy* Reentrant

77 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

**[SWS\_FrIf\_05214]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_GetTransceiverMode has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_GetTransceiverMode shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module. ⌋ ()

3. Calling FrTrcv\_SetTransceiverMode() of the determined FlexRay Driver module

**[SWS\_FrIf\_05213]** ⌈Caveats of FrIf\_SetTransceiverMode: The FlexRay Interface module has to be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service may be

Std\_ReturnType FrIf\_GetTransceiverMode (

FrTrcv\_TrcvModeType\* FrIf\_TrcvModePtr

FrIf\_CtrlIdx Index of the FlexRay CC to address.

controller FrIf\_CtrlIdx.

has returned E\_OK.

The enum value "FR\_CHANNEL\_AB" shall not be used.

service has returned E\_NOT\_OK.

*Description* Wraps the FlexRay Transceiver Driver API function FrTrcv\_GetTransceiverMode().

FrIf\_ChnlIdx Index of the FlexRay Channel to address in scope of the FlexRay

Ptr Pointer to a memory location where output value will be stored.

E\_OK: The call of the FlexRay Transceiver Driver's API service

E\_NOT\_OK: The call of the FlexRay Transceiver Driver's API

Fr\_ChannelType FrIf\_ChnlIdx,

uint8 FrIf\_CtrlIdx,

with the parameters determined as described above. ⌋ ()

called, see SWS\_FrIf\_05003. ⌋ ()

<span id="page-76-0"></span>**8.3.20 FrIf\_GetTransceiverMode**

*Service Name* FrIf\_GetTransceiverMode

)

**[SWS\_FrIf\_05035]**⌈

*[hex]* 0x14

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*Available via* FrIf.h

⌋(SRS\_Fr\_05157)

*Return value* Std\_Return-

Type

FrIf\_TrcvMode

*(in)*

*(out)*

78 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

stored.

**[SWS\_FrIf\_05215]** ⌈If parameter FrIf\_ChnlIdx of FrIf\_GetTransceiverMode has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_GetTransceiverMode shall report development error code FRIF\_E\_INV\_CHNL\_IDX to the Det\_ReportError service of the DET module. ⌋

**[SWS\_FrIf\_05216]** ⌈The function FrIf\_GetTransceiverMode shall wrap the FlexRay

3. Calling FrTrcv\_GetTransceiverMode() of the determined FlexRay Driver module

**[SWS\_FrIf\_05217]** ⌈Caveats of FrIf\_GetTransceiverMode: The FlexRay Interface module has to be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service may be

Std\_ReturnType FrIf\_GetTransceiverWUReason (

FrIf\_CtrlIdx Index of the FlexRay CC to address.

FrIf\_ChnlIdx Index of the FlexRay Channel to address in scope of the Flex

Pointer to a memory location where output value will be

Ray controller FrIf\_CtrlIdx.

FrTrcv\_TrcvWUReasonType\* FrIf\_TrcvWUReasonPtr

1. Translating (based on static FrIf module configuration) the tuple (FlexRay [CC](#page-10-4) index FrIf\_CtrlIdx | FlexRay Channel index FrIf\_ChnlIdx) into a tuple (FlexRay

Transceiver Driver | Driver-specific Transceiver index FrTrcv\_TrcvIdx).

Transceiver Driver API function FrTrcv\_GetTransceiverMode() by:

with the parameters determined as described above. ⌋ ()

FrTrcv\_TrcvModePtr to FrIf\_TrcvModePtr

()

2. Setting parameters

**[SWS\_FrIf\_05036]**⌈

*[hex]* 0x15

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

FrIf\_Trcv WUReasonPtr

*(in)*

*(out)*

called, see SWS\_FrIf\_05003. ⌋ ()

)

<span id="page-77-0"></span>**8.3.21 FrIf\_GetTransceiverWUReason**

*Service Name* FrIf\_GetTransceiverWUReason

uint8 FrIf\_CtrlIdx,

Fr\_ChannelType FrIf\_ChnlIdx,

E\_OK: The call of the FlexRay Transceiver Driver's API

E\_NOT\_OK: The call of the FlexRay Transceiver Driver's

service has returned E\_OK.

WUReason(). The enum value "FR\_CHANNEL\_AB" shall not be used.

*Description* Wraps the FlexRay Transceiver Driver API function FrTrcv\_GetTransceiver

**[SWS\_FrIf\_05218]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_GetTransceiverWUReason has

**[SWS\_FrIf\_05219]** ⌈If parameter FrIf\_ChnlIdx of FrIf\_GetTransceiverWUReason has

FrIfDevErrorDetect equals ON), the function FrIf\_GetTransceiverWUReason shall report development error code FRIF\_E\_INV\_CHNL\_IDX to the Det\_ReportError

**[SWS\_FrIf\_05220]** ⌈The function FrIf\_GetTransceiverWUReason shall wrap the FlexRay Transceiver Driver API function FrTrcv\_GetTransceiverWUReason() by: 1. Translating (based on static FrIf module configuration) the tuple (FlexRay [CC](#page-10-4) index FrIf\_CtrlIdx | FlexRay Channel index FrIf\_ChnlIdx) into a tuple (FlexRay

Transceiver Driver | Driver-specific Transceiver index FrTrcv\_TrcvIdx).

module with the parameters determined as described above. ⌋ ()

3. Calling FrTrcv\_GetTransceiverWUReason() of the determined FlexRay Driver

**[SWS\_FrIf\_05221]** ⌈Caveats of FrIf\_GetTransceiverWUReason: The FlexRay Interface module has to be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service

FrIfDevErrorDetect equals ON), the function FrIf\_GetTransceiverWUReason shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError

an invalid value and if development error detection is enabled (i.e.

an invalid value and if development error detection is enabled (i.e.

FrTrcv\_TrcvWUReasonPtr to FrIf\_WUReasonPtr

uint8 FrIf\_CtrlIdx,

Fr\_ChannelType FrIf\_ChnlIdx

<span id="page-78-0"></span>may be called, see SWS\_FrIf\_05003. ⌋ ()

**8.3.22 FrIf\_ClearTransceiverWakeup**

*Service Name* FrIf\_ClearTransceiverWakeup

)

API service has returned E\_NOT\_OK.

79 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

Std\_ReturnType FrIf\_ClearTransceiverWakeup (

*Return value* Std\_ReturnType

⌋(SRS\_BSW\_00375, SRS\_Fr\_05158)

service of the DET module. ⌋ ()

service of the DET module. ⌋ ()

2. Setting parameters

**[SWS\_FrIf\_05039]**⌈

*Service ID* 0x18

*Syntax*

*Available via* FrIf.h

80 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

Interface module has to be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service

*[hex]*

*(in)*

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* FrIf.h

⌋(SRS\_Fr\_05161)

module. ⌋ ()

*Return value* Std\_Return-

service of the DET module. ⌋ ()

Type

*Sync/Async* Synchronous

FrIf\_CtrlIdx Index of the FlexRay CC to address.

controller FrIf\_CtrlIdx.

has returned E\_OK.

*Description* Wraps the FlexRay Transceiver Driver API function FrTrcv\_ClearTransceiver

service has returned E\_NOT\_OK.

Wakeup(). The enum value "FR\_CHANNEL\_AB" shall not be used.

**[SWS\_FrIf\_05230]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_ClearTransceiverWakeup has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_ClearTransceiverWakeup shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET

**[SWS\_FrIf\_05231]** ⌈If parameter FrIf\_ChnlIdx of FrIf\_ClearTransceiverWakeup has

FrIfDevErrorDetect equals ON), the function FrIf\_ClearTransceiverWakeup shall report development error code FRIF\_E\_INV\_CHNL\_IDX to the Det\_ReportError

**[SWS\_FrIf\_05232]** ⌈The function FrIf\_ClearTransceiverWakeup shall wrap the FlexRay Transceiver Driver API function FrTrcv\_ClearTransceiverWakeup() by:

specific Transceiver index FrTrcv\_TrcvIdx).

**[SWS\_FrIf\_05233]** ⌈Caveats of FrIf\_ClearTransceiverWakeup: The FlexRay

-1) Translating (based on static FrIf module configuration) the tuple (FlexRay [CC](#page-10-4) index FrIf\_CtrlIdx | FlexRay Channel index FrIf\_ChnlIdx) into a tuple (FlexRay Transceiver Driver | Driver-

-2) Calling FrTrcv\_ClearTransceiverWakeup() of the determined FlexRay Driver module with the parameters determined as

an invalid value and if development error detection is enabled (i.e.

described above. ⌋ ()

may be called, see SWS\_FrIf\_05003. ⌋ ()

FrIf\_ChnlIdx Index of the FlexRay Channel to address in scope of the FlexRay

E\_OK: The call of the FlexRay Transceiver Driver's API service

E\_NOT\_OK: The call of the FlexRay Transceiver Driver's API

*Reentrancy* Reentrant

81 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

<span id="page-80-0"></span>**8.3.23 FrIf\_CancelAbsoluteTimer**

*Service Name* FrIf\_CancelAbsoluteTimer

FrIf\_Abs

ReturnType

Driver API function Fr\_CancelAbsoluteTimer() by:

above. ⌋ ()

specific [CC](#page-10-4) index Fr\_CtrlIdx).

OK.

mode.

*Description* Wraps the FlexRay Driver API function Fr\_CancelAbsoluteTimer() .

**[SWS\_FrIf\_05240]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_CancelAbsoluteTimer has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_CancelAbsoluteTimer shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module. ⌋ ()

**[SWS\_FrIf\_05241]** ⌈The function FrIf\_CancelAbsoluteTimer shall wrap the FlexRay

)

Std\_ReturnType FrIf\_CancelAbsoluteTimer (

*Reentrancy* non reentrant for the same FlexRay CC, reentrant for different FlexRay CCs

E\_OK: The call of the FlexRay Driver's API service has returned E\_

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in development

-1) Translating (based on static FrIf module configuration) the FlexRay [CC](#page-10-4) index FrIf\_CtrlIdx into a tuple (FlexRay Driver | Driver-

-3) Calling Fr\_CancleAbsoluteTimer() of the determined FlexRay Driver module with the parameters determined as described

-2) Setting parameters Fr\_AbsTimerIdx to FrIf\_AbsTimerIdx

FrIf\_CtrlIdx Index of the FlexRay CC to address.

TimerIdx Index of the absolute timer to address.

uint8 FrIf\_CtrlIdx, uint8 FrIf\_AbsTimerIdx

**[SWS\_FrIf\_05023]**⌈

*[hex]* 0x1b

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_-

*Available via* FrIf.h

*(in)*

⌋()

82 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

**[SWS\_FrIf\_05242]** ⌈Caveats of FrIf\_CancelAbsoluteTimer: The FlexRay Interface module has to be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service may be

called, see SWS\_FrIf\_05003. ⌋ ()

83 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

**[SWS\_FrIf\_05252]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_GetAbsoluteTimerIRQStatus has

FrIfDevErrorDetect equals ON), the function FrIf\_GetAbsoluteTimerIRQStatus shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError

**[SWS\_FrIf\_05253]** ⌈The function FrIf\_GetAbsoluteTimerIRQStatus shall wrap the

1. Translating (based on static FrIf module configuration) the FlexRay [CC](#page-10-4) index FrIf\_CtrlIdx into a tuple (FlexRay Driver | Driver-specific [CC](#page-10-4) index Fr\_CtrlIdx).

<span id="page-82-0"></span>**8.3.24 FrIf\_GetAbsoluteTimerIRQStatus**

*Service Name* FrIf\_GetAbsoluteTimerIRQStatus

)

FrIf\_Abs

FrIf\_

Type

uint8 FrIf\_CtrlIdx, uint8 FrIf\_AbsTimerIdx, boolean\* FrIf\_IRQStatusPtr

Std\_ReturnType FrIf\_GetAbsoluteTimerIRQStatus (

*Reentrancy* non reentrant for the same FlexRay CC, reentrant for different FlexRay CCs

FrIf\_CtrlIdx Index of the FlexRay CC to address.

TimerIdx Index of the absolute timer to address.

development mode.

*Description* Wraps the FlexRay Driver API function Fr\_GetAbsoluteTimerIRQStatus()

OK.

an invalid value and if development error detection is enabled (i.e.

FlexRay Driver API function Fr\_GetAbsoluteTimerIRQStatus() by:

Fr\_AbsTimerIdx to FrIf\_AbsTimerIdx

IRQStatusPtr Pointer to a memory location where output value will be stored.

E\_OK: The call of the FlexRay Driver's API service has returned E\_

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in

**[SWS\_FrIf\_05027]**⌈

*[hex]* 0x1f

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*Return value* Std\_Return-

service of the DET module. ⌋ ()

2. Setting parameters

*Available via* FrIf.h

*(in)*

*(out)*

⌋()

84 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

**[SWS\_FrIf\_05264]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_DisableAbsoluteTimerIRQ has

FrIfDevErrorDetect equals ON), the function FrIf\_DisableAbsoluteTimerIRQ shall

E\_OK: The call of the FlexRay Driver's API service has returned E\_

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in development

Fr\_IRQStatusPtr to FrIf\_IRQStatusPtr

may be called, see SWS\_FrIf\_05003. ⌋ ()

<span id="page-83-0"></span>**8.3.25 FrIf\_DisableAbsoluteTimerIRQ**

*Service Name* FrIf\_DisableAbsoluteTimerIRQ

)

FrIf\_Abs

ReturnType

OK.

mode.

an invalid value and if development error detection is enabled (i.e.

uint8 FrIf\_CtrlIdx, uint8 FrIf\_AbsTimerIdx

**[SWS\_FrIf\_05031]**⌈

*[hex]* 0x23

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_-

*Available via* FrIf.h

*(in)*

⌋()

3. Calling Fr\_GetAbsoluteTimerIRQStatus() of the determined FlexRay Driver

**[SWS\_FrIf\_05254]** ⌈Caveats of FrIf\_GetAbsoluteTimerIRQStatus: The FlexRay Interface module has to be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service

Std\_ReturnType FrIf\_DisableAbsoluteTimerIRQ (

*Reentrancy* non reentrant for the same FlexRay CC, reentrant for different FlexRay CCs

FrIf\_CtrlIdx Index of the FlexRay CC to address.

TimerIdx Index of the absolute timer to address.

*Description* Wraps the FlexRay Driver API function Fr\_DisableAbsoluteTimerIRQ().

module with the parameters determined as described above. ⌋ ()

85 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError

**[SWS\_FrIf\_05266]** ⌈Caveats of FrIf\_DisableAbsoluteTimerIRQ: The FlexRay

uint32 FrIf\_GetCycleLength (

*(in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

*Return value* uint32 Time in unit of nanoseconds

uint8 FrIf\_CtrlIdx

Interface module has to be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service

*Reentrancy* Non Reentrant for the same FlexRay CC, reentrant for different FlexRay CCs

*Description* This API returns the configured time of the configuration parameter "GdCycle" in nanoseconds for the FlexRay controller with index FrIf\_CtrlIdx.

**[SWS\_FrIf\_05237]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_GetCycleLength has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals

ON), the function FrIf\_GetCycleLength shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module. ⌋ ()

service of the DET module. ⌋ ()

<span id="page-84-0"></span>**8.3.26 FrIf\_GetCycleLength**

*Service Name* FrIf\_GetCycleLength

)

**[SWS\_FrIf\_05239]**⌈

*[hex]* 0x3a

*(inout)* None

*(out)* None

*Available via* FrIf.h

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

⌋()

may be called, see SWS\_FrIf\_05003. ⌋ ()

86 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

**[SWS\_FrIf\_05238]** ⌈Caveats of FrIf\_GetCycleLength: The FlexRay Interface module has to be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service may be called, see

SWS\_FrIf\_05003. ⌋ ()

87 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

(derived from configuration parameter FrIfAllSlotsSupport, see ECUC\_FrIf\_06108) ⌋

**[SWS\_FrIf\_05706]** ⌈If development error detection for the FrIf module is enabled: if the function FrIf\_AllSlots is called before the FrIf was initialized successfully, the function FrIf\_AllSlots shall raise the development error FRIF\_E\_UNINIT and return

E\_OK: The call of the FlexRay Driver's API service has returned E\_

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in development

<span id="page-86-0"></span>**8.4 Optional Function Definitions**

Std\_ReturnType FrIf\_AllSlots (

uint8 FrIf\_CtrlIdx

*(in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

OK.

mode.

*Description* Wraps the FlexRay Driver API function Fr\_AllSlots

**[SWS\_FrIf\_05412]** ⌈The function FrIf\_AllSlots shall be pre compile time configurable ON/OFF by the configuration parameter FrIfAllSlotsSupport

<span id="page-86-1"></span>**8.4.1 FrIf\_AllSlots**

**[SWS\_FrIf\_05020]**⌈

*[hex]* 0x33

*(inout)* None

*(out)* None

*Available via* FrIf.h

E\_NOT\_OK. ⌋ ()

Std\_- Return-Type

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

⌋()

()

*Service Name* FrIf\_AllSlots

*Sync/Async* Synchronous

*Reentrancy* non reentrant

)

88 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

**[SWS\_FrIf\_05707]** ⌈If development error detection for the Fr module is enabled: the

function FrIf\_AllSlots shall check the parameter FrIf\_CtrlIdx for being valid. If FrIf\_CtrlIdx is invalid, the function FrIf\_AllSlots shall raise the development error

Std\_ReturnType FrIf\_GetChannelStatus (

*Parameters (in)* FrIf\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Interface.

shall be stored.

shall be stored.

*Description* Wraps the FlexRay Driver API function Fr\_GetChannelStatus() and gets the

**[SWS\_FrIf\_05413]** ⌈The function FrIf\_GetChannelStatus shall be pre compile time

(derived from configuration parameter FrIfGetGetChannelStatusSupport, see

*Return value* Std\_ReturnType E\_OK: API call finished successfully. E\_NOT\_OK: API call aborted due to errors.

Address where the bitcoded channel A status information

Address where the bitcoded channel B status information

uint16\* FrIf\_ChannelAStatusPtr, uint16\* FrIf\_ChannelBStatusPtr

uint8 FrIf\_CtrlIdx,

FRIF\_E\_INV\_CTRL\_IDX and return E\_NOT\_OK. ⌋ ()

<span id="page-87-0"></span>**8.4.2 FrIf\_GetChannelStatus** 

*Service Name* FrIf\_GetChannelStatus

)

*Reentrancy* Non Reentrant for the same device

FrIf\_Channel AStatusPtr

FrIf\_Channel BStatusPtr

channel status information.

configurable ON/OFF by the configuration parameter

**[SWS\_FrIf\_05030]**⌈

*Service ID [hex]* 0x26

*(inout)* None

*Available via* FrIf.h

ECUC\_FrIf\_06105) ⌋ ()

FrIfGetGetChannelStatusSupport

*Sync/Async* Synchronous

*Syntax*

*Parameters* 

*Parameters* 

*(out)*

⌋()

89 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

**[SWS\_FrIf\_05414]** ⌈The function FrIf\_GetClockCorrection shall be pre compile time configurable ON/OFF by the configuration parameter FrIfGetClockCorrectionSupport

(derived from configuration parameter FrIfGetClockCorrectionSupport, see

**[SWS\_FrIf\_05708]** ⌈If development error detection for the FrIf module is enabled: if the function FrIf\_GetChannelStatus is called before the FrIf module was initialized successfully, the function FrIf\_GetChannelStatus shall raise the development error

**[SWS\_FrIf\_05709]** ⌈If development error detection for the FrIf module is enabled: the function FrIf\_GetChannelStatus shall check the parameter FrIf\_CtrlIdx for being valid.

If FrIf\_CtrlIdx is invalid, the function FrIf\_GetChannelStatus shall raise the development error FRIF\_E\_INV\_CTRL\_IDX and return E\_NOT\_OK. ⌋ ()

Std\_ReturnType FrIf\_GetClockCorrection (

*Parameters (in)* FrIf\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Interface.

stored.

stored.

*Return value* Std\_ReturnType E\_OK: API call finished successfully. E\_NOT\_OK: API call aborted due to errors.

*Description* Wraps the FlexRay Driver API function Fr\_GetClockCorrection () and gets the

Address where the current rate correction value shall be

Address where the current offset correction value shall be

sint16\* FrIf\_RateCorrectionPtr, sint32\* FrIf\_OffsetCorrectionPtr

uint8 FrIf\_CtrlIdx,

FRIF\_E\_UNINIT and return E\_NOT\_OK. ⌋ ()

<span id="page-88-0"></span>**8.4.3 FrIf\_GetClockCorrection**

*Service Name* FrIf\_GetClockCorrection

)

Ptr

FrIf\_Offset CorrectionPtr

*Reentrancy* Non Reentrant for the same device

FrIf\_RateCorrection

current clock correction values.

**[SWS\_FrIf\_05071]**⌈

*Service ID [hex]* 0x29

*(inout)* None

*Available via* FrIf.h

*Sync/Async* Synchronous

*Syntax*

*Parameters* 

*Parameters* 

*(out)*

⌋()

90 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

FrIf\_ Address the list of syncframes on channel B within the even

syncframe has been seen.

FrIf\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Interface.

those arrays than granted by this parameter.

Size of the arrays passed via parameters: FrIf\_ChannelAEvenListPtr FrIf\_ChannelBEvenListPtr FrIf\_ChannelAOddListPtr FrIf\_Channel BOddListPtr. The service must ensure to not write more entries into

Address the list of syncframes on channel A within the even communication cycle is written to. The exact number of elements written to the list is limited by parameter FrIf\_ListSize. Unused list elements are filled with the value '0' to indicate that no more

**[SWS\_FrIf\_05711]** ⌈If development error detection for the FrIf module is enabled: if

successfully, the function FrIf\_GetClockCorrection shall raise the development error

**[SWS\_FrIf\_05712]** ⌈If development error detection for the FrIf module is enabled: the function FrIf\_GetClockCorrection shall check the parameter FrIf\_CtrlIdx for being valid. If FrIf\_CtrlIdx is invalid, the function FrIf\_GetClockCorrection shall raise the

the function FrIf\_GetClockCorrection is called before the FrIf was initialized

development error FRIF\_E\_INV\_CTRL\_IDX and return E\_NOT\_OK. ⌋ ()

Std\_ReturnType FrIf\_GetSyncFrameList (

uint16\* FrIf\_ChannelAEvenListPtr, uint16\* FrIf\_ChannelBEvenListPtr, uint16\* FrIf\_ChannelAOddListPtr, uint16\* FrIf\_ChannelBOddListPtr

uint8 FrIf\_CtrlIdx, uint8 FrIf\_ListSize,

ECUC\_FrIf\_06106) ⌋ ()

FRIF\_E\_UNINIT and return E\_NOT\_OK. ⌋ ()

<span id="page-89-0"></span>**8.4.4 FrIf\_GetSyncFrameList**

*Name* FrIf\_GetSyncFrameList

)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant for the same device

FrIf\_List Size

FrIf\_ Channel AEvenList Ptr

**[SWS\_FrIf\_05072]**⌈

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

*(inout)* None

*(in)*

*[hex]* 0x2a

communication cycle is written to. The exact number of elements written to the list is limited by parameter FrIf\_ListSize. Unused list elements are filled with the value '0' to indicate that no more

Address the list of syncframes on channel A within the odd communication cycle is written to. The exact number of elements written to the list is limited by parameter FrIf\_ListSize. Unused list elements are filled with the value '0' to indicate that no more

Address the list of syncframes on channel B within the odd communication cycle is written to. The exact number of elements written to the list is limited by parameter FrIf\_ListSize. Unused list elements are filled with the value '0' to indicate that no more

Wraps the FlexRay Driver API function Fr\_GetSyncFrameList and gets a list of syncframes received or transmitted on channel A and channel B via the even and

**[SWS\_FrIf\_05415]** ⌈The function FrIf\_GetSyncFrameList shall be pre compile time configurable ON/OFF by the configuration parameter FrIfGetSyncFrameListSupport

**[SWS\_FrIf\_05715]** ⌈If development error detection for the FrIf module is enabled: if

successfully, the function FrIf\_GetSyncFrameList shall raise the development error

**[SWS\_FrIf\_05716]** ⌈If development error detection for the FrIf module is enabled: the function FrIf\_GetSyncFrameList shall check the parameter FrIf\_CtrlIdx for being valid. If FrIf\_CtrlIdx is invalid, the function FrIf\_GetSyncFrameList shall raise the

(derived from configuration parameter FrIfGetSyncFrameListSupport, see

the function FrIf\_GetSyncFrameList is called before the Fr was initialized

development error FRIF\_E\_INV\_CTRL\_IDX and return E\_NOT\_OK. ⌋ ()

*Syntax* Std\_ReturnType FrIf\_GetNumOfStartupFrames (

E\_OK: API call finished successfully. E\_NOT\_OK: API call aborted

syncframe has been seen.

syncframe has been seen.

syncframe has been seen.

due to errors.

91 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

Channel BEvenList Ptr

FrIf\_ Channel AOddList Ptr

FrIf\_ Channel BOddList Ptr

ReturnType

odd communication cycle.

FRIF\_E\_UNINIT and return E\_NOT\_OK. ⌋ ()

<span id="page-90-0"></span>**8.4.5 FrIf\_GetNumOfStartupFrames**

*Service Name* FrIf\_GetNumOfStartupFrames

*Return value* Std\_-

*Available via* FrIf.h

ECUC\_FrIf\_06107) ⌋ ()

**[SWS\_FrIf\_05073]**⌈

*Description*

⌋()

Address where the number of startup frames seen within the

last even/odd cycle pair shall be stored.

Wraps the FlexRay Driver API function Fr\_GetNumOfStartupFrames and gets a list of the current number of startup frames seen on the cluster. See variable vStartup

92 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

uint8 FrIf\_CtrlIdx,

*Reentrancy* Non Reentrant for the same device

FrIf\_NumOfStartup

Pairs of [12] for details.

error FRIF\_E\_UNINIT and return E\_NOT\_OK. ⌋ ()

<span id="page-91-0"></span>**8.4.6 FrIf\_GetWakeupRxStatus**

*Service Name* FrIf\_GetWakeupRxStatus

**[SWS\_FrIf\_05102]**⌈

time configurable ON/OFF by the configuration parameter

FrIfGetNumOfStartupFramesSupport, see ECUC\_FrIf\_06104) ⌋ ()

FramesPtr

)

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(out)*

⌋()

*[hex]* 0x34

*(inout)* None

*Available via* FrIf.h

*Sync/Async* Synchronous

uint8\* FrIf\_NumOfStartupFramesPtr

*(in)* FrIf\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Interface.

*Return value* Std\_ReturnType E\_OK: API call finished successfully. E\_NOT\_OK: API call aborted due to errors.

**[SWS\_FrIf\_05416]** ⌈The function FrIf\_GetNumOfStartupFrames shall be pre compile

**[SWS\_FrIf\_05721]** ⌈If development error detection for the FrIf module is enabled: if the function FrIf\_GetNumOfStartupFrames is called before the FrIf was initialized successfully, the function FrIf\_GetNumOfStartupFrames shall raise the development

**[SWS\_FrIf\_05722]** ⌈If development error detection for the FrIf module is enabled: the function FrIf\_GetNumOfStartupFrames shall check the parameter FrIf\_CtrlIdx for being valid. If FrIf\_CtrlIdx is invalid, the function FrIf\_GetNumOfStartupFrames shall raise the development error FRIF\_E\_INV\_CTRL\_IDX and return E\_NOT\_OK. ⌋ ()

FrIfGetNumOfStartupFramesSupport (derived from configuration parameter

93 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

Std\_ReturnType FrIf\_GetWakeupRxStatus (

*(in)* FrIf\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

*Description* Wraps the FlexRay Driver API function Fr\_GetWakeupRxStatus and gets the wakeup received information from the FlexRay controller.

**[SWS\_FrIf\_05417]** ⌈The function FrIf\_GetWakeupRxStatus shall be pre compile time

**[SWS\_FrIf\_05700]** ⌈If development error detection for the FrIf module is enabled: if

successfully, the function FrIf\_GetWakeupRxStatus shall raise the development error

**[SWS\_FrIf\_05701]** ⌈If development error detection for the FrIf module is enabled: the function FrIf\_GetWakeupRxStatus shall check the parameter FrIf\_CtrlIdx for being valid. If FrIf\_CtrlIdx is invalid, the function FrIf\_GetWakeupRxStatus shall raise the

Address where bitcoded wakeup reception status shall be stored. Bit 0: Wakeup received on channel A indicator Bit 1: Wakeup

E\_OK: API call finished successfully. E\_NOT\_OK: API call aborted

received on channel B indicator Bit 2-7: Unused

uint8\* FrIf\_WakeupRxStatusPtr

due to errors.

FrIfGetWakeupRxStatusSupport (derived from configuration parameter

the function FrIf\_GetWakeupRxStatus is called before the Fr was initialized

development error FRIF\_E\_INV\_CTRL\_IDX and return E\_NOT\_OK. ⌋ ()

configurable ON/OFF by the configuration parameter

FRIF\_E\_UNINIT and return E\_NOT\_OK. ⌋ ()

<span id="page-92-0"></span>**8.4.7 FrIf\_CancelTransmit**

**[SWS\_FrIf\_05070]**⌈

FrIfGetWakeupRxStatusSupport, see ECUC\_FrIf\_06111) ⌋ ()

uint8 FrIf\_CtrlIdx,

*Reentrancy* Non Reentrant for the same device

FrIf\_Wakeup RxStatusPtr

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

⌋()

*(inout)* None

*Available via* FrIf.h

*Return value* Std\_Return-

Type

*[hex]* 0x2b

*Sync/Async* Synchronous

)

94 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

a. Fr\_CtrlIdx is derived according to the indexing scheme descibed in [7.2](#page-21-2)

*Service Name* FrIf\_CancelTransmit

)

*Service ID [hex]* 0x4a

*(inout)* None

*Parameters (out)* None

*Available via* FrIf.h

ECUC\_FrIf\_00002) ⌋ ()

and return E\_NOT\_OK. ⌋ ()

⌋()

*Return value* Std\_Return-

Type

*Sync/Async* Synchronous

Std\_ReturnType FrIf\_CancelTransmit (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

module.

(derived from configuration parameter FrIfCancelTransmitSupport, see

communication module.

FRIF\_E\_INV\_TXPDUID and return E\_NOT\_OK. ⌋ ()

destination module.

*Description* Requests cancellation of an ongoing transmission of a PDU in a lower layer

**[SWS\_FrIf\_05713]** ⌈The function FrIf\_CancelTransmit shall be pre compile time configurable ON/OFF by the configuration parameter FrIfCancelTransmitSupport

**[SWS\_FrIf\_05703]** ⌈If development error detection for the FrIf module is enabled: if the function FrIf\_CancelTransmit is called before the FrIf was initialized successfully, the function FrIf\_CancelTransmit shall raise the development error FRIF\_E\_UNINIT

**[SWS\_FrIf\_05704]** ⌈If development error detection for the FrIf module is enabled: the function FrIf\_CancelTransmit shall check the parameter TxPduId for being valid. If TxPduId is invalid, the function FrIf\_CancelTransmit shall raise the development error

**[SWS\_FrIf\_05705]** ⌈For Transmit Cancellation, the following steps are performed:

2. If TxConfCounter > 0 for this PDU, contine with step 3). Else, stop here.

1. Decrement TrigTxCounter for the IPDU that shall be canceled.

3. Call FlexRay Driver's API function Fr\_CancelTxLPdu():

E\_OK: Cancellation was executed successfully by the

E\_NOT\_OK: Cancellation was rejected by the destination

*Parameters (in)* TxPduId Identification of the PDU to be cancelled.

PduIdType TxPduId

*Syntax*

*Parameters* 

b. Fr\_LPduIdx is set to the configured L-PDU buffer index [Configuration Parameter FrIfLPduIdx, see FrIf06058] associated with the

4. Increment [TrigTxCounter](#page-74-1) (limited by FrIfCounterLimit) for all other I-PDUs

5. Decrement TxConfCounter for all other I-PDUs within that L-PDU that have a

6. Decrement the TxConfCounter for the IPDU that has been initiated by the

FrIf\_CtrlIdx Index of FlexRay CC within the context of the FlexRay

FrIf\_LPduIdx This index is used to uniquely identify a FlexRay frame

E\_NOT\_OK: API call aborted due to errors.

Communication Operation.

TxConfCounter > 0.

<span id="page-94-0"></span>**8.4.8 FrIf\_DisableLPdu**

*Service Name* FrIf\_DisableLPdu

)

*Reentrancy* Non Reentrant for the same device

**[SWS\_FrIf\_05710]**⌈

*[hex]* 0x28

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Available via* FrIf.h

CancelTransmit API call. ⌋ ()

within that L-PDU that have a TxConfCounter > 0.

Std\_ReturnType FrIf\_DisableLPdu (

Interface.

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

uint8 FrIf\_CtrlIdx, uint16 FrIf\_LPduIdx

95 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Description* Wraps the FlexRay Driver Function Fr\_DisableLPdu. It disables the hardware

resource of an LPdu for transmission/reception.

**[SWS\_FrIf\_05418]** ⌈The function FrIf\_DisableLPdu shall be pre compile time configurable ON/OFF by the configuration parameter FrIfDisableLPduSupport

96 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Description* Wraps the FlexRay Transceiver Driver API function FrTrcv\_GetTransceiverError. The enum value "FR\_CHANNEL\_AB" shall not be used.

State Address where the transceiver error state is stored.

E\_OK: API call finished successfully. E\_NOT\_OK: API call aborted due to errors

(derived from configuration parameter FrIfDisableLPduSupport, see

<span id="page-95-0"></span>FRIF\_E\_INV\_CTRL\_IDX and return E\_NOT\_OK. ⌋ ()

uint8 FrIf\_CtrlIdx,

uint8 FrIf\_BranchIdx, uint32\* FrIf\_BusErrorState

Fr\_ChannelType FrIf\_ChnlIdx,

**[SWS\_FrIf\_05717]** ⌈If development error detection for the FrIf module is enabled: if the function FrIf\_DisableLPdu is called before the FrIf was initialized successfully, the function FrIf\_DisableLPdu shall raise the development error FRIF\_E\_UNINIT and

**[SWS\_FrIf\_05714]** ⌈If development error detection for the FrIf module is enabled: the function FrIf\_DisableLPdu shall check the parameter FrIf\_CtrlIdx for being valid. If FrIf\_CtrlIdx is invalid, the function FrIf\_DisableLPdu shall raise the development error

Std\_ReturnType FrIf\_GetTransceiverError (

*Reentrancy* Function is non reentrant for the same channel of the same controller.

FrIf\_CtrlIdx Index of the FlexRay CC to address.

controller FrIf\_CtrlIdx.

FrIf\_ChnlIdx Index of the FlexRay Channel to address in scope of the FlexRay

transceiver to which the API call has to be applied.

This zero based index identifies the branch of the (active star)

ECUC\_FrIf\_06110) ⌋ ()

return E\_NOT\_OK. ⌋ ()

**[SWS\_FrIf\_05032]**⌈

*[hex]* 0x35

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(out)*

*(inout)* None

*Available via* FrIf.h

*Return value* Std\_Return-

*(in)*

**8.4.9 FrIf\_GetTransceiverError**

*Service Name* FrIf\_GetTransceiverError

)

FrIf\_Branch

FrIf\_BusError

Idx

Type

97 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

Std\_ReturnType FrIf\_EnableTransceiverBranch (

**[SWS\_FrIf\_05419]** ⌈The function FrIf\_GetTransceiverError shall be pre compile time configurable ON/OFF by the configuration parameter FrIfGetTransceiverErrorSupport

**[SWS\_FrIf\_05718]** ⌈If development error detection for the FrIf module is enabled: if

successfully, the function FrIf\_GetTransceiverError shall raise the development error

**[SWS\_FrIf\_05719]** ⌈If development error detection for the FrIf module is enabled: the function FrIf\_GetTransceiverError shall check the parameter FrIf\_CtrlIdx for being valid. If FrIf\_CtrlIdx is invalid, the function FrIf\_GetTransceiverError shall raise the

**[SWS\_FrIf\_05720]** ⌈If parameter FrIf\_ChnlIdx of FrIf\_GetTransceiverError has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_GetTransceiverError shall report development error code FRIF\_E\_INV\_CHNL\_IDX to the Det\_ReportError service of the DET module. ⌋

**[SWS\_FrIf\_05728]** ⌈The function FrIf\_GetTransceiverError shall wrap the FlexRay

1. Translating (based on static FrIf module configuration) the tuple (FlexRay [CC](#page-10-4) index FrIf\_CtrlIdx | FlexRay Channel index FrIf\_ChnlIdx) into a tuple (FlexRay

Transceiver Driver | Driver-specific Transceiver index FrTrcv\_TrcvIdx).

3. Calling FrTrcv\_GetTransceiverError of the determined FlexRay Transceiver

module with the parameters determined as described above. ⌋ ()

(derived from configuration parameter FrIfGetTransceiverErrorSupport, see

the function FrIf\_GetTransceiverError is called before the FrIf was initialized

development error FRIF\_E\_INV\_CTRL\_IDX and return E\_NOT\_OK. ⌋ ()

Transceiver Driver API function FrTrcv\_GetTransceiverError by:

⌋()

()

ECUC\_FrIf\_06101) ⌋ ()

2. Setting parameters

**[SWS\_FrIf\_05085]**⌈

*Syntax*

FRIF\_E\_UNINIT and return E\_NOT\_OK. ⌋ ()

FrTrcv\_BranchIdx to FrIf\_BranchIdx

<span id="page-96-0"></span>**8.4.10 FrIf\_EnableTransceiverBranch**

*Service Name* FrIf\_EnableTransceiverBranch

)

FrTrcv\_BusErrorState to FrIf\_BusErrorState

uint8 FrIf\_CtrlIdx,

uint8 FrIf\_BranchIdx

Fr\_ChannelType FrIf\_ChnlIdx,

98 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

1. Translating (based on static FrIf module configuration) the

tuple (FlexRay [CC](#page-10-4) index FrIf\_CtrlIdx | FlexRay Channel index

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Available via* FrIf.h

*Return value* Std\_Return-

service of the DET module. ⌋ ()

service of the DET module. ⌋ ()

Type

*(in)*

⌋()

*[hex]* 0x36

*Sync/Async* Synchronous

FrIf\_Branch

Idx

FrIf\_CtrlIdx Index of the FlexRay CC to address.

controller FrIf\_CtrlIdx.

returned E\_OK.

time configurable ON/OFF by the configuration parameter

FrIfEnableTransceiverBranchSupport, see ECUC\_FrIf\_06103) ⌋ ()

an invalid value and if development error detection is enabled (i.e.

an invalid value and if development error detection is enabled (i.e.

service has returned E\_NOT\_OK.

**[SWS\_FrIf\_05420]** ⌈The function FrIf\_EnableTransceiverBranch shall be pre compile

**[SWS\_FrIf\_05302]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_EnableTransceiverBranch has

**[SWS\_FrIf\_05304**] ⌈If parameter FrIf\_ChnlIdx of FrIf\_EnableTransceiverBranch has

FrIfDevErrorDetect equals ON), the function FrIf\_EnableTransceiverBranch shall report development error code FRIF\_E\_INV\_CHNL\_IDX to the Det\_ReportError

**[SWS\_FrIf\_05306]** ⌈The function FrIf\_EnableTransceiverBranch shall wrap the FlexRay Transceiver Driver API function FrIf\_EnableTransceiverBranch by:

FrIfDevErrorDetect equals ON), the function FrIf\_EnableTransceiverBranch shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError

FrIfEnableTransceiverBranchSupport (derived from configuration parameter

*Description* Wraps the FlexRay Transceiver Driver API function FrTrcv\_EnableTransceiver Branch. The enum value "FR\_CHANNEL\_AB" shall not be used.

FrIf\_ChnlIdx Index of the FlexRay Channel to address in scope of the FlexRay

transceiver to which the API call has to be applied.

This zero based index identifies the branch of the (active star)

E\_OK: The call of the FlexRay Transceiver Driver's API service has

E\_NOT\_OK: The call of the FlexRay Transceiver Driver's API

*Reentrancy* Reentrant

FrIf\_ChnlIdx) into a tuple (FlexRay Transceiver Driver | Driver-

3) Calling FrTrcv\_EnableTransceiverBranch of the determined FlexRay Driver module with the parameters determined as

2) Setting parameter: FrTrcv\_BranchIdx to FrIf\_BranchIdx

specific Transceiver index FrTrcv\_TrcvIdx).

**[SWS\_FrIf\_05307]** ⌈If development error detection for the FrIf module is enabled: if the function FrIf\_EnableTransceiverBranch is called before the Fr was initialized successfully, the function FrIf\_EnableTransceiverBranch shall raise the development

Std\_ReturnType FrIf\_DisableTransceiverBranch (

described above. ⌋ ()

error FRIF\_E\_UNINIT and return E\_NOT\_OK. ⌋ ()

<span id="page-98-0"></span>**8.4.11 FrIf\_DisableTransceiverBranch**

*Service Name* FrIf\_DisableTransceiverBranch

FrIf\_Branch

Idx

Type

)

uint8 FrIf\_CtrlIdx,

uint8 FrIf\_BranchIdx

Fr\_ChannelType FrIf\_ChnlIdx,

FrIf\_CtrlIdx Index of the FlexRay CC to address.

controller FrIf\_CtrlIdx.

returned E\_OK.

FrIf\_ChnlIdx Index of the FlexRay Channel to address in scope of the FlexRay

transceiver to which the API call has to be applied.

This zero based index identifies the branch of the (active star)

E\_OK: The call of the FlexRay Transceiver Driver's API service has

**[SWS\_FrIf\_05028]**⌈

*[hex]* 0x37

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_Return-

*(in)*

99 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

E\_NOT\_OK: The call of the FlexRay Transceiver Driver's API

service has returned E\_NOT\_OK.

*Description* Wraps the FlexRay Transceiver Driver API function FrTrcv\_DisableTransceiver Branch. The enum value "FR\_CHANNEL\_AB" shall not be used.

**[SWS\_FrIf\_05421]** ⌈The function FrIf\_DisableTransceiverBranch shall be pre

FrIfDisableTransceiverBranchSupport (derived from configuration parameter

**[SWS\_FrIf\_05425]** ⌈The function FrIf\_DisableTransceiverBranch shall be pre

FrIfDisableTransceiverBranchSupport (derived from configuration parameter

**[SWS\_FrIf\_05756]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_DisableTransceiverBranch has

FrIfDevErrorDetect equals ON), the function FrIf\_DisableTransceiverBranch shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError

**[SWS\_FrIf\_05243]** ⌈If parameter FrIf\_ChnlIdx of FrIf\_DisableTransceiverBranch has

FrIfDevErrorDetect equals ON), the function FrIf\_DisableTransceiverBranch shall report development error code FRIF\_E\_INV\_CHNL\_IDX to the Det\_ReportError

**[SWS\_FrIf\_05305]** ⌈The function FrIf\_DisableTransceiverBranch shall wrap the FlexRay Transceiver Driver API function FrIf\_DisableTransceiverBranch by:

specific Transceiver index FrTrcv\_TrcvIdx)

**[SWS\_FrIf\_05308]** ⌈Caveats of FrIf\_DisableTransceiverBranch: The FlexRay Interface module has to be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service

1)Translating (based on static FrIf module configuration) the tuple (FlexRay [CC](#page-10-4) index FrIf\_CtrlIdx | FlexRay Channel index FrIf\_ChnlIdx) into a tuple (FlexRay Transceiver Driver | Driver-

3) Calling FrTrcv\_DisableTransceiverBranch() of the determined FlexRay Driver module with the parameters determined as

2) Setting parameter: FrTrcv\_BranchIdx to FrIf\_BranchIdx

compile time configurable ON/OFF by the configuration parameter

FrIfDisableTransceiverBranchSupport, see ECUC\_FrIf\_06102) ⌋ ()

compile time configurable ON/OFF by the configuration parameter

FrIfDisableTransceiverBranchSupport, see ECUC\_FrIf\_06102) ⌋ ()

an invalid value and if development error detection is enabled (i.e.

an invalid value and if development error detection is enabled (i.e.

described above. ⌋ ()

*Available via* FrIf.h

service of the DET module. ⌋ ()

service of the DET module. ⌋ ()

may be called, see SWS\_FrIf\_05003. ⌋ ()

⌋()

100 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

101 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

<span id="page-100-0"></span>**8.4.12 FrIf\_ReconfigLPdu**

*Service Name* FrIf\_ReconfigLPdu

)

FrIf\_Cycle Repetition

FrIf\_Payload Length

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

Std\_ReturnType FrIf\_ReconfigLPdu (

Fr\_ChannelType FrIf\_ChnlIdx, uint8 FrIf\_CycleRepetition, uint8 FrIf\_CycleOffset, uint8 FrIf\_PayloadLength, uint16 FrIf\_HeaderCRC

FrIf\_CtrlIdx Index of FlexRay CC within the context of the FlexRay Driver.

FrIf\_CycleOffset Cycle Offset part of the cycle filter mechanism FrIf\_LPdu shall

E\_NOT\_OK: API call aborted due to errors.

Cycle Repetition part of the cycle filter mechanism FrIf\_LPdu

Payloadlength in units of bytes the FrIf\_LPduIdx shall be

FrIf\_LPduIdx This index is used to uniquely identify a FlexRay frame.

FrIf\_FrameId FlexRay Frame ID the FrIf\_LPdu shall be configured to.

FrIf\_ChnlIdx FlexRay Channel the FrIf\_LPdu shall be configured to.

FrIf\_HeaderCRC Header CRC the FrIf\_LPdu shall be configured to.

shall be configured to.

be configured to.

configured to.

*Description* Calls the FlexRay Driver's API Fr\_ReconfigLPdu. The enum value "FR\_

*Return value* Std\_ReturnType E\_OK: API call finished successfully.

CHANNEL\_AB" shall not be used.

uint8 FrIf\_CtrlIdx, uint16 FrIf\_LPduIdx, uint16 FrIf\_FrameId,

**[SWS\_FrIf\_05048]**⌈

*Service ID [hex]* 0

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Available via* FrIf.h

*Syntax*

102 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Reentrancy* non reentrant for identical values of FrIf\_CtrlIdx, reentrant for different values of Fr

**[SWS\_FrIf\_05422]** ⌈The function FrIf\_ReconfigLPdu shall be pre compile time configurable ON/OFF by the configuration parameter FrIfReconfigLPduSupport

**[SWS\_FrIf\_05309]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_ReconfigLPdu has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals

FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module. ⌋ ()

FRIF\_E\_INV\_CHNL\_IDX to the Det\_ReportError service of the DET module. ⌋ ()

FRIF\_E\_INV\_LPDU\_IDX to the Det\_ReportError service of the DET module. ⌋ ()

FRIF\_E\_INV\_FRAME\_ID to the Det\_ReportError service of the DET module. ⌋ ()

**[SWS\_FrIf\_05312]** ⌈If parameter FrIf\_FrameId of FrIf\_ReconfigLPdu has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals

**[SWS\_FrIf\_05311]** ⌈If parameter FrIf\_LPduIdx of FrIf\_ReconfigLPdu has an invalid value (i.e. outside of LPdu range or if FrIfReconfigurable of this LPdu is not set to TRUE) and development error detection is enabled (i.e. FrIfDevErrorDetect equals

**[SWS\_FrIf\_05310]** ⌈If parameter FrIf\_ChnlIdx of FrIf\_ReconfigLPdu has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals

(derived from configuration parameter FrIfReconfigLPduSupport, see

ON), the function FrIf\_ReconfigLPdu shall report development error code

ON), the function FrIf\_ReconfigLPdu shall report development error code

ON), the FrIf\_ReconfigLPdu shall report development error code

ON), the FrIf\_ReconfigLPdu shall report development error code

Std\_ReturnType FrIf\_GetNmVector (

uint8 FrIf\_CtrlIdx, uint8\* FrIf\_NmVectorPtr

*(in)* FrIf\_CtrlIdx Index of the FlexRay CC to address.

ECUC\_FrIf\_06109) ⌋ ()

<span id="page-101-0"></span>**8.4.13 FrIf\_GetNmVector**

*Service Name* FrIf\_GetNmVector

)

If\_CtrlIdx

**[SWS\_FrIf\_05016]**⌈

*[hex]* 0x0f

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

VectorPtr Pointer to a memory location where output value will be stored.

E\_OK: The call of the FlexRay Driver's API service has returned E\_

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in development

103 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

Std\_VersionInfoType\* FrIf\_VersionInfoPtr

*Parameters* 

*Parameters* 

*(out)*

⌋()

*(inout)* None

*Return value* Std\_-

*Available via* FrIf.h

FrIf06100\_Conf) ⌋ ()

SWS\_FrIf\_05003⌋ ()

**[SWS\_FrIf\_05002]**⌈

*Service ID [hex]* 0x01

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

Fr\_GetNmVector function. ⌋ ()

<span id="page-102-0"></span>**8.4.14 FrIf\_GetVersionInfo**

*Service Name* FrIf\_GetVersionInfo

)

FrIf\_Nm

ReturnType

*Description* Derives the FlexRay NM Vector.

OK.

mode.

**[SWS\_FrIf\_05423]** ⌈The function FrIf\_GetNmVector shall be pre compile time configurable ON/OFF by the configuration parameter FrIfGetNmVectorSupport

**[SWS\_FrIf\_05197]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_GetNmVector has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals

FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module. ⌋ ()

**[SWS\_FrIf\_05198]** ⌈The function FrIf\_GetNmVector wraps the FlexRay Driver API

**[SWS\_FrIf\_05199]** ⌈Caveats of FrIf\_GetNmVector: The FlexRay Interface module has to be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service may be called, see

(derived from configuration parameter FrIfGetNmVectorSupport, see

ON), the function FrIf\_GetNmVector shall report development error code

void FrIf\_GetVersionInfo (

Pointer to a memory location where the FlexRay Interface

version information shall be stored.

**[SWS\_FrIf\_05424]** ⌈The function FrIf\_GetVersionInfo shall be pre compile time configurable ON/OFF by the configuration parameter FrIfVersionInfoApi (derived

**[SWS\_FrIf\_05151]** ⌈If parameter FrIf\_VersionInfoPtr of FrIf\_GetVersionInfo equals NULL\_PTR and if development error detection is enabled (i.e. FrIfDevErrorDetect equals ON), the function FrIf\_GetVersionInfo shall report development error code FRIF\_E\_PARAM\_POINTER to the Det\_ReportError service of the DET module. ⌋ ()

from configuration parameter FrIfVersionInfoApi, see ECUC\_FrIf\_06083) ⌋ ()

Std\_ReturnType FrIf\_ReadCCConfig (

uint32\* FrIf\_ConfigParamValuePtr

*Reentrancy* Non Reentrant for the same FlexRay CC, reentrant for different FlexRay CCs

ParamIdx Index of the configuration parameter to read.

FrIf\_CtrlIdx Index of the FlexRay CC to address.

uint8 FrIf\_ConfigParamIdx,

uint8 FrIf\_CtrlIdx,

104 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Parameters* FrIf\_Config Pointer to a memory location where output value will be stored.

*Parameters (in)* None

*(inout)* None

*Available via* FrIf.h

<span id="page-103-0"></span>**8.4.15 FrIf\_ReadCCConfig**

*Service Name* FrIf\_ReadCCConfig

)

FrIf\_Config

**[SWS\_FrIf\_05313]**⌈

*[hex]* 0x3b

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(inout)* None

*(in)*

FrIf\_Version InfoPtr

⌋(SRS\_BSW\_00407, SRS\_BSW\_00411)

*Description* Returns the version information of this module.

*Return value* void --

*Parameters* 

*Parameters* 

*(out)*

E\_OK: The call of the FlexRay Driver's API service has returned

E\_NOT\_OK: The call of the FlexRay Driver's API service has returned E\_NOT\_OK, or an error has been detected in

105 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

TRUE: Mirror\_ReportFlexRayFrame will be called for each frame received or transmitted on the addressed FlexRay CC. FALSE: Mirror\_ReportFlexRayFrame will not be called for the addressed Flex

*(out)* ParamValuePtr

*Return value* Std\_Return-

*Available via* FrIf.h

⌋()

Type

Fr\_ReadCCConfig function. ⌋ ()

<span id="page-104-0"></span>**8.4.16 FrIf\_EnableBusMirroring**

*Name* FrIf\_EnableBusMirroring

)

FrIf\_ Mirroring Active

*Sync/Async* Synchronous

*Reentrancy* Reentrant

**[SWS\_FrIf\_05726]**⌈

*[hex]* 0x4b

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(inout)* None

*Parameters* None

*(in)*

E\_OK.

*Description* Wraps the FlexRay Driver API function Fr\_ReadCCConfig().

development mode.

**[SWS\_FrIf\_05314]** ⌈The function FrIf\_ReadCCConfig wraps the FlexRay Driver API

**[SWS\_FrIf\_05315]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_ReadCCConfig has an invalid value and if development error detection is enabled (i.e. FrIfDevErrorDetect equals

FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError service of the DET module. ⌋ ()

ON), the function FrIf\_ReadCCConfig shall report development error code

Std\_ReturnType FrIf\_EnableBusMirroring (

FrIf\_ClstIdx Index of the FlexRay cluster to address.

boolean FrIf\_MirroringActive

Ray CC.

uint8 FrIf\_ClstIdx,

106 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*(out)*

⌋()

*Return value* Std\_-

*Available via* FrIf.h

ECUC\_FrIf\_06124).⌋ ()

ReturnType

FlexRay cluster.

E\_OK: Mirroring mode was changed.

*Description* Enables or disables mirroring for all FlexRay controllers connected to the addressed

[**SWS\_FrIF\_05727**] ⌈The function FrIf\_EnableBusMirroring shall be pre compile time configurable ON/OFF by the configuration parameter FrIfBusMirroringSupport (see

FrIfBusMirroringSupport).

E\_NOT\_OK: Wrong FrIf\_CtrlIdx, or mirroring is globally disabled (see

107 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

<span id="page-106-0"></span>**8.5 Interrupt Service Routines**

**[SWS\_FrIf\_05040]**⌈

*Service ID [hex]* 0x32

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* FrIf.h

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

⌋()

**Note:**

<span id="page-106-1"></span>**8.5.1 FrIf\_JobListExec\_<FrIfCluster.ShortName>**

*Service Name* FrIf\_JobListExec\_<FrIfCluster.ShortName>

void

)

void FrIf\_JobListExec\_<FrIfCluster.ShortName> (

*Description* Processes the FlexRay Job List of the FlexRay Cluster with index ClstIdx.

For a detailed description of this API service, please refer to chapter [7.6.4.2.](#page-35-0)

exist once per FlexRay Cluster of a FlexRay Interface module. ⌋ ()

**[SWS\_FrIf\_05271]** ⌈The function name of each instance of

respective FlexRay Cluster (FrIfCluster).

**[SWS\_FrIf\_05270]** ⌈The function FrIf\_JobListExec\_<FrIfCluster.ShortName> shall

FrIf\_JobListExec\_<FrIfCluster.ShortName> shall contain the short name of the

For each FlexRay Cluster (identified by index ClstIdx), the respective API service FrIf\_JobListExec\_<FrIfCluster.ShortName> must be registered in the AUTOSAR OS as the [ISR](#page-10-7) of an absolute timer of a FlexRay [CC](#page-10-4) connected to the FlexRay Cluster with index ClstIdx, if the CC does **not guarantee asynchronous buffer access**. ⌋ ()

Note: If the CC guarantees asynchronous buffer access, the execution of FrIf\_JobListExec<FrIfCluster.ShortName> can run in a regular OS task.

108 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

**[SWS\_FrIf\_05274]** ⌈If parameter FrIf\_CtrlIdx of FrIf\_CheckWakeupByTransceiver

has an invalid value and if development error detection is enabled (i.e.

*Description* Wraps the FlexRay Transceiver Driver API function FrTrcv\_CheckWakeupBy

Transceiver(). The enum value "FR\_CHANNEL\_AB" shall not be used.

**[SWS\_FrIf\_05272]** ⌈Caveats of FrIf\_JobListExec\_<FrIfCluster.ShortName>: The FlexRay Interface module has to be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API

void FrIf\_CheckWakeupByTransceiver (

FrIf\_CtrlIdx Index of the FlexRay CC to address.

controller FrIf\_CtrlIdx.

Index of the FlexRay Channel to address in scope of the FlexRay

Fr\_ChannelType FrIf\_ChnlIdx

uint8 FrIf\_CtrlIdx,

service may be called, see SWS\_FrIf\_05003. ⌋ ()

This is a list of functions provided for other modules.

<span id="page-107-1"></span>**8.6.1 FrIf\_CheckWakeupByTransceiver**

*Service Name* FrIf\_CheckWakeupByTransceiver

)

FrIf\_Chnl Idx

<span id="page-107-0"></span>**8.6 Call-back Notifications**

**[SWS\_FrIf\_05041]**⌈

*[hex]* 0x39

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* FrIf.h

*(in)*

⌋()

109 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

void FrIf\_MainFunction\_<FrIfCluster.ShortName> (

*Description* This function will be called cyclically by a task body provided by the BSW

FrIfDevErrorDetect equals ON), the function FrIf\_CheckWakeupByTransceiver shall report development error code FRIF\_E\_INV\_CTRL\_IDX to the Det\_ReportError

**[SWS\_FrIf\_05275]** ⌈If parameter FrIf\_ChnlIdx of FrIf\_CheckWakeupByTransceiver

FrIfDevErrorDetect equals ON), the function FrIf\_CheckWakeupByTransceiver shall report development error code FRIF\_E\_INV\_CHNL\_IDX to the Det\_ReportError

**[SWS\_FrIf\_05276]** ⌈The function FrIf\_CheckWakeupByTransceiver shall wrap the FlexRay Transceiver Driver API function FrTrcv\_CheckWakeupByTransceiver() by:

specific Transceiver index FrTrcv\_TrcvIdx).

**[SWS\_FrIf\_05277]** ⌈Caveats of FrIf\_CheckWakeupByTransceiver: The FlexRay Interface module has to be initialized with a call of [FrIf\\_Init\(](#page-53-1)) before this API service

determined as described above. ⌋ ()

-1) Translating (based on static FrIf module configuration) the tuple (FlexRay [CC](#page-10-4) index FrIf\_CtrlIdx | FlexRay Channel index FrIf\_ChnlIdx) into a tuple (FlexRay Transceiver Driver | Driver-

-2) Calling FrTrcv\_CheckWakeupByTransceiver() of the determined FlexRay Driver module with the parameters

has an invalid value and if development error detection is enabled (i.e.

service of the DET module. ⌋ ()

service of the DET module. ⌋ ()

<span id="page-108-0"></span>may be called, see SWS\_FrIf\_05003. ⌋ ()

<span id="page-108-1"></span>**8.7.1 FrIf\_MainFunction\_<FrIfCluster.ShortName>**

*Service Name* FrIf\_MainFunction\_<FrIfCluster.ShortName>

void

Scheduler.

)

**8.7 Scheduled Functions**

**[SWS\_FrIf\_05042]**⌈

*[hex]* 0x27

*Available via* SchM\_FrIf.h

*Syntax*

⌋()

*Service ID* 

110 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

configured then this callout shall be called.

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has been

This chapter defines all API services which are required from other [BSW](#page-10-2) modules to

This cyclically executed API service of the FlexRay Interface serves the following

 Program the absolute timer interrupt in order to start the execution of [FrIf\\_JobListExec\\_<FrIfCluster.ShortName>](#page-106-1)() if the CC does not support asynchronous

 Monitoring the proper (in time) execution of the [FrIf\\_JobListExec\\_<FrIfCluster.ShortName>](#page-106-1)() and resynchronize the Joblist if

Pre condition: The function FrIf\_MainFunction\_<FrIfCluster.ShortName> is cyclically

Since the duration of a FlexRay Cycle may be different for two Clusters of an ECU, the calling period (parameter FrIfMainFunctionPeriod) of this API service shall be

The parameter FrIfMainFunctionPeriod determines for each FlexRay cluster of a FlexRay Interface module the calling period, which is provided for the BSW scheduler

**[SWS\_FrIf\_05278]** ⌈The function FrIf\_MainFunction\_<FrIfCluster.ShortName> shall

FrIf\_MainFunction\_<FrIfCluster.ShortName> shall contain the short name of the

**Note:**

purposes:

module.

buffer access.

Please refere to chapter [7.3](#page-25-1) for a detailed description.

called from a task body provided by the [BSW](#page-10-2) Scheduler module.

exist once per FlexRay Cluster of a FlexRay Interface module. ⌋ ()

<span id="page-109-1"></span>This chapter lists all API services required from other [BSW](#page-10-2) modules.

*File Description*

Fr\_AbortCommunication Fr.h Invokes the CC CHI command 'FREEZE'.

**[SWS\_FrIf\_05279]** ⌈The function name of each instance of

<span id="page-109-0"></span>respective FlexRay Cluster (FrIfCluster). ⌋ ()

fulfill the core functionality of the FlexRay Interface.

**8.8 Expected Interfaces**

**8.8.1 Mandatory Interfaces**

*API Function Header* 

**[SWS\_FrIf\_05043]**⌈

configurable independently for each Cluster [at system configuration time.](#page-9-2)

necessary.

111 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

Fr\_AckAbsoluteTimerIRQ Fr.h Resets the interrupt condition of an absolute timer.

Fr\_CancelAbsoluteTimer Fr.h Stops an absolute timer.

Fr\_ControllerInit Fr.h Initialzes a FlexRay CC.

Fr\_GetPOCStatus Fr.h Gets the POC status.

Fr\_DisableAbsoluteTimerI-

Fr\_EnableAbsoluteTimerI-

Fr\_GetAbsoluteTimerIRQ-

FrTrcv\_CheckWakeupBy-

FrTrcv\_ClearTransceiver-

FrTrcv\_GetTransceiver-

FrTrcv\_GetTransceiverW-

FrTrcv\_SetTransceiver-

⌋()

Fr\_GetGlobalTime Fr.h

RQ

RQ

Fr\_CheckTxLPduStatus Fr.h Checks the transmit status of the LSdu.

Status Fr.h Gets IRQ status of an absolute timer.

Fr\_AllowColdstart Fr.h Invokes the CC CHI command 'ALLOW\_COLDSTART'.

exclusive area.

Fr\_HaltCommunication Fr.h Invokes the CC CHI command 'DEFERRED\_HALT'.

Fr\_ReceiveRxLPdu Fr.h Receives data from the FlexRay network.

Fr\_SendWUP Fr.h Invokes the CC CHI command 'WAKEUP'.

Fr\_TransmitTxLPdu Fr.h Transmits data on the FlexRay network.

Wakeup FrTrcv.h This function clears a pending wake up event.

UReason FrTrcv.h This function returns the wakeup reason.

Mode FrTrcv.h This service sets the transceiver mode.

Mode FrTrcv.h This function returns the actual state of the transceiver.

Fr\_SetAbsoluteTimer Fr.h Sets the absolute FlexRay timer.

Fr\_SetWakeupChannel Fr.h Sets a wakeup channel.

Fr\_StartCommunication Fr.h Starts communication.

Transceiver FrTrcv.h -

Fr.h Disables the interrupt line of an absolute timer.

Fr.h Enables the interrupt line of an absolute timer.

Gets the current global FlexRay time.

Important Note: Fr\_GetGlobalTime may be called within an

112 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

This chapter defines all API services which are required from other [BSW](#page-10-2) modules to

Pdu Fr.h Cancels the already pending transmission of a LPdu contained in a

Fr\_DisableLPdu Fr.h Disables the hardware resource of a LPdu for transmission/reception.

Correction Fr.h Gets the current clock correction values. See variables vInterimRate

Vector Fr.h Gets the network management vector of the last communication cycle.

StartupFrames Fr.h Gets the current number of startup frames seen on the cluster. See variable vStartupPairs of [12] for details.

RxStatus Fr.h Gets the wakeup received information from the FlexRay controller.

Config Fr.h Reads a FlexRay protocol configuration parameter for a particular Flex Ray controller out of the module's configuration.

SyncIdListA and vsSyncIdListB of [12] for details.

Called by SW-Cs or BSW modules to report monitor status information to the Dem. BSW modules calling Dem\_SetEventStatus can safely

controllers physical transmit resource (e.g. message buffer).

Correction and vInterimOffsetCorrection of [12] for details.

Gets a list of syncframes received or transmitted on channel A and channel B via the even and odd communication cycle. See variables vs

Reconfigures a given LPdu according to the parameters (FrameId, Channel, CycleRepetition, CycleOffset, PayloadLength, HeaderCRC) at

Indication of a received PDU from a lower layer communication

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfo

<span id="page-111-0"></span>**8.8.2 Optional Interfaces**

**[SWS\_FrIf\_05044]**⌈

Dem\_SetEvent-

Det\_Report-

Fr\_CancelTxL-

Fr\_GetChannel-

Fr\_GetClock-

Fr\_GetNm-

Fr\_GetNumOf-

Fr\_GetSync-

Fr\_GetWakeup-

Fr\_PrepareL-

Fr\_ReadCC-

Fr\_ReconfigL-

FrArTp\_Rx-Indication

FrArTp\_Trigger-Transmit

Pdu Fr.h

FrameList Fr.h

Pdu Fr.h Prepares a LPdu.

FrNm\_ FrIf.h

FrNm\_ FrIf.h

runtime.

interface module.

*API Function Header* 

Status Dem.h

fulfill an optional functionality of the FlexRay Interface

*File Description*

Error Det.h Service to report development errors.

Status Fr.h Gets the channel status information.

Fr\_AllSlots Fr.h Invokes the CC CHI command 'ALL\_SLOTS'.

ignore the return value.

Ptr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without

transmission of a PDU, or the failure to transmit a PDU.

transmission of a PDU, or the failure to transmit a PDU.

transmission of a PDU, or the failure to transmit a PDU.

FrTrcv.h This function disables the specified branch on the addressed (active

FrTrcv.h This function enables the specified branch on the addressed (active

All mandatory errors defined by the FlexRay EPL [5] which are supported by the FlexRay transceiver hardware can be accessed via this API:In addition to errors on the physical layer and local to the ECU

Indication of a received PDU from a lower layer communication

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfo Ptr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without

Indication of a received PDU from a lower layer communication

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfo Ptr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without

Indication of a received PDU from a lower layer communication

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfo Ptr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without

changing PduInfoPtr.

interface module.

changing PduInfoPtr.

interface module.

changing PduInfoPtr.

star) transceiver.

star) transceiver.

interface module.

changing PduInfoPtr.

Confirmation FrTp.h The lower layer communication interface module confirms the

Confirmation FrTp.h The lower layer communication interface module confirms the

Confirmation FrTp.h The lower layer communication interface module confirms the

FrArTp\_Tx-

FrNm\_Rx-Indication

FrNm\_Trigger-Transmit

FrNm\_Tx-

FrTp\_Rx-Indication

FrTp\_Trigger-Transmit

FrTp\_Tx-

FrTrcv\_Disable-Transceiver-Branch

FrTrcv\_Enable-Transceiver-Branch

FrTrcv\_Get-Transceiver-

Mirror\_Report-

PduR\_FrIfRx-Indication

PduR\_FrIf-TriggerTransmit

Error

FrNm\_ FrIf.h

FrNm\_ FrIf.h

FrNm\_ FrIf.h

FrNm\_ FrIf.h

FrTrcv.h

PduR\_ FrIf.h

PduR\_ FrIf.h

113 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

hardware, a global error flag is provided.

FlexRayFrame Mirror.h Reports a received or transmitted FlexRay frame or a Tx conflict.

The lower layer communication interface module confirms the transmission of a PDU, or the failure to transmit a PDU.

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfo Ptr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_NOT\_OK without

transmission of a PDU, or the failure to transmit a PDU.

Indication Xcp.h Indication of a received PDU from a lower layer communication

Confirmation Xcp.h The lower layer communication interface module confirms the

interface module.

changing PduInfoPtr.

114 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

PduR\_FrIfTx-Confirmation

Xcp\_FrIfRx-

Xcp\_FrIf-

Xcp\_FrIfTx-

⌋()

TriggerTransmit Xcp.h

PduR\_ FrIf.h

115 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

This chapter lists all interfaces where the target API service of any upper layer, which require one or more of these mentioned interfaces to be called has to be set up by static configuration of the FlexRay Interface. The target function is usually a call-back

function. The names of these kinds of interfaces are not fixed because they are

These call-back services are specified and implemented in the upper layer BSW modules, which use the FlexRay Interface according to [2]. The specific call-back notification is specified in the corresponding AUTOSAR SWS document (see chapter

functionality described within this specification, also support other non-AUTOSAR upper layer software modules (CDs), provided that these modules interact with the FrIf in the same manner as the upper layer AUTOSAR BSW modules. In particular, those non-AUTOSAR modules need to provide APIs as described in this chapter.

In addition to upper layer AUTOSAR BSW modules, the FrIf can, with the

**[SWS\_FrIf\_05729]** ⌈Configuration of <UL\_RxIndication>: If the parameter FrIfUserRxIndicationUL is set to FR\_AR\_TP, <UL\_RxIndication> must be

**[SWS\_FrIf\_05730]** ⌈Configuration of <UL\_RxIndication>: If the parameter FrIfUserRxIndicationUL is set to FR\_NM, <UL\_RxIndication> must be

**[SWS\_FrIf\_05731]** ⌈Configuration of <UL\_RxIndication>: If the parameter FrIfUserRxIndicationUL is set to FR\_TP, <UL\_RxIndication> must be

**[SWS\_FrIf\_05732]** ⌈Configuration of <UL\_RxIndication>: If the parameter FrIfUserRxIndicationUL is set to PDUR, <UL\_RxIndication> must be

**[SWS\_FrIf\_05733]** ⌈Configuration of <UL\_RxIndication>: If the parameter

**[SWS\_FrIf\_05434]** ⌈Configuration of <UL\_RxIndication>: If the parameter FrIfUserRxIndicationUL is set to FR\_TSYN, <UL\_RxIndication> must be

FrIfUserRxIndicationUL is set to XCP , <UL\_RxIndication> must be

<span id="page-114-0"></span>**8.8.3 Configurable Interfaces**

configurable.

FrArTp\_RxIndication.⌋ ()

FrNm\_RxIndication.⌋ ()

FrTp\_RxIndication.⌋ ()

PduR\_FrIfRxIndication.⌋ ()

Xcp\_FrIfRxIndication.⌋ ()

FrTSyn\_RxIndication. ⌋ ()

3).

116 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

**[SWS\_FrIf\_05734]** ⌈Configuration of <UL\_TxConfirmation>: If the parameter

**[SWS\_FrIf\_05735]** ⌈Configuration of <UL\_TxConfirmation>: If the parameter

**[SWS\_FrIf\_05736]** ⌈Configuration of <UL\_TxConfirmation>: If the parameter

**[SWS\_FrIf\_05737]** ⌈Configuration of <UL\_TxConfirmation>: If the parameter

**[SWS\_FrIf\_05738]** ⌈Configuration of <UL\_TxConfirmation>: If the parameter

**[SWS\_FrIf\_05739]** ⌈Configuration of <UL\_TriggerTransmit>: If the parameter

**[SWS\_FrIf\_05740]** ⌈ Configuration of <UL\_TriggerTransmit>: If the parameter

**[SWS\_FrIf\_05741]** ⌈ Configuration of <UL\_TriggerTransmit>: If the parameter

**[SWS\_FrIf\_05742]** ⌈ Configuration of <UL\_TriggerTransmit>: If the parameter

**[SWS\_FrIf\_05743]** ⌈ Configuration of <UL\_TriggerTransmit>: If the parameter

**[SWS\_FrIf\_05759]** ⌈ Configuration of <UL\_TriggerTransmit>: If the parameter

FrIfUserTxUL is set to FR\_TSYN, <UL\_TriggerTransmit> must be

FrIfUserTxUL is set to XCP, <UL\_TriggerTransmit> must be Xcp\_TriggerTransmit. ⌋

FrIfUserTxUL is set to FR\_AR\_TP, <UL\_TriggerTransmit> must be

FrIfUserTxUL is set to FR\_NM, <UL\_TriggerTransmit> must be

FrIfUserTxUL is set to FR\_TP, <UL\_TriggerTransmit> must be

FrIfUserTxUL is set to PDUR, <UL\_TriggerTransmit> must be

FrIfUserTxUL is set to FR\_AR\_TP, <UL\_TxConfirmation> must be

FrIfUserTxUL is set to FR\_NM, <UL\_TxConfirmation> must be

FrIfUserTxUL is set to FR\_TP, <UL\_TxConfirmation> must be

FrIfUserTxUL is set to PDUR, <UL\_TxConfirmation> must be

FrIfUserTxUL is set to XCP , <UL\_TxConfirmation> must be

FrArTp\_TxConfirmation.⌋ ()

FrNm\_TxConfirmation.⌋ ()

FrTp\_TxConfirmation.⌋ ()

PduR\_FrIfTxConfirmation.⌋ ()

Xcp\_FrIfTxConfirmation.⌋ ()

FrArTp\_TriggerTransmit. ⌋ ()

FrNm\_TriggerTransmit. ⌋ ()

FrTp\_TriggerTransmit. ⌋ ()

PduR\_TriggerTransmit. ⌋ ()

FrTSyn\_TriggerTransmit. ⌋ ()

()

117 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

void <User\_TxConfirmation> (

PduIdType TxPduId, Std\_ReturnType result

*Description* Indication of a received PDU from a lower layer communication interface module.

During the execution of this API service, the upper layer BSW module that is the final recipient of this PDU is expected to retrieve (i.e. copy) the SDU (i.e. the payload of the PDU) by means of the pointer PduInfoPtr which contains the received data

Caveats of <UL\_RxIndication>: This API service is called during the execution of the

**8.8.3.1 <UL\_RxIndication>**

*Service Name* <User\_RxIndication>

)

RxPdu

Pdu InfoPtr

*Sync/Async* Synchronous

void <User\_RxIndication> ( PduIdType RxPduId,

Id ID of the received PDU.

PDU.

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Contains the length (SduLength) of the received PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this

**[SWS\_FrIf\_05045]**⌈

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* configurable

address and received data length.

**8.8.3.2 <UL\_TxConfirmation>**

**[SWS\_FrIf\_05046]**⌈

*Syntax*

[FlexRay Job List Execution Function.](#page-35-0)

*Service Name* <User\_TxConfirmation>

)

*(in)*

⌋()

**Note:**

118 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Description* Within this API, the upper layer module (called module) shall check whether the

Contains a pointer to a buffer (SduDataPtr) to where the SDU data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU data in SduLength.

E\_OK: SDU has been copied and SduLength indicates the number of

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid data.

*Sync/Async* Synchronous

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

*(inout)* None

*(out)* None

*Return value* None

*Available via* configurable

the [FlexRay Job List Execution Function.](#page-35-0)

<span id="page-117-0"></span>**8.8.3.3 <UL\_TriggerTransmit>**

*Name* <User\_TriggerTransmit>

)

*Sync/Async* Synchronous

*(inout)* PduInfoPtr

Std\_- Return-Type

*(out)* None

**[SWS\_FrIf\_05047]**⌈

*Service* 

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU failed.

PDU, or the failure to transmit a PDU.

TxPduId ID of the PDU that has been transmitted.

*Description* The lower layer communication interface module confirms the transmission of a

Caveats of <UL\_TxConfirmation>: This API service is called during the execution of

Std\_ReturnType <User\_TriggerTransmit> (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*(in)* TxPduId ID of the SDU that is requested to be transmitted.

copied bytes.

PduIdType TxPduId, PduInfoType\* PduInfoPtr

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_

Caveats of <UL\_TriggerTransmit>: This API service is called during the execution of

*Reentrancy* Reentrant for different FrIf\_LPduIdx, non reentrant for same FrIf\_LPduIdx

FrIf\_CtrlIdx Index of the FlexRay CC to address.

*Description* User defined communication operation in order to support hardware specific or

Caveats of <Free\_Op\_A>: This API service is called during the execution of the

additional communication controller features to increase performance.

FrIf\_LPduIdx This index is used to uniquely identify a FlexRay frame.

NOT\_OK without changing PduInfoPtr.

*Available via* configurable

**8.8.3.4 <Free\_Op\_A>**

*Service Name* <Free\_Op\_A>

*Sync/Async* Synchronous

)

**[SWS\_FrIf\_05316]**⌈

the [FlexRay Job List Execution Function.](#page-35-0)

void <Free\_Op\_A> ( uint8 FrIf\_CtrlIdx, uint16 FrIf\_LPduIdx

⌋()

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* FrIf\_Externals.h

[FlexRay Job List Execution Function.](#page-35-0)

*(in)*

⌋()

119 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

120 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Reentrancy* Reentrant for different FrIf\_LPduIdx. Non reentrant for the same FrIf\_LPduIdx.

FrIf\_CtrlIdx ID of the addressed FlexRay CC

FrIf\_LPduIdx ID of the transmitted FlexRay frame

**8.8.3.5 <Free\_Op\_B>**

*Service Name* <Free\_Op\_B>

*Sync/Async* Synchronous

)

void <Free\_Op\_B> ( uint8 FrIf\_CtrlIdx, uint16 FrIf\_LPduIdx

*Reentrancy* Reentrant for different FrIf\_LPduIdx, non reentrant for same FrIf\_LPduIdx

FrIf\_CtrlIdx Index of the FlexRay CC to address.

*Description* User defined communication operation in order to support hardware specific or

Caveats of <Free\_Op\_B>: This API service is called during the execution of the

void <UL\_TxConflictNotification> (

uint8 FrIf\_CtrlIdx, uint16 FrIf\_LPduIdx

additional communication controller features to increase performance.

FrIf\_LPduIdx This index is used to uniquely identify a FlexRay frame.

**[SWS\_FrIf\_05317]**⌈

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

**[SWS\_FrIf\_91001]**⌈

*Available via* FrIf\_Externals.h

[FlexRay Job List Execution Function.](#page-35-0)

**8.8.3.6 <UL\_TxConflictNotification>**

*Service Name* <UL\_TxConflictNotification>

)

*Sync/Async* Synchronous

*(in)*

⌋()

*Syntax*

*Parameters (in)*

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

121 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Description* Notification in case a TxConflict has been detected.

*Available via* FrIf\_Externals.h

⌋()

122 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

Figure 9-1: [TransmitWithImmediateBufferAccess](#page-121-2)

opt Fr\_TransmitTxLSdu() returned E\_OK

Fr\_TransmitTxLSdu()

[Pdu's TxConfCounter < PDU's CounterLimit]:Increment PDU's

TxConfCounter()

Fr\_LSduLength()

Fr\_TransmitTxLPdu(Std\_ReturnType, uint8, uint16, const uint8\*, uint8, Fr\_SlotAssignmentType\*\*)

Use TxPduId to find out appropriate FlexRay Driver, Fr\_CtrlIdx and Fr\_LPDU()

Use PduInfoPtr to find out Fr\_SduPtr and

<span id="page-121-0"></span>**9 Sequence Diagrams**

<span id="page-121-2"></span><span id="page-121-1"></span>**9.1 Data Transmission**

to ease understanding of the specification.

**9.1.1 TransmitWithImmediateBufferAccess**

FrIf\_Transmit(Std\_ReturnType, PduIdType,

FrIf\_Transmit()

const PduInfoType \*)

The sequence diagrams in this chapter show the basic operations carried out in a FlexRay Cluster's [FlexRay Job List Execution Function](#page-35-0) when executing the various Communication Operations. They also show the interaction of the FrIf with the upper

Please note that the sequence diagrams are an extension for illustrational purposes

UpperLayerforFrIf FrIf: FrIf Fr: Fr

layer [BSW](#page-10-2) module and with the underlying FlexRay Driver.

FrIf: FrIf Fr: Fr

First Joblist Handling

[PDU's TrigTxCounter < PDU's CounterLimit] : Increment PDU's TrigTxCounter()

Set Fr\_SduPtr to a temporary L-SDU buffer in the FrIf()

Determine PDU's Byte Offset in Fram and PDU-owning Upper Layer, Set FrIf\_SduPtr = Fr\_LSduPtr + ByteOffset()

[Fr\_TransmitTxSdu() returned E\_NOT\_OK] : Roll back the changed values for TxConfCounter for each PDU that is uo-to-date in this Frame and the TriggerTxCounter for each PDU that is up-to-date in this Frame

Fr\_TransmitTxLPdu(Std\_ReturnType, uint8, uint16, const uint8\*, uint8, Fr\_SlotAssignmentType\*\*)

[Update-Bit configured for this PDU] : Mark PDU's Update-Bit as "outdated"()

[Update-Bit configured for this PDU] : Mark PDU's Update-Bit as

Decrement PDU's TrigTxCounter()

[PDU's TxConfCounter < PDU's CounterLimit] : Increment PDU's TXConfCounter()

"up-to-date"()

Fr\_TransmitTxLSdu()

123 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

Figure 9-2: [TransmitWithDecoupledBufferAccess](#page-122-0)

alt opt(AlwaysTransmit == TRUE) || (At least one PDU is up-to-date)

FrIf\_JobListExec\_<FrIfCluster.ShortName>

"PDU is up-to-date" meand "PDU's Update Bit is marked as up to date"

FrIf\_JobListExec\_<FrIfCluster.ShortName>()

<span id="page-122-0"></span>**9.1.2 TransmitWithDecoupledBufferAccess**

Interrupt Service Routine

FrIf\_Transmit(Std\_ReturnType, PduIdType, const PduInfoType \*)

FrIf\_Transmit()

()

<UL\_TriggerTransmit>(TxPduId, FrIf\_SduPtr)

<UL\_TriggerTransmit>()

Upper Layer for FrIf

alt PDU's TrigTxCounter > 0 || (FrIfNodeMode == true)

loop

[YES]

[NO]

124 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

Figure 9-3: [ProvideTxConfirmation](#page-123-0)

<span id="page-123-0"></span>**9.1.3 ProvideTxConfirmation**

Upper Layer for FrIf Interrupt Service Routine «module»

()

FrIf\_JobListExec\_<FrIfCluster.ShortName>

opt PDU's TxConfCounter > 0 && TxConfirmation is configured for this PDU

<UL\_TxConfirmation>(PduIdType, Std\_ReturnType)

<UL\_TxConfirmation>()

FrIf\_JobListExecution\_<ClstIdx>()

loop For each PDU in this Frame opt Fr\_TxLSduStatus == FR\_TRANSMITTED FrIf

FrIf Joblist Handling

checking the TxLSdu Status()

Fr\_CheckTxLPduStatus(return, Fr\_CtrlIdx, Fr\_LPduIdx, Fr\_TxLPduStatusPtr, Fr\_SlotAssignmentPtr)

Use Fr\_LPduIdx to find out actual transmit buffer of

AUTOSAR CP R19-11

«module» Fr

Check Tx Status of Buffer()

CC Fr\_CtrlIdx()

Fr\_CheckTxLSduStatus()

Decrement PDU's TxConfCounter()

Determine FrTxPduId and PDU-owning Upper Layer()

Determine DriverIdx, Fr\_LPduIdx, and Fr\_CtrlIdx for

Set Fr\_TxLSduStatusPtr to &FrIf\_TxLSduStatus()

125 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

Figure 9-4: [ReceiveAndIndicate](#page-124-1)

Act as if Update Bit was configured and PDU was marked as

FrIf\_JobListExec\_<FrIfCluster.ShortName>()

<UL\_RxIndication>(PduIdType, const uint8\*)

<UL\_RxIndication>()

Upper Layer for FrIf Interrupt Service Routine «module»

FrIf\_JobListExec\_<FrIfCluster.ShortName>()

«module» FrIf

FrIf Jobllist Handling

Fr\_ReceiveRxLPdu(Std\_ReturnType, uint8, uint16, uint8\*\*, Fr\_RxLPduStatusType\*\*, uint8\*\*, Fr\_SlotAssignmentType\*\*)

buffer in the FrIf()

Set Fr\_LSduStatusPtr to &FrIf\_LSduStatus; Set Fr\_LSduLengthPtr to &FrIf\_LSduLength()

Set FrSduPtr to a temporary L-SDU

Determine DriverIdx, Fr\_LPduIdx, and Fr\_CtrlIdx for receiving()

Fr\_ReceiveRxLSdu()

Determine FrRxPduId and Byte Offset of PDU in Frame()

Write the L-SDU's receive status to \*Fr\_RxLSduStatusPtr; Write the length of the recieved L-SDU to \*Fr\_LSduLengthPtr()

Use Fr\_LSduPtr and Fr\_LSduLength to copy L-

Use Fr\_LPduIdx to find out actual receive

SDU from CC receive buffer()

buffer of CC Fr\_CtrlIdx()

<span id="page-124-0"></span>**9.2 Data Reception**

<span id="page-124-1"></span>**9.2.1 ReceiveAndIndicate**

opt Fr\_LSduStatus == FR\_RECEIVED

loop For each PDU in this Frame

[FALSE]

[TRUE]

alt PDU's FRIF\_PDU\_UPDATE\_BIT\_OFFSET == .1

up-to-date

Copy PDU to internal location()

opt PDU is marked as "up-to-date"

AUTOSAR CP R19-11

Fr

«module» Fr

126 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

Figure 9-5: [ReceiveAndStore](#page-125-0)

Act as if Update Info was contained and PDU was up-to-date.

opt PDU is marked as "up-to-date"

[FALSE]

opt Fr\_LSduStatus == FR\_RECEIVED

loop For each PDU in this Frame

[TRUE]

FrIf\_JobListExec\_<FrIfCluster.ShortName>

()

alt PDU's FRIF\_PDU\_UPDATE\_BIT\_OFFSET == .1

the FrIf

<span id="page-125-0"></span>**9.2.2 ReceiveAndStore**

()

Interrupt Service Routine «module»

FrIf\_JobListExec\_<FrIfCluster.ShortName>

FrIf

FrIf Joblist Handling

the FrIf()

Write the L-SDU's receive status to "Fr\_RxLSduStatusPtr; Write the length of the received L-SDU to "Fr\_LSduLengthPtr()

Fr\_ReceiveRxLSdu()

Copy payload from (Fr\_LSduTempBuffer + ByteOffset) to PDU's dedicated local buffer in

Memorize that PDU's FrIf buffer has been updated()

Determine Fr\_RxPduId and ByteOffset of PDU in Frame()

Fr\_LSduPtr, Fr\_LSduLengthPtr)

Set FrSduPtr to a temporary L-SDU buffer in

Set Fr\_LSduStatusPtr to &FrIf\_LSduStatus; Set Fr\_LSduLengthPtr to &FrIf\_LSduLength()

Determine DriverIdx, Fr\_LPduIdx, and

Fr\_CtrlIdx for receiving()

Use Fr\_LPduIdx to find out actual receive buffer of

Use Fr\_LSduPtr and Fr\_LSduLength to copy L-

Std\_ReturnType:=Fr\_ReceiveRxLSdu(Fr\_LPduIdx, Fr\_CtrlIdx,

SDU from CC receive buffer()

CC Fr\_CtrlIdx()

FrIf Joblist Handling

Determine Fr\_RxPduId and PDU-owning Upper Layer()

Set FrIf\_SduPtr to PDU's local buffer in the FrIf()

Reset Information that PDU's FrIf buffer has been updated()

FrIf

127 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

<span id="page-126-0"></span>**9.2.3 ProvideRxIndication**

opt PDU is marked as "up-to-date"

Copy PDU to internal location and process PDU()

loop For each PDU in this Frame

Upper Layer for FrIf Interrupt Service Routine «module»

()

<UL\_RxIndication>()

<UL\_RxIndication>(PduIdType, const uint8\*)

()

FrIf\_JobListExec\_<FrIfCluster.ShortName>

FrIf\_JobListExec\_<FrIfCluster.ShortName>

Figure 9-6: [ProvideRxIndication](#page-126-0)

128 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

<span id="page-127-0"></span>**9.2.4 Cancel Transmission**

Figure 9-7: Cancel Transmission

129 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

<span id="page-128-0"></span>**9.3 Prepare LPDU**

Upper Layer for FrIf «module»

FrIf\_JobListExec\_<FrIfCluster.ShortName>

FrIf\_JobListExec\_<FrIfCluster.ShortName>

Figure 9-8: Prepare LPdu

()

()

FrIf

«module» Fr

Fr\_PrepareLPdu(Fr\_CtrlIdx, Fr\_LPduIdx)

Figure out the physical resource (e.g. a buffer), mapped to the processing of the FlexRay frame identified by Fr\_LPduIdx

Fr\_PrepareLPdu()

[Buffer reconfiguration necessary]: Configure the physical resource (a buffer) appropriate for Fr\_LPduIdx operation (SlotId, Cycle filter, payload length, header CRC, etc) if the MCG uses the reconfiguration feature

130 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

<span id="page-129-0"></span>**10 Configuration Specification**

<span id="page-129-1"></span>**10.1 How to Read this Chapter**

Interface.

Note:

Note:

configuration time.

<span id="page-129-2"></span>*SWS\_BSWGeneral.*

This chapter defines configuration parameters and their clustering into containers. Chapter [10.1](#page-129-1) gives information to help understanding the subsequent chapters. Chapter [10.2](#page-129-2) specifies the structure (containers) and the parameters of the FlexRay

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

The listed configuration items can be derived from a network description database, which is based on the EcuConfigurationTemplate. The configuration tool has to

These dependencies between FlexRay Interface and FlexRay Driver configuration

meanings of the parameters are described in chapter 7 and chapter 8

The configuration tool must check the consistency of the configuration at

must be provided at configuration time by the configuration tools.

Chapter [9.3](#page-128-0) specifies published information of the FlexRay Interface.

**10.2Containers and Configuration Parameters**

extract all information to configure the FrIf module.

131 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

FrIfController: EcucParamConfContainerDef

Figure 10-1: FlexRay Interface Module

FrIfTransceiver: EcucParamConfContainerDef upperMultiplicity = 2 lowerMultiplicity = 1

+subContainer

<span id="page-130-0"></span>**10.2.1 FrIf**

*SWS Item* **ECUC\_FrIf\_06087 :** 

upperMultiplicity = \* lowerMultiplicity = 1

FrIfCluster: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

+subContainer

+container

+container

*Container Name Multiplicity Scope / Dependency* 

FrIfGeneral: EcucParamConfContainerDef

*Module Description* Configuration of the FrIf (FlexRay Interface) module.

FrIfConfig: EcucParamConfContainerDef FrIfMaxPduCnt:

+parameter

+subContainer

+subContainer

+subContainer

*Supported Config Variants* VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

FrIfConfig 1 This container contains the configuration parameters and sub

FrIfGeneral 1 This container contains the general configuration parameters of the FlexRay Interface.

> FrIfFrameStructure: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1

FrIfPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

FrIfJobList: EcucParamConfContainerDef

> FrIfFrameTriggering: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

containers of the AUTOSAR FrIf module.

+subContainer

+subContainer

+subContainer

FrIfPdusInFrame: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

FrIfPduDirection: EcucChoiceContainerDef

FrIfJob: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

FrIfRxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0 FrIfTxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

+choice

FrIfLPduIdx: EcucIntegerParamDef symbolicNameValue = true max = 4095 min = 0

+parameter

FrIfLPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

*Module Name FrIf*

*Post-Build Variant Support* true

*Included Containers* 

FrIf: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

132 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Description* Configuration parameter to enable/disable FrIf support to enable/disable

<span id="page-131-0"></span>**10.2.2 FrIfGeneral**

*SWS Item* **ECUC\_FrIf\_05360 :** 

*SWS Item* **ECUC\_FrIf\_06112 :**  *Name* FrIfAbsTimerIdx *Parent Container* FrIfGeneral

*Type* EcucIntegerParamDef

*Description* This container contains the general configuration parameters of the

FlexRay Interface.

*Description* Maximum number of supported absolute timers.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Configuration parameter to enable/disable FrIf support to enable/disable of

switching from key-slot / single-slot mode to all slot mode.

reporting received/transmitted frames to the Bus Mirroring module.

*Container Name* FrIfGeneral

*Parent Container* FrIf

*Configuration Parameters* 

*Multiplicity* 1

*Range* 1 .. 15 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FrIfGeneral

*Scope / Dependency* scope: local

*Parent Container* FrIfGeneral

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrIf\_00002 :**  *Name* FrIfCancelTransmitSupport

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*SWS Item* **ECUC\_FrIf\_06124 :**  *Name* FrIfBusMirroringSupport

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_FrIf\_06108 :**  *Name* FrIfAllSlotsSupport

*Type* EcucBooleanParamDef

133 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Description* Configuration parameter to enable/disable FrIf support to disable branches

*Parent Container* FrIfGeneral

*Scope / Dependency* scope: local

*Parent Container* FrIfGeneral

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FrIfGeneral

*Scope / Dependency* scope: local

*Parent Container* FrIfGeneral

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_FrIf\_06102 :** 

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_FrIf\_06110 :**  *Name* FrIfDisableLPduSupport

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrIf\_06080 :**  *Name* FrIfDevErrorDetect

*Type* EcucBooleanParamDef

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

of an active star.

*Value Configuration Class Pre-compile time* X All Variants

*Name* FrIfDisableTransceiverBranchSupport

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Description* Configuration parameter to enable/disable FrIf support to request the

*Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Configuration parameter to enable/disable FrIf support to disables the

hardware resource of a LPdu for transmission/reception.

true: detection and notification is enabled.

false: detection and notification is disabled.

cancellation of the I-PDU transmission to FrDrv.

134 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Link time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*SWS Item* **ECUC\_FrIf\_06103 :** 

*Type* EcucBooleanParamDef

*Parent Container* FrIfGeneral

*Scope / Dependency* scope: local

*Parent Container* FrIfGeneral

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FrIfGeneral

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_FrIf\_06119 :**  *Name* FrIfFreeOpBApiName

*Type* EcucStringParamDef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_FrIf\_06118 :**  *Name* FrIfFreeOpAApiName

*Type* EcucStringParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Name* FrIfEnableTransceiverBranchSupport

of an active star.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Configuration parameter to enable/disable FrIf support to enable branches

*Description* API name that is called when FREE\_OP\_A is selected as communication

*Pre-compile time* X All Variants

*Description* API name that is called when FREE\_OP\_B is selected as communication

operation. See also chapter 8.8.3 Configurable Interfaces.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

operation. See also chapter 8.8.3 Configurable Interfaces.

135 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Post-build time* --

*Description* Defines header file for configurable FREE\_OP\_A / FREE\_OP\_B functions.

*Pre-compile time* X All Variants

*Description* Configuration parameter to enable/disable FrIf support to enable/disable of

*Description* Configuration parameter to enable/disable FrIf support to enable/disable of

polling the FlexRay Driver to getting CC clock correction values.

polling the FlexRay Driver to getting error information about the FlexRay

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

communications bus.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Scope / Dependency* scope: local

*Parent Container* FrIfGeneral

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FrIfGeneral

*Scope / Dependency* scope: local

*Parent Container* FrIfGeneral

*Scope / Dependency* scope: local

*Parent Container* FrIfGeneral

*SWS Item* **ECUC\_FrIf\_06114 :**  *Name* FrIfGetNmVectorSupport

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_FrIf\_06105 :** 

*Type* EcucBooleanParamDef

*Name* FrIfGetGetChannelStatusSupport

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_FrIf\_06106 :** 

*Type* EcucBooleanParamDef

*Name* FrIfGetClockCorrectionSupport

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_FrIf\_06120 :**  *Name* FrIfFreeOpsHeader

*Type* EcucStringParamDef

136 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Description* Configuration parameter to enable/disable FrIf support to get the FlexRay

Transceiver errors by calling the FlexRay Transceiver module.

*Description* Configuration parameter to enable/disable FrIf support to request the

FlexRay hardware NMVector.

*Link time* -- *Post-build time* --

*Description* Configuration parameter to enable/disable FrIf support to enable/disable of

*Description* Configuration parameter to enable/disable FrIf support to enable/disable of

polling the FlexRay Driver for the actual number of received startup frames

polling the FlexRay Driver to getting a list of actual received sync frames.

*Value Configuration Class Pre-compile time* X All Variants

*Name* FrIfGetNumOfStartupFramesSupport

on the bus.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FrIfGeneral

*Scope / Dependency* scope: local

*Parent Container* FrIfGeneral

*Scope / Dependency* scope: local

*Parent Container* FrIfGeneral

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrIf\_06111 :** 

*Name* FrIfGetWakeupRxStatusSupport

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_FrIf\_06101 :** 

*Type* EcucBooleanParamDef

*Name* FrIfGetTransceiverErrorSupport

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_FrIf\_06107 :** 

*Type* EcucBooleanParamDef

*Name* FrIfGetSyncFrameListSupport

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_FrIf\_06104 :** 

*Type* EcucBooleanParamDef

*Type* EcucBooleanParamDef

137 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Link time* --

*Pre-compile time* X All Variants

*Description* Defines header files for callback functions which shall be included in case of CDDs. Range of characters is 1.. 32.

*Description* Configuration parameter to enable/disable FrIf support to get the wakeup received information from the FlexRay controller.

*Description* Maximum number of FlexRay Clusters that the FlexRay Interface supports.

*Parent Container* FrIfGeneral

*Scope / Dependency* scope: local

*Parent Container* FrIfGeneral

*Scope / Dependency* scope: local

*Parent Container* FrIfGeneral

*Scope / Dependency* scope: local

*Parent Container* FrIfGeneral

*Multiplicity* 0..\*

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_FrIf\_06116 :**  *Name* FrIfPublicCddHeaderFile

*Type* EcucStringParamDef

*Multiplicity* 1

*Range* 1 .. 15 *Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_FrIf\_06082 :**  *Name* FrIfNumCtrlSupported

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Range* 1 .. 15 *Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_FrIf\_06081 :**  *Name* FrIfNumClstSupported

*Type* EcucIntegerParamDef

*Type* EcucBooleanParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Maximum number of FlexRay CCs that the FlexRay Interface supports

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

138 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Configuration parameter to enable/disable FrIf support to enable/disable

the reconfiguration of a given LPdu according to the parameters (FrameId, Channel, CycleRepetition, CycleOffset, PayloadLength, HeaderCRC) at

*Description* Configuration parameter to enable/disable the optional FrIf\_ReadCCConfig

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

runtime.

*Name* FrIfTxConflictNotificationHeaderName

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Configuration of the header file name that defines the UL\_TxConflictNotification.

*Scope / Dependency* scope: local

*Parent Container* FrIfGeneral

*Scope / Dependency* scope: local

*Parent Container* FrIfGeneral

*Scope / Dependency* scope: local

*Parent Container* FrIfGeneral

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_FrIf\_06123 :** 

*Type* EcucStringParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_FrIf\_06109 :**  *Name* FrIfReconfigLPduSupport

*Type* EcucBooleanParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*SWS Item* **ECUC\_FrIf\_06117 :**  *Name* FrIfReadCCConfigApi

*Type* EcucBooleanParamDef

API.

139 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Description* Enables/disables the existence of the FrIf\_GetVersionInfo() API service true: FrIf\_GetVersionInfo() API service exists

false: FrIf\_GetVersionInfo() API service does not exist

*Scope / Dependency* scope: local

*Parent Container* FrIfGeneral

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FrIfGeneral

*Multiplicity* 0..1

*Range* 0 .. 1 *Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrIf\_06083 :**  *Name* FrIfVersionInfoApi *Parent Container* FrIfGeneral

*Type* EcucBooleanParamDef

*Multiplicity Configuration* 

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_FrIf\_00001 :**  *Name* FrIfUnusedBitValue

*Type* EcucIntegerParamDef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_FrIf\_06122 :** 

*Type* EcucStringParamDef

*Name* FrIfTxConflictNotificationName

detected.

dependency: FrIfTxConflictNotificationName

*Description* Configuration of the API name that is called in case a TxConflict has been

*Pre-compile time* X All Variants

dependency: FrIfTxConflictNotificationHeaderName

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Set unused bits of transmitted Pdus to a defined value.

*Value Configuration Class Pre-compile time* X All Variants

LINK-TIME, VARIANT-POST-BUILD

This container specifies a FrIf Cluster and all related data which is required to enable communication of the Cluster. A Cluster may consist of more

*Pre-compile time* X VARIANT-PRE-COMPILE, VARIANT-

Clusters. Upper layer BSW modules and the FrIf itself use this index to

140 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Description* Indicates whether NIT error status of each cluster shall be detected or not.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* -- *Post-build time* --

than one Controller.

*Link time* -- *Post-build time* --

identify a FlexRay Cluster.

*Value Configuration Class Pre-compile time* X All Variants

*Description* This parameter provides a zero-based consecutive index of the FlexRay

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrIf\_05366 :** 

*SWS Item* **ECUC\_FrIf\_06002 :** 

*Name* FrIfClstIdx *Parent Container* FrIfCluster

*Container Name* FrIfCluster *Parent Container* FrIfConfig

*Multiplicity* false

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 63 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* FrIfCluster

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrIf\_06006 :**  *Name* FrIfGChannels

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*SWS Item* **ECUC\_FrIf\_00003 :**  *Name* FrIfDetectNITError

*Type* EcucBooleanParamDef

*No Included Containers* 

<span id="page-139-0"></span>**10.2.3 FrIfCluster**

*Description* 

*Class* 

*Post-Build Variant* 

Implementation Type: Fr\_ChannelType

141 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Description* Number of macroticks the action point is offset from the beginning of a

*Parent Container* FrIfCluster

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Description* The channels that are used by the cluster.

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_FrIf\_06008 :**  *Name* FrIfGColdStartAttempts

*Type* EcucIntegerParamDef

*Parent Container* FrIfCluster

*Multiplicity* 1

*Range* 2 .. 31 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* FrIfCluster

*Multiplicity* 1

*Range* 7 .. 63 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* FrIfCluster

*Multiplicity* 1

*Range* 1 .. 63

*SWS Item* **ECUC\_FrIf\_06020 :**  *Name* FrIfGdActionPointOffset

*Type* EcucIntegerParamDef

static slot.

*SWS Item* **ECUC\_FrIf\_06086 :**  *Name* FrIfGCycleCountMax

*Type* EcucIntegerParamDef

Implementation Type: Fr\_ChannelType

*Range* FR\_CHANNEL\_A Cluster uses channel A

FR\_CHANNEL\_AB Cluster uses channel A and B

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

FR\_CHANNEL\_B Cluster uses channel B

*Description* Maximum number of times a node in the cluster is permitted to attempt to

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Maximum cycle counter value in a given cluster.

start the cluster by initiating schedule synchronization

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Remark: Set to 63 for FlexRay Protocol 2.1 Rev. A compliance.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

142 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Default value* -- *Post-Build Variant Value* true

*Name* FrIfGdBit *Parent Container* FrIfCluster

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_FrIf\_06021 :** 

*Description* Nominal bit time in seconds

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_FrIf\_06024 :**  *Name* FrIfGdCasRxLowMax

*Type* EcucIntegerParamDef

*Parent Container* FrIfCluster

*Range* 28 .. 254

*Scope / Dependency* scope: local

*Name* FrIfGdCycle *Parent Container* FrIfCluster

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrIf\_06025 :** 

*Type* EcucFloatParamDef *Range* [2.4E-5 .. 0.016]

*SWS Item* **ECUC\_FrIf\_06026 :** 

*Name* FrIfGdDynamicSlotIdlePhase

*Description* Length of the cycle, expressed in [s]

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* T100NS --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

T200NS -- T400NS --

*Description* Upper limit of the CAS acceptance windows [gdBit]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Remark: Range 67 to 99 for FlexRay Protocol 2.1 Rev. A compliance

Remark: Lower limit 0.000024 for FlexRay Protocol 3.0 compliance.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

143 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Parent Container* FrIfCluster

*Scope / Dependency* scope: local

*Parent Container* FrIfCluster

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Range* 2 .. 63 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

*Range* 0 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrIf\_06027 :**  *Name* FrIfGdMacrotick *Parent Container* FrIfCluster

*Type* EcucFloatParamDef *Range* [1E-6 .. 6E-6]

*SWS Item* **ECUC\_FrIf\_06033 :**  *Name* FrIfGdMinislot *Parent Container* FrIfCluster

*Type* EcucIntegerParamDef

*Description* Duration of a minislot [Macroticks]

*SWS Item* **ECUC\_FrIf\_00012 :**  *Name* FrIfGdIgnoreAfterTx

*Type* EcucIntegerParamDef

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Range* 0 .. 2 *Default value* -- *Post-Build Variant Value* true

*Description* Duration of the idle phase within a dynamic slot [Minislots].

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Duration for which the bitstrobing is paused after transmission [gdBit].

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Duration of the cluster wide nominal macrotick, expressed in s

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Remark: Set to 0 for FlexRay Protocol 2.1 Rev. A compliance.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

144 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*SWS Item* **ECUC\_FrIf\_06032 :** 

*Type* EcucIntegerParamDef

*Parent Container* FrIfCluster

*Multiplicity* 1

*Range* 1 .. 31 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* FrIfGdNit *Parent Container* FrIfCluster

*Range* 2 .. 15978

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrIf\_06035 :**  *Name* FrIfGdSampleClockPeriod

*Description* Sample clock period

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_FrIf\_06036 :**  *Name* FrIfGdStaticSlot *Parent Container* FrIfCluster

*Type* EcucIntegerParamDef

*Range* T12\_5NS --

*Description* Duration of a static slot [Macroticks].

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Parent Container* FrIfCluster

*Multiplicity* 1

*Range* 3 .. 664 *Default value* --

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*SWS Item* **ECUC\_FrIf\_06034 :** 

*Type* EcucIntegerParamDef

*Name* FrIfGdMiniSlotActionPointOffset

*Description* Number of Macroticks the Minislot action point is offset from the beginning

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Remark: Range 4-661 for FlexRay Protocol 2.1 Rev. A compliance.

Remark: Upper limit 805 for FlexRay Protocol 2.1 Rev. A compliance.

of a Minislot [Macroticks].

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

T25NS -- T50NS --

*Description* Duration of the Network Idle Time [Macroticks]

145 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* FrIfCluster

*Multiplicity* 1

*Range* 0 .. 162 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* FrIfCluster

*Multiplicity* 1

*Range* 1 .. 63 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* FrIfCluster

*Multiplicity* 1

*Range* 1 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* FrIfCluster

*SWS Item* **ECUC\_FrIf\_06039 :**  *Name* FrIfGdWakeupRxIdle

*SWS Item* **ECUC\_FrIf\_06038 :**  *Name* FrIfGdTSSTransmitter

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_FrIf\_00011 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_FrIf\_06037 :**  *Name* FrIfGdSymbolWindow

*Type* EcucIntegerParamDef

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

symbol window [Macroticks].

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Number of bits in the Transmission Start Sequence [gdBits].

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Number of macroticks the action point offset is from the beginning of the

*Description* Duration of the symbol window [Macroticks].

*Name* FrIfGdSymbolWindowActionPointOffset

compliance.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Remark: Lower limit 3 for FlexRay Protocol 2.1 Rev. A compliance.

Remark: Range 0-142 for FlexRay Protocol 2.1 Rev. A compliance.

Remark: Set to GdActionPointOffset for FlexRay Protocol 2.1 Rev. A

146 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Description* Number of bits used by the node to transmit the LOW phase of awakeup

*Description* Number of bits used by the node to test the duration of the 'idle' or HIGH

*Description* Number of bits used by the node to test the duration of the LOW phase of

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

a received wakeup [gdBit].

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* The size of the window used to detect wakeups [gdBit].

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

gdWakeupSymbolTxLow.

Rev. A compliance.

compliance.

*Multiplicity* 1

*Range* 8 .. 59 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* FrIfCluster

*Multiplicity* 1

*Range* 8 .. 59 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* FrIfCluster

*Range* 76 .. 485

*Scope / Dependency* scope: local

*Parent Container* FrIfCluster

*SWS Item* **ECUC\_FrIf\_06043 :**  *Name* FrIfGdWakeupTxActive

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*SWS Item* **ECUC\_FrIf\_06041 :**  *Name* FrIfGdWakeupRxWindow

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_FrIf\_06040 :**  *Name* FrIfGdWakeupRxLow

*Type* EcucIntegerParamDef

*Type* EcucIntegerParamDef

limit 14 for FlexRay Protocol 2.1 Rev. A compliance.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

symbol and the HIGH and LOW phases of a WUDOP [gdBit].

Remarks: This parameter maps to FlexRay Protocol 2.1 Rev. A parameter

phase of a received wakeup [gdBit]. Remarks: This parameter maps to FlexRay Protocol 2.1 Rev. A parameter gdWakeupSymbolRxIdle. Lower

Remarks: This parameter maps to FlexRay Protocol 2.1 Rev. A parameter gdWakeupSymbolRxLow. Lower limit 11 for FlexRay Protocol 2.1 Rev. A

Remarks: This parameter maps to FlexRay Protocol 2.1 Rev. A parameter gdWakeupSymbolRxWindow. Upper limit 301 for FlexRay Protocol 2.1

147 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Multiplicity* 1

*Range* 15 .. 60 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* FrIfCluster

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Range* 2 .. 16 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* FrIfCluster

*Range* 8 .. 16000

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*SWS Item* **ECUC\_FrIf\_06010 :**  *Name* FrIfGMacroPerCycle

*Type* EcucIntegerParamDef

*Range* 45 .. 180

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrIf\_06009 :**  *Name* FrIfGListenNoise *Parent Container* FrIfCluster

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_FrIf\_06042 :**  *Name* FrIfGdWakeupTxIdle

*Type* EcucIntegerParamDef

*Type* EcucIntegerParamDef

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Number of bits used by the node to transmit the 'idle' part of a

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

parameter pdListenTimeout.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Number of macroticks in a communication cycle.

parameter gdWakeupSymbolTxIdle.

wakeup symbol [gdBit].

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Remarks: This parameter maps to FlexRay Protocol 2.1 Rev. A

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

presence of noise. It is used as a multiplier of the node

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Note: Lower limit 10 for FlexRay Protocol 2.1 Rev. A compliance

*Link time* X VARIANT-LINK-TIME

*Description* Upper limit for the start up listen timeout and wake up listen timeout in the

*Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Threshold used for testing the vClockCorrectionFailed counter. Defines the

number of consecutive even/odd Cycle pairs with missing clock correction terms that will cause the protocol to transition from the POC:normal active or POC:normal passive state into the POC:halt state. [Even/odd cycle

number of consecutive even/odd Cycle pairs with missing clock correction terms that will cause the protocol to transition from the POC:normal active

state to the POC:normal passive state. [Even/Odd cycle pairs]

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Threshold used for testing the vClockCorrectionFailed counter. Defines the

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Length of the Network Management vector in a cluster [bytes]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Scope / Dependency* scope: local

*Parent Container* FrIfCluster

*Multiplicity* 1

*Range* 1 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* FrIfCluster

*Multiplicity* 1

*Range* 1 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* FrIfCluster

*Multiplicity* 1

*Range* 0 .. 12 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* FrIfCluster

*SWS Item* **ECUC\_FrIf\_06014 :**  *Name* FrIfGNumberOfMinislots

*SWS Item* **ECUC\_FrIf\_06013 :** 

*Type* EcucIntegerParamDef

*Name* FrIfGNetworkManagementVectorLength

*Description* Number of minislots in the dynamic segment

*SWS Item* **ECUC\_FrIf\_06012 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_FrIf\_06011 :** 

*Type* EcucIntegerParamDef

*Name* FrIfGMaxWithoutClockCorrectFatal

pairs].

*Name* FrIfGMaxWithoutClockCorrectPassive

148 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

Remark: Upper limit 7986 for FlexRay Protocol 2.1 Rev. A compliance

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

cluster. This parameter maps to FlexRay Protocol 2.1 Rev. A parameter

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Range* 0 .. 7988

*Scope / Dependency* scope: local

*Parent Container* FrIfCluster

*Range* 2 .. 1023

*Scope / Dependency* scope: local

*Parent Container* FrIfCluster

*Range* 0 .. 127 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* FrIfCluster

*Multiplicity* 1

*Range* 2 .. 15 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrIf\_06003 :** 

*SWS Item* **ECUC\_FrIf\_06019 :** 

*Type* EcucIntegerParamDef

*Name* FrIfGSyncFrameIDCountMax

*Multiplicity* 1

*SWS Item* **ECUC\_FrIf\_06018 :**  *Name* FrIfGPayloadLengthStatic

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*SWS Item* **ECUC\_FrIf\_06015 :**  *Name* FrIfGNumberOfStaticSlots

*Type* EcucIntegerParamDef

*Description* Number of static slots in the static segment

*Description* Payload length of a static frame [16 bit words]

gSyncNodeMax.

*Type* EcucIntegerParamDef

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Maximum number of distinct syncframe identifiers present in a given

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

149 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

150 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

FrIfController 1..\* This container contains the configuration of FlexRay CC.

*Name* FrIfMainFunctionPeriod

*Type* EcucFloatParamDef

plan its tasks.

*Description* The execution cycle of the FrIf\_MainFunction\_<FrIfCluster.ShortName>()

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

0..1

*Container Name Multiplicity Scope / Dependency* 

*Description* Additional timespan in macroticks which takes jitter into account to be able

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Cluster to be performed by

in seconds. The FrIf does not require this information but the BSW scheduler, which invokes the cluster main functions, needs it in order to

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

to set the JobListPointer to the next possible job which can be executed in case the FlexRay Job List Execution Function has be resynchronized.

> Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-specific error references.

This container specifies a list of all FlexRay Jobs of the

FrIf\_JobListExec\_<FrIfCluster.ShortName>().

*Parent Container* FrIfCluster

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrIf\_00004 :**  *Name* FrIfSafetyMargin *Parent Container* FrIfCluster

*Type* EcucIntegerParamDef

*Range* 0 .. 1024000

*Scope / Dependency* scope: local

FrIfClusterDemEventParameterRef

FrIfJobList 1

*SWS Item* **ECUC\_FrIf\_05363 :** 

*Container Name* FrIfController *Parent Container* FrIfCluster

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Included Containers* 

<span id="page-149-0"></span>**10.2.4 FrIfController**

s

LINK-TIME, VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE, VARIANT-

Communication Controllers. Upper layer BSW modules and the FrIf itself

151 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

Construction Plan.

assignment.

*Description* This container contains the configuration of FlexRay CC.

*Link time* -- *Post-build time* --

*Description* This parameter provides a zero-based consecutive index of the FlexRay

use this index to identify a FlexRay CC.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Reference to a Controller, which is handled by a specific Driver. This reference is unique for the ECU.

> *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> > A Frame triggering contains the communication parameters of the FlexRay Frame as well as a reference to the Frame

> > Up to two FlexRay Transceivers may connect a Controller to a Cluster. This container realizes a Controller-Transceiver

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ FrController ]

*Container Name Multiplicity Scope / Dependency* 

FrIfLPdu 1..\* Reference to a L-PDU index

*Post-Build Variant* 

*Class* 

*Multiplicity* false

*SWS Item* **ECUC\_FrIf\_06045 :** 

*Name* FrIfCtrlIdx *Parent Container* FrIfController

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 31 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Name* FrIfFrCtrlRef *Parent Container* FrIfController

*Scope / Dependency* scope: ECU

FrIfFrameTriggering 1..\*

FrIfTransceiver 1..2

*Multiplicity* 1

*Included Containers* 

*Post-Build Variant Value* true

*SWS Item* **ECUC\_FrIf\_06044 :** 

FrController: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

FrTrcvChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

FRIF\_CHANNEL\_A: EcucEnumerationLiteralDef FRIF\_CHANNEL\_B: EcucEnumerationLiteralDef

+literal

+literal

+destination

FrIfFrTrcvChannelRef: EcucReferenceDef requiresSymbolicNameValue = true

FrIfClusterChannel: EcucEnumerationParamDef

+reference +destination

+reference

+parameter

Figure 10-2: FlexRay Interface Controller (hardware reference)

152 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

FrIfController: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

FrIfCtrlIdx: EcucIntegerParamDef symbolicNameValue = true min = 0 max = 31

+parameter

+subContainer

FrIfFrCtrlRef: EcucReferenceDef requiresSymbolicNameValue = true

FrIfTransceiver: EcucParamConfContainerDef upperMultiplicity = 2 lowerMultiplicity = 1

AUTOSAR CP R19-11

+parameter

FrCtrlIdx: EcucIntegerParamDef symbolicNameValue = true min = 0 max = 255

FrIfFrameStructure: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+destination

FRIF\_CHANNEL\_B: EcucEnumerationLiteralDef

FRIF\_CHANNEL\_AB: EcucEnumerationLiteralDef

+literal

+parameter

+literal

+literal

FrIfMessageId: EcucIntegerParamDef lowerMultiplicity = 0 upperMultiplicity = 1 min = 0 max = 65535

+reference

FRIF\_E\_LPDU\_SLOTSTATUS: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = 1 requiresSymbolicNameValue = true

DemEventParameter: EcucParamConfContainerDef upperMultiplicity = 65535 lowerMultiplicity = 1

+destination

FRIF\_CHANNEL\_A: EcucEnumerationLiteralDef

FrIfFrameStructureRef: EcucReferenceDef

FrIfBaseCycle: EcucIntegerParamDef max = 63 min = 0

FrIfCycleRepetition: EcucIntegerParamDef max = 64 min = 1

FrIfSlotId: EcucIntegerParamDef max = 2047 min = 1

FrIfLSduLength: EcucIntegerParamDef max = 254 min = 0

FrIfChannel: EcucEnumerationParamDef

FrIfAlwaysTransmit: EcucBooleanParamDef

FrIfAllowDynamicLSduLength: EcucBooleanParamDef

+parameter

+parameter

+destination

+parameter

+parameter

+reference

+subContainer

+parameter

+parameter

+parameter

+reference

+parameter

+parameter

+parameter

FrIfPayloadPreamble: EcucBooleanParamDef

FrIfFrameTriggeringDemEventParameterRefs: EcucParamConfContainerDef

> FrIfVBTriggeringRef: EcucReferenceDef

upperMultiplicity = 1 lowerMultiplicity = 0

FrIfLPduIdx: EcucIntegerParamDef symbolicNameValue = true max = 4095 min = 0

> FrIfReconfigurable: EcucBooleanParamDef

This container realizes a Controller-Transceiver assignment.

153 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Description* Up to two FlexRay Transceivers may connect a Controller to a Cluster.

FrIfLPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

Figure 10-3: FlexRay Interface Controller (data reference)

+subContainer

*SWS Item* **ECUC\_FrIf\_05391 :**  *Container Name* FrIfTransceiver *Parent Container* FrIfController

<span id="page-152-0"></span>**10.2.5 FrIfTransceiver**

*Configuration Parameters* 

+subContainer

FrIfFrameTriggering: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

FrIfController: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

154 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Description* This parameter identifies the L-PDU in the interaction between FlexRay

Interface and FlexRay Driver.

*Description* This parameter identifies to which one of the two Channels (A, B, A and B) of the

FR\_CHANNEL\_B FR\_CHANNEL\_AB shall not be used.

FRIF\_CHANNEL\_B Channel B

*Description* Reference to a Transceiver Driver Channel. This reference is unique for

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Range* FRIF\_CHANNEL\_A Channel A

Cluster the Transceiver is connected. FrIfClusterChannel shall map to

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Fr\_ChannelType: FRIF\_CHANNEL\_A == FR\_CHANNEL\_A FRIF\_CHANNEL\_B ==

*SWS Item* **ECUC\_FrIf\_06062 :**  *Name* FrIfClusterChannel *Parent Container* FrIfTransceiver

*Type* EcucEnumerationParamDef

scope: local

the ECU.

*Type* Symbolic name reference to [ FrTrcvChannel ]

*SWS Item* **ECUC\_FrIf\_06061 :**  *Name* FrIfFrTrcvChannelRef *Parent Container* FrIfTransceiver

*Multiplicity* 1

*No Included Containers* 

<span id="page-153-0"></span>**10.2.6 FrIfLPdu**

*Post-Build Variant* 

*Class* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_FrIf\_05364 :** 

*SWS Item* **ECUC\_FrIf\_06058 :** 

*Name* FrIfLPduIdx *Parent Container* FrIfLPdu

*Description* Reference to a L-PDU index

*Container Name* FrIfLPdu *Parent Container* FrIfController

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

155 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Description* A Frame triggering contains the communication parameters of the FlexRay

Frame as well as a reference to the Frame Construction Plan.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Description* This parameter specifies that this LPdu is reconfigurable using

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

FrIf\_ReconfigLPdu. This means that this LPdu can be assigned to a different FrameTriggering at runtime. However, this reconfiguration is limited by hardware constraints. The direction of the LPdu cannot be

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X All Variants

reconfigured.

*Description* Reference to the assigned Frame triggering.

*Type* Reference to [ FrIfFrameTriggering ]

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 4095

*Scope / Dependency* scope: local

*Parent Container* FrIfLPdu

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Parent Container* FrIfLPdu

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Post-Build Variant Value* true

<span id="page-154-0"></span>**10.2.7 FrIfFrameTriggering**

*Multiplicity* true

*Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrIf\_06090 :**  *Container Name* FrIfFrameTriggering

*Parent Container* FrIfController

*SWS Item* **ECUC\_FrIf\_06057 :**  *Name* FrIfVBTriggeringRef

*SWS Item* **ECUC\_FrIf\_00008 :**  *Name* FrIfReconfigurable

*Type* EcucBooleanParamDef

156 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Description* This parameter contains the FlexRay Channel used to transmit this FlexRay Frame.

FRIF\_CHANNEL\_AB Channel A and B FRIF\_CHANNEL\_B Channel B

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Range* 0 .. 63 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrIf\_06052 :** 

*Parent Container* FrIfFrameTriggering

*Type* EcucEnumerationParamDef

*Name* FrIfChannel

*Multiplicity* 1

*Post-Build Variant* true

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrIf\_06051 :**  *Name* FrIfBaseCycle *Parent Container* FrIfFrameTriggering

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_FrIf\_00013 :**  *Name* FrIfAlwaysTransmit *Parent Container* FrIfFrameTriggering

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_FrIf\_06049 :** 

*Parent Container* FrIfFrameTriggering

*Type* EcucBooleanParamDef

*Name* FrIfAllowDynamicLSduLength

*Description* Allows L-PDU length reduction ('FrIfLSduLength' defines max. length) and

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Defines whether the driver's API function Fr\_TransmitTxLPdu() shall always be called for this L-PDU.

*Description* This parameter contains the FlexRay Base Cycle used to transmit this

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

FlexRay Frame.

*Range* FRIF\_CHANNEL\_A Channel A

indicates that the related CC buffer has to be reconfigured for the actual

length and Header-CRC before transmission of the L-PDU.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Possible values for FlexRay Protocol version 2.1: 1,2,4,8,16,32,64

*Description* This parameter contains the FlexRay Cycle Repetition used to transmit this

Possible values for FlexRay Protocol version 3.0:

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

for validation if configured PDUs and update information fits into the Frame

dependency: The parameter depends on the low level parameters of the

dynamic segment can be used as receiver filterable data called the

*Description* The payload length of the Frame is given here. This parameter is required

157 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Description* The first two bytes of the payload segment of the FlexRay frame format for

*Value Value* 

*Class* 

*Scope / Dependency* 

*Configuration* 

scope: local

FlexRay Frame.

1,2,4,5,8,10,16,20,32,40,50,64

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

at configuration time [bytes].

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

FlexRay CC.

message ID.

frames transmitted in the

*SWS Item* **ECUC\_FrIf\_06053 :**  *Name* FrIfCycleRepetition *Parent Container* FrIfFrameTriggering

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 254 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true

*Post-Build Variant* 

*Range* 0 .. 65535

*SWS Item* **ECUC\_FrIf\_00010 :**  *Name* FrIfMessageId *Parent Container* FrIfFrameTriggering

*Type* EcucIntegerParamDef

*Range* 1 .. 64 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrIf\_06054 :**  *Name* FrIfLSduLength *Parent Container* FrIfFrameTriggering

*Type* EcucIntegerParamDef

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Container for the references to

DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding error occurs. The EventId is taken from the referenced

*Description* This parameter contains the FlexRay Slot ID used to transmit this FlexRay

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Reference to the Construction Plan of the FlexRay Frame.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Container Name Multiplicity Scope / Dependency* 

158 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

0..1

*Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Scope / Dependency* scope: local

*Name* FrIfSlotId

*Range* 1 .. 2047

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrIf\_06048 :**  *Name* FrIfFrameStructureRef *Parent Container* FrIfFrameTriggering

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 1

*Included Containers* 

s

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

FrIfFrameTriggeringDemEventParameterRef

*SWS Item* **ECUC\_FrIf\_06056 :** 

*Parent Container* FrIfFrameTriggering

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*SWS Item* **ECUC\_FrIf\_06055 :**  *Name* FrIfPayloadPreamble *Parent Container* FrIfFrameTriggering

*Type* EcucBooleanParamDef

*Description* Switching the Payload Preamble bit.

Frame.

*Type* Reference to [ FrIfFrameStructure ]

*Class* 

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

specific error references.

<span id="page-158-0"></span>**10.2.8 FrIfJobList**

*Configuration Parameters* 

*Multiplicity* 1

*Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrIf\_05367 :** 

*SWS Item* **ECUC\_FrIf\_06063 :**  *Name* FrIfAbsTimerRef *Parent Container* FrIfJobList

*Description* This container specifies a list of all FlexRay Jobs of the Cluster to be

*Description* Reference to the absolute timer to be used to trigger the interrupt whose

FrIfJob 1..\* A job may contain more than one operation that are executed at a specific point in time.

*Type* Symbolic name reference to [ FrAbsoluteTimer ]

*Container Name Multiplicity Scope / Dependency* 

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

performed by FrIf\_JobListExec\_<FrIfCluster.ShortName>().

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

ISR contains the FrIf\_JobListExec\_<FrIfCluster.ShortName>() function.

*Container Name* FrIfJobList *Parent Container* FrIfCluster

159 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

+parameter

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+literal

+destination

160 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Description* A job may contain more than one operation that are executed at a specific

FrIfCluster: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

FrIfJobList: EcucParamConfContainerDef

FrIfJob: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

FrIfCommunicationOperation: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

FrIfAbsTimerRef: EcucReferenceDef requiresSymbolicNameValue = true

+reference

FrIfCycle: EcucIntegerParamDef

FrIfMacrotick: EcucIntegerParamDef

FrIfMaxIsrDelay: EcucIntegerParamDef

point in time.

max = 63 min = 0

min = 0 max = 10240000

min = 0 max = 10240000

+parameter

Figure 10-4: FlexRay Inferface JobList

*SWS Item* **ECUC\_FrIf\_05368 :** 

*Container Name* FrIfJob *Parent Container* FrIfJobList

*Multiplicity* true

<span id="page-159-0"></span>**10.2.9 FrIfJob**

*Post-Build Variant* 

+parameter

+subContainer

+parameter

AUTOSAR CP R19-11

DECOUPLED\_TRANSMISSION: EcucEnumerationLiteralDef TX\_CONFIRMATION: EcucEnumerationLiteralDef

FrAbsTimerIdx: EcucIntegerParamDef symbolicNameValue = true

max = 254 min = 0

FrIfCommunicationAction: EcucEnumerationParamDef

max = 255 min = 0

+destination

+parameter

FrIfCommunicationOperationIdx: EcucIntegerParamDef

FrAbsoluteTimer: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

> FrIfLPduIdxRef: EcucReferenceDef

FrIfRxComOpMaxLoop: EcucIntegerParamDef min = 1 max = 512 lowerMultiplicity = 0 upperMultiplicity = 1

+reference

+parameter

+parameter

RX\_INDICATION: EcucEnumerationLiteralDef

RECEIVE\_AND\_STORE: EcucEnumerationLiteralDef

PREPARE\_LPDU: EcucEnumerationLiteralDef

FREE\_OP\_A: EcucEnumerationLiteralDef FREE\_OP\_B: EcucEnumerationLiteralDef

FrIfLPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

RECEIVE\_AND\_INDICATE: EcucEnumerationLiteralDef

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* The FlexRay Cycle in which the communication operation will execute this

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

defines what type of action is executed.

FrIf\_JobListExec\_<FrIfCluster.ShortName>() function is processed after

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

161 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

FrIfCommunicationOperation 1..\* A separate operation which is part of a FlexRay Job and

the absolute timer interrupt was triggered.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 63 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* FrIfMacrotick *Parent Container* FrIfJob

*Range* 0 .. 10240000

*Scope / Dependency* scope: local

*Parent Container* FrIfJob

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Included Containers* 

*SWS Item* **ECUC\_FrIf\_06004 :**  *Name* FrIfMaxIsrDelay

*Type* EcucIntegerParamDef

*Range* 0 .. 10240000

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*SWS Item* **ECUC\_FrIf\_06065 :** 

*Type* EcucIntegerParamDef

*Description* Macrotick offset in the Cycle [Macrotick]

*Description* The maximum delay in macroticks the

*Container Name Multiplicity Scope / Dependency* 

*SWS Item* **ECUC\_FrIf\_06064 :** 

*Type* EcucIntegerParamDef

job

*Name* FrIfCycle *Parent Container* FrIfJob

*Class* 

162 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

<span id="page-161-0"></span>**10.2.10 FrIfCommunicationOperation**

*Container Name* FrIfCommunicationOperation

of action is executed.

*Description* The action to be performed in the FlexRay Operation

*Range* DECOUPLED\_TRANSMISSION Decoupled transmission

*Description* A separate operation which is part of a FlexRay Job and defines what type

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

FREE\_OP\_A User defined communication

FREE\_OP\_B User defined communication

PREPARE\_LPDU Prepare message buffer of CC

TX\_CONFIRMATION Transmission confirmation with

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: FrIfCommunicationAction can be configured as PREPARE\_LPDU only

based consecutive values and thus defines the order of the FlexRay Communication Operation in the respective FlexRay Communication Job.

RECEIVE\_AND\_INDICATE Immediate reception RECEIVE\_AND\_STORE Decoupled reception RX\_INDICATION Reception indication

if FrPrepareLPduSupport (ECUC\_Fr\_00453) is configured as TRUE.

*Description* For each FlexRay Communication Job, this index spans a range of zero-

operation.

operation.

optional TxConflict check

*SWS Item* **ECUC\_FrIf\_05369 :** 

*Parent Container* FrIfJob

*Multiplicity* true

*SWS Item* **ECUC\_FrIf\_06067 :**  *Name* FrIfCommunicationAction *Parent Container* FrIfCommunicationOperation

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_FrIf\_06068 :** 

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*Name* FrIfCommunicationOperationIdx *Parent Container* FrIfCommunicationOperation

*Multiplicity Configuration* 

*Configuration Parameters* 

*Post-Build Variant* 

*Multiplicity* 1

*Post-Build Variant Value* true

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Class* 

163 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Description* The Frame structure specifies a Construction Plan how a Frame is

assembled with PDUs and their respective Update-Bits.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*SWS Item* **ECUC\_FrIf\_00007 :**  *Name* FrIfRxComOpMaxLoop *Parent Container* FrIfCommunicationOperation

*Type* EcucIntegerParamDef

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: local

<span id="page-162-0"></span>**10.2.11 FrIfFrameStructure**

*Parent Container* FrIfConfig

*SWS Item* **ECUC\_FrIf\_06113 :** 

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*SWS Item* **ECUC\_FrIf\_05370 :**  *Container Name* FrIfFrameStructure

*SWS Item* **ECUC\_FrIf\_06066 :**  *Name* FrIfLPduIdxRef

*Parent Container* FrIfCommunicationOperation *Description* Reference to a L-PDu index

*Type* Reference to [ FrIfLPdu ]

*Post-Build Variant* 

*Class* 

*Range* 1 .. 512 *Default value* --

*Description* Defines the maximum number of loops for the receive

this parameter can be ignored.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

RECEIVE\_AND\_INDICATE (Use case: emptying a FIFO).

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

Please note that the parameter is mandatory if FrIfCommunicationAction parameter is set to RECEIVE\_AND\_INDICATE. For all other operations

164 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* The value specifies the offset of the PDU within the Frame [bytes].

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This parameter defines the ByteOrder of all Pdus that are mapped into the Frame.

If BIG\_ENDIAN is specified, the FrIfPduOffset indicates the position of the most

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

If LITTLE\_ENDIAN is specified, the FrIfPduOffset indicates the position of the least

determined by the definition of the ByteOrder parameter:

FrIfPdusInFrame 1..\* This container holds all the information about a PDU in a FlexRay Frame.

*Description* This container holds all the information about a PDU in a FlexRay Frame.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

The absolute position of a Pdu in the Frame is

LITTLE\_ENDIAN --

significant bit in the Frame.

significant bit in the Frame.

*Range* BIG\_ENDIAN --

*Container Name Multiplicity Scope / Dependency* 

*Type* EcucEnumerationParamDef

scope: local

*Name* FrIfByteOrder *Parent Container* FrIfFrameStructure

*Multiplicity* 1

*Post-Build Variant Value* true

*Included Containers* 

*Post-Build Variant* 

*Class* 

<span id="page-163-0"></span>**10.2.12 FrIfPdusInFrame**

*Multiplicity* true

*Multiplicity Configuration* 

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 253 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrIf\_05371 :**  *Container Name* FrIfPdusInFrame *Parent Container* FrIfFrameStructure

*SWS Item* **ECUC\_FrIf\_06070 :** 

*Type* EcucIntegerParamDef

*Name* FrIfPduOffset *Parent Container* FrIfPdusInFrame

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

dependency: This parameter depends on the number of PDUs contained in the Frame, PDU length, and Update-Bits of other PDUs in the Frame. In addition, if the Frame will is sent in static segment, this parameter depends

on GPayloadLengthStatic.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

on GPayloadLengthStatic.

*Description* This is the reference to the local definition of a PDU.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This value specifies where the PDU's Update-Bit is stored in the Frame (bit location of PDU's Update-Bit in the FlexRay Frame).

> *Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

dependency: This parameter depends on the number of PDUs contained in the Frame, PDU length, and Update-Bits of other PDUs in the Frame. In addition, if the Frame will is sent in static segment, this parameter depends

*SWS Item* **ECUC\_FrIf\_06071 :**  *Name* FrIfPduUpdateBitOffset *Parent Container* FrIfPdusInFrame

*Type* EcucIntegerParamDef

*Multiplicity* 0..1

*Default value* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Range* 0 .. 2031

*Scope / Dependency* scope: local

*Name* FrIfPduRef *Parent Container* FrIfPdusInFrame

*Scope / Dependency* scope: local

*Multiplicity* 1

*No Included Containers* 

<span id="page-164-0"></span>**10.2.13 FrIfPdu**

*Post-Build Variant* 

*Post-Build Variant Value* true

*SWS Item* **ECUC\_FrIf\_06069 :** 

*Type* Reference to [ FrIfPdu ]

*SWS Item* **ECUC\_FrIf\_05372 :** 

reception PDU.

*Container Name* FrIfPdu *Parent Container* FrIfConfig

*Multiplicity* true

165 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Description* Contains PDU information. A PDU may be either a transmission PDU or a

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

166 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Description* This value states the maximum number of indication of ready PDU data to

intermediate transmission of the PDU.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Multiplicity Configuration* 

*Configuration Parameters* 

<span id="page-165-0"></span>**10.2.14 FrIfTxPdu**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 0..1

*Range* 1 .. 255 *Default value* -- *Post-Build Variant Value* true

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrIf\_06077 :**  *Name* FrIfImmediate *Parent Container* FrIfTxPdu

*SWS Item* **ECUC\_FrIf\_05374 :** 

*SWS Item* **ECUC\_FrIf\_06075 :** 

*Type* EcucBooleanParamDef

*Container Name* FrIfTxPdu *Parent Container* FrIfPduDirection

*Name* FrIfConfirm *Parent Container* FrIfTxPdu

*Scope / Dependency* scope: local

<span id="page-165-1"></span>*SWS Item* **ECUC\_FrIf\_06076 :**  *Name* FrIfCounterLimit *Parent Container* FrIfTxPdu

*Type* EcucIntegerParamDef

*Container Name Multiplicity Scope / Dependency* 

*Description* This container specifies transmission PDUs.

*Description* Defines whether the transmission of a PDU should be checked and

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

dependency: FrIfUserTxUL

confirmed to the PDU owning BSW module. If "FrIfUserTxUL" is configured as FR\_TSYN then this parameter has to be set to FALSE for this PDU.

the FrIf (i.e. maximum number of invocations of FrIf\_Transmit) without an

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

FrIfPduDirection 1 A PDU is either transmit or receive

*Included Containers* 

*Class* 

167 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* Defines whether the PDU is transmitted immediate or decoupled.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

dependency: FrIfImmediate

*Description* This parameter defines the name of the <User\_TxConfirmation>. This

the <User\_TxConfirmation> is selectable.

*Description* Using the "None-Mode" which means that there is no API FrIf\_Transmit call of the upper layer for this PDU.

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

parameter depends on the parameter FrIfUserTxUL. If FrIfUserTxUL equals FR\_TP, FR\_AR\_TP, FR\_NM, PDUR or XCP, the name of the <User\_TxConfirmation> is fixed. If FrIfUserTxUL equals CDD, the name of

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* true

*Multiplicity* 0..1

*Default value* false

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Parent Container* FrIfTxPdu

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_FrIf\_06078 :** 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_FrIf\_00014 :**  *Name* FrIfTxConfirmationName

*Type* EcucFunctionNameDef

*Post-Build Variant* 

*Class* 

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_FrIf\_06050 :**  *Name* FrIfNoneMode *Parent Container* FrIfTxPdu

*Type* EcucBooleanParamDef

*Type* EcucBooleanParamDef

168 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

FR\_AR\_TP FR AUTOSAR TP

FR\_NM FR NM FR\_TP FR ISO TP

*Description* This parameter defines the upper layer (UL) module to which the trigger of the Pdu

*Description* The global PDU identifier, which has to be used by the upper layer BSW

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* This parameter defines the name of the <User\_TriggerTransmit>. This

name of the <User\_TriggerTransmit> is selectable.

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

to be transmitted (via the <User\_TriggerTransmit>) or the confirmation of the successfully transmitted Pdu has to be routed (via the <User\_TxConfirmation>). Please note that handle IDs which are used in callback functions are defined by the

FR\_TSYN Global Time Synchronization over

FlexRay

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

dependency: FrIfImmediate

*Value Configuration Class Pre-compile time* X All Variants

module. The identifier has to be zero based and consecutive.

parameter depends on the parameter FrIfUserTxUL. If FrIfUserTxUL equals FR\_TP, FR\_AR\_TP, FR\_NM, PDUR, FR\_TSYN or XCP the name of the <User\_TriggerTransmit> is fixed. If FrIfUserTxUL equals CDD, the

*Name* FrIfTxPduId *Parent Container* FrIfTxPdu

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Parent Container* FrIfTxPdu

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_FrIf\_00015 :** 

upper layer module.

*Range* CDD Complex Driver

*Type* EcucEnumerationParamDef

*Name* FrIfUserTxUL *Parent Container* FrIfTxPdu

*Multiplicity* 1

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_FrIf\_06084 :** 

*Type* EcucFunctionNameDef

*Name* FrIfUserTriggerTransmitName

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

169 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

+parameter

+parameter

FrIfRxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

PDUR PDU Router

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

FrIfTxPdu: EcucParamConfContainerDef upperMultiplicity = 1 lowerMultiplicity = 0

+choice

*Post-Build Variant Value* true

scope: ECU

*SWS Item* **ECUC\_FrIf\_06074 :** 

*Type* Reference to [ Pdu ]

FrIfPduDirection: EcucChoiceContainerDef

*Name* FrIfTxPduRef *Parent Container* FrIfTxPdu

*Scope / Dependency* scope: ECU

*Multiplicity* 1

*No Included Containers* 

FrIfPdu: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 1

+subContainer

FrIfConfig: EcucParamConfContainerDef

*Post-Build Variant Value* true

+subContainer

dependency: FrIfConfirm

*Description* Reference to the external PDU definition.

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency*  XCP Extended Calibration Protocol

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> > FrIfTxPduRef: EcucReferenceDef

FrIfConfirm: EcucBooleanParamDef

+parameter +reference

+parameter

+parameter

+parameter

FrIfImmediate: EcucBooleanParamDef

FrIfTxConfirmationName: EcucFunctionNameDef upperMultiplicity = 1 lowerMultiplicity = 0

FR\_NM: EcucEnumerationLiteralDef FR\_TP: EcucEnumerationLiteralDef CDD: EcucEnumerationLiteralDef

FR\_AR\_TP: EcucEnumerationLiteralDef FR\_TSYN: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

+parameter

+parameter

+literal

+literal

+literal

PDUR: EcucEnumerationLiteralDef

XCP: EcucEnumerationLiteralDef

FrIfCounterLimit: EcucIntegerParamDef min = 1 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

FrIfUserTxUL: EcucEnumerationParamDef

FrIfUserTriggerTransmitName: EcucFunctionNameDef upperMultiplicity = 1 lowerMultiplicity = 0

FrIfNoneMode: EcucBooleanParamDef lowerMultiplicity = 0 upperMultiplicity = 1 defaultValue = false

FrIfTxPduId: EcucIntegerParamDef symbolicNameValue = true min = 0 max = 65535

AUTOSAR CP R19-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

170 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

<span id="page-169-0"></span>**10.2.15 FrIfRxPdu**

*Configuration Parameters* 

*SWS Item* **ECUC\_FrIf\_05373 :** 

*SWS Item* **ECUC\_FrIf\_00016 :**  *Name* FrIfRxIndicationName

*Type* EcucFunctionNameDef

*Description* This parameter defines the name of the <User\_RxIndication>. This

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Description* This parameter defines the upper layer (UL) module to which the indication of the

is selectable.

parameter depends on the parameter FrIfUserRxIndicationUL. If FrIfUserRxIndicationUL equals FR\_TP, FR\_AR\_TP, FR\_NM, PDUR, FR\_TSYN or XCP, the name of the <User\_RxIndication> is fixed. If

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

successfully received FrIfRxPdu has to be routed via <User\_RxIndication>. This <User\_RxIndication> has to be invoked when the indication of the configured FrIfRxPdu will be received by a Rx indication event from the FR Driver module. If no upper layer (UL) module is configured, no <User\_RxIndication> has to be called in case of a Rx indication event of the FrIfRxPdu from the FR Driver module.

FR\_TSYN Global Time Synchronization over

XCP Extended Calibration Protocol

FlexRay

FrIfUserRxIndicationUL equals CDD, the name of the <User\_RxIndication>

*Container Name* FrIfRxPdu *Parent Container* FrIfPduDirection *Description* Receive PDU

*Parent Container* FrIfRxPdu

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_FrIf\_00017 :**  *Name* FrIfUserRxIndicationUL

*Type* EcucEnumerationParamDef

*Range* CDD Complex Driver

FR\_AR\_TP FR AR TP FR\_NM FR NM FR\_TP FR ISO TP

PDUR PDU Router

*Value Pre-compile time* X VARIANT-PRE-COMPILE

*Parent Container* FrIfRxPdu

*Multiplicity* 1

*Post-Build Variant Value* true

*Post-Build Variant* 

*Class* 

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

> *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

171 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Description* Maximum number of Pdus. This parameter is needed only in case of post-

build loadable implementation using static memory allocation.

*Description* This container contains the configuration parameters and sub containers of

*Configuration* 

scope: ECU

*Description* Reference to the external PDU definition.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*SWS Item* **ECUC\_FrIf\_06073 :** 

*Type* Reference to [ Pdu ]

*Name* FrIfRxPduRef *Parent Container* FrIfRxPdu

*Scope / Dependency* scope: ECU

<span id="page-170-0"></span>**10.2.16 FrIfPduDirection**

*Parent Container* FrIfPdu

*Container Choices* 

<span id="page-170-1"></span>**10.2.17 FrIfConfig**

*SWS Item* **ECUC\_FrIf\_06072 :**  *Choice container Name* FrIfPduDirection

*SWS Item* **ECUC\_FrIf\_06001 :** 

*SWS Item* **ECUC\_FrIf\_06121 :**  *Name* FrIfMaxPduCnt *Parent Container* FrIfConfig

*Container Name* FrIfConfig

*Parent Container* FrIf

*Multiplicity* 0..1

*Configuration Parameters* 

*Description* A PDU is either transmit or receive

FrIfRxPdu 0..1 Receive PDU

*Container Name Multiplicity Scope / Dependency* 

FrIfTxPdu 0..1 This container specifies transmission PDUs.

the AUTOSAR FrIf module.

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Class* 

*Scope / Dependency* 

172 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Description* Reference to the DemEventParameter which shall be issued when an error

*Type* EcucIntegerParamDef

18446744073709551615

*Post-build time* -- *Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* --

Bits. FrIfPdu 1..\* Contains PDU information. A PDU may be either a

specific error references.

error shall not be reported.

*Type* Symbolic name reference to [ DemEventParameter ]

*Pre-compile time* X VARIANT-PRE-COMPILE

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME, VARIANT-POST-BUILD

> This container specifies a FrIf Cluster and all related data which is required to enable communication of the Cluster. A

> The Frame structure specifies a Construction Plan how a Frame is assembled with PDUs and their respective Update-

Cluster may consist of more than one Controller.

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

in ACS on channel A was detected. If the reference is not configured the

error occurs. The EventId is taken from the referenced

transmission PDU or a reception PDU.

*Range* 0 ..

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

FrIfCluster 1..\*

FrIfFrameStructure 1..\*

*Container Name Multiplicity Scope / Dependency* 

<span id="page-171-0"></span>**10.2.18 FrIfClusterDemEventParameterRefs**

*Container Name* FrIfClusterDemEventParameterRefs

*Parent Container* FrIfClusterDemEventParameterRefs

*SWS Item* **ECUC\_FrIf\_06091 :** 

*SWS Item* **ECUC\_FrIf\_06097 :**  *Name* FRIF\_E\_ACS\_CH\_A

*Parent Container* FrIfCluster

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* true

*Post-Build Variant* 

*Default value* --

*Multiplicity Configuration* 

*Post-Build Variant* 

*Included Containers* 

*Class* 

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

in ACS on channel B was detected. If the reference is not configured the

in NIT on channel A was detected. If the reference is not configured the

in NIT on channel B was detected. If the reference is not configured the

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Reference to the DemEventParameter which shall be issued when an error

*Description* Reference to the DemEventParameter which shall be issued when an error

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

error shall not be reported.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

error shall not be reported.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

error shall not be reported.

*Type* Symbolic name reference to [ DemEventParameter ]

*Type* Symbolic name reference to [ DemEventParameter ]

*Type* Symbolic name reference to [ DemEventParameter ]

173 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Description* Reference to the DemEventParameter which shall be issued when an error

*Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Post-Build Variant* true

*SWS Item* **ECUC\_FrIf\_06094 :**  *Name* FRIF\_E\_NIT\_CH\_B

*Parent Container* FrIfClusterDemEventParameterRefs

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_FrIf\_06093 :**  *Name* FRIF\_E\_NIT\_CH\_A

*Parent Container* FrIfClusterDemEventParameterRefs

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_FrIf\_06098 :**  *Name* FRIF\_E\_ACS\_CH\_B

*Parent Container* FrIfClusterDemEventParameterRefs

*Class* 

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

in SW on channel A was detected. If the reference is not configured the

in SW on channel B was detected. If the reference is not configured the

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Description* Reference to the DemEventParameter which shall be issued when an error

*Description* Reference to the DemEventParameter which shall be issued when an error

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

error shall not be reported.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

error shall not be reported.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

*Type* Symbolic name reference to [ DemEventParameter ]

<span id="page-173-0"></span>**10.2.19 FrIfFrameTriggeringDemEventParameterRefs**

*Type* Symbolic name reference to [ DemEventParameter ]

174 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Multiplicity* 

*Class* 

*Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_FrIf\_06099 :** 

*No Included Containers* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_FrIf\_06096 :**  *Name* FRIF\_E\_SW\_CH\_B

*Parent Container* FrIfClusterDemEventParameterRefs

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_FrIf\_06095 :**  *Name* FRIF\_E\_SW\_CH\_A

*Parent Container* FrIfClusterDemEventParameterRefs

Container for the references to DemEventParameter elements which shall be invoked using the API Dem\_SetEventStatus in case the corresponding

DemEventParameter's DemEventId symbolic value. The standardized errors are provided in this container and can be extended by vendor-

detects slot errors. If this parameter is not configured, no event reporting

*Pre-compile time* X VARIANT-PRE-COMPILE *Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

*Link time* X VARIANT-LINK-TIME *Post-build time* X VARIANT-POST-BUILD

error occurs. The EventId is taken from the referenced

*Description* Reference to DEM event Id that is reported when FlexRay driver module

175 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

*Container Name* FrIfFrameTriggeringDemEventParameterRefs

*Parent Container* FrIfFrameTriggeringDemEventParameterRefs

*Type* Symbolic name reference to [ DemEventParameter ]

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

happens.

specific error references.

*Parent Container* FrIfFrameTriggering

*SWS Item* **ECUC\_FrIf\_00009 :** 

*Name* FRIF\_E\_LPDU\_SLOTSTATUS

*Description* 

*Configuration Parameters* 

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Scope / Dependency* scope: local

<span id="page-174-0"></span>**10.3Published Information**

*No Included Containers* 

*Post-Build Variant* 

*Class* 

176 of 176 Document ID 27: AUTOSAR\_SWS\_FlexRayInterface - AUTOSAR confidential -

<span id="page-175-0"></span>**11 Not applicable requirements**

SRS\_Fr\_05009) ⌋

**[SWS\_FrIf\_06118]** ⌈These requirements are not applicable to this specification. (SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_00387, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427,

SRS\_BSW\_00417, SRS\_BSW\_00386, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00326, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00373, SRS\_BSW\_00335, SRS\_BSW\_00410, SRS\_BSW\_00314, SRS\_BSW\_00370, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00377, SRS\_BSW\_00306, SRS\_BSW\_00371, SRS\_BSW\_00376, SRS\_BSW\_00329, SRS\_BSW\_00330, , SRS\_BSW\_00331, SRS\_BSW\_00009, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00341, BSW05078, BSW05101, BSW05163, BSW05164, BSW05165, BSW05067, BSW05068, BSW05069, BSW05153, BSW05035, BSW05038, BSW05162, BSW05113, BSW05102,

SRS\_BSW\_00428, SRS\_BSW\_00429, BSW00431, SRS\_BSW\_00432, BSW00434,