Fixed Design issues with E2E communication protection for

Added TransformerError and

Fixed missing Type definitions

Changed Document Status from

Header File Cleanup (no impact on

Updated OSEK reference (editorial)

Corrected editorial traceability

Removed chapter(s) on change

Harmonized traceability

Editorial changes

Editorial changes

documentation

TransformerForward

Std\_TransformerError

Editorial Changes

Editorial changes

behavior)

issues

Final to published

Added chapter

methods

1 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

**Document Change History**

**Document Title** Specification of Standard

Types

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

2020-11-30 R20-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R20-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 49

2019-11-28 R19-11 AUTOSAR

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

Harmonized requirements according

Update of SWS documents for new

to SWS\_General

VersionType

STD\_TYPES

extended

traceability mechanism

Concretized the published

Legal disclaimer revised

Legal disclaimer revised

Document meta information

 "Advice for users" revised "Revision Information" added

Changed definition of

Legal disclaimer revised

RTE definition.

General.

Initial Release

Small layout adaptations made

Removed instanceID from Std-

parameters to have the prefix

Add Module ID for Complex Drivers

Standard\_ReturnType to match the

 A complete overview of definitions and values has been performed to match the requirements in the SRS

2 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

Administration

Administration

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

3 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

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

5 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

<span id="page-4-0"></span>**1 Introduction and functional overview**

platform and compiler independent.

changing from supplier A to B.

This document specifies the AUTOSAR standard types header file. It contains all types that are used across several modules of the basic software and that are

It is strongly recommended that those standard types files are unique within the AUTOSAR community to guarantee unique types and to avoid types changes when

6 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

<span id="page-5-0"></span>**2 Acronyms and abbreviations**

API Application Programming Interface

*Acronym: Description:*

*Abreviation: Description:* STD Standard

AUTOSAR glossary. These must appear in a local glossary.

Acronyms and abbreviations that have a local scope are not contained in the

OSEK/VDX Offene Systeme und deren Schnittstellen für die Elektronik im Kraftfahrzeug

7 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

AUTOSAR provides a General Specification on Basic Software modules [\[6\]](#page-6-4) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-6-0"></span>**3 Related documentation**

AUTOSAR\_SRS\_BSWGeneral.pdf

[2] General Requirements on SPAL AUTOSAR\_SRS\_SPALGeneral.pdf

[3] Specification of RTE Software AUTOSAR\_SWS\_RTE.pdf

[5] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-6-2"></span>**3.2 Related standards and norms**

required specification for Standard Types.

<span id="page-6-3"></span>**3.3 Related specification**

[1] General Requirements on Basic Software Modules

[4] Basic Software Module Description Template,

<span id="page-6-4"></span>[6] General Specification of Basic Software Modules

[7] OSEK/VDX Operating System, ISO 17356-3: OS

[8] ISO/IEC 9899:1990 Programming Language – C

BSW General), which is also valid for Standard Types.

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

<span id="page-6-1"></span>**3.1 Input documents** 

8 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

Many symbols defined in this specification (like OK, NOT\_OK, ON, OFF) are already defined and used within legacy software. These conflicts ('redefinition of existing

software architecture compatibility with legacy software Many types are defined and used exactly in the same way that legacy software does. Legacy software can keep on using the symbols, only the definitions have to be removed and

symbol') are expected, but neglected, because of the following reasons:

1. AUTOSAR has to maintain network compatibility with legacy ECUs, but no

<span id="page-7-0"></span>**4 Constraints and assumptions**

<span id="page-7-2"></span>**4.2 Applicability to car domains**

taken from this file instead.

<span id="page-7-1"></span>**4.1 Limitations**

No limitations.

9 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

The include structures differ between BSW modules which are part of the COM-stack and other modules. BSW modules which is considered part of the COM stack shall include the ComStackTypes.h other modules shall include StandardTypes.h

<span id="page-8-0"></span>**5 Software Architecture**

<span id="page-8-2"></span>**5.2 File structure**

<span id="page-8-1"></span>**5.1 Dependencies to other modules**

<span id="page-8-3"></span>**5.2.1 Communication related BSW modules**

ComStackTypes.h

⌋ (SRS\_BSW\_00024)

[SWS\_Std\_00030] ⌈The include file structure shall be as follows:

ComStackTypes.h shall include StandardTypes.h

Communication related basic software modules shall include

SWS\_Std\_00015, SWS\_Std\_91003

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00004, SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

10 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

<span id="page-9-0"></span>**6 Requirements traceability**

include files

SRS\_BSW\_00004 All Basic SW Modules shall perform a pre-

SRS\_BSW\_00005 Modules of the µC Abstraction Layer (MCAL)

SRS\_BSW\_00006 The source code of software modules above

SRS\_BSW\_00007 All Basic SW Modules written in C language

SRS\_BSW\_00009 All Basic SW Modules shall be documented

SRS\_BSW\_00010 The memory consumption of all Basic SW

SRS\_BSW\_00101 The Basic Software Module shall be able to

SRS\_BSW\_00159 All modules of the AUTOSAR Basic Software

SRS\_BSW\_00160 Configuration files of AUTOSAR Basic SW

layers

SRS\_BSW\_00161 The AUTOSAR Basic Software shall provide a

SRS\_BSW\_00162 The AUTOSAR Basic Software shall provide a hardware abstraction layer

SRS\_BSW\_00164 The Implementation of interrupt service routines

complex drivers or modules

SRS\_BSW\_00167 All AUTOSAR Basic Software Modules shall

enable plausibility checks

SRS\_BSW\_00168 SW components shall be tested by a function

SRS\_BSW\_00170 The AUTOSAR SW Components shall provide

signal qualities, driver demands

SRS\_BSW\_00171 Optional functionality of a Basic-SW component

shall be done by the Operating System,

provide configuration rules and constraints to

information about their dependency from faults,

defined in a common API in the Basis-SW

that is not required in the ECU shall be configurable at pre-compile-time

initialization function

**Requirement Description Satisfied by**

processor check of the versions of all imported

may not have hard coded horizontal interfaces

the µC Abstraction Layer (MCAL) shall not be

shall conform to the MISRA C 2012 Standard.

Modules shall be documented for a defined configuration for all supported platforms.

SRS\_BSW\_00024 - SWS\_Std\_00030 SRS\_BSW\_00059 - SWS\_Std\_00014

initialize variables and hardware in a separate

SRS\_BSW\_00158 - SWS\_Std\_00999

shall support a tool based configuration

module shall be readable for human beings

microcontroller abstraction layer which provides a standardized interface to higher software

processor and compiler dependent.

according to a common standard.

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00019, SWS\_Std\_00999, SWS\_Std\_91001, SWS\_Std\_91002

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

11 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

SRS\_BSW\_00172 The scheduling strategy that is built inside the

SRS\_BSW\_00300 All AUTOSAR Basic Software Modules shall be

SRS\_BSW\_00301 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00302 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00304 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00306 AUTOSAR Basic Software Modules shall be

SRS\_BSW\_00308 AUTOSAR Basic Software Modules shall not

SRS\_BSW\_00309 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00314 All internal driver modules shall separate the

SRS\_BSW\_00321 The version numbers of AUTOSAR Basic

according specific rules

SRS\_BSW\_00323 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00325 The runtime of interrupt service routines and

SRS\_BSW\_00330 It shall be allowed to use macros instead of

shall be kept short

runtime is critical

SRS\_BSW\_00331 All Basic Software Modules shall strictly

compiler and platform independent

modules

data types

C file

routine

Basic Software Modules shall be compatible

with the strategy used in the system

identified by an unambiguous name

only import the necessary information

only export information needed by other

use the following data types instead of native C

SRS\_BSW\_00305 Data types naming convention SWS\_Std\_00017,

SRS\_BSW\_00307 Global variables naming convention SWS\_Std\_00999

define global data in their header files, but in the

indicate all global data with read-only purposes by explicitly assigning the const keyword

SRS\_BSW\_00310 API naming convention SWS\_Std\_00999 SRS\_BSW\_00312 Shared code shall be reentrant SWS\_Std\_00999

interrupt frame definition from the service

Software Modules shall be enumerated

check passed API parameters for validity

functions that are running in interrupt context

SRS\_BSW\_00327 Error values naming convention SWS\_Std\_00999

functions where source code is used and

separate error and status information

it is called from interrupt context or not

SRS\_BSW\_00334 All Basic Software Modules shall provide an SWS\_Std\_00999

SRS\_BSW\_00333 For each callback function it shall be specified if

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00007, SWS\_Std\_00010, SWS\_Std\_00013

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00005, SWS\_Std\_00006, SWS\_Std\_00011

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

12 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

XML file that contains the meta data

SRS\_BSW\_00341 Module documentation shall contains all needed informations

SRS\_BSW\_00343 The unit of time for specification and

SRS\_BSW\_00344 BSW Modules shall support link-time configuration

configuration

type header file

SRS\_BSW\_00345 BSW Modules shall support pre-compile

SRS\_BSW\_00346 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00347 A Naming seperation of different instances of BSW drivers shall be in place

SRS\_BSW\_00348 All AUTOSAR standard types and constants

SRS\_BSW\_00350 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00357 For success/failure of an API call a standard return type shall be defined

SRS\_BSW\_00358 The return type of init() functions implemented

SRS\_BSW\_00359 All AUTOSAR Basic Software Modules callback

SRS\_BSW\_00360 AUTOSAR Basic Software Modules callback

SRS\_BSW\_00361 All mappings of not standardized keywords of

SRS\_BSW\_00369 All AUTOSAR Basic Software Modules shall not

void

API

void if possible

keyword header

SRS\_BSW\_00353 All integer type definitions of target and

reporting of development errors.

organized in a single type header

SRS\_BSW\_00342 It shall be possible to create an AUTOSAR ECU

preferably in physical time unit

SRS\_BSW\_00335 Status values naming convention SWS\_Std\_00999 SRS\_BSW\_00336 Basic SW module shall be able to shutdown SWS\_Std\_00999 SRS\_BSW\_00337 Classification of development errors SWS\_Std\_00999 SRS\_BSW\_00339 Reporting of production relevant error status SWS\_Std\_00999

> out of modules provided as source code and modules provided as object code, even mixed

configuration of Basic SW modules shall be

provide at least a basic set of module files

shall be placed and organized in a standard

allow the enabling/disabling of detection and

compiler specific scope shall be placed and

by AUTOSAR Basic Software Modules shall be

functions shall avoid return types other than

functions are allowed to have parameters

compiler specific scope shall be placed and organized in a compiler specific type and

return specific development error codes via the

SRS\_BSW\_00371 The passing of function pointers as API SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

13 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

parameter is forbidden for all AUTOSAR Basic

AUTOSAR Basic Software Module shall be named according the defined convention

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type SWS\_Std\_00999

identifier in the header file and in the module

memory shall be placed into separate c-files

specify which other configuration files from other modules they use at least in the

SRS\_BSW\_00381 - SWS\_Std\_00999

SRS\_BSW\_00385 List possible error notifications SWS\_Std\_00999

parameters that are defined for the same object

SRS\_BSW\_00389 Containers shall have names SWS\_Std\_00999

SRS\_BSW\_00392 Parameters shall have a type SWS\_Std\_00999 SRS\_BSW\_00393 Parameters shall have a range SWS\_Std\_00999

list all configuration parameter dependencies

specify the supported configuration classes for changing values and multiplicities for each

object code basis in the stage after compiling

segment and shall be loaded after the code

readable module vendor identification

Software Modules SRS\_BSW\_00373 The main processing function of each

SRS\_BSW\_00374 All Basic Software Modules shall provide a

reasons

specific types

description

module

parameters

SRS\_BSW\_00375 Basic Software Modules shall report wake-up

SRS\_BSW\_00377 A Basic Software Module can return a module

SRS\_BSW\_00379 All software modules shall provide a module

XML description file.

SRS\_BSW\_00380 Configuration parameters being stored in

SRS\_BSW\_00383 The Basic Software Module specifications shall

SRS\_BSW\_00386 The BSW shall specify the configuration for detecting an error

SRS\_BSW\_00388 Containers shall be used to group configuration

SRS\_BSW\_00390 Parameter content shall be unique within the

SRS\_BSW\_00394 The Basic Software Module specifications shall

SRS\_BSW\_00395 The Basic Software Module specifications shall

SRS\_BSW\_00396 The Basic Software Module specifications shall

parameter/container

SRS\_BSW\_00397 The configuration parameters in pre-compile

SRS\_BSW\_00399 Parameter-sets shall be located in a separate

SRS\_BSW\_00398 The link-time configuration is achieved on

and before linking

specify the scope of the configuration

time are fixed before compilation starts

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

14 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

SRS\_BSW\_00400 Parameter shall be selected from multiple sets

SRS\_BSW\_00401 Documentation of multiple instances of

SRS\_BSW\_00404 BSW Modules shall support post-build configuration

SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets

SRS\_BSW\_00406 A static status variable denoting if a BSW

SRS\_BSW\_00407 Each BSW module shall provide a function to

module implementation

SRS\_BSW\_00408 All AUTOSAR Basic Software Modules

SRS\_BSW\_00409 All production code error ID symbols are

SRS\_BSW\_00411 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00413 An index-based accessing of the instances of BSW modules shall be done

SRS\_BSW\_00415 Interfaces which are provided exclusively for

SRS\_BSW\_00416 The sequence of modules to be initialized shall

SRS\_BSW\_00419 If a pre-compile time configuration parameter is

SRS\_BSW\_00422 Pre-de-bouncing of error status information is done within the DEM

SRS\_BSW\_00423 BSW modules with AUTOSAR interfaces shall

SRS\_BSW\_00424 BSW module main processing functions shall

not be allowed to enter a wait state

SRS\_BSW\_00417 Software which is not part of the SW-C shall

existence of the API

SRS\_BSW\_00414 Init functions shall have a pointer to a

header file

be configurable

operational.

Template

a separate c-file

configuration

started

called

of parameters after code has been loaded and

configuration parameters shall be available

module is initialized shall be initialized with value 0 before any APIs of the BSW module is

read out the version information of a dedicated

configuration parameters shall be named according to a specific naming rule

defined by the Dem module and shall be retrieved by the other BSW modules from Dem

SRS\_BSW\_00410 Compiler switches shall have defined values SWS\_Std\_00999

apply a naming rule for enabling/disabling the

SRS\_BSW\_00412 - SWS\_Std\_00999

configuration structure as single parameter

one module shall be separated into a dedicated

report error events only after the DEM is fully

implemented as "const" it should be placed into

be describable with the means of the SW-C

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00028, SWS\_Std\_00029

SWS\_Std\_00022, SWS\_Std\_00024, SWS\_Std\_00025

SWS\_Std\_00023

SWS\_Std\_00024

SWS\_Std\_00026

15 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

SRS\_BSW\_00425 The BSW module description template shall

SRS\_BSW\_00426 BSW Modules shall ensure data consistency of

SRS\_BSW\_00427 ISR functions shall be defined and documented

SRS\_BSW\_00428 A BSW module shall state if its main processing

SRS\_BSW\_00432 Modules should have separate main processing

SRS\_BSW\_00433 Main processing functions are only allowed to

order or sequence

data path

Scheduler

conditions of schedulable objects

provide means to model the defined trigger

data which is shared between BSW modules

in the BSW module description template

function(s) has to be executed in a specific

SRS\_BSW\_00429 Access to OS is restricted SWS\_Std\_00999

functions for read/receive and write/transmit

be called from task bodies provided by the BSW

SRS\_BSW\_00441 Naming convention for type, macro and function SWS\_Std\_00011 SRS\_BSW\_00452 Classification of runtime errors SWS\_Std\_00999 SRS\_BSW\_00458 Classification of production errors SWS\_Std\_00999 SRS\_BSW\_00466 Classification of extended production errors SWS\_Std\_00999 SRS\_BSW\_00473 Classification of transient faults SWS\_Std\_00999 SRS\_Xfrm\_00002 A transformer shall provide fixed interfaces SWS\_Std\_00027,

SRS\_Xfrm\_00004 A transformer shall support error handling SWS\_Std\_00021,

SRS\_Xfrm\_00008 A transformer shall specify its output format SWS\_Std\_00022,

SRS\_Xfrm\_00009 A fixed set of transformer classes shall exist SWS\_Std\_00023

SRS\_Xfrm\_00010 Each transformer class shall provide a fixed set

of abstract errors

SRS\_Xfrm\_00011 A transformer shall belong to a specific transformer class

16 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

**[SWS\_Std\_00004]** ⌈It is not allowed to add any project or supplier specific extension to this file. Any extension invalidates the AUTOSAR conformity. ⌋ (SRS\_BSW\_00161)

**[SWS\_Std\_00014]** ⌈The standard types header file shall be protected against

The section "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-15-0"></span>**7 Functional specification**

<span id="page-15-1"></span>**7.1 General issues**

multiple inclusion:

.. /\*

\*/ ..

#ifndef STD\_TYPES\_H #define STD\_TYPES\_H

\* Contents of file

⌋ (SRS\_BSW\_00059)

#endif /\* STD\_TYPES\_H \*/

<span id="page-15-2"></span>**7.2 Error Classification**

may occur in BSW modules.

<span id="page-15-3"></span>**7.2.1 Development Errors** There are no development errors.

<span id="page-15-4"></span>**7.2.2 Runtime Errors** There are no runtime errors.

<span id="page-15-5"></span>**7.2.3 Transient Faults** There are no transient faults.

<span id="page-15-6"></span>**7.2.4 Production Errors** There are no production errors.

<span id="page-15-7"></span>**7.2.5 Extended Production Errors** There are no extended production errors.

the respective subsections below.

17 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

E\_OK 0 see 8.2.1, SWS\_Std\_00006

E\_NOT\_OK 1 see 8.2.1, SWS\_Std\_00006

and the BSW modules. It shall be defined as follows:

typedef uint8 Std\_ReturnType;

Bit 8 are reserved and defined by the RTE specification.

defined by using the 6 least specific bits.

requested in SRS\_BSW\_00441

0x02-0x3F 2 Available to user specific errors

**[SWS\_Std\_00011]** ⌈The Std\_ReturnType shall normally be used with value E\_OK or E\_NOT\_OK. If those return values are not sufficient user specific values can be

Layout of the Std\_ReturnType shall be as stated in the RTE specification. Bit 7 and

For the naming of the user defined values the module prefix shall be used as

This type can be used as standard API return type which is shared between the RTE

<span id="page-16-0"></span>**8 API specification**

<span id="page-16-1"></span>**8.1 Type definitions**

<span id="page-16-2"></span>**8.1.1 Std\_ReturnType**

*Name* Std\_ReturnType

**[SWS\_Std\_00005]**⌈

*Kind* Type

*from* uint8

*Derived* 

*Range*

*Description*

*Available* 

*via* Std\_Types.h

⌋(SRS\_BSW\_00357)

18 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

⌋ (SRS\_BSW\_00357,SRS\_BSW\_00441)

<span id="page-17-0"></span>**8.1.2 Std\_VersionInfoType**

*Name* Std\_VersionInfoType

vendorID

moduleID

sw\_major\_version

sw\_minor\_version

sw\_patch\_version

name>\_GetVersionInfo() function.

*Type* uint16

*Type* uint16

*Type* uint8

*Type* uint8

*Type* uint8

*Description* This type shall be used to request the version of a BSW module using the <Module

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

**[SWS\_Std\_00015]**⌈

*Kind* Structure

*Elements*

*Available* 

*via* Std\_Types.h

⌋(SRS\_BSW\_00004)

19 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

The data type Std\_TransformerError is a struct which contains the error code and the

<span id="page-18-0"></span>**8.1.3 Std\_TransformerError**

**[SWS\_Std\_00021]**⌈

*Elements*

transformer class to which the error belongs.

*Name* Std\_TransformerError

*Kind* Structure

*Description* --

⌋(SRS\_Xfrm\_00004)

General].

occurred.

**[SWS\_Std\_00024]**⌈

*Kind* Type

*Name* Std\_TransformerClass

*Available via* Std\_Types.h

The data type Std\_TransformerError shall be defined as follows:

errorCode

*Type* uint8

*Type* Std\_TransformerClass

*Comment* --

*Comment* --

The Std\_TransformerErrorCode represents a transformer error in the context of a

The values are specified for each transformer class in [26, ASWS Transformer

The Std\_TransformerClass represents the transformer class in which the error

Std\_TransformerErrorCode are always to be seen for the specific transformer chain

**[SWS\_Std\_00022]**⌈The underlying data type of the type Std\_TransformerErrorCode

**[SWS\_Std\_00023]**⌈The underlying data type of the type Std\_TransformerClass shall

The type Std\_TransformerClass shall be an enumeration with the following elements

transformerClass

certain transformer chain. The specific meaning of the values of

for which the data type represents the transformer error.

shall be uint8.⌋ (SRS\_Xfrm\_00004, SRS\_Xfrm\_00008)

be uint8.⌋(SRS\_Xfrm\_00009,SRS\_Xfrm\_00008)

where each element represents a transformer class:

Transformer of a custom class not standardized by AUTOSAR.

20 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

*Derived* 

*Range*

*Description* --

*via* Std\_Types.h

*Available* 

*from* uint8

STD\_TRANSFORMER\_

STD\_TRANSFORMER\_

STD\_TRANSFORMER\_

STD\_TRANSFORMER\_

STD\_TRANSFORMER\_

CUSTOM

⌋(SRS\_Xfrm\_00004, SRS\_Xfrm\_00010)

UNSPECIFIED 0x00 Transformer of a unspecified transformer class.

SERIALIZER 0x01 Transformer of a serializer class.

SAFETY 0x02 Transformer of a safety class.

SECURITY 0x03 Transformer of a security class.

0x FF

**[SWS\_Std\_00025]**⌈The transformer class STD\_TRANSFORMER\_UNSPECIFIED

shall be used if no transformer error occured.⌋(SRS\_Xfrm\_00004)

21 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

E\_SAFETY\_INVALID\_REP 0x01 Repeat the last used sequence number. E\_SAFETY\_INVALID\_CRC 0x03 Generate a deliberately wrong CRC. E\_SAFETY\_INVALID\_SEQ 0x02 Use a wrong sequence number.

**[SWS\_Std\_00026]**⌈The mapping from transformerClass of

⌋(SRS\_Xfrm\_00011)

*Elements*

<span id="page-20-0"></span>**8.1.4 Std\_TransformerForward**

**[SWS\_Std\_00027]**{DRAFT} ⌈

*Kind* Structure

*Description* --

⌋(SRS\_Xfrm\_00002)

as follows:

*Available via* Std\_Types.h

TransformationTechnology to value of data type Std\_TransformerClass shall be:

The data type Std\_TransformerForward is a struct which contains the forwarded

*Type* Std\_TransformerForwardCode

*Type* Std\_TransformerClass

The Std\_TransformerForward represents a forwarded transformer status in the context of a certain transformer chain. The specific meaning of the values of

Std\_TransformerForward are always to be seen for the specific transformer chain for

[**SWS\_Std\_00028**]{DRAFT}⌈A safety transformer shall handle the forwarded status

E\_OK 0x00 No specific error to be injected

transformerClass serializer - STD\_TRANSFORMER\_SERIALIZER

 transformerClass safety - STD\_TRANSFORMER\_SAFETY transformerClass security - STD\_TRANSFORMER\_SECURITY transformerClass custom - STD\_TRANSFORMER\_CUSTOM

status and the transformer class to which the forwarded status applies.

The data type Std\_TransformerForward shall be defined as follows:

*Comment* --

*Comment* --

**Tags:**atp.Status=draft

which the data type represents the transformer status.

**Error Name Error Code Description**

transformerClass

*Name* Std\_TransformerForward (draft)

errorCode

22 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

**[SWS\_Std\_00017]** ⌈The Std\_MessageTypeType shall be used ot encode the different types of messages exchanged in AUTOSAR. - Currently this encoding is

*Description* This type is used to encode the different type of messages. - Currently this encoding

STD\_MESSAGETYPE\_REQUEST 0x00 Message type for a request

STD\_MESSAGETYPE\_RESPONSE 0x01 Message type for a response

0x02-0x3F 0x02 reserverd for future message type

is limited to the distinction between requests and responses in C/S communication.

message

message

The underlying data type of the type Std\_TransformerForwardCode shall be uint8:

E\_OK 0x00 --

E\_SAFETY\_INVALID\_REP 0x01 --

E\_SAFETY\_INVALID\_SEQ 0x02 --

E\_SAFETY\_INVALID\_CRC 0x03 --

*Name* Std\_TransformerForwardCode (draft)

**Tags:**atp.Status=draft

⌋(SRS\_Xfrm\_00002)

*Range*

**[SWS\_Std\_00029]**{DRAFT} ⌈

*Kind* Type

*Derived from* uint8

*Description* --

⌋(SRS\_Xfrm\_00002)

**[SWS\_Std\_91001]**⌈

*Kind* Type

*from* uint8

*Derived* 

*Range*

*Available* 

*via* Std\_Types.h

⌋(SRS\_BSW\_00305)

*Available via* Std\_Types.h

<span id="page-21-0"></span>**8.1.5 Std\_MessageTypeType**

*Name* Std\_MessageTypeType

23 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

limited to the distinction between requests and responses in C/S communication.⌋

Note: In future AUTOSAR release, the literals for this type may be extended with

STD\_MESSAGERESULT\_OK 0x00 STD\_MESSAGERESULT\_OK

STD\_MESSAGERESULT\_ERROR 0x01 Messageresult for an ERROR

This type is used to encode different types of results for response messages. - Currently this encoding is limited to the distinction between OK and ERROR

**[SWS\_Std\_00019]** ⌈The Std\_MessageResultType shall be used ot encode the different types of results for response messages. - Currently this encoding is limited

Note: In future AUTOSAR release, the literals for this type may be extended with

to the distinction between OK and ERROR responses.⌋ (SRS\_BSW\_00305)

0x02-0x3F 0x02 reserverd for future message results

response

(SRS\_BSW\_00305)

**[SWS\_Std\_91002]**⌈

*Kind* Type

*from* uint8

*Derived* 

*Range*

*Description*

*Available* 

additional message types.

<span id="page-22-0"></span>**8.1.6 Std\_MessageResultType**

*Name* Std\_MessageResultType

responses.

*via* Std\_Types.h

additional result types.

⌋(SRS\_BSW\_00305)

24 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

*Range* E\_OK 0x00u --

<span id="page-23-0"></span>**8.1.7 Std\_ExtractProtocolHeaderFieldsType**

Std\_ExtractProtocolHeaderFieldsType

bufferLength Length of the buffer

RESPONSE and OK and ERROR).

 Std\_MessageTypeType\* messageType, Std\_MessageResultType\* messageResult

stored by the transformer

transformers protocol header).

 const uint8\* buffer, uint32 bufferLength,

Std\_ReturnType (\*Std\_ExtractProtocolHeaderFieldsType) (

buffer Buffer allocated by the RTE, where the transformed data has to be

messageType Canonical representation of the message type (extracted from the

messageResult Canonical representation of the message result type (extracted from the transformers protocol header).

Type for the function pointer to extract the relevant protocol header fields of the message and the type of the message result of a transformer. - At the time being, this is limited to the types used for C/S communication (i.e., REQUEST and

**[SWS\_Std\_91003]**⌈

*Kind* Function Pointer

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Service Name*

*Syntax*

*Parameters* 

*Parameters* 

*Parameters* 

*Description*

*(out)*

*(inout)* None

*Return value* Std\_Return-

*Available via* Std\_Types.h

<span id="page-23-1"></span>**8.2 Symbol definitions**

*Name* E\_OK, E\_NOT\_OK

<span id="page-23-2"></span>**8.2.1 E\_OK, E\_NOT\_OK**

*Kind* Enumeration

⌋(SRS\_BSW\_00004)

**[SWS\_Std\_00006]**⌈

Type --

*(in)*

E\_NOT\_OK 0x01u --

the following way (approved within implementation):

typedef unsigned char StatusType; /\* OSEK compliance \*/

#ifndef STATUSTYPEDEFINED #define STATUSTYPEDEFINED

#define E\_OK 0x00u

#define E\_NOT\_OK 0x01u

#endif

<span id="page-24-0"></span>**8.2.2 STD\_HIGH, STD\_LOW**

*Kind* Enumeration

*Available via* Std\_Types.h

<span id="page-24-1"></span>**8.2.3 STD\_ACTIVE, STD\_IDLE**

*Name* STD\_ACTIVE, STD\_IDLE

*Name* STD\_HIGH, STD\_LOW

*via* Std\_Types.h

⌋(SRS\_BSW\_00357)

**[SWS\_Std\_00007]**⌈

Because E\_OK is already defined within OSEK, the symbol E\_OK has to be shared. To avoid name clashes and redefinition problems, the symbols have to be defined in

STD\_LOW 0x00u --

STD\_HIGH 0x01u --

STD\_IDLE 0x00u --

STD\_ACTIVE 0x01u --

The symbols STD\_ACTIVE and STD\_IDLE shall be defined as follows:

The symbols STD\_HIGH and STD\_LOW shall be defined as follows:

#define STD\_HIGH 0x01u /\* Physical state 5V or 3.3V \*/

#define STD\_LOW 0x00u /\* Physical state 0V \*/

*Description*

*Available* 

*Range*

*Description*

⌋(SRS\_BSW\_00348)

**[SWS\_Std\_00013]**⌈

*Range*

*Description*

⌋(SRS\_BSW\_00348)

*Kind* Enumeration

*Available via* Std\_Types.h

25 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

#define STD\_ACTIVE 0x01u /\* Logical state active \*/ #define STD\_IDLE 0x00u /\* Logical state idle \*/

26 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

STD\_OFF 0x00u --

STD\_ON 0x01u --

The symbols STD\_ON and STD\_OFF shall be defined as follows:

<span id="page-25-0"></span>**8.2.4 STD\_ON, STD\_OFF**

*Kind* Enumeration

*Available via* Std\_Types.h

<span id="page-25-1"></span>**8.3 Function definitions**

*Name* STD\_ON, STD\_OFF

#define STD\_ON 0x01u #define STD\_OFF 0x00u

**[SWS\_Std\_00010]**⌈

*Range*

*Description*

⌋(SRS\_BSW\_00348)

Not applicable.

27 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

<span id="page-26-0"></span>**9 Sequence diagrams**

Not applicable.

28 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

<span id="page-27-0"></span>**10 Configuration specification**

Not applicable.

29 of 29 Document ID 49: AUTOSAR\_SWS\_StandardTypes

<span id="page-28-0"></span>**11 Not applicable requirements**

**[SWS\_Std\_00999]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00300, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00304, SRS\_BSW\_00305, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00310, SRS\_BSW\_00312, SRS\_BSW\_00314, SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00327, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00333, SRS\_BSW\_00334, SRS\_BSW\_00335, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00341, SRS\_BSW\_00346, SRS\_BSW\_00347, SRS\_BSW\_00350, SRS\_BSW\_00353, SRS\_BSW\_00358, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00361, SRS\_BSW\_00371, SRS\_BSW\_00373, SRS\_BSW\_00374, SRS\_BSW\_00377, SRS\_BSW\_00378, SRS\_BSW\_00379, SRS\_BSW\_00401, SRS\_BSW\_00408, SRS\_BSW\_00410, SRS\_BSW\_00411, SRS\_BSW\_00413, SRS\_BSW\_00414, SRS\_BSW\_00415, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00158, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00172, SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00345, SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_00171, SRS\_BSW\_00170, SRS\_BSW\_00380, SRS\_BSW\_00419, SRS\_BSW\_00381, SRS\_BSW\_00412, SRS\_BSW\_00383, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00375, SRS\_BSW\_00101, SRS\_BSW\_00416, SRS\_BSW\_00406, SRS\_BSW\_00168, SRS\_BSW\_00407, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00337, SRS\_BSW\_00369, SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00323, SRS\_BSW\_00409, SRS\_BSW\_00385, SRS\_BSW\_00386,

SRS\_BSW\_00452, SRS\_BSW\_00473, SRS\_BSW\_00458, SRS\_BSW\_00466)