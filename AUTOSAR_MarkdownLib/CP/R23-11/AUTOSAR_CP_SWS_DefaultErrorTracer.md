**Document Title** Specification of Default Error Tracer

**Document Change History**

• Editorial Changes

• Editorial Changes

• Added not applicable requirement

• Clarification of APIs defined as "Synchronous /Asynchronous"

• Editorial changes in Upracing (from

• Harmonized Parameter Structures

• Changed Document Status from Final to

SWS\_Det\_00024 and SWS\_Det\_00009 solved. Also SWS\_Det\_00208 adapted.

[\[SWS\\_Det\\_NA\\_00999\]](#page-43-0)

• Inconsistency between

(Det\_ReportError)

• Editorial change

• Editorial Changes

"SRS\_" to "RS\_")

• Adapted Specification

• Small bug fixes

5

1 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

published

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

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

AUTOSAR Release Management

**Document Identification No** 17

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

4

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

• Formalized service descriptions

• Harmonized requirements according to

• Clarifications related to include structure

• Structural but non-functional

SWS\_DET\_00050

• Editorial changes

documentation

SWS\_General

etc.

5

2 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

creation

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-03-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

• DLT is now an optional interface of DET

• Harmonized parameter error handling

• Removed known limitation of Revision

• Changed Tracing to requirements now

located in SRS\_Debugging

Det\_ReportError

requirements

matrix

Administration • Initial Release

3 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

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

4

4.0.1

Administration

Administration

Administration

Administration

Administration

AUTOSAR Release Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2008-02-01 3.0.2 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

2005-05-31 1.0 AUTOSAR

2006-05-16 2.0

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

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

[7 Functional specification](#page-13-0) 14

[8 API specification](#page-17-0) 18

5 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

[8.1 API](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.1.1 Imported types](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.1.2 Type definitions](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [8.1.2.1 Det\\_ConfigType](#page-17-4) . . . . . . . . . . . . . . . . . . . . . . 18 [8.1.3 Function definitions](#page-18-0) . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.1.3.1 Det\\_Init](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.1.3.2 Det\\_ReportError](#page-18-2) . . . . . . . . . . . . . . . . . . . . . 19 [8.1.3.3 Det\\_Start](#page-19-0) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.1.3.4 Det\\_ReportRuntimeError](#page-19-1) . . . . . . . . . . . . . . . . 20 [8.1.3.5 Det\\_ReportTransientFault](#page-20-0) . . . . . . . . . . . . . . . . 21 [8.1.3.6 Det\\_GetVersionInfo](#page-21-0) . . . . . . . . . . . . . . . . . . . . 22 [8.1.4 Expected Interfaces](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . 22 [8.1.4.1 Mandatory Interfaces](#page-21-2) . . . . . . . . . . . . . . . . . . . 22 [8.1.4.2 Optional Interfaces](#page-21-3) . . . . . . . . . . . . . . . . . . . . 22 [8.1.5 Callout Functions / Configurable Interfaces](#page-22-0) . . . . . . . . . . . 23

[7.1 Initialization](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2 Error Hooks](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.3 Error Reporting](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4 Version Information](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.5 Error Classification](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.5.1 Development Errors](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.5.2 Runtime Errors](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.5.3 Transient Faults](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.5.4 Production Errors](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.5.5 Extended Production Errors](#page-16-4) . . . . . . . . . . . . . . . . . . . . 17

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-9-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10 [4.2 Applicability to car domains](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . 10

[5.1 File structure](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

**Contents**

[8.2 Service Interfaces](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [8.2.1 Specification of the Ports and Port Interfaces](#page-24-1) . . . . . . . . . . 25 [8.2.1.1 General Approach](#page-24-2) . . . . . . . . . . . . . . . . . . . . 25 [8.2.1.2 Data Types](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2.1.3 Port Interface](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . . 26 [8.2.2 Definition of the Service](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . 27 [8.2.3 Configuration of the DET](#page-26-1) . . . . . . . . . . . . . . . . . . . . . 27

[9 Sequence diagrams](#page-27-0) 29

[10 Configuration specification](#page-36-0) 37

[A Not applicable requirements](#page-43-1) 44

[B History of Requirements](#page-44-0) 45

[lease R22-11](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [B.1.1 Added Specification Items in R22-11](#page-44-2) . . . . . . . . . . . . . . . 45 [B.1.2 Changed Specification Items in R22-11](#page-44-3) . . . . . . . . . . . . . 45 [B.1.3 Deleted Specification Items in R22-11](#page-44-4) . . . . . . . . . . . . . . 45

[lease R23-11](#page-44-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [B.2.1 Added Specification Items in R23-11](#page-44-6) . . . . . . . . . . . . . . . 45 [B.2.2 Changed Specification Items in R23-11](#page-44-7) . . . . . . . . . . . . . 45 [B.2.3 Deleted Specification Items in R23-11](#page-44-8) . . . . . . . . . . . . . . 45

[B.1 Requirement History of this Document According to AUTOSAR Re-](#page-44-1)

[B.2 Requirement History of this Document According to AUTOSAR Re-](#page-44-5)

6 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

[9.1 Initialization](#page-28-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 29 [9.2 Error Reporting](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30

[10.1 How to read this chapter](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [10.2 Containers and configuration parameters](#page-36-2) . . . . . . . . . . . . . . . . . . 37 [10.2.1 Det](#page-38-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [10.2.2 DetGeneral](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [10.2.3 DetNotification](#page-39-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [10.2.4 DetConfigSet](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [10.2.5 DetModule](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [10.2.6 DetModuleInstance](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . 42 [10.3 Published Information](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [10.4 Published Information](#page-42-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43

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

7 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

DET: Default Error Tracer.

Tracer module that are not included in the [\[1,](#page-8-3) AUTOSAR glossary].

The glossary below includes acronyms and abbreviations relevant to the Default Error

8 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-8-0"></span>**3 Related documentation**

AUTOSAR\_FO\_TR\_Glossary

<span id="page-8-5"></span>[3] Requirements on Diagnostics

<span id="page-8-2"></span>**3.2 Related specification**

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_FO\_RS\_Diagnostics

AUTOSAR\_CP\_SRS\_BSWGeneral

<span id="page-8-4"></span>[2] General Specification of Basic Software Modules

<span id="page-8-6"></span>[4] General Requirements on Basic Software Modules

General], which is also valid for Default Error Tracer.

quired specification for Default Error Tracer.

<span id="page-8-3"></span>[1] Glossary

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR provides a General Specification on Basic Software modules [\[2,](#page-8-4) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

9 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-9-0"></span>**4 Constraints and assumptions**

<span id="page-9-2"></span>**4.2 Applicability to car domains**

This specification does not define the functionality behind the error reporting API.

Memory protection mechanisms of the operating system are not taken into account.

10 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-9-1"></span>**4.1 Limitations**

No restrictions.

<span id="page-10-0"></span>**5 Dependencies to other modules**

reported via its services.c*[\(SRS\\_BSW\\_00346\)](#page-11-1)*

<span id="page-10-2"></span>**[SWS\_Det\_00037]** dDet.h includes all user relevant information for the tracing of errors

11 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-10-1"></span>**5.1 File structure**

<span id="page-11-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[3\]](#page-8-5) and [\[4\]](#page-8-6) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_Det\\_01003\]](#page-20-1)

[\[SWS\\_Det\\_00018\]](#page-14-2)

[\[SWS\\_Det\\_00035\]](#page-14-3)

[\[SWS\\_Det\\_00011\]](#page-21-4)

[\[SWS\\_Det\\_00014\]](#page-14-5)

[\[SWS\\_Det\\_00037\]](#page-10-2)

[\[SWS\\_Det\\_00025\]](#page-13-4)

[\[SWS\\_Det\\_00008\]](#page-18-4)

[\[SWS\\_Det\\_00035\]](#page-14-3) [\[SWS\\_Det\\_00180\]](#page-22-2)

[\[SWS\\_Det\\_00019\]](#page-13-2) [\[SWS\\_Det\\_00020\]](#page-13-3)

[\[SWS\\_Det\\_00015\]](#page-14-4) [\[SWS\\_Det\\_91002\]](#page-22-1)

[\[SWS\\_Det\\_00010\]](#page-19-3) [\[SWS\\_Det\\_00011\]](#page-21-4) [\[SWS\\_Det\\_01001\]](#page-19-2) [\[SWS\\_Det\\_01003\]](#page-20-1)

requirement this means that this requirement is not fulfilled by this document.

<span id="page-11-14"></span>**[RS\_Diag\_04086]** No description [\[SWS\\_Det\\_00009\]](#page-18-3) [\[SWS\\_Det\\_01001\]](#page-19-2)

<span id="page-11-19"></span>**[RS\_Diag\_04087]** No description [\[SWS\\_Det\\_00202\]](#page-25-2) [\[SWS\\_Det\\_00205\]](#page-26-2)

<span id="page-11-15"></span>**Requirement Description Satisfied by [RS\_Diag\_04085]** No description [\[SWS\\_Det\\_00009\]](#page-18-3)

<span id="page-11-17"></span><span id="page-11-16"></span>**[RS\_Diag\_04143]** No description [\[SWS\\_Det\\_01001\]](#page-19-2) **[RS\_Diag\_04144]** No description [\[SWS\\_Det\\_01003\]](#page-20-1)

> able to initialize variables and hardware in a separate initialization

> Software shall support a tool based

Modules shall provide configuration rules and constraints to enable

component that is not required in the ECU shall be configurable at

<span id="page-11-10"></span>**[SRS\_BSW\_00312]** Shared code shall be reentrant [\[SWS\\_Det\\_00039\]](#page-15-2)

Module file shall provide version numbers in the header file

Modules shall provide at least a basic

Modules shall allow the enabling/ disabling of detection and reporting of

implemented by AUTOSAR Basic Software Modules shall be void

<span id="page-11-5"></span>**[SRS\_BSW\_00392]** Parameters shall have a type [\[SWS\\_Det\\_00035\]](#page-14-3)

specifications shall specify the scope of the configuration parameters

5

12 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

pre-compile configuration

set of module files

development errors.

<span id="page-11-12"></span>**[SRS\_BSW\_00310]** API naming convention [\[SWS\\_Det\\_00008\]](#page-18-4) [\[SWS\\_Det\\_00009\]](#page-18-3)

<span id="page-11-11"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_Det\\_00026\]](#page-15-3) [\[SWS\\_Det\\_00301\]](#page-16-5)

<span id="page-11-2"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-11-8"></span>**[SRS\_BSW\_00159]** All modules of the AUTOSAR Basic

<span id="page-11-9"></span>**[SRS\_BSW\_00171]** Optional functionality of a Basic-SW

<span id="page-11-18"></span>**[SRS\_BSW\_00318]** Each AUTOSAR Basic Software

<span id="page-11-7"></span>**[SRS\_BSW\_00345]** BSW Modules shall support

<span id="page-11-1"></span>**[SRS\_BSW\_00346]** All AUTOSAR Basic Software

<span id="page-11-3"></span>**[SRS\_BSW\_00350]** All AUTOSAR Basic Software

<span id="page-11-13"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-11-6"></span>**[SRS\_BSW\_00394]** The Basic Software Module

<span id="page-11-4"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

configuration

plausibility checks

pre-compile-time

4

**Table 6.1: RequirementsTracing**

13 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

[\[SWS\\_Det\\_00018\]](#page-14-2)

[\[SWS\\_Det\\_91001\]](#page-17-6)

[\[SWS\\_Det\\_00052\]](#page-15-4)

[\[SWS\\_Det\\_00024\]](#page-14-6) [\[SWS\\_Det\\_00208\]](#page-14-7)

[\[SWS\\_Det\\_00008\]](#page-18-4) [\[SWS\\_Det\\_00210\]](#page-17-5)

[\[SWS\\_Det\\_00180\]](#page-22-2) [\[SWS\\_Det\\_00181\]](#page-22-3) [\[SWS\\_Det\\_00184\]](#page-23-0) [\[SWS\\_Det\\_00187\]](#page-23-1)

**Requirement Description Satisfied by**

specifications shall specify for each parameter/container whether it supports different values or multiplicity in different configuration

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

configuration structure as single

BSW Modules Implementing Autosar

<span id="page-12-1"></span>**[SRS\_BSW\_00403]** The Basic Software Module

sets

<span id="page-12-0"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-12-4"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-12-3"></span>**[SRS\_BSW\_00447]** Standardizing Include file structure of

Service

prototypes

<span id="page-12-5"></span>**[SRS\_BSW\_00463]** Naming convention of callout

<span id="page-12-2"></span>**[SRS\_BSW\_00480]** Null pointer errors shall follow a naming rule

<span id="page-13-0"></span>**7 Functional specification**

mation.

<span id="page-13-1"></span>**7.1 Initialization**

mation).c*[\(SRS\\_BSW\\_00101\)](#page-11-2)*

fied.

called.

SWS\_Det\_00008).c*[\(SRS\\_BSW\\_00101\)](#page-11-2)*

SWS\_Det\_00010).c*[\(SRS\\_BSW\\_00350\)](#page-11-3)*

initialization for persistent error storage.

function can be empty.

whether Det\_Start will be called.

error messages from these components and modules.

The Default Error Tracer provides functionality to support error detection and tracing of errors during the development and runtime of Software Components and other Basic Software Modules. For this purpose the Default Error Tracer receives and evaluates

Due to the always specific (non generic!) requirements regarding functionality in error

• Configurable lists of error hooks will be executed in case of an error report.

• Interfaces will be provided to report errors, allow optional error recovery after reset, to handle optional error recovery information and to retrieve version infor-

<span id="page-13-2"></span>**[SWS\_Det\_00019]** dThe DET shall provide the initialization function Det\_Init (see

<span id="page-13-3"></span>**[SWS\_Det\_00020]** dEach call of the Det\_Init function shall be used to set the Default Error Tracer to a defined initial status (e.g. by removing optional error recovery infor-

Note: SWS\_Det\_00020 is not testable without knowledge about the non specified func-

Note: The usage and meaning of error recovery information is optional and not speci-

<span id="page-13-4"></span>**[SWS\_Det\_00025]** dThe Default Error Tracer shall provide the function Det\_Start (see

Note: The Default Error Tracer's environment can use the function Det\_Start to trigger the Default Error Tracer module for instance (if needed) in case of completed NVRAM

Note: In case the Default Error Tracer does not require a startup call the Det\_Start

Note: The integrator can decide by configuration of the EcuM, when Det\_Init will be

Note: The integrator can decide by configuration of the EcuM or ModeM, when and

14 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

tionality and the probably used optional error recovery information.

cases there is no explicit specification of the DET implementation, except:

**[SWS\_Det\_00207]** dTo support debugging and error tracing during development and runtime, the Default Error Tracer provides functionality for notification of received error reports. Therefore so called error hooks are configurable. The error hooks will be used to forward error notifications. If at least one error hook has been configured, the Default Error Tracer will notify each received error report by calling the configured error

Configuration of error hooks is done by the AUTOSAR configuration methods described

<span id="page-14-3"></span>**[SWS\_Det\_00035]** dEach Error\_Hook shall be called with the same set of parameters as the corresponding functions Det\_ReportError, Det\_ReportTransientFault and Det\_ReportRuntimeError. The configured callout functions are ECU configurations, see ECUC\_DET\_00005, ECUC\_DET\_00010 and ECUC\_DET\_00011c*[\(SRS\\_BSW\\_-](#page-11-4)*

<span id="page-14-6"></span>**[SWS\_Det\_00024]** dIf the Default Error Tracer has not been initialized before Det\_ ReportTransientFault or Det\_ReportRuntimeError reporting functions are called, these functions shall return immediately without any other action (no Error\_Hook shall be used, no implementer specific function shall be performed and no error shall be re-

<span id="page-14-7"></span>**[SWS\_Det\_00208]** dIf the Default Error Tracer has not been initialized before Det\_ ReportError is called, the execution shall stop. (no Error\_Hook shall be used, no implementer specific function shall be performed and no error shall be reported).c*[\(SRS\\_-](#page-12-0)*

<span id="page-14-5"></span>**[SWS\_Det\_00014]** dThe error report functions Det\_ReportError, Det\_ReportTransient Fault and Det\_ReportRuntimeError shall call immediately all configured Error\_Hooks

<span id="page-14-2"></span>**[SWS\_Det\_00018]** dThe Default Error Tracer shall execute the corresponding list of configured DetErrorHook (refer to ECUC\_Det\_00005) in the order given by the config-

<span id="page-14-4"></span>**[SWS\_Det\_00015]** dOptional implementation specific functionality shall only be performed after all configured Error\_Hooks (see ECUC\_Det\_00010 and ECUC\_ Det\_0011) have been called. Furthermore this functionality shall be pre-compile-time

**[SWS\_Det\_00034]** dEach call of the Det\_ReportError, Det\_ReportTransientFault and Det\_ReportRuntimeError function shall be forwarded to the DLT module, if this is avail-

15 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

(see ECUC\_Det\_00010, ECUC\_Det\_00011).c*[\(SRS\\_BSW\\_00345\)](#page-11-7)*

uration.c*[\(SRS\\_BSW\\_00403,](#page-12-1) [SRS\\_BSW\\_00159\)](#page-11-8)*

configurablec*[\(SRS\\_BSW\\_00171\)](#page-11-9)*

able/configured.c*()*

<span id="page-14-0"></span>**7.2 Error Hooks**

hook(s).c*()*

in chapter [10.](#page-36-0)

<span id="page-14-1"></span>**7.3 Error Reporting**

ported).c*[\(SRS\\_BSW\\_00406\)](#page-12-0)*

*[BSW\\_00406\)](#page-12-0)*

*[00167,](#page-11-4) [SRS\\_BSW\\_00392,](#page-11-5) [SRS\\_BSW\\_00394\)](#page-11-6)*

<span id="page-15-2"></span>**[SWS\_Det\_00039]** dThe Det\_ReportError, Det\_ReportTransientFault and Det\_Report

<span id="page-15-3"></span>**[SWS\_Det\_00026]** dDet\_ReportError shall stop execution. Ensure that DET runtime errors and DET transient faults are handled such that DET is not called recursively.c

Note: Such recursive call could happen in case of calling an un-initialized module via

The call of default error functions will cause calls to all configured callout functions see

**[SWS\_Det\_00501]** dThe calls of Det\_ReportError shall invoke all callback functions configured in DetErrorHook (see parameter DetErrorHook, ECUC\_Det\_00005).( SRS\_

**[SWS\_Det\_00502]** dThe calls of Det\_ReportTransientFault shall invoke all callback functions configured in DetReportTransientFaultCallout (ECUC\_Det\_00011). (SRS\_

**[SWS\_Det\_00503]** dThe calls of Det\_ReportRuntimeError shall invoke all callback functions configured in DetReportRuntimeErrorCallout (ECUC\_Det\_00010). (SRS\_

Note: In case no Error\_Hooks are configured no additional functions are called. How-

<span id="page-15-4"></span>**[SWS\_Det\_00052]** dThe DET shall notify the error DET\_E\_PARAM\_POINTER to all functions configured in callouts in case a null pointer error occurs in Det\_GetVersion

16 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

parameter DetErrorHook, DetReportTransientFault and DetReportRuntimeError.

RuntimeError functions shall be reentrant.c*[\(SRS\\_BSW\\_00312\)](#page-11-10)*

The Default Error Tracer has the following AUTOSAR errors:

an Error\_Hook and would lead to a stack overflow.

No deviations from specified handling in [\[2\]](#page-8-4).

• Development errors, see Section [7.5.1](#page-16-0)

• Extended production errors: not applicable

ever the forwarding to DLT is still active if configured.c*()*

• Runtime errors: not applicable

• Transient faults: not applicable

• Production errors: not applicable

*[\(SRS\\_BSW\\_00337\)](#page-11-11)*

<span id="page-15-0"></span>**7.4 Version Information**

<span id="page-15-1"></span>**7.5 Error Classification**

BSW\_00345)c*()*

BSW\_00345)c*()*

BSW\_00345)

Info.c*[\(SRS\\_BSW\\_00480\)](#page-12-2)*

DET cannot report development errors except the DET\_E\_PARAM\_POINTER in Det\_

*Type of error Related error code Error value*

17 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

DET\_E\_PARAM\_POINTER 0x01

<span id="page-16-5"></span>**[SWS\_Det\_00301] Definiton of development errors in module Det** d

<span id="page-16-0"></span>**7.5.1 Development Errors**

Det\_GetVersionInfo called with null parameter

DET cannot report runtime errors.

DET cannot report transient faults.

There are no production errors in DET.

<span id="page-16-4"></span>**7.5.5 Extended Production Errors**

There are no extended production errors in DET.

GetVersionInfo:

c*[\(SRS\\_BSW\\_00337\)](#page-11-11)*

<span id="page-16-1"></span>**7.5.2 Runtime Errors**

<span id="page-16-2"></span>**7.5.3 Transient Faults**

<span id="page-16-3"></span>**7.5.4 Production Errors**

pointer

<span id="page-17-0"></span>**8 API specification**

<span id="page-17-1"></span>**8.1 API**

<span id="page-17-2"></span>**8.1.1 Imported types**

c*[\(SRS\\_BSW\\_00447\)](#page-12-3)*

<span id="page-17-3"></span>**8.1.2 Type definitions**

<span id="page-17-4"></span>**8.1.2.1 Det\_ConfigType**

*Available via* Det.h

c*[\(SRS\\_BSW\\_00414\)](#page-12-4)*

*Elements*

*Name* Det\_ConfigType *Kind* Structure

The specification of the default error tracer API is provided here.

SRS\_BSW\_00447) for modules with service interfaces.

*Module Header File Imported Type* Std Std\_Types.h Std\_ReturnType

<span id="page-17-5"></span>**[SWS\_Det\_00210] Definition of datatype Det\_ConfigType** d

<span id="page-17-7"></span>implementation specific *Type* –

*Comment* – *Description* Configuration data structure of the Det module.

<span id="page-17-6"></span>**[SWS\_Det\_91001] Definition of imported datatypes of module Det** d

Std\_Types.h Std\_VersionInfoType

This section lists all imported types used by the API. Even if the DET does not require new types, some RTE or Component types can be used within the configuration of the hook functions. Therefore the DET also has the standardized include structure (see

18 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-18-0"></span>**8.1.3 Function definitions**

*Service Name* Det\_Init

*Service ID [hex]* 0x00

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Det.h

<span id="page-18-2"></span>**8.1.3.2 Det\_ReportError**

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None

*Available via* Det.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Service Name* Det\_ReportError

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Det\_Init (

)

*Description* Service to initialize the Default Error Tracer.

*Syntax* Std\_ReturnType Det\_ReportError (

)

*Description* Service to report development errors.

<span id="page-18-5"></span>uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 ErrorId

c*[\(SRS\\_BSW\\_00310,](#page-11-12) [SRS\\_BSW\\_00358,](#page-11-13) [SRS\\_BSW\\_00414\)](#page-12-4)*

<span id="page-18-3"></span>**[SWS\_Det\_00009] Definition of API function Det\_ReportError** d

ModuleId Module ID of calling module.

the InstanceId.

calling module)

services and hooks

module).

*Return value* Std\_ReturnType never returns a value, but has a return type for compatibility with

19 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

InstanceId The identifier of the index based instance of a module, starting

ApiId ID of API service in which error is detected (defined in SWS of

ErrorId ID of detected development error (defined in SWS of calling

from 0, If the module is a single instance module it shall pass 0 as

<span id="page-18-4"></span>**[SWS\_Det\_00008] Definition of API function Det\_Init** d

[const Det\\_ConfigType\\*](#page-17-7) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to the selected configuration set.

<span id="page-18-1"></span>**8.1.3.1 Det\_Init**

c*[\(SRS\\_BSW\\_00310,](#page-11-12) [RS\\_Diag\\_04086,](#page-11-14) [RS\\_Diag\\_04085\)](#page-11-15)* Note: Det\_ReportError may be callable in interrupt context. Since the DET can be called in normal mode or in interrupt context (from stack or integration) this has to be considered during implementation of the hook functions: Det\_ReportError can be called in interrupt context; this should

be considered when halting the system.

<span id="page-19-3"></span>**[SWS\_Det\_00010] Definition of API function Det\_Start** d

<span id="page-19-0"></span>**8.1.3.3 Det\_Start**

*Service Name* Det\_Start

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Det.h

*Service ID [hex]* 0x04

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-19-1"></span>**8.1.3.4 Det\_ReportRuntimeError**

*Service Name* Det\_ReportRuntimeError

<span id="page-19-4"></span>)

*Syntax* Std\_ReturnType Det\_ReportRuntimeError ( uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 ErrorId

c*[\(SRS\\_BSW\\_00310\)](#page-11-12)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Det\_Start (

void )

*Description* Service to start the Default Error Tracer.

<span id="page-19-2"></span>**[SWS\_Det\_01001] Definition of API function Det\_ReportRuntimeError** d

ModuleId Module ID of calling module.

the InstanceId.

calling module)

5

20 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

InstanceId The identifier of the index based instance of a module, starting

ApiId ID of API service in which error is detected (defined in SWS of

ErrorId ID of detected runtime error (defined in SWS of calling module).

from 0, If the module is a single instance module it shall pass 0 as

4

*Description* Service to report runtime errors. If a callout has been configured then this callout shall be

c*[\(SRS\\_BSW\\_00310,](#page-11-12) [RS\\_Diag\\_04086,](#page-11-14) [RS\\_Diag\\_04143\)](#page-11-16)* Note: Det\_ReportRuntime Error may be callable in interrupt context. Since the DET can be called in normal mode or in interrupt context (from stack or integration) this has to be considered during implementation of the hook functions: Det\_ReportRuntimeError can be called in interrupt

*Return value* Std\_ReturnType returns always E\_OK (is required for services)

context; this hook should be reentrant and sufficiently performant.

*Syntax* Std\_ReturnType Det\_ReportTransientFault ( uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 FaultId

<span id="page-20-1"></span>**[SWS\_Det\_01003] Definition of API function Det\_ReportTransientFault** d

ModuleId Module ID of calling module.

*Return value* Std\_ReturnType If no callout exists it shall return E\_OK, otherwise it shall return

*Description* Service to report transient faults. If a callout has been configured than this callout shall be

c*[\(SRS\\_BSW\\_00310,](#page-11-12) [RS\\_Diag\\_04086,](#page-11-14) [RS\\_Diag\\_04144\)](#page-11-17)* Note: Det\_ReportTransient Fault may be callable in interrupt context. Since the DET can be called in normal mode or in interrupt context (from stack or integration) this has to be considered during imple-

21 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

the InstanceId.

InstanceId The identifier of the index based instance of a module, starting

ApiId ID of API service in which transient fault is detected (defined in SWS of calling module)

FaultId ID of detected transient fault (defined in SWS of calling module).

chance to detect several of them.

called and the returned value of the callout shall be returned. Otherwise it returns immediately

from 0, If the module is a single instance module it shall pass 0 as

the value of the configured callout. In case several callouts are configured the logical or (sum) of the callout return values shall be returned. Rationale: since E\_OK=0, E\_OK will be only returned if all are E\_OK, and for multiple error codes there is a good

*Parameters (inout)* None *Parameters (out)* None

*Available via* Det.h

called.

<span id="page-20-0"></span>**8.1.3.5 Det\_ReportTransientFault**

*Service Name* Det\_ReportTransientFault

)

with E\_OK.

*Service ID [hex]* 0x05

*Parameters (inout)* None *Parameters (out)* None

*Available via* Det.h

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

mentation of the hook functions: Det\_ReportTransientFault can be called in interrupt

context; this hook should be reentrant and sufficiently performant.

<span id="page-21-4"></span>**[SWS\_Det\_00011] Definition of API function Det\_GetVersionInfo** d

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

c*[\(SRS\\_BSW\\_00310,](#page-11-12) [SRS\\_BSW\\_00318\)](#page-11-18)* In case a null pointer is passed, DET\_E\_

There is no mandatory expected interface, but all <User\_ErrorHooks> APIs that are

Note: The name of the user API will not be specified, <User\_ErrorHook> is a synonym

This chapter defines the interfaces that are required to fulfill an optional functionality of

22 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-21-0"></span>**8.1.3.6 Det\_GetVersionInfo**

*Service ID [hex]* 0x03

*Return value* None

*Available via* Det.h

<span id="page-21-1"></span>**8.1.4 Expected Interfaces**

<span id="page-21-2"></span>**8.1.4.1 Mandatory Interfaces**

<span id="page-21-3"></span>**8.1.4.2 Optional Interfaces**

the Default Error Tracer.

only.

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Service Name* Det\_GetVersionInfo

*Syntax* void Det\_GetVersionInfo (

*Description* Returns the version information of this module.

PARAM\_POINTER is returned, see SWS\_Det\_00052.

This chapter specifies all required interfaces of other modules.

used and are configured as callouts have to be included.

Note: A list of User\_ErrorHook can be defined.

)

<span id="page-22-1"></span>**[SWS\_Det\_91002] Definition of optional interfaces in module Det** d

Dlt\_DetForwardErrorTrace Dlt\_Det.h Service to forward error reports from Det to Dlt.

<span id="page-22-2"></span>**[SWS\_Det\_00180]** dif callout functions are configured, they should have the same signatures as the corresponding functions. If several callouts are defined for the same

If Det\_ReportError function is called, all configured callout functions shall be called (see SWS\_Det\_00501). User\_ErrorHooks functions should have the Service ID 0x10.

<span id="page-22-3"></span>**[SWS\_Det\_00181] Definition of configurable interface <User\_Error\_Hooks>** d

ModuleId Module ID of calling module.

*Return value* Std\_ReturnType returns always E\_OK (is required for services)

the InstanceId.

calling module)

module).

c*[\(SRS\\_BSW\\_00463\)](#page-12-5)* If Det\_ReportRuntimeError function is called, all configured callout functions shall be called (see SWS\_Det\_00503). DetReportRuntimeErrorCallout

23 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

InstanceId The identifier of the index based instance of a module, starting

ApiId ID of API service in which error is detected (defined in SWS of

ErrorId ID of detected development error (defined in SWS of calling

from 0, If the module is a single instance module it shall pass 0 as

service they should have the same ID.c*[\(SRS\\_BSW\\_00463,](#page-12-5) [SRS\\_BSW\\_00394\)](#page-11-6)*

*API Function Header File Description*

<span id="page-22-0"></span>**8.1.5 Callout Functions / Configurable Interfaces**

*Syntax* Std\_ReturnType <User\_Error\_Hooks> ( uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 ErrorId

*Service Name* <User\_Error\_Hooks>

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Description* –

*Available via* Det\_Externals.h

functions should have the Service ID 0x11.

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

)

c*[\(SRS\\_BSW\\_00171\)](#page-11-9)*

<span id="page-23-0"></span>**[SWS\_Det\_00184] Definition of configurable interface <DetReportRuntimeError**

ModuleId Module ID of calling module.

*Return value* Std\_ReturnType returns always E\_OK (is required for services)

*Syntax* Std\_ReturnType <DetReportTransientFaultCallout> ( uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 FaultId

the InstanceId.

calling module)

If Det\_ReportTransientFault function is called, all configured callout functions are called

<span id="page-23-1"></span>**[SWS\_Det\_00187] Definition of configurable interface <DetReportTransientFault**

ModuleId Module ID of calling module.

the InstanceId.

5

24 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

InstanceId The identifier of the index based instance of a module, starting

ApiId ID of API service in which transient fault is detected (defined in SWS of calling module)

FaultId ID of detected transient fault (defined in SWS of calling module).

from 0, If the module is a single instance module it shall pass 0 as

InstanceId The identifier of the index based instance of a module, starting

ApiId ID of API service in which error is detected (defined in SWS of

ErrorId ID of detected runtime error (defined in SWS of calling module).

from 0, If the module is a single instance module it shall pass 0 as

**Callout>** d

*Parameters (in)*

*Service Name* <DetReportRuntimeErrorCallout>

)

*Service ID [hex]* 0x11

*Parameters (inout)* None *Parameters (out)* None

*Description* –

c*[\(SRS\\_BSW\\_00463\)](#page-12-5)*

(see SWS\_Det\_00502).

*Service ID [hex]* 0x12

*Parameters (inout)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

**Callout>** d

*Parameters (in)*

*Available via* Det\_Externals.h

*Service Name* <DetReportTransientFaultCallout>

)

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType <DetReportRuntimeErrorCallout> ( uint16 ModuleId, uint8 InstanceId, uint8 ApiId, uint8 ErrorId

4

This chapter specifies the ports and port interfaces which are needed in order to oper-

Each AUTOSAR SW-C which uses the service must contain "service ports" in its own SW-C description which will be typed by the same interfaces and which has to be connected to the ports of the Default Error Tracer, so that the RTE, the appropriate IDs

The client-server paradigm is used since more than one parameter has to be trans-

In order to reuse the C API already defined in the Default Error Tracer BSW module, the Default Error Tracer services uses the same argument names as in the C API, even though the names can not directly be mapped into the SW-C world. "Module ID" can preferably be interpreted as either a component or runnable entity but this is the

The Default Error Tracer services need a "Module ID" as first argument for the C-

In order to keep the client code independent from the configuration of number of clients, the "Module IDs" are not passed from the clients to Default Error Tracer but are modeled as "port defined argument values" of the Provide ports on the Default Error Tracer side. As a consequence, the "Module IDs" will not show up as arguments in the operation of the client-server interface. As a further consequence for this approach, there will be separate ports for each "Module ID" both on the client side as well as on the

The Module ID type is of range 0...65535. Values in the range of 0...254 are reserved for Basic Software Modules, complex drivers use either 255 or a value between 2048

25 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

and 4095. All others can be used for application software components.

*Return value* Std\_ReturnType Value is propagated to caller of Det\_ReportTransientFault.

*Parameters (out)* None

*Available via* Det\_Externals.h

<span id="page-24-0"></span>**8.2 Service Interfaces**

<span id="page-24-2"></span>**8.2.1.1 General Approach**

ferred.

function.

server side.

<span id="page-24-1"></span>**8.2.1 Specification of the Ports and Port Interfaces**

ate the Default Error Tracer functionality over the VFB.

and the required symbols can be generated.

decision of the implementer of the SW-C.

*Description* –

c*[\(SRS\\_BSW\\_00463\)](#page-12-5)*

**[SWS\_Det\_00200]** dFor the port interface of the Default Error Tracer service uint8 and

*Comment* ID of API service in which error is detected (defined in SWS of calling module).

*Comment* ID of API service in which error is detected (defined in SWS of calling module).

*Comment* ID of detected runtime error (defined in SWS of calling module).

26 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

*Comment* ID of detected development error (defined in SWS of calling module).

uint16 are required and refer to the AUTOSAR data types.c*()*

<span id="page-25-2"></span>**[SWS\_Det\_00202] Definition of ClientServerInterface DETService** d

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

<span id="page-25-0"></span>**8.2.1.2 Data Types**

<span id="page-25-1"></span>**8.2.1.3 Port Interface**

*IsService* true *Variation* –

*Variation* –

*Possible Errors* [E\\_OK](#page-25-3)

*Variation* –

*Possible Errors* [E\\_OK](#page-25-3)

c*[\(RS\\_Diag\\_04087\)](#page-11-19)*

*Parameters*

*Operation* ReportRuntimeError

*Mapped to API* [Det\\_ReportRuntimeError](#page-19-4)

ApiId

ErrorId

*Parameters*

*Name* DETService

*Operation* ReportError

*Mapped to API* [Det\\_ReportError](#page-18-5)

*Comment* Service of Default Error Tracer

<span id="page-25-4"></span><span id="page-25-3"></span>ApiId

ErrorId

**[SWS\_Det\_00203]** dThe arguments of the C-Api ModuleId and InstanceId are used to identify the component and component instance by using "port defined argument values". The arguments ApiId and ErrorId are not standardized by AUTOSAR for software components. It is up to the implementer of a SW-C to decide about the semantics of the arguments. However, the ApiId typically corresponds to the operations that can report an error, and ErrorId corresponds to the type of error that is reported. Both Api Id and ErrorId are numbered 0x00..0xFF without specific order. Note that the returned values is always true (E\_OK), since a Std\_ReturnType is required for all servicesc*()*

<span id="page-26-3"></span>**[SWS\_Det\_00204]** dThe Provide Ports have a certain relation to the internal behavior of the DET: With each call, the "Module ID" is passed as an additional argument by the RTE to the C-function which implements the associated runnable entity (feature "port

The DET shall provide the following Port for each configured SWC module with the

*Value* {ecuc(Det/DetConfigSet/DetModule/DetModuleId.value)}

*Variation* Name = {ecuc(Det/DetConfigSet/DetModule.SHORT-NAME)}\_{ecuc(Det/DetConfigSet/DetModule/

**[SWS\_Det\_00206]** dThe "Module IDs" of the DET service are modeled as "port defined argument values". Thus the configuration of those values is part of the RTE configuration. Pre-compile configuration can be done by changing the XML specification for the

27 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

*Value* {ecuc(Det/DetConfigSet/DetModule/DetModuleInstance/DetInstanceId.value)}

<span id="page-26-2"></span>**[SWS\_Det\_00205] Definition of Port Det\_{Name} provided by module Det** d

*Kind* ProvidedPort *Interface* [DETService](#page-25-4)

*Type* uint16

*Type* uint8

ports on the client (SW-C) or service (i.e. DET) side.c*()*

DetModuleInstance.SHORT-NAME)}

<span id="page-26-0"></span>**8.2.2 Definition of the Service**

defined argument value").c*()*

*Name* Det\_{Name}

*Description* –

c*[\(RS\\_Diag\\_04087\)](#page-11-19)*

<span id="page-26-1"></span>**8.2.3 Configuration of the DET**

given name.

*Port Defined Argument Value(s)*

<span id="page-27-0"></span>28 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

**9 Sequence diagrams**

**Figure 9.1: Det:Initialization and start**

29 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-28-0"></span>**9.1 Initialization**

There are different scenarios: one for each error class (DevelopmentError, Runtime Error and TransientFault) and one for each configuration: no hooks configured, at least

30 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-29-0"></span>**9.2 Error Reporting**

one hook configured.

**Figure 9.2: Det:\_ReportError with configured hook**

31 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

**Figure 9.3: Det:\_ReportError without configured hook**

32 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

**Figure 9.4: Det:\_ ReportRuntimeError with configured hook**

33 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

**Figure 9.5: Det:\_ ReportRuntimeError without configured hook**

34 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

**Figure 9.6: Det:\_ ReportTransientFault with configured hook**

35 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

**Figure 9.7: Det:\_ ReportTransientFault without configured hook**

36 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-36-0"></span>**10 Configuration specification**

<span id="page-36-1"></span>**10.1 How to read this chapter**

<span id="page-36-2"></span>**10.2 Containers and configuration parameters**

The Parameters of DET are described in the following sub-sections.

Default Error Tracer.

SWS\_BSWGeneral.

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-36-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-36-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in

37 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

intend to leave Chapter [10.1](#page-36-1) in the specification to guarantee comprehension.

Chapter [10.4](#page-42-1) specifies published information of the module Default Error Tracer.

<span id="page-37-0"></span>**Figure 10.1: Parameters of DET**

38 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

Figure [10.1](#page-37-0) gives an overview over them.

**SWS Item [ECUC\_Det\_00001]**

**Supported Config Variants** VARIANT-PRE-COMPILE

**Container Name Multiplicity Scope / Dependency**

[DetConfigSet](#page-40-1) 0..1 Configuration set container for Det.

**Description** Generic configuration parameters of the Det module.

[DetNotification](#page-39-1) 0..1 Configuration of the notification functions.

[DetGeneral](#page-38-2) 1 Generic configuration parameters of the Det module.

**Description** Only if the parameter is present and set to true, the Det requires the Dlt interface and

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

interface to Dlt\_Det is required.

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

39 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-38-2"></span>forwards it's call to the function Dlt\_DetForwardErrorTrace. In this case the optional

**Description** Det configuration includes the functions to be called at notification. On one side

Dlt shall be called at each call of Det.

<span id="page-38-3"></span>the application functions are specified and in general it can be decided whether

**Module Name** Det

**Post-Build Variant Support** false

**SWS Item [ECUC\_Det\_00002]**

**SWS Item [ECUC\_Det\_00006] Parameter Name** DetForwardToDlt **Parent Container** [DetGeneral](#page-38-2)

**Type** EcucBooleanParamDef

**Container Name** DetGeneral **Parent Container** [Det](#page-38-3)

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity Configuration Class**

**Value Configuration Class**

<span id="page-38-0"></span>**10.2.1 Det**

**Included Containers**

<span id="page-38-1"></span>**10.2.2 DetGeneral**

**Configuration Parameters**

**SWS Item [ECUC\_Det\_00003] Parameter Name** DetVersionInfoApi **Parent Container** [DetGeneral](#page-38-2)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

<span id="page-39-0"></span>**10.2.3 DetNotification**

**Configuration Parameters**

**Parent Container** [Det](#page-38-3)

**Multiplicity** 0..\*

**Default value** – **Regular Expression** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Scope / Dependency** scope: local

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Det\_00004] Container Name** DetNotification

**SWS Item [ECUC\_Det\_00005] Parameter Name** DetErrorHook **Parent Container** [DetNotification](#page-39-1)

**Type** EcucFunctionNameDef

**Description** Configuration of the notification functions.

<span id="page-39-1"></span>of Det\_ReportError.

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

40 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

The type of these functions shall be identical the type of Det\_ReportError itself: Std\_

true: Version info API enabled. false: Version info API disabled.

**Pre-compile time** X All Variants

information.

**SWS Item [ECUC\_Det\_00010]**

**Type** EcucFunctionNameDef

**Parent Container** [DetNotification](#page-39-1)

**Multiplicity** 0..\*

**Default value** – **Regular Expression** –

**Scope / Dependency** scope: local

**Parent Container** [DetNotification](#page-39-1)

**Multiplicity** 0..\*

**Default value** – **Regular Expression** –

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Det\_00007] Container Name** DetConfigSet

**Description** Configuration set container for Det.

**Container Name Multiplicity Scope / Dependency**

**Value Configuration Class**

**No Included Containers**

<span id="page-40-0"></span>**10.2.4 DetConfigSet**

**Configuration Parameters**

**Included Containers**

**Parent Container** [Det](#page-38-3)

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

[DetModule](#page-41-2) 0..\* This container describes a non BSW module that is using the

41 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-40-1"></span>Det via Service Interface.

itself: Std\_ReturnType (\*f)(uint16, uint8, uint8, uint8)

**Pre-compile time** X All Variants

Std\_ReturnType (\*f)(uint16, uint8, uint8, uint8)

**Pre-compile time** X All Variants

The type of these functions shall be identical the type of Det\_ReportRuntimeError itself:

The type of these functions shall be identical the type of Det\_ReportTransientFault

<span id="page-41-0"></span>**10.2.5 DetModule**

**Configuration Parameters**

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** false

<span id="page-41-1"></span>**10.2.6 DetModuleInstance**

**Post-Build Variant Multiplicity** true

**Multiplicity Configuration Class**

**Configuration Parameters**

**SWS Item [ECUC\_Det\_00013] Container Name** DetModuleInstance **Parent Container** [DetModule](#page-41-2)

**SWS Item [ECUC\_Det\_00012] Parameter Name** DetInstanceId **Parent Container** [DetModuleInstance](#page-41-3)

**Value Configuration Class**

**Included Containers**

**Range** 4096 .. 65535

**Scope / Dependency** scope: local

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_Det\_00008]**

**SWS Item [ECUC\_Det\_00009] Parameter Name** DetModuleId **Parent Container** [DetModule](#page-41-2)

**Description** This container describes a non BSW module that is using the Det via Service Interface.

**Description** Unique identifier of the error reporting component. When reporting errors to the DET, a

**Pre-compile time** X All Variants

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

[DetModuleInstance](#page-41-3) 1..\* Describes the Instance used for the according Service Port. It

**Description** Describes the Instance used for the according Service Port. It shall be used to

**Link time** –

**Post-build time** –

5

42 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

**Pre-compile time** X All Variants

<span id="page-41-2"></span>symbolic name derived from the moduleID has to be used to identify the reporter.

when multiple instantiation is used.

<span id="page-41-3"></span>differentiate software component instances when multiple instantiation is used.

shall be used to differentiate software component instances

**Container Name** DetModule **Parent Container** [DetConfigSet](#page-40-1)

4

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

Additional module-specific published parameters are listed below if applicable.

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

43 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

It shall be used to differentiate software component instances when multiple

**Description** Describes the InstanceId used for the according Service Port.

instantiation is used. Else it shall be set to 0.

**Multiplicity** 1

**Value Configuration Class**

**No Included Containers**

**Range** 0 .. 255 **Default value** 0 **Post-Build Variant Value** false

**Scope / Dependency** scope: local

<span id="page-42-0"></span>**10.3 Published Information**

<span id="page-42-1"></span>**10.4 Published Information**

**Type** EcucIntegerParamDef

<span id="page-43-1"></span>**A Not applicable requirements**

*BSW\_00458, SRS\_BSW\_00466)*

<span id="page-43-0"></span>**[SWS\_Det\_NA\_00999]** dThese requirements are not applicable to this specification.c*(SRS\_BSW\_00301, SRS\_BSW\_00304, SRS\_BSW\_00305, SRS\_BSW\_00306, SRS\_BSW\_00307, SRS\_BSW\_00308, SRS\_BSW\_00309, SRS\_BSW\_00439, SRS\_- BSW\_00314, SRS\_BSW\_00325, SRS\_BSW\_00328, SRS\_BSW\_00330, SRS\_- BSW\_00331, SRS\_BSW\_00334, SRS\_BSW\_00335, SRS\_BSW\_00341, SRS\_- BSW\_00342, SRS\_BSW\_00343, SRS\_BSW\_00347, SRS\_BSW\_00441, SRS\_- BSW\_00353, [SRS\\_BSW\\_00350,](#page-11-3) SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_- BSW\_00440, SRS\_BSW\_00373, SRS\_BSW\_00377, SRS\_BSW\_00378, SRS\_- BSW\_00379, SRS\_BSW\_00401, SRS\_BSW\_00410, SRS\_BSW\_00413, SRS\_- BSW\_00415, SRS\_BSW\_00005, SRS\_BSW\_00006, SRS\_BSW\_00007, SRS\_- BSW\_00009, SRS\_BSW\_00010, SRS\_BSW\_00160, SRS\_BSW\_00161, SRS\_- BSW\_00162, SRS\_BSW\_00164, SRS\_BSW\_00172, SRS\_BSW\_00344, SRS\_- BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00170, SRS\_BSW\_00380, SRS\_- BSW\_00419, SRS\_BSW\_00383, SRS\_BSW\_00388, SRS\_BSW\_00389, SRS\_- BSW\_00390, SRS\_BSW\_00393, SRS\_BSW\_00395, SRS\_BSW\_00396, SRS\_- BSW\_00397, SRS\_BSW\_00398, SRS\_BSW\_00399, SRS\_BSW\_00400, SRS\_- BSW\_00438, SRS\_BSW\_00375, SRS\_BSW\_00416, [SRS\\_BSW\\_00406,](#page-12-0) SRS\_- BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00407, SRS\_BSW\_00423, SRS\_- BSW\_00424, SRS\_BSW\_00425, SRS\_BSW\_00426, SRS\_BSW\_00427, SRS\_- BSW\_00428, SRS\_BSW\_00429, SRS\_BSW\_00432, SRS\_BSW\_00433, SRS\_- BSW\_00336, SRS\_BSW\_00369, SRS\_BSW\_00339, SRS\_BSW\_00348, SRS\_- BSW\_00357, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00323, SRS\_- BSW\_00004, SRS\_BSW\_00409, SRS\_BSW\_00385, SRS\_BSW\_00386, SRS\_-*

44 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer

<span id="page-44-0"></span>**B History of Requirements**

**AUTOSAR Release R22-11**

<span id="page-44-2"></span>**B.1.1 Added Specification Items in R22-11**

<span id="page-44-3"></span>**B.1.2 Changed Specification Items in R22-11**

<span id="page-44-4"></span>**B.1.3 Deleted Specification Items in R22-11**

**AUTOSAR Release R23-11**

<span id="page-44-6"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-44-7"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-44-8"></span>**B.2.3 Deleted Specification Items in R23-11**

[\[SWS\\_Det\\_91001\]](#page-17-6) [\[SWS\\_Det\\_91002\]](#page-22-1) [\[SWS\\_Det\\_NA\\_00999\]](#page-43-0)

as hyperlinks in the document.

[\[SWS\\_Det\\_01003\]](#page-20-1)

[SWS\_Det\_00999]

none

none

none

Please note that the lists in this chapter also include requirements that have been removed from the specification in a later version. These requirements do not appear

<span id="page-44-1"></span>**B.1 Requirement History of this Document According to**

[\[SWS\\_Det\\_00008\]](#page-18-4) [\[SWS\\_Det\\_00009\]](#page-18-3) [\[SWS\\_Det\\_00010\]](#page-19-3) [\[SWS\\_Det\\_00011\]](#page-21-4) [\[SWS\\_-](#page-22-3) [Det\\_00181\]](#page-22-3) [\[SWS\\_Det\\_00184\]](#page-23-0) [\[SWS\\_Det\\_00187\]](#page-23-1) [\[SWS\\_Det\\_00202\]](#page-25-2) [\[SWS\\_Det\\_-](#page-26-3) [00204\]](#page-26-3) [\[SWS\\_Det\\_00205\]](#page-26-2) [\[SWS\\_Det\\_00210\]](#page-17-5) [\[SWS\\_Det\\_00301\]](#page-16-5) [\[SWS\\_Det\\_01001\]](#page-19-2)

<span id="page-44-5"></span>**B.2 Requirement History of this Document According to**

45 of 45 Document ID 17: AUTOSAR\_CP\_SWS\_DefaultErrorTracer