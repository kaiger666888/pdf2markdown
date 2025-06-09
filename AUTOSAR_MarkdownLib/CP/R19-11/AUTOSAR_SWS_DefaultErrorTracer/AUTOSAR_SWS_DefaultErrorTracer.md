Editorial changes in Upracing (from

Changed Document Status from

Harmonized Parameter Structures

 Clarified signature of callbacks Clarification in Error handling

Removed some DET errors from

"SRS\_" to "RS\_")

Final to published

Adapted Specification

Small bug fixes

DET itself.

1 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

**Document Change History**

**Document Title** Specification of Default Error

Tracer

**Date Release Changed by Change Description**

Release Management

Release Management

Release Management

2019-11-28 R19-11 AUTOSAR

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

**Part of AUTOSAR Standard** Classic Platform

**Document Identification No** 17

2018-10-31 4.4.0 AUTOSAR

2017-12-08 4.3.1 AUTOSAR

 Improved Sequence Diagrams Added Description of Callouts

Changed Port Defined Arguments in

(8.1.5)

Service

parameter

Service

Improved traceability

Added DetModuleInstance

Harmonized Traceability

Ensured consistent usage of

development errors in all modules

Made TransientFaults an BSW-

2 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Release Management

2016-11-30 4.3.0 AUTOSAR

2015-07-31 4.2.2 AUTOSAR

Release Management

Extended & renamed

routines New Routines

and

DevelopmentErrorTracer to DefaultErrorTracer by adding

Det\_ReportRountineError and

Det\_ReportRountineErrorCallout

Det\_ReportTransientFaultCallout

improvements in document structure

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

requirements

Det\_ReportTransientFault New configuration paramaters

3 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

**Document Change History**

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

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

Legal disclaimer revised

conventions

extended

Initial Release

Added API GetVersionInfo to

Document meta information

Small layout adaptations made

Changed to new SWS template

Added SRS\_BSW\_00436 to

traceability matrix Added Memmap.h Added Chapter 11

 Legal disclaimer revised "Advice for users" revised "Revision Information" added

harmonize SWS with AUTOSAR

4 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

**Document Change History**

**Date Release Changed by Change Description**

Administration

Administration

Administration

Administration

Administration

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2006-05-16 2.0 AUTOSAR

2005-05-31 1.0 AUTOSAR

5 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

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

8 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

<span id="page-7-0"></span>**1 Introduction and functional overview**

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

9 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

<span id="page-8-0"></span>**2 Acronyms and abbreviations**

DET: Default Error Tracer.

10 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

The functional requirements of the DET are contained in the SRS BSW [\[6\]](#page-9-4) in Section

AUTOSAR provides a General Specification on Basic Software modules [\[7\]](#page-9-5) (SWS BSW General), containing Section "Error Classification" with information how to

<span id="page-9-0"></span>**3 Related documentation**

[1] List of Basic Software Modules,

[2] Layered Software Architecture,

AUTOSAR\_TR\_BSWModuleList.pdf

AUTOSAR\_SRS\_BSWGeneral.pdf

[5] Specification of ECU Configuration,

AUTOSAR\_SRS\_BSWGeneral.pdf

AUTOSAR\_SWS\_BSWGeneral.pdf

<span id="page-9-2"></span>**3.2 Related standards and norms**

**3.3 Related specification**

"Fault Oepration and Error Detection".

<span id="page-9-3"></span>Not applicable.

design error handling.

AUTOSAR\_TPS\_ECUConfiguration.pdf

AUTOSAR\_EXP\_LayeredSoftwareArchitecture.pdf

[3] General Requirements on Basic Software Modules,

<span id="page-9-4"></span>[6] General Requirements on Basic Software Modules

<span id="page-9-5"></span>[7] General Specification of Basic Software Modules

AUTOSAR\_TPS\_BSWModuleDescriptionTemplate.pdf

[4] Basic Software Module Description Template,

<span id="page-9-1"></span>**3.1 Input documents** 

11 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

<span id="page-10-0"></span>**4 Constraints and assumptions**

**4.2 Applicability to car domains**

This specification does not define the functionality behind the error reporting API.

<span id="page-10-2"></span>Memory protection mechanisms of the operating system are not taken into account.

<span id="page-10-1"></span>**4.1 Limitations**

No restrictions.

12 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

<span id="page-11-0"></span>**5 Dependencies to other modules**

errors reported via its services.⌋ (SRS\_BSW\_00346)

**[SWS\_Det\_00037]** ⌈ Det.h includes all user relevant information for the tracing of

<span id="page-11-1"></span>**5.1 File structure**

SWS\_Det\_01001, SWS\_Det\_01003

SWS\_Det\_00205

SWS\_Det\_00204

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00019, SWS\_Det\_00020

SWS\_Det\_00018

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

13 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

<span id="page-12-0"></span>**6 Requirements traceability**

**Requirement Description Satisfied by**

RS\_Diag\_04085 - SWS\_Det\_00009 RS\_Diag\_04086 - SWS\_Det\_00009,

RS\_Diag\_04087 - SWS\_Det\_00202,

RS\_Diag\_04143 - SWS\_Det\_01001 RS\_Diag\_04144 - SWS\_Det\_01003

development error report reception service

processor check of the versions of all

(MCAL) may not have hard coded

above the µC Abstraction Layer (MCAL) shall not be processor and compiler

shall conform to the MISRA C 2012

according to a common standard.

initialize variables and hardware in a separate initialization function

Software shall support a tool based

SRS\_BSW\_00158 - SWS\_Det\_00999

module shall be readable for human beings

provide a microcontroller abstraction layer which provides a standardized interface to

provide a hardware abstraction layer

routines shall be done by the Operating

Modules shall be documented for a defined configuration for all supported platforms.

SRS\_ARTICP\_04087 The Default Error Tracer shall provide a

SRS\_BSW\_00004 All Basic SW Modules shall perform a pre-

imported include files

horizontal interfaces

SRS\_BSW\_00007 All Basic SW Modules written in C language

SRS\_BSW\_00009 All Basic SW Modules shall be documented

SRS\_BSW\_00010 The memory consumption of all Basic SW

SRS\_BSW\_00101 The Basic Software Module shall be able to

SRS\_BSW\_00159 All modules of the AUTOSAR Basic

configuration

SRS\_BSW\_00161 The AUTOSAR Basic Software shall

SRS\_BSW\_00162 The AUTOSAR Basic Software shall

SRS\_BSW\_00164 The Implementation of interrupt service

SRS\_BSW\_00160 Configuration files of AUTOSAR Basic SW

higher software layers

SRS\_BSW\_00005 Modules of the µC Abstraction Layer

SRS\_BSW\_00006 The source code of software modules

dependent.

Standard.

SWS\_Det\_00035

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00015

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00009, SWS\_Det\_00010, SWS\_Det\_00011, SWS\_Det\_01001, SWS\_Det\_01003

SWS\_Det\_00999

SWS\_Det\_00011

SWS\_Det\_00999

SWS\_Det\_00999

14 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

System, complex drivers or modules

provide configuration rules and constraints

function defined in a common API in the

provide information about their dependency from faults, signal qualities, driver demands

component that is not required in the ECU shall be configurable at pre-compile-time

the Basic Software Modules shall be compatible with the strategy used in the

only import the necessary information

use the following data types instead of

SRS\_BSW\_00305 Data types naming convention SWS\_Det\_00999

SRS\_BSW\_00307 Global variables naming convention SWS\_Det\_00999

not define global data in their header files,

indicate all global data with read-only purposes by explicitly assigning the const

SRS\_BSW\_00310 API naming convention SWS\_Det\_00008,

SRS\_BSW\_00312 Shared code shall be reentrant SWS\_Det\_00039

the interrupt frame definition from the

shall provide version numbers in the header

check passed API parameters for validity

and functions that are running in interrupt

compiler and platform independent

SRS\_BSW\_00167 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00168 SW components shall be tested by a

SRS\_BSW\_00170 The AUTOSAR SW Components shall

SRS\_BSW\_00171 Optional functionality of a Basic-SW

system

SRS\_BSW\_00172 The scheduling strategy that is built inside

SRS\_BSW\_00301 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00304 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00306 AUTOSAR Basic Software Modules shall be

SRS\_BSW\_00308 AUTOSAR Basic Software Modules shall

SRS\_BSW\_00309 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00314 All internal driver modules shall separate

SRS\_BSW\_00318 Each AUTOSAR Basic Software Module file

SRS\_BSW\_00323 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00325 The runtime of interrupt service routines

service routine

file

but in the C file

keyword

native C data types

Basis-SW

to enable plausibility checks

SWS\_Det\_00999

SWS\_Det\_00999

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

15 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

context shall be kept short

functions where source code is used and

separate error and status information

XML file that contains the meta data

SRS\_BSW\_00335 Status values naming convention SWS\_Det\_00999 SRS\_BSW\_00336 Basic SW module shall be able to shutdown SWS\_Det\_00999 SRS\_BSW\_00337 Classification of development errors SWS\_Det\_00026,

SRS\_BSW\_00339 Reporting of production relevant error status SWS\_Det\_00999

ECU out of modules provided as source code and modules provided as object code,

configuration of Basic SW modules shall be

provide at least a basic set of module files

shall be placed and organized in a standard

allow the enabling/disabling of detection and reporting of development errors.

compiler specific scope shall be placed and

implemented by AUTOSAR Basic Software

callback functions shall avoid return types

organized in a single type header

preferably in physical time unit

of BSW drivers shall be in place

SRS\_BSW\_00328 All AUTOSAR Basic Software Modules shall avoid the duplication of code

SRS\_BSW\_00330 It shall be allowed to use macros instead of

runtime is critical

SRS\_BSW\_00331 All Basic Software Modules shall strictly

SRS\_BSW\_00341 Module documentation shall contains all needed informations

even mixed

SRS\_BSW\_00343 The unit of time for specification and

SRS\_BSW\_00344 BSW Modules shall support link-time configuration

SRS\_BSW\_00345 BSW Modules shall support pre-compile configuration

SRS\_BSW\_00346 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00347 A Naming seperation of different instances

SRS\_BSW\_00348 All AUTOSAR standard types and constants

SRS\_BSW\_00350 All AUTOSAR Basic Software Modules shall

SRS\_BSW\_00357 For success/failure of an API call a standard return type shall be defined

Modules shall be void

other than void if possible

SRS\_BSW\_00359 All AUTOSAR Basic Software Modules

type header file

SRS\_BSW\_00353 All integer type definitions of target and

SRS\_BSW\_00358 The return type of init() functions

SRS\_BSW\_00342 It shall be possible to create an AUTOSAR

SRS\_BSW\_00334 All Basic Software Modules shall provide an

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

SWS\_Det\_00999

SWS\_Det\_00035, SWS\_Det\_00180

SWS\_Det\_00999

16 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

SRS\_BSW\_00360 AUTOSAR Basic Software Modules

parameters

via the API

SRS\_BSW\_00371 The passing of function pointers as API

SRS\_BSW\_00373 The main processing function of each

up reasons

SRS\_BSW\_00377 A Basic Software Module can return a module specific types

SRS\_BSW\_00375 Basic Software Modules shall report wake-

SRS\_BSW\_00379 All software modules shall provide a module

SRS\_BSW\_00380 Configuration parameters being stored in

SRS\_BSW\_00383 The Basic Software Module specifications

SRS\_BSW\_00386 The BSW shall specify the configuration for detecting an error

for the same object

SRS\_BSW\_00390 Parameter content shall be unique within the module

SRS\_BSW\_00394 The Basic Software Module specifications

SRS\_BSW\_00395 The Basic Software Module specifications

parameters

dependencies

description

SRS\_BSW\_00388 Containers shall be used to group

module XML description file.

SRS\_BSW\_00361 All mappings of not standardized keywords

and keyword header

SRS\_BSW\_00369 All AUTOSAR Basic Software Modules shall

Basic Software Modules

callback functions are allowed to have

of compiler specific scope shall be placed and organized in a compiler specific type

not return specific development error codes

parameter is forbidden for all AUTOSAR

AUTOSAR Basic Software Module shall be named according the defined convention

SRS\_BSW\_00378 AUTOSAR shall provide a boolean type SWS\_Det\_00999

memory shall be placed into separate c-files

shall specify which other configuration files from other modules they use at least in the

SRS\_BSW\_00381 - SWS\_Det\_00999

SRS\_BSW\_00385 List possible error notifications SWS\_Det\_00999

configuration parameters that are defined

SRS\_BSW\_00389 Containers shall have names SWS\_Det\_00999

SRS\_BSW\_00392 Parameters shall have a type SWS\_Det\_00035 SRS\_BSW\_00393 Parameters shall have a range SWS\_Det\_00999

shall specify the scope of the configuration

shall list all configuration parameter

SRS\_BSW\_00396 The Basic Software Module specifications SWS\_Det\_00999

identifier in the header file and in the

SWS\_Det\_00999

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

17 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

shall specify the supported configuration

multiplicities for each parameter/container

compile time are fixed before compilation

separate segment and shall be loaded after

sets of parameters after code has been

configuration parameters shall be available

shall specify for each parameter/container whether it supports different values or multiplicity in different configuration sets

module is initialized shall be initialized with value 0 before any APIs of the BSW module

to read out the version information of a dedicated module implementation

defined by the Dem module and shall be retrieved by the other BSW modules from

SRS\_BSW\_00412 - SWS\_Det\_00999

configuration structure as single parameter

for one module shall be separated into a

report error events only after the DEM is

object code basis in the stage after

compiling and before linking

classes for changing values and

SRS\_BSW\_00397 The configuration parameters in pre-

SRS\_BSW\_00399 Parameter-sets shall be located in a

the code

SRS\_BSW\_00398 The link-time configuration is achieved on

SRS\_BSW\_00400 Parameter shall be selected from multiple

loaded and started

SRS\_BSW\_00403 The Basic Software Module specifications

SRS\_BSW\_00401 Documentation of multiple instances of

SRS\_BSW\_00404 BSW Modules shall support post-build configuration

SRS\_BSW\_00405 BSW Modules shall support multiple configuration sets

is called

SRS\_BSW\_00406 A static status variable denoting if a BSW

SRS\_BSW\_00407 Each BSW module shall provide a function

SRS\_BSW\_00409 All production code error ID symbols are

Dem configuration

SRS\_BSW\_00413 An index-based accessing of the instances

of BSW modules shall be done

SRS\_BSW\_00410 Compiler switches shall have defined

SRS\_BSW\_00414 Init functions shall have a pointer to a

SRS\_BSW\_00415 Interfaces which are provided exclusively

dedicated header file

SRS\_BSW\_00417 Software which is not part of the SW-C shall

SRS\_BSW\_00416 The sequence of modules to be initialized shall be configurable

values

starts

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

SWS\_Det\_00999

SWS\_Det\_00999

SWS\_Det\_00181, SWS\_Det\_00184, SWS\_Det\_00187

18 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

fully operational.

SRS\_BSW\_00422 Pre-de-bouncing of error status information is done within the DEM

SRS\_BSW\_00423 BSW modules with AUTOSAR interfaces

SW-C Template

SRS\_BSW\_00424 BSW module main processing functions

SRS\_BSW\_00426 BSW Modules shall ensure data

SRS\_BSW\_00427 ISR functions shall be defined and

SRS\_BSW\_00428 A BSW module shall state if its main

SRS\_BSW\_00432 Modules should have separate main

SRS\_BSW\_00437 Memory mapping shall provide the

structure

template

SRS\_BSW\_00425 The BSW module description template shall

between BSW modules

a specific order or sequence

write/transmit data path

SRS\_BSW\_00433 Main processing functions are only allowed

the BSW Scheduler

SRS\_BSW\_00438 Configuration data shall be defined in a

SRS\_BSW\_00440 The callback function invocation by the

SRS\_BSW\_00441 Naming convention for type, macro and

Rte\_Call API

function

parameter is implemented as "const" it should be placed into a separate c-file

shall be describable with the means of the

shall not be allowed to enter a wait state

conditions of schedulable objects

consistency of data which is shared

provide means to model the defined trigger

documented in the BSW module description

processing function(s) has to be executed in

SRS\_BSW\_00429 Access to OS is restricted SWS\_Det\_00999

processing functions for read/receive and

to be called from task bodies provided by

possibility to define RAM segments which are not to be initialized during startup

SRS\_BSW\_00439 Enable BSW modules to handle interrupts SWS\_Det\_00999

BSW module shall follow the signature provided by RTE to invoke servers via

SRS\_BSW\_00458 Classification of production errors SWS\_Det\_00999 SRS\_BSW\_00463 Naming convention of callout prototypes SWS\_Det\_00180,

SRS\_BSW\_00466 Classification of extended production errors SWS\_Det\_00999 SRS\_BSW\_00480 NullPointer Errors shall follow a naming rule SWS\_Det\_00052

SRS\_BSW\_00419 If a pre-compile time configuration

19 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

20 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

[SWS\_Det\_00207] ⌈ To support debugging and error tracing during development and runtime, the Default Error Tracer provides functionality for notification of received

<span id="page-19-0"></span>**7 Functional specification**

SWS\_Det\_00008).⌋ (SRS\_BSW\_00101)

recovery information).⌋ ( SRS\_BSW\_00101)

(see SWS\_Det\_00010).⌋ (SRS\_BSW\_00350)

NVRAM initialization for persistent error storage.

information.

<span id="page-19-1"></span>**7.1 Initialization**

specified.

called.

function can be empty.

**7.2 Error Hooks**

<span id="page-19-2"></span>whether Det\_Start will be called.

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

21 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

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

parameters as the corresponding functions Det\_ReportError,

be performed and no error shall be reported).⌋ (SRS\_BSW\_00406)

configured Error\_Hooks (see ECUC\_Det\_00010, ECUC\_Det\_00011).

**[SWS\_Det\_00014]** ⌈ The error report functions Det\_ReportError,

configuration.⌋ (SRS\_BSW\_00403,SRS\_BSW\_00159)

compile-time configurable⌋ (SRS\_BSW\_00171)

an Error\_Hook and would lead to a stack overflow.

methods described in chapter [10.](#page-39-0)⌋ ()

<span id="page-20-0"></span>**7.3 Error Reporting**

⌋ (SRS\_BSW\_00345)

available/configured.⌋ ()

recursively.⌋ ( SRS\_BSW\_00337)

22 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

<span id="page-21-0"></span>**7.4 Version Information**

**7.5 Error Classification**

<span id="page-21-1"></span>No deviations from specified handling in BSW\_General.

Development errors, see Section [7.5.1](#page-21-2)

<span id="page-21-2"></span>Extended production errors: not applicable

Runtime errors: not applicable

Transient faults: not applicable

Production errors: not applicable

The Default Error Tracer has the following AUTOSAR errors:

23 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

The call of default error functions will cause calls to all configured callout functions see parameter DetErrorHook, DetReportTransientFault and DetReportRuntimeError.

configured in DetErrorHook (see parameter DetErrorHook, ECUC\_Det\_00005).(

functions configured in DetReportTransientFaultCallout (ECUC\_Det\_00011).

functions configured in DetReportRuntimeErrorCallout (ECUC\_Det\_00010).

**[SWS\_Det\_00501]** ⌈ The calls of Det\_ReportError shall invoke all callback functions

**[SWS\_Det\_00502]** ⌈ The calls of Det\_ReportTransientFault shall invoke all callback

**[SWS\_Det\_00503]** ⌈ The calls of Det\_ReportRuntimeError shall invoke all callback

<span id="page-22-0"></span>**7.5.1 Development Errors**

**[SWS\_Det\_00301]** Development Error Types

Det\_GetVersionInfo:

Det\_GetVersionInfo called with null parameter pointer

<span id="page-22-1"></span>**7.5.2 Runtime Errors**

**7.5.3 Transient Faults**

<span id="page-22-2"></span>DET cannot report runtime errors.

<span id="page-22-3"></span>DET cannot report transient faults.

<span id="page-22-4"></span>There are no production errors in DET.

**7.5.5 Extended Production Errors**

<span id="page-22-5"></span>There are no extended production errors in DET.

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

24 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

**Note:** In case no Error\_Hooks are configured no additional functions are called. However the forwarding to DLT (see DET0340 and SWS\_Det\_00006\_Conf) is still

**[SWS\_Det\_00052]** ⌈ The DET shall notify the error DET\_E\_PARAM\_POINTER to

all functions configured in callouts in case a null pointer error occurs in

<span id="page-23-0"></span>active if configured.

**7.7 Error notification**

Det\_GetVersionInfo.⌋ (SRS\_BSW\_00480)

25 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

*Type* --

*Comment* --

<span id="page-24-0"></span>**8 API specification**

<span id="page-24-2"></span>**8.1.1 Imported types**

**8.1.2 Type definitions**

*Kind* Structure

*Available via* Det.h

<span id="page-24-4"></span>**8.1.3 Function definitions**

*Service Name* Det\_Init

⌋(SRS\_BSW\_00414)

**8.1.3.1 Det\_Init**

**[SWS\_Det\_00008]**⌈

*Name* Det\_ConfigType

**8.1.2.1 Det\_ConfigType**

**[SWS\_Det\_00210]**⌈

*Elements*

**8.1 API**

**[]**⌈

Std

<span id="page-24-3"></span>⌋()

<span id="page-24-1"></span>The specification of the default error tracer API is provided here.

*Module Header File Imported Type*

implementation specific

*Description* Configuration data structure of the Det module.

This section lists all imported types used by the API. Even if the DET does not require new types, some RTE or Component types can be used within the

Std\_Types.h Std\_ReturnType

Std\_Types.h Std\_VersionInfoType

configuration of the hook functions. Therefore the DET also has the standardized include structure (see SRS\_BSW\_00447) for modules with service interfaces.

26 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

The identifier of the index based instance of a module, starting from 0, If the module is a single instance module it shall pass 0 as the

ApiId ID of API service in which error is detected (defined in SWS of calling

ErrorId ID of detected development error (defined in SWS of calling module).

*Syntax*

void Det\_Init (

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

*Description* Service to initialize the Default Error Tracer.

Std\_ReturnType Det\_ReportError (

ModuleId Module ID of calling module.

InstanceId.

module)

 uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 ErrorId

*Sync/Async* Not Applicable: The function never returns

InstanceId

)

*Service ID [hex]* 0x00

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Det.h

**8.1.3.2 Det\_ReportError**

*Service Name* Det\_ReportError

)

**[SWS\_Det\_00009]**⌈

*[hex]* 0x01

*Reentrancy* Reentrant

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*(in)*

⌋(SRS\_BSW\_00310, SRS\_BSW\_00358, SRS\_BSW\_00414)

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

const Det\_ConfigType\* ConfigPtr

never returns a value, but has a return type for compatibility with

27 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

Std\_ReturnType Det\_ReportRuntimeError (

*Return value* Std\_-

*Available via* Det.h

**8.1.3.3 Det\_Start**

*Syntax*

**[SWS\_Det\_00010]**⌈

ReturnType

⌋(SRS\_BSW\_00310, RS\_Diag\_04086, RS\_Diag\_04085)

*Service Name* Det\_Start

*Service ID [hex]* 0x02

*Parameters (in)* None

*Parameters (inout)* None

*Parameters (out)* None

*Return value* None

*Available via* Det.h

**8.1.3.4 Det\_ReportRuntimeError**

*Service Name* Det\_ReportRuntimeError

)

 uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 ErrorId

⌋(SRS\_BSW\_00310)

*Syntax*

**[SWS\_Det\_01001]**⌈

*Sync/Async* Synchronous

*Reentrancy* Non Reentrant

*Description* Service to report development errors.

services and hooks

Note: Det\_ReportError may be callable in interrupt context. Since the DET can be called in normal mode or in interrupt context (from stack or integration) this has to be considered during implementation of the hook functions: Det\_ReportError can be called in interrupt context; this should be considered when halting the system.

void Det\_Start (

 void )

*Description* Service to start the Default Error Tracer.

The identifier of the index based instance of a module, starting from 0, If the module is a single instance module it shall pass 0 as the

ApiId ID of API service in which error is detected (defined in SWS of calling

ErrorId ID of detected runtime error (defined in SWS of calling module).

ReturnType returns always E\_OK (is required for services)

*Description* Service to report runtime errors. If a callout has been configured then this callout

Note: Det\_ReportRuntimeError may be callable in interrupt context. Since the DET can be called in normal mode or in interrupt context (from stack or integration) this

Det\_ReportRuntimeError can be called in interrupt context; this hook should be

Std\_ReturnType Det\_ReportTransientFault (

has to be considered during implementation of the hook functions:

28 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_-

*Available via* Det.h

**[SWS\_Det\_01003]**⌈

*Service* 

*Syntax*

*Service ID* 

*[hex]* 0x05

*(in)*

*[hex]* 0x04

*Sync/Async* Synchronous

InstanceId

shall be called.

⌋(SRS\_BSW\_00310, RS\_Diag\_04086, RS\_Diag\_04143)

reentrant and sufficiently performant.

**8.1.3.5 Det\_ReportTransientFault**

*Name* Det\_ReportTransientFault

)

*Sync/Async* Synchronous

*Reentrancy* Reentrant

 uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 FaultId

ModuleId Module ID of calling module.

InstanceId.

module)

*Reentrancy* Reentrant

The identifier of the index based instance of a module, starting from 0, If the module is a single instance module it shall pass 0 as the InstanceId.

If no callout exists it shall return E\_OK, otherwise it shall return the value of the configured callout. In case several callouts are configured the logical or (sum) of the callout return values shall be returned. Rationale: since E\_OK=0, E\_OK will be only returned if all are E\_OK, and for multiple error codes there is a good chance to detect several of them.

ApiId ID of API service in which transient fault is detected (defined in SWS of

FaultId ID of detected transient fault (defined in SWS of calling module).

Service to report transient faults. If a callout has been configured than this callout shall be called and the returned value of the callout shall be returned. Otherwise it

Note: Det\_ReportTransientFault may be callable in interrupt context. Since the DET can be called in normal mode or in interrupt context (from stack or integration) this

Det\_ReportTransientFault can be called in interrupt context; this hook should be

29 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

*Parameters* 

*Parameters* 

*Parameters* 

*Return value*

*Description*

*Available via* Det.h

*(inout)* None

*(out)* None

Instance Id

Std\_- Return-Type

⌋(SRS\_BSW\_00310, RS\_Diag\_04086, RS\_Diag\_04144)

reentrant and sufficiently performant.

*Service Name* Det\_GetVersionInfo

)

**8.1.3.6 Det\_GetVersionInfo**

**[SWS\_Det\_00011]**⌈

*Service ID [hex]* 0x03

*Parameters (in)* None

*Parameters (inout)* None

*Return value* None

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Syntax*

ModuleId Module ID of calling module.

calling module)

returns immediately with E\_OK.

has to be considered during implementation of the hook functions:

void Det\_GetVersionInfo (

Std\_VersionInfoType\* versioninfo

*(in)*

30 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

*Description* Returns the version information of this module.

This chapter specifies all required interfaces of other modules.

used and are configured as callouts have to be included.

Note: A list of User\_ErrorHook can be defined.

*API Function Header File Description*

**8.1.5 Callout Functions / Configurable Interfaces**

same service they should have the same ID.⌋ (SRS\_BSW\_00463,SRS\_BSW\_00394)

In case a null pointer is passed, DET\_E\_PARAM\_POINTER is returned, see

There is no mandatory expected interface, but all <User\_ErrorHooks> APIs that are

This chapter defines the interfaces that are required to fulfill an optional functionality

Dlt\_DetForwardErrorTrace Dlt\_Det.h Service to forward error reports from Det to Dlt.

**[SWS\_Det\_00180]** ⌈ if callout functions are configured, they should have the same signatures as the corresponding functions. If several callouts are defined for the

If Det\_ReportError function is called, all configured callout functions shall be called (see SWS\_Det\_00501). User\_ErrorHooks functions should have the Service ID

Std\_ReturnType <User\_Error\_Hooks> (

Note: The name of the user API will not be specified, <User\_ErrorHook> is a

*Available via* Det.h

<span id="page-29-0"></span>SWS\_Det\_00052.

synonym only.

<span id="page-29-1"></span>⌋()⌋ ()

0x10.

*Syntax*

**[SWS\_Det\_00181]**⌈

*Service Name* <User\_Error\_Hooks>

 uint16 ModuleId, uint8 InstanceId,

⌋(SRS\_BSW\_00310, SRS\_BSW\_00318)

**8.1.4 Expected Interfaces**

**8.1.4.1 Mandatory Interfaces**

**8.1.4.2 Optional Interfaces**

of the Default Error Tracer.

**[SWS\_Det\_00211]**⌈ **[]**⌈

The identifier of the index based instance of a module, starting from 0, If the module is a single instance module it shall pass 0 as the

ApiId ID of API service in which error is detected (defined in SWS of calling

ErrorId ID of detected development error (defined in SWS of calling module).

ReturnType returns always E\_OK (is required for services)

If Det\_ReportRuntimeError function is called, all configured callout functions shall be called (see SWS\_Det\_00503). DetReportRuntimeErrorCallout functions should have

Std\_ReturnType <DetReportRuntimeErrorCallout> (

31 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

 uint8 ApiId, uint8 ErrorId

ModuleId Module ID of calling module.

InstanceId.

module)

)

InstanceId

*Service ID* 

*Parameters* 

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_-

⌋(SRS\_BSW\_00463)

the Service ID 0x11. **[SWS\_Det\_00184]**⌈

*Syntax*

*Service ID* 

*[hex]* 0x11

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Available via* Det\_Externals.h

*Service Name* <DetReportRuntimeErrorCallout>

)

 uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 ErrorId

*Parameters* ModuleId Module ID of calling module.

*Description* --

*(in)*

*[hex]* 0x10

*Sync/Async* Synchronous

*Reentrancy* Reentrant

The identifier of the index based instance of a module, starting from 0, If the module is a single instance module it shall pass 0 as the

ApiId ID of API service in which error is detected (defined in SWS of calling

ErrorId ID of detected runtime error (defined in SWS of calling module).

ReturnType returns always E\_OK (is required for services)

If Det\_ReportTransientFault function is called, all configured callout functions shall be called (see SWS\_Det\_00502). DetReportTransientFaultCallout functions should have

Std\_ReturnType <DetReportTransientFaultCallout> (

32 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

The identifier of the index based instance of a module, starting from 0, If the module is a single instance module it shall pass 0 as the

ApiId ID of API service in which transient fault is detected (defined in SWS

FaultId ID of detected transient fault (defined in SWS of calling module).

*(in)*

*Parameters* 

*Parameters* 

*(inout)* None

*(out)* None

*Return value* Std\_-

⌋(SRS\_BSW\_00463)

the Service ID 0x12. **[SWS\_Det\_00187]**⌈

*Syntax*

*Service ID* 

*Parameters* 

*Parameters* 

*(inout)* None

*(in)*

*[hex]* 0x12

*Sync/Async* Synchronous

*Reentrancy* Reentrant

*Available via* Det\_Externals.h

)

InstanceId

*Service Name* <DetReportTransientFaultCallout>

 uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 FaultId

ModuleId Module ID of calling module.

InstanceId.

of calling module)

*Description* --

InstanceId

InstanceId.

module)

ReturnType Value is propagated to caller of Det\_ReportTransientFault.

33 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

*Parameters* 

*(out)* None

*Return value* Std\_-

<span id="page-32-0"></span>⌋(SRS\_BSW\_00463)

*Available via* Det\_Externals.h

**8.2 Service Interfaces**

**8.2.1.1 General Approach**

transferred.

function.

components.

<span id="page-32-1"></span>**8.2.1 Specification of the Ports and Port Interfaces**

operate the Default Error Tracer functionality over the VFB.

IDs and the required symbols can be generated.

decision of the implementer of the SW-C.

side as well as on the server side.

This chapter specifies the ports and port interfaces which are needed in order to

The client-server paradigm is used since more than one parameter has to be

Each AUTOSAR SW-C which uses the service must contain "service ports" in its own SW-C description which will be typed by the same interfaces and which has to be connected to the ports of the Default Error Tracer, so that the RTE, the appropriate

In order to reuse the C API already defined in the Default Error Tracer BSW module, the Default Error Tracer services uses the same argument names as in the C API, even though the names can not directly be mapped into the SW-C world. "Module ID" can preferably be interpreted as either a component or runnable entity but this is the

The Default Error Tracer services need a "Module ID" as first argument for the C-

In order to keep the client code independent from the configuration of number of clients, the "Module IDs" are not passed from the clients to Default Error Tracer but are modeled as "port defined argument values" of the Provide ports on the Default

arguments in the operation of the client-server interface. As a further consequence for this approach, there will be separate ports for each "Module ID" both on the client

reserved for Basic Software Modules, all others can be used for application software

Error Tracer side. As a consequence, the "Module IDs" will not show up as

The Module ID type is of range 0…65535. Values in the range of 0...255 are

*Description* --

34 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

*Comment* ID of API service in which error is detected (defined in SWS of calling

*Comment* ID of detected development error (defined in SWS of calling module).

[SWS\_Det\_00200] ⌈ For the port interface of the Default Error Tracer service uint8

and uint16 are required and refer to the AUTOSAR data types. ⌋ ()

*Possible Errors* 0 E\_OK Operation successful

*Comment* Service of Default Error Tracer

*Comment* calls Det\_ReportError with the Module ID of the port

module).

*Comment* calls ReportRuntimeError with the Module ID of the port

**8.2.1.2 Data Types**

**8.2.1.3 Port Interface**

*Name* DETService

*IsService* true

ApiId

*Type* uint8

*Direction* IN

*Variation* --

*Type* uint8

*Direction* IN

*Variation* --

ErrorId

*Variation* --

*Operation* ReportError

*Variation* --

*Parameters*

*Possible* 

*Errors* E\_OK

*Variation* --

*Parameters*

*Operation* ReportRuntimeError

ApiId

*Type* uint8

**[SWS\_Det\_00202]**⌈

*Comment* ID of API service in which error is detected (defined in SWS of calling

*Comment* ID of detected runtime error (defined in SWS of calling module).

[SWS\_Det\_00203] ⌈ The arguments of the C-Api ModuleId and InstanceId are used to identify the component and component instance by using "port defined argument values". The arguments ApiId and ErrorId are not standardized by AUTOSAR for software components. It is up to the implementer of a SW-C to decide about the semantics of the arguments. However, the ApiId typically corresponds to the

operations that can report an error, and ErrorId corresponds to the type of error that is reported. Both ApiId and ErrorId are numbered 0x00..0xFF without specific order. Note that the returned values is always true (E\_OK), since a Std\_ReturnType is

[SWS\_Det\_00204] ⌈ The Provide Ports have a certain relation to the internal behavior of the DET: With each call, the "Module ID" is passed as an additional argument by the RTE to the C-function which implements the associated runnable

The DET shall provide the following Port for each configured SWC module with the

entity (feature "port defined argument value").⌋ ( SRS\_ARTICP\_04087)

*Kind* ProvidedPort *Interface* DETService

*Type* uint16

*Type* uint8

35 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

*Value* {ecuc(Det/DetConfigSet/DetModule/DetModuleId.value)}

*Value* {ecuc(Det/DetConfigSet/DetModule/DetModuleInstance/Det

*Direction* IN

*Variation* --

*Type* uint8

*Direction* IN

*Variation* --

*Possible* 

*Errors* E\_OK

<span id="page-34-0"></span>required for all services⌋ ()

**8.2.2 Definition of the Service**

⌋(RS\_Diag\_04087)

given name.

*Port Defined Argument Value(s)*

**[SWS\_Det\_00205]**⌈

*Description* --

*Name* Det\_{Name}

ErrorId

module).

36 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

InstanceId.value)}

*Variation* Name = {ecuc(Det/DetConfigSet/DetModule.SHORT-NAME)}\_{ecuc(Det/Det ConfigSet/DetModule/DetModuleInstance.SHORT-NAME)}

[SWS\_Det\_00206] ⌈ The "Module IDs" of the DET service are modeled as "port defined argument values". Thus the configuration of those values is part of the RTE

configuration. Pre-compile configuration can be done by changing the XML specification for the ports on the client (SW-C) or service (i.e. DET) side.⌋ ()

<span id="page-35-0"></span>⌋(RS\_Diag\_04087)

**8.2.3 Configuration of the DET**

37 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

HALT

**Figure 2 – Det\_ReportError with configured hook**

Comment: Initialization of Default Error Tracer is performed synchronously

Det\_Init()

Det\_Init()

Det\_Start()

**Figure 1: Initialization and start of DET**

«module» Det Det User Integrator Code

> <Det\_Notification> configured

<User\_ErrorHooks>(return, ModuleId, InstanceId, ApiId, ErrorId)

:E\_OK

There are different scenarios: one for each error class (DevelopmentError, RuntimeError and TransientFault) and one for each configuration: no hooks

Det\_Start()

<span id="page-36-0"></span>**9 Sequence diagrams**

<span id="page-36-1"></span>**9.1 Initialization**

«module» EcuM

<span id="page-36-2"></span>**9.2 Error Reporting**

configured, at least one hook configured.

Det\_ReportError(return, ModuleId, InstanceId, ApiId, ErrorId)

AUTOSAR CP R19-11

«module» Det

Det User «module» Integrator Code Det

HALT

**Figure 3 – Det\_ReportError without configured hook**

Det User «module» Integrator Code Det

**Figure 4 – Det\_ ReportRuntimeError with configured hook**

Det User «module» Integrator Code Det

Det\_ReportError(return, ModuleId, InstanceId, ApiId, ErrorId)

Det\_ReportRuntimeError(return, ModuleId, InstanceId, ApiId, ErrorId)

:E\_OK

:E\_OK

Det\_ReportRuntimeError(return, ModuleId, InstanceId, ApiId, ErrorId)

<Det\_Notification> NOT configured

<Det\_General> configured RuntimeError callouts

<Det\_Notification> RuntimeError callouts NOT configured

<Det\_ReportRuntimeErrorCallout>(return, ModuleId, InstanceId, ApiId, ErrorId)

:E\_OK

38 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

**Figure 5 – Det\_ ReportRuntimeError without configured hook**

Det User «module» Integrator Code Det

**Figure 6 – Det\_ ReportTransientFault with configured hook**

Det User «module» Integrator Code Det

**Figure 7 – Det\_ ReportTransientFault without configured hook**

<Det\_Notification> TransientFault callouts NOT configured

: X

Det\_ReportTransientFault(return, ModuleId, InstanceId, ApiId, FaultId)

:E\_OK

Det\_ReportTransientFault(return, ModuleId, InstanceId, ApiId, FaultId)

<Det\_Notification> configured TransientFault callouts

<Det\_ReportTransientFaultCallout>(return, ModuleId, InstanceId, ApiId, FaultId) : X

39 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

DetVersionInfoApi: EcucBooleanParamDef defaultValue = false

DetForwardToDlt: EcucBooleanParamDef upperMultiplicity = 1 lowerMultiplicity = 0

DetErrorHook: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = \*

[DetReportTransientFaultCallout:](#page-40-1)  EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = \*

DetReportRuntimeErrorCallout: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = \*

DetModule: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

DetInstanceId: EcucIntegerParamDef

DetModuleInstance: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

40 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

DetModuleId: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 1 max = 65535 min = 4096

+parameter

+subContainer

+parameter

+parameter

+parameter

+parameter

+parameter

symbolicNameValue = true

<span id="page-39-0"></span>**10 Configuration specification**

+container

+container

+container

[Figure 8](#page-40-1) gives an overview over them.

Det: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-39-1"></span>**10.1Containers and configuration parameters**

The Parameters of DET are described in the following sub-sections.

DetGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

DetNotification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DetConfigSet: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DetVersionInfoApi: EcucBooleanParamDef defaultValue = false

DetForwardToDlt: EcucBooleanParamDef upperMultiplicity = 1 lowerMultiplicity = 0

DetErrorHook: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = \*

DetReportTransientFaultCallout: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = \*

DetReportRuntimeErrorCallout: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = \*

DetModule: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

DetInstanceId: EcucIntegerParamDef

DetModuleInstance: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

DetModuleId: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 1 max = 65535 min = 4096

+parameter

+subContainer

+parameter

+parameter

+parameter

+parameter

+parameter

symbolicNameValue = true

41 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

Module Description Det configuration includes the functions to be called at notification. On one

**Figure 8: Parameters of DET**

<span id="page-40-1"></span>Det: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-40-0"></span>**10.1.1 Det**

Module Name **Det**

DetGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

+container

+container

SWS Item **ECUC\_Det\_00001 :** 

DetNotification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DetConfigSet: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

side the application functions are specified and in general it can be

whether Dlt shall be called at each call of Det.

DetGeneral 1 Generic configuration parameters of the Det module.

Description Only if the parameter is present and set to true, the Det requires the Dlt

this case the optional interface to Dlt\_Det is required.

Pre-compile time X All Variants

Link time -- Post-build time --

Link time -- Post-build time --

true: Version info API enabled. false: Version info API disabled.

Link time --

Value Configuration Class Pre-compile time X All Variants

version information.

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

<span id="page-41-0"></span>**10.1.2 DetGeneral**

Parent Container Det

Multiplicity 0..1

Default value -- Post-Build Variant Multiplicity false Post-Build Variant Value false

Multiplicity 1

Default value false Post-Build Variant Value false

Scope / Dependency scope: local

SWS Item **ECUC\_Det\_00003 :**  Name DetVersionInfoApi Parent Container DetGeneral

Type EcucBooleanParamDef

Multiplicity Configuration

Class

Configuration Parameters

42 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

Description Pre-processor switch to enable / disable the API to read out the modules

43 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

Description This parameter defines the existence and the names of callout functions for the corresponding runtime error handler.

The type of these functions shall be identical the type of

Det\_ReportRuntimeError itself: Std\_ReturnType (\*f)(uint16, uint8, uint8,

Post-build time --

Description Optional list of functions to be called by the Default Error Tracer in context

itself: Std\_ReturnType (\*f)(uint16, uint8, uint8, uint8).

Pre-compile time X All Variants

The type of these functions shall be identical the type of Det\_ReportError

of each call of Det\_ReportError.

Link time -- Post-build time --

Link time -- Post-build time --

Value Configuration Class Pre-compile time X All Variants

Scope / Dependency scope: local

SWS Item **ECUC\_Det\_00004 :**  Container Name DetNotification

SWS Item **ECUC\_Det\_00005 :**  Name DetErrorHook Parent Container DetNotification

Type EcucFunctionNameDef

Description Configuration of the notification functions.

No Included Containers

<span id="page-42-0"></span>**10.1.3 DetNotification**

Parent Container Det

Multiplicity 0..\*

Default value - maxLength - minLength - regularExpression -- Post-Build Variant Multiplicity false Post-Build Variant Value false

Multiplicity Configuration

Scope / Dependency scope: local

Parent Container DetNotification

Multiplicity 0..\*

Default value - maxLength - minLength - regularExpression --

SWS Item **ECUC\_Det\_00010 :** 

Type EcucFunctionNameDef

Name DetReportRuntimeErrorCallout

uint8)

Value Configuration Class Pre-compile time X All Variants

Class

Configuration Parameters

44 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

Description This container describes a non BSW module that is using the Det via

Service Interface.

DetModule 0..\* This container describes a non BSW module that is using the Det via Service Interface.

Link time -- Post-build time --

Description This parameter defines the existence and the names of callout functions for the corresponding transient fault handler.

The type of these functions shall be identical the type of

Det\_ReportTransientFault itself: Std\_ReturnType (\*f)(uint16, uint8, uint8,

Scope / Dependency scope: local

Parent Container DetNotification

Multiplicity 0..\*

Default value - maxLength - minLength - regularExpression --

No Included Containers

<span id="page-43-0"></span>**10.1.4 DetConfigSet**

Parent Container Det

Configuration Parameters

<span id="page-43-1"></span>**10.1.5 DetModule**

Configuration Parameters

Included Containers

Scope / Dependency scope: local

SWS Item **ECUC\_Det\_00007 :**  Container Name DetConfigSet

SWS Item **ECUC\_Det\_00008 :** 

SWS Item **ECUC\_Det\_00009 :** 

Container Name DetModule Parent Container DetConfigSet

Description Configuration set container for Det.

Container Name Multiplicity Scope / Dependency

SWS Item **ECUC\_Det\_00011 :** 

Type EcucFunctionNameDef

Name DetReportTransientFaultCallout

uint8)

Value Configuration Class Pre-compile time X All Variants

Link time -- Post-build time --

45 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

Description Unique identifier of the error reporting component. When reporting errors

Type EcucIntegerParamDef (Symbolic Name generated for this parameter)

Link time -- Post-build time --

multiple instantiation is used.

Link time -- Post-build time --

Description Describes the InstanceId used for the according Service Port.

multiple instantiation is used.

Link time -- Post-build time --

Else it shall be set to 0.

Value Configuration Class Pre-compile time X All Variants

identify the reporter.

Value Configuration Class Pre-compile time X All Variants

Container Name Multiplicity Scope / Dependency

to the DET, a symbolic name derived from the moduleID has to be used to

Describes the Instance used for the according Service Port.

when multiple instantiation is used.

Describes the Instance used for the according Service Port.

Pre-compile time X All Variants

It shall be used to differentiate software component instances when

It shall be used to differentiate software component instances when

It shall be used to differentiate software component instances

Name DetModuleId Parent Container DetModule

Range 4096 .. 65535

Scope / Dependency scope: local

DetModuleInstance 1..\*

<span id="page-44-0"></span>**10.1.6 DetModuleInstance**

Parent Container DetModule

Post-Build Variant Multiplicity true

Multiplicity Configuration

Configuration Parameters

Multiplicity 1

Range 0 .. 255 Default value 0 Post-Build Variant Value false

Scope / Dependency scope: local

SWS Item **ECUC\_Det\_00013 :**  Container Name DetModuleInstance

SWS Item **ECUC\_Det\_00012 :**  Name DetInstanceId Parent Container DetModuleInstance

Type EcucIntegerParamDef

Multiplicity 1

Default value -- Post-Build Variant Value false

Included Containers

Description

Class

46 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

Additional module-specific published parameters are listed below if applicable.

No Included Containers

<span id="page-45-0"></span>**10.2Published Information**

47 of 47 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer - AUTOSAR confidential -

<span id="page-46-0"></span>**11 Not applicable requirements**

SRS\_BSW\_00386, SRS\_BSW\_00458, SRS\_BSW\_00466)

**[SWS\_Det\_00999]** ⌈ These requirements are not applicable to this specification.⌋ (

SRS\_BSW\_00301, SRS\_BSW\_00304, SRS\_BSW\_00305, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00439, SRS\_BSW\_00314, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00334, SRS\_BSW\_00335, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00347, SRS\_BSW\_00441, SRS\_BSW\_00353, SRS\_BSW\_00350, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00440, SRS\_BSW\_00361, SRS\_BSW\_00371, SRS\_BSW\_00373, SRS\_BSW\_00377, SRS\_BSW\_00378, SRS\_BSW\_00379, SRS\_BSW\_00401, SRS\_BSW\_00410, SRS\_BSW\_00413, SRS\_BSW\_00415, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00158, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00172, SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00170, SRS\_BSW\_00380, SRS\_BSW\_00419, SRS\_BSW\_00381, SRS\_BSW\_00412, SRS\_BSW\_00383, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_00390, SRS\_BSW\_00393, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_BSW\_00438, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00406, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00407, SRS\_BSW\_00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00369, SRS\_BSW\_00339, SRS\_BSW\_00348, SRS\_BSW\_00357, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00323, SRS\_BSW\_00004, SRS\_BSW\_00409, SRS\_BSW\_00385,