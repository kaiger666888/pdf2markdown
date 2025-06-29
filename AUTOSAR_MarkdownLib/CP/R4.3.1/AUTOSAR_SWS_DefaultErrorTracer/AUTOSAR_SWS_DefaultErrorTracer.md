Clarified signature of callbacks Clarification in Error handling

 Improved Sequence Diagrams Added Description of Callouts

DET itself.

(8.1.5)

Service

parameter

Service

routines New Routines

and

Improved traceability

Added DetModuleInstance

Harmonized Traceability

Extended & renamed

Ensured consistent usage of

DevelopmentErrorTracer to DefaultErrorTracer by adding

Det\_ReportRountineError and

Det\_ReportRountineErrorCallout

Det\_ReportTransientFaultCallout

Det\_ReportTransientFault New configuration paramaters

development errors in all modules

Made TransientFaults an BSW-

Removed some DET errors from

Changed Port Defined Arguments in

1 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

**Document Change History**

Document Title Specification of Default Error

Tracer

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

Release Management

2017-12-08 4.3.1 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 017

**Document Status** Final

**Part of Standard Release** 4.3.1

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

2014-10-31 4.2.1 AUTOSAR

Improved requirement format of

Structural but non-functional

Removed chapter(s) on change

Formalized service descriptions

Clarifications related to include

Harmonized parameter error

Removed known limitation of

 Changed Tracing to requirements now located in SRS\_Debugging Added a Std\_ReturnType value to

 Harmonized configuration classes Adopted to the changed general

DLT is now an optional interface of

Harmonized requirements according

improvements in document structure

SWS\_DET\_00050

and creation Editorial changes

documentation

to SWS\_General

structure etc.

DET

handling

Revision 4.0.1

Det\_ReportError

 Legal disclaimer revised Chapter 10.3 revised

Legal disclaimer revised

Added API GetVersionInfo to

Document meta information

Small layout adaptations made

harmonize SWS with AUTOSAR

requirements

conventions

extended

2 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Release Management

Release Management

Administration

Administration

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

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

Added SRS\_BSW\_00436 to

traceability matrix Added Memmap.h Added Chapter 11

 Legal disclaimer revised "Advice for users" revised "Revision Information" added

Initial Release

Changed to new SWS template

3 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

2007-12-21 3.0.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

4 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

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

7 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

<span id="page-6-0"></span>**1 Introduction and functional overview**

The API parameters allow for tracing source and kind of error:

Set debugger breakpoint within error reporting API

Handle the runtime errors by using default values

Log calls and passed parameters in RAM buffer

Module in which error has been detected

Function in which error has been detected

Type of error

Diagnostics document.

Count reported errors

This specification describes the API of the Default Error Tracer. All detected

development and runtime errors in the Basic Software are reported to this module.

The functionality behind the API of this module is not in scope of this specification. It is up to the software developer and software integrator to choose the optimal strategy for his specific application and testing environment. Possible functionalities could be:

Send reported errors via communication interface to external logger

Note: The software requirements of the Default Error Tracer are specified in the SRS

8 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

<span id="page-7-0"></span>**2 Acronyms and abbreviations**

DET: Default Error Tracer.

9 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

The functional requirements of the DET are contained in the SRS Diagnostics [\[6\].](#page-8-4)

AUTOSAR provides a General Specification on Basic Software modules [\[7\]](#page-8-5) (SWS

Thus, the specification SWS BSW General shall be considered as additional and

<span id="page-8-0"></span>**3 Related documentation**

[1] List of Basic Software Modules,

[2] Layered Software Architecture,

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

[5] Specification of ECU Configuration,

AUTOSAR\_SRS\_Diagnostic.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-8-2"></span>**3.2 Related standards and norms**

<span id="page-8-4"></span>[6] Requirements on Diagnostic

<span id="page-8-3"></span>**3.3 Related specification**

Not applicable.

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules,

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

[4] Basic Software Module Description Template,

<span id="page-8-5"></span>[7] General Specification of Basic Software Modules

BSW General), which is also valid for Default Error Tracer.

required specification for Specification Error Tracer.

<span id="page-8-1"></span>**3.1 Input documents** 

10 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

<span id="page-9-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

This specification does not define the functionality behind the error reporting API.

<span id="page-9-2"></span>Memory protection mechanisms of the operating system are not taken into account.

<span id="page-9-1"></span>**4.1 Limitations**

No restrictions.

11 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

**[SWS\_Det\_00004]** ⌈ The Default Error Tracer module's source code shall offer a

**[SWS\_Det\_00037]** ⌈ Det.h includes all user relevant information for the tracing of

header file Det.h, see [Figure 1.](#page-10-2)⌋ (SRS\_BSW\_00300, SRS\_BSW\_00302,

errors reported via its services.⌋ (SRS\_BSW\_00346)

<span id="page-10-0"></span>**5 Dependencies to other modules**

<span id="page-10-1"></span>**5.1 File structure**

<span id="page-10-2"></span>**Figure 1: DET Header Structure**

SRS\_BSW\_00321)

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00019, SWS\_Det\_00020

SWS\_Det\_00999

SWS\_Det\_00018

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00035

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00015

12 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

<span id="page-11-0"></span>**6 Requirements traceability**

interfaces

SRS\_BSW\_00004 All Basic SW Modules shall perform a pre-

imported include files

SRS\_BSW\_00005 Modules of the µC Abstraction Layer (MCAL)

SRS\_BSW\_00006 The source code of software modules above

SRS\_BSW\_00007 All Basic SW Modules written in C language

SRS\_BSW\_00009 All Basic SW Modules shall be documented

SRS\_BSW\_00010 The memory consumption of all Basic SW

SRS\_BSW\_00101 The Basic Software Module shall be able to

SRS\_BSW\_00158 All modules of the AUTOSAR Basic Software

SRS\_BSW\_00159 All modules of the AUTOSAR Basic Software

SRS\_BSW\_00160 Configuration files of AUTOSAR Basic SW

SRS\_BSW\_00161 The AUTOSAR Basic Software shall provide

SRS\_BSW\_00162 The AUTOSAR Basic Software shall provide a hardware abstraction layer

SRS\_BSW\_00167 All AUTOSAR Basic Software Modules shall

enable plausibility checks

SRS\_BSW\_00168 SW components shall be tested by a function

SRS\_BSW\_00170 The AUTOSAR SW Components shall

SRS\_BSW\_00171 Optional functionality of a Basic-SW

SRS\_BSW\_00164 The Implementation of interrupt service

initialization function

implementation

software layers

processor check of the versions of all

may not have hard coded horizontal

processor and compiler dependent.

according to a common standard.

the µC Abstraction Layer (MCAL) shall not be

shall conform to the MISRA C 2012 Standard.

Modules shall be documented for a defined configuration for all supported platforms.

initialize variables and hardware in a separate

shall strictly separate configuration from

shall support a tool based configuration

module shall be readable for human beings

a microcontroller abstraction layer which provides a standardized interface to higher

routines shall be done by the Operating System, complex drivers or modules

provide configuration rules and constraints to

defined in a common API in the Basis-SW

provide information about their dependency from faults, signal qualities, driver demands

component that is not required in the ECU shall be configurable at pre-compile-time

**Requirement Description Satisfied by**

SWS\_Det\_00999

SWS\_Det\_00004

SWS\_Det\_00999

SWS\_Det\_00004

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00009, SWS\_Det\_00010, SWS\_Det\_00011, SWS\_Det\_01001, SWS\_Det\_01003

SWS\_Det\_00999

SWS\_Det\_00011

SWS\_Det\_00004

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

13 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

SRS\_BSW\_00172 The scheduling strategy that is built inside the

SRS\_BSW\_00300 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00301 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00302 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00304 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00306 AUTOSAR Basic Software Modules shall be

SRS\_BSW\_00308 AUTOSAR Basic Software Modules shall not

SRS\_BSW\_00309 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00314 All internal driver modules shall separate the

SRS\_BSW\_00318 Each AUTOSAR Basic Software Module file

SRS\_BSW\_00321 The version numbers of AUTOSAR Basic

according specific rules

SRS\_BSW\_00323 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00325 The runtime of interrupt service routines and

SRS\_BSW\_00328 All AUTOSAR Basic Software Modules shall avoid the duplication of code

SRS\_BSW\_00330 It shall be allowed to use macros instead of

shall be kept short

runtime is critical

compiler and platform independent

indicate all global data with read-only purposes by explicitly assigning the const

modules

C data types

the C file

keyword

routine

file

Basic Software Modules shall be compatible

with the strategy used in the system

be identified by an unambiguous name

only import the necessary information

only export information needed by other

use the following data types instead of native

SRS\_BSW\_00305 Data types naming convention SWS\_Det\_00999

SRS\_BSW\_00307 Global variables naming convention SWS\_Det\_00999

define global data in their header files, but in

SRS\_BSW\_00310 API naming convention SWS\_Det\_00008,

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_Det\_00039

interrupt frame definition from the service

shall provide version numbers in the header

Software Modules shall be enumerated

check passed API parameters for validity

functions where source code is used and

functions that are running in interrupt context

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00301

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00014

SWS\_Det\_00037

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00025, SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00008

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

14 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

SRS\_BSW\_00331 All Basic Software Modules shall strictly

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

other than void if possible

SRS\_BSW\_00360 AUTOSAR Basic Software Modules callback

SRS\_BSW\_00361 All mappings of not standardized keywords of

SRS\_BSW\_00353 All integer type definitions of target and

SRS\_BSW\_00359 All AUTOSAR Basic Software Modules

keyword header

be void

reporting of development errors.

organized in a single type header

mixed

SRS\_BSW\_00342 It shall be possible to create an AUTOSAR

preferably in physical time unit

SRS\_BSW\_00334 All Basic Software Modules shall provide an

separate error and status information

XML file that contains the meta data

SRS\_BSW\_00335 Status values naming convention SWS\_Det\_00999 SRS\_BSW\_00336 Basic SW module shall be able to shutdown SWS\_Det\_00999 SRS\_BSW\_00337 Classification of development errors SWS\_Det\_00026,

SRS\_BSW\_00339 Reporting of production relevant error status SWS\_Det\_00999

ECU out of modules provided as source code and modules provided as object code, even

configuration of Basic SW modules shall be

provide at least a basic set of module files

shall be placed and organized in a standard

allow the enabling/disabling of detection and

compiler specific scope shall be placed and

by AUTOSAR Basic Software Modules shall

callback functions shall avoid return types

functions are allowed to have parameters

compiler specific scope shall be placed and organized in a compiler specific type and

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00035, SWS\_Det\_00180

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

15 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

SRS\_BSW\_00369 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00371 The passing of function pointers as API

SRS\_BSW\_00373 The main processing function of each

Basic Software Modules

SRS\_BSW\_00375 Basic Software Modules shall report wake-up

SRS\_BSW\_00377 A Basic Software Module can return a module

SRS\_BSW\_00379 All software modules shall provide a module

XML description file.

SRS\_BSW\_00380 Configuration parameters being stored in

SRS\_BSW\_00381 The pre-compile time parameters shall be

SRS\_BSW\_00383 The Basic Software Module specifications

SRS\_BSW\_00386 The BSW shall specify the configuration for detecting an error

SRS\_BSW\_00390 Parameter content shall be unique within the

SRS\_BSW\_00394 The Basic Software Module specifications

SRS\_BSW\_00395 The Basic Software Module specifications

SRS\_BSW\_00396 The Basic Software Module specifications

for each parameter/container

SRS\_BSW\_00397 The configuration parameters in pre-compile

via the API

reasons

file

description

SRS\_BSW\_00388 Containers shall be used to group

the same object

module

parameters

dependencies

specific types

not return specific development error codes

parameter is forbidden for all AUTOSAR

AUTOSAR Basic Software Module shall be named according the defined convention

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type SWS\_Det\_00999

identifier in the header file and in the module

memory shall be placed into separate c-files

placed into a separate configuration header

shall specify which other configuration files from other modules they use at least in the

SRS\_BSW\_00385 List possible error notifications SWS\_Det\_00999

configuration parameters that are defined for

SRS\_BSW\_00389 Containers shall have names SWS\_Det\_00999

SRS\_BSW\_00392 Parameters shall have a type SWS\_Det\_00035 SRS\_BSW\_00393 Parameters shall have a range SWS\_Det\_00999

shall specify the scope of the configuration

shall list all configuration parameter

shall specify the supported configuration classes for changing values and multiplicities

time are fixed before compilation starts

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00018

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00024, SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00008, SWS\_Det\_00210

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

16 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

SRS\_BSW\_00398 The link-time configuration is achieved on

SRS\_BSW\_00400 Parameter shall be selected from multiple

loaded and started

SRS\_BSW\_00401 Documentation of multiple instances of

SRS\_BSW\_00404 BSW Modules shall support post-build configuration

SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets

is called

SRS\_BSW\_00406 A static status variable denoting if a BSW

SRS\_BSW\_00407 Each BSW module shall provide a function to

SRS\_BSW\_00409 All production code error ID symbols are

Dem configuration

SRS\_BSW\_00414 Init functions shall have a pointer to a

SRS\_BSW\_00412 References to c-configuration parameters

SRS\_BSW\_00413 An index-based accessing of the instances of BSW modules shall be done

SRS\_BSW\_00415 Interfaces which are provided exclusively for

dedicated header file

SRS\_BSW\_00416 The sequence of modules to be initialized shall be configurable

SRS\_BSW\_00417 Software which is not part of the SW-C shall

SRS\_BSW\_00419 If a pre-compile time configuration parameter

SRS\_BSW\_00422 Pre-de-bouncing of error status information is done within the DEM

into a separate c-file

operational.

SRS\_BSW\_00403 The Basic Software Module specifications

SRS\_BSW\_00399 Parameter-sets shall be located in a separate

and before linking

object code basis in the stage after compiling

segment and shall be loaded after the code

configuration parameters shall be available

shall specify for each parameter/container whether it supports different values or multiplicity in different configuration sets

module is initialized shall be initialized with value 0 before any APIs of the BSW module

read out the version information of a dedicated module implementation

shall be placed into a separate h-file

defined by the Dem module and shall be retrieved by the other BSW modules from

SRS\_BSW\_00410 Compiler switches shall have defined values SWS\_Det\_00999

configuration structure as single parameter

report error events only after the DEM is fully

is implemented as "const" it should be placed

SRS\_BSW\_00423 BSW modules with AUTOSAR interfaces SWS\_Det\_00999

one module shall be separated into a

sets of parameters after code has been

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00181, SWS\_Det\_00184, SWS\_Det\_00187

SWS\_Det\_00009

SWS\_Det\_00009, SWS\_Det\_01001, SWS\_Det\_01003

SWS\_Det\_00200, SWS\_Det\_00202, SWS\_Det\_00203,

17 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

shall be describable with the means of the

provide means to model the defined trigger

documented in the BSW module description

processing function(s) has to be executed in a

SRS\_BSW\_00429 Access to OS is restricted SWS\_Det\_00999

processing functions for read/receive and

be called from task bodies provided by the

to define RAM segments which are not to be

SRS\_BSW\_00439 Enable BSW modules to handle interrupts SWS\_Det\_00999

module shall follow the signature provided by RTE to invoke servers via Rte\_Call API

SRS\_BSW\_00458 Classification of production errors SWS\_Det\_00999 SRS\_BSW\_00463 Naming convention of callout prototypes SWS\_Det\_00180,

SRS\_BSW\_00466 Classification of extended production errors SWS\_Det\_00999 SRS\_BSW\_00480 NullPointer Errors shall follow a naming rule SWS\_Det\_00052

development error report reception service

SW-C Template

modules

template

SRS\_BSW\_00427 ISR functions shall be defined and

SRS\_BSW\_00428 A BSW module shall state if its main

SRS\_BSW\_00432 Modules should have separate main

BSW Scheduler

SRS\_BSW\_00424 BSW module main processing functions shall

SRS\_BSW\_00425 The BSW module description template shall

SRS\_BSW\_00426 BSW Modules shall ensure data consistency

specific order or sequence

write/transmit data path

SRS\_BSW\_00433 Main processing functions are only allowed to

SRS\_BSW\_00437 Memory mapping shall provide the possibility

initialized during startup

SRS\_BSW\_00440 The callback function invocation by the BSW

SRS\_BSW\_00438 Configuration data shall be defined in a

SRS\_BSW\_00441 Naming convention for type, macro and

SRS\_Diag\_04085 The Default Error Tracer shall provide an

SRS\_Diag\_04087 The Default Error Tracer shall provide a

information

SRS\_Diag\_04086 Report errors shall contain a dedicated set of

interface to receive error reports

structure

function

not be allowed to enter a wait state

conditions of schedulable objects

of data which is shared between BSW

SWS\_Det\_00204, SWS\_Det\_00205, SWS\_Det\_00206

SWS\_Det\_00207

SWS\_Det\_00034

SWS\_Det\_01001

SWS\_Det\_01003

SRS\_Diag\_04089 The DET module shall support fan-out of received error reports

SRS\_Diag\_04101 The DET module shall forward its trace events to the DLT

SRS\_Diag\_04143 The Default Error Tracer shall provide an

SRS\_Diag\_04144 The Default Error Tracer shall provide an

interface to receive runtime error reports

interface to receive transient fault reports

18 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

19 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

[SWS\_Det\_00207] ⌈ To support debugging and error tracing during development and runtime, the Default Error Tracer provides functionality for notification of received

<span id="page-18-0"></span>**7 Functional specification**

SWS\_Det\_00008).⌋ (SRS\_BSW\_00101)

recovery information).⌋ ( SRS\_BSW\_00101)

(see SWS\_Det\_00010).⌋ (SRS\_BSW\_00350)

NVRAM initialization for persistent error storage.

information.

<span id="page-18-1"></span>**7.1 Initialization**

specified.

called.

function can be empty.

**7.2 Error Hooks**

<span id="page-18-2"></span>whether Det\_Start will be called.

The Default Error Tracer provides functionality to support error detection and tracing of errors during the development and runtime of Software Components and other Basic Software Modules. For this purpose the Default Error Tracer receives and

Due to the always specific (non generic!) requirements regarding functionality in error

Configurable lists of error hooks will be executed in case of an error report.

**[SWS\_Det\_00019]** ⌈ The DET shall provide the initialization function Det\_Init (see

**[SWS\_Det\_00020]** ⌈ Each call of the Det\_Init function shall be used to set the Default Error Tracer to a defined initial status (e.g. by removing optional error

**Note:** SWS\_Det\_00020 is not testable without knowledge about the non specified

**[SWS\_Det\_00025]** ⌈ The Default Error Tracer shall provide the function Det\_Start

**Note:** The Default Error Tracer's environment can use the function Det\_Start to trigger the Default Error Tracer module for instance (if needed) in case of completed

**Note:** In case the Default Error Tracer does not require a startup call the Det\_Start

**Note:** The integrator can decide by configuration of the EcuM, when Det\_Init will be

**Note:** The integrator can decide by configuration of the EcuM or ModeM, when and

**Note:** The usage and meaning of error recovery information is optional and not

functionality and the probably used optional error recovery information.

 Interfaces will be provided to report errors, allow optional error recovery after reset, to handle optional error recovery information and to retrieve version

evaluates error messages from these components and modules.

cases there is no explicit specification of the DET implementation, except:

20 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

**[SWS\_Det\_00026]** ⌈ Det\_ReportError shall stop execution. Ensure that DET runtime

**Note:** Such recursive call could happen in case of calling an un-initialized module via

error reports. Therefore so called error hooks are configurable. The error hooks will be used to forward error notifications. If at least one error hook has been configured, the Default Error Tracer will notify each received error report by calling the configured error hook(s). Configuration of error hooks is done by the AUTOSAR configuration

**[SWS\_Det\_00035]** ⌈ Each Error\_Hook shall be called with the same set of

Det\_ReportTransientFault and Det\_ReportRuntimeError. The configured callout functions are ECU configurations, see ECUC\_DET\_00005, ECUC\_DET\_00010 and ECUC\_DET\_00011⌋ (SRS\_BSW\_00167,SRS\_BSW\_00392, SRS\_BSW\_00394)

**[SWS\_Det\_00024]** ⌈ If the Default Error Tracer has not been initialized before Det reporting functions are called, the reporting functions shall return immediately without any other action (no Error\_Hook shall be used, no implementer specific function shall

Det\_ReportTransientFault and Det\_ReportRuntimeError shall call immediately all

**[SWS\_Det\_00018]** ⌈ The Default Error Tracer shall execute the corresponding list of

configured DetErrorHook (refer to ECUC\_Det\_00005) in the order given by the

**[SWS\_Det\_00015]** ⌈ Optional implementation specific functionality shall only be

ECUC\_Det\_0011) have been called. Furthermore this functionality shall be pre-

**[SWS\_Det\_00034]** ⌈ Each call of the Det\_ReportError, Det\_ReportTransientFault and Det\_ReportRuntimeError function shall be forwarded to the DLT module, if this is

**[SWS\_Det\_00039]** ⌈ The Det\_ReportError, Det\_ReportTransientFault and Det\_ReportRuntimeError functions shall be reentrant.⌋ (SRS\_BSW\_00312)

errors and DET transient faults are handled such that DET is not called

performed after all configured Error\_Hooks (see ECUC\_Det\_00010 and

methods described in chapter [10.](#page-36-0)⌋ (SRS\_Diag\_04089)

<span id="page-19-0"></span>**7.3 Error Reporting**

⌋ (SRS\_BSW\_00345)

parameters as the corresponding functions Det\_ReportError,

be performed and no error shall be reported).⌋ (SRS\_BSW\_00406)

configured Error\_Hooks (see ECUC\_Det\_00010, ECUC\_Det\_00011).

**[SWS\_Det\_00014]** ⌈ The error report functions Det\_ReportError,

configuration.⌋ (SRS\_BSW\_00403,SRS\_BSW\_00159)

compile-time configurable⌋ (SRS\_BSW\_00171)

an Error\_Hook and would lead to a stack overflow.

available/configured.⌋ (SRS\_Diag\_04101)

recursively.⌋ ( SRS\_BSW\_00337)

21 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

<span id="page-20-0"></span>**7.4 Version Information**

**7.5 Error Classification**

<span id="page-20-1"></span>No deviations from specified handling in BSW\_General.

Development errors, see Section [7.5.1](#page-20-2)

<span id="page-20-2"></span>Extended production errors: not applicable

Runtime errors: not applicable

Transient faults: not applicable

Production errors: not applicable

The Default Error Tracer has the following AUTOSAR errors:

22 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

The call of default error functions will cause calls to all configured callout functions see parameter DetErrorHook, DetReportTransientFault and DetReportRuntimeError.

configured in DetErrorHook (see parameter DetErrorHook, ECUC\_Det\_00005).(

functions configured in DetReportTransientFaultCallout (ECUC\_Det\_00011).

functions configured in DetReportRuntimeErrorCallout (ECUC\_Det\_00010).

**[SWS\_Det\_00501]** ⌈ The calls of Det\_ReportError shall invoke all callback functions

**[SWS\_Det\_00502]** ⌈ The calls of Det\_ReportTransientFault shall invoke all callback

**[SWS\_Det\_00503]** ⌈ The calls of Det\_ReportRuntimeError shall invoke all callback

<span id="page-21-0"></span>**7.5.1 Development Errors**

**[SWS\_Det\_00301]** Development Error Types

Det\_GetVersionInfo:

Det\_GetVersionInfo called with null parameter pointer

<span id="page-21-1"></span>**7.5.2 Runtime Errors**

**7.5.3 Transient Faults**

<span id="page-21-2"></span>DET cannot report runtime errors.

<span id="page-21-3"></span>DET cannot report transient faults.

<span id="page-21-4"></span>There are no production errors in DET.

**7.5.5 Extended Production Errors**

<span id="page-21-5"></span>There are no extended production errors in DET.

**7.5.4 Production Errors**

**7.6 Error detection**

SRS\_BSW\_00345)

(SRS\_BSW\_00345)

(SRS\_BSW\_00345)

⌋ (SRS\_BSW\_00337)

⌈

DET cannot report development errors except the DET\_E\_PARAM\_POINTER in

DET\_E\_PARAM\_POINTER 0x01

*Type of error Related error code Value [hex]*

23 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

**Note:** In case no Error\_Hooks are configured no additional functions are called. However the forwarding to DLT (see DET0340 and SWS\_Det\_00006\_Conf) is still

**[SWS\_Det\_00052]** ⌈ The DET shall notify the error DET\_E\_PARAM\_POINTER to

all functions configured in callouts in case a null pointer error occurs in

<span id="page-22-0"></span>active if configured.

**7.7 Error notification**

Det\_GetVersionInfo.⌋ (SRS\_BSW\_00480)

24 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

<span id="page-23-0"></span>**8 API specification**

<span id="page-23-2"></span>**8.1.1 Imported types**

Module Imported Type Std\_Types Std\_ReturnType

<span id="page-23-3"></span>**8.1.2 Type definitions**

Name: Det\_ConfigType Type: Structure

Range: implementation

<span id="page-23-4"></span>**8.1.3 Function definitions**

Syntax: void Det\_Init(

)

⌋ (SRS\_BSW\_00310, SRS\_BSW\_00358, SRS\_BSW\_00414)

specific

Description: Configuration data structure of the Det module.

**8.1.2.1 Det\_ConfigType**

**[SWS\_Det\_00210]** ⌈

⌋ (SRS\_BSW\_00414)

**8.1.3.1 Det\_Init**

**[SWS\_Det\_00008]** ⌈ Service name: Det\_Init

Service ID[hex]: 0x00

Parameters (inout): None Parameters (out): None Return value: None

Sync/Async: Synchronous Reentrancy: Non Reentrant

Std\_VersionInfoType

**8.1 API**

<span id="page-23-1"></span>The specification of the default error tracer API is provided here.

This section lists all imported types used by the API. Even if the DET does not require new types, some RTE or Component types can be used within the

--

const Det\_ConfigType\* ConfigPtr

Parameters (in): ConfigPtr Pointer to the selected configuration set.

Description: Service to initialize the Default Error Tracer.

configuration of the hook functions. Therefore the DET also has the standardized include structure (see SRS\_BSW\_00447) for modules with service interfaces.

25 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

**8.1.3.2 Det\_ReportError**

Service name: Det\_ReportError

)

Syntax: Std\_ReturnType Det\_ReportError( uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 ErrorId

Sync/Async: Not Applicable: The function never returns

Description: Service to report development errors.

⌋ (SRS\_BSW\_00310, SRS\_Diag\_04086, SRS\_Diag\_04085)

ModuleId Module ID of calling module.

the InstanceId.

ErrorId ID of detected development error

ApiId ID of API service in which error is detected

Return value: Std\_ReturnType never returns a value, but has a return type for compatibility with services and hooks

Note: Det\_ReportError may be callable in interrupt context. Since the DET can be called in normal mode or in interrupt context (from stack or integration) this has to be considered during implementation of the hook functions: Det\_ReportError can be called in interrupt context; this should be considered when halting the system.

(defined in SWS of calling module)

(defined in SWS of calling module).

InstanceId The identifier of the index based instance of a module, starting

from 0, If the module is a single instance module it shall pass 0 as

**[SWS\_Det\_00009]** ⌈

Service ID[hex]: 0x01

Parameters (inout): None Parameters (out): None

**8.1.3.3 Det\_Start**

**[SWS\_Det\_00010]** ⌈

Service ID[hex]: 0x02

Parameters (in): None Parameters (inout): None Parameters (out): None Return value: None

⌋ (SRS\_BSW\_00310)

**[SWS\_Det\_01001]** ⌈

Service name: Det\_Start

Sync/Async: Synchronous Reentrancy: Non Reentrant

Syntax: void Det\_Start(

)

**8.1.3.4 Det\_ReportRuntimeError**

void

Description: Service to start the Default Error Tracer.

Parameters (in):

Reentrancy: Reentrant

26 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

Service name: Det\_ReportRuntimeError

)

Service ID[hex]: 0x04

Parameters (inout): None Parameters (out): None

**[SWS\_Det\_01003]** ⌈

Service ID[hex]: 0x05

Parameters (inout): None Parameters (out): None

Parameters (in):

Return value:

Sync/Async: Synchronous Reentrancy: Reentrant

Parameters (in):

Sync/Async: Synchronous Reentrancy: Reentrant

Syntax: Std\_ReturnType Det\_ReportRuntimeError( uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 ErrorId

ModuleId Module ID of calling module.

the InstanceId.

calling module)

Description: Service to report runtime errors. If a callout has been configured then this callout

Note: Det\_ReportRuntimeError may be callable in interrupt context. Since the DET can be called in normal mode or in interrupt context (from stack or integration) this

Det\_ReportRuntimeError can be called in interrupt context; this hook should be

Return value: Std\_ReturnType returns always E\_OK (is required for services)

has to be considered during implementation of the hook functions:

Syntax: Std\_ReturnType Det\_ReportTransientFault( uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 FaultId

ModuleId Module ID of calling module.

the InstanceId.

SWS of calling module)

shall be called.

⌋ (SRS\_BSW\_00310, SRS\_Diag\_04086, SRS\_Diag\_04143)

reentrant and sufficiently performant.

**8.1.3.5 Det\_ReportTransientFault**

Service name: Det\_ReportTransientFault

)

InstanceId The identifier of the index based instance of a module, starting

ApiId ID of API service in which error is detected (defined in SWS of

ErrorId ID of detected runtime error (defined in SWS of calling module).

InstanceId The identifier of the index based instance of a module, starting

ApiId ID of API service in which transient fault is detected (defined in

FaultId ID of detected transient fault (defined in SWS of calling module).

Std\_ReturnType If no callout exists it shall return E\_OK, otherwise it shall return

from 0, If the module is a single instance module it shall pass 0 as

the value of the configured callout. In case several callouts are configured the logical or (sum) of the callout return values shall be returned. Rationale: since E\_OK=0, E\_OK will be only

from 0, If the module is a single instance module it shall pass 0 as

returned if all are E\_OK, and for multiple error codes there is a

good chance to detect several of them.

shall be called and the returned value of the callout shall be returned. Otherwise it

Description: Service to report transient faults. If a callout has been configured than this callout

Note: Det\_ReportTransientFault may be callable in interrupt context. Since the DET can be called in normal mode or in interrupt context (from stack or integration) this

Det\_ReportTransientFault can be called in interrupt context; this hook should be

Std\_VersionInfoType\* versioninfo

Parameters (out): versioninfo Pointer to where to store the version information of this module.

In case a null pointer is passed, DET\_E\_PARAM\_POINTER is returned, see

returns immediately with E\_OK.

has to be considered during implementation of the hook functions:

⌋ (SRS\_BSW\_00310, SRS\_Diag\_04086, SRS\_Diag\_04144)

reentrant and sufficiently performant.

Service name: Det\_GetVersionInfo

)

Syntax: void Det\_GetVersionInfo(

Description: Returns the version information of this module.

This chapter specifies all required interfaces of other modules.

used and are configured as callouts have to be included.

Note: A list of User\_ErrorHook can be defined.

**8.1.3.6 Det\_GetVersionInfo**

Sync/Async: Synchronous Reentrancy: Reentrant Parameters (in): None Parameters (inout): None

**[SWS\_Det\_00011]** ⌈

Service ID[hex]: 0x03

Return value: None

<span id="page-26-0"></span>SWS\_Det\_00052.

synonym only.

⌋ (SRS\_BSW\_00310, SRS\_BSW\_00318)

**8.1.4 Expected Interfaces**

**8.1.4.1 Mandatory Interfaces**

**8.1.4.2 Optional Interfaces**

of the Default Error Tracer.

API function Description

**[SWS\_Det\_00211]**⌈

27 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

Dlt\_DetForwardErrorTrace Service to forward error reports from Det to Dlt.

This chapter defines the interfaces that are required to fulfill an optional functionality

There is no mandatory expected interface, but all <User\_ErrorHooks> APIs that are

Note: The name of the user API will not be specified, <User\_ErrorHook> is a

28 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

If Det\_ReportRuntimeError function is called, all configured callout functions shall be called (see SWS\_Det\_00503). DetReportRuntimeErrorCallout functions should have

<span id="page-27-0"></span>⌋ ()

0x10.

**[SWS\_Det\_00181]** ⌈

Service ID[hex]: 0x10

Parameters (inout): None Parameters (out): None

Description: -- ⌋ (SRS\_BSW\_00463)

the Service ID 0x11. **[SWS\_Det\_00184]** ⌈

Service ID[hex]: 0x11

Sync/Async: Synchronous Reentrancy: Reentrant

Service name: <DetReportRuntimeErrorCallout>

)

Parameters (in):

Sync/Async: Synchronous Reentrancy: Reentrant

**8.1.5 Callout Functions / Configurable Interfaces**

Syntax: Std\_ReturnType <User\_Error\_Hooks>( uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 ErrorId

same service they should have the same ID.⌋ (SRS\_BSW\_00463,SRS\_BSW\_00394)

Service name: <User\_Error\_Hooks>

)

**[SWS\_Det\_00180]** ⌈ if callout functions are configured, they should have the same signatures as the corresponding functions. If several callouts are defined for the

If Det\_ReportError function is called, all configured callout functions shall be called (see SWS\_Det\_00501). User\_ErrorHooks functions should have the Service ID

ModuleId Module ID of calling module.

the InstanceId.

calling module)

module).

Return value: Std\_ReturnType returns always E\_OK (is required for services)

Syntax: Std\_ReturnType <DetReportRuntimeErrorCallout>(

 uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 ErrorId

Parameters (in): ModuleId Module ID of calling module.

InstanceId The identifier of the index based instance of a module, starting

ApiId ID of API service in which error is detected (defined in SWS of

ErrorId ID of detected development error (defined in SWS of calling

from 0, If the module is a single instance module it shall pass 0 as

InstanceId The identifier of the index based instance of a module, starting

ApiId ID of API service in which error is detected (defined in SWS of

ErrorId ID of detected runtime error (defined in SWS of calling module).

InstanceId The identifier of the index based instance of a module, starting

ApiId ID of API service in which transient fault is detected (defined in

FaultId ID of detected transient fault (defined in SWS of calling module).

from 0, If the module is a single instance module it shall pass 0 as

the InstanceId.

calling module)

If Det\_ReportTransientFault function is called, all configured callout functions shall be called (see SWS\_Det\_00502). DetReportTransientFaultCallout functions should have

Return value: Std\_ReturnType returns always E\_OK (is required for services)

Syntax: Std\_ReturnType <DetReportTransientFaultCallout>(

ModuleId Module ID of calling module.

the InstanceId.

SWS of calling module)

Return value: Std\_ReturnType Value is propagated to caller of Det\_ReportTransientFault.

This chapter defines the AUTOSAR Interfaces of the Default Error Tracer Service

The definitions in this section are interpreted to be in ARPackage

Parameters (inout): None Parameters (out): None

Description: -- ⌋ (SRS\_BSW\_00463)

the Service ID 0x12. **[SWS\_Det\_00187]** ⌈

Service ID[hex]: 0x12

Parameters (inout): None Parameters (out): None

**8.2 Service Interfaces**

AUTOSAR/Services/DET.

<span id="page-28-1"></span>**8.2.1 Scope of this Chapter**

<span id="page-28-0"></span>Description: -- ⌋ (SRS\_BSW\_00463)

(DET).

Parameters (in):

Sync/Async: Synchronous Reentrancy: Reentrant

Service name: <DetReportTransientFaultCallout>

)

 uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 FaultId

from 0, If the module is a single instance module it shall pass 0 as

29 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

30 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

The Default Error Tracer services need a "Module ID" as first argument for the C-

In order to reuse the C API already defined in the Default Error Tracer BSW module, the Default Error Tracer services uses the same argument names as in the C API, even though the names can not directly be mapped into the SW-C world. "Module ID" can preferably be interpreted as either a component or runnable entity but this is the

The Default Error Tracer BSW module was originally developed for supporting the other BSW modules during development phase. It is however possible to also use the Default Error Tracer to perform error tracing during development and runtime of

On each ECU, there is one instance of the Default Error Tracer Service and several

Each component instance may report a development error to the Default Error Tracer Service, and these errors can then be analyzed with debugging tools. The behavior of the Default Error Tracer is not standardized (except the optional forwarding of error reports to the DLT as described in chapter [7.3\)](#page-19-0). Thus, what happens when using

implementations. The Default Error Tracer might for example do one of the following:

Atomic Software Component instances named "clients" which interact with the

DET Service might differ on different ECUs or different Default Error Tracer

Send reported errors via communication interface to external logger

This chapter specifies the ports and port interfaces which are needed in order to

The client-server paradigm is used since more than one parameter has to be

Each AUTOSAR SW-C which uses the service must contain "service ports" in its own SW-C description which will be typed by the same interfaces and which has to be connected to the ports of the Default Error Tracer, so that the RTE, the appropriate

Note: For debugging and tracing purpose e.g. in an Error Hook, the use of additional functionalities offered by "Debugging Module" and "Log and Trace Module" should be

Set debugger breakpoint within error reporting API

Handle runtime errors by providing default values

Log calls and passed parameters in RAM buffer

**8.2.3 Specification of the Ports and Port Interfaces**

operate the Default Error Tracer functionality over the VFB.

IDs and the required symbols can be generated.

decision of the implementer of the SW-C.

**8.2.3.1 General Approach**

<span id="page-29-0"></span>**8.2.2 Overview**

**8.2.2.1 Use Case**

Default Error Tracer Service.

Count reported errors

SW-C's.

<span id="page-29-1"></span>considered.

transferred.

function.

31 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

Comment ID of API service in which error is detected (defined in SWS of

Comment ID of detected development error (defined in SWS of calling

In order to keep the client code independent from the configuration of number of clients, the "Module IDs" are not passed from the clients to Default Error Tracer but are modeled as "port defined argument values" of the Provide ports on the Default

arguments in the operation of the client-server interface. As a further consequence for this approach, there will be separate ports for each "Module ID" both on the client

reserved for Basic Software Modules, all others can be used for application software

[SWS\_Det\_00200] ⌈ For the port interface of the Default Error Tracer service uint8 and uint16 are required and refer to the AUTOSAR data types. ⌋ (SRS\_Diag\_04087)

Error Tracer side. As a consequence, the "Module IDs" will not show up as

The Module ID type is of range 0…65535. Values in the range of 0...255 are

side as well as on the server side.

Name DETService

IsService true

Variation --

ApiId

ErrorId

Comment Service of Default Error Tracer

Possible Errors 0 E\_OK

Comments calls Det\_ReportError with the Module ID of the port

Type uint8

Variation --

Direction IN

Type uint8

Variation --

Direction IN

Possible E\_OK Successfully Reported Error

calling module).

module).

components.

**8.2.3.2 Data Types**

**8.2.3.3 Port Interface**

**[SWS\_Det\_00202]** ⌈

Operations

ReportError

Parameters

Variation --

Comment ID of API service in which error is detected (defined in SWS of

Comment ID of detected runtime error (defined in SWS of calling

32 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

The DET shall provide the following Port for each configured SWC module with the

Errors

ReportRuntimeError

Variation --

ApiId

ErrorId

Parameters

Possible

given name.

**[SWS\_Det\_00205]** ⌈

Name Det\_{Name}

⌋ (SRS\_Diag\_04087)

Comments calls ReportRuntimeError with the Module ID of the port

Type uint8

Variation --

Direction IN

Type uint8

Variation --

Direction IN

Errors E\_OK Successfully Reported Error

<span id="page-31-0"></span>required for all services⌋ (SRS\_Diag\_04087)

**8.2.4 Definition of the Service**

calling module).

module).

[SWS\_Det\_00203] ⌈ The arguments of the C-Api ModuleId and InstanceId are used to identify the component and component instance by using "port defined argument values". The arguments ApiId and ErrorId are not standardized by AUTOSAR for software components. It is up to the implementer of a SW-C to decide about the semantics of the arguments. However, the ApiId typically corresponds to the

operations that can report an error, and ErrorId corresponds to the type of error that is reported. Both ApiId and ErrorId are numbered 0x00..0xFF without specific order. Note that the returned values is always true (E\_OK), since a Std\_ReturnType is

[SWS\_Det\_00204] ⌈ The Provide Ports have a certain relation to the internal behavior of the DET: With each call, the "Module ID" is passed as an additional argument by the RTE to the C-function which implements the associated runnable

entity (feature "port defined argument value").⌋ ( SRS\_Diag\_04087)

33 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

Kind ProvidedPort Interface DETService

Value {ecuc(Det/DetConfigSet/DetModule/DetModuleId.value)}

Value {ecuc(Det/DetConfigSet/DetModule/DetModuleInstance/

DetInstanceId.value)}

DetConfigSet/DetModule/DetModuleInstance.SHORT-NAME)}

Variation Name = {ecuc(Det/DetConfigSet/DetModule.SHORT-NAME)}\_{ecuc(Det/

[SWS\_Det\_00206] ⌈ The "Module IDs" of the DET service are modeled as "port defined argument values". Thus the configuration of those values is part of the RTE

configuration. Pre-compile configuration can be done by changing the XML specification for the ports on the client (SW-C) or service (i.e. DET) side.⌋ (

Type uint16

Type uint8

Description --

<span id="page-32-0"></span>⌋ (SRS\_Diag\_04087)

SRS\_Diag\_04087)

**8.2.5 Configuration of the DET**

Port Defined Argument Value(s)

34 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

**Figure 3 – Det\_ReportError with configured hook**

HALT

Comment: Initialization of Default Error Tracer is performed synchronously

Det\_Init()

Det\_Init()

Det\_Start()

Det\_Start()

**Figure 2: Initialization and start of DET**

«module» Det Det User Integrator Code

> <Det\_Notification> configured

<User\_ErrorHooks>(return, ModuleId, InstanceId, ApiId, ErrorId)

:E\_OK

There are different scenarios: one for each error class (DevelopmentError, RuntimeError and TransientFault) and one for each configuration: no hooks

<span id="page-33-0"></span>**9 Sequence diagrams**

<span id="page-33-1"></span>**9.1 Initialization**

«module» EcuM

<span id="page-33-2"></span>**9.2 Error Reporting**

configured, at least one hook configured.

Det\_ReportError(return, ModuleId, InstanceId, ApiId, ErrorId)

AUTOSAR CP Release 4.3.1

«module» Det

Det User «module» Integrator Code Det

HALT

**Figure 4 – Det\_ReportError without configured hook**

Det User «module» Integrator Code Det

**Figure 5 – Det\_ ReportRuntimeError with configured hook**

Det User «module» Integrator Code Det

> <Det\_General> RuntimeError callouts NOT configured

Det\_ReportError(return, ModuleId, InstanceId, ApiId, ErrorId)

Det\_ReportRuntimeError(return, ModuleId, InstanceId, ApiId, ErrorId)

:E\_OK

Det\_ReportRuntimeError(return, ModuleId, InstanceId, ApiId, ErrorId)

:E\_OK

<Det\_Notification> NOT configured

<Det\_General> configured RuntimeError callouts

<Det\_ReportRuntimeErrorCallout>(return, ModuleId, InstanceId, ApiId, ErrorId)

:E\_OK

35 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

**Figure 6 – Det\_ ReportRuntimeError without configured hook**

Det User «module» Integrator Code Det

**Figure 7 – Det\_ ReportTransientFault with configured hook**

Det User «module» Integrator Code Det

**Figure 8 – Det\_ ReportTransientFault without configured hook**

<Det\_General> TransientFault callouts NOT configured

Det\_ReportTransientFault(return, ModuleId, InstanceId, ApiId, FaultId)

: X

Det\_ReportTransientFault(return, ModuleId, InstanceId, ApiId, FaultId)

:E\_OK

<Det\_General> configured TransientFault callouts

<Det\_ReportTransientFaultCallout>(return, ModuleId, InstanceId, ApiId, FaultId) : X

36 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

DetVersionInfoApi : EcucBooleanParamDef defaultValue = false

DetForwardToDlt : EcucBooleanParamDef upperMultiplicity = 1 lowerMultiplicity = 0

DetErrorHook : EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = \*

[DetReportTransientFaultCallout :](#page-37-1) EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = \*

DetReportRuntimeErrorCallout : EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = \*

DetModule : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

DetInstanceId : EcucIntegerParamDef

DetModuleInstance : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

37 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

DetModuleId : EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 1 max = 65535 min = 4096

+parameter

+subContainer

+parameter

+parameter

+parameter

+parameter

+parameter

symbolicNameValue = true

<span id="page-36-0"></span>**10 Configuration specification**

+container

Det :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-36-1"></span>**10.1Containers and configuration parameters**

The Parameters of DET are described in the following sub-sections.

DetGeneral : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DetNotification : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DetConfigSet : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

[Figure 9](#page-37-1) gives an overview over them.

+container

DetVersionInfoApi : EcucBooleanParamDef defaultValue = false

DetForwardToDlt : EcucBooleanParamDef upperMultiplicity = 1 lowerMultiplicity = 0

DetErrorHook : EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = \*

DetReportTransientFaultCallout : EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = \*

DetReportRuntimeErrorCallout : EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = \*

DetModule : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

DetInstanceId : EcucIntegerParamDef

DetModuleInstance : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

DetModuleId : EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 1 max = 65535 min = 4096

+parameter

+subContainer

+parameter

+parameter

+parameter

+parameter

+parameter

symbolicNameValue = true

38 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

Module Description Det configuration includes the functions to be called at notification. On one

**Figure 9: Parameters of DET**

<span id="page-37-1"></span>Det :EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-37-0"></span>**10.1.1 Det**

Module Name **Det**

DetGeneral : EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DetNotification : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DetConfigSet : EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container

SWS Item **ECUC\_Det\_00001 :** 

+container

+container

side the application functions are specified and in general it can be

whether Dlt shall be called at each call of Det.

DetGeneral 1 Generic configuration parameters of the Det module.

Description Only if the parameter is present and set to true, the Det requires the Dlt

this case the optional interface to Dlt\_Det is required.

Pre-compile time X All Variants

Link time -- Post-build time --

Link time -- Post-build time --

Value Configuration Class Pre-compile time X All Variants

interface and forwards it's call to the function Dlt\_DetForwardErrorTrace. In

decided

Container Name Multiplicity Scope / Dependency

DetConfigSet 0..1 Configuration set container for Det.

DetNotification 0..1 Configuration of the notification functions.

Description Generic configuration parameters of the Det module.

Supported Config Variants VARIANT-PRE-COMPILE

SWS Item **ECUC\_Det\_00002 :** 

SWS Item **ECUC\_Det\_00006 :**  Name DetForwardToDlt Parent Container DetGeneral

Type EcucBooleanParamDef

Container Name DetGeneral

Post-Build Variant Support false

Included Containers

<span id="page-38-0"></span>**10.1.2 DetGeneral**

Configuration Parameters

Multiplicity 0..1

Default value -- Post-Build Variant Multiplicity false Post-Build Variant Value false

Scope / Dependency scope: local

Parent Container DetGeneral

Multiplicity 0..\*

Default value - maxLength - minLength - regularExpression --

SWS Item **ECUC\_Det\_00010 :** 

Type EcucFunctionNameDef

Name DetReportRuntimeErrorCallout

uint8)

Multiplicity Configuration

Class

39 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

Description This parameter defines the existence and the names of callout functions for the corresponding runtime error handler.

The type of these functions shall be identical the type of

Det\_ReportRuntimeError itself: Std\_ReturnType (\*f)(uint16, uint8, uint8,

40 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

Value Configuration Class Pre-compile time X All Variants

Scope / Dependency scope: local

Parent Container DetGeneral

Scope / Dependency scope: local

SWS Item **ECUC\_Det\_00003 :**  Name DetVersionInfoApi Parent Container DetGeneral

Type EcucBooleanParamDef

Multiplicity 0..\*

Default value - maxLength - minLength - regularExpression --

Multiplicity 1

No Included Containers

Default value false Post-Build Variant Value false

<span id="page-39-0"></span>**10.1.3 DetNotification**

Configuration Parameters

Scope / Dependency scope: local

SWS Item **ECUC\_Det\_00004 :**  Container Name DetNotification

SWS Item **ECUC\_Det\_00005 :**  Name DetErrorHook

SWS Item **ECUC\_Det\_00011 :** 

Type EcucFunctionNameDef

Name DetReportTransientFaultCallout

uint8)

Value Configuration Class Pre-compile time X All Variants

version information.

Value Configuration Class Pre-compile time X All Variants

Description Configuration of the notification functions.

Link time -- Post-build time --

true: Version info API enabled. false: Version info API disabled.

Link time -- Post-build time --

Description Pre-processor switch to enable / disable the API to read out the modules

Link time -- Post-build time --

Description This parameter defines the existence and the names of callout functions for the corresponding transient fault handler.

The type of these functions shall be identical the type of

Det\_ReportTransientFault itself: Std\_ReturnType (\*f)(uint16, uint8, uint8,

41 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

Description Unique identifier of the error reporting component. When reporting errors

to the DET, a symbolic name derived from the moduleID has to be used to

Description This container describes a non BSW module that is using the Det via

Service Interface.

DetModule 0..\* This container describes a non BSW module that is using the Det via Service Interface.

Parent Container DetNotification

Type EcucFunctionNameDef

Multiplicity 0..\*

Default value - maxLength - minLength - regularExpression -- Post-Build Variant Multiplicity false Post-Build Variant Value false

Multiplicity Configuration

No Included Containers

<span id="page-40-0"></span>**10.1.4 DetConfigSet**

Configuration Parameters

<span id="page-40-1"></span>**10.1.5 DetModule**

Configuration Parameters

Included Containers

Scope / Dependency scope: local

SWS Item **ECUC\_Det\_00007 :**  Container Name DetConfigSet

SWS Item **ECUC\_Det\_00008 :** 

SWS Item **ECUC\_Det\_00009 :**

Container Name DetModule

Name DetModuleId Parent Container DetModule

Description Configuration set container for Det.

Container Name Multiplicity Scope / Dependency

Class

Description Optional list of functions to be called by the Default Error Tracer in context

itself: Std\_ReturnType (\*f)(uint16, uint8, uint8, uint8).

Pre-compile time X All Variants

The type of these functions shall be identical the type of Det\_ReportError

of each call of Det\_ReportError.

Link time -- Post-build time --

Link time -- Post-build time --

Value Configuration Class Pre-compile time X All Variants

Describes the Instance used for the according Service Port.

when multiple instantiation is used.

Describes the Instance used for the according Service Port.

Pre-compile time X All Variants

It shall be used to differentiate software component instances when

It shall be used to differentiate software component instances when

It shall be used to differentiate software component instances

42 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

identify the reporter.

Value Configuration Class Pre-compile time X All Variants

Container Name Multiplicity Scope / Dependency

Type EcucIntegerParamDef (Symbolic Name generated for this parameter)

Link time -- Post-build time --

multiple instantiation is used.

Link time -- Post-build time --

Description Describes the InstanceId used for the according Service Port.

multiple instantiation is used.

Link time -- Post-build time --

Else it shall be set to 0.

Value Configuration Class Pre-compile time X All Variants

Multiplicity 1

Default value -- Post-Build Variant Value false

Included Containers

Description

Class

Range 4096 .. 65535

Scope / Dependency scope: local

DetModuleInstance 1..\*

<span id="page-41-0"></span>**10.1.6 DetModuleInstance**

Post-Build Variant Multiplicity true

Multiplicity Configuration

Configuration Parameters

Multiplicity 1

No Included Containers

Range 0 .. 255 Default value 0 Post-Build Variant Value false

Scope / Dependency scope: local

SWS Item **ECUC\_Det\_00013 :**  Container Name DetModuleInstance

SWS Item **ECUC\_Det\_00012 :**  Name DetInstanceId Parent Container DetModuleInstance

Type EcucIntegerParamDef

43 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

<span id="page-42-0"></span>**10.2Published Information**

Additional module-specific published parameters are listed below if applicable.

44 of 44 Document ID 017: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

<span id="page-43-0"></span>**11 Not applicable requirements**

SRS\_BSW\_00386, SRS\_BSW\_00458, SRS\_BSW\_00466)

**[SWS\_Det\_00999]** ⌈ These requirements are not applicable to this specification.⌋ (

SRS\_BSW\_00301, SRS\_BSW\_00304, SRS\_BSW\_00305, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00439, SRS\_BSW\_00314, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00334, SRS\_BSW\_00335, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00347, SRS\_BSW\_00441, SRS\_BSW\_00353, SRS\_BSW\_00350, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00440, SRS\_BSW\_00361, SRS\_BSW\_00371, SRS\_BSW\_00373, SRS\_BSW\_00377, SRS\_BSW\_00378, SRS\_BSW\_00379, SRS\_BSW\_00401, SRS\_BSW\_00410, SRS\_BSW\_00413, SRS\_BSW\_00415, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00158, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00172, SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00170, SRS\_BSW\_00380, SRS\_BSW\_00419, SRS\_BSW\_00381, SRS\_BSW\_00412, SRS\_BSW\_00383, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00393, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00438, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00406, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00407, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00369, SRS\_BSW\_00339, SRS\_BSW\_00348, SRS\_BSW\_00357, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00323, SRS\_BSW\_00004, SRS\_BSW\_00409, SRS\_BSW\_00385,