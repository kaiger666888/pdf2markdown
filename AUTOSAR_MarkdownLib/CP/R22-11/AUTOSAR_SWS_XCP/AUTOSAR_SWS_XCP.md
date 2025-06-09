1 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Document Change History**

**Document Title** Specification of Module XCP

Editorial changes

No content changes

No content changes

Final to published

support CAN FD

Editorial changes

XcpChannel

Editorial changes

API functions

obsolete

Editorial changes

obsolete elements

sections'

Improve the structure of the 'error

Changed Document Status from

Update XCP on CAN version to

 Adapt XCP with CAN return types Add new configuration container

Harmonize descriptions of identical

Removal of unused artifacts and

Debugging support marked as

 Modifications in some parameters multiplicity of XcpDaqlist container

Update development errors

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2022-11-24 R22-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 412

2021-11-25 R21-11 AUTOSAR

2020-11-30 R20-11 AUTOSAR

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

`

2 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Document Change History**

 Editorial changes Minor corrections

Ref

purposes"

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

Changed the multiplicity of

Remove limitation "Flash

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

XcpEventChannelTriggeredDaqList

Programming for ECU development

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Administration

Administration

Administration

Administration

2014-10-31 4.2.1 AUTOSAR

2014-03-31 4.1.3 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

3 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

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

6 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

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

7 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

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

8 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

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

9 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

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

10 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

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

11 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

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

12 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

<span id="page-11-0"></span>**5.8 AUTOSAR Default Error Tracer**

hook of the Default Error Tracer.

**5.9.1 Code file structure**

SRS\_BSW\_00380)

<span id="page-11-2"></span><span id="page-11-1"></span>**5.9 File structure**

[**SWS\_Xcp\_00501**]

files named:

In order to be able to report default errors, the XCP has to have access to the error

⌈The code file structure shall not be defined within this specification completely. At this point it shall be pointed out that the code-file structure shall include the following

- Xcp\_PBcfg.c – for post build time configurable parameters. ⌋ (SRS\_BSW\_00419, SRS\_BSW\_00383, SRS\_BSW\_00346,

These files shall contain all link time and post-build time configurable parameters.

- Xcp.c – general source code file of the module XCP

- Xcp\_Cfg.c – for pre-compile time configurable parameters - Xcp\_Lcfg.c – for link time configurable parameters and

SWS\_Xcp\_00807

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_00803

SWS\_Xcp\_00102

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_00103, SWS\_Xcp\_00104, SWS\_Xcp\_00105

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

13 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

<span id="page-12-0"></span>**6 Requirements traceability**

interfaces

SRS\_BSW\_00003 All software modules shall provide version and identification information

SRS\_BSW\_00006 The source code of software modules above

SRS\_BSW\_00009 All Basic SW Modules shall be documented

SRS\_BSW\_00010 The memory consumption of all Basic SW

SRS\_BSW\_00101 The Basic Software Module shall be able to

SRS\_BSW\_00159 All modules of the AUTOSAR Basic Software

SRS\_BSW\_00161 The AUTOSAR Basic Software shall provide a

SRS\_BSW\_00162 The AUTOSAR Basic Software shall provide a hardware abstraction layer

SRS\_BSW\_00167 All AUTOSAR Basic Software Modules shall

enable plausibility checks

SRS\_BSW\_00168 SW components shall be tested by a function

SRS\_BSW\_00170 The AUTOSAR SW Components shall provide

SRS\_BSW\_00172 The scheduling strategy that is built inside the

SRS\_BSW\_00306 AUTOSAR Basic Software Modules shall be

SRS\_BSW\_00309 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00171 Optional functionality of a Basic-SW

initialization function

software layers

SRS\_BSW\_00164 The Implementation of interrupt service

SRS\_BSW\_00005 Modules of the \mu C Abstraction Layer

**Requirement Description Satisfied by**

(MCAL) may not have hard coded horizontal

the \mu C Abstraction Layer (MCAL) shall not

Modules shall be documented for a defined configuration for all supported platforms.

initialize variables and hardware in a separate

shall support a tool based configuration

microcontroller abstraction layer which provides a standardized interface to higher

routines shall be done by the Operating System, complex drivers or modules

provide configuration rules and constraints to

defined in a common API in the Basis-SW

information about their dependency from faults, signal qualities, driver demands

component that is not required in the ECU shall be configurable at pre-compile-time

Basic Software Modules shall be compatible

with the strategy used in the system

compiler and platform independent

indicate all global data with read-only purposes by explicitly assigning the const

be processor and compiler dependent.

according to a common standard.

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_00741

SWS\_Xcp\_00742

SWS\_Xcp\_00501

SWS\_Xcp\_00803

SWS\_Xcp\_00823

SWS\_Xcp\_00807

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_00807

14 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

keyword

routine

file

SRS\_BSW\_00314 All internal driver modules shall separate the

SRS\_BSW\_00318 Each AUTOSAR Basic Software Module file

SRS\_BSW\_00321 The version numbers of AUTOSAR Basic

according specific rules

SRS\_BSW\_00325 The runtime of interrupt service routines and

SRS\_BSW\_00328 All AUTOSAR Basic Software Modules shall avoid the duplication of code

SRS\_BSW\_00330 It shall be allowed to use macros instead of

runtime is critical

SRS\_BSW\_00331 All Basic Software Modules shall strictly

SRS\_BSW\_00341 Module documentation shall contains all needed informations

SRS\_BSW\_00345 BSW Modules shall support pre-compile

SRS\_BSW\_00346 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00347 A Naming seperation of different instances of BSW drivers shall be in place

SRS\_BSW\_00358 The return type of init() functions implemented

SRS\_BSW\_00360 AUTOSAR Basic Software Modules callback

SRS\_BSW\_00374 All Basic Software Modules shall provide a

SRS\_BSW\_00375 Basic Software Modules shall report wake-up

SRS\_BSW\_00373 The main processing function of each

SRS\_BSW\_00344 BSW Modules shall support link-time configuration

configuration

be void

reasons

SRS\_BSW\_00333 For each callback function it shall be specified

shall be kept short

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_Xcp\_NA\_00999

interrupt frame definition from the service

shall provide version numbers in the header

functions that are running in interrupt context

SRS\_BSW\_00327 Error values naming convention SWS\_Xcp\_00763

functions where source code is used and

separate error and status information

if it is called from interrupt context or not

provide at least a basic set of module files

by AUTOSAR Basic Software Modules shall

functions are allowed to have parameters

AUTOSAR Basic Software Module shall be named according the defined convention

readable module vendor identification

SRS\_BSW\_00335 Status values naming convention SWS\_Xcp\_NA\_00999 SRS\_BSW\_00336 Basic SW module shall be able to shutdown SWS\_Xcp\_NA\_00999

Software Modules shall be enumerated

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_00807

SWS\_Xcp\_00501

SWS\_Xcp\_00501

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_00742

SWS\_Xcp\_00803

SWS\_Xcp\_00807

SWS\_Xcp\_00807

SWS\_Xcp\_00803

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_00501

SWS\_Xcp\_00823

15 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

SRS\_BSW\_00377 A Basic Software Module can return a module

SRS\_BSW\_00379 All software modules shall provide a module

XML description file.

SRS\_BSW\_00380 Configuration parameters being stored in

SRS\_BSW\_00383 The Basic Software Module specifications

SRS\_BSW\_00401 Documentation of multiple instances of

SRS\_BSW\_00404 BSW Modules shall support post-build configuration

SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets

SRS\_BSW\_00407 Each BSW module shall provide a function to

module implementation

SRS\_BSW\_00411 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00413 An index-based accessing of the instances of BSW modules shall be done

SRS\_BSW\_00415 Interfaces which are provided exclusively for

dedicated header file

SRS\_BSW\_00416 The sequence of modules to be initialized shall be configurable

SRS\_BSW\_00417 Software which is not part of the SW-C shall

SRS\_BSW\_00419 If a pre-compile time configuration parameter

SRS\_BSW\_00423 BSW modules with AUTOSAR interfaces shall

SRS\_BSW\_00424 BSW module main processing functions shall

SRS\_BSW\_00425 The BSW module description template shall

not be allowed to enter a wait state

conditions of schedulable objects

into a separate c-file

operational.

Template

existence of the API

SRS\_BSW\_00414 Init functions shall have a pointer to a

identifier in the header file and in the module

memory shall be placed into separate c-files

shall specify which other configuration files from other modules they use at least in the

configuration parameters shall be available

SRS\_BSW\_00402 Each module shall provide version information SWS\_Xcp\_00807

read out the version information of a dedicated

apply a naming rule for enabling/disabling the

configuration structure as single parameter

report error events only after the Dem is fully

is implemented as const it should be placed

be describable with the means of the SW-C

provide means to model the defined trigger

SRS\_BSW\_00426 BSW Modules shall ensure data consistency SWS\_Xcp\_NA\_00999

one module shall be separated into a

SRS\_BSW\_00410 Compiler switches shall have defined values SWS\_Xcp\_NA\_00999

specific types

description

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_NA\_00999

SWS\_Xcp\_00823

SWS\_Xcp\_00701

SWS\_Xcp\_00712, SWS\_Xcp\_00714, SWS\_Xcp\_00720, SWS\_Xcp\_00734

SWS\_Xcp\_00702

SWS\_Xcp\_00703

SWS\_Xcp\_00853, SWS\_Xcp\_NA\_00999

SWS\_Xcp\_00705

SWS\_Xcp\_00707

SWS\_Xcp\_00710

SWS\_Xcp\_00706

SWS\_Xcp\_00709

SWS\_Xcp\_00761

SWS\_Xcp\_00766

SWS\_Xcp\_00803

16 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

of data which is shared between BSW

documented in the BSW module description

processing function(s) has to be executed in a

processing functions for read/receive and

be called from task bodies provided by the

above the bus interfaces / Socket Adaptor

data transmit- and receive APIs of the Bus

SRS\_Xcp\_29005 XCP on CAN shall be supported SWS\_Xcp\_00713 SRS\_Xcp\_29006 XCP on FlexRay shall be supported SWS\_Xcp\_00719 SRS\_Xcp\_29007 XCP on Ethernet shall be supported SWS\_Xcp\_00733

elements defined in each ODT of the DAQ-list

request before having received the response

use of Synchronous Data Acquisition and Synchronous Data Stimulation simultaneously

modules

template

SRS\_BSW\_00427 ISR functions shall be defined and

SRS\_BSW\_00428 A BSW module shall state if its main

SRS\_BSW\_00432 Modules should have separate main

BSW Scheduler

Interfaces

used

specific order or sequence

write/transmit data path

SRS\_BSW\_00433 Main processing functions are only allowed to

SRS\_Xcp\_29001 The AUTOSAR XCP module shall be located

SRS\_Xcp\_29002 The AUTOSAR XCP shall make use of the

SRS\_Xcp\_29003 The AUTOSAR XCP messages shall be

SRS\_Xcp\_29004 The XCP Specification Version 1.1 shall be

SRS\_Xcp\_29008 The code generator of the XCP Module shall

SRS\_Xcp\_29009 The slave shall transfer the contents of the

SRS\_Xcp\_29010 Synchronous Data Stimulation shall be the

SRS\_Xcp\_29012 The XCP master shall already send the next

on the previous request

SRS\_Xcp\_29014 It shall be possible to transmit a timestamp within the XCP packet

SRS\_Xcp\_29015 It shall be possible to bypass data by making

SRS\_Xcp\_29016 The feature "Seed&Key" shall be used for protection handling purpose

SRS\_Xcp\_29017 The AUTOSAR XCP module shall implement an interface for initialization.

SRS\_Xcp\_29013 It shall be possible to configure the DAQ Lists

to the master

Acquisition

dynamically

generate the A2L IF\_DATA section

inverse mode of Synchronous Data

identified by unique PDU-IDs

SWS\_Xcp\_00854

SWS\_Xcp\_00855, SWS\_Xcp\_00856

17 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

SRS\_Xcp\_29018 Page switching shall be supported SWS\_Xcp\_00852

transfer (RESUME mode) shall be supported

SRS\_Xcp\_29019 DAQ configuration storing with power-up data

SRS\_Xcp\_29020 Flash Programming for ECU development

purposes

18 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

<span id="page-17-0"></span>**7 Functional specification**

XCP Protocol

XCPonFr

XCPonEth

XCPonCan

above the Socket Adaptor.⌋(SRS\_Xcp\_29001)

OS SoAd

environment.

[SWS\_Xcp\_00701]⌈

[SWS\_Xcp\_00702]⌈

(SRS\_Xcp\_29003)

[SWS\_Xcp\_00703]⌈

supported.⌋(SRS\_Xcp\_29004)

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

19 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

The AUTOSAR XCP Module shall support the basic feature "Synchronous data

The AUTOSAR XCP Module shall support the feature "Dynamic DAQ Configuration".

acquisition (measurement) ". Please refer to [\[13\]](#page-7-4)⌋(SRS\_Xcp\_29009)

[SWS\_Xcp\_00705]⌈

[SWS\_Xcp\_00706]⌈

according to [\[13\]](#page-7-4)⌋(SRS\_Xcp\_29013)

20 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

⌈The AUTOSAR XCP Module shall support the basic feature "Synchronous data

The AUTOSAR XCP Module shall support the basic feature "Online memory

The AUTOSAR XCP Module shall support the feature "Timestamped Data Transfer",

The AUTOSAR XCP Module shall support the feature "Block communication mode",

The AUTOSAR XCP Module shall support the feature "Bypassing", according to [\[13\]](#page-7-4)⌋

The AUTOSAR XCP Module shall support the feature "Seed & Key" according to [\[13\]](#page-7-4)

For sending and receiving of calibration data, the sending and receiving APIs specified within the AUTOSAR BSW Bus Interfaces (FlexRay Interface, CAN Interface, TCP/IP Socket Adaptor) shall be used. Please refer to chapter 7.1, 7.2

[SWS\_Xcp\_00852]⌈The AUTOSAR XCP Module shall support the feature "Page

[SWS\_Xcp\_00853]⌈The code generator of the XCP Module shall generate the A2L

[SWS\_Xcp\_00854]⌈The AUTOSAR XCP Module shall support the feature "Power-Up

IF\_DATA section, based on the configuration of XCP⌋(SRS\_Xcp\_29008)

data transfer (RESUME MODE)", according to [13]⌋(SRS\_Xcp\_29019)

[SWS\_Xcp\_00707]

[SWS\_Xcp\_00708]⌈

[SWS\_Xcp\_00709]⌈

[SWS\_Xcp\_00768]⌈

[SWS\_Xcp\_00711]⌈

according to [\[13\]](#page-7-4)⌋()

[SWS\_Xcp\_00761]⌈

(SRS\_Xcp\_29015)

[SWS\_Xcp\_00766]⌈

⌋(SRS\_Xcp\_29016)

[SWS\_Xcp\_00712]⌈

and 7.3.⌋(SRS\_Xcp\_29002)

switching", according to [13]⌋(SRS\_Xcp\_29018)

according to [\[13\]](#page-7-4)⌋(SRS\_Xcp\_29014)

stimulation" according to [\[13\]](#page-7-4)⌋(SRS\_Xcp\_29010)

calibration (read / write access) ", according to [\[13\]](#page-7-4)⌋()

The ECU local time shall be derived from the AUTOSAR OS.⌋()

21 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

[SWS\_Xcp\_00855] ⌈ The AUTOSAR XCP Module shall support the flash

[SWS\_Xcp\_00856] ⌈ Indication the end of a programming sequence is supported using the optional command "PROGRAM\_RESET", where the slave will go to

[SWS\_Xcp\_00859]⌈ The XCP module shall wait for the Xcp\_<Lo>TxConfirmation

(positive or negative) after each call to <Lo>\_Transmit to avoid overwriting previously

The AUTOSAR XCP Module shall support the CAN communications bus according

⌈XCP data sent and received via CAN, the PDUs have to be transmitted and received using the transmitting and receive APIs provided by the AUTOSAR CAN

For sending and receiving XCP data via CAN, at least two different CAN identifiers

Performance information shall be exchanged between the XCP master and XCP

The XCP Module shall support the GET\_SLAVE\_ID command according to [\[14\]](#page-8-1)⌋()

disconnected state but without forcing a device reset ⌋(SRS\_Xcp\_29020)

programming (PGM) according to [13]⌋( SRS\_Xcp\_29020)

transmitted data ⌋()

<span id="page-20-0"></span>**7.1 XCP on CAN**

to [\[14\]](#page-8-1)⌋(SRS\_Xcp\_29005)

Interface, according to [\[8\]](#page-7-5)⌋(SRS\_Xcp\_29002)

have to be configured to be used by XCP.⌋()

slave using the parameters according to [\[14\]](#page-8-1)⌋()

[SWS\_Xcp\_00713]⌈

[SWS\_Xcp\_00714]

[SWS\_Xcp\_00715]⌈

[SWS\_Xcp\_00716]⌈

[SWS\_Xcp\_00718]⌈

[SWS\_Xcp\_00719]⌈

<span id="page-20-1"></span>**7.2 XCP on FlexRay**

22 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

The XCP master gets the information about the XCP dedicated FlexRay

Communication Controller buffers from the ASAM MCD 2MC description file. ⌋()

The AUTOSAR XCP Module shall support the FlexRay communications bus

XCP data sent and received via FlexRay, the PDUs have to be transmitted and received using the transmit and receive APIs provided by the AUTOSAR FlexRay

All XCP on FlexRay LPDUs always are event driven. Please refer to Chapter 1.1.2

The hardware buffers (of the FlexRay Communication Controller) XCP uses for data

The usage of FlexRay Communication Controller's hardware buffers shall be

The FlexRay PDU length used by the AUTOSAR XCP module shall be set using the

LPDU\_IDs which shall be routed to the AUTOSAR XCP module (using the

The ASAM MCD 2MC description file (i.e. A2L file) describes to which extent the XCP-dedicated buffers of a specific slave can be configured for XCP communication.

AUTOSAR Bus Interface) have to be defined by the system designer. ⌋()

transmission and reception are assigned exclusively to the XCP module.⌋()

This restriction prevents disturbances of ongoing FlexRay communication.

configured by the corresponding parameters according to [\[16\]](#page-8-2)⌋()

corresponding parameters according to [\[16\]](#page-8-2)⌋()

according to [\[16\]](#page-8-2)⌋(SRS\_Xcp\_29006)

Interface according to [\[7\].](#page-7-6)⌋(SRS\_Xcp\_29002)

[SWS\_Xcp\_00720]⌈

[SWS\_Xcp\_00721]⌈

[SWS\_Xcp\_00722]⌈

[SWS\_Xcp\_00723]⌈

[SWS\_Xcp\_00724]⌈

[SWS\_Xcp\_00725]⌈

[SWS\_Xcp\_00726]⌈

[SWS\_Xcp\_00728]⌈

[SWS\_Xcp\_00729]⌈

⌋()

**Note:**

"FlexRay Frame Type" of [\[16\]](#page-8-2)⌋()

23 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

Limitations due to the usage of multiple XCP slaves on the FlexRay communications bus shall be taken into consideration by the system designer. Please refer to [\[16\].](#page-8-2)⌋()

Depending upon the requirements on sequencing correctness, alignment and net data throughput, different header types are possible. Please refer to Chapter 1.4.1

⌈For XCP on FlexRay, the Tail consists of a Control Field containing optional FILL

The AUTOSAR XCP module shall be able to pack multiple XCP messages into one

[SWS\_Xcp\_00730]⌈

"Header" of [\[16\]](#page-8-2)⌋()

[SWS\_Xcp\_00731]

[SWS\_Xcp\_00732]⌈

bytes according to [\[16\].](#page-8-2)⌋()

FlexRay Frame according to [\[16\].](#page-8-2)⌋()

24 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

The AUTOSAR XCP Module shall support the Ethernet communications bus

XCP data sent and received via Ethernet, the PDUs have to be transmitted and received using the transmitting and receive APIs provided by the AUTOSAR Socket

The AUTOSAR XCP slave connected by Ethernet and TCP/IP or UDP/IP is

If the socket is closed while in XCP connected state, the slave device will perform an

The header and tail of an XCP on Ethernet message have to be set according to [\[15\]](#page-8-3)

The upper performance limit depends on the protocol stack of the host system. The

The AUTOSAR XCP Module shall support the feature "Interleaved communication

corresponding parameters defined according to [\[15\]](#page-8-3) have to be set.⌋()

mode", according to according to [\[13\]](#page-7-4)⌋(SRS\_Xcp\_29012)

The AUTOSAR XCP slave only accepts one connection at the time. ⌋()

XCP disconnect, which means that all data acquisition will be stopped.⌋()

<span id="page-23-0"></span>**7.3 XCP on Ethernet**

according to [\[15\]](#page-8-3)⌋(SRS\_Xcp\_29007)

Adaptor according to [\[9\].](#page-7-7)⌋(SRS\_Xcp\_29002)

addressed by its IP Address and Port number.⌋()

The addressing scheme is defined according to [\[15\]](#page-8-3)⌋()

[SWS\_Xcp\_00733]⌈

[SWS\_Xcp\_00734]⌈

[SWS\_Xcp\_00735]⌈

[SWS\_Xcp\_00736]⌈

[SWS\_Xcp\_00737]⌈

[SWS\_Xcp\_00738]⌈

[SWS\_Xcp\_00739]⌈

[SWS\_Xcp\_00740]⌈

[SWS\_Xcp\_00710]⌈

.

⌋()

25 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

Link-time and post-build-time configuration data shall be implemented as read-only data structures. Link-time configuration data shall be immediately referenced by the implementation, the start-address of post-build-time configuration data shall be

⌈ The XCP module shall support pre-compile time, link-time and post-build-time

⌈The error values and EventIds are named in capital letters according to the scheme

*Type of error Related error code Error value*

Module not initialized XCP\_E\_UNINIT 0x02

API call with wrong PDU ID CP\_E\_INVALID\_PDUID 0x03

Initialization of XCP failed XCP\_E\_INIT\_FAILED 0x04

Null pointer has been passed as an argument XCP\_E\_PARAM\_POINTER 0x12

XCP\_E\_<NAME>, where NAME describes the error/EventId and may consist of

<span id="page-24-2"></span>several words separated by underscores.⌋(SRS\_BSW\_00327)

<span id="page-24-0"></span>**7.4 General Requirements**

passed during module initialization⌋(SRS\_BSW\_00344)

configuration.⌋(SRS\_BSW\_00404, SRS\_BSW\_00345)

[SWS\_Xcp\_00741]⌈

[SWS\_Xcp\_00742]

<span id="page-24-1"></span>**7.5 Error classification**

**7.5.1 Development Errors**

**7.5.2 Runtime Errors**

There are no runtime errors.

[**SWS\_Xcp\_00763**]

**[SWS\_Xcp\_00857]**⌈

<span id="page-24-3"></span>⌋()

26 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**7.5.3 Transient Faults**

**7.5.4 Production Errors**

**7.5.5 Extended Production Errors**

For details refer to the chapter 5.1.8 "Version Check" in *SWS\_BSWGeneral.*

<span id="page-25-3"></span>There are no extended production errors.

<span id="page-25-2"></span>There are no production errors.

**7.6 Version checking**

<span id="page-25-1"></span><span id="page-25-0"></span>There are no transient faults.

27 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

*Description* This is the type of the data structure containing the initialization data for XCP.

*Comment* The content of the initialization data structure is implementation specific

<span id="page-26-0"></span>**8 API specification**

<span id="page-26-1"></span>**8.1 Imported types** 

**[SWS\_Xcp\_00801]**⌈

ComStack\_Types

Os

Std

<span id="page-26-2"></span>⌋()

<span id="page-26-3"></span>**8.2 Type definitions**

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

28 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

XCP\_TX\_OFF 0x00 Transmission Disabled

XCP\_TX\_ON 0x01 Transmission Enabled

*Description* Handles the enabling and disabling of the transmission mode

*Available via* Xcp.h

**[SWS\_Xcp\_00846]**⌈

*Kind* Enumeration

*Available via* Xcp.h

**8.2.2 Xcp\_Transmission Mode Type**

*Name* Xcp\_TransmissionModeType

<span id="page-27-0"></span>⌋()

*Range*

⌋()

29 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

Std\_VersionInfoType\* versioninfo

<span id="page-28-0"></span>**8.3 Function definitions**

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

<span id="page-28-1"></span>This is a list of functions provided for upper layer modules.

void Xcp\_Init (

const Xcp\_ConfigType\* Xcp\_ConfigPtr

*Description* This service initializes interfaces and variables of the AUTOSAR XCP layer.

⌋(SRS\_BSW\_00405, SRS\_BSW\_00101, SRS\_BSW\_00358, SRS\_BSW\_00414,

<span id="page-28-2"></span>address to enable subsequent API calls to access the configuration⌋()

void Xcp\_GetVersionInfo (

[**SWS\_Xcp\_00802**] ⌈The function Xcp\_Init shall internally store the configuration

*Parameters (in)* Xcp\_ConfigPtr Pointer to a selected configuration structure

30 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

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

**[SWS\_Xcp\_00844]**⌈

*Service ID [hex]* 0x05

*(inout)* None

*(out)* None

*Return value* None

*Parameters (in)*

*Parameters* 

*Parameters* 

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

<span id="page-29-0"></span>and return.⌋()

*Syntax*

*Return value* void --

*Description* Returns the version information of this module.

SRS\_BSW\_00379, SRS\_BSW\_00003, SRS\_BSW\_00318)

void Xcp\_SetTransmissionMode ( NetworkHandleType Channel, Xcp\_TransmissionModeType Mode

**8.3.3 Xcp\_SetTransmissionMode**

*Service Name* Xcp\_SetTransmissionMode

)

31 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

The XCP module shall provide this service only if XCP\_SUPPRESS\_TX\_SUPPORT

If Xcp\_SetTransmissionMode(Channel, Mode) is called and parameter Mode equals XCP\_TX\_OFF, all TxPDUs which are assigned to Channel shall not be

Note: It could be derived from <Bus>If configuration and the global PDU parameter,

If Xcp\_SetTransmissionMode(Channel, Mode) is called and parameter Mode equals XCP\_TX\_ON, all TxPDUs which are assigned to Channel shall be able to be

to which specific communication channel the PDU is assigned to.

*Available via* Xcp.h

[SWS\_Xcp\_00848] ⌈

[SWS\_Xcp\_00849]⌈

[SWS\_Xcp\_00850] ⌈

transmitted. ⌋()

transmitted. ⌋()

(see [ECUC\\_Xcp\\_00169](#page-50-0)) equals TRUE.⌋()

⌋()

32 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

The callback function Xcp\_<Lo>RxIndication shall inform the DET, if development error detection is enabled (**XCP\_DEV\_ERROR\_DETECT** is set to TRUE) and if

*Description* Indication of a received PDU from a lower layer communication interface module.

The callback function Xcp\_<Lo>RxIndication is called by the Bus Interfaces,

Ethernet Socket Adaptor or CDD and is implemented by the Xcp module.

function call has failed because of the following reasons:

<span id="page-31-0"></span>**8.4 Call-back notifications**

**8.4.1 Xcp\_<Lo>RxIndication**

*Service Name* Xcp\_<Lo>RxIndication

)

RxPdu

Pdu InfoPtr

<span id="page-31-1"></span>This is a list of functions provided for other modules. ⌋()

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

33 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

If development error detection for the XCP module is enabled: if the function Xcp\_<Lo>TxConfirmation is called before the XCP was initialized successfully,

The callback function Xcp\_<Lo>TxConfirmation is called by the Bus Interfaces,

Ethernet Socket Adaptor or CDD and is implemented by the Xcp module.

*Description* The lower layer communication interface module confirms the transmission of a

Xcp was not initialized (XCP\_E\_UNINIT)

<span id="page-32-0"></span>environment in an interrupt context.

**[SWS\_Xcp\_00814]**⌈

*Service ID [hex]* 0x40

*(inout)* None

*(out)* None

*Return value* None

*Available via* Xcp.h

[**SWS\_Xcp\_00840**] ⌈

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

Invalid PDUID (XCP\_E\_INVALID\_PDUID)⌋()

PduInfoPtr equals NULL\_PTR (XCP\_E\_PARAM\_POINTER)

void Xcp\_<Lo>TxConfirmation (

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

PDU failed.

PDU, or the failure to transmit a PDU.

TxPduId ID of the PDU that has been transmitted.

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of the

PduIdType TxPduId, Std\_ReturnType result

The function Xcp\_<Lo>RxIndication shall be called by the Xcp module's

34 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

the function Xcp\_<Lo>TxConfirmation shall raise the development error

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

XCP\_E\_UNINIT and return.⌋()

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

[**SWS\_Xcp\_00841**] ⌈

**[SWS\_Xcp\_00835]**⌈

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

*[hex]* 0x41

<span id="page-33-0"></span>⌋()

35 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

The callback function Xcp\_<Lo>TriggerTransmit is called by the Bus Interfaces,

If development error detection for the XCP module is enabled: if the function Xcp\_<Lo>TriggerTransmit is called before the XCP was initialized successfully, the function Xcp\_<Lo>TriggerTransmit shall raise the development error

The call context is either on interrupt level (interrupt mode) or on task level

The functions are called directly by Basic Software Scheduler. The following functions shall have no return value and no parameter. All functions shall be non

void Xcp\_MainFunction (

void

)

*Description* Scheduled function of the XCP module

⌋(SRS\_BSW\_00424, SRS\_BSW\_00433, SRS\_BSW\_00373)

In this chapter, all interfaces required from other modules are listed.

The XCP Main Function shall be called cyclically.⌋()

Ethernet Socket Adaptor or CDD and is implemented by the Xcp module.

[**SWS\_Xcp\_00842**] ⌈

[**SWS\_Xcp\_00843**] ⌈

<span id="page-34-1"></span>reentrant.

*Syntax*

**[SWS\_Xcp\_00823]**⌈

[**SWS\_Xcp\_00824**] ⌈

XCP\_E\_UNINIT and return E\_NOT\_OK.⌋()

Caveats of Xcp\_<Lo>TriggerTransmit:

**8.5 Scheduled functions**

**8.5.1 Xcp\_MainFunction**

*Service ID [hex]* 0x04

<span id="page-34-2"></span>**8.6 Expected Interfaces**

*Available via* SchM\_Xcp.h

*Service Name* Xcp\_MainFunction

<span id="page-34-0"></span>The Xcp module is initialized correctly.⌋()

36 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

The XCP module offers configurable interfaces to be used by Complex Driver(s).

In this chapter, all interfaces are listed where the target function could be configured. The target function is usually a call-back function. The names of these kind of

**8.6.1 Mandatory Interfaces** 

*API Function Header File Description*

<span id="page-35-0"></span>**[SWS\_Xcp\_91001]**⌈

**[SWS\_Xcp\_00832]**⌈

<span id="page-35-1"></span>⌋()

*API Function*

CanIf\_-

Det\_Report-

FrIf\_Disable-

FrIf\_- ReconfigL-Pdu

FrIf\_-

GetCounter-Value Os.h

GetElapsed-

SoAd\_If-

<span id="page-35-2"></span>⌋()

There are no mandatory interfaces.

**8.6.2 Optional Interfaces**

*File Description*

Transmit CanIf.h Requests transmission of a PDU.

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

hardware resource of an LPdu for transmission/reception.

FrIf.h Calls the FlexRay Driver's API Fr\_ReconfigLPdu. The enum value "FR\_

This service reads the current count value of a counter (returning either the hardware timer ticks if counter is driven by hardware or the software

*Header* 

Fr\_TransmitTxLSdu()

Fr\_TransmitTxLPdu(Std\_ReturnType, uint8,

uint16, const uint8\*, uint8, Fr\_SlotAssignmentType\*\*)

**Figure 2: Xcp On FlexRay Transmit**

37 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

<span id="page-36-0"></span>**9 Sequence diagrams**

**9.1.1 Xcp on FlexRay Transmit** 

Copy PDU to location \*FrSduPtr()

Xcp\_FrIfTriggerTransmit()

<span id="page-36-3"></span>**9.1.2 Xcp on FlexRay Receive Indication**

FrIf\_Transmit(Std\_ReturnType, PduIdType,

FrIf\_Transmit()

Xcp\_FrIfTriggerTransmit(PduIdType, uint8\*\*)

const PduInfoType \*)

XcpOnFr: Xcp FrIf: FrIf Fr: Fr

<span id="page-36-2"></span><span id="page-36-1"></span>**9.1 XCP on FlexRay**

38 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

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

<span id="page-37-1"></span><span id="page-37-0"></span>**9.2 XCP on CAN**

**9.2.1 Xcp on CAN Transmit**

const PduInfoType\*)

CanIf\_Transmit(Std\_ReturnType, PduIdType,

CanIf\_Transmit()

CanIf\_TxConfirmation(PduIdType)

CanIf\_TxConfirmation()

CanIf\_RxIndication(const Can\_HwType\*, const PduInfoType\*)

CanIf\_RxIndication()

39 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

<span id="page-38-0"></span>**9.2.2 Xcp on CAN Transmit Confirmation**

Xcp\_CanIfTxConfirmation()

<span id="page-38-1"></span>**9.2.3 Xcp on CAN Receive Indication**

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

40 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Figure 7: Xcp on Ethernet Receive Indication**

<span id="page-39-1"></span><span id="page-39-0"></span>**9.3 XCP on Ethernet**

**9.3.1 Xcp on Ethernet Receive Indication**

XCPonEth: Xcp SoAd: SoAd

Xcp\_SoAdIfRxIndication()

41 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

<span id="page-40-0"></span>**10 Configuration specification**

**10.1 How to read this chapter**

comprehension.

*SWS\_BSWGeneral.*

[**SWS\_Xcp\_00102**] ⌈

[**SWS\_XCP\_00103**] ⌈

[**SWS\_Xcp\_00104**] ⌈

[**SWS\_Xcp\_00105**] ⌈

(SRS\_BSW\_00167)

configuration time.⌋(SRS\_BSW\_00167)

XCP.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter 10.1 describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We intend to leave Chapter 10.1 in the specification to guarantee

Chapter 10.2 specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

The following chapters summarize all configuration parameters. The detailed

The listed configuration items can be derived from a network description database, which is based on the EcuConfigurationTemplate. The configuration tool shall extract

The configuration tool must check the consistency of the configuration at

Configuration rules and constraints for plausibility checks shall be performed during

These dependencies between FlexRay Interface and FlexRay Driver configuration must be provided at configuration time by the configuration tools. ⌋

<span id="page-40-1"></span>Chapter 10.3 specifies published information of the module XCP.

<span id="page-40-2"></span>**10.2 Containers and configuration parameters**

all information to configure the XCP.⌋(SRS\_BSW\_00159)

configuration time, wherever possible.⌋(SRS\_BSW\_00167)

meanings of the parameters describe Chapters [7](#page-17-0) and Chapter [8.](#page-26-0)

42 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Range** DAQ\_DYNAMIC If DAQ\_DYNAMIC is selected, the

Sets the DAQ\_CONFIG\_TYPE bit within the DAQ\_PROPERTIES parameter to "static" or to "dynamic". If DAQ\_STATIC is selected, the DAQ\_CONFIG\_TYPE bit is set to "0". If DAQ\_DYNAMIC is selected, the DAQ\_CONFIG\_TYPE bit is

<span id="page-41-0"></span>**10.2.1 Xcp**

**Included Containers**

XcpConfig 1

XcpGeneral 1

<span id="page-41-1"></span>**10.2.2 XcpGeneral**

**Container Name** XcpGeneral

**Parent Container** Xcp

**Configuration Parameters**

**Parent** 

**Description**

**Multiplicity** 1

**SWS Item** [ECUC\_Xcp\_00001]

**SWS Item** [ECUC\_Xcp\_00164]

**Parameter Name** XcpDaqConfigType

set to "1".

**Type** EcucEnumerationParamDef

**Container** XcpGeneral

**Container** 

**SWS Item** [ECUC\_Xcp\_00182]

**Name Multiplicity Scope / Dependency**

**Description** Configuration of the XCP module

XCP.

**Supported Config Variants** VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

This container contains the configuration parameters and sub

This container contains the general configuration parameters of the

containers of the AUTOSAR Xcp module.

**Description** This container contains the general configuration parameters of the XCP.

**Module Name** Xcp

**Post-Build Variant Support** true

DAQ\_CONFIG\_TYPE bit is set to '1'

DAQ\_CONFIG\_TYPE bit is set to '0'

DAQ\_STATIC If DAQ\_STATIC is selected, the

dependency: If DAQ\_CONFIG\_TYPE = dynamic, MAX\_DAQ equals MIN\_

**Pre-compile time** X VARIANT-PRE-COMPILE

dependency: This parameter is available only if XcpDaqConfigType is set

Switches the development error detection and notification on or off.

true: detection and notification is enabled.

false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Indicates the number of DAQ lists for dynamic configuration.

**Link time** --

**Post-build time** --

to "1" i.e DAQ\_DYNAMIC

scope: ECU

**SWS Item** [ECUC\_Xcp\_00003]

**Parameter Name** XcpDevErrorDetect

**Parent Container** XcpGeneral

scope: ECU

**SWS Item** [ECUC\_Xcp\_00012]

**Type** EcucIntegerParamDef

**Parameter Name** XcpDaqCount

**Parent Container** XcpGeneral

**Range** 0 .. 65535

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Scope / Dependency**

**Description**

**Class**

DAQ+DAQ\_COUNT.

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope / Dependency**

**Variant Value** false

43 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

Type of Identification Field the slave will use when transferring DAQ Packets to the master. The master has to use the same Type of Identification Field when

ABSOLUTE Absolute ODT number

Relative ODT number, absolute DAQ list number

(BYTE)

**Link time** --

**Post-build time** --

44 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

transferring STIM Packets to the slave.

**Multiplicity** 1

**Default value** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Xcp\_00181]

**Type** EcucBooleanParamDef

**Parent Container** XcpGeneral

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** XcpIdentificationFieldType

**Type** EcucEnumerationParamDef

RELATIVE\_BYTE

**SWS Item** [ECUC\_Xcp\_00170]

**Parent Container** XcpGeneral

**Description**

**Range**

**Multiplicity** 1

**Parameter Name** XcpFlashProgrammingEnabled

**Description** Enabling of XCP Flash programming functionality

**Value Configuration Class**

**Type** EcucBooleanParamDef

Relative ODT number, absolute DAQ list number

Relative ODT number, absolute DAQ list number

(WORD, aligned).

(WORD)

45 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Description** MAX\_CTO shows the maximum length of a CTO packet in bytes.

RELATIVE\_WORD

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Variant Value** false

**Dependency** scope: local

**Parent Container** XcpGeneral

**Multiplicity** 1

**Default value** --

**Value** false

**Dependency** scope: local

**Multiplicity** 1

**SWS Item** [ECUC\_Xcp\_00004]

**Parameter Name** XcpMaxCto

**Parent Container** XcpGeneral

**Post-Build Variant** 

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Range** ]0 .. INF[

**SWS Item** [ECUC\_Xcp\_00014]

**Type** EcucFloatParamDef

**Parameter Name** XcpMainFunctionPeriod

RELATIVE\_WORD\_ALIGNED

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** The XCP does not require this information but the BSW scheduler, which

invokes the main function, needs it in order to plan its tasks.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** MAX\_DTO shows the maximum length of a DTO packet in bytes.

46 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Type** EcucIntegerParamDef

**Range** 8 .. 255

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** XcpMaxDto

**Parent Container** XcpGeneral

**Range** 8 .. 65535

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Xcp\_00011]

**Parent Container** XcpGeneral

**Range** 0 .. 65535

**Description** --

**Multiplicity** 1

**Default value** --

**Post-Build Variant Value** false

**Parameter Name** XcpMaxEventChannel

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**SWS Item** [ECUC\_Xcp\_00005]

**Type** EcucIntegerParamDef

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Description** Indicates the number of predefined, read only DAQ lists on the XCP

**Link time** --

**Post-build time** --

**Description** This parameter indicates the amount of ODTs of a DAQ list using dynamic

DAQ list configuration.

47 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Link time** --

**Pre-compile time** X All Variants

**Value Configuration Class**

**Scope / Dependency** scope: ECU

slave.

**SWS Item** [ECUC\_Xcp\_00013]

**Type** EcucIntegerParamDef

**Parameter Name** XcpMinDaq

**Parent Container** XcpGeneral

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Parameter Name** XcpOdtCount

**Parent Container** XcpGeneral

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Range** 0 .. 252

**SWS Item** [ECUC\_Xcp\_00054]

**Type** EcucIntegerParamDef

**Range** 0 .. 255

48 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Value Configuration Pre-compile time** X All Variants

**Description** Indicates the size of an element described by an ODT entry to the DaqList

**Post-build time** --

**Description** Indicates the amount of entries into an ODT using dynamic DAQ list

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

dependency: This parameter is available only if XcpDaqConfigType is set

dependency: This parameter is available only if XcpDaqConfigType is set

scope: ECU

configuration.

scope: ECU

to "1" i.e DAQ\_DYNAMIC

Type for a DAQ.

**SWS Item** [ECUC\_Xcp\_00059]

**Parameter Name** XcpOdtEntriesCount

**Type** EcucIntegerParamDef

**SWS Item** [ECUC\_Xcp\_00177]

**Parameter Name** XcpOdtEntrySizeDaq

**Type** EcucIntegerParamDef

**Parent Container** XcpGeneral

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Range** 0 .. 255

**Parent Container** XcpGeneral

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Scope / Dependency**

**Class**

**Range** 0 .. 255

to "1" i.e DAQ\_DYNAMIC

**Scope / Dependency**

49 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Class Link time** --

Type for a stim.

**SWS Item** [ECUC\_Xcp\_00006]

**Parameter Name** XcpOnCanEnabled

**Type** EcucBooleanParamDef

**Description** Enabling of XCPonCAN functionality

**Parent Container** XcpGeneral

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Scope / Dependency** scope: ECU

**Parent Container** XcpGeneral

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: ECU

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Range** 0 .. 255

**SWS Item** [ECUC\_Xcp\_00178]

**Parameter Name** XcpOdtEntrySizeStim

**Type** EcucIntegerParamDef

**Post-build time** --

**Description** Indicates the size of an element described by an ODT entry to the DaqList

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

50 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**SWS Item** [ECUC\_Xcp\_00009]

**Parameter Name** XcpOnCddEnabled

**Type** EcucBooleanParamDef

**Description** Enabling of XCPonCdd functionality

**Parent Container** XcpGeneral

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** XcpGeneral

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** XcpGeneral

**Multiplicity** 1

**SWS Item** [ECUC\_Xcp\_00007]

**Parameter Name** XcpOnFlexRayEnabled

**Type** EcucBooleanParamDef

**Description** Enabling of XCPonFlexRay functionality

**SWS Item** [ECUC\_Xcp\_00008]

**Parameter Name** XcpOnEthernetEnabled

**Type** EcucBooleanParamDef

**Description** Enabling of XCPonEthernet functionality

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** This parameter enables and disables the support for Prescaler support.

**Link time** --

**Post-build time** --

Suppressing of TxPDUs not supported

**Value Pre-compile time** X All Variants

**Pre-compile time** X All Variants

Switches the support of suppressing transmission of PDUs per communication

channel on or off. TRUE: Suppressing of TxPDUs supported FALSE:

<span id="page-50-0"></span>True is Enabled, False is disabled

51 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Xcp\_00169]

**Parent Container** XcpGeneral

**Multiplicity** 1

**Default value** --

**Value** false

**Scope / Dependency** scope: local

**Parent Container** XcpGeneral

**SWS Item** [ECUC\_Xcp\_00176]

**Parameter Name** XcpSuppressTxSupport

**Type** EcucBooleanParamDef

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Description**

**Post-Build** 

**Multiplicity** 1

**Default value** --

**Variant Value** false

**Parameter Name** XcpPrescalerSupported

**Type** EcucBooleanParamDef

52 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Description** This parameter indicates the number of bytes used for the timestamp field. In

case No\_TIME\_STAMP is selected the timestamp field is not available.

FOUR\_BYTE timestamp field has the size of four

ONE\_BYTE timestamp field has the size of one

TWO\_BYTE timestamp field has the size of two

NO\_TIME\_STAMP timestamp field is not available.

byte.

byte.

**Configuration** 

**Dependency** scope: local

**Parent Container** XcpGeneral

**Range** 0 .. 65535

**Dependency** scope: local

**Parent Container** XcpGeneral

**Multiplicity** 1

**SWS Item** [ECUC\_Xcp\_00166]

**Parameter Name** XcpTimestampType

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Scope /** 

**Range**

**SWS Item** [ECUC\_Xcp\_00167]

**Parameter Name** XcpTimestampTicks

**Type** EcucIntegerParamDef

**Link time** --

**Post-build time** --

**Description** This parameter defines the timestamp that will increment based

**Link time** --

**Post-build time** --

TIMESTAMP\_TICKS per unit and wrap around if an overflow occurs.

**Pre-compile time** X All Variants

**Class**

**Scope /** 

byte.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** This parameter indicates the resolution of the data acquisition clock of the

TIMESTAMP\_UNIT\_100MS Unit is 100 millisecond.

TIMESTAMP\_UNIT\_100NS Unit is 100 nanosecond.

TIMESTAMP\_UNIT\_100PS Unit is 100 picosecond.

TIMESTAMP\_UNIT\_100US Unit is 100 microsecond.

TIMESTAMP\_UNIT\_10MS Unit is 10 millisecond.

TIMESTAMP\_UNIT\_10NS Unit is 10 nanosecond.

TIMESTAMP\_UNIT\_10PS Unit is 10 picosecond.

TIMESTAMP\_UNIT\_10US Unit is 10 microsecond.

TIMESTAMP\_UNIT\_1MS Unit is 1 millisecond.

TIMESTAMP\_UNIT\_1NS Unit is 1 nonasecond.

TIMESTAMP\_UNIT\_1PS Unit is 1 picosecond.

TIMESTAMP\_UNIT\_1US Unit is 1 microsecond.

TIMESTAMP\_UNIT\_1S Unit is 1 second.

**Pre-compile time** X All Variants

slave when transferring data to master.

**Post-Build Variant Value** false

**Value** 

**Class**

**Scope /** 

**Range**

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Value** false

**Configuration** 

**Dependency** scope: local

**Parent Container** XcpGeneral

**Multiplicity** 1

**SWS Item** [ECUC\_Xcp\_00168]

**Parameter Name** XcpTimestampUnit

**Type** EcucEnumerationParamDef

53 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Link time** --

54 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Link time** --

**Post-build time** --

**Post-build time** --

Info() API service does not exist

Enables/disables the existence of the XCP\_GetVersionInfo() API service. TRUE: XCP\_GetVersionInfo() API service exists FALSE: XCP\_GetVersion

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** This parameter contains a reference to the counter, which is used by

**Pre-compile time** X All Variants

**Scope / Dependency** scope: local

**Parent Container** XcpGeneral

**Multiplicity** 1

**Default value** false

**Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Xcp\_00162]

XCP.

**Type** Reference to OsCounter

**Parameter Name** XcpCounterRef

**Parent Container** XcpGeneral

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Xcp\_00180]

**Parameter Name** XcpNvRamBlockIdRef

**Value Configuration** 

**Class**

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Description**

**SWS Item** [ECUC\_Xcp\_00002]

**Parameter Name** XcpVersionInfoApi

**Type** EcucBooleanParamDef

This reference contains the link to a non-volatile memory block to be used in the feature "RESUME MODE" so this information has to be stored non volatile

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

to be available directly after start-up of the ECU.

**Type** Symbolic name reference to NvMBlockDescriptor

**Link time** --

**Link time** --

55 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

XcpCommunication- 0..\* This container represents the configuration of the

**Description** This container contains the configuration parameters and sub containers of the

**Parent Container** XcpGeneral

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** true

**Post-Build Variant Value** true

**Multiplicity Configuration** 

**Class**

**Value** 

**Class**

**Scope /** 

**Container** 

**Parent** 

**Configuration** 

**Dependency** scope: local

<span id="page-54-0"></span>**10.2.3 XcpConfig**

**Name** XcpConfig

**Configuration Parameters**

**Included Containers**

**Container** Xcp

**SWS Item** [ECUC\_Xcp\_00020]

AUTOSAR Xcp module.

**Container Name Multiplicity Scope / Dependency**

**No Included Containers**

**Description**

56 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Figure 8: Diagram XcpConfig**

Channel communication channel of XCP.

Xcp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpConfig: EcucParamConfContainerDef

+container

XcpDaqList 1..\* This container contains the configuration of the DAQs.

feature.

+subContainer

+subContainer

XcpPdu 1..\* Contains PDU information. A PDU may be either a

XcpEventChannel 1..\* This container contains the configuration of event channels on the XCP slave.

XcpPageSwitching 0..1 This container represents configuration of the page switching

transmission PDU or a reception PDU.

XcpEventChannel: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

XcpDaqList: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

XcpCommunicationChannel: EcucParamConfContainerDef upperMultiplicity = \* lowerMultiplicity = 0

+subContainer

+subContainer

XcpPageSwitching: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer +subContainer

XcpPdu: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R22-11

XcpOdt: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

XcpDto: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

+subContainer

XcpSegment: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

57 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

<span id="page-56-0"></span>**10.2.4 XcpDaqList**

**Container Name** XcpDaqList

**Parent Container** XcpConfig

**Configuration Parameters**

**SWS Item** [ECUC\_Xcp\_00050]

**SWS Item** [ECUC\_Xcp\_00051]

**Parameter Name** XcpDaqListNumber

**Description** Index number of the DAQ list

**Parent Container** XcpDaqList

**Range** 0 .. 65534

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Xcp\_00052]

**Type** EcucEnumerationParamDef

**Parameter Name** XcpDaqListType

**Parent Container** XcpDaqList

**Multiplicity** 1

**Post-Build Variant Value** false

**Range**

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Description** This container contains the configuration of the DAQs.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Description** This indicates whether this DAQ list represents a DAQ or a STIM.

**Pre-compile time** X All Variants

DAQ This DAQ list is a DAQ.

STIM This DAQ list is a STIM.

DAQ\_STIM This DAQ list can be DAQ or

STIM.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: only available if XcpDaqConfigType is "DAQ\_STATIC" (bit

**Link time** --

**Post-build time** --

**Description** MAX\_ODT indicates the maximum amount of ODTs in this DAQ list

**Link time** --

**Post-build time** --

(STATIC configuration)

scope: ECU

set to '0')

**SWS Item** [ECUC\_Xcp\_00058]

**Parameter Name** XcpMaxOdtEntries

**Type** EcucIntegerParamDef

**Parent Container** XcpDaqList

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Range** 0 .. 255

58 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Description** This parameter indicates the maximum amount of entries in an ODT of this

DAQ list (STATIC configuration).

**Value Configuration Pre-compile time** X All Variants

**Value Configuration** 

**Scope / Dependency** scope: ECU

**Parameter Name** XcpMaxOdt

**Parent Container** XcpDaqList

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Scope / Dependency**

**Class**

**Range** 0 .. 252

**SWS Item** [ECUC\_Xcp\_00053]

**Type** EcucIntegerParamDef

**Class**

59 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Link time** --

**Pre-compile time** X All Variants

**Class Link time** --

scope: ECU

to '0')

**Name Multiplicity Scope / Dependency**

**Scope / Dependency**

**Included Containers**

<span id="page-58-0"></span>**10.2.5 XcpDto**

**Container Name** XcpDto

**Configuration Parameters**

**Parent Container** XcpDaqList

**SWS Item** [ECUC\_Xcp\_00065]

**SWS Item** [ECUC\_Xcp\_00066]

the DTO.

**Parameter Name** XcpDtoPid

**Parent Container** XcpDto

**Range** 0 .. 251

**Multiplicity** 1

**Default value** --

**Value Configuration** 

**Class**

**Post-Build Variant Value** false

**Container** 

**Post-build time** --

XcpDto 0..\* This container collects data transfer object specific parameters for

XcpOdt 0..\* This container contains ODT-specific parameter for the DAQ list.

**Description** This container collects data transfer object specific parameters for the DAQ list.

**Description** Packet identifier (PID) of the DTO that identifies the ODT the content of

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

the DAQ list.

dependency: only available if XcpDaqConfigType is "DAQ\_STATIC" (bit set

60 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Description** This parameter indicates the upper limit for the size of the element described by

**Post-build time** --

layer interfaces (CanIf, FrIf, SoAd and Cdd).

**Link time** --

**Post-build time** --

**Description** This container contains ODT-specific parameter for the DAQ list.

**Type** Choice reference to [ XcpRxPdu, XcpTxPdu ]

This reference specifies the mapping of the DTO to the PDUs from the lower-

A reference to a XcpRxPdu is only feasible if the the DaqListType is DAQ\_ STIM. A reference to a XcpTxPdu is only feasible if the DaqListType is DAQ.

**Pre-compile time** X All Variants

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Xcp\_00067]

**Parameter Name** XcpDto2PduMapping

**Parent Container** XcpDto

**Multiplicity** 1

**Post-Build Variant Value** false

**Description**

**Value** 

**Class**

**Scope /** 

**Configuration** 

**Dependency** scope: ECU

<span id="page-59-0"></span>**No Included Containers**

**10.2.6 XcpOdt**

**Container Name** XcpOdt

**Configuration Parameters**

**Container** XcpOdt

**Parent** 

**Parent Container** XcpDaqList

**SWS Item** [ECUC\_Xcp\_00060]

**Parameter Name** XcpOdtEntryMaxSize

**SWS Item** [ECUC\_Xcp\_00055]

an ODT entry. Depending on the DaqListType this ODT belongs to it describes the limit for a DAQ (MAX\_ODT\_ENTRY\_SIZE\_DAQ) or a STIM (MAX\_ODT\_

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** Index number of this ODT within the DAQ list.

parameter)

**Type** EcucIntegerParamDef (Symbolic Name generated for this

ENTRY\_SIZE\_STIM).

**Multiplicity** 1

**Default value** --

**Variant Value** false

**Dependency** scope: ECU

**SWS Item** [ECUC\_Xcp\_00057]

**Parameter Name** XcpOdtNumber

**Parent Container** XcpOdt

**Multiplicity** 0..1

**Range** 0 .. 251

**Default value** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**Multiplicity Configuration** 

**Value Configuration Class**

**Class**

**Post-Build** 

**Configuration** 

**Value** 

**Class**

**Scope /** 

**Range** 0 .. 254

**Type** EcucIntegerParamDef

61 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

62 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Description** Memory address that the ODT entry is referencing to.

**Description** This container collects all configuration parameters that comprise an ODT entry.

**SWS Item** [ECUC\_Xcp\_00056]

**Parameter Name** XcpOdt2DtoMapping

**Type** Reference to XcpDto

transmitted.

**Description** This reference maps the ODT to the according DTO in which it will be

**Link time** --

**Post-build time** --

XcpOdtEntry 1..\* This container collects all configuration parameters that comprise an

**Pre-compile time** X All Variants

**Parent Container** XcpOdt

**Multiplicity** 0..1

**Value** false

**Scope / Dependency** scope: ECU

<span id="page-61-0"></span>**10.2.7 XcpOdtEntry**

**Container Name** XcpOdtEntry

**Parent Container** XcpOdt

**Configuration Parameters**

**SWS Item** [ECUC\_Xcp\_00061]

**Name Multiplicity Scope / Dependency**

**SWS Item** [ECUC\_Xcp\_00063]

**Parameter Name** XcpOdtEntryAddress

**Parent Container** XcpOdtEntry

**Multiplicity** 0..1

ODT entry.

**Post-Build Variant** 

**Value Configuration** 

**Included Containers**

**Container** 

**Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

63 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** Represent the bit offset in case of the element represents status

**Type** EcucLinkerSymbolDef

**Default value** --

**maxLength** --

**minLength** --

**Regular Expression** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Xcp\_00179]

**Parameter Name** XcpOdtEntryBitOffset

**Type** EcucIntegerParamDef

bit.

**Parent Container** XcpOdtEntry

**Multiplicity** 0..1

**Range** 0 .. 31

**Default value** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Class**

**Multiplicity Configuration Class**

**Value Configuration Class**

64 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Multiplicity Configuration Class Pre-compile time** X All Variants

**Scope / Dependency** scope: ECU

**Parent Container** XcpOdtEntry

**Multiplicity** 0..1

**Range** 0 .. 255

**Default value** --

**Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Xcp\_00062]

**Parameter Name** XcpOdtEntryNumber

**Type** EcucIntegerParamDef

**Description** Index number of the ODT entry

**Parent Container** XcpOdtEntry

**Multiplicity** 0..1

**Range** 0 .. 254

**Default value** --

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Multiplicity Configuration** 

**Value Configuration Class**

**Post-Build Variant** 

**Class**

**SWS Item** [ECUC\_Xcp\_00064]

**Parameter Name** XcpOdtEntryLength

**Type** EcucIntegerParamDef

**Description** Length of the referenced memory area that is referenced by the

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

ODT entry.

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: ECU

65 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

66 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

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

67 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Description** Maximum amount of DAQ lists that are handled by this event channel.

**Figure 9: Diagram XcpOdtEntry**

**Description** This container contains the configuration of event channels on the XCP slave.

DAQ Consistency on DAQ list level

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

EVENT Consistency on Event Channel Level

ODT Consistency on ODT level (default value).

<span id="page-66-0"></span>**10.2.8 XcpEventChannel**

**SWS Item** [ECUC\_Xcp\_00150]

**SWS Item** [ECUC\_Xcp\_00171]

**Parent Container** XcpEventChannel

**Parameter Name** XcpEventChannelConsistency

**Type** EcucEnumerationParamDef

**Description** Type of consistency used by event channel

**Container Name** XcpEventChannel

**Parent Container** XcpConfig

**Configuration Parameters**

**Multiplicity** 1

**Default value** ODT

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item** [ECUC\_Xcp\_00153]

**Parent Container** XcpEventChannel

**Type** EcucIntegerParamDef

**Parameter Name** XcpEventChannelMaxDaqList

**Value Configuration Class**

**Multiplicity** 1

**Range** 0 .. 255

**Range**

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Pre-compile time** X All Variants

68 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Pre-compile time** X All Variants

**Link time** --

**Default value** --

**Value Configuration Class**

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Range** 0 .. 65534

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Range** 0 .. 255

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Xcp\_00152]

**Parent Container** XcpEventChannel

**Parameter Name** XcpEventChannelNumber

**Description** Index number of the event channel.

**SWS Item** [ECUC\_Xcp\_00154]

**Parent Container** XcpEventChannel

**Parameter Name** XcpEventChannelPriority

**Description** Priority of the event channel

**Type** EcucIntegerParamDef

**Post-build time** --

**Description** The event channel time cycle indicates which sampling period is used to

process this event channel. A value of 0 means 'Not cyclic'.

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** This configuration parameter indicates the unit of the event channel time

TIMESTAMP\_UNIT\_100MS Unit is 100 millisecond.

TIMESTAMP\_UNIT\_100NS Unit is 100 nanosecond.

TIMESTAMP\_UNIT\_100PS Unit is 100 picosecond.

TIMESTAMP\_UNIT\_100US Unit is 100 microsecond.

TIMESTAMP\_UNIT\_10MS Unit is 10 millisecond.

TIMESTAMP\_UNIT\_10NS Unit is 10 nanosecond.

TIMESTAMP\_UNIT\_10PS Unit is 10 picosecond.

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Xcp\_00173]

**Parent Container** XcpEventChannel

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default value** --

**Value** false

**Dependency** scope: local

**SWS Item** [ECUC\_Xcp\_00174]

**Parent Container** XcpEventChannel

**Multiplicity** 0..1

**Parameter Name** XcpEventChannelTimeUnit

cycle.

**Type** EcucEnumerationParamDef

**Post-Build Variant** 

**Value Configuration** 

**Class**

**Scope /** 

**Range**

**Range** 0 .. 255

**Parameter Name** XcpEventChannelTimeCycle

69 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

TIMESTAMP\_UNIT\_10US Unit is 10 microsecond.

TIMESTAMP\_UNIT\_1MS Unit is 1 millisecond.

TIMESTAMP\_UNIT\_1NS Unit is 1 nonasecond.

TIMESTAMP\_UNIT\_1PS Unit is 1 picosecond.

TIMESTAMP\_UNIT\_1US Unit is 1 microsecond.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Dependent on the Parameter EventChannelTimeCycle. When this parameter is set to 0, the entire event channel time unit parameter shall

DAQ only DAQ supported (default value).

(Simultaneously).

DAQ\_STIM Both DAQ and STIM supported

STIM only STIM supported

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

**Description** This configuration parameter indicates what kind of DAQ list can be

allocated to this event channel.

scope: local

be ignored.

**SWS Item** [ECUC\_Xcp\_00172]

**Parent Container** XcpEventChannel

**Multiplicity** 1

**Default value** DAQ

**Value** false

**Post-Build Variant** 

**Parameter Name** XcpEventChannelType

**Type** EcucEnumerationParamDef

TIMESTAMP\_UNIT\_1S Unit is 1 second.

**Post-Build Variant** 

**Post-Build Variant** 

**Configuration Class**

**Value Configuration** 

**Multiplicity** 

**Class**

**Scope / Dependency**

**Range**

**Multiplicity** false

**Value** false

70 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Description** References all DAQ lists that are trigged by this event channel.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** --

**Post-build time** --

**Link time** --

**Post-build time** --

71 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Description** Contains PDU information. A PDU may be either a transmission PDU or a

**Value Configuration** 

**Scope / Dependency** scope: local

**Multiplicity** 0..\*

**Post-Build Variant Multiplicity** false

**Post-Build Variant Value** false

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Xcp\_00100]

reception PDU.

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

<span id="page-70-0"></span>**10.2.9 XcpPdu**

**Name** XcpPdu

**Parent Container** XcpConfig

**Choice Container** 

**SWS Item** [ECUC\_Xcp\_00151]

**Parent Container** XcpEventChannel

**Type** Reference to XcpDaqList

**Parameter Name** XcpEventChannelTriggeredDaqListRef

**Class**

72 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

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

**Container Choices**

XcpConfig: EcucParamConfContainerDef

+container

+subContainer

Xcp: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpPdu: EcucChoiceContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

**Container Name Multiplicity Scope / Dependency**

XcpRxPdu 0..1 This container specifies received PDUs.

XcpTxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

XcpRxPdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

**Description** This container specifies received PDUs.

+choice

<span id="page-71-0"></span>**10.2.10 XcpRxPdu**

**Container Name** XcpRxPdu

**Parent Container** XcpPdu

**Configuration Parameters**

**SWS Item** [ECUC\_Xcp\_00105]

**SWS Item** [ECUC\_Xcp\_00106]

**Parameter Name** XcpRxPduId

+choice

XcpTxPdu 0..1 This container specifies transmission PDUs.

AUTOSAR CP R22-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

73 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Parent Container** XcpRxPdu

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Xcp\_00107]

**Parameter Name** XcpRxPduRef

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Parent Container** XcpRxPdu

**Description** --

**Multiplicity** 1

**Post-Build Variant Value** true

<span id="page-72-0"></span>**10.2.11 XcpTxPdu**

**Container Name** XcpTxPdu

**Parent Container** XcpPdu

**SWS Item** [ECUC\_Xcp\_00101]

**Value Configuration Class**

**No Included Containers**

**Multiplicity** 1

**Default value** --

**Value Configuration Class**

**Post-Build Variant Value** false

**Description** ID of the PDU that will be received via a Xcp\_<module>RxIndication.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Link time** --

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

74 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Link time** --

**Description** This container specifies transmission PDUs.

**Description** The PDU identifier, which has to be used by the lower layer BSW module for

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

TxConfirmations or TriggerTransmits.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** --

**Post-build time** --

**Description** Reference to the external PDU definition.

**Configuration Parameters**

**Multiplicity** 1

**Default value** --

**Value** false

**Post-Build Variant** 

**Value Configuration** 

**Class**

**SWS Item** [ECUC\_Xcp\_00103]

**Parameter Name** XcpTxPduId

**Parent Container** XcpTxPdu

**Range** 0 .. 65535

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Xcp\_00104]

**Parameter Name** XcpTxPduRef

**Type** Reference to Pdu

**Scope / Dependency** scope: ECU

**Parent Container** XcpTxPdu

**Multiplicity** 1

**Post-Build Variant Value** true

**Value Configuration Class**

**No Included Containers**

75 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**Link time** --

<span id="page-74-0"></span>**10.2.12 XcpCommunicationChannel**

**Description** This container represents the configuration of the communication channel of

**Link time** --

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**SWS Item** [ECUC\_Xcp\_00183]

**Container** XcpConfig

**Configuration Parameters**

**Parent** 

**Container Name** XcpCommunicationChannel

XCP.

**Multiplicity** 0..1

**Post-Build Variant Value** true

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item** [ECUC\_Xcp\_00184]

**Parameter Name** XcpChannelTxPduRef

**Type** Reference to XcpTxPdu

**Parent Container** XcpCommunicationChannel

**Description** Reference to the XCP Tx PDU.

**Value Configuration Class**

**SWS Item** [ECUC\_Xcp\_00185]

**Parameter Name** XcpChannelRxPduRef

**Type** Reference to XcpRxPdu

**Parent Container** XcpCommunicationChannel

**Description** Optional reference to the XCP Rx PDU.

76 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

**SWS Item** [ECUC\_Xcp\_00186]

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Value Configuration Class**

**No Included Containers**

**Parameter Name** XcpComMChannelRef

**Parent Container** XcpCommunicationChannel

**Type** Reference to ComMChannel

**Description** Reference to the ComM channel the PDUs belong to.

**Link time** --

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

77 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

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

AUTOSAR CP R22-11

Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+destination

+destination

78 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

<span id="page-77-0"></span>**10.3 Published Information**

For details refer to the chapter 10.3 "Published Information" in *SWS\_BSWGeneral.*

79 of 79 Document ID 412: AUTOSAR\_SWS\_XCP

<span id="page-78-0"></span>**11 Not applicable requirements**

SRS\_Xcp\_29008)

**[SWS\_Xcp\_NA\_00999]** ⌈ These requirements are not applicable to this specification.

⌋ (SRS\_BSW\_00171, SRS\_BSW\_00170, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00168, SRS\_BSW\_00423, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00432, SRS\_BSW\_00336, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_00415, SRS\_BSW\_00164, SRS\_BSW\_00325, SRS\_BSW\_00413, SRS\_BSW\_00347, SRS\_BSW\_00335, SRS\_BSW\_00410, SRS\_BSW\_00314, SRS\_BSW\_00328, SRS\_BSW\_00312, SRS\_BSW\_00006, SRS\_BSW\_00377, SRS\_BSW\_00306, SRS\_BSW\_00309, SRS\_BSW\_00360, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00009, SRS\_BSW\_00401, SRS\_BSW\_00172, SRS\_BSW\_00010, SRS\_BSW\_00333, SRS\_BSW\_00321, SRS\_BSW\_00341,