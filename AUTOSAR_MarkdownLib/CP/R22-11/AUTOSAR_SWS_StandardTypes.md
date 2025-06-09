**Document Title** Specification of Standard Types

**Document Change History**

• Added

Std\_TransformerForwardCode and

requirement [\[SWS\\_Std\\_NA\\_00999\]](#page-31-0) • Removed use of deprecate "compiler abstraction" from [\[SWS\\_Std\\_00031\]](#page-28-0)

removed [SWS\_Std\_00027] • Introduced Not applicable

• Editorial Changes

(NULL\_PTR) • Editorial Changes

methods

• Added SWS\_Std\_00031

• Fixed Design issues with E2E communication protection for

• Added TransformerError and

• Fixed missing Type definitions

• Added chapter Std\_TransformerError

• Changed Document Status from

• Header File Cleanup (no impact on

TransformerForward

• Editorial Changes

• Editorial changes

behavior)

1 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

Final to published

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 49

• Updated OSEK reference (editorial)

• Corrected editorial traceability issues

• Harmonized traceability

• Removed chapter(s) on change

• Harmonized requirements according

• Update of SWS documents for new

• Editorial changes

• Editorial changes

documentation

to SWS\_General

StdVersionType

STD\_TYPES

Administration • Legal disclaimer revised

extended

traceability mechanism

• Removed instanceID from

• Concretized the published

• Legal disclaimer revised

parameters to have the prefix

• Add Module ID for Complex Drivers

Standard\_ReturnType to match the

• A complete overview of definitions and values has been performed to match the requirements in the SRS

• Document meta information

• "Advice for users" revised • "Revision Information" added

• Changed definition of

RTE definition.

General.

2 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

• Small layout adaptations made

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

28-01 2.1.1 AUTOSAR

2006-11-

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

Administration

Administration

2006-05-16 2.0 AUTOSAR

Administration • Initial Release

3 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and abbreviations](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-9-0) 10

[5 Software Architecture](#page-10-0) 11

[6 Requirements Tracing](#page-11-0) 12

[7 Functional specification](#page-19-0) 20

[8 API specification](#page-21-0) 22

5 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

[8.1 Type definitions](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.1.1 Std\\_ReturnType](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.1.2 Std\\_VersionInfoType](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . 23 [8.1.3 Std\\_TransformerError](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . 23 [8.1.4 Std\\_TransformerForwardCode](#page-24-0) . . . . . . . . . . . . . . . . . 25 [8.1.5 Std\\_MessageTypeType](#page-25-0) . . . . . . . . . . . . . . . . . . . . . 26 [8.1.6 Std\\_MessageResultType](#page-25-1) . . . . . . . . . . . . . . . . . . . . 26 [8.1.7 Std\\_ExtractProtocolHeaderFieldsType](#page-26-0) . . . . . . . . . . . . . 27 [8.2 Symbol definitions](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [8.2.1 E\\_OK, E\\_NOT\\_OK](#page-26-2) . . . . . . . . . . . . . . . . . . . . . . . 27 [8.2.2 STD\\_HIGH, STD\\_LOW](#page-27-0) . . . . . . . . . . . . . . . . . . . . . 28 [8.2.3 STD\\_ACTIVE, STD\\_IDLE](#page-27-1) . . . . . . . . . . . . . . . . . . . . 28 [8.2.4 STD\\_ON, STD\\_OFF](#page-27-2) . . . . . . . . . . . . . . . . . . . . . . . 28 [8.2.5 NULL\\_PTR](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.3 Function definitions](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29

[7.1 General issues](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2 Error Classification](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.1 Development Errors](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.2 Runtime Errors](#page-19-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.3 Transient Faults](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.4 Production Errors](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.5 Extended Production Errors](#page-20-2) . . . . . . . . . . . . . . . . . . . 21

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 Dependencies to other modules](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . 11 [5.2 File structure](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.2.1 Communication related BSW modules](#page-10-3) . . . . . . . . . . . . . 11

**Contents**

[9 Sequence diagrams](#page-29-0) 30

[10 Configuration specification](#page-30-0) 31

[A Not applicable requirements](#page-31-1) 32

6 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

<span id="page-6-0"></span>**1 Introduction and functional overview**

compiler independent.

changing from supplier A to B.

This document specifies the AUTOSAR standard types header file. It contains all types that are used across several modules of the basic software and that are platform and

It is strongly recommended that those standard types files are unique within the AUTOSAR community to guarantee unique types and to avoid types changes when

7 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

glossary. These must appear in a local glossary.

Acronym: Description:

Abreviation: Description: STD Standard

API Application Programming Interface

Acronyms and abbreviations that have a local scope are not contained in the AUTOSAR

OSEK/VDX Offene Systeme und deren Schnittstellen fuer die Elektronik

8 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

im Kraftfahrzeug

<span id="page-8-0"></span>**3 Related documentation**

AUTOSAR\_SRS\_BSWGeneral

<span id="page-8-4"></span>[2] General Requirements on SPAL AUTOSAR\_SRS\_SPALGeneral

<span id="page-8-5"></span>[3] Specification of RTE Software AUTOSAR\_SWS\_RTE

<span id="page-8-7"></span>[5] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList

<span id="page-8-2"></span>**3.2 Related specification**

General], which is also valid for Standard Types.

OSEK/VDX Operating System] [ISO/IEC 9899:1990]

quired specification for Standard Types.

Further specification:

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-8-6"></span>[4] Requirements on Basic Software Module Description Template

<span id="page-8-8"></span>[6] ISO 17356-3: Road vehicles – Open interface for embedded automotive applica-

AUTOSAR provides a General Specification on Basic Software modules [\[1,](#page-8-3) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

[\[2,](#page-8-4) SRS SPALGeneral] [\[3,](#page-8-5) SWS RTE] [\[4,](#page-8-6) RS BSW General] [\[5,](#page-8-7) TR BSW General] [\[6,](#page-8-8)

9 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

AUTOSAR\_RS\_BSWModuleDescriptionTemplate

tions – Part 3: OSEK/VDX Operating System (OS)

<span id="page-8-3"></span>[1] General Requirements on Basic Software Modules

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-2"></span>**4.2 Applicability to car domains**

from this file instead.

Many symbols defined in this specification (like OK, NOT\_OK, ON, OFF) are already defined and used within legacy software. These conflicts ('redefinition of existing sym-

1. AUTOSAR has to maintain network compatibility with legacy ECUs, but no software architecture compatibility with legacy software Many types are defined and used exactly in the same way that legacy software does. Legacy software can keep on using the symbols, only the definitions have to be removed and taken

10 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

bol') are expected, but neglected, because of the following reasons:

<span id="page-9-1"></span>**4.1 Limitations**

No limitations.

<span id="page-10-0"></span>**5 Software Architecture**

<span id="page-10-2"></span>**5.2 File structure**

c*[\(SRS\\_BSW\\_00024\)](#page-11-1)*

<span id="page-10-1"></span>**5.1 Dependencies to other modules**

<span id="page-10-3"></span>**5.2.1 Communication related BSW modules**

The include structures differ between BSW modules which are part of the COM-stack and other modules. BSW modules which is considered part of the COM stack shall

• Communication related basic software modules shall include ComStackTypes.h

11 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

include the ComStackTypes.h other modules shall include StandardTypes.h

<span id="page-10-4"></span>**[SWS\_Std\_00030]** dThe include file structure shall be as follows:

• ComStackTypes.h shall include StandardTypes.h

[\[SWS\\_Std\\_00015\]](#page-22-2) [\[SWS\\_Std\\_91003\]](#page-26-3)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_00004\]](#page-19-6) [\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

<span id="page-11-0"></span>**6 Requirements Tracing**

<span id="page-11-4"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall

include files

dependent.

<span id="page-11-7"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in

<span id="page-11-8"></span>**[SRS\_BSW\_00009]** All Basic SW Modules shall be

<span id="page-11-9"></span>**[SRS\_BSW\_00010]** The memory consumption of all

platforms.

<span id="page-11-14"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall

<span id="page-11-13"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR

<span id="page-11-10"></span>**[SRS\_BSW\_00160]** Configuration files of AUTOSAR

<span id="page-11-2"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software

<span id="page-11-11"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software

<span id="page-11-12"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt

<span id="page-11-5"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction

<span id="page-11-6"></span>**[SRS\_BSW\_00006]** The source code of software

The following tables reference the requirements specified in SRS BSW General [\[1\]](#page-8-3) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

perform a pre-processor check of the versions of all imported

Layer (MCAL) may not have hard coded horizontal interfaces

Abstraction Layer (MCAL) shall not be processor and compiler

C language shall conform to the MISRA C 2012 Standard.

documented according to a

Basic SW Modules shall be documented for a defined configuration for all supported

<span id="page-11-3"></span><span id="page-11-1"></span>**[SRS\_BSW\_00024]** No description [\[SWS\\_Std\\_00030\]](#page-10-4) **[SRS\_BSW\_00059]** No description [\[SWS\\_Std\\_00014\]](#page-19-5)

be able to initialize variables and

Basic Software shall support a tool based configuration

Basic SW module shall be readable for human beings

shall provide a hardware

service routines shall be done by the Operating System, complex drivers or modules

12 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

abstraction layer

shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

hardware in a separate initialization function

common standard.

modules above the µC

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_91001\]](#page-25-4) [\[SWS\\_Std\\_91002\]](#page-25-5)

**Requirement Description Satisfied by**

by a function defined in a common API in the Basis-SW

constraints to enable plausibility

shall provide information about their dependency from faults, signal qualities, driver demands

Basic-SW component that is not required in the ECU shall be configurable at pre-compile-time

built inside the Basic Software Modules shall be compatible with the strategy used in the

Modules shall be identified by an

Modules shall only import the necessary information

Modules shall only export information needed by other

Modules shall use only

native C data types

platform independent

AUTOSAR data types instead of

Modules shall be compiler and

Modules shall not define global data in their header files, but in

Modules shall indicate all global data with read-only purposes by explicitly assigning the const

<span id="page-12-10"></span><span id="page-12-9"></span>**[SRS\_BSW\_00310]** API naming convention [\[SWS\\_Std\\_NA\\_00999\]](#page-31-0) **[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

13 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

<span id="page-12-0"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_Std\\_00017\]](#page-25-2) [\[SWS\\_Std\\_00019\]](#page-25-3)

unambiguous name

Modules shall provide configuration rules and

<span id="page-12-12"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

checks

<span id="page-12-15"></span>**[SRS\_BSW\_00168]** SW components shall be tested

<span id="page-12-14"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components

<span id="page-12-13"></span>**[SRS\_BSW\_00171]** Optional functionality of a

<span id="page-12-11"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is

system

<span id="page-12-1"></span>**[SRS\_BSW\_00300]** All AUTOSAR Basic Software

<span id="page-12-2"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-12-3"></span>**[SRS\_BSW\_00302]** All AUTOSAR Basic Software

modules

<span id="page-12-4"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

<span id="page-12-5"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software

<span id="page-12-6"></span>**[SRS\_BSW\_00307]** Global variables naming

<span id="page-12-7"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software

convention

the C file

keyword

<span id="page-12-8"></span>**[SRS\_BSW\_00309]** All AUTOSAR Basic Software

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

**Requirement Description Satisfied by**

separate the interrupt frame definition from the service

AUTOSAR Basic Software Modules shall be enumerated according specific rules

parameters for validity

Modules shall check passed API

routines and functions that are running in interrupt context shall

instead of functions where source code is used and runtime

<span id="page-13-3"></span>**[SRS\_BSW\_00327]** Error values naming convention [\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

strictly separate error and status

shall be specified if it is called from interrupt context or not

provide an XML file that contains

contains all needed informations

AUTOSAR ECU out of modules provided as source code and modules provided as object

and configuration of Basic SW modules shall be preferably in

<span id="page-13-0"></span>**[SRS\_BSW\_00314]** All internal driver modules shall

routine

<span id="page-13-17"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-13-2"></span>**[SRS\_BSW\_00325]** The runtime of interrupt service

be kept short

<span id="page-13-4"></span>**[SRS\_BSW\_00330]** It shall be allowed to use macros

is critical

<span id="page-13-5"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

information

<span id="page-13-7"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall

the meta data

convention

<span id="page-13-14"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-13-15"></span>**[SRS\_BSW\_00337]** Classification of development errors

<span id="page-13-11"></span>**[SRS\_BSW\_00341]** Module documentation shall

<span id="page-13-9"></span>**[SRS\_BSW\_00342]** It shall be possible to create an

<span id="page-13-10"></span>**[SRS\_BSW\_00343]** The unit of time for specification

<span id="page-13-12"></span>**[SRS\_BSW\_00344]** BSW Modules shall support

<span id="page-13-13"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

code, even mixed

physical time unit

link-time configuration

pre-compile configuration

14 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

<span id="page-13-16"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-13-6"></span>**[SRS\_BSW\_00333]** For each callback function it

<span id="page-13-8"></span>**[SRS\_BSW\_00335]** Status values naming

<span id="page-13-1"></span>**[SRS\_BSW\_00321]** The version numbers of

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_00011\]](#page-21-4)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_00013\]](#page-27-5)

[\[SWS\\_Std\\_00007\]](#page-27-3) [\[SWS\\_Std\\_00010\]](#page-27-4)

[\[SWS\\_Std\\_00005\]](#page-21-3) [\[SWS\\_Std\\_00006\]](#page-26-4)

**Requirement Description Satisfied by**

basic set of module files

Modules shall allow the enabling/disabling of detection and reporting of development

target and compiler specific scope shall be placed and organized in a single type

a standard return type shall be

Modules callback functions shall avoid return types other than

Modules callback functions are allowed to have parameters

Modules shall not return specific development error codes via the

each AUTOSAR Basic Software

Module shall be named according the defined

provide a readable module vendor identification

report wake-up reasons

return a module specific types

15 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

implemented by AUTOSAR Basic Software Modules shall be

Modules shall provide at least a

instances of BSW drivers shall

and constants shall be placed and organized in a standard type

<span id="page-14-2"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic Software

<span id="page-14-3"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

be in place

header file

<span id="page-14-1"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types

<span id="page-14-4"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

errors.

header

defined

void

<span id="page-14-8"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software

<span id="page-14-14"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

API

<span id="page-14-9"></span>**[SRS\_BSW\_00373]** The main processing function of

convention

<span id="page-14-10"></span>**[SRS\_BSW\_00374]** All Basic Software Modules shall

<span id="page-14-13"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall

<span id="page-14-11"></span>**[SRS\_BSW\_00377]** A Basic Software Module can

boolean type

<span id="page-14-12"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a

<span id="page-14-7"></span>**[SRS\_BSW\_00359]** All AUTOSAR Basic Software

void if possible

<span id="page-14-6"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-14-0"></span>**[SRS\_BSW\_00357]** For success/failure of an API call

<span id="page-14-5"></span>**[SRS\_BSW\_00353]** All integer type definitions of

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

**Requirement Description Satisfied by**

stored in memory shall be placed into separate c-files

specifications shall specify which other configuration files from other modules they use at

<span id="page-15-15"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

configuration and conditions for

group configuration parameters that are defined for the same

unique within the module

specifications shall list all configuration parameter

for changing values and

pre-compile time are fixed before compilation starts

<span id="page-15-4"></span>**[SRS\_BSW\_00389]** Containers shall have names [\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

<span id="page-15-7"></span><span id="page-15-6"></span>**[SRS\_BSW\_00392]** Parameters shall have a type [\[SWS\\_Std\\_NA\\_00999\]](#page-31-0) **[SRS\_BSW\_00393]** Parameters shall have a range [\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

> specifications shall specify the scope of the configuration

specifications shall specify the supported configuration classes

multiplicities for each parameter/

achieved on object code basis in the stage after compiling and

in a separate segment and shall

from multiple sets of parameters after code has been loaded and

16 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

be loaded after the code

least in the description

detecting an error

XML description file.

provide a module identifier in the header file and in the module

<span id="page-15-0"></span>**[SRS\_BSW\_00379]** All software modules shall

<span id="page-15-1"></span>**[SRS\_BSW\_00380]** Configuration parameters being

<span id="page-15-2"></span>**[SRS\_BSW\_00383]** The Basic Software Module

<span id="page-15-16"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-15-3"></span>**[SRS\_BSW\_00388]** Containers shall be used to

object

<span id="page-15-5"></span>**[SRS\_BSW\_00390]** Parameter content shall be

<span id="page-15-8"></span>**[SRS\_BSW\_00394]** The Basic Software Module

<span id="page-15-9"></span>**[SRS\_BSW\_00395]** The Basic Software Module

<span id="page-15-10"></span>**[SRS\_BSW\_00396]** The Basic Software Module

container

<span id="page-15-11"></span>**[SRS\_BSW\_00397]** The configuration parameters in

<span id="page-15-12"></span>**[SRS\_BSW\_00398]** The link-time configuration is

before linking

<span id="page-15-13"></span>**[SRS\_BSW\_00399]** Parameter-sets shall be located

<span id="page-15-14"></span>**[SRS\_BSW\_00400]** Parameter shall be selected

started

parameters

dependencies

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

**Requirement Description Satisfied by**

instances of configuration parameters shall be available

post-build configuration

multiple configuration sets

if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW

a function to read out the version information of a dedicated module implementation

symbols are defined by the Dem module and shall be retrieved by the other BSW modules from

Modules shall apply a naming rule for enabling/disabling the

instances of BSW modules shall

to a configuration structure as

exclusively for one module shall be separated into a dedicated

initialized shall be configurable

SW-C shall report error events only after the Dem is fully

configuration parameter is implemented as const it should be placed into a separate c-file

17 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

<span id="page-16-0"></span>**[SRS\_BSW\_00401]** Documentation of multiple

<span id="page-16-7"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-16-8"></span>**[SRS\_BSW\_00405]** BSW Modules shall support

<span id="page-16-11"></span>**[SRS\_BSW\_00406]** A static status variable denoting

<span id="page-16-12"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide

<span id="page-16-1"></span>**[SRS\_BSW\_00408]** All AUTOSAR Basic Software

rule

<span id="page-16-14"></span>**[SRS\_BSW\_00409]** All production code error ID

<span id="page-16-2"></span>**[SRS\_BSW\_00410]** Compiler switches shall have

<span id="page-16-3"></span>**[SRS\_BSW\_00411]** All AUTOSAR Basic Software

<span id="page-16-4"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

be done

<span id="page-16-6"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

<span id="page-16-5"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer

header file

<span id="page-16-10"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-16-13"></span>**[SRS\_BSW\_00417]** Software which is not part of the

operational.

<span id="page-16-9"></span>**[SRS\_BSW\_00419]** If a pre-compile time

single parameter

module is called

Modules configuration parameters shall be named according to a specific naming

Dem configuration

existence of the API

defined values

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

[\[SWS\\_Std\\_00028\]](#page-24-1) [\[SWS\\_Std\\_00029\]](#page-24-2)

[\[SWS\\_Std\\_00021\]](#page-22-3) [\[SWS\\_Std\\_00022\]](#page-23-0) [\[SWS\\_Std\\_00024\]](#page-23-1) [\[SWS\\_Std\\_00025\]](#page-23-2)

[\[SWS\\_Std\\_00022\]](#page-23-0) [\[SWS\\_Std\\_00023\]](#page-23-3)

[\[SWS\\_Std\\_00031\]](#page-28-0)

[\[SWS\\_Std\\_00023\]](#page-23-3)

[\[SWS\\_Std\\_00011\]](#page-21-4)

**Requirement Description Satisfied by**

information is done within the

interfaces shall be describable with the means of the SW-C

functions shall not be allowed to

template shall provide means to model the defined trigger conditions of schedulable

consistency of data which is shared between BSW modules

and documented in the BSW module description template

main processing function(s) has to be executed in a specific

main processing functions for read/receive and write/transmit

only allowed to be called from task bodies provided by the

<span id="page-17-16"></span>**[SRS\_BSW\_00452]** Classification of runtime errors [\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

<span id="page-17-17"></span>**[SRS\_BSW\_00473]** Classification of transient faults [\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

18 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

<span id="page-17-12"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_Std\\_NA\\_00999\]](#page-31-0)

<span id="page-17-15"></span>**[SRS\_BSW\_00422]** Pre-de-bouncing of error status

Dem

<span id="page-17-6"></span>**[SRS\_BSW\_00423]** BSW modules with AUTOSAR

Template

enter a wait state

<span id="page-17-7"></span>**[SRS\_BSW\_00424]** BSW module main processing

<span id="page-17-8"></span>**[SRS\_BSW\_00425]** The BSW module description

objects

<span id="page-17-10"></span>**[SRS\_BSW\_00427]** ISR functions shall be defined

<span id="page-17-11"></span>**[SRS\_BSW\_00428]** A BSW module shall state if its

<span id="page-17-13"></span>**[SRS\_BSW\_00432]** Modules should have separate

data path

BSW Scheduler

macro and function

production errors

classes shall exist

<span id="page-17-14"></span>**[SRS\_BSW\_00433]** Main processing functions are

<span id="page-17-0"></span>**[SRS\_BSW\_00441]** Naming convention for type,

<span id="page-17-18"></span>**[SRS\_BSW\_00458]** Classification of production errors

<span id="page-17-19"></span>**[SRS\_BSW\_00466]** Classification of extended

<span id="page-17-5"></span>**[SRS\_BSW\_00480]** Null pointer errors shall follow a naming rule

<span id="page-17-4"></span>**[SRS\_Xfrm\_00002]** A transformer shall provide fixed interfaces

<span id="page-17-1"></span>**[SRS\_Xfrm\_00004]** A transformer shall support error handling

<span id="page-17-2"></span>**[SRS\_Xfrm\_00008]** A transformer shall specify its output format

<span id="page-17-3"></span>**[SRS\_Xfrm\_00009]** A fixed set of transformer

order or sequence

<span id="page-17-9"></span>**[SRS\_BSW\_00426]** BSW Modules shall ensure data

[\[SWS\\_Std\\_00024\]](#page-23-1)

[\[SWS\\_Std\\_00026\]](#page-23-4)

**Requirement Description Satisfied by**

specific transformer class

provide a fixed set of abstract

19 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

<span id="page-18-0"></span>**[SRS\_Xfrm\_00010]** Each transformer class shall

errors

<span id="page-18-1"></span>**[SRS\_Xfrm\_00011]** A transformer shall belong to a

<span id="page-19-0"></span>**7 Functional specification**

<span id="page-19-6"></span>**[SWS\_Std\_00004]** dIt is not allowed to add any project or supplier specific extension to this file. Any extension invalidates the AUTOSAR conformity.c*[\(SRS\\_BSW\\_00161\)](#page-11-2)*

<span id="page-19-5"></span>**[SWS\_Std\_00014]** dThe standard types header file shall be protected against multiple

The section "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

20 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

<span id="page-19-1"></span>**7.1 General issues**

inclusion:

2

<sup>1</sup> #ifndef STD\_TYPES\_H

<sup>3</sup> #define STD\_TYPES\_H

<sup>9</sup> \* Contents of file

<sup>15</sup> #endif /\* STD\_TYPES\_H \*/

<span id="page-19-2"></span>**7.2 Error Classification**

the respective subsections below.

There are no development errors.

<span id="page-19-3"></span>**7.2.1 Development Errors**

<span id="page-19-4"></span>**7.2.2 Runtime Errors**

There are no runtime errors.

c*[\(SRS\\_BSW\\_00059\)](#page-11-3)*

BSW modules.

<span id="page-20-0"></span>**7.2.3 Transient Faults**

There are no transient faults.

<span id="page-20-1"></span>**7.2.4 Production Errors**

There are no production errors.

<span id="page-20-2"></span>**7.2.5 Extended Production Errors**

There are no extended production errors.

21 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

<span id="page-21-5"></span>E\_OK 0 see 8.2.1, SWS\_Std\_00006 E\_NOT\_OK 1 see 8.2.1, SWS\_Std\_00006

*Description* This type can be used as standard API return type which is shared between the RTE and the BSW

<span id="page-21-4"></span>**[SWS\_Std\_00011]** dThe Std\_ReturnType shall normally be used with value E\_OK or E\_NOT\_OK. If those return values are not sufficient user specific values can be defined

For the naming of the user defined values the module prefix shall be used as requested

Layout of the Std\_ReturnType shall be as stated in the RTE specification. Bit 7 and Bit

**Figure 8.1: Layout of Std\_Return\_Type**

22 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

modules. It shall be defined as follows:

typedef uint8 Std\_ReturnType;

8 are reserved and defined by the RTE specification.

c*[\(SRS\\_BSW\\_00357,](#page-14-0) [SRS\\_BSW\\_00441\)](#page-17-0)*

0x02-0x3F 2 Available to user specific errors

<span id="page-21-0"></span>**8 API specification**

*Name* Std\_ReturnType

*Available via* Std\_Types.h

by using the 6 least specific bits.

c*[\(SRS\\_BSW\\_00357\)](#page-14-0)*

in SRS\_BSW\_00441

<span id="page-21-1"></span>**8.1 Type definitions**

<span id="page-21-2"></span>**8.1.1 Std\_ReturnType**

<span id="page-21-3"></span>**[SWS\_Std\_00005]** d

*Kind* Type *Derived from* uint8

*Range*

<span id="page-22-0"></span>**8.1.2 Std\_VersionInfoType**

*Kind* Structure

*Available via* Std\_Types.h

<span id="page-22-1"></span>**8.1.3 Std\_TransformerError**

*Name* Std\_TransformerError

transformer class to which the error belongs.

errorCode

transformerClass

*Comment* –

c*[\(SRS\\_BSW\\_00004\)](#page-11-4)*

<span id="page-22-3"></span>**[SWS\_Std\_00021]** d

*Elements*

*Kind* Structure

*Available via* Std\_Types.h

c*[\(SRS\\_Xfrm\\_00004\)](#page-17-1)*

*Name* Std\_VersionInfoType

vendorID

moduleID

sw\_major\_version

sw\_minor\_version

sw\_patch\_version

*Type* uint16 *Comment* –

*Type* uint16 *Comment* –

*Type* uint8 *Comment* –

*Type* uint8 *Comment* –

*Type* uint8

The data type Std\_TransformerError shall be defined as follows:

*Type* [Std\\_TransformerErrorCode](#page-23-5)

*Type* [Std\\_TransformerClass](#page-23-6)

*Description* This type shall be used to request the version of a BSW module using the <Module name>\_Get

The data type Std\_TransformerError is a struct which contains the error code and the

*Comment* The specific meaning of the values of Std\_TransformerErrorCode is to

represents the transformer error.

*Description* Std\_TransformerError represents a transformer error in the context of a certain transformer chain.

23 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

be seen for the specific transformer chain for which the data type

*Comment* –

VersionInfo() function.

<span id="page-22-2"></span>**[SWS\_Std\_00015]** d

*Elements*

<span id="page-23-5"></span>transformer class in ASWS\_ TransformerGeneral.

<span id="page-23-6"></span>0x00 Transformer of a unspecified

0x01 Transformer of a serializer class.

0x02 Transformer of a safety class.

0x03 Transformer of a security class.

0xFF Transformer of a custom class not

transformer class.

standardized by AUTOSAR.

The values are specified for each transformer class in [26, ASWS Transformer Gen-

*Range* - – The values are specified for each

The Std\_TransformerClass represents the transformer class in which the error oc-

<span id="page-23-3"></span>**[SWS\_Std\_00023]** dThe underlying data type of the type Std\_TransformerClass shall

The type Std\_TransformerClass shall be an enumeration with the following elements

*Description* Std\_TransformerClass is an enumeration where each element represents a transformer class.

<span id="page-23-2"></span>**[SWS\_Std\_00025]** dThe transformer class STD\_TRANSFORMER\_UNSPECIFIED

<span id="page-23-4"></span>**[SWS\_Std\_00026]** dThe mapping from transformerClass of TransformationTechnology

24 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

• transformerClass serializer - STD\_TRANSFORMER\_SERIALIZER

eral].

curred.

*Range*

<span id="page-23-0"></span>**[SWS\_Std\_00022]** d

*Kind* Type *Derived from* uint8

*Available via* Std\_Types.h

<span id="page-23-1"></span>**[SWS\_Std\_00024]** d

*Kind* Type *Derived from* uint8

*Available via* Std\_Types.h

*Name* Std\_TransformerClass

*Name* Std\_TransformerErrorCode

*Description* The type of the Std\_TransformerError.

be uint8.c*[\(SRS\\_Xfrm\\_00009,](#page-17-3) [SRS\\_Xfrm\\_00008\)](#page-17-2)*

where each element represents a transformer class:

STD\_TRANSFORMER\_ UNSPECIFIED

STD\_TRANSFORMER\_

STD\_TRANSFORMER\_

STD\_TRANSFORMER\_

STD\_TRANSFORMER\_

to value of data type Std\_TransformerClass shall be:

shall be used if no transformer error occured.c*[\(SRS\\_Xfrm\\_00004\)](#page-17-1)*

• transformerClass safety - STD\_TRANSFORMER\_SAFETY

SERIALIZER

SAFETY

SECURITY

CUSTOM

c*[\(SRS\\_Xfrm\\_00004,](#page-17-1) [SRS\\_Xfrm\\_00010\)](#page-18-0)*

c*[\(SRS\\_Xfrm\\_00004,](#page-17-1) [SRS\\_Xfrm\\_00008\)](#page-17-2)*

• transformerClass security - STD\_TRANSFORMER\_SECURITY

The data type Std\_TransformerForwardCode represents a forwarded transformer code

The specific meaning of the values of Std\_TransformerForwardCode is always to be seen for the specific transformer chain for which the data type represents the trans-

A safety transformer shall handle the forwarded status according to table [8.1.](#page-24-3)

E\_OK 0x00 No specific error to be injected E\_SAFETY\_INVALID\_REP 0x01 Repeat the last used sequence

E\_SAFETY\_INVALID\_CRC 0x03 Generate a deliberately wrong CRC. E\_SAFETY\_INVALID\_SEQ 0x02 Use a wrong sequence number.

**Table 8.1: Safety Transformer Error Codes**

The underlying data type of the type Std\_TransformerForwardCode shall be uint8:

E\_OK 0x00 – E\_SAFETY\_INVALID\_REP 0x01 – E\_SAFETY\_INVALID\_SEQ 0x02 –

E\_SAFETY\_INVALID\_CRC 0x03 –

25 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

number.

<span id="page-24-3"></span>Error Name Error Code Description

• transformerClass custom - STD\_TRANSFORMER\_CUSTOM

c*[\(SRS\\_Xfrm\\_00011\)](#page-18-1)*

former status.

c*[\(SRS\\_Xfrm\\_00002\)](#page-17-4)*

<span id="page-24-1"></span>**[SWS\_Std\_00028]**{DRAFT} d

<span id="page-24-2"></span>**[SWS\_Std\_00029]**{DRAFT} d

*Kind* Type *Derived from* uint8

*Description* –

c*[\(SRS\\_Xfrm\\_00002\)](#page-17-4)*

*Available via* Std\_Types.h

*Range*

*Name* Std\_TransformerForwardCode (draft)

**Tags:** atp.Status=draft

<span id="page-24-0"></span>**8.1.4 Std\_TransformerForwardCode**

in the context of a certain transformer chain (see [\[5\]](#page-8-7)).

<span id="page-25-6"></span>0x00 Message type for a request

0x01 Message type for a response

<span id="page-25-7"></span>0x00 STD\_MESSAGERESULT\_OK

0x01 Messageresult for an ERROR

0x02-0x3F 0x02 reserverd for future message

*Description* This type is used to encode different types of results for response messages. - Currently this encoding is limited to the distinction between OK and ERROR responses.

<span id="page-25-3"></span>**[SWS\_Std\_00019]** dThe Std\_MessageResultType shall be used ot encode the different types of results for response messages. - Currently this encoding is limited to the

Note: In future AUTOSAR release, the literals for this type may be extended with addi-

26 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

distinction between OK and ERROR responses.c*[\(SRS\\_BSW\\_00305\)](#page-12-0)*

response

results

0x02-0x3F 0x02 reserverd for future message type

*Description* This type is used to encode the different type of messages. - Currently this encoding is limited to the distinction between requests and responses in C/S communication.

<span id="page-25-2"></span>**[SWS\_Std\_00017]** dThe Std\_MessageTypeType shall be used ot encode the different types of messages exchanged in AUTOSAR. - Currently this encoding is limited to the distinction between requests and responses in C/S communication.c*[\(SRS\\_BSW\\_-](#page-12-0)*

Note: In future AUTOSAR release, the literals for this type may be extended with addi-

message

message

<span id="page-25-0"></span>**8.1.5 Std\_MessageTypeType**

*Name* Std\_MessageTypeType

STD\_MESSAGETYPE\_

STD\_MESSAGETYPE\_

REQUEST

RESPONSE

<span id="page-25-4"></span>**[SWS\_Std\_91001]** d

*Kind* Type *Derived from* uint8

*Available via* Std\_Types.h

c*[\(SRS\\_BSW\\_00305\)](#page-12-0)*

tional message types.

<span id="page-25-5"></span>**[SWS\_Std\_91002]** d

*Kind* Type *Derived from* uint8

*Available via* Std\_Types.h

c*[\(SRS\\_BSW\\_00305\)](#page-12-0)*

tional result types.

<span id="page-25-1"></span>**8.1.6 Std\_MessageResultType**

*Name* Std\_MessageResultType

OK

ERROR

STD\_MESSAGERESULT\_

STD\_MESSAGERESULT\_

*Range*

*[00305\)](#page-12-0)*

*Range*

<span id="page-26-0"></span>**8.1.7 Std\_ExtractProtocolHeaderFieldsType**

*Name* Std\_ExtractProtocolHeaderFieldsType

)

*Return value* [Std\\_ReturnType](#page-21-5) –

*Syntax* [Std\\_ReturnType](#page-21-5) (\*Std\_ExtractProtocolHeaderFieldsType) (

[Std\\_MessageTypeType\\*](#page-25-6) messageType, [Std\\_MessageResultType\\*](#page-25-7) messageResult

bufferLength Length of the buffer

*Description* Type for the function pointer to extract the relevant protocol header fields of the message and

buffer Buffer allocated by the RTE, where the transformed data has to be stored by the transformer

messageType Canonical representation of the message type (extracted from the transformers protocol header).

messageResult Canonical representation of the message result type (extracted from the transformers protocol header).

the type of the message result of a transformer. - At the time being, this is limited to the types used for C/S communication (i.e., REQUEST and RESPONSE and OK and ERROR).

const uint8\* buffer, uint32 bufferLength,

<span id="page-26-3"></span>**[SWS\_Std\_91003]** d

*Parameters (in)*

*Parameters (out)*

*Parameters (inout)* None

*Available via* Std\_Types.h

<span id="page-26-1"></span>**8.2 Symbol definitions**

*Name* E\_OK, E\_NOT\_OK *Kind* Enumeration

*Range* E\_OK 0x00u –

#define E\_OK 0x00u

#define E\_NOT\_OK 0x01u

#endif

*Available via* Std\_Types.h

c*[\(SRS\\_BSW\\_00357\)](#page-14-0)*

(approved within implementation): #ifndef STATUSTYPEDEFINED #define STATUSTYPEDEFINED

E\_NOT\_OK 0x01u –

typedef unsigned char StatusType; /\* OSEK compliance \*/

*Description* Because E\_OK is already defined within OSEK, the symbol E\_OK has to be shared. To avoid

27 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

name clashes and redefinition problems, the symbols have to be defined in the following way

<span id="page-26-2"></span>**8.2.1 E\_OK, E\_NOT\_OK**

<span id="page-26-4"></span>**[SWS\_Std\_00006]** d

c*[\(SRS\\_BSW\\_00004\)](#page-11-4)*

*Kind* Function Pointer

<span id="page-27-0"></span>**8.2.2 STD\_HIGH, STD\_LOW**

*Kind* Enumeration

*Available via* Std\_Types.h

<span id="page-27-1"></span>**8.2.3 STD\_ACTIVE, STD\_IDLE**

*Name* STD\_ACTIVE, STD\_IDLE

*Kind* Enumeration

*Available via* Std\_Types.h

<span id="page-27-2"></span>**8.2.4 STD\_ON, STD\_OFF**

*Available via* Std\_Types.h

c*[\(SRS\\_BSW\\_00348\)](#page-14-1)*

*Name* STD\_ON, STD\_OFF *Kind* Enumeration

c*[\(SRS\\_BSW\\_00348\)](#page-14-1)*

<span id="page-27-4"></span>**[SWS\_Std\_00010]** d

c*[\(SRS\\_BSW\\_00348\)](#page-14-1)*

<span id="page-27-5"></span>**[SWS\_Std\_00013]** d

*Name* STD\_HIGH, STD\_LOW

*Range* STD\_LOW 0x00u –

*Range* STD\_IDLE 0x00u –

*Range* STD\_OFF 0x00u –

#define STD\_ON 0x01u #define STD\_OFF 0x00u

*Description* The symbols STD\_ON and STD\_OFF shall be defined as follows:

STD\_HIGH 0x01u –

#define STD\_HIGH 0x01u /\* Physical state 5V or 3.3V \*/ #define STD\_LOW 0x00u /\* Physical state 0V \*/

STD\_ACTIVE 0x01u –

#define STD\_ACTIVE 0x01u /\* Logical state active \*/ #define STD\_IDLE 0x00u /\* Logical state idle \*/

STD\_ON 0x01u –

28 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

*Description* The symbols STD\_ACTIVE and STD\_IDLE shall be defined as follows:

*Description* The symbols STD\_HIGH and STD\_LOW shall be defined as follows:

<span id="page-27-3"></span>**[SWS\_Std\_00007]** d

<sup>1</sup> ((void \*)0)

<span id="page-28-1"></span>**8.2.5 NULL\_PTR**

<span id="page-28-0"></span>**[SWS\_Std\_00031]** d

c*[\(SRS\\_BSW\\_00480\)](#page-17-5)*

Not applicable.

*Define* NULL\_PTR *Range* void pointer

<span id="page-28-2"></span>**8.3 Function definitions**

*Description* The implementation shall provide the NULL\_PTR define with a void pointer to zero

29 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

definition.

<span id="page-29-0"></span>**9 Sequence diagrams**

30 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

Not applicable.

<span id="page-30-0"></span>**10 Configuration specification**

31 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes

Not applicable.

<span id="page-31-1"></span>**A Not applicable requirements**

<span id="page-31-0"></span>**[SWS\_Std\_NA\_00999]** dThese requirements are not applicable to this specification.c*[\(SRS\\_BSW\\_00300,](#page-12-1) [SRS\\_BSW\\_00301,](#page-12-2) [SRS\\_BSW\\_00302,](#page-12-3) [SRS\\_BSW\\_00304,](#page-12-4) [SRS\\_BSW\\_00305,](#page-12-0) [SRS\\_BSW\\_00306,](#page-12-5) [SRS\\_BSW\\_00307,](#page-12-6) [SRS\\_BSW\\_00308,](#page-12-7) [SRS\\_-](#page-12-8) [BSW\\_00309,](#page-12-8) [SRS\\_BSW\\_00310,](#page-12-9) [SRS\\_BSW\\_00312,](#page-12-10) [SRS\\_BSW\\_00314,](#page-13-0) [SRS\\_-](#page-13-1) [BSW\\_00321,](#page-13-1) [SRS\\_BSW\\_00325,](#page-13-2) [SRS\\_BSW\\_00327,](#page-13-3) [SRS\\_BSW\\_00330,](#page-13-4) [SRS\\_-](#page-13-5) [BSW\\_00331,](#page-13-5) [SRS\\_BSW\\_00333,](#page-13-6) [SRS\\_BSW\\_00334,](#page-13-7) [SRS\\_BSW\\_00335,](#page-13-8) [SRS\\_-](#page-13-9) [BSW\\_00342,](#page-13-9) [SRS\\_BSW\\_00343,](#page-13-10) [SRS\\_BSW\\_00341,](#page-13-11) [SRS\\_BSW\\_00346,](#page-14-2) [SRS\\_-](#page-14-3) [BSW\\_00347,](#page-14-3) [SRS\\_BSW\\_00350,](#page-14-4) [SRS\\_BSW\\_00353,](#page-14-5) [SRS\\_BSW\\_00358,](#page-14-6) [SRS\\_-](#page-14-7) [BSW\\_00359,](#page-14-7) [SRS\\_BSW\\_00360,](#page-14-8) [SRS\\_BSW\\_00373,](#page-14-9) [SRS\\_BSW\\_00374,](#page-14-10) [SRS\\_-](#page-14-11) [BSW\\_00377,](#page-14-11) [SRS\\_BSW\\_00378,](#page-14-12) [SRS\\_BSW\\_00379,](#page-15-0) [SRS\\_BSW\\_00401,](#page-16-0) [SRS\\_-](#page-16-1) [BSW\\_00408,](#page-16-1) [SRS\\_BSW\\_00410,](#page-16-2) [SRS\\_BSW\\_00411,](#page-16-3) [SRS\\_BSW\\_00413,](#page-16-4) [SRS\\_-](#page-16-5) [BSW\\_00414,](#page-16-5) [SRS\\_BSW\\_00415,](#page-16-6) [SRS\\_BSW\\_00005,](#page-11-5) [SRS\\_BSW\\_00006,](#page-11-6) [SRS\\_-](#page-11-7) [BSW\\_00007,](#page-11-7) [SRS\\_BSW\\_00009,](#page-11-8) [SRS\\_BSW\\_00010,](#page-11-9) [SRS\\_BSW\\_00160,](#page-11-10) [SRS\\_-](#page-11-2) [BSW\\_00161,](#page-11-2) [SRS\\_BSW\\_00162,](#page-11-11) [SRS\\_BSW\\_00164,](#page-11-12) [SRS\\_BSW\\_00172,](#page-12-11) [SRS\\_-](#page-13-12) [BSW\\_00344,](#page-13-12) [SRS\\_BSW\\_00404,](#page-16-7) [SRS\\_BSW\\_00405,](#page-16-8) [SRS\\_BSW\\_00345,](#page-13-13) [SRS\\_-](#page-11-13) [BSW\\_00159,](#page-11-13) [SRS\\_BSW\\_00167,](#page-12-12) [SRS\\_BSW\\_00171,](#page-12-13) [SRS\\_BSW\\_00170,](#page-12-14) [SRS\\_-](#page-15-1) [BSW\\_00380,](#page-15-1) [SRS\\_BSW\\_00419,](#page-16-9) [SRS\\_BSW\\_00383,](#page-15-2) [SRS\\_BSW\\_00388,](#page-15-3) [SRS\\_-](#page-15-4) [BSW\\_00389,](#page-15-4) [SRS\\_BSW\\_00390,](#page-15-5) [SRS\\_BSW\\_00392,](#page-15-6) [SRS\\_BSW\\_00393,](#page-15-7) [SRS\\_-](#page-15-8) [BSW\\_00394,](#page-15-8) [SRS\\_BSW\\_00395,](#page-15-9) [SRS\\_BSW\\_00396,](#page-15-10) [SRS\\_BSW\\_00397,](#page-15-11) [SRS\\_-](#page-15-12) [BSW\\_00398,](#page-15-12) [SRS\\_BSW\\_00399,](#page-15-13) [SRS\\_BSW\\_00400,](#page-15-14) [SRS\\_BSW\\_00375,](#page-14-13) [SRS\\_-](#page-11-14) [BSW\\_00101,](#page-11-14) [SRS\\_BSW\\_00416,](#page-16-10) [SRS\\_BSW\\_00406,](#page-16-11) [SRS\\_BSW\\_00168,](#page-12-15) [SRS\\_-](#page-16-12) [BSW\\_00407,](#page-16-12) [SRS\\_BSW\\_00423,](#page-17-6) [SRS\\_BSW\\_00424,](#page-17-7) [SRS\\_BSW\\_00425,](#page-17-8) [SRS\\_-](#page-17-9) [BSW\\_00426,](#page-17-9) [SRS\\_BSW\\_00427,](#page-17-10) [SRS\\_BSW\\_00428,](#page-17-11) [SRS\\_BSW\\_00429,](#page-17-12) [SRS\\_-](#page-17-13) [BSW\\_00432,](#page-17-13) [SRS\\_BSW\\_00433,](#page-17-14) [SRS\\_BSW\\_00336,](#page-13-14) [SRS\\_BSW\\_00337,](#page-13-15) [SRS\\_-](#page-14-14) [BSW\\_00369,](#page-14-14) [SRS\\_BSW\\_00339,](#page-13-16) [SRS\\_BSW\\_00422,](#page-17-15) [SRS\\_BSW\\_00417,](#page-16-13) [SRS\\_-](#page-13-17) [BSW\\_00323,](#page-13-17) [SRS\\_BSW\\_00409,](#page-16-14) [SRS\\_BSW\\_00385,](#page-15-15) [SRS\\_BSW\\_00386,](#page-15-16) [SRS\\_-](#page-17-16)*

*[BSW\\_00452,](#page-17-16) [SRS\\_BSW\\_00473,](#page-17-17) [SRS\\_BSW\\_00458,](#page-17-18) [SRS\\_BSW\\_00466\)](#page-17-19)*

32 of 32 Document ID 49: AUTOSAR\_SWS\_StandardTypes