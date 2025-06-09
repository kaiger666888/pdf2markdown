**Document Title** Specification of Default Error Tracer

**Document Change History**

• Transient faults removed.

[\[SWS\\_Det\\_NA\\_00999\]](#page-40-0)

• Inconsistency between

(Det\_ReportError)

• Editorial change

• Editorial Changes

"SRS\_" to "RS\_")

published

5

1 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

• Added not applicable requirement

• Clarification of APIs defined as "Synchronous /Asynchronous"

• Editorial changes in Uptracing (from

• Changed Document Status from Final to

SWS\_Det\_00024 and SWS\_Det\_00009 solved. Also SWS\_Det\_00208 adapted.

• Editorial Changes

• Editorial Changes

• Editorial Changes

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 17

• Harmonized Parameter Structures

• Clarified signature of callbacks

• Clarification in Error handling

• Improved Sequence Diagrams

• Removed some DET errors from DET

• Added Description of Callouts (8.1.5)

• Changed Port Defined Arguments in

• Added DetModuleInstance parameter

• Made TransientFaults an BSW-Service

DefaultErrorTracer by adding routines

• New Routines Det\_ReportRountineError

Det\_ReportRountineErrorCallout and Det\_ReportTransientFaultCallout

improvements in document structure and

• Adapted Specification

• Small bug fixes

itself

Service

• Improved traceability

• Harmonized Traceability

• Extended and renamed DevelopmentErrorTracer to

• NEnsured consistent usage of development errors in all modules

and Det\_ReportTransientFault

• New configuration paramaters

• Improved requirement format of

• Removed chapter(s) on change

• Structural but non-functional

SWS\_DET\_00050

• Editorial changes

documentation

creation

5

2 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-03-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

• Harmonized requirements according to

• Clarifications related to include structure

• DLT is now an optional interface of DET

• Harmonized parameter error handling

• Removed known limitation of Revision

• Changed Tracing to requirements now

located in SRS\_Debugging

Det\_ReportError

requirements

matrix

• Added Memmap.h

• Added Chapter 11

• Legal disclaimer revised

• "Advice for users" revised

• "Revision Information" added

• Changed to new SWS template

• Added a Std\_ReturnType value to

• Harmonized configuration classes

• Adopted to the changed general

• Added API GetVersionInfo to harmonize SWS with AUTOSAR conventions

• Document meta information extended

• Added SRS\_BSW\_00436 to traceability

• Small layout adaptations made

• Legal disclaimer revised

• Legal disclaimer revised

• Chapter 10.3 revised

• Formalized service descriptions

SWS\_General

etc.

4.0.1

4

Administration

Administration

Administration

Administration

Administration

Administration

Administration

AUTOSAR Release Administration

5

3 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2006-05-16 2.0

4

Administration • Initial Release

4 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

2005-05-31 1.0 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

5 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-14-0) 15

[8 API specification](#page-19-0) 20

6 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

[8.1 API](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.1.1 Imported types](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.1.2 Type definitions](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.1.2.1 Det\\_ConfigType](#page-19-4) . . . . . . . . . . . . . . . . . . . . . . 20 [8.1.3 Function definitions](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.1.3.1 Det\\_Init](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [8.1.3.2 Det\\_ReportError](#page-20-2) . . . . . . . . . . . . . . . . . . . . . 21 [8.1.3.3 Det\\_Start](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.1.3.4 Det\\_ReportRuntimeError](#page-22-0) . . . . . . . . . . . . . . . . 23 [8.1.3.5 Det\\_ReportTransientFault](#page-23-0) . . . . . . . . . . . . . . . . 24 [8.1.3.6 Det\\_GetVersionInfo](#page-24-0) . . . . . . . . . . . . . . . . . . . . 25 [8.1.4 Expected Interfaces](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.1.4.1 Mandatory Interfaces](#page-24-2) . . . . . . . . . . . . . . . . . . . 25 [8.1.4.2 Optional Interfaces](#page-24-3) . . . . . . . . . . . . . . . . . . . . 25 [8.1.5 Callout Functions / Configurable Interfaces](#page-25-0) . . . . . . . . . . . 26 [8.2 Service Interfaces](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 28

[7.1 Initialization](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2 Error Hooks](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.3 Error Reporting](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.4 Version Information](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.5 Error Classification](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.5.1 Development Errors](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.5.2 Runtime Errors](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.5.3 Production Errors](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . 19 [7.5.4 Extended Production Errors](#page-18-2) . . . . . . . . . . . . . . . . . . . . 19

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

[4.1 Limitations](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [4.2 Applicability to car domains](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . 11

[5.1 File structure](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

**Contents**

[8.2.1 Specification of the Ports and Port Interfaces](#page-27-1) . . . . . . . . . . 28 [8.2.1.1 General Approach](#page-28-0) . . . . . . . . . . . . . . . . . . . . 29 [8.2.1.2 Data Types](#page-28-1) . . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2.1.3 Port Interface](#page-28-2) . . . . . . . . . . . . . . . . . . . . . . . 29 [8.2.2 Definition of the Service](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . 31 [8.2.3 Configuration of the DET](#page-30-1) . . . . . . . . . . . . . . . . . . . . . 31

[9 Sequence diagrams](#page-31-0) 32

[10 Configuration specification](#page-33-0) 34

[A Not applicable requirements](#page-40-1) 41

[B History of Requirements](#page-41-0) 42

[lease R22-11](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [B.1.1 Added Specification Items in R22-11](#page-41-2) . . . . . . . . . . . . . . . 42 [B.1.2 Changed Specification Items in R22-11](#page-41-3) . . . . . . . . . . . . . 42 [B.1.3 Deleted Specification Items in R22-11](#page-41-4) . . . . . . . . . . . . . . 42

[lease R23-11](#page-41-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [B.2.1 Added Specification Items in R23-11](#page-41-6) . . . . . . . . . . . . . . . 42 [B.2.2 Changed Specification Items in R23-11](#page-41-7) . . . . . . . . . . . . . 42 [B.2.3 Deleted Specification Items in R23-11](#page-41-8) . . . . . . . . . . . . . . 42

[lease R24-11](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [B.3.1 Added Specification Items in R24-11](#page-42-1) . . . . . . . . . . . . . . . 43 [B.3.2 Changed Specification Items in R24-11](#page-42-2) . . . . . . . . . . . . . 43 [B.3.3 Deleted Specification Items in R24-11](#page-42-3) . . . . . . . . . . . . . . 43

[B.1 Requirement History of this Document According to AUTOSAR Re-](#page-41-1)

[B.2 Requirement History of this Document According to AUTOSAR Re-](#page-41-5)

[B.3 Requirement History of this Document According to AUTOSAR Re-](#page-42-0)

7 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

[9.1 Initialization](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [9.2 Error Reporting](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32

[10.1 How to read this chapter](#page-33-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [10.2 Containers and configuration parameters](#page-33-2) . . . . . . . . . . . . . . . . . . 34 [10.2.1 Det](#page-33-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 34 [10.2.2 DetGeneral](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 35 [10.2.3 DetNotification](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [10.2.4 DetConfigSet](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [10.2.5 DetModule](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [10.2.6 DetModuleInstance](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . 39 [10.3 Published Information](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [10.4 Published Information](#page-39-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 40

<span id="page-7-0"></span>**1 Introduction and functional overview**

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

8 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

DET: Default Error Tracer.

Tracer module that are not included in the [\[1,](#page-9-3) AUTOSAR glossary].

The glossary below includes acronyms and abbreviations relevant to the Default Error

9 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-9-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-9-5"></span>[3] Requirements on Diagnostics

<span id="page-9-2"></span>**3.2 Related specification**

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_FO\_RS\_Diagnostics

AUTOSAR\_CP\_RS\_BSWGeneral

quired specification for Default Error Tracer.

<span id="page-9-4"></span>[2] General Specification of Basic Software Modules

<span id="page-9-6"></span>[4] General Requirements on Basic Software Modules

General], which is also valid for Default Error Tracer.

<span id="page-9-3"></span>[1] Glossary

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-9-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-10-0"></span>**4 Constraints and assumptions**

<span id="page-10-2"></span>**4.2 Applicability to car domains**

This specification does not define the functionality behind the error reporting API.

Memory protection mechanisms of the operating system are not taken into account.

11 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-10-1"></span>**4.1 Limitations**

No restrictions.

<span id="page-11-0"></span>**5 Dependencies to other modules**

dDet.h includes all user relevant information for the tracing of errors reported via its

12 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-11-1"></span>**5.1 File structure**

*Upstream requirements:* [SRS\\_BSW\\_00346](#page-12-1)

<span id="page-11-2"></span>**[SWS\_Det\_00037]**

services.c

[\[SWS\\_Det\\_00019\]](#page-14-2) [\[SWS\\_Det\\_00020\]](#page-14-3)

[\[SWS\\_Det\\_00015\]](#page-16-2) [\[SWS\\_Det\\_91002\]](#page-25-1)

[\[SWS\\_Det\\_00010\]](#page-21-1) [\[SWS\\_Det\\_00011\]](#page-24-4) [\[SWS\\_Det\\_01001\]](#page-22-1) [\[SWS\\_Det\\_01003\]](#page-23-1)

[\[SWS\\_Det\\_00014\]](#page-16-5) [\[SWS\\_Det\\_00501\]](#page-17-2)

[\[SWS\\_Det\\_00035\]](#page-15-2) [\[SWS\\_Det\\_00180\]](#page-25-2)

[\[SWS\\_Det\\_00008\]](#page-20-3) [\[SWS\\_Det\\_00210\]](#page-19-5)

[\[SWS\\_Det\\_00018\]](#page-16-1)

[\[SWS\\_Det\\_00035\]](#page-15-2)

[\[SWS\\_Det\\_00011\]](#page-24-4)

[\[SWS\\_Det\\_00503\]](#page-17-3)

[\[SWS\\_Det\\_00037\]](#page-11-2)

[\[SWS\\_Det\\_00008\]](#page-20-3)

[\[SWS\\_Det\\_00018\]](#page-16-1)

[\[SWS\\_Det\\_91001\]](#page-19-6)

<span id="page-12-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[3\]](#page-9-5) and [\[4\]](#page-9-6) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

able to initialize variables and hardware in a separate initialization

Software shall support a tool based

Modules shall provide configuration rules and constraints to enable

component that is not required in the ECU shall be configurable at

<span id="page-12-11"></span>**[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_Det\\_00039\]](#page-16-3)

Module file shall provide version numbers in the header file

Modules shall provide at least a basic

implemented by AUTOSAR Basic Software Modules shall be void

<span id="page-12-4"></span>**[SRS\_BSW\_00392]** Parameters shall have a type [\[SWS\\_Det\\_00035\]](#page-15-2)

specifications shall specify the scope of the configuration parameters

specifications shall specify for each parameter/container whether it supports different values or multiplicity in different configuration

configuration structure as single

BSW Modules Implementing Autosar

<span id="page-12-6"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_Det\\_00024\]](#page-15-3) [\[SWS\\_Det\\_00208\]](#page-15-4)

5

13 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

pre-compile configuration

set of module files

<span id="page-12-15"></span>**[SRS\_BSW\_00310]** API naming convention [\[SWS\\_Det\\_00008\]](#page-20-3) [\[SWS\\_Det\\_00009\]](#page-20-4)

<span id="page-12-12"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Det\\_00026\]](#page-16-4) [\[SWS\\_Det\\_00301\]](#page-18-3)

<span id="page-12-2"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-12-9"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-12-10"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-12-17"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic Software

<span id="page-12-7"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-12-1"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic Software

<span id="page-12-16"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-12-5"></span>**[SRS\_BSW\_00394]** The Basic Software Module

<span id="page-12-8"></span>**[SRS\_BSW\_00403]** The Basic Software Module

sets

<span id="page-12-14"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-12-13"></span>**[SRS\_BSW\_00447]** Standardizing Include file structure of

Service

<span id="page-12-3"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

configuration

plausibility checks

pre-compile-time

[\[SWS\\_Det\\_00180\]](#page-25-2) [\[SWS\\_Det\\_00181\]](#page-25-3) [\[SWS\\_Det\\_00184\]](#page-26-0) [\[SWS\\_Det\\_00187\]](#page-27-2)

[\[SWS\\_Det\\_00052\]](#page-17-4)

4

**Table 6.1: Requirements Tracing**

14 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

**Requirement Description Satisfied by**

<span id="page-13-1"></span>**[SRS\_BSW\_00463]** Naming convention of callout

<span id="page-13-0"></span>**[SRS\_BSW\_00480]** Null pointer errors shall follow a naming rule

prototypes

<span id="page-14-0"></span>**7 Functional specification**

mation.

<span id="page-14-1"></span>**7.1 Initialization**

<span id="page-14-2"></span>**[SWS\_Det\_00019]**

<span id="page-14-3"></span>**[SWS\_Det\_00020]**

(see [\[SWS\\_Det\\_00010\]](#page-21-1)).c

function can be empty.

fied.

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-12-2)

*Upstream requirements:* [SRS\\_BSW\\_00101](#page-12-2)

NVRAM initialization for persistent error storage.

error messages from these components and modules.

The Default Error Tracer provides functionality to support error detection and tracing of errors during the development and runtime of Software Components and other Basic Software Modules. For this purpose the Default Error Tracer receives and evaluates

Due to the always specific (non generic!) requirements regarding functionality in error

• Configurable lists of error hooks will be executed in case of an error report.

• Interfaces will be provided to report errors, allow optional error recovery after reset, to handle optional error recovery information and to retrieve version infor-

dThe DET shall provide the initialization function [Det\\_Init](#page-20-5) (see [\[SWS\\_Det\\_00008\]](#page-20-3)).c

dEach call of the [Det\\_Init](#page-20-5) function shall be used to set the Default Error Tracer to a

Note: [\[SWS\\_Det\\_00020\]](#page-14-3) is not testable without knowledge about the non specified

Note: The usage and meaning of error recovery information is optional and not speci-

<span id="page-14-4"></span>**[SWS\_Det\_00025]** dThe Default Error Tracer shall provide the function [Det\\_Start](#page-21-2)

Note: The Default Error Tracer's environment can use the function [Det\\_Start](#page-21-2) to trigger the Default Error Tracer module for instance (if needed) in case of completed

Note: In case the Default Error Tracer does not require a startup call the [Det\\_Start](#page-21-2)

15 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

defined initial status (e.g. by removing optional error recovery information).c

functionality and the probably used optional error recovery information.

cases there is no explicit specification of the DET implementation, except:

Note: The integrator can decide by configuration of the EcuM, when [Det\\_Init](#page-20-5) will be

Note: The integrator can decide by configuration of the EcuM or ModeM, when and

**[SWS\_Det\_00207]** dTo support debugging and error tracing during development and runtime, the Default Error Tracer provides functionality for notification of received error reports. Therefore so called error hooks are configurable. The error hooks will be used to forward error notifications. If at least one error hook has been configured, the Default Error Tracer will notify each received error report by calling the configured error

Configuration of error hooks is done by the AUTOSAR configuration methods described

dEach Error\_Hook shall be called with the same set of parameters as the corresponding functions [Det\\_ReportError](#page-20-6) and [Det\\_ReportRuntimeError](#page-22-2). The configured callout functions are ECU configurations, see [DetErrorHook](#page-36-0), [DetReportRun-](#page-37-2)

dIf the Default Error Tracer has not been initialized before [Det\\_ReportRuntimeEr](#page-22-2)[ror](#page-22-2) reporting function is called, the function shall return immediately without any other action (no Error\_Hook shall be used, no implementer specific function shall be per-

dIf the Default Error Tracer has not been initialized before [Det\\_ReportError](#page-20-6) is called, the execution shall stop. (no Error\_Hook shall be used, no implementer specific func-

16 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

*Upstream requirements:* [SRS\\_BSW\\_00167,](#page-12-3) [SRS\\_BSW\\_00392,](#page-12-4) [SRS\\_BSW\\_00394](#page-12-5)

called.

hook(s).c

in chapter [10.](#page-33-0)

<span id="page-15-2"></span>**[SWS\_Det\_00035]**

[timeErrorCallout](#page-37-2).c

<span id="page-15-1"></span>**7.3 Error Reporting**

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-12-6)

formed and no error shall be reported).c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-12-6)

tion shall be performed and no error shall be reported).c

<span id="page-15-3"></span>**[SWS\_Det\_00024]**

<span id="page-15-4"></span>**[SWS\_Det\_00208]**

whether [Det\\_Start](#page-21-2) will be called.

<span id="page-15-0"></span>**7.2 Error Hooks**

<span id="page-16-5"></span>**[SWS\_Det\_00014]**

<span id="page-16-1"></span>**[SWS\_Det\_00018]**

<span id="page-16-2"></span>**[SWS\_Det\_00015]**

urablec

figured.c

trant.c

<span id="page-16-3"></span>**[SWS\_Det\_00039]**

<span id="page-16-4"></span>**[SWS\_Det\_00026]**

[Callout](#page-37-2) ).c

*Upstream requirements:* [SRS\\_BSW\\_00345](#page-12-7)

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-12-10)

*Upstream requirements:* [SRS\\_BSW\\_00312](#page-12-11)

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-12-12)

<span id="page-16-0"></span>**7.4 Version Information**

dled such that DET is not called recursively.c

No deviations from specified handling in [\[2\]](#page-9-4).

an Error\_Hook and would lead to a stack overflow.

*Upstream requirements:* [SRS\\_BSW\\_00403,](#page-12-8) [SRS\\_BSW\\_00159](#page-12-9)

dThe error report functions [Det\\_ReportError](#page-20-6) and [Det\\_ReportRuntimeError](#page-22-2) shall call immediately all configured Error\_Hooks (see [DetReportRuntimeError-](#page-37-2)

dThe Default Error Tracer shall execute the corresponding list of configured DetError

dOptional implementation specific functionality shall only be performed after all configured Error\_Hooks (see [DetReportRuntimeErrorCallout](#page-37-2) and ECUC\_Det\_0011) have been called. Furthermore this functionality shall be pre-compile-time config-

<span id="page-16-6"></span>**[SWS\_Det\_00034]** dEach call of the [Det\\_ReportError](#page-20-6) and [Det\\_ReportRun](#page-22-2)[timeError](#page-22-2) function shall be forwarded to the DLT module, if this is available/con-

dThe [Det\\_ReportError](#page-20-6) and [Det\\_ReportRuntimeError](#page-22-2) functions shall be reen-

d[Det\\_ReportError](#page-20-6) shall stop execution. Ensure that DET runtime errors are han-

Note: Such recursive call could happen in case of calling an un-initialized module via

17 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

Hook (refer to [DetErrorHook](#page-36-0)) in the order given by the configuration.c

<span id="page-17-0"></span>**7.5 Error Classification**

<span id="page-17-2"></span>**[SWS\_Det\_00501]**

<span id="page-17-3"></span>**[SWS\_Det\_00503]**

<span id="page-17-4"></span>**[SWS\_Det\_00052]**

<span id="page-17-1"></span>**7.5.1 Development Errors**

[Det\\_GetVersionInfo](#page-24-5):

The Default Error Tracer has the following AUTOSAR errors:

The call of default error functions will cause calls to all configured callout functions see

dThe calls of [Det\\_ReportError](#page-20-6) shall invoke all callback functions configured in Det

dThe calls of [Det\\_ReportRuntimeError](#page-22-2) shall invoke all callback functions config-

Note: In case no Error\_Hooks are configured no additional functions are called. How-

dThe DET shall notify the error DET\_E\_PARAM\_POINTER to all functions configured

DET cannot report development errors except the DET\_E\_PARAM\_POINTER in

18 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

in callouts in case a null pointer error occurs in [Det\\_GetVersionInfo](#page-24-5).c

parameter [DetErrorHook](#page-36-0) and [DetReportRuntimeErrorCallout](#page-37-2)

• Development errors, see Section [7.5.1](#page-17-1)

• Extended production errors: not applicable

• Runtime errors: not applicable

• Production errors: not applicable

*Upstream requirements:* [SRS\\_BSW\\_00345](#page-12-7)

*Upstream requirements:* [SRS\\_BSW\\_00345](#page-12-7)

*Upstream requirements:* [SRS\\_BSW\\_00480](#page-13-0)

ErrorHook (see parameter [DetErrorHook](#page-36-0)).c

ured in [DetReportRuntimeErrorCallout](#page-37-2).

ever the forwarding to DLT is still active if configured.c

DET\_E\_PARAM\_POINTER 0x01

<span id="page-18-3"></span>**[SWS\_Det\_00301] Definiton of development errors in module Det**

*Type of error Related error code Error value*

19 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

*Upstream requirements:* [SRS\\_BSW\\_00337](#page-12-12)

Det\_GetVersionInfo called with null parameter

DET cannot report runtime errors.

There are no production errors in DET.

<span id="page-18-2"></span>**7.5.4 Extended Production Errors**

There are no extended production errors in DET.

<span id="page-18-0"></span>**7.5.2 Runtime Errors**

<span id="page-18-1"></span>**7.5.3 Production Errors**

d

c

pointer

<span id="page-19-0"></span>**8 API specification**

<span id="page-19-1"></span>**8.1 API**

d

c

d

c

*Elements*

<span id="page-19-2"></span>**8.1.1 Imported types**

<span id="page-19-3"></span>**8.1.2 Type definitions**

<span id="page-19-4"></span>**8.1.2.1 Det\_ConfigType**

*Name* Det\_ConfigType *Kind* Structure

*Available via* Det.h

*Upstream requirements:* [SRS\\_BSW\\_00414](#page-12-14)

The specification of the default error tracer API is provided here.

SRS\_BSW\_00447) for modules with service interfaces.

*Module Header File Imported Type* Std Std\_Types.h Std\_ReturnType

<span id="page-19-5"></span>**[SWS\_Det\_00210] Definition of datatype Det\_ConfigType**

<span id="page-19-7"></span>implementation specific *Type* –

*Comment* – *Description* Configuration data structure of the Det module.

20 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

*Upstream requirements:* [SRS\\_BSW\\_00447](#page-12-13)

<span id="page-19-6"></span>**[SWS\_Det\_91001] Definition of imported datatypes of module Det**

Std\_Types.h Std\_VersionInfoType

This section lists all imported types used by the API. Even if the DET does not require new types, some RTE or Component types can be used within the configuration of the hook functions. Therefore the DET also has the standardized include structure (see

<span id="page-20-0"></span>**8.1.3 Function definitions**

*Service Name* Det\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Det.h

<span id="page-20-2"></span>**8.1.3.2 Det\_ReportError**

*Upstream requirements:* [SRS\\_BSW\\_00310](#page-12-15)

)

*Syntax* Std\_ReturnType Det\_ReportError (

<span id="page-20-6"></span>uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 ErrorId

*Parameters (in)* ModuleId Module ID of calling module.

InstanceId The identifier of the index based instance of a module, starting

the InstanceId. 5

21 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

from 0, If the module is a single instance module it shall pass 0 as

*Service Name* Det\_ReportError

*Service ID [hex]* 0x01

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Det\_Init (

)

*Description* Service to initialize the Default Error Tracer.

<span id="page-20-3"></span>**[SWS\_Det\_00008] Definition of API function Det\_Init**

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-12-15) [SRS\\_BSW\\_00358,](#page-12-16) [SRS\\_BSW\\_00414](#page-12-14)

<span id="page-20-5"></span>[const Det\\_ConfigType\\*](#page-19-7) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

<span id="page-20-4"></span>**[SWS\_Det\_00009] Definition of API function Det\_ReportError**

<span id="page-20-1"></span>**8.1.3.1 Det\_Init**

d

c

d

4

module).

*Return value* Std\_ReturnType never returns a value, but has a return type for compatibility with

Note: [Det\\_ReportError](#page-20-6) may be callable in interrupt context. Since the DET can be called in normal mode or in interrupt context (from stack or integration) this has to be considered during implementation of the hook functions: [Det\\_ReportError](#page-20-6) can be

22 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

called in interrupt context; this should be considered when halting the system.

*Parameters (inout)* None *Parameters (out)* None

*Available via* Det.h

<span id="page-21-0"></span>**8.1.3.3 Det\_Start**

c

d

c

*Description* Service to report development errors.

<span id="page-21-1"></span>**[SWS\_Det\_00010] Definition of API function Det\_Start**

*Upstream requirements:* [SRS\\_BSW\\_00310](#page-12-15)

*Syntax* void Det\_Start (

<span id="page-21-2"></span>void )

*Description* Service to start the Default Error Tracer.

*Service Name* Det\_Start

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Det.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant calling module)

services and hooks

ApiId ID of API service in which error is detected (defined in SWS of

ErrorId ID of detected development error (defined in SWS of calling

<span id="page-22-0"></span>**8.1.3.4 Det\_ReportRuntimeError**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00310](#page-12-15)

*Service Name* Det\_ReportRuntimeError

<span id="page-22-2"></span>)

called.

*Service ID [hex]* 0x04

*Parameters (inout)* None *Parameters (out)* None

*Available via* Det.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType Det\_ReportRuntimeError ( uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 ErrorId

<span id="page-22-1"></span>**[SWS\_Det\_01001] Definition of API function Det\_ReportRuntimeError**

ModuleId Module ID of calling module.

*Return value* Std\_ReturnType returns always E\_OK (is required for services)

*Description* Service to report runtime errors. If a callout has been configured then this callout shall be

23 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

the InstanceId.

calling module)

InstanceId The identifier of the index based instance of a module, starting

ApiId ID of API service in which error is detected (defined in SWS of

ErrorId ID of detected runtime error (defined in SWS of calling module).

from 0, If the module is a single instance module it shall pass 0 as

<span id="page-23-0"></span>**8.1.3.5 Det\_ReportTransientFault**

*Status:* OBSOLETE *Upstream requirements:* [SRS\\_BSW\\_00310](#page-12-15)

*Service Name* Det\_ReportTransientFault (obsolete)

)

with E\_OK.

**Tags:** atp.Status=obsolete

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* Det.h

c

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType Det\_ReportTransientFault ( uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 FaultId

d

<span id="page-23-1"></span>**[SWS\_Det\_01003] Definition of API function Det\_ReportTransientFault**

ModuleId Module ID of calling module.

*Return value* Std\_ReturnType If no callout exists it shall return E\_OK, otherwise it shall return

*Description* Service to report transient faults. If a callout has been configured than this callout shall be

24 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

the InstanceId.

InstanceId The identifier of the index based instance of a module, starting

ApiId ID of API service in which transient fault is detected (defined in SWS of calling module)

FaultId ID of detected transient fault (defined in SWS of calling module).

chance to detect several of them.

called and the returned value of the callout shall be returned. Otherwise it returns immediately

from 0, If the module is a single instance module it shall pass 0 as

the value of the configured callout. In case several callouts are configured the logical or (sum) of the callout return values shall be returned. Rationale: since E\_OK=0, E\_OK will be only returned if all are E\_OK, and for multiple error codes there is a good

<span id="page-24-0"></span>**8.1.3.6 Det\_GetVersionInfo**

*Service Name* Det\_GetVersionInfo

*Service ID [hex]* 0x03

*Return value* None

*Available via* Det.h

<span id="page-24-1"></span>**8.1.4 Expected Interfaces**

<span id="page-24-2"></span>**8.1.4.1 Mandatory Interfaces**

<span id="page-24-3"></span>**8.1.4.2 Optional Interfaces**

the Default Error Tracer.

[\[SWS\\_Det\\_00052\]](#page-17-4).

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void Det\_GetVersionInfo (

)

d

c

only.

<span id="page-24-4"></span>**[SWS\_Det\_00011] Definition of API function Det\_GetVersionInfo**

<span id="page-24-5"></span>Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

In case a null pointer is passed, DET\_E\_PARAM\_POINTER is returned , see

There is no mandatory expected interface, but all <User\_ErrorHooks> APIs that are

Note: The name of the user API will not be specified, <User\_ErrorHook> is a synonym

This chapter defines the interfaces that are required to fulfill an optional functionality of

25 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

*Upstream requirements:* [SRS\\_BSW\\_00310,](#page-12-15) [SRS\\_BSW\\_00318](#page-12-17)

*Description* Returns the version information of this module.

This chapter specifies all required interfaces of other modules.

used and are configured as callouts have to be included.

Note: A list of User\_ErrorHook can be defined.

<span id="page-25-1"></span>**[SWS\_Det\_91002] Definition of optional interfaces requested by module Det**

Dlt\_DetForwardErrorTrace Dlt\_Det.h Service to forward error reports from Det to Dlt.

dif callout functions are configured, they should have the same signatures as the corresponding functions. If several callouts are defined for the same service they should

If [Det\\_ReportError](#page-20-6) function is called, all configured callout functions shall be called (see [\[SWS\\_Det\\_00501\]](#page-17-2)). User\_ErrorHooks functions should have the Service ID 0x10.

<span id="page-25-3"></span>**[SWS\_Det\_00181] Definition of configurable interface <User\_Error\_Hooks>**

ModuleId Module ID of calling module.

the InstanceId.

calling module)

module).

5

26 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

InstanceId The identifier of the index based instance of a module, starting

ApiId ID of API service in which error is detected (defined in SWS of

ErrorId ID of detected development error (defined in SWS of calling

from 0, If the module is a single instance module it shall pass 0 as

*Upstream requirements:* [SRS\\_BSW\\_00171](#page-12-10)

*Upstream requirements:* [SRS\\_BSW\\_00463](#page-13-1)

)

*Syntax* Std\_ReturnType <User\_Error\_Hooks> ( uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 ErrorId

*Service Name* <User\_Error\_Hooks>

*Service ID [hex]* 0x10

*Parameters (inout)* None

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*API Function Header File Description*

<span id="page-25-0"></span>**8.1.5 Callout Functions / Configurable Interfaces**

*Upstream requirements:* [SRS\\_BSW\\_00463,](#page-13-1) [SRS\\_BSW\\_00394](#page-12-5)

d

c

d

<span id="page-25-2"></span>**[SWS\_Det\_00180]**

have the same ID.c

4

If [Det\\_ReportRuntimeError](#page-22-2) function is called, all configured callout functions shall be called (see [\[SWS\\_Det\\_00503\]](#page-17-3)). [DetReportRuntimeErrorCallout](#page-37-2) functions

<span id="page-26-0"></span>**[SWS\_Det\_00184] Definition of configurable interface <DetReportRuntimeError**

ModuleId Module ID of calling module.

*Return value* Std\_ReturnType returns always E\_OK (is required for services)

the InstanceId.

calling module)

27 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

InstanceId The identifier of the index based instance of a module, starting

ApiId ID of API service in which error is detected (defined in SWS of

ErrorId ID of detected runtime error (defined in SWS of calling module).

from 0, If the module is a single instance module it shall pass 0 as

*Return value* Std\_ReturnType returns always E\_OK (is required for services)

*Parameters (out)* None

*Available via* Det\_Externals.h

should have the Service ID 0x11.

*Upstream requirements:* [SRS\\_BSW\\_00463](#page-13-1)

*Service Name* <DetReportRuntimeErrorCallout>

)

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None

*Description* –

*Available via* Det\_Externals.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType <DetReportRuntimeErrorCallout> ( uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 ErrorId

*Description* –

c

**Callout>**

d

c

<span id="page-27-2"></span>**[SWS\_Det\_00187] Definition of configurable interface <DetReportTransientFault**

ModuleId Module ID of calling module.

*Return value* Std\_ReturnType Value is propagated to caller of Det\_ReportTransientFault.

This chapter specifies the ports and port interfaces which are needed in order to oper-

Each AUTOSAR SW-C which uses the service must contain "service ports" in its own SW-C description which will be typed by the same interfaces and which has to be connected to the ports of the Default Error Tracer, so that the RTE, the appropriate IDs

28 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

**Tags:** atp.Status=obsolete

<span id="page-27-1"></span>**8.2.1 Specification of the Ports and Port Interfaces**

ate the Default Error Tracer functionality over the VFB.

and the required symbols can be generated.

the InstanceId.

InstanceId The identifier of the index based instance of a module, starting

ApiId ID of API service in which transient fault is detected (defined in SWS of calling module)

FaultId ID of detected transient fault (defined in SWS of calling module).

from 0, If the module is a single instance module it shall pass 0 as

**Callout>**

d

c

*Status:* OBSOLETE *Upstream requirements:* [SRS\\_BSW\\_00463](#page-13-1)

*Service Name* <DetReportTransientFaultCallout> (obsolete)

)

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Description* –

*Available via* Det\_Externals.h

<span id="page-27-0"></span>**8.2 Service Interfaces**

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType <DetReportTransientFaultCallout> ( uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 FaultId

The client-server paradigm is used since more than one parameter has to be trans-

In order to reuse the C API already defined in the Default Error Tracer BSW module, the Default Error Tracer services uses the same argument names as in the C API, even though the names can not directly be mapped into the SW-C world. "Module ID" can preferably be interpreted as either a component or runnable entity but this is the

The Default Error Tracer services need a "Module ID" as first argument for the C-

In order to keep the client code independent from the configuration of number of clients, the "Module IDs" are not passed from the clients to Default Error Tracer but are modeled as "port defined argument values" of the Provide ports on the Default Error Tracer side. As a consequence, the "Module IDs" will not show up as arguments in the operation of the client-server interface. As a further consequence for this approach, there will be separate ports for each "Module ID" both on the client side as well as on the

The Module ID type is of range 0...65535. Values in the range of 0...254 are reserved for Basic Software Modules, complex drivers use either 255 or a value between 2048

**[SWS\_Det\_00200]** dFor the port interface of the Default Error Tracer service uint8 and

29 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

and 4095. All others can be used for application software components.

<span id="page-28-5"></span>**[SWS\_Det\_00202] Definition of ClientServerInterface DETService** d

<span id="page-28-3"></span>*Possible Errors* 0 E\_OK Operation successful

uint16 are required and refer to the AUTOSAR data types.c

<span id="page-28-0"></span>**8.2.1.1 General Approach**

decision of the implementer of the SW-C.

ferred.

function.

server side.

<span id="page-28-1"></span>**8.2.1.2 Data Types**

<span id="page-28-2"></span>**8.2.1.3 Port Interface**

<span id="page-28-4"></span>*Name* DETService

*IsService* true *Variation* –

*Comment* Service of Default Error Tracer

*Comment* ID of API service in which error is detected (defined in SWS of calling module).

*Comment* ID of API service in which error is detected (defined in SWS of calling module).

*Comment* ID of detected runtime error (defined in SWS of calling module).

**[SWS\_Det\_00203]** dThe arguments of the C-Api ModuleId and InstanceId are used to identify the component and component instance by using "port defined argument values". The arguments ApiId and ErrorId are not standardized by AUTOSAR for software components. It is up to the implementer of a SW-C to decide about the semantics of the arguments. However, the ApiId typically corresponds to the operations that can report an error, and ErrorId corresponds to the type of error that is reported. Both Api Id and ErrorId are numbered 0x00..0xFF without specific order. Note that the returned values is always true (E\_OK), since a Std\_ReturnType is required for all servicesc

30 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

*Comment* ID of detected development error (defined in SWS of calling module).

*Operation* ReportError

*Variation* –

*Possible Errors* [E\\_OK](#page-28-3)

*Variation* –

*Possible Errors* [E\\_OK](#page-28-3)

*Parameters*

c

*Operation* ReportRuntimeError

*Mapped to API* [Det\\_ReportRuntimeError](#page-22-2)

ApiId

ErrorId

*Parameters*

*Mapped to API* [Det\\_ReportError](#page-20-6)

ApiId

ErrorId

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

<span id="page-30-0"></span>**8.2.2 Definition of the Service**

defined argument value").c

*Name* Det\_{Name}

<span id="page-30-1"></span>**8.2.3 Configuration of the DET**

*Description* –

given name.

*Port Defined Argument Value(s)*

c

<span id="page-30-2"></span>**[SWS\_Det\_00204]** dThe Provide Ports have a certain relation to the internal behavior of the DET: With each call, the "Module ID" is passed as an additional argument by the RTE to the C-function which implements the associated runnable entity (feature "port

The DET shall provide the following Port for each configured SWC module with the

*Value* {ecuc(Det/DetConfigSet/DetModule/DetModuleId.value)}

*Variation* Name = {ecuc(Det/DetConfigSet/DetModule.SHORT-NAME)}\_{ecuc(Det/DetConfigSet/DetModule/

**[SWS\_Det\_00206]** dThe "Module IDs" of the DET service are modeled as "port defined argument values". Thus the configuration of those values is part of the RTE configuration. Pre-compile configuration can be done by changing the XML specification for the

31 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

*Value* {ecuc(Det/DetConfigSet/DetModule/DetModuleInstance/DetInstanceId.value)}

<span id="page-30-3"></span>**[SWS\_Det\_00205] Definition of Port Det\_{Name} provided by module Det** d

*Kind* ProvidedPort *Interface* [DETService](#page-28-4)

*Type* uint16

*Type* uint8

ports on the client (SW-C) or service (i.e. DET) side.c

DetModuleInstance.SHORT-NAME)}

<span id="page-31-0"></span>**9 Sequence diagrams**

-

 -

-

-

Det\_Init()

Det\_Init()

Det\_Start()

**Figure 9.1: Det initialization**

There are different scenarios: one for each error class (DevelopmentError, RuntimeError) and one for each configuration: no hooks configured, at least one hook configured.

«module» Det Det User Integrator Code

> -

 

<User\_ErrorHooks>(return, ModuleId, InstanceId, ApiId, ErrorId)

:E\_OK

 

HALT

**Figure 9.2: Det\_ReportError with configured hook**

32 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

Det\_Start()

-

-

 -

 

<span id="page-31-1"></span>**9.1 Initialization**

«module» EcuM

<span id="page-31-2"></span>**9.2 Error Reporting**

Det\_ReportError(return, ModuleId, InstanceId, ApiId, ErrorId)

AUTOSAR CP R24-11

«module» Det

Det User «module» Integrator Code Det

HALT

**Figure 9.3: Det\_ReportError without configured hook**

Det User «module» Integrator Code Det

**Figure 9.4: Det\_ReportRuntimeError with configured hook**

Det User «module» Integrator Code Det

**Figure 9.5: Det\_ReportRuntimeError without configured hook**

33 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

- 

 

- 

 

Det\_ReportError(return, ModuleId, InstanceId, ApiId, ErrorId)

:E\_OK

Det\_ReportRuntimeError(return, ModuleId, InstanceId, ApiId, ErrorId)

:E\_OK

Det\_ReportRuntimeError(return, ModuleId, InstanceId, ApiId, ErrorId)

- 

 

:E\_OK

<Det\_ReportRuntimeErrorCallout>(return, ModuleId, InstanceId, ApiId, ErrorId)

 

 

 

<span id="page-33-0"></span>**10 Configuration specification**

<span id="page-33-1"></span>**10.1 How to read this chapter**

**Module Name** Det

**Post-Build Variant Support** false

**Supported Config Variants** VARIANT-PRE-COMPILE

<span id="page-33-2"></span>**10.2 Containers and configuration parameters**

**[ECUC\_Det\_00001] Definition of EcucModuleDef Det** d

**Container Name Multiplicity Scope / Dependency**

[DetConfigSet](#page-37-3) 0..1 Configuration set container for Det.

[DetNotification](#page-36-1) 0..1 Configuration of the notification functions.

[DetGeneral](#page-34-1) 1 Generic configuration parameters of the Det module.

The Parameters of DET are described in the following sub-sections.

Default Error Tracer.

SWS\_BSWGeneral.

<span id="page-33-3"></span>**10.2.1 Det**

**Included Containers**

c

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-33-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-33-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

**Description** Det configuration includes the functions to be called at notification. On one side

Dlt shall be called at each call of Det.

34 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-33-4"></span>the application functions are specified and in general it can be decided whether

intend to leave Chapter [10.1](#page-33-1) in the specification to guarantee comprehension.

Chapter [10.4](#page-39-1) specifies published information of the module Default Error Tracer.

DetVersionInfoApi: EcucBooleanParamDef defaultValue = false

DetForwardToDlt: EcucBooleanParamDef upperMultiplicity = 1 lowerMultiplicity = 0

DetErrorHook: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = \*

DetReportRuntimeErrorCallout: EcucFunctionNameDef lowerMultiplicity = 0 upperMultiplicity = \*

DetModule: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

+subContainer

DetInstanceId: EcucIntegerParamDef

DetModuleInstance: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

min = 0 max = 255 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

DetModuleId: EcucIntegerParamDef upperMultiplicity = 1 lowerMultiplicity = 1 max = 65535 min = 4096 symbolicNameValue = true

<span id="page-34-1"></span>**Figure 10.1: Parameters of Det**

**[ECUC\_Det\_00002] Definition of EcucParamConfContainerDef DetGeneral** d

**Description** Generic configuration parameters of the Det module.

**Parameter Name Multiplicity ECUC ID**

[DetForwardToDlt](#page-35-1) 0..1 [\[ECUC\\_Det\\_00006\]](#page-35-2) [DetVersionInfoApi](#page-35-3) 1 [\[ECUC\\_Det\\_00003\]](#page-35-4)

35 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

+parameter

+parameter

+parameter

+parameter

+parameter

Det: EcucModuleDef upperMultiplicity = 1 lowerMultiplicity = 0

<span id="page-34-0"></span>**10.2.2 DetGeneral**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

**Container Name** DetGeneral **Parent Container** [Det](#page-33-4)

DetGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

+container

DetNotification: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

DetConfigSet: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+container +subContainer

<span id="page-35-2"></span>**[ECUC\_Det\_00006] Definition of EcucBooleanParamDef DetForwardToDlt** d

interface to Dlt\_Det is required.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

<span id="page-35-4"></span>**[ECUC\_Det\_00003] Definition of EcucBooleanParamDef DetVersionInfoApi** d

**Description** Pre-processor switch to enable / disable the API to read out the modules version

**Link time** –

**Post-build time** –

<span id="page-35-5"></span>**[ECUC\_Det\_00004] Definition of EcucParamConfContainerDef DetNotification** d

36 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

true: Version info API enabled. false: Version info API disabled.

**Pre-compile time** X All Variants

<span id="page-35-3"></span>information.

**Description** Only if the parameter is present and set to true, the Det requires the Dlt interface and

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-35-1"></span>forwards it's call to the function Dlt\_DetForwardErrorTrace. In this case the optional

**Parameter Name** DetForwardToDlt **Parent Container** [DetGeneral](#page-34-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** DetVersionInfoApi **Parent Container** [DetGeneral](#page-34-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

<span id="page-35-0"></span>**10.2.3 DetNotification**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

<span id="page-36-1"></span>**Container Name** DetNotification

**Parameter Name** DetErrorHook **Parent Container** [DetNotification](#page-36-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..\*

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Description** Configuration of the notification functions.

**Parameter Name Multiplicity ECUC ID**

<span id="page-36-0"></span>of Det\_ReportError.

[DetErrorHook](#page-36-0) 0..\* [\[ECUC\\_Det\\_00005\]](#page-36-2) [DetReportRuntimeErrorCallout](#page-37-2) 0..\* [\[ECUC\\_Det\\_00010\]](#page-37-4)

<span id="page-36-2"></span>**[ECUC\_Det\_00005] Definition of EcucFunctionNameDef DetErrorHook** d

**Description** Optional list of functions to be called by the Default Error Tracer in context of each call

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

ReturnType (\*f)(uint16, uint8, uint8, uint8).

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

37 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

The type of these functions shall be identical the type of Det\_ReportError itself: Std\_

**Parent Container** [Det](#page-33-4)

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

<span id="page-37-4"></span>**[ECUC\_Det\_00010] Definition of EcucFunctionNameDef DetReportRuntimeError**

<span id="page-37-2"></span>The type of these functions shall be identical the type of Det\_ReportRuntimeError itself:

**Description** This parameter defines the existence and the names of callout functions for the corresponding runtime error handler.

**Link time** –

**Post-build time** –

**[ECUC\_Det\_00007] Definition of EcucParamConfContainerDef DetConfigSet** d

[DetModule](#page-38-1) 0..\* This container describes a non BSW module that is using the

**[ECUC\_Det\_00008] Definition of EcucParamConfContainerDef DetModule** d

38 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-37-3"></span>Det via Service Interface.

Std\_ReturnType (\*f)(uint16, uint8, uint8, uint8)

**Pre-compile time** X All Variants

**Parameter Name** DetReportRuntimeErrorCallout

**Parent Container** [DetNotification](#page-36-1)

**Type** EcucFunctionNameDef

**Multiplicity** 0..\*

**Default value** – **Regular Expression** –

**Scope / Dependency** scope: local

**Container Name** DetConfigSet

**Description** Configuration set container for Det.

**Container Name Multiplicity Scope / Dependency**

**Parent Container** [Det](#page-33-4)

**Value Configuration Class**

<span id="page-37-0"></span>**10.2.4 DetConfigSet**

**Configuration Parameters**

**No Included Parameters**

<span id="page-37-1"></span>**10.2.5 DetModule**

**Included Containers**

c

**Callout** d

c

<span id="page-38-1"></span>shall be used to differentiate software component instances

when multiple instantiation is used.

<span id="page-38-2"></span>symbolic name derived from the moduleID has to be used to identify the reporter.

**Container Name** DetModule **Parent Container** [DetConfigSet](#page-37-3)

**Parameter Name** DetModuleId **Parent Container** [DetModule](#page-38-1)

**Range** 4096 .. 65535

**Scope / Dependency** scope: local

**Container Name** DetModuleInstance **Parent Container** [DetModule](#page-38-1)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

<span id="page-38-0"></span>**10.2.6 DetModuleInstance**

**Value Configuration Class**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**stance** d

**Description** This container describes a non BSW module that is using the Det via Service Interface.

[DetModuleInstance](#page-38-4) 1..\* Describes the Instance used for the according Service Port. It

**Description** Unique identifier of the error reporting component. When reporting errors to the DET, a

**Pre-compile time** X All Variants

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

[DetModuleId](#page-38-2) 1 [\[ECUC\\_Det\\_00009\]](#page-38-3)

<span id="page-38-3"></span>**[ECUC\_Det\_00009] Definition of EcucIntegerParamDef DetModuleId** d

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**[ECUC\_Det\_00013] Definition of EcucParamConfContainerDef DetModuleIn-**

<span id="page-38-4"></span>5

39 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

differentiate software component instances when multiple instantiation is used.

**Description** Describes the Instance used for the according Service Port. It shall be used to

4

**Link time** –

**Post-build time** –

**Parameter Name Multiplicity ECUC ID**

[DetInstanceId](#page-39-2) 1 [\[ECUC\\_Det\\_00012\]](#page-39-3)

<span id="page-39-3"></span>**[ECUC\_Det\_00012] Definition of EcucIntegerParamDef DetInstanceId** d

**Description** Describes the InstanceId used for the according Service Port.

instantiation is used. Else it shall be set to 0.

**Pre-compile time** X All Variants

<span id="page-39-2"></span>It shall be used to differentiate software component instances when multiple

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

Additional module-specific published parameters are listed below if applicable.

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

40 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

**Post-Build Variant Multiplicity** true

**Parameter Name** DetInstanceId **Parent Container** [DetModuleInstance](#page-38-4)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-39-0"></span>**10.3 Published Information**

<span id="page-39-1"></span>**10.4 Published Information**

**Multiplicity Configuration Class**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

c

c

<span id="page-40-1"></span>**A Not applicable requirements**

*Upstream requirements:* SRS\_BSW\_00301, SRS\_BSW\_00304, SRS\_BSW\_00305, SRS\_BSW\_-

00458, SRS\_BSW\_00466

41 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

dThese requirements are not applicable to this specification.c

00306, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00439, SRS\_BSW\_00314, SRS\_BSW\_00325, SRS\_BSW\_- 00328, SRS\_BSW\_00330, SRS\_BSW\_00331, SRS\_BSW\_00334, SRS\_BSW\_00335, SRS\_BSW\_00341, SRS\_BSW\_00342, SRS\_BSW\_- 00343, SRS\_BSW\_00347, SRS\_BSW\_00441, SRS\_BSW\_00353, SRS\_BSW\_00350, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_- 00440, SRS\_BSW\_00373, SRS\_BSW\_00377, SRS\_BSW\_00378, SRS\_BSW\_00379, SRS\_BSW\_00401, SRS\_BSW\_00410, SRS\_BSW\_- 00413, SRS\_BSW\_00415, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_- 00160, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00172, SRS\_BSW\_00344, SRS\_BSW\_00404, SRS\_BSW\_- 00405, SRS\_BSW\_00170, SRS\_BSW\_00380, SRS\_BSW\_00419, SRS\_BSW\_00383, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_BSW\_- 00390, SRS\_BSW\_00393, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_- 00400, SRS\_BSW\_00438, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00407, SRS\_BSW\_- 00423, SRS\_BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_- 00432, SRS\_BSW\_00433, SRS\_BSW\_00336, SRS\_BSW\_00369, SRS\_BSW\_00339, SRS\_BSW\_00348, SRS\_BSW\_00357, SRS\_BSW\_- 00422, SRS\_BSW\_00417, SRS\_BSW\_00323, SRS\_BSW\_00004, SRS\_BSW\_00409, SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_BSW\_-

<span id="page-40-0"></span>**[SWS\_Det\_NA\_00999]**

<span id="page-41-0"></span>**B History of Requirements**

**AUTOSAR Release R22-11**

<span id="page-41-2"></span>**B.1.1 Added Specification Items in R22-11**

<span id="page-41-3"></span>**B.1.2 Changed Specification Items in R22-11**

<span id="page-41-4"></span>**B.1.3 Deleted Specification Items in R22-11**

**AUTOSAR Release R23-11**

<span id="page-41-6"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-41-7"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-41-8"></span>**B.2.3 Deleted Specification Items in R23-11**

[\[SWS\\_Det\\_91001\]](#page-19-6) [\[SWS\\_Det\\_91002\]](#page-25-1) [\[SWS\\_Det\\_NA\\_00999\]](#page-40-0)

as hyperlinks in the document.

[\[SWS\\_Det\\_01003\]](#page-23-1)

[SWS\_Det\_00999]

none

none

none

Please note that the lists in this chapter also include requirements that have been removed from the specification in a later version. These requirements do not appear

<span id="page-41-1"></span>**B.1 Requirement History of this Document According to**

[\[SWS\\_Det\\_00008\]](#page-20-3) [\[SWS\\_Det\\_00009\]](#page-20-4) [\[SWS\\_Det\\_00010\]](#page-21-1) [\[SWS\\_Det\\_00011\]](#page-24-4) [\[SWS\\_-](#page-25-3) [Det\\_00181\]](#page-25-3) [\[SWS\\_Det\\_00184\]](#page-26-0) [\[SWS\\_Det\\_00187\]](#page-27-2) [\[SWS\\_Det\\_00202\]](#page-28-5) [\[SWS\\_Det\\_-](#page-30-2) [00204\]](#page-30-2) [\[SWS\\_Det\\_00205\]](#page-30-3) [\[SWS\\_Det\\_00210\]](#page-19-5) [\[SWS\\_Det\\_00301\]](#page-18-3) [\[SWS\\_Det\\_01001\]](#page-22-1)

<span id="page-41-5"></span>**B.2 Requirement History of this Document According to**

42 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-42-0"></span>**B.3 Requirement History of this Document According to**

[\[ECUC\\_Det\\_00004\]](#page-35-5) [\[SWS\\_Det\\_00009\]](#page-20-4) [\[SWS\\_Det\\_00014\]](#page-16-5) [\[SWS\\_Det\\_00024\]](#page-15-3) [\[SWS\\_Det\\_00025\]](#page-14-4) [\[SWS\\_Det\\_00026\]](#page-16-4) [\[SWS\\_Det\\_00034\]](#page-16-6) [\[SWS\\_Det\\_00035\]](#page-15-2) [\[SWS\\_-](#page-16-3) [Det\\_00039\]](#page-16-3) [\[SWS\\_Det\\_00187\]](#page-27-2) [\[SWS\\_Det\\_00202\]](#page-28-5) [\[SWS\\_Det\\_00205\]](#page-30-3) [\[SWS\\_Det\\_-](#page-17-2)

43 of 43 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

**AUTOSAR Release R24-11**

<span id="page-42-1"></span>**B.3.1 Added Specification Items in R24-11**

<span id="page-42-2"></span>**B.3.2 Changed Specification Items in R24-11**

<span id="page-42-3"></span>**B.3.3 Deleted Specification Items in R24-11**

[ECUC\_Det\_00011] [SWS\_Det\_00502]

[00501\]](#page-17-2) [\[SWS\\_Det\\_00503\]](#page-17-3) [\[SWS\\_Det\\_01001\]](#page-22-1) [\[SWS\\_Det\\_01003\]](#page-23-1)

none