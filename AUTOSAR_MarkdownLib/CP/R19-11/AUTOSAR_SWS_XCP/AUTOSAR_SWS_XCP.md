1 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Module XCP

No content changes

Final to published

support CAN FD

Editorial changes

XcpChannel

Editorial changes

API functions

obsolete

Ref

purposes"

Editorial changes

 Editorial changes Minor corrections

obsolete elements

Changed Document Status from

Update XCP on CAN version to

 Adapt XCP with CAN return types Add new configuration container

Harmonize descriptions of identical

Removal of unused artifacts and

Debugging support marked as

 Modifications in some parameters multiplicity of XcpDaqlist container

XcpEventChannelTriggeredDaqList

Programming for ECU development

Changed the multiplicity of

Remove limitation "Flash

Update development errors

**Date Release Changed by Change Description**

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

**Document Identification No** 412

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

Editorial correction for faulty

Minor editorial correction for

Changed Xcp\_RxIndication

argument from PduInfoType\* to

Removed chapter(s) on change

 Reclassify XCP\_E\_INIT\_FAILED from class production error to

 Added parameters for Event Channel and Timestamp

Added possibility to calculate

Restructuring configuration

transmission capabilities

memory consumption for ODT

parameters for static & dynamic

Added support for deactivation of

 Add chapter 7.8 (Version check), RTE limitation, OS Counter Ref Remove InstanceID and known

references links

SWS\_Xcp\_00841, SWS\_Xcp\_00844

const PduInfoType\*

 Minor corrections Editorial changes

documentation

development

configuration

(DAQ & STIM)

limitation (OS)

Initial Release

ODT

2 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

**Document Change History**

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

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

3 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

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

6 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

<span id="page-5-0"></span>**1 Introduction and functional overview**

(device), which provides the following basic features:

- Synchronous data stimulation (for rapid prototyping) - Online memory calibration (read / write access) - Calibration data page initialization and switching - Flash Programming for ECU development purposes - Every feature is optional and the access can be restricted

- Synchronous data acquisition (measurement)

- Various communications busses are supported

- Efficient communication - Simple Slave implementation

XCP was designed according to the following principles:

- Minimal Slave resource consumption (RAM, ROM, runtime)

AUTOSAR Basic Software module XCP

This specification specifies the functionality, API and the configuration of the

XCP is a protocol description (ASAM standard) between a master (tool) and a slave

7 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

<span id="page-6-0"></span>**2 Acronyms and abbreviations**

Systems

CAN **C**ontroller **A**rea **N**etwork

DTO **D**ata **T**ransfer **O**bject ECU **E**lectronic **C**ontrol **U**nit FrIf **F**lex**R**ay **I**nter**f**ace LPDU Data Link Layer PDU

ODT **O**bject **D**escriptor **T**able

RAM **R**andom **A**ccess **M**emory

STIM Data **Stim**ulation packet

SWS **S**oft**w**are **S**pecification

URL **U**niform **R**esource **L**ocator XCP Universal Calibration Protocol XML E**x**tensible **M**arkup **L**anguage ISR **I**nterrupt **S**ervice **R**outine

PDU **P**rotocol **D**ata **U**nit

ROM **R**ead **O**nly **M**emory SchM **Sch**edule **M**anager

SVN **S**ub**v**ersio**n**

SW **S**oft**w**are

TS **T**ime **S**tamp

CTO **C**ommand **T**ransfer **O**bject

AUTOSAR **AUT**omotive **O**pen **S**ystem **AR**chitecture

DAQ **D**ata **A**c**Q**uisition, Data AcQuisition Packet

MCD **M**easurement **C**alibration and **D**iagnostics MISRA **M**otor **I**ndustry **S**oftware **R**eliability **A**ssociation

SRS **S**oftware **R**equirements **S**pecification

TCP/IP **T**ransfer **C**ontrol **P**rotocol **/ I**nternet **P**rotocol

UDP/IP **U**ser **D**atagram **P**rotocol **/ I**nternet **P**rotocol

DET **D**efault **E**rror **T**racer (AUTOSAR BSW module)

A2L File Extension for an ASAM 2MC Language File

ASAM **A**ssociation for **S**tandardization of **A**utomation and **M**easuring

Acronym: Description:

BSW **B**asic **S**oft**w**are

CanIf **CAN I**nter**f**ace

8 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

<span id="page-7-4"></span>[13] ASAM XCP – The Universal Measurement and Calibration Protocol:

<span id="page-7-0"></span>**3 Related documentation**

[0] Basic Software Module Description Template

AUTOSAR\_TR\_BSWModuleList.pdf

[3] General Requirements on Basic Software Modules

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_TPS\_ECUConfiguration

AUTOSAR\_SWS\_MemoryMapping.pdf

AUTOSAR\_SWS\_FlexRayInterface.pdf

<span id="page-7-3"></span><span id="page-7-2"></span>[12] General Specification of Basic Software Modules

ASAM\_XCP\_Part1-Overview - Version 1.1

AUTOSAR\_SWS\_BSWGeneral.pdf

**3.1.1 Related standards and norms**

AUTOSAR\_SWS\_CANInterface

AUTOSAR\_SWS\_SocketAdaptor

[4] Specification of RTE (BSW Scheduler) AUTOSAR\_SWS\_RTE.pdf

[5] Specification of ECU Configuration

[6] Specification of Memory Mapping

<span id="page-7-6"></span>[7] Specification of FlexRay Interface

<span id="page-7-5"></span>[8] Specification of CAN Interface

<span id="page-7-7"></span>[9] Specification of Socket Adaptor

[10] Requirements on XCP Module AUTOSAR\_SRS\_XCP.pdf

[11] AUTOSAR OS Specification AUTOSAR\_SWS\_OS

[2] AUTOSAR Layered Software Architecture

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

<span id="page-7-1"></span>**3.1 Input documents** 

[1] List of Basic Software Modules

9 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

<span id="page-8-1"></span>[14] ASAM XCP – Transport Layer Specification XCP on CAN:

(TCP\_IP&UDP\_IP) – Version 1.1

BSW General), which is also valid for XCP.

<span id="page-8-0"></span>**3.2 Related specification**

required specification for XCP.

<span id="page-8-3"></span>[15] ASAM XCP – Transport Layer Specification XCP on Ethernet:

<span id="page-8-2"></span>[16] ASAM XCP – Transport Layer Specification XCP on FlexRay:

ASAM\_XCP\_Part3 Transport-Layer-Specification\_XCPonCAN - Version 1.2

ASAM\_XCP\_Part3-Transport-Layer-Specification\_XCPonFlexRay-Version 1.1

ASAM\_XCP\_Part3-Transport-Layer-Specification\_XCPonEthernet

AUTOSAR provides a General Specification on Basic Software modules [\[12\]](#page-7-3) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

10 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

<span id="page-9-0"></span>**4 Constraints and assumptions**

The following XCP features are currently out of scope:

Specification is not part of the AUTOSAE XCP module"

- The SET\_DAQ\_ID command according to the XCP CAN Transport Layer

- Currently, the AUTOSAR RTE does not offer APIs for direct communication with

- For further details concerning the supported feature set, please refer to [\[13\]](#page-7-4)

- NAX is only configurable through the ASAM configuration file A2L.

<span id="page-9-2"></span>For the communications bus LIN, no ASAM XCP is specified.

**4.2 Applicability to car domains**

<span id="page-9-1"></span>**4.1 Limitations**

XCP

n/a

Please note:

11 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

In order to be able to report production errors, the XCP has to have access to the

<span id="page-10-0"></span>**5 Dependencies to other modules**

**5.1 AUTOSAR RTE (BSW Scheduler)**

<span id="page-10-2"></span>**5.2 AUTOSAR FlexRay Interface**

**5.3 AUTOSAR CAN Interface**

**5.4 AUTOSAR SocketAdaptor**

**5.5 AUTOSAR RTE**

**5.6 AUTOSAR OS**

Diagnostic Event Manager.

<span id="page-10-7"></span>Counter is used.

<span id="page-10-6"></span>to use the double pointered method

**5.7 AUTOSAR Diagnostic Event Manager**

cyclic processes of the Xcp.

This section describes the relations to other modules and files within the AUTOSAR basic software architecture. It contains brief descriptions of configuration information

The BSW Scheduler calls the main functions of the Xcp, which are necessary for the

<span id="page-10-3"></span>The FlexRay Interface is used to transmit and receive XCP PDUs via FlexRay.

<span id="page-10-4"></span>The CAN Interface is used to transmit and receive XCP PDUs via CAN.

<span id="page-10-5"></span>The SocketAdaptor is used to transmit and receive XCP PDUs via Ethernet.

The RTE is used for copying calibration parameters from ROM/FLASH to RAM and

In order to be able to use the time stamped feature of XCP, an AUTOSAR OS

<span id="page-10-1"></span>and services, which are required by the XCP module from other modules.

12 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

<span id="page-11-0"></span>**5.8 AUTOSAR Default Error Tracer**

hook of the Default Error Tracer.

**5.9.1 Code file structure**

SRS\_BSW\_00158)

<span id="page-11-2"></span><span id="page-11-1"></span>**5.9 File structure**

[**SWS\_Xcp\_00501**]

files named:

In order to be able to report default errors, the XCP has to have access to the error

⌈ The code file structure shall not be defined within this specification completely. At this point it shall be pointed out that the code-file structure shall include the following

- Xcp\_PBcfg.c – for post build time configurable parameters. ⌋

These files shall contain all link time and post-build time configurable parameters.

(SRS\_BSW\_00419, SRS\_BSW\_00383, SRS\_BSW\_00346,

- Xcp.c – general source code file of the module XCP

- Xcp\_Cfg.c – for pre-compile time configurable parameters - Xcp\_Lcfg.c – for link time configurable parameters and

SWS\_Xcp\_00807

SWS\_Xcp\_00999

SWS\_Xcp\_00999

SWS\_Xcp\_00999

SWS\_Xcp\_00999

SWS\_Xcp\_00803

SWS\_Xcp\_00102

SWS\_Xcp\_00999

SWS\_Xcp\_00999

SWS\_Xcp\_00999

SWS\_Xcp\_00103, SWS\_Xcp\_00104, SWS\_Xcp\_00105

SWS\_Xcp\_00999

SWS\_Xcp\_00999

SWS\_Xcp\_00999

SWS\_Xcp\_00999

SWS\_Xcp\_00999

SWS\_Xcp\_00999

13 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

<span id="page-12-0"></span>**6 Requirements traceability**

SRS\_BSW\_00003 All software modules shall provide version and identification information

SRS\_BSW\_00005 Modules of the µC Abstraction Layer (MCAL)

SRS\_BSW\_00009 All Basic SW Modules shall be documented

SRS\_BSW\_00010 The memory consumption of all Basic SW

SRS\_BSW\_00101 The Basic Software Module shall be able to

SRS\_BSW\_00159 All modules of the AUTOSAR Basic Software

SRS\_BSW\_00161 The AUTOSAR Basic Software shall provide a

SRS\_BSW\_00162 The AUTOSAR Basic Software shall provide a hardware abstraction layer

SRS\_BSW\_00164 The Implementation of interrupt service routines

SRS\_BSW\_00167 All AUTOSAR Basic Software Modules shall

enable plausibility checks

SRS\_BSW\_00168 SW components shall be tested by a function

SRS\_BSW\_00170 The AUTOSAR SW Components shall provide

signal qualities, driver demands

SRS\_BSW\_00171 Optional functionality of a Basic-SW component

SRS\_BSW\_00172 The scheduling strategy that is built inside the

SRS\_BSW\_00306 AUTOSAR Basic Software Modules shall be

SRS\_BSW\_00309 All AUTOSAR Basic Software Modules shall

drivers or modules

initialization function

layers

SRS\_BSW\_00006 The source code of software modules above the

according to a common standard.

**Requirement Description Satisfied by**

may not have hard coded horizontal interfaces

µC Abstraction Layer (MCAL) shall not be processor and compiler dependent.

Modules shall be documented for a defined configuration for all supported platforms.

initialize variables and hardware in a separate

SRS\_BSW\_00158 - SWS\_Xcp\_00501

microcontroller abstraction layer which provides a standardized interface to higher software

shall be done by the Operating System, complex

provide configuration rules and constraints to

defined in a common API in the Basis-SW

that is not required in the ECU shall be configurable at pre-compile-time

with the strategy used in the system

compiler and platform independent

Basic Software Modules shall be compatible

indicate all global data with read-only purposes by explicitly assigning the const keyword

information about their dependency from faults,

shall support a tool based configuration

SWS\_Xcp\_00999

SWS\_Xcp\_00807

SWS\_Xcp\_00999

SWS\_Xcp\_00999

SWS\_Xcp\_00999

SWS\_Xcp\_00999

SWS\_Xcp\_00999

SWS\_Xcp\_00999

SWS\_Xcp\_00999

SWS\_Xcp\_00741

SWS\_Xcp\_00742

SWS\_Xcp\_00501

SWS\_Xcp\_00999

SWS\_Xcp\_00803

SWS\_Xcp\_00999

SWS\_Xcp\_00999

SWS\_Xcp\_00823

SWS\_Xcp\_00807

SWS\_Xcp\_00999

14 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_Xcp\_00999

interrupt frame definition from the service routine

shall provide version numbers in the header file

functions that are running in interrupt context

functions where source code is used and

separate error and status information

it is called from interrupt context or not

provide at least a basic set of module files

functions are allowed to have parameters

by AUTOSAR Basic Software Modules shall be

parameter is forbidden for all AUTOSAR Basic

AUTOSAR Basic Software Module shall be named according the defined convention

readable module vendor identification

SRS\_BSW\_00335 Status values naming convention SWS\_Xcp\_00999 SRS\_BSW\_00336 Basic SW module shall be able to shutdown SWS\_Xcp\_00999

SRS\_BSW\_00333 For each callback function it shall be specified if

SRS\_BSW\_00341 Module documentation shall contains all needed

SRS\_BSW\_00327 Error values naming convention SWS\_Xcp\_00763

Software Modules shall be enumerated

SRS\_BSW\_00314 All internal driver modules shall separate the

SRS\_BSW\_00318 Each AUTOSAR Basic Software Module file

SRS\_BSW\_00321 The version numbers of AUTOSAR Basic

according specific rules

SRS\_BSW\_00325 The runtime of interrupt service routines and

SRS\_BSW\_00328 All AUTOSAR Basic Software Modules shall avoid the duplication of code

SRS\_BSW\_00330 It shall be allowed to use macros instead of

runtime is critical

informations

configuration

void

SRS\_BSW\_00344 BSW Modules shall support link-time configuration

SRS\_BSW\_00345 BSW Modules shall support pre-compile

SRS\_BSW\_00346 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00347 A Naming seperation of different instances of BSW drivers shall be in place

SRS\_BSW\_00358 The return type of init() functions implemented

SRS\_BSW\_00360 AUTOSAR Basic Software Modules callback

SRS\_BSW\_00371 The passing of function pointers as API

Software Modules

SRS\_BSW\_00373 The main processing function of each

reasons

SRS\_BSW\_00374 All Basic Software Modules shall provide a

SRS\_BSW\_00375 Basic Software Modules shall report wake-up

SRS\_BSW\_00331 All Basic Software Modules shall strictly

shall be kept short

SWS\_Xcp\_00999

SWS\_Xcp\_00807

SWS\_Xcp\_00501

SWS\_Xcp\_00999

SWS\_Xcp\_00742

SWS\_Xcp\_00803

SWS\_Xcp\_00807

SWS\_Xcp\_00807

SWS\_Xcp\_00999

SWS\_Xcp\_00803

SWS\_Xcp\_00999

SWS\_Xcp\_00999

SWS\_Xcp\_00999

SWS\_Xcp\_00501

SWS\_Xcp\_00999

SWS\_Xcp\_00823

SWS\_Xcp\_00999

SWS\_Xcp\_00999

SWS\_Xcp\_00999

15 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

SRS\_BSW\_00377 A Basic Software Module can return a module

SRS\_BSW\_00379 All software modules shall provide a module

SRS\_BSW\_00383 The Basic Software Module specifications shall

XML description file.

SRS\_BSW\_00401 Documentation of multiple instances of

SRS\_BSW\_00404 BSW Modules shall support post-build configuration

SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets

SRS\_BSW\_00407 Each BSW module shall provide a function to

module implementation

SRS\_BSW\_00411 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00413 An index-based accessing of the instances of BSW modules shall be done

SRS\_BSW\_00415 Interfaces which are provided exclusively for one

SRS\_BSW\_00416 The sequence of modules to be initialized shall

SRS\_BSW\_00419 If a pre-compile time configuration parameter is

SRS\_BSW\_00423 BSW modules with AUTOSAR interfaces shall

SRS\_BSW\_00424 BSW module main processing functions shall

SRS\_BSW\_00425 The BSW module description template shall

SRS\_BSW\_00426 BSW Modules shall ensure data consistency of

SRS\_BSW\_00427 ISR functions shall be defined and documented

not be allowed to enter a wait state

conditions of schedulable objects

SRS\_BSW\_00417 Software which is not part of the SW-C shall

existence of the API

SRS\_BSW\_00414 Init functions shall have a pointer to a

header file

be configurable

operational.

Template

a separate c-file

identifier in the header file and in the module

configuration parameters shall be available

specify which other configuration files from other modules they use at least in the description

SRS\_BSW\_00402 Each module shall provide version information SWS\_Xcp\_00807

read out the version information of a dedicated

SRS\_BSW\_00410 Compiler switches shall have defined values SWS\_Xcp\_00999

apply a naming rule for enabling/disabling the

configuration structure as single parameter

module shall be separated into a dedicated

report error events only after the DEM is fully

implemented as "const" it should be placed into

be describable with the means of the SW-C

provide means to model the defined trigger

data which is shared between BSW modules

in the BSW module description template

specific types

SWS\_Xcp\_00999

SWS\_Xcp\_00999

SWS\_Xcp\_00823

SWS\_Xcp\_00701

SWS\_Xcp\_00712, SWS\_Xcp\_00714, SWS\_Xcp\_00720, SWS\_Xcp\_00734

SWS\_Xcp\_00702

SWS\_Xcp\_00853, SWS\_Xcp\_00999

SWS\_Xcp\_00705

SWS\_Xcp\_00707

SWS\_Xcp\_00710

SWS\_Xcp\_00706

SWS\_Xcp\_00709

SWS\_Xcp\_00761

SWS\_Xcp\_00766

SWS\_Xcp\_00803

SWS\_Xcp\_00854

SWS\_Xcp\_00855, SWS\_Xcp\_00856

16 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

SRS\_BSW\_00428 A BSW module shall state if its main processing

SRS\_BSW\_00432 Modules should have separate main processing

SRS\_BSW\_00433 Main processing functions are only allowed to be

SRS\_Xcp\_29001 The AUTOSAR XCP module shall be located

SRS\_Xcp\_29003 The AUTOSAR XCP messages shall be

SRS\_Xcp\_29002 The AUTOSAR XCP shall make use of the data

identified by unique PDU-IDs

SRS\_Xcp\_29008 The code generator of the XCP Module shall

SRS\_Xcp\_29009 The slave shall transfer the contents of the

SRS\_Xcp\_29010 Synchronous Data Stimulation shall be the

SRS\_Xcp\_29012 The XCP master shall already send the next

SRS\_Xcp\_29013 It shall be possible to configure the DAQ Lists

SRS\_Xcp\_29014 It shall be possible to transmit a timestamp within the XCP packet

SRS\_Xcp\_29015 It shall be possible to bypass data by making

SRS\_Xcp\_29016 The feature "Seed&Key" shall be used for protection handling purpose

SRS\_Xcp\_29017 The AUTOSAR XCP module shall implement an interface for initialization.

SRS\_Xcp\_29019 DAQ configuration storing with power-up data

SRS\_Xcp\_29020 Flash Programming for ECU development

purposes

the previous request

the master

dynamically

generate the A2L IF\_DATA section

or sequence

data path

Scheduler

function(s) has to be executed in a specific order

functions for read/receive and write/transmit

called from task bodies provided by the BSW

transmit- and receive APIs of the Bus Interfaces

SRS\_Xcp\_29004 The XCP Specification Version 1.1 shall be used SWS\_Xcp\_00703 SRS\_Xcp\_29005 XCP on CAN shall be supported SWS\_Xcp\_00713 SRS\_Xcp\_29006 XCP on FlexRay shall be supported SWS\_Xcp\_00719 SRS\_Xcp\_29007 XCP on Ethernet shall be supported SWS\_Xcp\_00733

elements defined in each ODT of the DAQ-list to

inverse mode of Synchronous Data Acquisition

request before having received the response on

use of Synchronous Data Acquisition and Synchronous Data Stimulation simultaneously

SRS\_Xcp\_29018 Page switching shall be supported SWS\_Xcp\_00852

transfer (RESUME mode) shall be supported

above the bus interfaces / Socket Adaptor

17 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

18 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

acquisition (measurement) ". Please refer to [\[13\]](#page-7-4)⌋ (SRS\_Xcp\_29009)

The AUTOSAR XCP Module shall support the basic feature "Synchronous data

<span id="page-17-0"></span>**7 Functional specification**

XCP Protocol

XCPonFr

XCPonEth

XCPonCan

above the Socket Adaptor.⌋ (SRS\_Xcp\_29001)

OS SoAd

environment.

[SWS\_Xcp\_00701]⌈

[SWS\_Xcp\_00702]⌈

(SRS\_Xcp\_29003)

[SWS\_Xcp\_00703]⌈

[SWS\_Xcp\_00705]⌈

supported.⌋ (SRS\_Xcp\_29004)

The specification of the module XCP shall define all parameters and interfaces, which are required to use the ASAM XCP protocol specification within an AUTOSAR

**RTE**

Bus Interfac(s)

Bus Driver(s)

**Figure 1: Description** Black arrows: Data Path (Signals/Pdus) Orange arrows: Control Path (FlexRay Interface)

The AUTOSAR XCP Module be located above the bus specific Interfaces in case of FlexRay and Can. In case of Ethernet, the AUTOSAR XCP module shall be located

For transmitting and receiving of XCP messages, unique PDU-IDs shall be used. ⌋

The AUTOSAR XCP Module shall support the ASAM XCP Specification Version 1.1, except for XCP on CAN where ASAM XCP Specification Version 1.2 shall be

PDUR

IPDUM COM DCM

TP NM

Communication Drivers

Communication HW Abstraction

19 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

The AUTOSAR XCP Module shall support the feature "Dynamic DAQ Configuration".

[SWS\_Xcp\_00706]⌈

according to [\[13\]](#page-7-4)⌋ (SRS\_Xcp\_29013)

20 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

[SWS\_Xcp\_00856]⌈ Indication the end of a programming sequence is supported using the optional command "PROGRAM\_RESET", where the slave will go to

⌈ The AUTOSAR XCP Module shall support the basic feature "Synchronous data

The AUTOSAR XCP Module shall support the basic feature "Online memory

The AUTOSAR XCP Module shall support the feature "Timestamped Data Transfer",

The AUTOSAR XCP Module shall support the feature "Block communication mode",

The AUTOSAR XCP Module shall support the feature "Bypassing", according to [\[13\]](#page-7-4)

The AUTOSAR XCP Module shall support the feature "Seed & Key" according to [\[13\]](#page-7-4)

For sending and receiving of calibration data, the sending and receiving APIs specified within the AUTOSAR BSW Bus Interfaces (FlexRay Interface, CAN Interface, TCP/IP Socket Adaptor) shall be used. Please refer to chapter 7.1, 7.2

[SWS\_Xcp\_00852]⌈The AUTOSAR XCP Module shall support the feature "Page

[SWS\_Xcp\_00853]⌈The code generator of the XCP Module shall generate the A2L

[SWS\_Xcp\_00854]⌈The AUTOSAR XCP Module shall support the feature "Power-Up

[SWS\_Xcp\_00855] ⌈ The AUTOSAR XCP Module shall support the flash

IF\_DATA section, based on the configuration of XCP⌋(SRS\_Xcp\_29008)

data transfer (RESUME MODE)", according to [13]⌋(SRS\_Xcp\_29019)

disconnected state but without forcing a device reset ⌋ (SRS\_Xcp\_29020)

programming (PGM) according to [13]⌋ ( SRS\_Xcp\_29020)

[SWS\_Xcp\_00707]

[SWS\_Xcp\_00708]⌈

[SWS\_Xcp\_00709]⌈

[SWS\_Xcp\_00768]⌈

[SWS\_Xcp\_00711]⌈

according to [\[13\]](#page-7-4)⌋ ()

[SWS\_Xcp\_00761]⌈

⌋ (SRS\_Xcp\_29015)

[SWS\_Xcp\_00766]⌈

⌋ (SRS\_Xcp\_29016)

[SWS\_Xcp\_00712]⌈

and 7.3.⌋ (SRS\_Xcp\_29002)

switching", according to [13]⌋(SRS\_Xcp\_29018)

according to [\[13\]](#page-7-4)⌋ (SRS\_Xcp\_29014)

stimulation" according to [\[13\]](#page-7-4)⌋ (SRS\_Xcp\_29010)

calibration (read / write access) ", according to [\[13\]](#page-7-4)⌋ ()

The ECU local time shall be derived from the AUTOSAR OS.⌋ ()

21 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

[SWS\_Xcp\_00859]⌈ The XCP module shall wait for the Xcp\_<Lo>TxConfirmation (positive or negative) after each call to <Lo>\_Transmit to avoid overwriting previously

The AUTOSAR XCP Module shall support the CAN communications bus according

⌈ XCP data sent and received via CAN, the PDUs have to be transmitted and received using the transmitting and receive APIs provided by the AUTOSAR CAN

For sending and receiving XCP data via CAN, at least two different CAN identifiers

Performance information shall be exchanged between the XCP master and XCP

The XCP Module shall support the GET\_SLAVE\_ID command according to [\[14\]](#page-8-1)⌋ ()

The AUTOSAR XCP Module shall support the FlexRay communications bus

XCP data sent and received via FlexRay, the PDUs have to be transmitted and received using the transmit and receive APIs provided by the AUTOSAR FlexRay

All XCP on FlexRay LPDUs always are event driven. Please refer to Chapter 1.1.2

transmitted data ⌋ ()

<span id="page-20-0"></span>**7.1 XCP on CAN**

to [\[14\]](#page-8-1)⌋ (SRS\_Xcp\_29005)

Interface, according to [\[8\]](#page-7-5)⌋ (SRS\_Xcp\_29002)

have to be configured to be used by XCP.⌋ ()

slave using the parameters according to [\[14\]](#page-8-1)⌋ ()

[SWS\_Xcp\_00713]⌈

[SWS\_Xcp\_00714]

[SWS\_Xcp\_00715]⌈

[SWS\_Xcp\_00716]⌈

[SWS\_Xcp\_00718]⌈

[SWS\_Xcp\_00719]⌈

[SWS\_Xcp\_00720]⌈

[SWS\_Xcp\_00721]⌈

[SWS\_Xcp\_00722]⌈

<span id="page-20-1"></span>**7.2 XCP on FlexRay**

according to [\[16\]](#page-8-2)⌋ (SRS\_Xcp\_29006)

"FlexRay Frame Type" of [\[16\]](#page-8-2)⌋ ()

Interface according to [\[7\].](#page-7-6)⌋ (SRS\_Xcp\_29002)

22 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

The hardware buffers (of the FlexRay Communication Controller) XCP uses for data

The usage of FlexRay Communication Controller's hardware buffers shall be

The FlexRay PDU length used by the AUTOSAR XCP module shall be set using the

LPDU\_IDs which shall be routed to the AUTOSAR XCP module (using the

The ASAM MCD 2MC description file (i.e. A2L file) describes to which extent the XCP-dedicated buffers of a specific slave can be configured for XCP communication.

The XCP master gets the information about the XCP dedicated FlexRay

Limitations due to the usage of multiple XCP slaves on the FlexRay communications bus shall be taken into consideration by the system designer. Please refer to [\[16\].](#page-8-2)⌋ ()

Depending upon the requirements on sequencing correctness, alignment and net data throughput, different header types are possible. Please refer to Chapter 1.4.1

⌈ For XCP on FlexRay, the Tail consists of a Control Field containing optional FILL

The AUTOSAR XCP module shall be able to pack multiple XCP messages into one

Communication Controller buffers from the ASAM MCD 2MC description file. ⌋ ()

AUTOSAR Bus Interface) have to be defined by the system designer. ⌋ ()

transmission and reception are assigned exclusively to the XCP module.⌋ ()

This restriction prevents disturbances of ongoing FlexRay communication.

configured by the corresponding parameters according to [\[16\]](#page-8-2)⌋ ()

corresponding parameters according to [\[16\]](#page-8-2)⌋ ()

**Note:**

[SWS\_Xcp\_00723]⌈

[SWS\_Xcp\_00724]⌈

[SWS\_Xcp\_00725]⌈

[SWS\_Xcp\_00726]⌈

[SWS\_Xcp\_00728]⌈

[SWS\_Xcp\_00729]⌈

[SWS\_Xcp\_00730]⌈

"Header" of [\[16\]](#page-8-2)⌋ ()

[SWS\_Xcp\_00731]

[SWS\_Xcp\_00732]⌈

bytes according to [\[16\].](#page-8-2)⌋ ()

FlexRay Frame according to [\[16\].](#page-8-2)⌋ ()

⌋ ()

23 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

Link-time and post-build-time configuration data shall be implemented as read-only data structures. Link-time configuration data shall be immediately referenced by the implementation, the start-address of post-build-time configuration data shall be

The AUTOSAR XCP Module shall support the Ethernet communications bus

XCP data sent and received via Ethernet, the PDUs have to be transmitted and received using the transmitting and receive APIs provided by the AUTOSAR Socket

The AUTOSAR XCP slave connected by Ethernet and TCP/IP or UDP/IP is

If the socket is closed while in XCP connected state, the slave device will perform an

The header and tail of an XCP on Ethernet message have to be set according to [\[15\]](#page-8-3)

The upper performance limit depends on the protocol stack of the host system. The

The AUTOSAR XCP Module shall support the feature "Interleaved communication

The AUTOSAR XCP slave only accepts one connection at the time. ⌋ ()

XCP disconnect, which means that all data acquisition will be stopped.⌋ ()

corresponding parameters defined according to [\[15\]](#page-8-3) have to be set.⌋ ()

<span id="page-22-0"></span>**7.3 XCP on Ethernet**

according to [\[15\]](#page-8-3)⌋ (SRS\_Xcp\_29007)

Adaptor according to [\[9\].](#page-7-7)⌋ (SRS\_Xcp\_29002)

addressed by its IP Address and Port number.⌋ ()

The addressing scheme is defined according to [\[15\]](#page-8-3)⌋ ()

<span id="page-22-1"></span>mode", according to according to [\[13\]](#page-7-4)⌋ (SRS\_Xcp\_29012)

passed during module initialization⌋ (SRS\_BSW\_00344)

[SWS\_Xcp\_00733]⌈

[SWS\_Xcp\_00734]⌈

[SWS\_Xcp\_00735]⌈

[SWS\_Xcp\_00736]⌈

[SWS\_Xcp\_00737]⌈

[SWS\_Xcp\_00738]⌈

[SWS\_Xcp\_00739]⌈

[SWS\_Xcp\_00740]⌈

[SWS\_Xcp\_00710]⌈

[SWS\_Xcp\_00741]⌈

**7.4 General Requirements**

.

⌋ ()

24 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

⌈ The XCP module shall support pre-compile time, link-time and post-build-time

⌈ The error values and EventIds are named in capital letters according to the

*Type or error Relevance Related error code Value [hex]*

Development XCP\_E\_PARAM\_POINTER 0x12

Module not initialized Development XCP\_E\_UNINIT 0x02 Initialization of XCP failed Development XCP\_E\_INIT\_FAILED 0x04

<span id="page-23-2"></span>API call with wrong PDU ID Development XCP\_E\_INVALID\_PDUID 0x03

XCP\_E\_<NAME>, where NAME describes the error/EventId and may consist of

<span id="page-23-1"></span>several words separated by underscores.⌋ (SRS\_BSW\_00327)

configuration.⌋ (SRS\_BSW\_00404, SRS\_BSW\_00345)

[SWS\_Xcp\_00742]

<span id="page-23-0"></span>**7.5 Error classification**

**7.5.1 Development Errors**

⌈ Development Error Types⌋ ()

**7.5.2 Runtime Errors**

<span id="page-23-3"></span>< There are no runtime errors.>

**7.5.3 Transient Faults**

**7.5.4 Production Errors**

< There are no production errors.>

<span id="page-23-4"></span>< There are no transient faults.>

[**SWS\_Xcp\_00763**]

[SWS\_Xcp\_00857]

Null pointer has been passed as an argument

scheme

25 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

<span id="page-24-0"></span>**7.6 Error detection**

<span id="page-24-1"></span>**7.7 Error notification**

<span id="page-24-2"></span>**7.8 Version checking**

For details refer to the chapter 7.3 "Error Detection" in *SWS\_BSWGeneral.*

For details refer to the chapter 7.4 "Error notification" in *SWS\_BSWGeneral.*

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

26 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

*Description* This is the type of the data structure containing the initialization data for XCP.

*Comment* The content of the initialization data structure is implementation specific

<span id="page-25-0"></span>**8 API specification**

<span id="page-25-1"></span>**8.1 Imported types** 

**[SWS\_Xcp\_00801]**⌈

ComStack\_Types

Os

Std

<span id="page-25-2"></span>⌋()

<span id="page-25-3"></span>**8.2 Type definitions**

*Name* Xcp\_ConfigType

**[SWS\_Xcp\_00845]**⌈

*Kind* Structure

*Elements*

**8.2.1 Xcp\_ConfigType**

implementation specific

*Type* --

In this chapter all types included from the following modules are listed:

*Module Header File Imported Type*

Fr Fr\_GeneralTypes.h Fr\_ChannelType

ComStack\_Types.h NetworkHandleType

ComStack\_Types.h PduIdType

ComStack\_Types.h PduInfoType

Os.h StatusType

Os.h TickRefType

Rte\_Os\_Type.h CounterType

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

Os.h TickType

ComStack\_Types.h PduLengthType

27 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

XCP\_TX\_OFF 0x00 Transmission Disabled

XCP\_TX\_ON 0x01 Transmission Enabled

*Description* Handles the enabling and disabling of the transmission mode

*Available via* Xcp.h

**[SWS\_Xcp\_00846]**⌈

*Kind* Enumeration

*Available via* Xcp.h

**8.2.2 Xcp\_Transmission Mode Type**

*Name* Xcp\_TransmissionModeType

<span id="page-26-0"></span>⌋()

*Range*

⌋()

28 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

<span id="page-27-0"></span>**8.3 Function definitions**

**8.3.1 Xcp\_Init**

*Service Name* Xcp\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Available via* Xcp.h

SRS\_Xcp\_29017)

**[SWS\_Xcp\_00807]**⌈

*Service ID [hex]* 0x01

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

)

*Return value* void --

**8.3.2 Xcp\_GetVersionInfo**

*Service Name* Xcp\_GetVersionInfo

)

**[SWS\_Xcp\_00803]**⌈

*Syntax*

<span id="page-27-1"></span>This is a list of functions provided for upper layer modules.

void Xcp\_Init (

const Xcp\_ConfigType\* Xcp\_ConfigPtr

*Description* This service initializes interfaces and variables of the AUTOSAR XCP layer.

⌋(SRS\_BSW\_00405, SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414,

<span id="page-27-2"></span>address to enable subsequent API calls to access the configuration⌋ ()

void Xcp\_GetVersionInfo (

Std\_VersionInfoType\* versioninfo

[**SWS\_Xcp\_00802**] ⌈ The function Xcp\_Init shall internally store the configuration

*Parameters (in)* Xcp\_ConfigPtr Pointer to a selected configuration structure

29 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

*Description* This API is used to turn on and off of the TX capabilities of used communication

bus channel in XCP module.

Channel The Network channel for the used bus communication

Mode Enabled or disabled Transmission mode Parameters

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

⌋(SRS\_BSW\_00402, SRS\_BSW\_00407, SRS\_BSW\_00411, SRS\_BSW\_00374,

If development error detection for the Xcp module is enabled, then the function Xcp\_GetVersionInfo shall check whether the parameter VersioninfoPtr is a NULL pointer (NULL\_PTR). If VersioninfoPtr is a NULL pointer, then the function Xcp\_GetVersionInfo shall raise the development error XCP\_E\_PARAM\_POINTER

*Parameters (in)* None

*Parameters (inout)* None

*Available via* Xcp.h

[**SWS\_Xcp\_00825**] ⌈

<span id="page-28-0"></span>and return.⌋ ()

**[SWS\_Xcp\_00844]**⌈

*Service ID [hex]* 0x05

*(inout)* None

*(out)* None

*Return value* None

*Available via* Xcp.h

*Parameters (in)*

*Parameters* 

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Syntax*

*Return value* void --

*Description* Returns the version information of this module.

SRS\_BSW\_00379, SRS\_BSW\_00003, SRS\_BSW\_00318)

void Xcp\_SetTransmissionMode ( NetworkHandleType Channel, Xcp\_TransmissionModeType Mode

**8.3.3 Xcp\_SetTransmissionMode**

*Service Name* Xcp\_SetTransmissionMode

)

30 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

The XCP module shall provide this service only if XCP\_SUPPRESS\_TX\_SUPPORT

If Xcp\_SetTransmissionMode(Channel, Mode) is called and parameter Mode equals XCP\_TX\_OFF, all TxPDUs which are assigned to Channel shall not be

Note: It could be derived from <Bus>If configuration and the global PDU parameter,

If Xcp\_SetTransmissionMode(Channel, Mode) is called and parameter Mode equals XCP\_TX\_ON, all TxPDUs which are assigned to Channel shall be able to be

to which specific communication channel the PDU is assigned to.

⌋()

[SWS\_Xcp\_00848] ⌈

[SWS\_Xcp\_00849]⌈

[SWS\_Xcp\_00850] ⌈

transmitted. ⌋ ()

transmitted. ⌋ ()

(see [ECUC\\_Xcp\\_00169](#page-45-0)) equals TRUE.⌋ ()

31 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

The callback function Xcp\_<Lo>RxIndication shall inform the DET, if development error detection is enabled (**XCP\_DEV\_ERROR\_DETECT** is set to TRUE) and if

*Description* Indication of a received PDU from a lower layer communication interface module.

The callback function Xcp\_<Lo>RxIndication is called by the Bus Interfaces,

Ethernet Socket Adaptor or CDD and is implemented by the Xcp module.

function call has failed because of the following reasons:

Xcp was not initialized (XCP\_E\_UNINIT)

<span id="page-30-0"></span>**8.4 Call-back notifications**

**8.4.1 Xcp\_<Lo>RxIndication**

*Service Name* Xcp\_<Lo>RxIndication

)

RxPdu

Pdu InfoPtr

<span id="page-30-1"></span>This is a list of functions provided for other modules. ⌋ ()

void Xcp\_<Lo>RxIndication ( PduIdType RxPduId,

Id ID of the received PDU.

PDU.

const PduInfoType\* PduInfoPtr

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

Contains the length (SduLength) of the received PDU, a pointer to a buffer (SduDataPtr) containing the PDU, and the MetaData related to this

[**SWS\_Xcp\_00836**] ⌈

**[SWS\_Xcp\_00813]**⌈

*[hex]* 0x42

*Sync/Async* Synchronous

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* None

*Available via* Xcp.h

[SWS\_Xcp\_00847] ⌈

*(in)*

⌋()

32 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

PduInfoPtr equals NULL\_PTR (XCP\_E\_PARAM\_POINTER)

void Xcp\_<Lo>TxConfirmation (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU failed.

PDU, or the failure to transmit a PDU.

TxPduId ID of the PDU that has been transmitted.

*Description* The lower layer communication interface module confirms the transmission of a

The callback function Xcp\_<Lo>TxConfirmation is called by the Bus Interfaces,

If development error detection for the XCP module is enabled: if the function Xcp\_<Lo>TxConfirmation is called before the XCP was initialized successfully, the function Xcp\_<Lo>TxConfirmation shall raise the development error

Ethernet Socket Adaptor or CDD and is implemented by the Xcp module.

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

PduIdType TxPduId, Std\_ReturnType result

The function Xcp\_<Lo>RxIndication shall be called by the Xcp module's

Invalid PDUID (XCP\_E\_INVALID\_PDUID)⌋ ()

<span id="page-31-0"></span>environment in an interrupt context.

**[SWS\_Xcp\_00814]**⌈

*Service ID [hex]* 0x40

*(inout)* None

*(out)* None

*Return value* None

*Available via* Xcp.h

[**SWS\_Xcp\_00840**] ⌈

XCP\_E\_UNINIT and return.⌋ ()

*Parameters (in)*

*Parameters* 

*Parameters* 

⌋()

**Note:**

*Sync/Async* Synchronous

*Syntax*

**8.4.2 Xcp\_<Lo>TxConfirmation**

*Service Name* Xcp\_<Lo>TxConfirmation

)

33 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

The callback function Xcp\_<Lo>TriggerTransmit is called by the Bus Interfaces,

Ethernet Socket Adaptor or CDD and is implemented by the Xcp module.

[**SWS\_Xcp\_00841**] ⌈

**[SWS\_Xcp\_00835]**⌈

<span id="page-32-0"></span>⌋ ()

*Service* 

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

⌋()

**Note:**

*Available via* Xcp.h

[**SWS\_Xcp\_00842**] ⌈

*[hex]* 0x41

Caveats of Xcp\_<Lo>TxConfirmation:

*Name* Xcp\_<Lo>TriggerTransmit

)

*Sync/Async* Synchronous

*(inout)* PduInfoPtr

Std\_- Return-Type

*(out)* None

The Xcp module is initialized correctly.

**8.4.3 Xcp\_<Lo>TriggerTransmit**

PduIdType TxPduId, PduInfoType\* PduInfoPtr

The call context is either on interrupt level (interrupt mode) or on task level

Std\_ReturnType Xcp\_<Lo>TriggerTransmit (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*(in)* TxPduId ID of the SDU that is requested to be transmitted.

copied bytes.

NOT\_OK without changing PduInfoPtr.

Contains a pointer to a buffer (SduDataPtr) to where the SDU data shall be copied, and the available buffer size in SduLengh. On return, the service will indicate the length of the copied SDU data in SduLength.

E\_OK: SDU has been copied and SduLength indicates the number of

E\_NOT\_OK: No SDU data has been copied. PduInfoPtr must not be used since it may contain a NULL pointer or point to invalid data.

Within this API, the upper layer module (called module) shall check whether the available data fits into the buffer size reported by PduInfoPtr->SduLength. If it fits, it shall copy its data into the buffer provided by PduInfoPtr->SduDataPtr and update the length of the actual copied data in PduInfoPtr->SduLength. If not, it returns E\_

34 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

If development error detection for the XCP module is enabled: if the function Xcp\_<Lo>TriggerTransmit is called before the XCP was initialized successfully, the function Xcp\_<Lo>TriggerTransmit shall raise the development error

The call context is either on interrupt level (interrupt mode) or on task level

The functions are called directly by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non

void Xcp\_MainFunction (

void

)

*Description* Scheduled function of the XCP module

⌋(SRS\_BSW\_00424, SRS\_BSW\_00433, SRS\_BSW\_00373)

<span id="page-33-3"></span>In this chapter, all interfaces required from other modules are listed.

*API Function Header File Description*

The XCP Main Function shall be called cyclically.⌋ ()

XCP\_E\_UNINIT and return E\_NOT\_OK.⌋ ()

<span id="page-33-0"></span>The Xcp module is initialized correctly.⌋ ()

Caveats of Xcp\_<Lo>TriggerTransmit:

**8.5 Scheduled functions**

**8.5.1 Xcp\_MainFunction**

*Service ID [hex]* 0x04

<span id="page-33-2"></span>**8.6 Expected Interfaces**

There are no mandatory interfaces.

**8.6.1 Mandatory Interfaces** 

*Available via* SchM\_Xcp.h

*Service Name* Xcp\_MainFunction

[**SWS\_Xcp\_00843**] ⌈

<span id="page-33-1"></span>reentrant.

*Syntax*

**[SWS\_Xcp\_00823]**⌈

[**SWS\_Xcp\_00824**] ⌈

**[SWS\_Xcp\_91001]**⌈

35 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

<span id="page-34-0"></span>⌋()

*API Function*

CanIf\_-

Det\_Report-

FrIf\_Disable-

FrIf\_- ReconfigL-Pdu

FrIf\_-

GetCounter-Value Os.h

GetElapsed-

SoAd\_If-

<span id="page-34-1"></span>⌋()

**8.6.2 Optional Interfaces**

*File Description*

Transmit FrIf.h Requests transmission of a PDU.

Transmit FrIf.h Requests transmission of a PDU.

Transmit SoAd.h Requests transmission of a PDU.

interfaces is not fixed because they are configurable.

**8.6.3 Configurable interfaces**

Error Det.h Service to report development errors.

LPdu FrIf.h Wraps the FlexRay Driver Function Fr\_DisableLPdu. It disables the

CHANNEL\_AB" shall not be used.

ticks when user drives counter).

previously read tick value.

Value Os.h This service gets the number of ticks between the current tick value and a

In this chapter, all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The names of these kind of

The XCP module offers configurable interfaces to be used by Complex Driver(s).

hardware resource of an LPdu for transmission/reception.

FrIf.h Calls the FlexRay Driver's API Fr\_ReconfigLPdu. The enum value "FR\_

This service reads the current count value of a counter (returning either the hardware timer ticks if counter is driven by hardware or the software

*Header* 

**[SWS\_Xcp\_00832]**⌈

Fr\_TransmitTxLSdu()

Fr\_TransmitTxLPdu(Std\_ReturnType, uint8,

uint16, const uint8\*, uint8, Fr\_SlotAssignmentType\*\*)

**Figure 2: Xcp On FlexRay Transmit**

36 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

<span id="page-35-0"></span>**9 Sequence diagrams**

**9.1.1 Xcp on FlexRay Transmit** 

Copy PDU to location \*FrSduPtr()

Xcp\_FrIfTriggerTransmit()

<span id="page-35-3"></span>**9.1.2 Xcp on FlexRay Receive Indication**

FrIf\_Transmit(Std\_ReturnType, PduIdType,

FrIf\_Transmit()

Xcp\_FrIfTriggerTransmit(PduIdType, uint8\*\*)

const PduInfoType \*)

XcpOnFr: Xcp FrIf: FrIf Fr: Fr

<span id="page-35-2"></span><span id="page-35-1"></span>**9.1 XCP on FlexRay**

37 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

**Figure 4: Xcp on Can Transmit**

XcpOnFr: Xcp FrIf: FrIf

Xcp\_FrIfRxIndication(PduIdType, const uint8\*)

Xcp\_FrIfRxIndication()

**Figure 3: Xcp on FlexRay Receive Indication**

XCPonCAN: Xcp CanIf: CanIf Can: Can

Can\_Write()

Can\_Write(Std\_ReturnType, Can\_HwHandleType,

const Can\_PduType\*)

Copy PDU to internal location and process PDU()

<span id="page-36-1"></span><span id="page-36-0"></span>**9.2 XCP on CAN**

**9.2.1 Xcp on CAN Transmit**

const PduInfoType\*)

CanIf\_Transmit(Std\_ReturnType, PduIdType,

CanIf\_Transmit()

CanIf\_TxConfirmation(PduIdType)

CanIf\_TxConfirmation()

CanIf\_RxIndication(const Can\_HwType\*, const PduInfoType\*)

CanIf\_RxIndication()

38 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

<span id="page-37-0"></span>**9.2.2 Xcp on CAN Transmit Confirmation**

Xcp\_CanIfTxConfirmation()

<span id="page-37-1"></span>**9.2.3 Xcp on CAN Receive Indication**

Xcp\_CanIfRxIndication(PduIdType, const uint8\*\*)

Xcp\_CanIfRxIndication()

Xcp\_CanIfTxConfirmation(PduIdType,

Std\_ReturnType)

XCPonCAN: Xcp CanIf: CanIf Can: Can

**Figure 5: Xcp on CAN Transmit Confirmation**

XCPonCAN: Xcp CanIf: CanIf Can: Can

Copy Data()

Copy Data()

**Figure 6: Xcp on CAN Receive Indication** 

39 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

**Figure 7: Xcp on Ethernet Receive Indication**

<span id="page-38-1"></span><span id="page-38-0"></span>**9.3 XCP on Ethernet**

**9.3.1 Xcp on Ethernet Receive Indication**

XCPonEth: Xcp SoAd: SoAd

Xcp\_SoAdIfRxIndication()

40 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

<span id="page-39-0"></span>**10 Configuration specification**

**10.1 How to read this chapter**

comprehension.

*SWS\_BSWGeneral.*

[**SWS\_Xcp\_00102**] ⌈

[**SWS\_XCP\_00103**] ⌈

[**SWS\_Xcp\_00104**] ⌈

[**SWS\_Xcp\_00105**] ⌈

(SRS\_BSW\_00167)

configuration time.⌋ (SRS\_BSW\_00167)

XCP.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter 10.1 describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

The listed configuration items can be derived from a network description database, which is based on the EcuConfigurationTemplate. The configuration tool shall extract

The configuration tool must check the consistency of the configuration at

Configuration rules and constraints for plausibility checks shall be performed during

These dependencies between FlexRay Interface and FlexRay Driver configuration must be provided at configuration time by the configuration tools. ⌋

<span id="page-39-1"></span>Chapter 10.3 specifies published information of the module XCP.

<span id="page-39-2"></span>**10.2 Containers and configuration parameters**

all information to configure the XCP.⌋ (SRS\_BSW\_00159)

configuration time, wherever possible.⌋ (SRS\_BSW\_00167)

meanings of the parameters describe Chapters [7](#page-17-0) and Chapter [8.](#page-25-0)

41 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

**10.2.1 Xcp**

*Included Containers* 

*Module Name Xcp*

*Post-Build Variant Support* true

<span id="page-40-1"></span>**10.2.2 XcpGeneral**

*Parent Container* Xcp

*Parent Container* XcpGeneral

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Configuration Parameters* 

*SWS Item* **ECUC\_Xcp\_00001 :** 

*Container Name* XcpGeneral

*SWS Item* **ECUC\_Xcp\_00164 :**  *Name* XcpDaqConfigType

*Type* EcucEnumerationParamDef

scope: ECU

*SWS Item* **ECUC\_Xcp\_00012 :** 

*Type* EcucIntegerParamDef

*Name* XcpDaqCount *Parent Container* XcpGeneral

*Range* 0 .. 65535

*Multiplicity* 1

*Default value* --

MIN\_DAQ+DAQ\_COUNT.

<span id="page-40-0"></span>*SWS Item* **ECUC\_Xcp\_00182 :** 

*Module Description* Configuration of the XCP module

*Container Name Multiplicity Scope / Dependency* 

*Supported Config Variants* VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

XcpConfig 1 This container contains the configuration parameters and sub

XcpGeneral 1 This container contains the general configuration parameters of the XCP.

*Description* This container contains the general configuration parameters of the XCP.

*Description* Sets the DAQ\_CONFIG\_TYPE bit within the DAQ\_PROPERTIES parameter to

*Range* DAQ\_DYNAMIC If DAQ\_DYNAMIC is selected, the

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Indicates the number of DAQ lists for dynamic configuration.

containers of the AUTOSAR Xcp module.

"static" or to "dynamic". If DAQ\_STATIC is selected, the DAQ\_CONFIG\_TYPE bit is set to "0". If DAQ\_DYNAMIC is selected, the DAQ\_CONFIG\_TYPE bit is set to "1".

DAQ\_STATIC If DAQ\_STATIC is selected, the

dependency: If DAQ\_CONFIG\_TYPE = dynamic, MAX\_DAQ equals

DAQ\_CONFIG\_TYPE bit is set to '1'

DAQ\_CONFIG\_TYPE bit is set to '0'

42 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

*Description* Type of Identification Field the slave will use when transferring DAQ Packets to the

master. The master has to use the same Type of Identification Field when

RELATIVE\_BYTE Relative ODT number, absolute

RELATIVE\_WORD Relative ODT number, absolute

RELATIVE\_WORD\_ALIGNED Relative ODT number, absolute

DAQ list number (BYTE)

DAQ list number (WORD)

DAQ list number (WORD, aligned).

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* XcpGeneral

*Multiplicity* 1

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* XcpGeneral

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Xcp\_00170 :**  *Name* XcpIdentificationFieldType

*Type* EcucEnumerationParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Parent Container* XcpGeneral

*Multiplicity* 1

*Post-Build Variant Value* false

*SWS Item* **ECUC\_Xcp\_00003 :**  *Name* XcpDevErrorDetect

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Xcp\_00181 :** 

*Type* EcucBooleanParamDef

*Name* XcpFlashProgrammingEnabled

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* -- *Post-build time* --

*Description* Switches the development error detection and notification on or off.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Range* ABSOLUTE Absolute ODT number

*Value Pre-compile time* X All Variants

true: detection and notification is enabled.

false: detection and notification is disabled.

to "1" i.e DAQ\_DYNAMIC

*Value Configuration Class Pre-compile time* X All Variants

*Description* Enabling of XCP Flash programming functionality

*Value Configuration Class Pre-compile time* X All Variants

transferring STIM Packets to the slave.

dependency: This parameter is available only if XcpDaqConfigType is set

43 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Description* The XCP does not require this information but the BSW scheduler, which

invokes the main function, needs it in order to plan its tasks.

*Configuration* 

scope: local

*SWS Item* **ECUC\_Xcp\_00014 :**  *Name* XcpMainFunctionPeriod

*Type* EcucFloatParamDef

*SWS Item* **ECUC\_Xcp\_00004 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Xcp\_00005 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Xcp\_00011 :**  *Name* XcpMaxEventChannel

*Type* EcucIntegerParamDef

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* MAX\_CTO shows the maximum length of a CTO packet in bytes.

*Link time* -- *Post-build time* --

*Description* MAX\_DTO shows the maximum length of a DTO packet in bytes.

*Link time* -- *Post-build time* --

*Parent Container* XcpGeneral

*Range* ]0 .. INF[

*Scope / Dependency* scope: local

*Name* XcpMaxCto *Parent Container* XcpGeneral

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Range* 8 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Name* XcpMaxDto *Parent Container* XcpGeneral

*Range* 8 .. 65535

*Scope / Dependency* scope: local

*Parent Container* XcpGeneral

*Range* 0 .. 65535

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Description* -- *Multiplicity* 1

*Default value* --

*Class* 

*Scope / Dependency*

44 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Name* XcpMinDaq *Parent Container* XcpGeneral

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Name* XcpOdtCount *Parent Container* XcpGeneral

*Multiplicity* 1

*Range* 0 .. 252 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* XcpGeneral

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Xcp\_00013 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Xcp\_00054 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Xcp\_00059 :**  *Name* XcpOdtEntriesCount

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Xcp\_00177 :**  *Name* XcpOdtEntrySizeDaq

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

DAQ list configuration.

*Value Configuration Class Pre-compile time* X All Variants

configuration.

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* Indicates the amount of entries into an ODT using dynamic DAQ list

*Link time* -- *Post-build time* --

to "1" i.e DAQ\_DYNAMIC

to "1" i.e DAQ\_DYNAMIC

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Indicates the number of predefined, read only DAQ lists on the XCP slave.

*Description* This parameter indicates the amount of ODTs of a DAQ list using dynamic

dependency: This parameter is available only if XcpDaqConfigType is set

dependency: This parameter is available only if XcpDaqConfigType is set

45 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

*Parent Container* XcpGeneral

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Xcp\_00178 :**  *Name* XcpOdtEntrySizeStim

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Xcp\_00006 :**  *Name* XcpOnCanEnabled

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Xcp\_00009 :**  *Name* XcpOnCddEnabled

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Xcp\_00008 :**  *Name* XcpOnEthernetEnabled

*Description* Enabling of XCPonCAN functionality

*Description* Enabling of XCPonCdd functionality

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* XcpGeneral

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* XcpGeneral

*Scope / Dependency* scope: local

*Parent Container* XcpGeneral

*Scope / Dependency* scope: local

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Description* Indicates the size of an element described by an ODT entry to the

*Link time* -- *Post-build time* --

*Description* Indicates the size of an element described by an ODT entry to the

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

DaqListType for a stim.

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

DaqListType for a DAQ.

*Value Configuration Class Pre-compile time* X All Variants

46 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

*Parent Container* XcpGeneral

*Scope / Dependency* scope: local

*Parent Container* XcpGeneral

*Scope / Dependency* scope: local

*Parent Container* XcpGeneral

*Scope / Dependency* scope: local

*Parent Container* XcpGeneral

*Scope / Dependency* scope: local

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Xcp\_00007 :**  *Name* XcpOnFlexRayEnabled

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Xcp\_00169 :**  *Name* XcpPrescalerSupported

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Xcp\_00176 :**  *Name* XcpSuppressTxSupport

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Xcp\_00167 :**  *Name* XcpTimestampTicks

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Description* Enabling of XCPonEthernet functionality

*Description* Enabling of XCPonFlexRay functionality

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

<span id="page-45-0"></span>*Link time* -- *Post-build time* --

*Description* This parameter enables and disables the support for Prescaler support.

True is Enabled, False is disabled

*Link time* -- *Post-build time* --

*Description* Switches the support of suppressing transmission of PDUs per communication channel on or off.

> *Link time* -- *Post-build time* --

TRUE: Suppressing of TxPDUs supported FALSE: Suppressing of TxPDUs not supported

47 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

*Parent Container* XcpGeneral

*Range* 0 .. 65535

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Xcp\_00166 :**  *Name* XcpTimestampType

*Type* EcucEnumerationParamDef

scope: local

*SWS Item* **ECUC\_Xcp\_00168 :**  *Name* XcpTimestampUnit

*Type* EcucEnumerationParamDef

*Parent Container* XcpGeneral

*Multiplicity* 1

*Post-Build Variant* false

*Parent Container* XcpGeneral

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

*Type* EcucIntegerParamDef

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Description* This parameter defines the timestamp that will increment based

*Link time* -- *Post-build time* --

*Description* This parameter indicates the number of bytes used for the timestamp field. In case No\_TIME\_STAMP is selected the timestamp field is not available.

*Range* FOUR\_BYTE timestamp field has the size of four

*Pre-compile time* X All Variants

*Description* This parameter indicates the resolution of the data acquisition clock of the slave

TIMESTAMP\_UNIT\_100NS Unit is 100 nanosecond. TIMESTAMP\_UNIT\_100PS Unit is 100 picosecond. TIMESTAMP\_UNIT\_100US Unit is 100 microsecond. TIMESTAMP\_UNIT\_10MS Unit is 10 millisecond. TIMESTAMP\_UNIT\_10NS Unit is 10 nanosecond. TIMESTAMP\_UNIT\_10PS Unit is 10 picosecond. TIMESTAMP\_UNIT\_10US Unit is 10 microsecond. TIMESTAMP\_UNIT\_1MS Unit is 1 millisecond. TIMESTAMP\_UNIT\_1NS Unit is 1 nonasecond. TIMESTAMP\_UNIT\_1PS Unit is 1 picosecond. TIMESTAMP\_UNIT\_1S Unit is 1 second. TIMESTAMP\_UNIT\_1US Unit is 1 microsecond.

*Link time* -- *Post-build time* --

*Range* TIMESTAMP\_UNIT\_100MS Unit is 100 millisecond.

when transferring data to master.

*Value Configuration Class Pre-compile time* X All Variants

TIMESTAMP\_TICKS per unit and wrap around if an overflow occurs.

byte.

byte.

byte.

NO\_TIME\_STAMP timestamp field is not available. ONE\_BYTE timestamp field has the size of one

TWO\_BYTE timestamp field has the size of two

48 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

*Pre-compile time* X All Variants

*Description* Enables/disables the existence of the XCP\_GetVersionInfo() API service. TRUE: XCP\_GetVersionInfo() API service exists

*Description* This parameter contains a reference to the counter, which is used by XCP.

*Description* This reference contains the link to a non-volatile memory block to be used

volatile to be available directly after start-up of the ECU.

*Pre-compile time* X VARIANT-PRE-COMPILE

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

in the feature "RESUME MODE" so this information has to be stored non

FALSE: XCP\_GetVersionInfo() API service does not exist

*Link time* -- *Post-build time* --

scope: local

*SWS Item* **ECUC\_Xcp\_00002 :**  *Name* XcpVersionInfoApi *Parent Container* XcpGeneral

*Type* EcucBooleanParamDef

*SWS Item* **ECUC\_Xcp\_00162 :**  *Name* XcpCounterRef *Parent Container* XcpGeneral

*Type* Reference to [ OsCounter ]

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Type* Symbolic name reference to [ NvMBlockDescriptor ]

*Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Multiplicity* 1

*Multiplicity* 1

*Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Parent Container* XcpGeneral

*Scope / Dependency* scope: local

*No Included Containers* 

*Multiplicity* 0..1

*Multiplicity* true *Post-Build Variant Value* true *Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*SWS Item* **ECUC\_Xcp\_00180 :**  *Name* XcpNvRamBlockIdRef

*Default value* false *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*Value Value* 

*Class* 

*Scope / Dependency* 

*Configuration* 

49 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

**10.2.3 XcpConfig**

*Parent Container* Xcp

*Configuration Parameters* 

*Included Containers* 

*Container Name* XcpConfig

<span id="page-48-0"></span>*SWS Item* **ECUC\_Xcp\_00020 :** 

*Container Name Multiplicity Scope / Dependency* 

*Description* This container contains the configuration parameters and sub containers of

communication channel of XCP.

transmission PDU or a reception PDU.

the AUTOSAR Xcp module.

XcpCommunicationChannel 0..\* This container represents the configuration of the

feature. XcpPdu 1..\* Contains PDU information. A PDU may be either a

XcpDaqList 1..\* This container contains the configuration of the DAQs.

XcpEventChannel 1..\* This container contains the configuration of event channels on the XCP slave. XcpPageSwitching 0..1 This container represents configuration of the page switching

50 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

XcpEventChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

XcpDaqList: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

XcpCommunicationChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

*Description* This container contains the configuration of the DAQs.

+subContainer

+subContainer

+subContainer

XcpPageSwitching: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Figure 8: Diagram XcpConfig**

+subContainer +subContainer

XcpPdu: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

Xcp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpConfig: EcucParamConfContainerDef

<span id="page-49-0"></span>**10.2.4 XcpDaqList**

*Configuration Parameters* 

*Multiplicity* 1

*Container Name* XcpDaqList *Parent Container* XcpConfig

*Parent Container* XcpDaqList

*SWS Item* **ECUC\_Xcp\_00050 :** 

*SWS Item* **ECUC\_Xcp\_00051 :**  *Name* XcpDaqListNumber

*Description* Index number of the DAQ list

+container

AUTOSAR CP R19-11

XcpOdt: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

XcpDto: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

XcpSegment: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

51 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

*Description* This parameter indicates the maximum amount of entries in an ODT of this

*Range* 0 .. 65534

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Xcp\_00052 :**  *Name* XcpDaqListType *Parent Container* XcpDaqList

*Type* EcucEnumerationParamDef

scope: ECU

*SWS Item* **ECUC\_Xcp\_00053 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Xcp\_00058 :**  *Name* XcpMaxOdtEntries

*Type* EcucIntegerParamDef

*Name* XcpMaxOdt *Parent Container* XcpDaqList

*Multiplicity* 1

*Range* 0 .. 252 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* XcpDaqList

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* This indicates whether this DAQ list represents a DAQ or a STIM.

*Range* DAQ This DAQ list is a DAQ.

*Link time* -- *Post-build time* --

(STATIC configuration)

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

set to '0')

DAQ\_STIM This DAQ list can be DAQ or STIM.

dependency: only available if XcpDaqConfigType is "DAQ\_STATIC" (bit

STIM This DAQ list is a STIM.

*Pre-compile time* X All Variants

*Description* MAX\_ODT indicates the maximum amount of ODTs in this DAQ list

*Link time* -- *Post-build time* --

DAQ list (STATIC configuration).

*Link time* -- *Post-build time* --

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* false

*Configuration* 

*Value* 

*Class* 

*Scope / Dependency* 

dependency: only available if XcpDaqConfigType is

XcpDto 0..\* This container collects data transfer object specific parameters for the DAQ list. XcpOdt 0..\* This container contains ODT-specific parameter for the DAQ

*Description* This container collects data transfer object specific parameters for the

*Description* Packet identifier (PID) of the DTO that identifies the ODT the content of the

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* This reference specifies the mapping of the DTO to the PDUs from the

lower-layer interfaces (CanIf, FrIf, SoAd and Cdd).

A reference to a XcpRxPdu is only feasible if the the DaqListType is

A reference to a XcpTxPdu is only feasible if the DaqListType is DAQ.

*Link time* -- *Post-build time* --

"DAQ\_STATIC" (bit set to '0')

list.

*Container Name Multiplicity Scope / Dependency* 

DAQ list.

DTO.

*Value Configuration Class Pre-compile time* X All Variants

DAQ\_STIM.

*Type* Choice reference to [ XcpRxPdu , XcpTxPdu ]

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Included Containers* 

<span id="page-51-0"></span>**10.2.5 XcpDto**

*Configuration Parameters* 

*Multiplicity* 1

*Range* 0 .. 251 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* XcpDto

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Xcp\_00067 :**  *Name* XcpDto2PduMapping

*Container Name* XcpDto *Parent Container* XcpDaqList

*Name* XcpDtoPid *Parent Container* XcpDto

*SWS Item* **ECUC\_Xcp\_00065 :** 

*SWS Item* **ECUC\_Xcp\_00066 :** 

52 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

53 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Description* This reference maps the ODT to the according DTO in which it will be

**10.2.6 XcpOdt**

*Configuration Parameters* 

*Container Name* XcpOdt *Parent Container* XcpDaqList

*Parent Container* XcpOdt

*Multiplicity* 1

*Range* 0 .. 254 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* XcpOdt

*Range* 0 .. 251 *Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* XcpOdt

*Multiplicity* 0..1

*Post-Build Variant Value* false

*SWS Item* **ECUC\_Xcp\_00056 :**  *Name* XcpOdt2DtoMapping

*Type* Reference to [ XcpDto ]

*Multiplicity Configuration* 

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

<span id="page-52-0"></span>*SWS Item* **ECUC\_Xcp\_00055 :** 

*SWS Item* **ECUC\_Xcp\_00060 :**  *Name* XcpOdtEntryMaxSize

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Xcp\_00057 :**  *Name* XcpOdtNumber

*Description* This container contains ODT-specific parameter for the DAQ list.

*Description* This parameter indicates the upper limit for the size of the element

(MAX\_ODT\_ENTRY\_SIZE\_STIM).

*Link time* -- *Post-build time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Description* Index number of this ODT within the DAQ list.

*Value Configuration Class Pre-compile time* X All Variants

transmitted.

*Value Configuration Class Pre-compile time* X All Variants

belongs to it describes the limit for a DAQ (MAX\_ODT\_ENTRY\_SIZE\_DAQ) or a STIM

described by an ODT entry. Depending on the DaqListType this ODT

54 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Link time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Scope / Dependency* scope: ECU

<span id="page-53-0"></span>**10.2.7 XcpOdtEntry**

*Configuration Parameters* 

*SWS Item* **ECUC\_Xcp\_00061 :** 

*SWS Item* **ECUC\_Xcp\_00063 :**  *Name* XcpOdtEntryAddress

*Type* EcucLinkerSymbolDef

*Container Name* XcpOdtEntry *Parent Container* XcpOdt

*Parent Container* XcpOdtEntry

*Multiplicity* 0..1

*Default value* - *maxLength* - *minLength* - *regularExpression* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* XcpOdtEntry

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

*Range* 0 .. 31 *Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Xcp\_00179 :**  *Name* XcpOdtEntryBitOffset

*Type* EcucIntegerParamDef

*Multiplicity Configuration* 

*Post-Build Variant* 

*Class* 

*Container Name Multiplicity Scope / Dependency* 

entry.

*Description* Memory address that the ODT entry is referencing to.

XcpOdtEntry 1..\* This container collects all configuration parameters that

comprise an ODT entry.

*Description* This container collects all configuration parameters that comprise an ODT

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Description* Represent the bit offset in case of the element represents status bit.

*Value Configuration Class Pre-compile time* X All Variants

*Included Containers* 

55 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

*Post-build time* --

*Description* Length of the referenced memory area that is referenced by the ODT

*Pre-compile time* X All Variants

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: ECU

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

*Range* 0 .. 255 *Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Parent Container* XcpOdtEntry

*Multiplicity* 0..1

*Post-Build Variant* 

*Class* 

*Range* 0 .. 254 *Default value* --

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*Multiplicity Configuration* 

*No Included Containers* 

*SWS Item* **ECUC\_Xcp\_00062 :**  *Name* XcpOdtEntryNumber

*Type* EcucIntegerParamDef

*Description* Index number of the ODT entry

*Multiplicity Configuration* 

*SWS Item* **ECUC\_Xcp\_00064 :**  *Name* XcpOdtEntryLength *Parent Container* XcpOdtEntry

*Type* EcucIntegerParamDef

entry.

56 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

+literal

+literal

+literal

+literal

+literal

XcpEventChannelMaxDaqList: EcucIntegerParamDef min = 0

ODT: EcucEnumerationLiteralDef

DAQ: EcucEnumerationLiteralDef

EVENT: EcucEnumerationLiteralDef

DAQ: EcucEnumerationLiteralDef

DAQ\_STIM: EcucEnumerationLiteralDef

> TIMESTAMP\_UNIT\_1NS: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_1US: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_1MS: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_1PS: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_1S: EcucEnumerationLiteralDef TIMESTAMP\_UNIT\_10NS: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_10US: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

TIMESTAMP\_UNIT\_10MS: EcucEnumerationLiteralDef

+literal

+literal

+literal

+literal

TIMESTAMP\_UNIT\_10PS: EcucEnumerationLiteralDef TIMESTAMP\_UNIT\_100NS: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_100US: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_100MS: EcucEnumerationLiteralDef

TIMESTAMP\_UNIT\_100PS: EcucEnumerationLiteralDef

STIM: EcucEnumerationLiteralDef

XcpEventChannelTriggeredDaqListRef: EcucReferenceDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

XcpDaqList: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

max = 255 XcpEventChannelPriority:

+literal

+parameter

+reference

+subContainer

+literal

+literal

+literal

+literal

+literal

EcucIntegerParamDef min = 0 max = 255

XcpEventChannelConsistency: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = ODT

XcpEventChannelType: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = DAQ

+parameter

+parameter

+parameter

+parameter

+parameter

+parameter

XcpEventChannelTimeCycle: EcucIntegerParamDef min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1 XcpEventChannelTimeUnit: EcucEnumerationParamDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpEventChannelNumber: EcucIntegerParamDef min = 0 max = 65534 symbolicNameValue = true

XcpEventChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+subContainer

Xcp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpConfig: EcucParamConfContainerDef

+container

57 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

*Link time* --

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Figure 9: Diagram XcpOdtEntry**

*Description* This container contains the configuration of event channels on the XCP

*Range* DAQ Consistency on DAQ list level

*Link time* -- *Post-build time* --

*Pre-compile time* X All Variants

*Description* Maximum amount of DAQ lists that are handled by this event channel.

*Link time* -- *Post-build time* --

EVENT Consistency on Event Channel Level ODT Consistency on ODT level (default value).

<span id="page-56-0"></span>**10.2.8 XcpEventChannel**

*Parent Container* XcpConfig

*SWS Item* **ECUC\_Xcp\_00171 :** 

*Parent Container* XcpEventChannel

*Configuration Parameters* 

*Multiplicity* 1

*Default value* ODT *Post-Build Variant Value* false

*Value* 

*Class* 

*Scope / Dependency* 

*Configuration* 

*SWS Item* **ECUC\_Xcp\_00150 :**  *Container Name* XcpEventChannel

*Name* XcpEventChannelConsistency

*Type* EcucEnumerationParamDef

scope: local

*Name* XcpEventChannelMaxDaqList

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*SWS Item* **ECUC\_Xcp\_00153 :** 

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Xcp\_00152 :**  *Name* XcpEventChannelNumber

*Description* Index number of the event channel.

*Parent Container* XcpEventChannel

*Parent Container* XcpEventChannel

*Multiplicity* 1

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Range* 0 .. 65534

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

slave.

*Description* Type of consistency used by event channel

58 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

*Multiplicity Pre-compile time* X All Variants

*Post-build time* --

*Link time* -- *Post-build time* --

*Description* The event channel time cycle indicates which sampling period is used to

process this event channel. A value of 0 means 'Not cyclic'.

*Scope / Dependency* scope: ECU

*Multiplicity* 1

*Multiplicity* 1

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: local

*SWS Item* **ECUC\_Xcp\_00174 :**  *Name* XcpEventChannelTimeUnit

*Type* EcucEnumerationParamDef

*Parent Container* XcpEventChannel

*Multiplicity* 0..1

*Post-Build Variant Multiplicity* false

*Post-Build Variant Value* false

*Range* 0 .. 255 *Default value* -- *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Xcp\_00154 :**  *Name* XcpEventChannelPriority *Parent Container* XcpEventChannel

*Type* EcucIntegerParamDef

*SWS Item* **ECUC\_Xcp\_00173 :** 

*Type* EcucIntegerParamDef

*Parent Container* XcpEventChannel

*Name* XcpEventChannelTimeCycle

*Description* Priority of the event channel

*Value Configuration Class Pre-compile time* X All Variants

*Value Configuration Class Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* This configuration parameter indicates the unit of the event channel time cycle.

TIMESTAMP\_UNIT\_100NS Unit is 100 nanosecond. TIMESTAMP\_UNIT\_100PS Unit is 100 picosecond. TIMESTAMP\_UNIT\_100US Unit is 100 microsecond. TIMESTAMP\_UNIT\_10MS Unit is 10 millisecond. TIMESTAMP\_UNIT\_10NS Unit is 10 nanosecond. TIMESTAMP\_UNIT\_10PS Unit is 10 picosecond. TIMESTAMP\_UNIT\_10US Unit is 10 microsecond. TIMESTAMP\_UNIT\_1MS Unit is 1 millisecond. TIMESTAMP\_UNIT\_1NS Unit is 1 nonasecond. TIMESTAMP\_UNIT\_1PS Unit is 1 picosecond. TIMESTAMP\_UNIT\_1S Unit is 1 second. TIMESTAMP\_UNIT\_1US Unit is 1 microsecond.

*Range* TIMESTAMP\_UNIT\_100MS Unit is 100 millisecond.

59 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

scope: local

this event channel.

*SWS Item* **ECUC\_Xcp\_00172 :**  *Name* XcpEventChannelType *Parent Container* XcpEventChannel

*Type* EcucEnumerationParamDef

scope: local

*Type* Reference to [ XcpDaqList ]

*Name* XcpEventChannelTriggeredDaqListRef

*SWS Item* **ECUC\_Xcp\_00151 :** 

*Parent Container* XcpEventChannel

*Multiplicity* 0..\*

*Multiplicity* false *Post-Build Variant Value* false

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Xcp\_00100 :** 

*Multiplicity Configuration* 

<span id="page-58-0"></span>*No Included Containers* 

**10.2.9 XcpPdu**

*Choice container Name* XcpPdu *Parent Container* XcpConfig

*Post-Build Variant* 

*Pre-compile time* X All Variants

*Description* This configuration parameter indicates what kind of DAQ list can be allocated to

*Range* DAQ only DAQ supported (default value).

*Pre-compile time* X All Variants

*Link time* -- *Post-build time* --

*Description* References all DAQ lists that are trigged by this event channel.

*Link time* -- *Post-build time* --

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X All Variants

*Pre-compile time* X All Variants

STIM only STIM supported

dependency: Dependent on the Parameter EventChannelTimeCycle. When this parameter is set to 0, the entire event channel time unit parameter shall be ignored.

DAQ\_STIM Both DAQ and STIM supported

(Simultaneously).

*Configuration* 

*Configuration* 

*Multiplicity* 1

*Default value* DAQ *Post-Build Variant Value* false

*Class* 

*Value* 

*Class* 

*Value* 

*Class* 

*Class* 

*Scope / Dependency* 

*Configuration* 

*Scope / Dependency* 

60 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

*Description* ID of the PDU that will be received via a Xcp\_<module>RxIndication.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Description* Contains PDU information. A PDU may be either a transmission PDU or a

XcpRxPduRef: EcucReferenceDef

> min = 0 max = 65535

+parameter

**Figure 10: Diagram XcpPdu**

+parameter

+reference

XcpRxPduId: EcucIntegerParamDef symbolicNameValue = true

+reference +destination

XcpTxPduRef: EcucReferenceDef

min = 0 max = 65535

XcpTxPduId: EcucIntegerParamDef symbolicNameValue = true

reception PDU.

XcpRxPdu 0..1 This container specifies received PDUs. XcpTxPdu 0..1 This container specifies transmission PDUs.

> XcpTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

> XcpRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+choice

+choice

*Container Name Multiplicity Scope / Dependency* 

*Container Choices* 

XcpConfig: EcucParamConfContainerDef

+container

+subContainer

Xcp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpPdu: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

<span id="page-59-0"></span>**10.2.10 XcpRxPdu**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Container Name* XcpRxPdu *Parent Container* XcpPdu

*Name* XcpRxPduId *Parent Container* XcpRxPdu

*Range* 0 .. 65535

*SWS Item* **ECUC\_Xcp\_00105 :** 

*SWS Item* **ECUC\_Xcp\_00106 :** 

*Description* This container specifies received PDUs.

AUTOSAR CP R19-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

61 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

*Post-build time* X VARIANT-POST-BUILD

*Description* The PDU identifier, which has to be used by the lower layer BSW module for TxConfirmations or TriggerTransmits.

*Type* EcucIntegerParamDef (Symbolic Name generated for this parameter)

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X All Variants

*Scope / Dependency* scope: ECU

*Name* XcpRxPduRef *Parent Container* XcpRxPdu

*Description* -- *Multiplicity* 1

*Post-Build Variant Value* true

**10.2.11 XcpTxPdu**

*Configuration Parameters* 

*Multiplicity* 1

*Default value* -- *Post-Build Variant Value* false

*Multiplicity* 1

*Post-Build Variant Value* true

*Container Name* XcpTxPdu *Parent Container* XcpPdu

*Name* XcpTxPduId *Parent Container* XcpTxPdu

*Range* 0 .. 65535

*Scope / Dependency* scope: ECU

*Name* XcpTxPduRef *Parent Container* XcpTxPdu

*SWS Item* **ECUC\_Xcp\_00104 :** 

*Type* Reference to [ Pdu ]

<span id="page-60-0"></span>*No Included Containers* 

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Xcp\_00107 :** 

*Type* Reference to [ Pdu ]

*SWS Item* **ECUC\_Xcp\_00101 :** 

*SWS Item* **ECUC\_Xcp\_00103 :** 

*Description* This container specifies transmission PDUs.

*Value Configuration Class Pre-compile time* X All Variants

*Description* Reference to the external PDU definition.

*Link time* -- *Post-build time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Post-build time* X VARIANT-POST-BUILD

62 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

*Scope / Dependency* scope: ECU

**10.2.12 XcpCommunicationChannel**

*Container Name* XcpCommunicationChannel

of XCP.

*Description* Optional reference to the XCP Rx PDU.

*Description* This container represents the configuration of the communication channel

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Post-build time* X VARIANT-POST-BUILD

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*Description* Reference to the ComM channel the PDUs belong to.

*Value Configuration Class Pre-compile time* X VARIANT-PRE-COMPILE *Link time* --

*SWS Item* **ECUC\_Xcp\_00183 :** 

*SWS Item* **ECUC\_Xcp\_00185 :**  *Name* XcpChannelRxPduRef *Parent Container* XcpCommunicationChannel

*Type* Reference to [ XcpRxPdu ]

*Parent Container* XcpConfig

*Configuration Parameters* 

*Multiplicity* 0..1

*Post-Build Variant Value* true

*Multiplicity* 1

*Multiplicity* 1

*No Included Containers* 

*Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

*Post-Build Variant Value* true

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Xcp\_00186 :**  *Name* XcpComMChannelRef *Parent Container* XcpCommunicationChannel

*Type* Reference to [ ComMChannel ]

*Scope / Dependency* scope: ECU

*SWS Item* **ECUC\_Xcp\_00184 :**  *Name* XcpChannelTxPduRef *Parent Container* XcpCommunicationChannel *Description* Reference to the XCP Tx PDU.

*Type* Reference to [ XcpTxPdu ]

<span id="page-61-0"></span>*No Included Containers* 

63 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

Xcp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpConfig: EcucParamConfContainerDef

+container

XcpCommunicationChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

XcpChannelTxPduRef: EcucReferenceDef

XcpComMChannelRef:

EcucReferenceDef ComMChannel:

+destination

+destination

+destination

**Figure 11: Diagram XcpCommunicationChannel**

XcpChannelRxPduRef: EcucReferenceDef upperMultiplicity = 1 lowerMultiplicity = 0

+reference

+reference

+reference

XcpTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpTxPduRef: EcucReferenceDef

+reference

XcpRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpRxPduRef: EcucReferenceDef

+reference

EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 256

AUTOSAR CP R19-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

64 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

<span id="page-63-0"></span>**10.3 Published Information**

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

65 of 65 Document ID 412: AUTOSAR\_SWS\_XCP - AUTOSAR confidential -

<span id="page-64-0"></span>**11 Not applicable requirements**

SRS\_BSW\_00341, SRS\_Xcp\_29008)

**[SWS\_Xcp\_00999]** ⌈ These requirements are not applicable to this specification. ⌋ (SRS\_BSW\_00171, SRS\_BSW\_00170, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00432, SRS\_BSW\_00336, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00335, SRS\_BSW\_00410, SRS\_BSW\_00314, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00377, SRS\_BSW\_00306, SRS\_BSW\_00309, SRS\_BSW\_00371, SRS\_BSW\_00360, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321,