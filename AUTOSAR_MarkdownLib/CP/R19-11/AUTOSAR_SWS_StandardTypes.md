1 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Standard

Types

Added chapter

Editorial changes

behavior)

issues

Final to published

Std\_TransformerError

Changed Document Status from

Header File Cleanup (no impact on

Updated OSEK reference (editorial)

Corrected editorial traceability

Removed chapter(s) on change

Harmonized requirements according

Harmonized traceability

Editorial changes

Editorial changes

documentation

to SWS\_General

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Release Management

Administration

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 49

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

2013-03-15 4.1.1 AUTOSAR

Update of SWS documents for new

traceability mechanism

Removed instanceID from Std-

parameters to have the prefix

Add Module ID for Complex Drivers

Standard\_ReturnType to match the

 A complete overview of definitions and values has been performed to match the requirements in the SRS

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

VersionType

STD\_TYPES

extended

2 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

Administration

Administration

2011-12-22 4.0.3 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-11-28 2.1.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

3 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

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

5 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

<span id="page-4-0"></span>**1 Introduction and functional overview**

platform and compiler independent.

changing from supplier A to B.

This document specifies the AUTOSAR standard types header file. It contains all types that are used across several modules of the basic software and that are

It is strongly recommended that those standard types files are unique within the AUTOSAR community to guarantee unique types and to avoid types changes when

6 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

<span id="page-5-0"></span>**2 Acronyms and abbreviations**

API Application Programming Interface

*Acronym: Description:*

*Abreviation: Description:* STD Standard

AUTOSAR glossary. These must appear in a local glossary.

Acronyms and abbreviations that have a local scope are not contained in the

OSEK/VDX Offene Systeme und deren Schnittstellen für die Elektronik im Kraftfahrzeug

7 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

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

8 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

Many symbols defined in this specification (like OK, NOT\_OK, ON, OFF) are already defined and used within legacy software. These conflicts ('redefinition of existing

software architecture compatibility with legacy software Many types are defined and used exactly in the same way that legacy software does. Legacy software can keep on using the symbols, only the definitions have to be removed and

symbol') are expected, but neglected, because of the following reasons:

1. AUTOSAR has to maintain network compatibility with legacy ECUs, but no

<span id="page-7-0"></span>**4 Constraints and assumptions**

<span id="page-7-2"></span>**4.2 Applicability to car domains**

taken from this file instead.

<span id="page-7-1"></span>**4.1 Limitations**

No limitations.

9 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

The include structures differ between BSW modules which are part of the COM-stack and other modules. BSW modules which is considered part of the COM stack shall include the ComStackTypes.h other modules shall include StandardTypes.h

<span id="page-8-0"></span>**5 Software Architecture**

<span id="page-8-2"></span>**5.2 File structure**

.

<span id="page-8-1"></span>**5.1 Dependencies to other modules**

<span id="page-8-3"></span>**5.2.1 Communication related BSW modules**

ComStackTypes.h

⌋ (SRS\_BSW\_00024)

[SWS\_Std\_00016] ⌈The include file structure shall be as follows:

ComStackTypes.h shall include StandardTypes.h

Communication related basic software modules shall include

SWS\_Std\_00015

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

10 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

<span id="page-9-0"></span>**6 Requirements traceability**

**Requirement Description Satisfied by**

check of the versions of all imported include files

Abstraction Layer (MCAL) shall not be processor and

shall be documented for a defined configuration for all

SRS\_BSW\_00024 - SWS\_Std\_00016 SRS\_BSW\_00059 - SWS\_Std\_00014

variables and hardware in a separate initialization

microcontroller abstraction layer which provides a standardized interface to higher software layers

be done by the Operating System, complex drivers or

information about their dependency from faults, signal

is not required in the ECU shall be configurable at

SRS\_BSW\_00172 The scheduling strategy that is built inside the Basic SWS\_Std\_00999

configuration rules and constraints to enable

SRS\_BSW\_00158 - SWS\_Std\_00999

SRS\_BSW\_00004 All Basic SW Modules shall perform a pre-processor

SRS\_BSW\_00005 Modules of the µC Abstraction Layer (MCAL) may not have hard coded horizontal interfaces

SRS\_BSW\_00006 The source code of software modules above the µC

SRS\_BSW\_00007 All Basic SW Modules written in C language shall

SRS\_BSW\_00009 All Basic SW Modules shall be documented according

SRS\_BSW\_00010 The memory consumption of all Basic SW Modules

SRS\_BSW\_00101 The Basic Software Module shall be able to initialize

SRS\_BSW\_00159 All modules of the AUTOSAR Basic Software shall support a tool based configuration

SRS\_BSW\_00160 Configuration files of AUTOSAR Basic SW module shall be readable for human beings

SRS\_BSW\_00161 The AUTOSAR Basic Software shall provide a

SRS\_BSW\_00162 The AUTOSAR Basic Software shall provide a hardware abstraction layer

SRS\_BSW\_00164 The Implementation of interrupt service routines shall

SRS\_BSW\_00167 All AUTOSAR Basic Software Modules shall provide

SRS\_BSW\_00168 SW components shall be tested by a function defined in a common API in the Basis-SW

SRS\_BSW\_00171 Optional functionality of a Basic-SW component that

SRS\_BSW\_00170 The AUTOSAR SW Components shall provide

qualities, driver demands

conform to the MISRA C 2012 Standard.

compiler dependent.

to a common standard.

supported platforms.

function

modules

plausibility checks

pre-compile-time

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

11 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

Software Modules shall be compatible with the

export information needed by other modules

following data types instead of native C data types

SRS\_BSW\_00305 Data types naming convention SWS\_Std\_00999

SRS\_BSW\_00307 Global variables naming convention SWS\_Std\_00999

all global data with read-only purposes by explicitly

SRS\_BSW\_00310 API naming convention SWS\_Std\_00999 SRS\_BSW\_00312 Shared code shall be reentrant SWS\_Std\_00999

Modules shall be enumerated according specific rules

that are running in interrupt context shall be kept short

SRS\_BSW\_00327 Error values naming convention SWS\_Std\_00999

SRS\_BSW\_00335 Status values naming convention SWS\_Std\_00999 SRS\_BSW\_00336 Basic SW module shall be able to shutdown SWS\_Std\_00999 SRS\_BSW\_00337 Classification of development errors SWS\_Std\_00999 SRS\_BSW\_00339 Reporting of production relevant error status SWS\_Std\_00999

of modules provided as source code and modules

where source code is used and runtime is critical

global data in their header files, but in the C file

strategy used in the system SRS\_BSW\_00300 All AUTOSAR Basic Software Modules shall be

SRS\_BSW\_00301 All AUTOSAR Basic Software Modules shall only import the necessary information

SRS\_BSW\_00302 All AUTOSAR Basic Software Modules shall only

SRS\_BSW\_00304 All AUTOSAR Basic Software Modules shall use the

SRS\_BSW\_00306 AUTOSAR Basic Software Modules shall be compiler

SRS\_BSW\_00308 AUTOSAR Basic Software Modules shall not define

SRS\_BSW\_00309 All AUTOSAR Basic Software Modules shall indicate

SRS\_BSW\_00314 All internal driver modules shall separate the interrupt frame definition from the service routine

SRS\_BSW\_00321 The version numbers of AUTOSAR Basic Software

SRS\_BSW\_00323 All AUTOSAR Basic Software Modules shall check passed API parameters for validity

SRS\_BSW\_00325 The runtime of interrupt service routines and functions

SRS\_BSW\_00330 It shall be allowed to use macros instead of functions

SRS\_BSW\_00331 All Basic Software Modules shall strictly separate error and status information

SRS\_BSW\_00333 For each callback function it shall be specified if it is called from interrupt context or not

SRS\_BSW\_00334 All Basic Software Modules shall provide an XML file that contains the meta data

SRS\_BSW\_00341 Module documentation shall contains all needed

SRS\_BSW\_00342 It shall be possible to create an AUTOSAR ECU out

informations

assigning the const keyword

and platform independent

identified by an unambiguous name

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

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

SWS\_Std\_00999

12 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

provided as object code, even mixed SRS\_BSW\_00343 The unit of time for specification and configuration of

SRS\_BSW\_00346 All AUTOSAR Basic Software Modules shall provide at least a basic set of module files

SRS\_BSW\_00347 A Naming seperation of different instances of BSW

SRS\_BSW\_00348 All AUTOSAR standard types and constants shall be

SRS\_BSW\_00350 All AUTOSAR Basic Software Modules shall allow the

SRS\_BSW\_00353 All integer type definitions of target and compiler

SRS\_BSW\_00357 For success/failure of an API call a standard return

SRS\_BSW\_00358 The return type of init() functions implemented by

SRS\_BSW\_00359 All AUTOSAR Basic Software Modules callback

SRS\_BSW\_00360 AUTOSAR Basic Software Modules callback

SRS\_BSW\_00361 All mappings of not standardized keywords of

SRS\_BSW\_00369 All AUTOSAR Basic Software Modules shall not

SRS\_BSW\_00371 The passing of function pointers as API parameter is

SRS\_BSW\_00373 The main processing function of each AUTOSAR

SRS\_BSW\_00374 All Basic Software Modules shall provide a readable module vendor identification

SRS\_BSW\_00379 All software modules shall provide a module identifier

SRS\_BSW\_00377 A Basic Software Module can return a module

defined convention

specific types

file.

drivers shall be in place

development errors.

single type header

type shall be defined

possible

time unit

Basic SW modules shall be preferably in physical

SRS\_BSW\_00344 BSW Modules shall support link-time configuration SWS\_Std\_00999 SRS\_BSW\_00345 BSW Modules shall support pre-compile configuration SWS\_Std\_00999

placed and organized in a standard type header file

enabling/disabling of detection and reporting of

specific scope shall be placed and organized in a

AUTOSAR Basic Software Modules shall be void

functions shall avoid return types other than void if

compiler specific scope shall be placed and organized

in a compiler specific type and keyword header

return specific development error codes via the API

forbidden for all AUTOSAR Basic Software Modules

Basic Software Module shall be named according the

SRS\_BSW\_00375 Basic Software Modules shall report wake-up reasons SWS\_Std\_00999

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type SWS\_Std\_00999

in the header file and in the module XML description

functions are allowed to have parameters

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

13 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

SRS\_BSW\_00380 Configuration parameters being stored in memory shall be placed into separate c-files

SRS\_BSW\_00383 The Basic Software Module specifications shall

SRS\_BSW\_00388 Containers shall be used to group configuration

SRS\_BSW\_00394 The Basic Software Module specifications shall

SRS\_BSW\_00396 The Basic Software Module specifications shall

parameter/container

SRS\_BSW\_00395 The Basic Software Module specifications shall list all configuration parameter dependencies

SRS\_BSW\_00397 The configuration parameters in pre-compile time are fixed before compilation starts

SRS\_BSW\_00398 The link-time configuration is achieved on object code

SRS\_BSW\_00399 Parameter-sets shall be located in a separate

SRS\_BSW\_00400 Parameter shall be selected from multiple sets of

SRS\_BSW\_00401 Documentation of multiple instances of configuration parameters shall be available

SRS\_BSW\_00405 BSW Modules shall support multiple configuration

SRS\_BSW\_00406 A static status variable denoting if a BSW module is

APIs of the BSW module is called

SRS\_BSW\_00408 All AUTOSAR Basic Software Modules configuration

SRS\_BSW\_00409 All production code error ID symbols are defined by

BSW modules from Dem configuration

SRS\_BSW\_00407 Each BSW module shall provide a function to read

implementation

naming rule

sets

an error

SRS\_BSW\_00386 The BSW shall specify the configuration for detecting

SRS\_BSW\_00381 - SWS\_Std\_00999

SRS\_BSW\_00385 List possible error notifications SWS\_Std\_00999

SRS\_BSW\_00389 Containers shall have names SWS\_Std\_00999 SRS\_BSW\_00390 Parameter content shall be unique within the module SWS\_Std\_00999 SRS\_BSW\_00392 Parameters shall have a type SWS\_Std\_00999 SRS\_BSW\_00393 Parameters shall have a range SWS\_Std\_00999

specify which other configuration files from other modules they use at least in the description

parameters that are defined for the same object

specify the scope of the configuration parameters

specify the supported configuration classes for changing values and multiplicities for each

basis in the stage after compiling and before linking

parameters after code has been loaded and started

SRS\_BSW\_00404 BSW Modules shall support post-build configuration SWS\_Std\_00999

initialized shall be initialized with value 0 before any

out the version information of a dedicated module

parameters shall be named according to a specific

the Dem module and shall be retrieved by the other

segment and shall be loaded after the code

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

14 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

SRS\_BSW\_00410 Compiler switches shall have defined values SWS\_Std\_00999

naming rule for enabling/disabling the existence of the

SRS\_BSW\_00412 - SWS\_Std\_00999

module shall be separated into a dedicated header

error events only after the DEM is fully operational.

implemented as "const" it should be placed into a

describable with the means of the SW-C Template

means to model the defined trigger conditions of

function(s) has to be executed in a specific order or

SRS\_BSW\_00429 Access to OS is restricted SWS\_Std\_00999

functions for read/receive and write/transmit data path

SRS\_BSW\_00441 Naming convention for type, macro and function SWS\_Std\_00011 SRS\_BSW\_00452 Classification of runtime errors SWS\_Std\_00999 SRS\_BSW\_00458 Classification of production errors SWS\_Std\_00999 SRS\_BSW\_00466 Classification of extended production errors SWS\_Std\_00999 SRS\_BSW\_00473 Classification of transient faults SWS\_Std\_00999

called from task bodies provided by the BSW

SRS\_BSW\_00411 All AUTOSAR Basic Software Modules shall apply a

SRS\_BSW\_00413 An index-based accessing of the instances of BSW

SRS\_BSW\_00414 Init functions shall have a pointer to a configuration structure as single parameter

SRS\_BSW\_00415 Interfaces which are provided exclusively for one

SRS\_BSW\_00416 The sequence of modules to be initialized shall be

SRS\_BSW\_00417 Software which is not part of the SW-C shall report

SRS\_BSW\_00422 Pre-de-bouncing of error status information is done

SRS\_BSW\_00423 BSW modules with AUTOSAR interfaces shall be

SRS\_BSW\_00424 BSW module main processing functions shall not be allowed to enter a wait state

SRS\_BSW\_00425 The BSW module description template shall provide

SRS\_BSW\_00426 BSW Modules shall ensure data consistency of data which is shared between BSW modules

SRS\_BSW\_00427 ISR functions shall be defined and documented in the BSW module description template

SRS\_BSW\_00428 A BSW module shall state if its main processing

SRS\_BSW\_00432 Modules should have separate main processing

SRS\_BSW\_00433 Main processing functions are only allowed to be

SRS\_BSW\_00419 If a pre-compile time configuration parameter is

modules shall be done

API

file

configurable

separate c-file

within the DEM

schedulable objects

sequence

Scheduler

15 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

16 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

**[SWS\_Std\_00004]** ⌈It is not allowed to add any project or supplier specific extension to this file. Any extension invalidates the AUTOSAR conformity. ⌋ (SRS\_BSW\_00161)

**[SWS\_Std\_00014]** ⌈The standard types header file shall be protected against

<span id="page-15-0"></span>**7 Functional specification**

<span id="page-15-1"></span>**7.1 General issues**

multiple inclusion:

.. /\*

\*/ ..

#ifndef STD\_TYPES\_H #define STD\_TYPES\_H

\* Contents of file

⌋ (SRS\_BSW\_00059)

#endif /\* STD\_TYPES\_H \*/

17 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

E\_OK 0 see 8.2.1, SWS\_Std\_00006

E\_NOT\_OK 1 see 8.2.1, SWS\_Std\_00006

and the BSW modules. It shall be defined as follows:

typedef uint8 Std\_ReturnType;

0x02-0x3F 2 Available to user specific errors

**[SWS\_Std\_00011]** ⌈The Std\_ReturnType shall normally be used with value E\_OK or E\_NOT\_OK. If those return values are not sufficient user specific values can be defined by using the 6 least specific

For the naming of the user defined values the module prefix shall be used as requested in

Layout of the Std\_ReturnType shall be as stated in the RTE specification. Bit 7 and Bit 8 are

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

bits.

*via* Std\_Types.h

reserved and defined by the RTE specification.

⌋ (SRS\_BSW\_00357,SRS\_BSW\_00441)

⌋(SRS\_BSW\_00357)

SRS\_BSW\_00441

18 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

The data type Std\_TransformerError is a struct which contains the error code and the transformer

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

class to which the error belongs.

*Name* Std\_VersionInfoType

**[SWS\_Std\_00015]**⌈

*Kind* Structure

<span id="page-17-1"></span>**8.1.3 Std\_ Std\_TransformerError**

⌋(SRS\_BSW\_00004)

19 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

*Type* uint16

*Comment* --

*Elements*

*Available* 

*via* Std\_Types.h

⌋(SRS\_BSW\_00004)

**[SWS\_Std\_00015]**⌈

*Kind* Structure

*Elements*

*Name* Std\_VersionInfoType

vendorID

moduleID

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

The Std\_TransformerErrorCode represents a transformer error in the context of a certain transformer chain. The specific meaning of the values of Std\_TransformerErrorCode are always to be seen for the

*Comment* --

specific transformer chain for which the data type represents the transformer error. The values are specified for each transformer class in [26, ASWS Transformer General].

*Comment* --

*Comment* --

*Comment* --

*Comment* --

20 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

the following way (approved within implementation):

#ifndef STATUSTYPEDEFINED #define STATUSTYPEDEFINED

E\_OK 0x00u --

E\_NOT\_OK 0x01u --

Because E\_OK is already defined within OSEK, the symbol E\_OK has to be shared. To avoid name clashes and redefinition problems, the symbols have to be defined in

*Type* uint16

*Type* uint8

*Type* uint8

*Type* uint8

*Description* This type shall be used to request the version of a BSW module using the <Module

*Comment* --

The Std\_TransformerClass represents the transformer class in which the error occurred.

*Comment* --

*Comment* --

*Comment* --

sw\_major\_version

sw\_minor\_version

sw\_patch\_version

*Available* 

*via* Std\_Types.h

<span id="page-19-0"></span>**8.2 Symbol definitions**

*Name* E\_OK, E\_NOT\_OK

<span id="page-19-1"></span>**8.2.1 E\_OK, E\_NOT\_OK**

*Kind* Enumeration

**[SWS\_Std\_00006]**⌈

*Range*

*Description*

⌋(SRS\_BSW\_00004)

name>\_GetVersionInfo() function.

21 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

#define E\_OK 0x00u

#define E\_NOT\_OK 0x01u

#endif

<span id="page-20-0"></span>**8.2.2 STD\_HIGH, STD\_LOW**

*Kind* Enumeration

*Available via* Std\_Types.h

<span id="page-20-1"></span>**8.2.3 STD\_ACTIVE, STD\_IDLE**

*Name* STD\_ACTIVE, STD\_IDLE

*Name* STD\_HIGH, STD\_LOW

*via* Std\_Types.h

⌋(SRS\_BSW\_00357)

**[SWS\_Std\_00007]**⌈

*Available* 

*Range*

*Description*

⌋(SRS\_BSW\_00348)

**[SWS\_Std\_00013]**⌈

*Range*

*Description*

⌋(SRS\_BSW\_00348)

**[SWS\_Std\_00010]**⌈

*Kind* Enumeration

*Available via* Std\_Types.h

<span id="page-20-2"></span>**8.2.4 STD\_ON, STD\_OFF**

typedef unsigned char StatusType; /\* OSEK compliance \*/

STD\_LOW 0x00u --

STD\_HIGH 0x01u --

STD\_IDLE 0x00u --

STD\_ACTIVE 0x01u --

The symbols STD\_ACTIVE and STD\_IDLE shall be defined as follows:

#define STD\_ACTIVE 0x01u /\* Logical state active \*/ #define STD\_IDLE 0x00u /\* Logical state idle \*/

The symbols STD\_HIGH and STD\_LOW shall be defined as follows:

#define STD\_HIGH 0x01u /\* Physical state 5V or 3.3V \*/

#define STD\_LOW 0x00u /\* Physical state 0V \*/

STD\_OFF 0x00u --

STD\_ON 0x01u --

The symbols STD\_ON and STD\_OFF shall be defined as follows:

**STD\_TRANSFORMER\_SERIALIZER, STD\_TRANSFORMER\_SAFETY, STD\_TRANSFORMER\_SECURITY, STD\_TRANSFORMER\_CUSTOM**

STD\_OFF 0x00u --

STD\_ON 0x01u --

The symbols STD\_ON and STD\_OFF shall be defined as follows:

22 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

*Type* uint16

*Type* uint16

*Type* uint8

*Comment* --

*Comment* --

*Name* STD\_ON, STD\_OFF

#define STD\_ON 0x01u #define STD\_OFF 0x00u

<span id="page-21-0"></span>**8.2.5 STD\_TRANSFORMER\_UNSPECIFIED,** 

#define STD\_ON 0x01u #define STD\_OFF 0x00u

*Kind* Enumeration

*Available via* Std\_Types.h

*Name* STD\_ON, STD\_OFF

*Kind* Enumeration

*Available via* Std\_Types.h

*Name* Std\_VersionInfoType

vendorID

moduleID

sw\_major\_version

*Range*

*Description*

⌋(SRS\_BSW\_00348)

**[SWS\_Std\_00010]**⌈

*Range*

*Description*

*Elements*

⌋(SRS\_BSW\_00348)

**[SWS\_Std\_00015]**⌈

*Kind* Structure

23 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

*Description* This type shall be used to request the version of a BSW module using the <Module

*Comment* --

*Type* uint8

*Type* uint8

*Type* uint16

*Type* uint16

*Type* uint8

*Type* uint8

*Type* uint8

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Comment* --

*Description* This type shall be used to request the version of a BSW module using the <Module

*Comment* --

*Comment* --

sw\_minor\_version

sw\_patch\_version

*Available* 

*Elements*

*via* Std\_Types.h

⌋(SRS\_BSW\_00004)

**[SWS\_Std\_00015]**⌈

*Kind* Structure

*Name* Std\_VersionInfoType

vendorID

moduleID

sw\_major\_version

sw\_minor\_version

sw\_patch\_version

name>\_GetVersionInfo() function.

24 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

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

*Available* 

*Elements*

*Available* 

*via* Std\_Types.h

⌋(SRS\_BSW\_00004)

*via* Std\_Types.h

⌋(SRS\_BSW\_00004)

**[SWS\_Std\_00015]**⌈

*Kind* Structure

*Name* Std\_VersionInfoType

vendorID

moduleID

sw\_major\_version

sw\_minor\_version

sw\_patch\_version

name>\_GetVersionInfo() function.

25 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

<span id="page-24-0"></span>**8.3 Function definitions**

Not applicable.

26 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

<span id="page-25-0"></span>**9 Sequence diagrams**

Not applicable.

27 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

<span id="page-26-0"></span>**10 Configuration specification**

Not applicable.

28 of 28 Document ID 49: AUTOSAR\_SWS\_StandardTypes - AUTOSAR confidential -

<span id="page-27-0"></span>**11 Not applicable requirements**

**[SWS\_Std\_00999]** ⌈These requirements are not applicable to this specification.⌋ (SRS\_BSW\_00300, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00304, SRS\_BSW\_00305, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00310, SRS\_BSW\_00312, SRS\_BSW\_00314, SRS\_BSW\_00321, SRS\_BSW\_00325, SRS\_BSW\_00327, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00333, SRS\_BSW\_00334, SRS\_BSW\_00335, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00341, SRS\_BSW\_00346, SRS\_BSW\_00347, SRS\_BSW\_00350, SRS\_BSW\_00353, SRS\_BSW\_00358, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00361, SRS\_BSW\_00371, SRS\_BSW\_00373, SRS\_BSW\_00374, SRS\_BSW\_00377, SRS\_BSW\_00378, SRS\_BSW\_00379, SRS\_BSW\_00401, SRS\_BSW\_00408, SRS\_BSW\_00410, SRS\_BSW\_00411, SRS\_BSW\_00413, SRS\_BSW\_00414, SRS\_BSW\_00415, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00158, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00172, SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00345, SRS\_BSW\_00159, SRS\_BSW\_00167, SRS\_BSW\_00171, SRS\_BSW\_00170, SRS\_BSW\_00380, SRS\_BSW\_00419, SRS\_BSW\_00381, SRS\_BSW\_00412, SRS\_BSW\_00383, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00375, SRS\_BSW\_00101, SRS\_BSW\_00416, SRS\_BSW\_00406, SRS\_BSW\_00168, SRS\_BSW\_00407, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00337, SRS\_BSW\_00369, SRS\_BSW\_00339, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00323, SRS\_BSW\_00409, SRS\_BSW\_00385, SRS\_BSW\_00386,

SRS\_BSW\_00452, SRS\_BSW\_00473, SRS\_BSW\_00458, SRS\_BSW\_00466)