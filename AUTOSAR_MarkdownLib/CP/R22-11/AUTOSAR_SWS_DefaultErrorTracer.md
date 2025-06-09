• Added not applicable requirement

SWS\_Det\_00009 solved. Also SWS\_Det\_00208 adapted. • Clarification of APIs defined as "Synchronous /Asynchronous"

• Editorial changes in Upracing (from

• Changed Document Status from

• Harmonized Parameter Structures

• Clarified signature of callbacks • Clarification in Error handling • Removed some DET errors from

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

• Inconsistency between SWS\_Det\_00024 and

(Det\_ReportError) • Editorial change

• Editorial Changes

"SRS\_" to "RS\_")

Final to published

• Adapted Specification

• Small bug fixes

DET itself

1 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

• Editorial Changes

**Document Title** Specification of Default Error Tracer

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R22-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 17

• Improved Sequence Diagrams

Service

parameter

routines • New Routines

BSW-Service

• Improved traceability

• Added DetModuleInstance

• Made TransientFaults an

• Harmonized Traceability

• Extended and renamed

• NEnsured consistent usage of

DevelopmentErrorTracer to DefaultErrorTracer by adding

Det\_ReportRountineError and Det\_ReportTransientFault • New configuration paramaters

• Improved requirement format of

• Removed chapter(s) on change

• Formalized service descriptions

• Clarifications related to include

• Harmonized requirements according

• Structural but non-functional

SWS\_DET\_00050

and creation • Editorial changes

documentation

to SWS\_General

structure etc.

Det\_ReportRountineErrorCallout and Det\_ReportTransientFaultCallout

improvements in document structure

development errors in all modules

• Added Description of Callouts (8.1.5) • Changed Port Defined Arguments in

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-03-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

2 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

• DLT is now an optional interface of

• Harmonized parameter error

• Removed known limitation of

• Changed Tracing to requirements now located in SRS\_Debugging • Added a Std\_ReturnType value to

• Harmonized configuration classes • Adopted to the changed general

DET

handling

Revision 4.0.1

Det\_ReportError

• Legal disclaimer revised • Chapter 10.3 revised

• Added API GetVersionInfo to

• Document meta information

• Small layout adaptations made

• Changed to new SWS template

• Added SRS\_BSW\_00436 to

traceability matrix • Added Memmap.h • Added Chapter 11

• Legal disclaimer revised • "Advice for users" revised • "Revision Information" added

harmonize SWS with AUTOSAR

requirements

conventions

extended

Administration • Legal disclaimer revised

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2005-05-31 1.0 AUTOSAR

2006-05-16 2.0

Administration

Administration

Administration

Administration

AUTOSAR Release

Administration

Administration • Initial Release

3 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other modules](#page-10-0) 11

[6 Requirements Tracing](#page-11-0) 12

[7 Functional specification](#page-18-0) 19

[8 API specification](#page-22-0) 23

5 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

[8.1 API](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.1.1 Imported types](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.1.2 Type definitions](#page-22-3) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.1.2.1 Det\\_ConfigType](#page-22-4) . . . . . . . . . . . . . . . . . . . . . 23 [8.1.3 Function definitions](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . 24 [8.1.3.1 Det\\_Init](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [8.1.3.2 Det\\_ReportError](#page-23-2) . . . . . . . . . . . . . . . . . . . . 24 [8.1.3.3 Det\\_Start](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.1.3.4 Det\\_ReportRuntimeError](#page-24-1) . . . . . . . . . . . . . . . 25 [8.1.3.5 Det\\_ReportTransientFault](#page-25-0) . . . . . . . . . . . . . . . 26 [8.1.3.6 Det\\_GetVersionInfo](#page-26-0) . . . . . . . . . . . . . . . . . . . 27 [8.1.4 Expected Interfaces](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . 27 [8.1.4.1 Mandatory Interfaces](#page-26-2) . . . . . . . . . . . . . . . . . . 27 [8.1.4.2 Optional Interfaces](#page-26-3) . . . . . . . . . . . . . . . . . . . 27 [8.1.5 Callout Functions / Configurable Interfaces](#page-27-0) . . . . . . . . . . 28

[7.1 Initialization](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.2 Error Hooks](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.3 Error Reporting](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.4 Version Information](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.5 Error Classification](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.5.1 Development Errors](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . 22 [7.5.2 Runtime Errors](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.5.3 Transient Faults](#page-21-2) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.5.4 Production Errors](#page-21-3) . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.5.5 Extended Production Errors](#page-21-4) . . . . . . . . . . . . . . . . . . . 22

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 File structure](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[8.2 Service Interfaces](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.2.1 Specification of the Ports and Port Interfaces](#page-29-1) . . . . . . . . . 30 [8.2.1.1 General Approach](#page-29-2) . . . . . . . . . . . . . . . . . . . 30 [8.2.1.2 Data Types](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.1.3 Port Interface](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.2 Definition of the Service](#page-31-0) . . . . . . . . . . . . . . . . . . . . . 32 [8.2.3 Configuration of the DET](#page-31-1) . . . . . . . . . . . . . . . . . . . . 32

[9 Sequence diagrams](#page-32-0) 34

[10 Configuration specification](#page-41-0) 42

[A Not applicable requirements](#page-48-1) 49

6 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

[9.1 Initialization](#page-33-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [9.2 Error Reporting](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35

[10.1 How to read this chapter](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [10.2 Containers and configuration parameters](#page-41-2) . . . . . . . . . . . . . . . . . 42 [10.2.1 Det](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [10.2.2 DetGeneral](#page-43-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [10.2.3 DetNotification](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [10.2.4 DetConfigSet](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [10.2.5 DetModule](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [10.2.6 DetModuleInstance](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . 47 [10.3 Published Information](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [10.4 Published Information](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 48

<span id="page-6-0"></span>**1 Introduction and functional overview**

parameters allow for tracing source and kind of error:

• Module in which error has been detected

• Function in which error has been detected

• Set debugger breakpoint within error reporting API

• Handle the runtime errors by using default values

• Log calls and passed parameters in RAM buffer

• Type of error

• Count reported errors

Diagnostics document.

This specification describes the API of the Default Error Tracer. All detected development and runtime errors in the Basic Software are reported to this module. The API

The functionality behind the API of this module is not in scope of this specification. It is up to the software developer and software integrator to choose the optimal strategy for his specific application and testing environment. Possible functionalities could be:

• Send reported errors via communication interface to external logger

Note: The software requirements of the Default Error Tracer are specified in the SRS

7 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

DET: Default Error Tracer.

Tracer module that are not included in the [\[1,](#page-8-3) AUTOSAR glossary].

The glossary below includes acronyms and abbreviations relevant to the Default Error

8 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

<span id="page-8-0"></span>**3 Related documentation**

AUTOSAR\_TR\_Glossary

<span id="page-8-5"></span>[3] Requirements on Diagnostics AUTOSAR\_RS\_Diagnostics

<span id="page-8-2"></span>**3.2 Related specification**

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

<span id="page-8-3"></span>[1] Glossary

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-8-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

9 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

<span id="page-8-4"></span>[2] General Specification of Basic Software Modules

<span id="page-8-6"></span>[4] General Requirements on Basic Software Modules

General], which is also valid for Default Error Tracer.

quired specification for Default Error Tracer.

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-2"></span>**4.2 Applicability to car domains**

This specification does not define the functionality behind the error reporting API.

Memory protection mechanisms of the operating system are not taken into account.

10 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

<span id="page-9-1"></span>**4.1 Limitations**

No restrictions.

<span id="page-10-0"></span>**5 Dependencies to other modules**

reported via its services.c*[\(SRS\\_BSW\\_00346\)](#page-13-0)*

<span id="page-10-2"></span>**[SWS\_Det\_00037]** dDet.h includes all user relevant information for the tracing of errors

11 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

<span id="page-10-1"></span>**5.1 File structure**

[\[SWS\\_Det\\_01003\]](#page-25-1)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_00018\]](#page-19-2)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_00019\]](#page-18-2) [\[SWS\\_Det\\_00020\]](#page-18-3)

<span id="page-11-0"></span>**6 Requirements Tracing**

<span id="page-11-16"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall

include files

dependent.

<span id="page-11-10"></span>**[SRS\_BSW\_00007]** All Basic SW Modules written in

<span id="page-11-11"></span>**[SRS\_BSW\_00009]** All Basic SW Modules shall be

<span id="page-11-12"></span>**[SRS\_BSW\_00010]** The memory consumption of all

platforms.

<span id="page-11-1"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall

<span id="page-11-2"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR

<span id="page-11-13"></span>**[SRS\_BSW\_00160]** Configuration files of AUTOSAR

<span id="page-11-14"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software

<span id="page-11-15"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software

<span id="page-11-8"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction

<span id="page-11-9"></span>**[SRS\_BSW\_00006]** The source code of software

The following tables reference the requirements specified in [\[3\]](#page-8-5) and [\[4\]](#page-8-6) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

<span id="page-11-3"></span>**[RS\_Diag\_04086]** No description [\[SWS\\_Det\\_00009\]](#page-23-3) [\[SWS\\_Det\\_01001\]](#page-24-2)

<span id="page-11-7"></span>**[RS\_Diag\_04087]** No description [\[SWS\\_Det\\_00202\]](#page-30-2) [\[SWS\\_Det\\_00205\]](#page-31-2)

requirement this means that this requirement is not fulfilled by this document.

<span id="page-11-4"></span>**Requirement Description Satisfied by [RS\_Diag\_04085]** No description [\[SWS\\_Det\\_00009\]](#page-23-3)

<span id="page-11-6"></span><span id="page-11-5"></span>**[RS\_Diag\_04143]** No description [\[SWS\\_Det\\_01001\]](#page-24-2) **[RS\_Diag\_04144]** No description [\[SWS\\_Det\\_01003\]](#page-25-1)

> perform a pre-processor check of the versions of all imported

Layer (MCAL) may not have hard coded horizontal interfaces

Abstraction Layer (MCAL) shall not be processor and compiler

C language shall conform to the MISRA C 2012 Standard.

documented according to a

Basic SW Modules shall be documented for a defined configuration for all supported

be able to initialize variables and

Basic Software shall support a tool based configuration

Basic SW module shall be readable for human beings

shall provide a hardware

12 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

abstraction layer

shall provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

hardware in a separate initialization function

common standard.

modules above the µC

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_00010\]](#page-24-3) [\[SWS\\_Det\\_00011\]](#page-26-4) [\[SWS\\_Det\\_01001\]](#page-24-2) [\[SWS\\_Det\\_01003\]](#page-25-1)

[\[SWS\\_Det\\_00015\]](#page-19-4) [\[SWS\\_Det\\_91002\]](#page-27-1)

[\[SWS\\_Det\\_00035\]](#page-19-3)

**Requirement Description Satisfied by**

Modules shall provide configuration rules and

by a function defined in a common API in the Basis-SW

service routines shall be done by the Operating System, complex drivers or modules

constraints to enable plausibility

shall provide information about their dependency from faults, signal qualities, driver demands

Basic-SW component that is not required in the ECU shall be configurable at pre-compile-time

built inside the Basic Software Modules shall be compatible with the strategy used in the

Modules shall only import the necessary information

AUTOSAR data types instead of

Modules shall be compiler and

Modules shall not define global data in their header files, but in

Modules shall indicate all global data with read-only purposes by explicitly assigning the const

<span id="page-12-2"></span>**[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_Det\\_00039\]](#page-20-2)

<span id="page-12-3"></span>**[SRS\_BSW\_00310]** API naming convention [\[SWS\\_Det\\_00008\]](#page-23-4) [\[SWS\\_Det\\_00009\]](#page-23-3)

13 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

<span id="page-12-6"></span>**[SRS\_BSW\_00305]** Data types naming convention [\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

Modules shall use only

native C data types

platform independent

<span id="page-12-11"></span>**[SRS\_BSW\_00164]** The Implementation of interrupt

<span id="page-12-0"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

checks

<span id="page-12-14"></span>**[SRS\_BSW\_00168]** SW components shall be tested

<span id="page-12-13"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components

<span id="page-12-1"></span>**[SRS\_BSW\_00171]** Optional functionality of a

<span id="page-12-12"></span>**[SRS\_BSW\_00172]** The scheduling strategy that is

system

<span id="page-12-4"></span>**[SRS\_BSW\_00301]** All AUTOSAR Basic Software

<span id="page-12-5"></span>**[SRS\_BSW\_00304]** All AUTOSAR Basic Software

<span id="page-12-7"></span>**[SRS\_BSW\_00306]** AUTOSAR Basic Software

<span id="page-12-8"></span>**[SRS\_BSW\_00307]** Global variables naming

<span id="page-12-9"></span>**[SRS\_BSW\_00308]** AUTOSAR Basic Software

convention

the C file

keyword

<span id="page-12-10"></span>**[SRS\_BSW\_00309]** All AUTOSAR Basic Software

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_00014\]](#page-19-5)

[\[SWS\\_Det\\_00037\]](#page-10-2)

[\[SWS\\_Det\\_00026\]](#page-20-3) [\[SWS\\_Det\\_00301\]](#page-21-5)

[\[SWS\\_Det\\_00011\]](#page-26-4)

**Requirement Description Satisfied by**

separate the interrupt frame definition from the service

Module file shall provide version numbers in the header file

Modules shall check passed API

routines and functions that are running in interrupt context shall

parameters for validity

Modules shall avoid the duplication of code

instead of functions where source code is used and runtime

strictly separate error and status

provide an XML file that contains

contains all needed informations

AUTOSAR ECU out of modules provided as source code and modules provided as object

and configuration of Basic SW modules shall be preferably in

<span id="page-13-4"></span>**[SRS\_BSW\_00314]** All internal driver modules shall

routine

<span id="page-13-17"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-13-5"></span>**[SRS\_BSW\_00325]** The runtime of interrupt service

<span id="page-13-6"></span>**[SRS\_BSW\_00328]** All AUTOSAR Basic Software

<span id="page-13-7"></span>**[SRS\_BSW\_00330]** It shall be allowed to use macros

is critical

<span id="page-13-8"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

information

the meta data

convention

<span id="page-13-15"></span>**[SRS\_BSW\_00336]** Basic SW module shall be able to shutdown

<span id="page-13-2"></span>**[SRS\_BSW\_00337]** Classification of development errors

<span id="page-13-11"></span>**[SRS\_BSW\_00341]** Module documentation shall

<span id="page-13-12"></span>**[SRS\_BSW\_00342]** It shall be possible to create an

<span id="page-13-13"></span>**[SRS\_BSW\_00343]** The unit of time for specification

<span id="page-13-14"></span>**[SRS\_BSW\_00344]** BSW Modules shall support

<span id="page-13-1"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-13-0"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic Software

code, even mixed

physical time unit

link-time configuration

pre-compile configuration

basic set of module files

Modules shall provide at least a

14 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

<span id="page-13-16"></span>**[SRS\_BSW\_00339]** Reporting of production relevant error status

<span id="page-13-9"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall

<span id="page-13-10"></span>**[SRS\_BSW\_00335]** Status values naming

be kept short

<span id="page-13-3"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic Software

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_00008\]](#page-23-4)

[\[SWS\\_Det\\_00025\]](#page-18-4) [\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

**Requirement Description Satisfied by**

instances of BSW drivers shall

and constants shall be placed and organized in a standard type

Modules shall allow the enabling/disabling of detection and reporting of development

target and compiler specific scope shall be placed and organized in a single type

a standard return type shall be

Modules callback functions shall avoid return types other than

Modules callback functions are allowed to have parameters

Modules shall not return specific development error codes via the

each AUTOSAR Basic Software

Module shall be named according the defined

report wake-up reasons

return a module specific types

provide a module identifier in the header file and in the module

15 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

implemented by AUTOSAR Basic Software Modules shall be

<span id="page-14-2"></span>**[SRS\_BSW\_00347]** A Naming seperation of different

be in place

header file

<span id="page-14-13"></span>**[SRS\_BSW\_00348]** All AUTOSAR standard types

<span id="page-14-0"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

errors.

header

defined

void

<span id="page-14-5"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software

<span id="page-14-12"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

API

<span id="page-14-6"></span>**[SRS\_BSW\_00373]** The main processing function of

convention

boolean type

XML description file.

stored in memory shall be placed into separate c-files

<span id="page-14-11"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall

<span id="page-14-7"></span>**[SRS\_BSW\_00377]** A Basic Software Module can

<span id="page-14-8"></span>**[SRS\_BSW\_00378]** AUTOSAR shall provide a

<span id="page-14-9"></span>**[SRS\_BSW\_00379]** All software modules shall

<span id="page-14-10"></span>**[SRS\_BSW\_00380]** Configuration parameters being

<span id="page-14-4"></span>**[SRS\_BSW\_00359]** All AUTOSAR Basic Software

void if possible

<span id="page-14-1"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-14-14"></span>**[SRS\_BSW\_00357]** For success/failure of an API call

<span id="page-14-3"></span>**[SRS\_BSW\_00353]** All integer type definitions of

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_00035\]](#page-19-3) [\[SWS\\_Det\\_00180\]](#page-27-2)

**Requirement Description Satisfied by**

specifications shall specify which other configuration files from other modules they use at

<span id="page-15-14"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

configuration and conditions for

group configuration parameters that are defined for the same

<span id="page-15-7"></span><span id="page-15-0"></span>**[SRS\_BSW\_00392]** Parameters shall have a type [\[SWS\\_Det\\_00035\]](#page-19-3) **[SRS\_BSW\_00393]** Parameters shall have a range [\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

> specifications shall specify the scope of the configuration

specifications shall specify the supported configuration classes

multiplicities for each parameter/

achieved on object code basis in the stage after compiling and

in a separate segment and shall

from multiple sets of parameters after code has been loaded and

16 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

be loaded after the code

instances of configuration parameters shall be available

unique within the module

specifications shall list all configuration parameter

for changing values and

pre-compile time are fixed before compilation starts

<span id="page-15-5"></span>**[SRS\_BSW\_00389]** Containers shall have names [\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

least in the description

detecting an error

<span id="page-15-3"></span>**[SRS\_BSW\_00383]** The Basic Software Module

<span id="page-15-15"></span>**[SRS\_BSW\_00386]** The BSW shall specify the

<span id="page-15-4"></span>**[SRS\_BSW\_00388]** Containers shall be used to

object

<span id="page-15-6"></span>**[SRS\_BSW\_00390]** Parameter content shall be

<span id="page-15-1"></span>**[SRS\_BSW\_00394]** The Basic Software Module

<span id="page-15-8"></span>**[SRS\_BSW\_00395]** The Basic Software Module

<span id="page-15-9"></span>**[SRS\_BSW\_00396]** The Basic Software Module

container

<span id="page-15-10"></span>**[SRS\_BSW\_00397]** The configuration parameters in

<span id="page-15-11"></span>**[SRS\_BSW\_00398]** The link-time configuration is

before linking

<span id="page-15-12"></span>**[SRS\_BSW\_00399]** Parameter-sets shall be located

<span id="page-15-13"></span>**[SRS\_BSW\_00400]** Parameter shall be selected

started

<span id="page-15-2"></span>**[SRS\_BSW\_00401]** Documentation of multiple

parameters

dependencies

[\[SWS\\_Det\\_00018\]](#page-19-2)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_00008\]](#page-23-4) [\[SWS\\_Det\\_00210\]](#page-22-5)

[\[SWS\\_Det\\_00024\]](#page-19-6) [\[SWS\\_Det\\_00208\]](#page-19-7)

**Requirement Description Satisfied by**

configuration sets

module is called

Dem configuration

defined values

single parameter

post-build configuration

multiple configuration sets

if a BSW module is initialized shall be initialized with value 0 before any APIs of the BSW

a function to read out the version information of a dedicated module implementation

symbols are defined by the Dem module and shall be retrieved by the other BSW modules from

instances of BSW modules shall

to a configuration structure as

exclusively for one module shall be separated into a dedicated

initialized shall be configurable

SW-C shall report error events only after the Dem is fully

configuration parameter is implemented as const it should be placed into a separate c-file

information is done within the

interfaces shall be describable with the means of the SW-C

17 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

specifications shall specify for each parameter/container whether it supports different values or multiplicity in different

<span id="page-16-1"></span>**[SRS\_BSW\_00403]** The Basic Software Module

<span id="page-16-6"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-16-7"></span>**[SRS\_BSW\_00405]** BSW Modules shall support

<span id="page-16-0"></span>**[SRS\_BSW\_00406]** A static status variable denoting

<span id="page-16-10"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide

<span id="page-16-14"></span>**[SRS\_BSW\_00409]** All production code error ID

<span id="page-16-3"></span>**[SRS\_BSW\_00410]** Compiler switches shall have

<span id="page-16-4"></span>**[SRS\_BSW\_00413]** An index-based accessing of the

be done

<span id="page-16-5"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

<span id="page-16-2"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer

header file

<span id="page-16-9"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-16-13"></span>**[SRS\_BSW\_00417]** Software which is not part of the

operational.

<span id="page-16-12"></span>**[SRS\_BSW\_00422]** Pre-de-bouncing of error status

Dem

<span id="page-16-11"></span>**[SRS\_BSW\_00423]** BSW modules with AUTOSAR

Template

<span id="page-16-8"></span>**[SRS\_BSW\_00419]** If a pre-compile time

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

[\[SWS\\_Det\\_00052\]](#page-20-4)

[\[SWS\\_Det\\_00180\]](#page-27-2) [\[SWS\\_Det\\_00181\]](#page-27-3) [\[SWS\\_Det\\_00184\]](#page-28-0) [\[SWS\\_Det\\_00187\]](#page-28-1)

[\[SWS\\_Det\\_91001\]](#page-22-6)

**Requirement Description Satisfied by**

enter a wait state

functions shall not be allowed to

template shall provide means to model the defined trigger conditions of schedulable

consistency of data which is shared between BSW modules

and documented in the BSW module description template

main processing function(s) has to be executed in a specific

main processing functions for read/receive and write/transmit

only allowed to be called from task bodies provided by the

the possibility to define RAM segments which are not to be initialized during startup

by the BSW module shall follow the signature provided by RTE to invoke servers via Rte\_Call

defined in a structure

macro and function

production errors

structure of BSW Modules Implementing Autosar Service

18 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

<span id="page-17-13"></span>**[SRS\_BSW\_00429]** Access to OS is restricted [\[SWS\\_Det\\_NA\\_00999\]](#page-48-0)

<span id="page-17-8"></span>**[SRS\_BSW\_00424]** BSW module main processing

<span id="page-17-9"></span>**[SRS\_BSW\_00425]** The BSW module description

objects

<span id="page-17-11"></span>**[SRS\_BSW\_00427]** ISR functions shall be defined

<span id="page-17-12"></span>**[SRS\_BSW\_00428]** A BSW module shall state if its

<span id="page-17-14"></span>**[SRS\_BSW\_00432]** Modules should have separate

data path

BSW Scheduler

<span id="page-17-15"></span>**[SRS\_BSW\_00433]** Main processing functions are

<span id="page-17-7"></span>**[SRS\_BSW\_00437]** Memory mapping shall provide

<span id="page-17-6"></span>**[SRS\_BSW\_00438]** Configuration data shall be

API

<span id="page-17-4"></span>**[SRS\_BSW\_00441]** Naming convention for type,

<span id="page-17-1"></span>**[SRS\_BSW\_00447]** Standardizing Include file

<span id="page-17-16"></span>**[SRS\_BSW\_00458]** Classification of production errors

<span id="page-17-2"></span>**[SRS\_BSW\_00463]** Naming convention of callout prototypes

<span id="page-17-0"></span>**[SRS\_BSW\_00480]** Null pointer errors shall follow a naming rule

<span id="page-17-17"></span>**[SRS\_BSW\_00466]** Classification of extended

<span id="page-17-3"></span>**[SRS\_BSW\_00439]** Enable BSW modules to handle interrupts

<span id="page-17-5"></span>**[SRS\_BSW\_00440]** The callback function invocation

order or sequence

<span id="page-17-10"></span>**[SRS\_BSW\_00426]** BSW Modules shall ensure data

<span id="page-18-0"></span>**7 Functional specification**

mation.

<span id="page-18-1"></span>**7.1 Initialization**

mation).c*[\(SRS\\_BSW\\_00101\)](#page-11-1)*

fied.

called.

SWS\_Det\_00008).c*[\(SRS\\_BSW\\_00101\)](#page-11-1)*

SWS\_Det\_00010).c*[\(SRS\\_BSW\\_00350\)](#page-14-0)*

initialization for persistent error storage.

function can be empty.

whether Det\_Start will be called.

error messages from these components and modules.

The Default Error Tracer provides functionality to support error detection and tracing of errors during the development and runtime of Software Components and other Basic Software Modules. For this purpose the Default Error Tracer receives and evaluates

Due to the always specific (non generic!) requirements regarding functionality in error

• Configurable lists of error hooks will be executed in case of an error report.

• Interfaces will be provided to report errors, allow optional error recovery after reset, to handle optional error recovery information and to retrieve version infor-

<span id="page-18-2"></span>**[SWS\_Det\_00019]** dThe DET shall provide the initialization function Det\_Init (see

<span id="page-18-3"></span>**[SWS\_Det\_00020]** dEach call of the Det\_Init function shall be used to set the Default Error Tracer to a defined initial status (e.g. by removing optional error recovery infor-

Note: SWS\_Det\_00020 is not testable without knowledge about the non specified func-

Note: The usage and meaning of error recovery information is optional and not speci-

<span id="page-18-4"></span>**[SWS\_Det\_00025]** dThe Default Error Tracer shall provide the function Det\_Start (see

Note: The Default Error Tracer's environment can use the function Det\_Start to trigger the Default Error Tracer module for instance (if needed) in case of completed NVRAM

Note: In case the Default Error Tracer does not require a startup call the Det\_Start

Note: The integrator can decide by configuration of the EcuM, when Det\_Init will be

Note: The integrator can decide by configuration of the EcuM or ModeM, when and

19 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

tionality and the probably used optional error recovery information.

cases there is no explicit specification of the DET implementation, except:

**[SWS\_Det\_00207]** dTo support debugging and error tracing during development and runtime, the Default Error Tracer provides functionality for notification of received error reports. Therefore so called error hooks are configurable. The error hooks will be used to forward error notifications. If at least one error hook has been configured, the Default Error Tracer will notify each received error report by calling the configured error

Configuration of error hooks is done by the AUTOSAR configuration methods described

<span id="page-19-3"></span>**[SWS\_Det\_00035]** dEach Error\_Hook shall be called with the same set of parameters as the corresponding functions Det\_ReportError, Det\_ReportTransientFault and Det\_ReportRuntimeError. The configured callout functions are ECU configurations, see ECUC\_DET\_00005, ECUC\_DET\_00010 and ECUC\_DET\_00011c*[\(SRS\\_BSW\\_-](#page-12-0)*

<span id="page-19-6"></span>**[SWS\_Det\_00024]** dIf the Default Error Tracer has not been initialized before Det\_ ReportTransientFault or Det\_ReportRuntimeError reporting functions are called, these functions shall return immediately without any other action (no Error\_Hook shall be used, no implementer specific function shall be performed and no error shall be re-

<span id="page-19-7"></span>**[SWS\_Det\_00208]** dIf the Default Error Tracer has not been initialized before Det\_ ReportError is called, the execution shall stop. (no Error\_Hook shall be used, no implementer specific function shall be performed and no error shall be reported).c*[\(SRS\\_-](#page-16-0)*

<span id="page-19-5"></span>**[SWS\_Det\_00014]** dThe error report functions Det\_ReportError, Det\_ReportTransient Fault and Det\_ReportRuntimeError shall call immediately all configured Error\_Hooks

<span id="page-19-2"></span>**[SWS\_Det\_00018]** dThe Default Error Tracer shall execute the corresponding list of configured DetErrorHook (refer to ECUC\_Det\_00005) in the order given by the config-

<span id="page-19-4"></span>**[SWS\_Det\_00015]** dOptional implementation specific functionality shall only be performed after all configured Error\_Hooks (see ECUC\_Det\_00010 and ECUC\_ Det\_0011) have been called. Furthermore this functionality shall be pre-compile-time

**[SWS\_Det\_00034]** dEach call of the Det\_ReportError, Det\_ReportTransientFault and Det\_ReportRuntimeError function shall be forwarded to the DLT module, if this is avail-

20 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

(see ECUC\_Det\_00010, ECUC\_Det\_00011).c*[\(SRS\\_BSW\\_00345\)](#page-13-1)*

uration.c*[\(SRS\\_BSW\\_00403,](#page-16-1) [SRS\\_BSW\\_00159\)](#page-11-2)*

configurablec*[\(SRS\\_BSW\\_00171\)](#page-12-1)*

able/configured.c*()*

<span id="page-19-0"></span>**7.2 Error Hooks**

hook(s).c*()*

in chapter [10.](#page-41-0)

<span id="page-19-1"></span>**7.3 Error Reporting**

ported).c*[\(SRS\\_BSW\\_00406\)](#page-16-0)*

*[BSW\\_00406\)](#page-16-0)*

*[00167,](#page-12-0) [SRS\\_BSW\\_00392,](#page-15-0) [SRS\\_BSW\\_00394\)](#page-15-1)*

<span id="page-20-2"></span>**[SWS\_Det\_00039]** dThe Det\_ReportError, Det\_ReportTransientFault and Det\_Report

<span id="page-20-3"></span>**[SWS\_Det\_00026]** dDet\_ReportError shall stop execution. Ensure that DET runtime errors and DET transient faults are handled such that DET is not called recursively.c

Note: Such recursive call could happen in case of calling an un-initialized module via

The call of default error functions will cause calls to all configured callout functions see

**[SWS\_Det\_00501]** dThe calls of Det\_ReportError shall invoke all callback functions configured in DetErrorHook (see parameter DetErrorHook, ECUC\_Det\_00005).( SRS\_

**[SWS\_Det\_00502]** dThe calls of Det\_ReportTransientFault shall invoke all callback functions configured in DetReportTransientFaultCallout (ECUC\_Det\_00011). (SRS\_

**[SWS\_Det\_00503]** dThe calls of Det\_ReportRuntimeError shall invoke all callback functions configured in DetReportRuntimeErrorCallout (ECUC\_Det\_00010). (SRS\_

Note: In case no Error\_Hooks are configured no additional functions are called. How-

<span id="page-20-4"></span>**[SWS\_Det\_00052]** dThe DET shall notify the error DET\_E\_PARAM\_POINTER to all functions configured in callouts in case a null pointer error occurs in Det\_GetVersion

21 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

parameter DetErrorHook, DetReportTransientFault and DetReportRuntimeError.

RuntimeError functions shall be reentrant.c*[\(SRS\\_BSW\\_00312\)](#page-12-2)*

The Default Error Tracer has the following AUTOSAR errors:

an Error\_Hook and would lead to a stack overflow.

No deviations from specified handling in [\[2\]](#page-8-4).

• Development errors, see Section [7.5.1](#page-21-0)

• Extended production errors: not applicable

ever the forwarding to DLT is still active if configured.c*()*

• Runtime errors: not applicable

• Transient faults: not applicable

• Production errors: not applicable

*[\(SRS\\_BSW\\_00337\)](#page-13-2)*

<span id="page-20-0"></span>**7.4 Version Information**

<span id="page-20-1"></span>**7.5 Error Classification**

BSW\_00345)c*()*

BSW\_00345)c*()*

BSW\_00345)

Info.c*[\(SRS\\_BSW\\_00480\)](#page-17-0)*

DET cannot report development errors except the DET\_E\_PARAM\_POINTER in Det\_

*Type of error Related error code Error value*

22 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

DET\_E\_PARAM\_POINTER 0x01

<span id="page-21-0"></span>**7.5.1 Development Errors**

Det\_GetVersionInfo called with null parameter

DET cannot report runtime errors.

DET cannot report transient faults.

There are no production errors in DET.

<span id="page-21-4"></span>**7.5.5 Extended Production Errors**

There are no extended production errors in DET.

GetVersionInfo:

pointer

<span id="page-21-5"></span>**[SWS\_Det\_00301]** d

c*[\(SRS\\_BSW\\_00337\)](#page-13-2)*

<span id="page-21-1"></span>**7.5.2 Runtime Errors**

<span id="page-21-2"></span>**7.5.3 Transient Faults**

<span id="page-21-3"></span>**7.5.4 Production Errors**

<span id="page-22-0"></span>**8 API specification**

<span id="page-22-1"></span>**8.1 API**

<span id="page-22-2"></span>**8.1.1 Imported types**

<span id="page-22-6"></span>**[SWS\_Det\_91001]** d

c*[\(SRS\\_BSW\\_00447\)](#page-17-1)*

<span id="page-22-3"></span>**8.1.2 Type definitions**

<span id="page-22-4"></span>**8.1.2.1 Det\_ConfigType**

*Name* Det\_ConfigType *Kind* Structure

<span id="page-22-5"></span>**[SWS\_Det\_00210]** d

*Available via* Det.h

c*[\(SRS\\_BSW\\_00414\)](#page-16-2)*

*Elements*

The specification of the default error tracer API is provided here.

SRS\_BSW\_00447) for modules with service interfaces.

*Module Header File Imported Type* Std Std\_Types.h Std\_ReturnType

> <span id="page-22-7"></span>implementation specific *Type* –

*Comment* – *Description* Configuration data structure of the Det module.

This section lists all imported types used by the API. Even if the DET does not require new types, some RTE or Component types can be used within the configuration of the hook functions. Therefore the DET also has the standardized include structure (see

23 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

Std\_Types.h Std\_VersionInfoType

<span id="page-23-0"></span>**8.1.3 Function definitions**

*Service Name* Det\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Det.h

<span id="page-23-2"></span>**8.1.3.2 Det\_ReportError**

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None

*Available via* Det.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Det\_ReportError

<span id="page-23-3"></span>**[SWS\_Det\_00009]** d

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Det\_Init (

)

*Description* Service to initialize the Default Error Tracer.

*Syntax* Std\_ReturnType Det\_ReportError (

)

*Description* Service to report development errors.

<span id="page-23-5"></span>uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 ErrorId

ModuleId Module ID of calling module.

the InstanceId.

calling module)

services and hooks

module).

*Return value* Std\_ReturnType never returns a value, but has a return type for compatibility with

24 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

InstanceId The identifier of the index based instance of a module, starting

ApiId ID of API service in which error is detected (defined in SWS of

ErrorId ID of detected development error (defined in SWS of calling

from 0, If the module is a single instance module it shall pass 0 as

c*[\(SRS\\_BSW\\_00310,](#page-12-3) [SRS\\_BSW\\_00358,](#page-14-1) [SRS\\_BSW\\_00414\)](#page-16-2)*

[const Det\\_ConfigType\\*](#page-22-7) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

<span id="page-23-1"></span>**8.1.3.1 Det\_Init**

<span id="page-23-4"></span>**[SWS\_Det\_00008]** d

c*[\(SRS\\_BSW\\_00310,](#page-12-3) [RS\\_Diag\\_04086,](#page-11-3) [RS\\_Diag\\_04085\)](#page-11-4)* Note: Det\_ReportError may be callable in interrupt context. Since the DET can be called in normal mode or in interrupt context (from stack or integration) this has to be considered during implementation of the hook functions: Det\_ReportError can be called in interrupt context; this should

be considered when halting the system.

<span id="page-24-0"></span>**8.1.3.3 Det\_Start**

<span id="page-24-3"></span>**[SWS\_Det\_00010]** d

*Service Name* Det\_Start

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Det.h

<span id="page-24-1"></span>**8.1.3.4 Det\_ReportRuntimeError**

*Service Name* Det\_ReportRuntimeError

<span id="page-24-4"></span>)

*Syntax* Std\_ReturnType Det\_ReportRuntimeError ( uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 ErrorId

ModuleId Module ID of calling module.

the InstanceId.

calling module)

5

25 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

InstanceId The identifier of the index based instance of a module, starting

ApiId ID of API service in which error is detected (defined in SWS of

ErrorId ID of detected runtime error (defined in SWS of calling module).

from 0, If the module is a single instance module it shall pass 0 as

c*[\(SRS\\_BSW\\_00310\)](#page-12-3)*

<span id="page-24-2"></span>**[SWS\_Det\_01001]** d

*Service ID [hex]* 0x04

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Det\_Start (

void )

*Description* Service to start the Default Error Tracer.

4

*Description* Service to report runtime errors. If a callout has been configured then this callout shall be

ModuleId Module ID of calling module.

*Return value* Std\_ReturnType If no callout exists it shall return E\_OK, otherwise it shall return

*Description* Service to report transient faults. If a callout has been configured than this callout shall be

c*[\(SRS\\_BSW\\_00310,](#page-12-3) [RS\\_Diag\\_04086,](#page-11-3) [RS\\_Diag\\_04144\)](#page-11-6)* Note: Det\_ReportTransient Fault may be callable in interrupt context. Since the DET can be called in normal mode or in interrupt context (from stack or integration) this has to be considered during imple-

26 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

the InstanceId.

InstanceId The identifier of the index based instance of a module, starting

ApiId ID of API service in which transient fault is detected (defined in SWS of calling module)

FaultId ID of detected transient fault (defined in SWS of calling module).

good chance to detect several of them.

called and the returned value of the callout shall be returned. Otherwise it returns immediately

from 0, If the module is a single instance module it shall pass 0 as

the value of the configured callout. In case several callouts are configured the logical or (sum) of the callout return values shall be returned. Rationale: since E\_OK=0, E\_OK will be only returned if all are E\_OK, and for multiple error codes there is a

c*[\(SRS\\_BSW\\_00310,](#page-12-3) [RS\\_Diag\\_04086,](#page-11-3) [RS\\_Diag\\_04143\)](#page-11-5)* Note: Det\_ReportRuntime Error may be callable in interrupt context. Since the DET can be called in normal mode or in interrupt context (from stack or integration) this has to be considered during implementation of the hook functions: Det\_ReportRuntimeError can be called in interrupt

*Return value* Std\_ReturnType returns always E\_OK (is required for services)

context; this hook should be reentrant and sufficiently performant.

*Syntax* Std\_ReturnType Det\_ReportTransientFault ( uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 FaultId

*Parameters (inout)* None *Parameters (out)* None

*Available via* Det.h

<span id="page-25-1"></span>**[SWS\_Det\_01003]** d

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* Det.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

called.

<span id="page-25-0"></span>**8.1.3.5 Det\_ReportTransientFault**

*Service Name* Det\_ReportTransientFault

)

with E\_OK.

mentation of the hook functions: Det\_ReportTransientFault can be called in interrupt

context; this hook should be reentrant and sufficiently performant.

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

c*[\(SRS\\_BSW\\_00310,](#page-12-3) [SRS\\_BSW\\_00318\)](#page-13-3)* In case a null pointer is passed, DET\_E\_

There is no mandatory expected interface, but all <User\_ErrorHooks> APIs that are

Note: The name of the user API will not be specified, <User\_ErrorHook> is a synonym

This chapter defines the interfaces that are required to fulfill an optional functionality of

27 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

<span id="page-26-0"></span>**8.1.3.6 Det\_GetVersionInfo**

*Service Name* Det\_GetVersionInfo

*Syntax* void Det\_GetVersionInfo (

*Description* Returns the version information of this module.

PARAM\_POINTER is returned, see SWS\_Det\_00052.

This chapter specifies all required interfaces of other modules.

used and are configured as callouts have to be included.

Note: A list of User\_ErrorHook can be defined.

)

<span id="page-26-4"></span>**[SWS\_Det\_00011]** d

*Service ID [hex]* 0x03

*Return value* None

*Available via* Det.h

<span id="page-26-1"></span>**8.1.4 Expected Interfaces**

<span id="page-26-2"></span>**8.1.4.1 Mandatory Interfaces**

<span id="page-26-3"></span>**8.1.4.2 Optional Interfaces**

the Default Error Tracer.

only.

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

<span id="page-27-1"></span>**[SWS\_Det\_91002]** d

c*[\(SRS\\_BSW\\_00171\)](#page-12-1)*

<span id="page-27-3"></span>**[SWS\_Det\_00181]** d

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Description* –

*Available via* Det\_Externals.h

functions should have the Service ID 0x11.

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* <User\_Error\_Hooks>

)

*API Function Header File Description*

<span id="page-27-0"></span>**8.1.5 Callout Functions / Configurable Interfaces**

*Syntax* Std\_ReturnType <User\_Error\_Hooks> ( uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 ErrorId

Dlt\_DetForwardErrorTrace Dlt\_Det.h Service to forward error reports from Det to Dlt.

<span id="page-27-2"></span>**[SWS\_Det\_00180]** dif callout functions are configured, they should have the same signatures as the corresponding functions. If several callouts are defined for the same

If Det\_ReportError function is called, all configured callout functions shall be called (see SWS\_Det\_00501). User\_ErrorHooks functions should have the Service ID 0x10.

service they should have the same ID.c*[\(SRS\\_BSW\\_00463,](#page-17-2) [SRS\\_BSW\\_00394\)](#page-15-1)*

ModuleId Module ID of calling module.

*Return value* Std\_ReturnType returns always E\_OK (is required for services)

the InstanceId.

calling module)

module).

c*[\(SRS\\_BSW\\_00463\)](#page-17-2)* If Det\_ReportRuntimeError function is called, all configured callout functions shall be called (see SWS\_Det\_00503). DetReportRuntimeErrorCallout

28 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

InstanceId The identifier of the index based instance of a module, starting

ApiId ID of API service in which error is detected (defined in SWS of

ErrorId ID of detected development error (defined in SWS of calling

from 0, If the module is a single instance module it shall pass 0 as

<span id="page-28-0"></span>**[SWS\_Det\_00184]** d

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None

*Description* –

c*[\(SRS\\_BSW\\_00463\)](#page-17-2)*

(see SWS\_Det\_00502).

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-28-1"></span>**[SWS\_Det\_00187]** d

*Available via* Det\_Externals.h

*Service Name* <DetReportTransientFaultCallout>

)

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* <DetReportRuntimeErrorCallout>

)

*Syntax* Std\_ReturnType <DetReportRuntimeErrorCallout> ( uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 ErrorId

ModuleId Module ID of calling module.

*Return value* Std\_ReturnType returns always E\_OK (is required for services)

*Syntax* Std\_ReturnType <DetReportTransientFaultCallout> ( uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 FaultId

the InstanceId.

calling module)

If Det\_ReportTransientFault function is called, all configured callout functions are called

ModuleId Module ID of calling module.

*Return value* Std\_ReturnType Value is propagated to caller of Det\_ReportTransientFault. 5

29 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

the InstanceId.

InstanceId The identifier of the index based instance of a module, starting

ApiId ID of API service in which transient fault is detected (defined in SWS of calling module)

FaultId ID of detected transient fault (defined in SWS of calling module).

from 0, If the module is a single instance module it shall pass 0 as

InstanceId The identifier of the index based instance of a module, starting

ApiId ID of API service in which error is detected (defined in SWS of

ErrorId ID of detected runtime error (defined in SWS of calling module).

from 0, If the module is a single instance module it shall pass 0 as

4

This chapter specifies the ports and port interfaces which are needed in order to oper-

Each AUTOSAR SW-C which uses the service must contain "service ports" in its own SW-C description which will be typed by the same interfaces and which has to be connected to the ports of the Default Error Tracer, so that the RTE, the appropriate IDs

The client-server paradigm is used since more than one parameter has to be trans-

In order to reuse the C API already defined in the Default Error Tracer BSW module, the Default Error Tracer services uses the same argument names as in the C API, even though the names can not directly be mapped into the SW-C world. "Module ID" can preferably be interpreted as either a component or runnable entity but this is the

The Default Error Tracer services need a "Module ID" as first argument for the C-

In order to keep the client code independent from the configuration of number of clients, the "Module IDs" are not passed from the clients to Default Error Tracer but are modeled as "port defined argument values" of the Provide ports on the Default Error Tracer side. As a consequence, the "Module IDs" will not show up as arguments in the operation of the client-server interface. As a further consequence for this approach, there will be separate ports for each "Module ID" both on the client side as well as on the

The Module ID type is of range 0...65535. Values in the range of 0...254 are reserved for Basic Software Modules, complex drivers use either 255 or a value between 2048

30 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

and 4095. All others can be used for application software components.

*Description* –

c*[\(SRS\\_BSW\\_00463\)](#page-17-2)*

*Available via* Det\_Externals.h

<span id="page-29-0"></span>**8.2 Service Interfaces**

<span id="page-29-2"></span>**8.2.1.1 General Approach**

ferred.

function.

server side.

<span id="page-29-1"></span>**8.2.1 Specification of the Ports and Port Interfaces**

ate the Default Error Tracer functionality over the VFB.

and the required symbols can be generated.

decision of the implementer of the SW-C.

**[SWS\_Det\_00200]** dFor the port interface of the Default Error Tracer service uint8 and

*Comment* ID of API service in which error is detected (defined in SWS of calling module).

*Comment* ID of API service in which error is detected (defined in SWS of calling module).

*Comment* ID of detected runtime error (defined in SWS of calling module).

31 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

*Comment* ID of detected development error (defined in SWS of calling module).

uint16 are required and refer to the AUTOSAR data types.c*()*

*Possible Errors* 0 E\_OK Operation successful

*Comment* calls Det\_ReportError with the Module ID of the port

*Type* uint8 *Direction* IN

*Variation* –

*Variation* –

*Comment* calls ReportRuntimeError with the Module ID of the port

*Type* uint8 *Direction* IN

*Variation* –

*Variation* –

*Type* uint8 *Direction* IN

*Type* uint8 *Direction* IN

<span id="page-30-0"></span>**8.2.1.2 Data Types**

<span id="page-30-1"></span>**8.2.1.3 Port Interface**

*IsService* true *Variation* –

*Variation* –

*Possible Errors* [E\\_OK](#page-30-3)

*Variation* –

*Possible Errors* [E\\_OK](#page-30-3)

c*[\(RS\\_Diag\\_04087\)](#page-11-7)*

*Parameters*

*Operation* ReportRuntimeError

*Mapped to API* [Det\\_ReportRuntimeError](#page-24-4)

ApiId

ErrorId

*Parameters*

*Name* DETService

*Operation* ReportError

*Mapped to API* [Det\\_ReportError](#page-23-5)

*Comment* Service of Default Error Tracer

<span id="page-30-4"></span><span id="page-30-3"></span>ApiId

ErrorId

<span id="page-30-2"></span>**[SWS\_Det\_00202]** d

**[SWS\_Det\_00203]** dThe arguments of the C-Api ModuleId and InstanceId are used to identify the component and component instance by using "port defined argument values". The arguments ApiId and ErrorId are not standardized by AUTOSAR for software components. It is up to the implementer of a SW-C to decide about the semantics of the arguments. However, the ApiId typically corresponds to the operations that can report an error, and ErrorId corresponds to the type of error that is reported. Both Api Id and ErrorId are numbered 0x00..0xFF without specific order. Note that the returned values is always true (E\_OK), since a Std\_ReturnType is required for all servicesc*()*

**[SWS\_Det\_00204]** dThe Provide Ports have a certain relation to the internal behavior of the DET: With each call, the "Module ID" is passed as an additional argument by the RTE to the C-function which implements the associated runnable entity (feature "port

The DET shall provide the following Port for each configured SWC module with the

*Value* {ecuc(Det/DetConfigSet/DetModule/DetModuleId.value)}

*Variation* Name = {ecuc(Det/DetConfigSet/DetModule.SHORT-NAME)}\_{ecuc(Det/DetConfigSet/DetModule/

**[SWS\_Det\_00206]** dThe "Module IDs" of the DET service are modeled as "port defined argument values". Thus the configuration of those values is part of the RTE configuration. Pre-compile configuration can be done by changing the XML specification for the

32 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

*Value* {ecuc(Det/DetConfigSet/DetModule/DetModuleInstance/DetInstanceId.value)}

<span id="page-31-0"></span>**8.2.2 Definition of the Service**

defined argument value").c*()*

*Name* Det\_{Name}

*Kind* ProvidedPort *Interface* [DETService](#page-30-4)

*Type* uint16

*Type* uint8

ports on the client (SW-C) or service (i.e. DET) side.c*()*

DetModuleInstance.SHORT-NAME)}

given name.

*Port Defined Argument Value(s)*

<span id="page-31-2"></span>**[SWS\_Det\_00205]** d

*Description* –

c*[\(RS\\_Diag\\_04087\)](#page-11-7)*

<span id="page-31-1"></span>**8.2.3 Configuration of the DET**

<span id="page-32-0"></span>33 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

**9 Sequence diagrams**

**Figure 9.1: Det:Initialization and start**

34 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

<span id="page-33-0"></span>**9.1 Initialization**

There are different scenarios: one for each error class (DevelopmentError, Runtime Error and TransientFault) and one for each configuration: no hooks configured, at least

35 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

<span id="page-34-0"></span>**9.2 Error Reporting**

one hook configured.

**Figure 9.2: Det:\_ReportError with configured hook**

36 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

**Figure 9.3: Det:\_ReportError without configured hook**

37 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

**Figure 9.4: Det:\_ ReportRuntimeError with configured hook**

38 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

**Figure 9.5: Det:\_ ReportRuntimeError without configured hook**

39 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

**Figure 9.6: Det:\_ ReportTransientFault with configured hook**

40 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

**Figure 9.7: Det:\_ ReportTransientFault without configured hook**

41 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

<span id="page-41-0"></span>**10 Configuration specification**

<span id="page-41-1"></span>**10.1 How to read this chapter**

<span id="page-41-2"></span>**10.2 Containers and configuration parameters**

The Parameters of DET are described in the following sub-sections.

Default Error Tracer.

SWS\_BSWGeneral.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-41-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-41-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

42 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

intend to leave Chapter [10.1](#page-41-1) in the specification to guarantee comprehension.

Chapter [10.4](#page-47-1) specifies published information of the module Default Error Tracer.

<span id="page-42-0"></span>**Figure 10.1: Parameters of DET**

43 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

Figure [10.1](#page-42-0) gives an overview over them.

**SWS Item [ECUC\_Det\_00001]**

**Supported Config Variants** VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

[DetConfigSet](#page-45-1) 0..1 Configuration set container for Det.

**Description** Generic configuration parameters of the Det module.

[DetNotification](#page-44-1) 0..1 Configuration of the notification functions.

[DetGeneral](#page-43-2) 1 Generic configuration parameters of the Det module.

**Description** Only if the parameter is present and set to true, the Det requires the Dlt interface and

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

interface to Dlt\_Det is required.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

44 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

<span id="page-43-2"></span>forwards it's call to the function Dlt\_DetForwardErrorTrace. In this case the optional

**Description** Det configuration includes the functions to be called at notification. On one side

Dlt shall be called at each call of Det.

<span id="page-43-3"></span>the application functions are specified and in general it can be decided whether

**Module Name** Det

**Post-Build Variant Support** false

**SWS Item [ECUC\_Det\_00002]**

**SWS Item [ECUC\_Det\_00006] Parameter Name** DetForwardToDlt **Parent Container** [DetGeneral](#page-43-2)

**Type** EcucBooleanParamDef

**Container Name** DetGeneral **Parent Container** [Det](#page-43-3)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-43-0"></span>**10.2.1 Det**

**Included Containers**

<span id="page-43-1"></span>**10.2.2 DetGeneral**

**Configuration Parameters**

**SWS Item [ECUC\_Det\_00003] Parameter Name** DetVersionInfoApi **Parent Container** [DetGeneral](#page-43-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

<span id="page-44-0"></span>**10.2.3 DetNotification**

**Configuration Parameters**

**Parent Container** [Det](#page-43-3)

**Multiplicity** 0..\*

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Det\_00004] Container Name** DetNotification

**SWS Item [ECUC\_Det\_00005] Parameter Name** DetErrorHook **Parent Container** [DetNotification](#page-44-1)

**Type** EcucFunctionNameDef

**Description** Configuration of the notification functions.

<span id="page-44-1"></span>of Det\_ReportError.

**Description** Pre-processor switch to enable / disable the API to read out the modules version

**Link time** –

**Post-build time** –

**Description** Optional list of functions to be called by the Default Error Tracer in context of each call

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

ReturnType (\*f)(uint16, uint8, uint8, uint8).

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

45 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

The type of these functions shall be identical the type of Det\_ReportError itself: Std\_

true: Version info API enabled. false: Version info API disabled.

**Pre-compile time** X All Variants

information.

**SWS Item [ECUC\_Det\_00010]**

**Type** EcucFunctionNameDef

**Parent Container** [DetNotification](#page-44-1)

**Multiplicity** 0..\*

**Default value** – **Regular Expression** –

**Scope / Dependency** scope: local

**Parent Container** [DetNotification](#page-44-1)

**Multiplicity** 0..\*

**Default value** – **Regular Expression** –

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Det\_00007] Container Name** DetConfigSet

**Description** Configuration set container for Det.

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

**No Included Containers**

<span id="page-45-0"></span>**10.2.4 DetConfigSet**

**Configuration Parameters**

**Included Containers**

**Parent Container** [Det](#page-43-3)

**SWS Item [ECUC\_Det\_00011]**

**Type** EcucFunctionNameDef

**Parameter Name** DetReportTransientFaultCallout

**Value Configuration Class**

**Parameter Name** DetReportRuntimeErrorCallout

**Description** This parameter defines the existence and the names of callout functions for the corresponding runtime error handler.

**Link time** –

**Post-build time** –

**Description** This parameter defines the existence and the names of callout functions for the corresponding transient fault handler.

**Link time** –

**Post-build time** –

[DetModule](#page-46-2) 0..\* This container describes a non BSW module that is using the

46 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

<span id="page-45-1"></span>Det via Service Interface.

itself: Std\_ReturnType (\*f)(uint16, uint8, uint8, uint8)

**Pre-compile time** X All Variants

Std\_ReturnType (\*f)(uint16, uint8, uint8, uint8)

**Pre-compile time** X All Variants

The type of these functions shall be identical the type of Det\_ReportRuntimeError itself:

The type of these functions shall be identical the type of Det\_ReportTransientFault

<span id="page-46-0"></span>**10.2.5 DetModule**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

<span id="page-46-1"></span>**10.2.6 DetModuleInstance**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Det\_00013] Container Name** DetModuleInstance **Parent Container** [DetModule](#page-46-2)

**SWS Item [ECUC\_Det\_00012] Parameter Name** DetInstanceId **Parent Container** [DetModuleInstance](#page-46-3)

**Value Configuration Class**

**Included Containers**

**Range** 4096 .. 65535

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_Det\_00008]**

**SWS Item [ECUC\_Det\_00009] Parameter Name** DetModuleId **Parent Container** [DetModule](#page-46-2)

**Description** This container describes a non BSW module that is using the Det via Service Interface.

**Description** Unique identifier of the error reporting component. When reporting errors to the DET, a

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

[DetModuleInstance](#page-46-3) 1..\* Describes the Instance used for the according Service Port. It

**Description** Describes the Instance used for the according Service Port. It shall be used to

**Link time** –

**Post-build time** –

5

47 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

**Pre-compile time** X All Variants

<span id="page-46-2"></span>symbolic name derived from the moduleID has to be used to identify the reporter.

when multiple instantiation is used.

<span id="page-46-3"></span>differentiate software component instances when multiple instantiation is used.

shall be used to differentiate software component instances

**Container Name** DetModule **Parent Container** [DetConfigSet](#page-45-1)

4

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

Additional module-specific published parameters are listed below if applicable.

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

48 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer

It shall be used to differentiate software component instances when multiple

**Description** Describes the InstanceId used for the according Service Port.

instantiation is used. Else it shall be set to 0.

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-47-0"></span>**10.3 Published Information**

<span id="page-47-1"></span>**10.4 Published Information**

**Type** EcucIntegerParamDef

<span id="page-48-1"></span>**A Not applicable requirements**

*[BSW\\_00458,](#page-17-16) [SRS\\_BSW\\_00466\)](#page-17-17)*

<span id="page-48-0"></span>**[SWS\_Det\_NA\_00999]** dThese requirements are not applicable to this specification.c*[\(SRS\\_BSW\\_00301,](#page-12-4) [SRS\\_BSW\\_00304,](#page-12-5) [SRS\\_BSW\\_00305,](#page-12-6) [SRS\\_BSW\\_00306,](#page-12-7) [SRS\\_BSW\\_00307,](#page-12-8) [SRS\\_BSW\\_00308,](#page-12-9) [SRS\\_BSW\\_00309,](#page-12-10) [SRS\\_BSW\\_00439,](#page-17-3) [SRS\\_-](#page-13-4) [BSW\\_00314,](#page-13-4) [SRS\\_BSW\\_00325,](#page-13-5) [SRS\\_BSW\\_00328,](#page-13-6) [SRS\\_BSW\\_00330,](#page-13-7) [SRS\\_-](#page-13-8) [BSW\\_00331,](#page-13-8) [SRS\\_BSW\\_00334,](#page-13-9) [SRS\\_BSW\\_00335,](#page-13-10) [SRS\\_BSW\\_00341,](#page-13-11) [SRS\\_-](#page-13-12) [BSW\\_00342,](#page-13-12) [SRS\\_BSW\\_00343,](#page-13-13) [SRS\\_BSW\\_00347,](#page-14-2) [SRS\\_BSW\\_00441,](#page-17-4) [SRS\\_-](#page-14-3) [BSW\\_00353,](#page-14-3) [SRS\\_BSW\\_00350,](#page-14-0) [SRS\\_BSW\\_00359,](#page-14-4) [SRS\\_BSW\\_00360,](#page-14-5) [SRS\\_-](#page-17-5) [BSW\\_00440,](#page-17-5) [SRS\\_BSW\\_00373,](#page-14-6) [SRS\\_BSW\\_00377,](#page-14-7) [SRS\\_BSW\\_00378,](#page-14-8) [SRS\\_-](#page-14-9) [BSW\\_00379,](#page-14-9) [SRS\\_BSW\\_00401,](#page-15-2) [SRS\\_BSW\\_00410,](#page-16-3) [SRS\\_BSW\\_00413,](#page-16-4) [SRS\\_-](#page-16-5) [BSW\\_00415,](#page-16-5) [SRS\\_BSW\\_00005,](#page-11-8) [SRS\\_BSW\\_00006,](#page-11-9) [SRS\\_BSW\\_00007,](#page-11-10) [SRS\\_-](#page-11-11) [BSW\\_00009,](#page-11-11) [SRS\\_BSW\\_00010,](#page-11-12) [SRS\\_BSW\\_00160,](#page-11-13) [SRS\\_BSW\\_00161,](#page-11-14) [SRS\\_-](#page-11-15) [BSW\\_00162,](#page-11-15) [SRS\\_BSW\\_00164,](#page-12-11) [SRS\\_BSW\\_00172,](#page-12-12) [SRS\\_BSW\\_00344,](#page-13-14) [SRS\\_-](#page-16-6) [BSW\\_00404,](#page-16-6) [SRS\\_BSW\\_00405,](#page-16-7) [SRS\\_BSW\\_00170,](#page-12-13) [SRS\\_BSW\\_00380,](#page-14-10) [SRS\\_-](#page-16-8) [BSW\\_00419,](#page-16-8) [SRS\\_BSW\\_00383,](#page-15-3) [SRS\\_BSW\\_00388,](#page-15-4) [SRS\\_BSW\\_00389,](#page-15-5) [SRS\\_-](#page-15-6) [BSW\\_00390,](#page-15-6) [SRS\\_BSW\\_00393,](#page-15-7) [SRS\\_BSW\\_00395,](#page-15-8) [SRS\\_BSW\\_00396,](#page-15-9) [SRS\\_-](#page-15-10) [BSW\\_00397,](#page-15-10) [SRS\\_BSW\\_00398,](#page-15-11) [SRS\\_BSW\\_00399,](#page-15-12) [SRS\\_BSW\\_00400,](#page-15-13) [SRS\\_-](#page-17-6) [BSW\\_00438,](#page-17-6) [SRS\\_BSW\\_00375,](#page-14-11) [SRS\\_BSW\\_00416,](#page-16-9) [SRS\\_BSW\\_00406,](#page-16-0) [SRS\\_-](#page-17-7) [BSW\\_00437,](#page-17-7) [SRS\\_BSW\\_00168,](#page-12-14) [SRS\\_BSW\\_00407,](#page-16-10) [SRS\\_BSW\\_00423,](#page-16-11) [SRS\\_-](#page-17-8) [BSW\\_00424,](#page-17-8) [SRS\\_BSW\\_00425,](#page-17-9) [SRS\\_BSW\\_00426,](#page-17-10) [SRS\\_BSW\\_00427,](#page-17-11) [SRS\\_-](#page-17-12) [BSW\\_00428,](#page-17-12) [SRS\\_BSW\\_00429,](#page-17-13) [SRS\\_BSW\\_00432,](#page-17-14) [SRS\\_BSW\\_00433,](#page-17-15) [SRS\\_-](#page-13-15) [BSW\\_00336,](#page-13-15) [SRS\\_BSW\\_00369,](#page-14-12) [SRS\\_BSW\\_00339,](#page-13-16) [SRS\\_BSW\\_00348,](#page-14-13) [SRS\\_-](#page-14-14) [BSW\\_00357,](#page-14-14) [SRS\\_BSW\\_00422,](#page-16-12) [SRS\\_BSW\\_00417,](#page-16-13) [SRS\\_BSW\\_00323,](#page-13-17) [SRS\\_-](#page-11-16) [BSW\\_00004,](#page-11-16) [SRS\\_BSW\\_00409,](#page-16-14) [SRS\\_BSW\\_00385,](#page-15-14) [SRS\\_BSW\\_00386,](#page-15-15) [SRS\\_-](#page-17-16)*

49 of 49 Document ID 17: AUTOSAR\_SWS\_DefaultErrorTracer