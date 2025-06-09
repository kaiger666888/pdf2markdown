1 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

**Document Change History**

Abstraction

Document Title Specification of Compiler

No content changes

Final to published

Editorial changes

Editorial changes

memory classes

traceability

Changed Document Status from

Clarification regarding module

 Removed chapter 'Variants' Removed obsolete elements

Cleanup the requirements

behind the symbol

with artifacts

Editorial changes

documentation

Clarify the list of compiler symbols

 Rework the document structure in order to follow TMPS\_SRS\_SWS and replace hardcoded diagrams

Remove all MISRA/ C/ C++ related

 Correct the unresolved references that point in SRS\_BSWGeneral

Removed chapter(s) on change

statements and references

 The compiler symbol definitions are not allowed to contain any value

specific memory classes and global

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release

Release Management

Release Management

Release Management

Management

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 51

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

2013-10-31 4.1.2 AUTOSAR

Added abstraction macro

pointer to a function

Reworked Configuration

and 'FUNC\_P2VAR'

(for register access)

Put more emphasize on

COMPILER044

Components

been removed

functions

The declaration keyword

Legal disclaimer revised

Legal disclaimer revised

Specification

CONSTP2FUNC for a constant

 Improved consistency to Memory Mapping (several MemMap.h files)

Added macros 'FUNC\_P2CONST'

Added pointer class 'REGSPACE'

Updated the compiler symbols list

SwComponentType's name in SWS\_COMPILER\_00054,

 Corrected compiler used in the example (chapter 7.1.5)

example (chapter 7.1.5)

Corrected include structure in the

Compiler Abstraction has been

"STATIC" declaration keyword has

"LOCAL\_INLINE" has been added for implementation of "static inline"-

extended to be suitable for Software

**Document Change History**

**Date Release Changed by Change Description**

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

2 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

Keyword "\_STATIC\_" has been

Keyword "\_INLINE\_" has been

Keyword "TYPEDEF" has been

for use in type definitions Document meta information

Small layout adaptations made

Change: [SWS\\_COMPILER\\_00040](#page-21-0)

added as empty memory qualifier

renamed to "STATIC"

renamed to "INLINE"

extended

Initial Release

 Add: [COMPILER058](#page-34-0) Add: COMPILER057

 Legal disclaimer revised Release Notes added "Advice for users" revised "Revision Information" added

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2007-12-21 3.0.1 AUTOSAR

2007-01-24 2.1.15 AUTOSAR

2006-05-16 2.0 AUTOSAR

3 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

**Disclaimer**

in writing from the publisher.

work.

4 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the companies that have contributed to it shall not be liable for any use of the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission

The work has been developed for automotive applications only. It has neither been

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

this work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

7 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

<span id="page-6-0"></span>**1 Introduction and functional overview**

the requirement of platform independency of source code.

problems) the project will suffer from an increased code size.

This document specifies a three-step concept:

set-up of the build scenario.

declarations.

a define.

This document specifies macros for the abstraction of compiler specific keywords

Mainly compilers for 16-bit platforms (e.g. Cosmic and Metrowerks for S12X or Tasking for ST10) are using special keywords to cope with properties of the microcontroller architecture caused by the limited 16 bit addressing range. Features like paging and extended addressing (to reach memory beyond the 64k border) are not chosen automatically by the compiler, if the memory model is not adjusted to 'large' or 'huge'. The location of data and code has to be selected explicitly by special keywords. Those keywords, if directly used within the source code, would make it necessary to port the software to each new microcontroller family and would prohibit

If the memory model is switched to 'large' or 'huge' by default (to circumvent these

1. The file Compiler.h provides macros for the encapsulation of definitions and

2. Each single module has to distinguish between at least the following different memory classes and pointer classes. Each of these classes is represented by

3. The file Compiler\_Cfg.h allows to configure these defines with the appropriate compiler specific keywords according to the modules description and memory

used for addressing data and code within declarations and definitions.

8 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

*Acronym: Description:*

AUTOSAR glossary. These must appear in a local glossary.

Acronyms and abbreviations that have a local scope are not contained in the

Large, huge Memory model configuration of the microcontroller's compiler. By default, all access

Tiny, small Memory model configuration of the microcontroller's compiler. By default, all access

far Compiler keyword for extended/paged addressing scheme (for data and code that

near Compiler keyword for normal addressing scheme (for data and code that is within

Only data and code within the addressing range of the platform's architecture is

may be outside the normal addressing scheme of the platform's architecture).

mechanisms are using extended/paged addressing.

the addressing range of the platform's architecture).

mechanisms are using normal addressing.

reachable (e.g. 64k on a 16 bit architecture).

Some compilers are using the term 'huge' instead of 'far'.

9 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

<span id="page-8-0"></span>**3 Related documentation**

[1] List of Basic Software Modules,

<span id="page-8-2"></span>[3] Layered Software Architecture,

[6] ARM ADS compiler manual

[8] TASKING for ST10 V8.5:

V5.16

<span id="page-8-3"></span>[4] Specification of ECU Configuration,

[7] GreenHills MULTI for V850 V4.0.5:

[10] TASKING for TriCore TC1796 V2.0R1:

Motorola HC12 Assembler, 2.6.2004 Motorola HC12 Compiler, 2.6.2004

AUTOSAR\_SWS\_BSWGeneral.pdf

AUTOSAR\_SWS\_MemoryMapping.pdf

[13] Specification of Memory Mapping

[12] General Specification of Basic Software Modules

Smart Linker, 2.4.2004

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

[2] General Requirements on Basic Software Modules,

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[5] Cosmic C Cross Compiler User's Guide for Motorola MC68HC12,V4.5

Building Applications for Embedded V800, V4.0, 30.1.2004

C166/ST10 v8.5 C Cross-Compiler User's Manual, V5.16

[9] Wind River (Diab Data) for PowerPC Version 5.2.1:

C166/ST10 v8.5 C Cross-Assembler, Linker/Locator, Utilities User's Manual,

Wind River Compiler for Power PC - Getting Started, Edition 2, 8.5.2004 Wind River Compiler for Power PC - User's Guide, Edition 2, 11.5.2004

TriCore v2.0 C Cross-Compiler, Assembler, Linker User's Guide, V1.2

[11] Metrowerks CodeWarrior 4.0 for Freescale HC9S12X/XGATE (V5.0.25):

<span id="page-8-1"></span>**3.1 Input documents**

<span id="page-9-0"></span>**3.2 Related specification**

10 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

AUTOSAR provides a General Specification on Basic Software modules [12] (SWS

Thus, the specification SWS BSW General shall be considered as additional and

BSW General), which is also valid for Compiler Abstraction.

required specification for Compiler Abstraction.

11 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

During specification of abstraction and validation of concept, the compilers listed in chapter [3.1](#page-8-1) has been considered. If any other compiler requires keywords that cannot be mapped to the mechanisms described in this specification this compiler will not be supported by AUTOSAR. In this case, the compiler vendor has to adapt its

If the physically existing memory is larger than the logically addressable memory in either code space or data space and more than the logically addressable space is used, logical addresses have to be re-used. The C language (and other languages

No restrictions. The compiler abstraction file does not implement any functionality,

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-2"></span>as well) cannot cope with this situation.

**4.2 Applicability to car domains**

**4.3 Applicability to safety related environments**

<span id="page-10-1"></span>**4.1 Limitations**

compiler.

<span id="page-10-3"></span>No restrictions.

only symbols and macros.

12 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

<span id="page-11-0"></span>**5 Dependencies to other modules**

«includes»

<span id="page-11-1"></span>⌋ (SRS\_BSW\_00328, SRS\_BSW\_00384)

**5.1 File structure**

«header» Compiler.h

«header» Compiler\_Cfg.h

linked to each other.

(pointers, variables, function etc.).

assigned to which memory section.

can define sections for optimizing the source code.

«includes»

**[SWS\_COMPILER\_00048]** ⌈ The SWS Compiler Abstraction is applicable for each AUTOSAR basic software module and application software components. Therefore, the implementation of the memory class (memclass) and pointer class (ptrclass) macro parameters (see [SWS\\_COMPILER\\_00040\)](#page-21-0) shall fulfill the implementation and configuration specific needs of each software module in a specific build scenario.

> «header» Std\_Types.h

**Figure 1: Include structure of Compiler.h**

The following notes shall describe the connections to modules, which are indirectly

Note 1: The compiler abstraction is used to configure the reachability of elements

Note 2: The memory mapping is used to perform the sectioning of memory. The user

Note 3: The linker settings are responsible with the classification which elements are

SWS\_COMPILER\_00001

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00010, SWS\_COMPILER\_00035, SWS\_COMPILER\_00036

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

13 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

<span id="page-12-0"></span>**6 Requirements traceability**

SRS\_BSW\_00003 All software modules shall

SRS\_BSW\_00004 All Basic SW Modules shall

include files

SRS\_BSW\_00005 Modules of the µC Abstraction

interfaces

SRS\_BSW\_00006 The source code of software

dependent.

SRS\_BSW\_00007 All Basic SW Modules written

SRS\_BSW\_00009 All Basic SW Modules shall be

SRS\_BSW\_00010 The memory consumption of

platforms.

SRS\_BSW\_00161 The AUTOSAR Basic Software

SRS\_BSW\_00162 The AUTOSAR Basic Software

abstraction layer

layers

SRS\_BSW\_00164 The Implementation of

modules

SRS\_BSW\_00167 All AUTOSAR Basic Software

common standard.

provide version and identification information

The requirements above are derived from SRS\_BSWGeneral.

perform a pre-processor check of the versions of all imported

Layer (MCAL) may not have hard coded horizontal

Abstraction Layer (MCAL) shall not be processor and compiler

in C language shall conform to the MISRA C 2012 Standard.

documented according to a

all Basic SW Modules shall be documented for a defined configuration for all supported

shall provide a microcontroller abstraction layer which provides a standardized interface to higher software

shall provide a hardware

Modules shall provide configuration rules and constraints to enable

interrupt service routines shall be done by the Operating System, complex drivers or

SRS\_BSW\_00158 - SWS\_COMPILER\_00999

modules above the µC

**Requirement Description Satisfied by**

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00010, SWS\_COMPILER\_00035, SWS\_COMPILER\_00036, SWS\_COMPILER\_00058

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00023, SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

plausibility checks

tested by a function defined in a common API in the Basis-

Components shall provide information about their

dependency from faults, signal qualities, driver demands

Basic-SW component that is not required in the ECU shall be configurable at pre-compile-

built inside the Basic Software Modules shall be compatible with the strategy used in the

Modules shall be identified by an unambiguous name

Modules shall only import the

SRS\_BSW\_00305 Data types naming convention SWS\_COMPILER\_00999

Modules shall be compiler and

Modules shall not define global data in their header files, but in

SRS\_BSW\_00310 API naming convention SWS\_COMPILER\_00999 SRS\_BSW\_00312 Shared code shall be reentrant SWS\_COMPILER\_00999

Modules shall indicate all global data with read-only purposes by explicitly assigning the const keyword

separate the interrupt frame definition from the service

necessary information

platform independent

Modules shall only export information needed by other

SRS\_BSW\_00168 SW components shall be

SW

SRS\_BSW\_00171 Optional functionality of a

time

SRS\_BSW\_00172 The scheduling strategy that is

system

SRS\_BSW\_00300 All AUTOSAR Basic Software

SRS\_BSW\_00301 All AUTOSAR Basic Software

SRS\_BSW\_00302 All AUTOSAR Basic Software

modules

SRS\_BSW\_00306 AUTOSAR Basic Software

SRS\_BSW\_00307 Global variables naming convention

SRS\_BSW\_00308 AUTOSAR Basic Software

the C file

SRS\_BSW\_00309 All AUTOSAR Basic Software

SRS\_BSW\_00314 All internal driver modules shall

routine

SRS\_BSW\_00170 The AUTOSAR SW

14 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00048

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00050

SRS\_BSW\_00323 All AUTOSAR Basic Software

SRS\_BSW\_00325 The runtime of interrupt service

convention

SRS\_BSW\_00328 All AUTOSAR Basic Software

SRS\_BSW\_00330 It shall be allowed to use

SRS\_BSW\_00331 All Basic Software Modules

SRS\_BSW\_00333 For each callback function it

SRS\_BSW\_00334 All Basic Software Modules

convention

SRS\_BSW\_00336 Basic SW module shall be able to shutdown

relevant error status

contains all needed

AUTOSAR ECU out of modules provided as source code and modules provided as object code, even mixed

link-time configuration

specification and configuration of Basic SW modules shall be preferably in physical time unit

Modules shall provide at least a basic set of module files

different instances of BSW drivers shall be in place

SRS\_BSW\_00335 Status values naming

SRS\_BSW\_00339 Reporting of production

SRS\_BSW\_00343 The unit of time for

SRS\_BSW\_00344 BSW Modules shall support

SRS\_BSW\_00346 All AUTOSAR Basic Software

SRS\_BSW\_00347 A Naming seperation of

SRS\_BSW\_00341 Module documentation shall

informations

SRS\_BSW\_00342 It shall be possible to create an

SRS\_BSW\_00327 Error values naming

shall be kept short

runtime is critical

status information

Modules shall avoid the duplication of code

macros instead of functions where source code is used and

shall strictly separate error and

shall be specified if it is called from interrupt context or not

shall provide an XML file that contains the meta data

Modules shall check passed API parameters for validity

routines and functions that are running in interrupt context

15 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

SWS\_COMPILER\_00003, SWS\_COMPILER\_00004

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00003, SWS\_COMPILER\_00004, SWS\_COMPILER\_00006, SWS\_COMPILER\_00013, SWS\_COMPILER\_00026, SWS\_COMPILER\_00031, SWS\_COMPILER\_00032, SWS\_COMPILER\_00039, SWS\_COMPILER\_00040, SWS\_COMPILER\_00041, SWS\_COMPILER\_00042, SWS\_COMPILER\_00046, SWS\_COMPILER\_00047, SWS\_COMPILER\_00053, SWS\_COMPILER\_00055, SWS\_COMPILER\_00057, SWS\_COMPILER\_00060, SWS\_COMPILER\_00061, SWS\_COMPILER\_00062, SWS\_COMPILER\_00063, SWS\_COMPILER\_00064, SWS\_COMPILER\_00065

SWS\_COMPILER\_00999

SRS\_BSW\_00348 All AUTOSAR standard types

SRS\_BSW\_00350 All AUTOSAR Basic Software

errors.

SRS\_BSW\_00351 Encapsulation of compiler

objects

header

SRS\_BSW\_00358 The return type of init()

SRS\_BSW\_00357 For success/failure of an API

SRS\_BSW\_00359 All AUTOSAR Basic Software

SRS\_BSW\_00360 AUTOSAR Basic Software

SRS\_BSW\_00361 All mappings of not

shall be defined

SRS\_BSW\_00353 All integer type definitions of

type header file

and constants shall be placed and organized in a standard

Modules shall allow the enabling/disabling of detection and reporting of development

specific methods to map

target and compiler specific scope shall be placed and organized in a single type

call a standard return type

functions implemented by AUTOSAR Basic Software Modules shall be void

Modules callback functions shall avoid return types other

Modules callback functions are allowed to have parameters

standardized keywords of compiler specific scope shall be placed and organized in a compiler specific type and

than void if possible

keyword header

SRS\_BSW\_00369 All AUTOSAR Basic Software

Modules shall not return

16 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00030

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00048

SWS\_COMPILER\_00999

SWS\_COMPILER\_00040, SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

specific development error

pointers as API parameter is forbidden for all AUTOSAR Basic Software Modules

of each AUTOSAR Basic Software Module shall be named according the defined

shall provide a readable module vendor identification

report wake-up reasons

return a module specific types

being stored in memory shall be placed into separate c-files

specifications shall specify which other configuration files from other modules they use at

specifications shall specify at least in the description which other modules they require

configuration for detecting an

parameters that are defined for

SRS\_BSW\_00389 Containers shall have names SWS\_COMPILER\_00999

SRS\_BSW\_00392 Parameters shall have a type SWS\_COMPILER\_00999 SRS\_BSW\_00393 Parameters shall have a range SWS\_COMPILER\_00999

SRS\_BSW\_00395 The Basic Software Module SWS\_COMPILER\_00999

SRS\_BSW\_00385 List possible error notifications SWS\_COMPILER\_00999

least in the description

codes via the API

SRS\_BSW\_00371 The passing of function

SRS\_BSW\_00373 The main processing function

convention

SRS\_BSW\_00374 All Basic Software Modules

SRS\_BSW\_00375 Basic Software Modules shall

SRS\_BSW\_00377 A Basic Software Module can

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type

SRS\_BSW\_00380 Configuration parameters

SRS\_BSW\_00383 The Basic Software Module

SRS\_BSW\_00384 The Basic Software Module

SRS\_BSW\_00386 The BSW shall specify the

SRS\_BSW\_00388 Containers shall be used to

SRS\_BSW\_00390 Parameter content shall be

SRS\_BSW\_00394 The Basic Software Module

parameters

group configuration

unique within the module

specifications shall specify the scope of the configuration

the same object

error

17 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00059, SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

specifications shall list all configuration parameter

specifications shall specify the supported configuration classes for changing values and multiplicities for each parameter/container

achieved on object code basis in the stage after compiling

located in a separate segment and shall be loaded after the

dependencies

SRS\_BSW\_00396 The Basic Software Module

SRS\_BSW\_00398 The link-time configuration is

SRS\_BSW\_00399 Parameter-sets shall be

code

SRS\_BSW\_00400 Parameter shall be selected

SRS\_BSW\_00401 Documentation of multiple

SRS\_BSW\_00403 The Basic Software Module

SRS\_BSW\_00404 BSW Modules shall support

SRS\_BSW\_00405 BSW Modules shall support

SRS\_BSW\_00406 A static status variable

SRS\_BSW\_00407 Each BSW module shall

and before linking

from multiple sets of parameters after code has been loaded and started

instances of configuration parameters shall be available

post-build configuration

multiple configuration sets

denoting if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

provide a function to read out the version information of a

dedicated module implementation

Modules configuration parameters shall be named according to a specific naming

symbols are defined by the Dem module and shall be retrieved by the other BSW

SRS\_BSW\_00408 All AUTOSAR Basic Software

rule

SRS\_BSW\_00409 All production code error ID

specifications shall specify for each parameter/container whether it supports different values or multiplicity in different configuration sets

18 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

modules from Dem configuration SRS\_BSW\_00410 Compiler switches shall have defined values

existence of the API

Modules shall apply a naming rule for enabling/disabling the

the instances of BSW modules

pointer to a configuration structure as single parameter

exclusively for one module shall be separated into a dedicated header file

the SW-C shall report error events only after the DEM is

configuration parameter is implemented as "const" it should be placed into a

information is done within the

interfaces shall be describable with the means of the SW-C

functions shall not be allowed

template shall provide means to model the defined trigger conditions of schedulable

data consistency of data which is shared between BSW

and documented in the BSW

be initialized shall be

SRS\_BSW\_00412 - SWS\_COMPILER\_00999

SRS\_BSW\_00411 All AUTOSAR Basic Software

SRS\_BSW\_00413 An index-based accessing of

SRS\_BSW\_00414 Init functions shall have a

SRS\_BSW\_00415 Interfaces which are provided

SRS\_BSW\_00416 The sequence of modules to

SRS\_BSW\_00417 Software which is not part of

SRS\_BSW\_00419 If a pre-compile time

configurable

fully operational.

separate c-file

SRS\_BSW\_00422 Pre-de-bouncing of error status

SRS\_BSW\_00423 BSW modules with AUTOSAR

Template

SRS\_BSW\_00424 BSW module main processing

SRS\_BSW\_00425 The BSW module description

objects

SRS\_BSW\_00426 BSW Modules shall ensure

modules

SRS\_BSW\_00427 ISR functions shall be defined

to enter a wait state

DEM

shall be done

19 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00054, SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00004, SWS\_COMPILER\_00055

module description template

main processing function(s) has to be executed in a specific order or sequence

main processing functions for read/receive and write/transmit

only allowed to be called from task bodies provided by the

requirements from Other

a parameter of category DATA\_REFERENCE shall be

in order to harmonize BSW

components shall be invoked

concurrently execute a service offered by a BSW module in

Application software

by the Basis SW

different partitions

generic module

SRS\_BSW\_00464 File names shall be considered

are used

modules shall satisfy all interfaces requested by the

Interfaces shall have unique requirement Id / number

case sensitive regardless of the filesystem in which they

Autosar Application Software shall return a Std\_ReturnType

SRS\_BSW\_00452 Classification of runtime errors SWS\_COMPILER\_00999

SRS\_BSW\_00429 Access to OS is restricted SWS\_COMPILER\_00999

SRS\_BSW\_00428 A BSW module shall state if its

SRS\_BSW\_00432 Modules should have separate

data path

SRS\_BSW\_00433 Main processing functions are

SRS\_BSW\_00448 Module SWS shall not contain

Modules

SRS\_BSW\_00449 BSW Service APIs used by

SRS\_BSW\_00453 BSW Modules shall be

harmonized

SRS\_BSW\_00454 An alternative interface without

available.

SRS\_BSW\_00456 A Header file shall be defined

Modules

SRS\_BSW\_00458 Classification of production errors

SRS\_BSW\_00461 Modules called by generic

SRS\_BSW\_00462 All Standardized Autosar

SRS\_BSW\_00457 Callback functions of

SRS\_BSW\_00459 It shall be possible to

BSW Scheduler

20 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00051, SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SWS\_COMPILER\_00999

SRS\_BSW\_00466 Classification of extended

SRS\_BSW\_00470 Execution frequency of

SRS\_BSW\_00471 Do not cause dead-locks on

errors

SRS\_BSW\_00472 Avoid detection of two

SRS\_BSW\_00469 Fault detection and healing of

production errors

production errors and extended production errors

production error detection

the ability to heal from

production errors with the

same root cause.

from external devices

selection errors shall follow a

Informationfunction shall follow

buffer alignments internally

SRS\_BSW\_00479 Interfaces for handling request

SRS\_BSW\_00480 NullPointer Errors shall follow a naming rule

naming rule

a naming rule

SRS\_BSW\_00483 BSW Modules shall handle

SRS\_BSW\_00481 Invalid configuration set

SRS\_BSW\_00482 Get Version

detection of production errors -

previously detected production

SRS\_BSW\_00473 Classification of transient faults SWS\_COMPILER\_00999 SRS\_BSW\_00478 Timing limits of main functions SWS\_COMPILER\_00999

21 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

22 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

**[SWS\_COMPILER\_00003]** ⌈ For each compiler and platform an own compiler

The following table defines target compiler symbols according to [SWS\\_COMPILER\\_00010.](#page-25-1) This table contains only examples and is not listing all the

Note: In order to avoid incompatibilities and/ or inconsistencies, the compiler symbol

It is allowed to add module specific memory classes and pointer classes as they are

<span id="page-21-3"></span>abstraction has to be provided. ⌋ ( SRS\_BSW\_00348, SRS\_BSW\_00361)

Tasking \_TASKING\_C\_TRICORE\_

TMS470 Texas Instruments \_TEXAS\_INSTRUMENTS\_C\_TMS470\_ ARM Texas Instruments \_TEXAS\_INSTRUMENTS\_C\_ARM\_

**7.1.2 Requirements on implementations using compiler abstraction**

<span id="page-21-0"></span>**[SWS\_COMPILER\_00040]** ⌈ Each AUTOSAR software module and application software component shall support the distinction of at least the following different memory classes and pointer classes. ⌋ ( SRS\_BSW\_00361, SRS\_BSW\_00388)

<span id="page-21-4"></span>definitions are not allowed to contain any value behind the symbol.

mapped and thus are configurable within the Compiler\_Cfg.h file.

<span id="page-21-1"></span>**7 Functional specification**

<span id="page-21-2"></span>**7.1 General behavior**

TC1796/ TC1766

**7.1.1 List of Compiler symbols**

possible compilers supported by AUTOSAR!

*Platform Compiler Compiler symbol*

ST10 Tasking \_TASKING\_C\_ST10\_ ST30 ARM Developer Suite \_ADS\_C\_ST30\_

V850 Greenhills \_GREENHILLS\_C\_V850\_ MPC5554 Diab Data \_DIABDATA\_C\_ESYS\_

S12X Code Warrior \_CODEWARRIOR\_C\_S12X\_ S12X Cosmic \_COSMIC\_C\_S12X\_

*Comments Located in*

Compiler\_ Cfg.h

PERIOD is the typical period time value and unit of the ExecutableEntitys in this

For example: 100US, 400US, 1MS, 5MS,

Please note that deviations from this typical period time are possible due to integration decisions (e.g. RTEEvent To Task Mapping). Further, in special modes of the ECU the code may be scheduled

MemorySection. The name part [\_<PERIOD>] is optional.

23 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

composed according <snp>[\_<vi>\_<ai>] for basic software modules where

o <snp> is the *Section Name Prefix* which shall be the BswModuleDescription's shortName converted in upper case letters if no SectionNamePrefix is defined for the MemorySection in the Basic Software Module Description or Software Component

o <snp> shall be the symbol of the Section NamePrefix associated to the MemorySection if a SectionNamePrefix is defined for the

The sub part in squared brackets [\_<vi>\_<ai>] is omitted if no vendorApiInfix is defined for the Basic Software Module which

the shortName of the software component type for software components

POWER\_ON\_CLEARED: Used for variables that are cleared to zero only after

POWER\_ON\_INIT: Used for variables that are initialized with values only after

units are:

US microseconds MS milli second S second

10MS, 20MS, 100MS, 1S

with a higher or lower period.

To be used for code.

<**PREFIX**> is

Description.

(case sensitive)

power on reset.

power on reset.

*Syntax of memory class (memclass) and pointer class (ptrclass) macro parameter*

Code <**PREFIX**>\_CODE[\_<PERIOD>]

*Memory type*

MemorySection.

o <vi> is the vendorId of the BSW module

o <ai> is the vendorApiInfix of the BSW module

indicates that it does not use multiple instantiation.

<INIT\_POLICY> is the initialization policy of variables. Possible values are:

 NO\_INIT: Used for variables that are never cleared and never initialized. CLEARED: Used for variables that are cleared to zero after every reset.

INIT: Used for variables that are initialized with values after every reset.

*Comments Located in*

To be used for callout code.

code memory segments.

defined period time but with the

slow code memory segments.

letters.

error.

constants.

8,16 or 32).

passed via API

passed via API

REGSPACE)).

variables.

static volatile

Constants <PREFIX>\_CONST To be used for global or static constants.

Constants <PREFIX>\_CALIB To be used for calibration constants.

Constants <PREFIX>\_CONFIG\_DATA To be used for module configuration

Variables <PREFIX>\_VAR\_<INIT\_POLICY> To be used for all global or static

<CN> is the callback name (including module reference) written in uppercase

To be used for code that shall go into fast

The FAST sections should be used when the execution does not happen in a well-

knowledge of high frequent access and /or high execution time, for example, a callback for a frequent notification.

To be used for code that shall go into

The SLOW sections should be used when the execution does not happen in a well-defined period time but with the knowledge of low frequent access, for example, a callback in case of seldom

To be used for ROM buffers of variables saved in non-volatile memory. X shall be replaced with the number of bytes (i.e.

To be used for references on application data (expected to be in RAM or ROM)

To be used for references on application constants (expected to be certainly in ROM, for instance pointer of Init-function)

To be used for pointers to registers (e.g.

CONSTP2VAR(uint16, PWM\_CONST,

24 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

*Memory type*

*Syntax of memory class (memclass) and pointer class (ptrclass) macro parameter*

Code <PREFIX>\_<CN>\_CODE

Code <PREFIX>\_CODE\_FAST

Code <PREFIX>\_CODE\_SLOW

Constants <PREFIX>\_CONST\_SAVED\_RECOV ERY\_ZONE<X>

Pointer <PREFIX>\_APPL\_DATA

Pointer <PREFIX>\_APPL\_CONST

Pointer REGSPACE

*Comments Located in*

To be used for all global or static variables that have at least one of the

high number of accesses in source

To be used for all infrequently accessed

To be used for global or static variables which are accessible from a calibration

To be used for RAM buffers of variables saved in non-volatile memory. X shall be replaced with the number of bytes (i.e.

memory qualifier can be specified. Compiler.h

Some platforms allow the use of bit instructions for variables located in this specific RAM area as well as shorter addressing instructions. This saves code

following properties: accessed bitwise frequently used

code

and runtime.

8,16 or 32).

tool.

Variables AUTOMATIC To be used for local non static variables Compiler.h

Definitions TYPEDEF To be used in type definitions, where no

or Software Component Description as follows. This is especially required for

the MemorySection if this attribute is defined.

constants and pointer types using the following keyword macros: ⌋ (

For the memory classes that have the form <PREFIX>\_<NAME>, one can specify the part <NAME> in the the MemorySections of a Basic Software Module Description

 <NAME> is the shortName (case sensitive) of the SwAddrMethod referred from the MemorySection if if the MemorySection has no memClassSymbol

**[SWS\_COMPILER\_00041]** ⌈ Each AUTOSAR software module and application software component shall wrap declaration and definition of code, variables,

Only for Basic Software: <NAME> is the memClassSymbol (case sensitive) of

global or static variables.

25 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

*Memory type*

Type

⌋ ()

generated code:

SRS\_BSW\_00361)

*Syntax of memory class (memclass) and pointer class (ptrclass) macro parameter*

Variables <PREFIX>\_VAR\_FAST\_<INIT\_PO

Variables <PREFIX>\_VAR\_SLOW\_<INIT\_PO

Variables <PREFIX>\_INTERNAL\_VAR\_<INI

Variables <PREFIX>\_VAR\_SAVED\_ZONE<X>

LICY>

LICY>

T\_POLICY>

attribute defined.

26 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

For instance: native C-API:

is encapsulated:

(

);

(

);

Example:

Std\_ReturnType Spi\_SetupBuffers

Spi\_ChannelType Channel,

Spi\_NumberOfDataType Length

Spi\_ChannelType Channel,

Spi\_NumberOfDataType Length

<span id="page-25-0"></span>**7.1.3 Contents of Compiler.h**

platform. ⌋ ( SRS\_BSW\_00361)

 const Spi\_DataType \*SrcDataBufferPtr, Spi\_DataType \*DesDataBufferPtr,

FUNC(Std\_ReturnType, SPI\_CODE) Spi\_SetupBuffers

provided as empty definitions or definitions without effect.

target compiler according to the following naming convention:

#define FUNC(type, memclass) type /\* not required for DIABDATA \*/ ⌋

\_<COMPILERNAME>\_C\_<PLATFORMNAME>\_

 P2CONST(Spi\_DataType, AUTOMATIC, SPI\_APPL\_DATA) SrcDataBufferPtr, P2VAR(Spi\_DataType, AUTOMATIC, SPI\_APPL\_DATA,) DesDataBufferPtr,

**[SWS\_COMPILER\_00004]** ⌈ The file name of the compiler abstraction shall be

**[SWS\_COMPILER\_00005]** ⌈ If a compiler does not require or support the usage of special keywords; the corresponding macros specified by this specification shall be

<span id="page-25-1"></span>**[SWS\_COMPILER\_00010]** ⌈ The compiler abstraction shall define a symbol for the

**[SWS\_COMPILER\_00053]** ⌈ The file Compiler.h shall contain the definitions and macros specified in chapter [7.1.5.](#page-27-0) Those are fix for one specific compiler and

'Compiler.h'. ⌋ (SRS\_BSW\_00348, SRS\_BSW\_00361, SRS\_BSW\_00464)

27 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

**[SWS\_COMPILER\_00055]** ⌈ The file Compiler\_Cfg.h shall contain the module/component specific parameters (ptrclass and memclass) that are passed to the macros defined in Compiler.h. See [SWS\\_COMPILER\\_00040](#page-21-0) for memory

Note 1: In order to avoid incompatibilities and/ or inconsistencies, the compiler

Note 2: These defines can be used to switch between different implementations for

adaptions to memory models ⌋ (SRS\_BSW\_00306, SRS\_BSW\_00006)

compiler vendor and the applicable compiler version. ⌋ (SRS\_BSW\_00374)

in [SWS\\_COMPILER\\_00040.](#page-21-0) ⌋ (SRS\_BSW\_00306, SRS\_BSW\_00006)

changing a variable's, a pointer's or a function's storage class.

**[SWS\_COMPILER\_00030]** ⌈ "Compiler.h" shall provide information of the supported

**[SWS\_COMPILER\_00035]** ⌈ The macro parameters memclass and ptrclass shall not be filled with the compiler specific keywords but with one of the configured values

The rationale is that the module's implementation shall not be affected when

**[SWS\_COMPILER\_00036]** ⌈ C forbids the use of the far/near-keywords on function local variables (auto-variables). For this reason when using the macros below to allocate a pointer on stack, the memclass-parameter shall be set to AUTOMATIC.

**[SWS\_COMPILER\_00047]** ⌈ The Compiler.h header file shall protect itself against

**[SWS\_COMPILER\_00050]** ⌈ It is allowed to extend the Compiler Abstraction header with vendor specific extensions. Vendor specific extended elements shall

symbol definitions are not allowed to contain any value behind the symbol.

different compilers, e.g.

inline assembler fragments in drivers

localization of function calls

⌋ (SRS\_BSW\_00306, SRS\_BSW\_00006)

#endif /\* COMPILER\_H \*/

**7.1.4 Contents of Compiler\_Cfg.h**

/\* implementation of Compiler.h \*/

There may be only comments outside of the ifndef - endif bracket. ⌋ (

<span id="page-26-0"></span>contain the AUTOSAR Vendor ID in the name. ⌋ ( SRS\_BSW\_00347)

types and required syntax. ⌋ (SRS\_BSW\_00361, SRS\_BSW\_00464)

multiple inclusions.

#ifndef COMPILER\_H #define COMPILER\_H

For instance:

...

SRS\_BSW\_00361)

List of symbols: see chapter [7.1.1.](#page-21-3)

special pragmas for memory alignment control

28 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

**[SWS\_COMPILER\_00054]** ⌈ Module specific extended elements shall contain the module abbreviation of the BSW module in the name. Application software component specific extended elements shall contain the Software Component Type's

This example shows for a single API function where which macro is defined, used

P2VAR(uint8, AUTOMATIC, EEP\_APPL\_DATA) DataBufferPtr,

#include "Std\_Types.h" /\* This includes also Compiler.h \*/

Eep\_LengthType Length

#define P2VAR(ptrtype, memclass, ptrclass) ptrclass ptrtype \* memclass

#define EEP\_APPL\_DATA @far /\* RAM blocks of NvM are in banked RAM \*/

<span id="page-27-0"></span>name. ⌋ ( SRS\_BSW\_00456)

and configured. Module: Eep

File Eep.c:

(

)

File Compiler.h:

#define AUTOMATIC

File Compiler\_Cfg.h:

#define EEP\_CODE

#include "Compiler\_Cfg.h"

API function: Eep\_Read Platform: S12X Compiler: Cosmic

**7.1.5 Comprehensive example**

FUNC(Std\_ReturnType, EEP\_CODE) Eep\_Read

Eep\_AddressType EepromAddress,

#define FUNC(rettype, memclass) rettype memclass

29 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

EEP\_APPL\_DATA is defined as 'far'. This means that the pointers to the RAM blocks managed by the NVRAM Manager have to be defined as 'far' also. The application can locate RAM mirrors in banked RAM but also in non-banked RAM. The mapping of the RAM blocks to banked RAM is done in <Mip>\_MemMap.h (see [12] for more

Because the pointers are also passed via Memory Interface and EEPROM

Despite the fact that only the S12X has an internal EEPROM, the only thing that would change in terms of compiler abstraction are the definitions in Compiler\_Cfg.h.

Abstraction, their pointer and memory classes must also fit to EEP\_APPL\_DATA.

What are the dependencies?

What would be different on a 32-bit platform?

They would change to empty defines:

information on <Mip>).

#define EEP\_CODE #define EEP\_APPL\_DATA

**AUTOSAR Integrator**

• Receives and checks packages

• Integrates the single Compiler\_Cfg.h files into main Compiler\_Cfg.h • Configures <Mip>\_MemMap.h and

> Compiler\_Cfg.h of Module A

> > Compiler\_Cfg.h

**Integration Environment**

Compiler\_Cfg.h of Module C

• Integrates modules

Compiler\_Cfg.h

Compiler\_Cfg.h of Module B

30 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

**Figure 2: Proposal of integration-process**

**Step 2**: Delivery of modules / components

To allow development and integration within a multi supplier environment a certain delivery process is indispensable. The following description can be seen as proposal:

> **Step 1**: Delivery of basic files

constructs integrates

Compiler.h Std\_Types.h Platform\_Types.h

<span id="page-29-0"></span>**7.1.6 Proposed process**

**AUTOSAR Module** 

• Builds package

• Implements Source files and documents • Assigns version and vendor numbers • Implements module specific part of Compiler\_Cfg.h and <Mip>\_MemMap.h

**Suppliers**

Compiler\_Cfg.h

Memory Mapping Module source files

Package

Documents

**Development Environment**

31 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

<span id="page-30-0"></span>**7.2 Development Errors**

**7.3 Production Errors**

**7.4 Extended Production Errors**

<span id="page-30-1"></span>Not applicable.

<span id="page-30-2"></span>Not applicable.

<span id="page-30-3"></span>Not applicable.

<span id="page-30-4"></span>Not applicable.

<span id="page-30-5"></span>Not applicable.

<span id="page-30-6"></span>Not applicable.

Not applicable.

**7.5 Error detection**

**7.6 Error notification**

**7.7 Version check**

**7.8 Support for Debugging**

32 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

*Description:* The memory class AUTOMATIC shall be provided as empty definition, used for

*Description:* The memory class TYPEDEF shall be provided as empty definition. This memory

time. Hence, memory class TYPEDEF shall be applied.

class shall be used within type definitions, where no memory qualifier can be specified. This can be necessary for defining pointer types, with e.g. P2VAR, where the macros require two parameters. First parameter can be specified in the type definition (distance to the memory location referenced by the pointer), but the second one (memory allocation of the pointer itself) cannot be defined at this

<span id="page-31-0"></span>**8 API specification**

<span id="page-31-1"></span>**8.1 Imported types**

**8.2 Macro definitions**

**8.2.1 General definitions**

**[SWS\_COMPILER\_00046]**⌈ *Define:* AUTOMATIC

⌋ ( SRS\_BSW\_00361)

⌋ ( SRS\_BSW\_00404)

<span id="page-31-4"></span>**8.2.1.1 Memory class AUTOMATIC**

*Range:* "empty" --

*Caveats:* [SWS\\_COMPILER\\_00040](#page-21-0)

*Range:* "empty" --

*Caveats:* [SWS\\_COMPILER\\_00040](#page-21-0)

<span id="page-31-5"></span>**8.2.1.2 Memory class TYPEDEF**

**[SWS\_COMPILER\_00059]**⌈ *Define:* TYPEDEF

<span id="page-31-3"></span>These kind of items are the only API applicable to this module.

the declaration of local pointers.

<span id="page-31-2"></span>Not applicable.

33 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

<span id="page-32-0"></span>**8.2.1.3 NULL\_PTR**

⌋ ( SRS\_BSW\_00480)

*Define:* INLINE

<span id="page-32-2"></span>⌋ ( SRS\_BSW\_00361) **8.2.1.5 LOCAL\_INLINE [SWS\_COMPILER\_00060]**⌈ *Define:* LOCAL\_INLINE

<span id="page-32-3"></span>⌋ ( SRS\_BSW\_00361)

**8.2.2 Function definitions**

addressing commands ('far').

**[SWS\_COMPILER\_00057]**⌈

<span id="page-32-1"></span>**8.2.1.4 INLINE**

**[SWS\_COMPILER\_00051]**⌈ *Define:* NULL\_PTR

*Range:* void pointer ((void \*)0)

to zero definition.

*Caveats:* [SWS\\_COMPILER\\_00040](#page-21-0)

*Range:* inline/"empty" --

*Caveats:* [SWS\\_COMPILER\\_00040](#page-21-0)

*Range:* static inline/"empty" --

keyword inline.

*Description:* The compiler abstraction shall provide the NULL\_PTR define with a void pointer

*Description:* The compiler abstraction shall provide the INLINE define for abstraction of the

*Description:* The compiler abstraction shall provide the LOCAL\_INLINE define for abstraction

*Caveats:* Different compilers may require a different sequence of the keywords "static" and

The following tables do not contain requirements. They just give an overview of used function keywords and their syntax within different compilers. This analysis is required for a correct and complete specification of methods and keywords and as rationale for those people who doubt the necessity of a compiler abstraction in AUTOSAR. These tables are not the complete overview of all existing compilers and platforms and their usage in AUTOSAR. However, the tables show examples that

On platforms with memory exceeding the addressable range of the architecture (e.g. S12X with 512k of Flash) the compiler needs to know if a called function is reachable within normal addressing commands ('near') or extended/paged

of the keyword inline in functions with "static" scope.

"inline" if this is supported at all.

cover most use cases, from which the concepts are derived.

Call of a near function results in a local page call or to a call into

Call of a near function results in a local page call or to a call into

Call of a near function results in a local segment code access

Dependent of compiler settings the compiler controls only the

calling convention or allocation and calling convention.

\_huge void MyFarFunction (void);

Dependent of compiler settings the compiler controls only the

calling convention or allocation and calling convention.

\_near void MyNearFunction (void);

34 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

Compiler analysis for near functions:

Compiler analysis for far functions:

*Compiler Required syntax*

*Compiler Required syntax*

Cosmic, S12X @near void MyNearFunction(void);

direct page.

Metrowerks, S12X void \_\_near MyNearFunction(void);

Tasking, ST10 void \_near MyNearFunction (void);

Tasking, TC1796 void MyNearFunction (void);

Greenhills, V850 void MyNearFunction (void);

ADS, ST30 void MyNearFunction (void);

DIABDATA, MPC5554 void MyNearFunction (void);

Cosmic, S12X @far void MyFarFunction(void);

Metrowerks, S12X void \_\_far MyFarFunction(void); IAR, HCS12 C/C++ void \_\_banked MyFarFunction (void); Tasking, ST10 void \_huge MyFarFunction (void);

Tasking, TC1796 void MyFarFunction (void);

Greenhills, V850 void MyFarFunction (void);

ADS, ST30 void MyFarFunction (void);

DIABDATA, MPC5554 void MyFarFunction (void);

direct page. IAR, HCS12 C/C++ void \_\_non\_banked MyNearFunction (void);

(relevant in large model).

(No keywords required)

(No keywords required)

(No keywords required)

(No keywords required)

(No keywords required)

(No keywords required)

(No keywords required)

(No keywords required)

35 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

<span id="page-34-1"></span>**8.2.2.1 FUNC identification information**

*Return value:* None --

#define <PREFIX>\_CODE @near

type or use FUNC\_P2CONST/FUNC\_P2VAR.

FUNC(NearDataType, <PREFIX>\_CODE)

FarFuncReturnsNearPtr(void);

Required usage for function declaration and definition:

*Syntax:* #define FUNC(rettype, memclass)

None --

required by a specific compiler.

#define FUNC(rettype, memclass) memclass rettype

FUNC(void, <PREFIX>\_CODE) ExampleFunction (void);

retype return type of the function

memclass classification of the function itself

*Description:* The compiler abstraction shall define the FUNC macro for the declaration and

<span id="page-34-0"></span>**[SWS\_COMPILER\_00058]**⌈ In the parameter list of this macro no further Compiler Abstraction macros shall be nested. Instead, use a previously defined type as return

typedef P2VAR(uint8, AUTOMATIC, <PREFIX>\_VAR) NearDataType;

definition of functions that ensures correct syntax of function declarations as

**[SWS\_COMPILER\_00001]**⌈

*Macro name:* FUNC

*Parameters* 

*Parameters* 

*Caveats:* -- *Configuration:* -- ⌋ (SRS\_BSW\_00003)

Example (Cosmic, S12X):

⌋ (SRS\_BSW\_00306)

Example:

*(in):*

*(out):*

36 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

<span id="page-35-0"></span>**8.2.2.2 FUNC\_P2CONST [SWS\_COMPILER\_00061]**⌈

*Parameters* 

*Parameters* 

*Caveats:* -- *Configuration:* -- ⌋ (SRS\_BSW\_00361)

Example (Cosmic, S12X):

ExampleFunction (void);

⌋ (SRS\_BSW\_00361)

*(in):*

*(out):*

*Macro name:* FUNC\_P2CONST

*Return value:* none --

compiler.

#define <PREFIX>\_PBCFG @far #define <PREFIX>\_CODE @near

const ptrclass rettype \* memclass

Required usage for function declaration and definition:

further Compiler Abstraction macros shall be nested.

*Syntax:* #define FUNC\_P2CONST(rettype, ptrclass, memclass)

none --

rettype return type of the function

memclass classification of the function itself

*Description:* The compiler abstraction shall define the FUNC\_P2CONST macro for the

#define FUNC\_P2CONST(rettype, ptrclass, memclass)\

FUNC\_P2CONST(uint16, <PREFIX>\_PBCFG, <PREFIX>\_CODE)

**[SWS\_COMPILER\_00062]**⌈ In the parameter list of the FUNC\_P2CONST, no

ptrclass defines the classification of the pointer's distance

declaration and definition of functions returning a pointer to a constant. This shall ensure the correct syntax of function declarations as required by a specific

37 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

Compiler analysis for near pointers pointing to variable data in RAM (use case:

On platforms with memory exceeding the addressable range of the architecture (e.g. S12X with 512k of Flash) the compiler needs to know if data referenced by a pointer is accessible by normal addressing commands ('near') or extended/paged

<span id="page-36-0"></span>**8.2.2.3 FUNC\_P2VAR [SWS\_COMPILER\_00063]**⌈ *Macro name:* FUNC\_P2VAR

*Parameters* 

*Parameters* 

*Caveats:* -- *Configuration:* -- ⌋ (SRS\_BSW\_00361)

Example (Cosmic, S12X):

*(in):*

*(out):*

*Syntax:* #define FUNC\_P2VAR(rettype, ptrclass, memclass)

none --

*Return value:* none --

#define <PREFIX>\_PBCFG @far #define <PREFIX>\_CODE @near

Required usage for function declaration and definition:

further Compiler Abstraction macros shall be nested.

use cases, from which the concepts are derived.

pointer to data buffer where data has to be copied to):

ptrclass rettype \* memclass

ExampleFunction (void);

<span id="page-36-1"></span>⌋ (SRS\_BSW\_00361)

**8.2.3 Pointer definitions**

addressing commands ('far').

#define FUNC\_P2VAR(rettype, ptrclass, memclass)\

FUNC\_P2VAR(uint16, <PREFIX>\_PBCFG, <PREFIX>\_CODE)

**[SWS\_COMPILER\_00064]**⌈ In the parameter list of the macro FUNC\_P2VAR, no

The following tables do not contain requirements. They just give an overview of used pointer keywords and their syntax within different compilers. This analysis is required for a correct and complete specification of methods and keywords and as rationale for those people who doubt the necessity of a compiler abstraction in AUTOSAR. These tables are not the complete overview of all existing compilers and platforms and their usage in AUTOSAR. However, the tables show examples that cover most

rettype return type of the function

memclass classification of the function itself

*Description:* The compiler abstraction shall define the FUNC\_P2VAR macro for the declaration

ptrclass defines the classification of the pointer's distance

and definition of functions returning a pointer to a variable. This shall ensure the

correct syntax of function declarations as required by a specific compiler.

38 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

*Compiler Required syntax*

Cosmic, S12X @near uint8\* MyNearPointer; Metrowerks, S12X uint8\* \_\_near MyNearPointer; IAR, HCS12 C/C++ uint8\* \_\_data16 MyNearPointer; Tasking, ST10 \_near uint8\* MyNearPointer;

(No keywords required)

(No keywords required)

(No keywords required)

(No keywords required)

Tasking, ST10 \_far uint8\* MyFarPointer; /\*14 bit arithmetic\*/

(No keywords required)

(No keywords required)

(No keywords required)

(No keywords required)

Compiler analysis for near pointers pointing to constant data in RAM (use case

(Results in access of direct memory area)

(Results in access of direct memory area)

(Results in access of direct memory area)

(No additional keywords required)

(No additional keywords required)

(No additional keywords required)

/\* My personal note: CRAZY \*/

\_huge uint8\* MyFarPointer; /\*24 bit arithmetic\*/ \_shuge uint8\* MyFarPointer; /\*16 bit arithmetic\*/

Compiler analysis for far pointers pointing to variable data in RAM:

Cosmic, S12X @far uint8\* MyFarPointer; Metrowerks, S12X uint8\* \_\_far MyFarPointer; IAR, HCS12 C/C++ (Information not available yet)

Tasking, TC1796 uint8\* MyFarPointer;

Greenhills, V850 uint8\* MyFarPointer

ADS, ST30 uint8\* MyFarPointer

DIABDATA, MPC5554 uint8\* MyFarPointer

pointer to data buffer where data has to be read from):

Cosmic, S12X @near uint8\* MyNearPointer;

IAR, HCS12 C/C++ const uint8\* MyNearPointer;

Greenhills, V850 const uint8\* MyNearPointer

ADS, ST30 const uint8\* MyNearPointer

DIABDATA, MPC5554 const uint8\* MyNearPointer

Metrowerks, S12X const uint8\* \_\_near MyNearPointer;

Tasking, ST10 const \_near uint8\* MyNearPointer; Tasking, TC1796 const \_near uint8\* MyNearPointer;

Compiler analysis for far pointers pointing to constant data in RAM:

*Compiler Required syntax*

Tasking, TC1796 uint8\* MyNearPointer;

Greenhills, V850 uint8\* MyNearPointer

ADS, ST30 uint8\* MyNearPointer

DIABDATA, MPC5554 uint8\* MyNearPointer

*Compiler Required syntax*

*Compiler Required syntax*

display data in ROM passed to SPI Driver):

*Compiler Required syntax*

Cosmic, S12X @far uint8\* MyFarPointer;

Greenhills, V850 const uint8\* MyFarPointer

ADS, ST30 const uint8\* MyFarPointer

DIABDATA, MPC5554 const uint8\* MyFarPointer

Cosmic, S12X const uint8\* MyNearPointer;

IAR, HCS12 C/C++ const uint8\* MyNearPointer;

Tasking, TC1796 const uint8\* MyNearPointer;

Greenhills, V850 const uint8\* MyNearPointer

ADS, ST30 const uint8\* MyNearPointer

DIABDATA, MPC5554 const uint8\* MyNearPointer

Metrowerks, S12X const uint8\* \_\_near MyNearPointer;

Tasking, ST10 const \_near uint8\* MyNearPointer;

(No keywords required)

(No additional keywords required)

(No additional keywords required)

(No additional keywords required)

IAR, HCS12 C/C++ (Information not available yet)

Tasking, TC1796 uint8\* MyFarPointer;

Metrowerks, S12X const uint8\* \_\_far MyFarPointer;

Tasking, ST10 const \_far uint8\* MyFarPointer;

(No keywords required)

(No additional keywords required)

(No additional keywords required)

(No additional keywords required)

Compiler analysis for near pointers pointing to data in ROM (use case pointer to

(Without near keyword because this is by default near!)

(Without near keyword because this is by default near!)

39 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

40 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

Compiler analysis for far pointers pointing to constant data in ROM:

IAR, HCS12 C/C++ Access function and the banked constant data are located in the same

but caller shall use the \_\_address\_24\_of macro

Access function is located in non-banked memory: PPAGE register has to be handled manually

Access function and the banked constant data are located in different

const uint8\* MyFarPointer;

Metrowerks, S12X const uint8\* \_\_far MyFarPointer;

bank:

banks: Not possible Tasking, ST10 const \_far uint8\* MyFarPointer; Tasking, TC1796 const uint8\* MyFarPointer;

Greenhills, V850 const uint8\* MyFarPointer

ADS, ST30 const uint8\* MyFarPointer

DIABDATA, MPC5554 const uint8\* MyFarPointer

(No keywords required)

(No additional keywords required)

(No additional keywords required)

(No additional keywords required)

The HW architecture of the S12X supports different paging mechanisms with different limitations e.g. supported instruction set or pointer distance. Therefore the IAR, HCS12 C/C++ and the Cosmic, S12X compilers are limited in the usage of generic pointers applicable for the whole memory area because of the expected code

Conclusion: These vendors should adapt their compilers, because a generic SW architecture as described by AUTOSAR cannot be adjusted in every case to the

Compiler analysis for pointers, where the symbol of the pointer itself is placed in

(No keywords required)

(No keywords required)

(No keywords required)

(No keywords required)

*Compiler Required syntax*

Cosmic, S12X not possible

overhead.

near-memory:

platform specific optimal solution.

*Compiler Required syntax*

Cosmic, S12X uint8\* @near MyPointerInNear; Metrowerks, S12X \_\_near uint8\* MyPointerInNear; Tasking, ST10 uint8\* \_near MyPointerInNear;

Tasking, TC1796 uint8\* MyPointerInNear;

Greenhills, V850 uint8\* MyPointerInNear

ADS, ST30 uint8\* MyPointerInNear

DIABDATA, MPC5554 uint8\* MyPointerInNear

41 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

(No additional keywords required)

Compiler analysis for pointers, where the symbol of the pointer itself is placed in far-

(No keywords required)

(No keywords required)

(No keywords required)

(No keywords required)

The examples above lead to the conclusion, that for definition of a pointer it is not sufficient to specify only one memory class. Instead, a combination of two memory classes, one for the pointer's 'distance' and one for the pointer's symbol itself, is

Cosmic, S12X @near void (\* const Irq\_InterruptVectorTable[])(void)

Metrowerks, S12X void (\*const \_\_near Irq\_InterruptVectorTable[]) (void)

Irq\_InterruptVectorTable[])(void)

 (NvM\_ModuleIdType ModuleId, NvM\_ServiceIdType ServiceId )

 (NvM\_ModuleIdType ModuleId, NvM\_ServiceIdType ServiceId )

(NvM\_ModuleIdType ModuleId,

Call of a near function results in an interpage call or to a call into direct

Call of a near function results in an interpage call or to a call into direct

Near functions and far functions are not compatible because of other ret-

Casting from \_\_non\_banked to \_\_banked is performed through zero

Call of a near function results in a local segment code access (relevant in

Casting from \_\_banked to \_\_non\_banked is an illegal operation.

memory:

possible, e.g.:

\*/

*Compiler Required syntax*

Cosmic, S12X uint8\* @far MyPointerInFar; Metrowerks, S12X \_\_far uint8\* MyPointerInFar; Tasking, ST10 uint8\* \_far MyPointerInFar; Tasking, TC1796 uint8\* MyPointerInFar;

Greenhills, V850 uint8\* MyPointerInFar

ADS, ST30 uint8\* MyPointerInFar

DIABDATA, MPC5554 uint8\* MyPointerInFar

/\* Tasking ST10, far-pointer in near memory

\* (both content and pointer in RAM)

\_far uint8\* \_near MyFarPointerInNear;

page:

page:

statements: IAR, HCS12 C/C++ \_\_non\_banked void (\* const

extension:

Tasking, ST10 \_far void (\*NvM\_AsyncCbkPtrType)

large model): Tasking, TC1796 void (\*NvM\_AsyncCbkPtrType)

Greenhills, V850 void (\*NvM\_AsyncCbkPtrType)

Compiler analysis for function pointers:

*Compiler Required syntax*

NvM\_ServiceIdType ServiceId )

 (NvM\_ModuleIdType ModuleId, NvM\_ServiceIdType ServiceId )

 (NvM\_ModuleIdType ModuleId, NvM\_ServiceIdType ServiceId )

(No additional keywords required)

(No additional keywords required)

(No additional keywords required)

ptrtype type of the referenced variable

*Description:* The compiler abstraction shall define the P2VAR macro for the declaration and

definition of pointers in RAM, pointing to variables.

The pointer itself is modifiable (e.g. ExamplePtr++). The pointer's target is modifiable (e.g. \*ExamplePtr = 5).

ptrclass ptrtype \* memclass

P2VAR(uint8, SPI\_VAR\_FAST, SPI\_APPL\_DATA) Spi\_FastPointerToApplData;

memclass classification of the pointer's variable itself

ptrclass defines the classification of the pointer's distance

*Syntax:* #define P2VAR(ptrtype, memclass, ptrclass)

*Compiler Required syntax*

<span id="page-41-0"></span>**8.2.3.1 P2VAR**

*Parameters* 

*Parameters* 

*Caveats:* -- *Configuration:* -- ⌋ (SRS\_BSW\_00361)

Example (Metrowerks, S12X):

#define SPI\_APPL\_DATA @far #define SPI\_VAR\_FAST @near

*(in):*

*(out):*

**[SWS\_COMPILER\_00006]**⌈ *Macro name:* P2VAR

ADS, ST30 void (\*NvM\_AsyncCbkPtrType)

DIABDATA, MPC5554 void (\*NvM\_AsyncCbkPtrType)

none --

#define P2VAR(ptrtype, memclass, ptrclass) \

Required usage for pointer declaration and definition:

*Return value:* none --

42 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

43 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

<span id="page-42-0"></span>**8.2.3.2 P2CONST**

*Caveats:* -- *Configuration:* -- ⌋ ( SRS\_BSW\_00361)

Example (Metrowerks, S12X):

Example (Cosmic, S12X):

Example (Tasking, ST10):

#define EEP\_APPL\_CONST @far

#define EEP\_VAR @near

**[SWS\_COMPILER\_00013]**⌈ *Macro name:* P2CONST

*Parameters (out):* none -- *Return value:* none --

*Syntax:* #define P2CONST(ptrtype, memclass, ptrclass) *Parameters (in):* ptrtype type of the referenced constant

#define P2CONST(ptrtype, memclass, ptrclass) \

#define P2CONST(ptrtype, memclass, ptrclass) \ const ptrtype ptrclass \* memclass

#define P2CONST(ptrtype, memclass, ptrclass) \

Required usage for pointer declaration and definition:

memclass classification of the pointer's variable itself

const ptrtype memclass \* ptrclass

const ptrclass ptrtype \* memclass

P2CONST(Eep\_ConfigType, EEP\_VAR, EEP\_APPL\_CONST) Eep\_ConfigurationPtr;

*Description:* The compiler abstraction shall define the P2CONST macro for the declaration and definition of pointers in RAM pointing to constants

> The pointer itself is modifiable (e.g. ExamplePtr++). The pointer's target is not modifiable (read only).

ptrclass defines the classification of the pointer's distance

44 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

<span id="page-43-0"></span>**8.2.3.3 CONSTP2VAR [SWS\_COMPILER\_00031]**⌈ *Macro name:* CONSTP2VAR

*Parameters* 

*Parameters* 

*Caveats:* -- *Configuration:* -- ⌋ ( SRS\_BSW\_00361)

Example (Tasking, ST10):

<span id="page-43-1"></span>**8.2.3.4 CONSTP2CONST [SWS\_COMPILER\_00032]**⌈

*Parameters* 

*Parameters* 

*Caveats:* -- *Configuration:* -- ⌋ ( SRS\_BSW\_00361)

*(in):*

*(out):*

*Macro name:* CONSTP2CONST

*Return value:* none --

*(in):*

*(out):*

*Syntax:* #define CONSTP2VAR (ptrtype, memclass, ptrclass)

None --

*Return value:* None --

ptrtype type of the referenced variable

*Description:* The compiler abstraction shall define the CONSTP2VAR macro for the

The pointer's target is modifiable (e.g. \*ExamplePtr = 18).

ptrclass ptrtype \* const memclass

The pointer itself is not modifiable (fix address).

#define CONSTP2VAR (ptrtype, memclass, ptrclass) \

*Syntax:* #define CONSTP2CONST(ptrtype, memclass, ptrclass)

ptrtype type of the referenced constant

*Description:* The compiler abstraction shall define the CONSTP2CONST macro for the

The pointer itself is not modifiable (fix address). The pointer's target is not modifiable (read only).

memclass classification of the pointer's constant itself ptrclass defines the classification of the pointer's distance

declaration and definition of constant pointers accessing constants.

Required usage for pointer declaration and definition: /\* constant pointer to application data \*/ CONSTP2VAR (uint8, NVM\_VAR, NVM\_APPL\_DATA) NvM\_PointerToRamMirror = Appl\_RamMirror;

none --

memclass classification of the pointer's constant itself

declaration and definition of constant pointers accessing variables.

ptrclass defines the classification of the pointer's distance

45 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

typedef P2FUNC (void, NVM\_APPL\_CODE, NvM\_CbkFncPtrType)

Example (Tasking, ST10):

data \*/

<span id="page-44-0"></span>**8.2.3.5 P2FUNC**

*Parameters* 

*Parameters* 

*Caveats:* -- *Configuration:* -- ⌋ (SRS\_BSW\_00361)

Example (Metrowerks, S12X):

Example (Cosmic, S12X):

*(in):*

*(out):*

**[SWS\_COMPILER\_00039]**⌈ *Macro name:* P2FUNC

#define CONSTP2CONST (ptrtype, memclass, ptrclass) \

/\* constant pointer to the constant postbuild configuration

CONSTP2CONST (Can\_PBCfgType, CAN\_CONST, CAN\_PBCFG\_CONST)

rettype return type of the function

*Syntax:* #define P2FUNC(rettype, ptrclass, fctname)

Required usage for pointer declaration and definition:

Can\_PostbuildCfgData = CanPBCfgDataSet;

None --

pointers to functions.

define P2FUNC(rettype, ptrclass, fctname)\ rettype (\*ptrclass fctname)

#define P2FUNC(rettype, ptrclass, fctname) \ ptrclass rettype (\*fctname)

Required usage for pointer type declaration:

#define EEP\_APPL\_CONST @far

#define EEP\_VAR @near

(void);

#define CAN\_PBCFG\_CONST @gpage #define CAN\_CONST @near

*Return value:* None --

const memclass ptrtype \* const ptrclass

ptrclass defines the classification of the pointer's distance fctname function name respectively name of the defined type

*Description:* The compiler abstraction shall define the P2FUNC macro for the type definition of

46 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

<span id="page-45-0"></span>**8.2.3.6 CONSTP2FUNC [SWS\_COMPILER\_00065]**⌈

*Parameters* 

*Parameters* 

*Caveats:* -- *Configuration:* -- ⌋ (SRS\_BSW\_00361)

Example (PowerPC):

Example (CodeWarrior, S12X):

<span id="page-45-1"></span>**8.2.4 Constant definitions**

**[SWS\_COMPILER\_00023]**⌈ *Macro name:* CONST

*Return value:* none --

<span id="page-45-2"></span>**8.2.4.1 CONST**

*Parameters* 

*Parameters* 

*Caveats:* -- *Configuration:* -- ⌋ (SRS\_BSW\_00309)

Example (Cosmic, S12X):

*(in):*

*(out):*

*(in):*

*(out):*

*Macro name:* CONSTP2FUNC

*Return value:* None --

*Syntax:* #define CONSTP2FUNC(rettype, ptrclass, fctname)

definition of constant pointers to functions.

#define CONSTP2FUNC(rettype, ptrclass, fctname)\ rettype (\* const fctname)

#define CONSTP2FUNC(rettype, ptrclass, fctname)\

*Syntax:* #define CONST(consttype, memclass)

none --

definition of constants.

rettype (\* const ptrclass fctname)

consttype type of the constant

#define CONST(type, memclass) memclass const type

memclass classification of the constant itself

*Description:* The compiler abstraction shall define the CONST macro for the declaration and

None --

rettype return type of the function

*Description:* The compiler abstraction shall define the CONSTP2FUNC macro for the type

ptrclass defines the classification of the pointer's distance fctname function name respectively name of the defined type

47 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

Required usage for declaration and definition:

*Syntax:* #define VAR(vartype, memclass)

*Return value:* None --

None --

definition of variables.

#define VAR(type, memclass) memclass type

Required usage for declaration and definition:

#define NVM\_FAST\_VAR \_near

<span id="page-46-0"></span>CONST(uint8, NVM\_CONST) NvM\_ConfigurationData;

vartype type of the variable

VAR(uint8, NVM\_FAST\_VAR) NvM\_VeryFrequentlyUsedState;

memclass classification of the variable itself

*Description:* The compiler abstraction shall define the VAR macro for the declaration and

#define NVM\_CONST @gpage

**8.2.5 Variable definitions**

**[SWS\_COMPILER\_00026]**⌈

*Macro name:* VAR

<span id="page-46-1"></span>**8.2.5.1 VAR**

*Parameters* 

*Parameters* 

*Caveats:* -- *Configuration:* -- ⌋ (SRS\_BSW\_00361)

Example (Tasking, ST10):

*(in):*

*(out):*

48 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

<span id="page-47-0"></span>**8.3 Type definitions**

**8.4 Function definitions**

**8.5 Call-back notifications**

**8.6 Scheduled functions**

<span id="page-47-5"></span>**8.7 Expected Interfaces**

**8.7.1 Mandatory Interfaces**

**8.7.2 Optional Interfaces**

**8.7.3 Configurable interfaces**

<span id="page-47-1"></span>Not applicable.

<span id="page-47-2"></span>Not applicable.

<span id="page-47-3"></span>Not applicable.

<span id="page-47-4"></span>Not applicable.

<span id="page-47-6"></span>Not applicable.

<span id="page-47-7"></span>Not applicable.

Not applicable.

49 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

<span id="page-48-0"></span>**8.8 Service Interfaces**

<span id="page-48-1"></span>**8.8.1 Scope of this Chapter**

<span id="page-48-4"></span>**8.8.3.1 General Approach**

**8.8.3 Specification of the Ports and Port Interfaces**

<span id="page-48-2"></span>Not applicable.

**8.8.2 Overview**

<span id="page-48-3"></span>Not applicable.

Not applicable.

<span id="page-48-7"></span>Not applicable.

<span id="page-48-8"></span>Not applicable.

Not applicable.

<span id="page-48-5"></span>**8.8.3.2 Data Types** Not applicable.

<span id="page-48-6"></span>**8.8.3.3 Port Interface**

**8.8.4 Definition of the Service**

**8.8.5 Configuration of the DET**

50 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

<span id="page-49-0"></span>**9 Sequence diagrams**

Not applicable.

51 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

**[SWS\_COMPILER\_00042]** ⌈ The file Compiler.h is specific for each build scenario.

<span id="page-50-0"></span>**10 Configuration specification**

comprehension.⌋ (SRS\_BSW\_00389)

**10.1How to read this chapter**

Layered Software Architecture [\[3\]](#page-8-2) Specification Of ECU Configuration [\[4\]](#page-8-3)

<span id="page-50-2"></span>Configuration Specification document.

**10.2.1 Module-Specific Memory Classes**

<span id="page-50-4"></span>configuration parameters refer to [13].

**10.2.2 Global Memory Classes**

<span id="page-50-1"></span>**this chapter.**

In general, this chapter defines configuration parameters and their clustering into

fundamentals. We intend to leave Chapter [10.1](#page-50-1) in the specification to guarantee

Chapter [10.2](#page-50-2) specifies the structure (containers) and the parameters of this module.

**The Compiler Abstraction has no separate configuration interface by means of specifying a separate parameter definition. Instead, configuration of the Memory Mapping has been extended (see [13]) by the parameters described in** 

In addition to this section, it is highly recommended to read the documents:

The following is only a short summary of the topic and it will not replace the ECU

The following chapters summarize all configuration parameters. The detailed

It is also possible to configure module-specific memory classes. This is done by using the container 'MemMapAddressingModeSet' and the contained parameter 'MemMapCompilerMemClassSymbolImpl'. For detailed information about these

Furthermore it is possible to configure global memory classes that are valid for all modules. This is done by using the container 'MemMapGenericCompilerMemClass' and the contained parameter 'MemMapGenericCompilerMemClassSymbolImpl'. For

detailed information about these configuration parameters refer to [13].

containers. In order to support the specification, Chapter [10.1](#page-50-1) describes

Chapter [10.3](#page-51-0) specifies published information of this module.

**10.2Containers and configuration parameters**

<span id="page-50-3"></span>meanings of the parameters describe Chapters 8 and Chapter 9.

Therefore there is no standardized configuration interface specified.⌋ (

<span id="page-51-0"></span>SRS\_BSW\_00361)

Not applicable.

**10.3Published Information**

52 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

53 of 53 Document ID 51: AUTOSAR\_SWS\_CompilerAbstraction - AUTOSAR confidential -

<span id="page-52-0"></span>**11 Not applicable requirements**

SRS\_BSW\_00482, SRS\_BSW\_00483)

**[SWS\_COMPILER\_00999]** ⌈ These requirements are not applicable to this specification. ⌋ (SRS\_BSW\_00300, SRS\_BSW\_00301, SRS\_BSW\_00302, SRS\_BSW\_00305, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00310, SRS\_BSW\_00312, SRS\_BSW\_00314, SRS\_BSW\_00323, SRS\_BSW\_00325, SRS\_BSW\_00327, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00333, SRS\_BSW\_00334, SRS\_BSW\_00335, SRS\_BSW\_00336, SRS\_BSW\_00339, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00344, SRS\_BSW\_00346, SRS\_BSW\_00350, SRS\_BSW\_00353, SRS\_BSW\_00357, SRS\_BSW\_00358, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00369, SRS\_BSW\_00371, SRS\_BSW\_00373, SRS\_BSW\_00375, SRS\_BSW\_00377, SRS\_BSW\_00378, SRS\_BSW\_00380, SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_00390, SRS\_BSW\_00392, SRS\_BSW\_00393, SRS\_BSW\_00394, SRS\_BSW\_00395, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00004, SRS\_BSW\_00400, SRS\_BSW\_00401, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00406, SRS\_BSW\_00407, SRS\_BSW\_00408, SRS\_BSW\_00409, SRS\_BSW\_00410, SRS\_BSW\_00411, SRS\_BSW\_00413, SRS\_BSW\_00414, SRS\_BSW\_00415, SRS\_BSW\_00416, SRS\_BSW\_00417, SRS\_BSW\_00419, SRS\_BSW\_00422, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00005, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00158, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00167, SRS\_BSW\_00168, SRS\_BSW\_00170, SRS\_BSW\_00171, SRS\_BSW\_00172, SRS\_BSW\_00351, SRS\_BSW\_00383, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00396, SRS\_BSW\_00403, SRS\_BSW\_00412, SRS\_BSW\_00448, SRS\_BSW\_00449, SRS\_BSW\_00452, SRS\_BSW\_00453, SRS\_BSW\_00454, SRS\_BSW\_00456, SRS\_BSW\_00457, SRS\_BSW\_00458, SRS\_BSW\_00459, SRS\_BSW\_00461, SRS\_BSW\_00462, SRS\_BSW\_00466, SRS\_BSW\_00469, SRS\_BSW\_00470, SRS\_BSW\_00471, SRS\_BSW\_00472, SRS\_BSW\_00473, SRS\_BSW\_00478, SRS\_BSW\_00479, SRS\_BSW\_00480, SRS\_BSW\_00481,