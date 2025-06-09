**Document Title** Specification of LIN State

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

1 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

**Document Identification No** 255

Manager

**Document Change History**

• Changed ID from

[SWS\_LinSM\_00211] to [\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

([\[SWS\\_LinSM\\_00113\]](#page-33-0)

• Corrected Figure 7 and [\[SWS\\_LinSM\\_00233\]](#page-25-0)

• Editorial changes

Final to published

ISO 17987:2016 • Editorial changes

• Renamed the arguments "Schedule"

LinSM\_ScheduleRequestConfirmation)

LinSM\_ScheduleRequest) and "schedule" ([\[SWS\\_LinSM\\_00129\]](#page-37-0)

• Cleanup error sections in chapter 7

• Changed Document Status from

• LIN Slave support (CONC 631) • Replaced references to Lin 2.1 by

• LINSM E CONFIRMATION

TIMEOUT changed to Runtime Error

• Editorial changes

• Editorial changes

obsolete

General

configuration

• Editorial changes

• Minor bug fixes • Editorial changes

documentation

support

added

00004

LinIf to LinTrcv

Manager module

module in release 4.0 • Legal disclaimer revised

handling corrected

• Modified header file structure • Debugging support marked as

• Removed NULL pointer check requirement and moved to BSW

• Corrections in ECU parameter

• Removed chapter(s) on change

• LIN wakeup and sleep mode

• Added post-build configuration

• Added completion of Production error concept in Com Stack • Removed local network index

• Post-build configuration variant

• Module version check changed

• Controlling of I-PDU groups has been moved to the BSW Mode

• Interface to the LIN Transceiver

module has been introduced since LIN Transceiver driver is a new

according SRS General SRS BSW

• TrcvModeType definition moved from

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

Administration

2 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

Administration • Legal disclaimer revised

Administration • Initial Release

3 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-7-0) 8

[2 Acronyms and Abbreviations](#page-9-0) 10

[3 Related documentation](#page-10-0) 11

[4 Constraints and assumptions](#page-11-0) 12

[5 Dependencies to other modules](#page-12-0) 13

[6 Requirements Tracing](#page-16-0) 17

[7 Functional specification](#page-19-0) 20

[7.1 States and transitions of the LinSM state machine](#page-19-1) . . . . . . . . . . . . 20 [7.1.1 LINSM\\_UNINIT](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.2 LINSM\\_INIT](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.3 LINSM\\_NO\\_COM](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.4 LINSM\\_FULL\\_COM](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . 24 [7.1.5 Goto sleep](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 25 [7.1.5.1 Goto sleep specific for master node](#page-24-1) . . . . . . . . . 25 [7.1.5.2 Goto sleep specific for slave node](#page-25-1) . . . . . . . . . . 26 [7.1.6 Changing schedule table \(Master only\)](#page-25-2) . . . . . . . . . . . . 26 [7.1.7 Wake up process](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.1.8 Timeout of requests](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . 28 [7.1.8.1 Wakeup repetition for slave nodes](#page-28-0) . . . . . . . . . . 29

[7.2 Handling multiple networks and drivers](#page-29-0) . . . . . . . . . . . . . . . . . . 30

5 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 Relation to Upper layers](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.1 Operating System](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.2 Module DET \(Default Error Tracer\)](#page-13-2) . . . . . . . . . . . . . . . 14 [5.1.3 Module DEM \(Diagnostic Event Manager\)](#page-13-3) . . . . . . . . . . . 14 [5.1.4 ComM](#page-13-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.5 BSW Mode Manager](#page-13-5) . . . . . . . . . . . . . . . . . . . . . . 14 [5.2 Relation to Lower layers](#page-13-6) . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.2.1 LinIf](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.3 File structure](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.3.1 Code file structure](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.3.2 Header File structure](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . 15 [5.3.2.1 LinSM header files](#page-15-0) . . . . . . . . . . . . . . . . . . . 16 [5.3.2.2 Included header files](#page-15-1) . . . . . . . . . . . . . . . . . . 16

[1.1 Architectural overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.2 Functional overview](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

[7.2.1 Multiple networks](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.3 Error Classification](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.3.1 Development Errors](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . 31 [7.3.2 Runtime Errors](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.3.3 Transient Faults](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.3.4 Production Errors](#page-30-3) . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.3.5 Extended Production Errors](#page-30-4) . . . . . . . . . . . . . . . . . . . 31

[8 API specification](#page-31-0) 32

[9 Sequence diagrams](#page-41-0) 42

[10 Configuration specification](#page-46-0) 47

6 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

[10.1 How to read this chapter](#page-46-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [10.2 Containers and configuration parameters](#page-46-2) . . . . . . . . . . . . . . . . . 47 [10.2.1 Configuration Tool](#page-46-3) . . . . . . . . . . . . . . . . . . . . . . . . 47 [10.3 LinSM\\_Configuration](#page-46-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 47 [10.3.1 LinSM](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [10.3.2 LinSMConfigSet](#page-47-1) . . . . . . . . . . . . . . . . . . . . . . . . . 48 [10.3.3 LinSMChannel](#page-48-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [10.3.4 LinSMGeneral](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 51

[9.1 Goto-sleep process](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [9.1.1 Master](#page-41-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [9.1.2 Slave](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [9.2 Internal wake up](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44 [9.3 Schedule switch \(Master only\)](#page-44-0) . . . . . . . . . . . . . . . . . . . . . . . 45

[8.1 Imported types](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.1.1 Standard types](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.2 Type definitions](#page-31-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.2.1 LinSM\\_ModeType](#page-31-4) . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.2.2 LinSM\\_ConfigType](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3 LinSM API](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.1 LinSM\\_Init](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.2 LinSM\\_ScheduleRequest](#page-32-3) . . . . . . . . . . . . . . . . . . . . 33 [8.3.3 LinSM\\_GetVersionInfo](#page-34-0) . . . . . . . . . . . . . . . . . . . . . 35 [8.3.4 LinSM\\_GetCurrentComMode](#page-34-1) . . . . . . . . . . . . . . . . . . 35 [8.3.5 LinSM\\_RequestComMode](#page-35-0) . . . . . . . . . . . . . . . . . . . 36 [8.4 Scheduled functions](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.4.1 LinSM\\_MainFunction](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . 37 [8.5 LinSM callbacks](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.5.1 LinSM\\_ScheduleRequestConfirmation](#page-37-2) . . . . . . . . . . . . 38 [8.5.2 LinSM\\_GotoSleepIndication](#page-37-3) . . . . . . . . . . . . . . . . . . 38 [8.5.3 LinSM\\_GotoSleepConfirmation](#page-38-0) . . . . . . . . . . . . . . . . . 39 [8.5.4 LinSM\\_WakeupConfirmation](#page-39-0) . . . . . . . . . . . . . . . . . . 40 [8.6 Mandatory Interfaces](#page-40-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.7 Optional Interfaces](#page-40-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41 [8.8 Configurable Interfaces](#page-40-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 41

[10.3.5 LinSMSchedule](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . 52 [10.4 Published Information](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 53

[A Not applicable requirements](#page-53-1) 54

7 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

<span id="page-7-0"></span>**1 Introduction and functional overview**

The LIN State Manager is designed to be hardware independent.

lower module LIN Interface [\[2\]](#page-10-4) (LinIf).

<span id="page-7-1"></span>**1.1 Architectural overview**

as shown below.

with a requirement shall be seen as informative text.

This specification specifies the functionality, API and the configuration of the AUTOSAR Basic Software module LIN State Manager (LinSM). The LinSM together with the LIN

The LinSM is dependent on upper module Communication Manager [\[1\]](#page-10-3)(ComM) and

It is assumed that the reader is familiar with the ISO 17987 specification. This document will not describe functionality already described in the ISO 17987 specification.

Note that figures in this document are not regarded as requirements. All requirements are described in text prefixed with a requirement tag (e.g. LINSM042). Text not prefixed

The Layered Software Architecture [\[3\]](#page-10-5) positions the LinSM within the BSW architecture

8 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

Interface, LIN driver, LIN Transceiver driver forms the complete LIN protocol.

**Figure 1.1: AUTOSAR BSW software architecture - LIN stack scope**

• Switching schedule tables when requested by the upper layer(s) (for LIN master

• Go to sleep and wake up handling, when requested by the upper layer(s) or

9 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

<span id="page-8-0"></span>**1.2 Functional overview**

indicated by the lower layer(s)

This means:

node only).

The LinSM is responsible for the control flow of the LIN Bus.

• Notification to upper layers when new state is entered.

<span id="page-9-0"></span>**2 Acronyms and Abbreviations**

found in the ISO 17987 specification.

API Application Program Interface

AUTOSAR Automotive Open System Architecture

DCM Diagnostic Communication Manager

case execution time)

LinSM LIN State Manager (the subject of this document)

DEM Diagnostic Event Manager DET Default Error Tracer ECU Electric Control Unit

ISR Interrupt Service Routine

LIN Local Interconnect Network

MCAL Microcontroller Abstraction Layer

SPAL Standard Peripheral Abstraction Layer SRS Software Requirement Specification

UART Universal Asynchronous Receiver Transmitter

SWS Software Design Specification

UML Universal Modelling Language URL Uniform Resource Locator

WPII Work Package in AUTOSAR phase 2 XML Extensible Markup Language

Abbreviation / Acronym: Description:

BSW Basic Software BswM BSW Mode Manager ComM Communication Manager

ID Identifier

LinIf LIN Interface

RX Receive

SW Software

TX Transmit

PDU Protocol Data Unit RAM Random Access memory RTE Run Time Environment

TP Transport Protocol

Acronyms and abbreviations used in this document. Additional abbreviations can be

Jitter Difference between longest delay and shortest delay (e.g. Worst case execution time - Best

10 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

<span id="page-10-0"></span>**3 Related documentation**

<span id="page-10-4"></span>[2] Specification of LIN Interface

<span id="page-10-5"></span>[3] List of Basic Software Modules AUTOSAR\_TR\_BSWModuleList

<span id="page-10-7"></span>[5] Specification of LIN Driver

AUTOSAR\_SWS\_LINInterface

AUTOSAR\_SWS\_BSWGeneral

<span id="page-10-8"></span>[6] Specification of Default Error Tracer AUTOSAR\_SWS\_DefaultErrorTracer

AUTOSAR\_SRS\_BSWGeneral

<span id="page-10-13"></span>[11] Layered Software Architecture

<span id="page-10-14"></span>[12] Specification of Standard Types

<span id="page-10-2"></span>**3.2 Related specification**

AUTOSAR\_SWS\_StandardTypes

quired specification for Lin State Manager.

General], which is also valid for Lin State Manager.

<span id="page-10-12"></span>[10] Requirements on LIN AUTOSAR\_SRS\_LIN

<span id="page-10-9"></span>[7] Specification of Diagnostic Event Manager AUTOSAR\_SWS\_DiagnosticEventManager

<span id="page-10-10"></span>[8] Specification of Basic Software Mode Manager AUTOSAR\_SWS\_BSWModeManager

<span id="page-10-11"></span>[9] General Requirements on Basic Software Modules

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

AUTOSAR provides a General Specification on Basic Software modules [\[4,](#page-10-6) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

AUTOSAR\_SWS\_LINDriver

<span id="page-10-3"></span>[1] Specification of Communication Manager AUTOSAR\_SWS\_COMManager

<span id="page-10-6"></span>[4] General Specification of Basic Software Modules

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-0"></span>**4 Constraints and assumptions**

are no schedule tables for LIN slave node.

<span id="page-11-2"></span>**4.2 Applicability to car domains**

There is at most one instance of the LinSM in each ECU. If the underlying LIN Driver [\[5\]](#page-10-7) supports multiple networks, the LinSM may be LIN master or LIN slave on more

All references to (switching of) schedule tables do only apply to LIN master node; there

12 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

This specification is applicable to all car domains, where LIN is used.

<span id="page-11-1"></span>**4.1 Limitations**

than one cluster.

<span id="page-12-0"></span>**5 Dependencies to other modules**

<span id="page-12-2"></span>**[SWS\_LinSM\_00001]** dLIN Interface - LinIfc*[\(SRS\\_BSW\\_00384\)](#page-17-0)*

complete but is not regarded as requirement.

not listed.

This section describes the relations to other modules within the basic software. It describes the services that are used from these modules. Figure [5.1](#page-12-1) shows the modules that are required or optional for the realization of the LinSM module. The figure is

To be able for the LinSM module to operate the following modules will be interfaced:

<span id="page-12-3"></span>**[SWS\_LinSM\_00085]** dDiagnostic Event Manager - DEMc*[\(SRS\\_BSW\\_00384\)](#page-17-0)*

<span id="page-12-5"></span>**[SWS\_LinSM\_00105]** dCommunication Manager - ComMc*[\(SRS\\_BSW\\_00384\)](#page-17-0)*

Note that modules that are using the interface (except callbacks) from this module are

<span id="page-12-1"></span>**Figure 5.1: Dependencies to other modules**

13 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

<span id="page-12-4"></span>**[SWS\_LinSM\_00086]** dDefault Error Tracer - DETc*[\(SRS\\_BSW\\_00384\)](#page-17-0)*

<span id="page-12-6"></span>**[SWS\_LinSM\_00196]** dBSW Mode Manager - BswMc*[\(SRS\\_BSW\\_00384\)](#page-17-0)*

<span id="page-13-0"></span>**5.1 Relation to Upper layers**

up to the implementer to solve these accesses.

<span id="page-13-2"></span>**5.1.2 Module DET (Default Error Tracer)**

<span id="page-13-3"></span>**5.1.3 Module DEM (Diagnostic Event Manager)**

requesting a new schedule table (LIN master node only).

Below are the BSW modules that will be interfaced by LinSM module.

<span id="page-13-1"></span>**5.1.1 Operating System**

runtime errors.

<span id="page-13-4"></span>**5.1.4 ComM**

the state of the LinSM module.

<span id="page-13-5"></span>**5.1.5 BSW Mode Manager**

<span id="page-13-6"></span>**5.2 Relation to Lower layers**

In principle, there is no requirement that specific modules shall call the interfaces of

The LinSM module does contain access of shared data with above or below modules (using the API). The data that is shared will not need a help of the OS to protect the data for consistency (there are no array accesses, only simple type accesses). However, there may be reentrant functions that access the same data in the LinSM module. It is

The Det\_ReportError - function of module DET [\[6\]](#page-10-8) will be called for development and

The Com manager module requests the communication via the LIN stack and queries

The LinSM module will notify the BSW Mode Manager module [\[8\]](#page-10-10) when a state is changed. The BSW Mode Manager module will interface the LinSM module when

14 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

Production errors will be reported to the Diagnostic Event Manager [\[7\]](#page-10-9) module.

the LinSM module. Below, the normal users of LinSM module are listed.

The LinSM module assumes the following primitives to be provided by the LinIf [\[2\]](#page-10-4)

lower layers to sleep mode (LinIf\_GotoSleep)

It is assumed that the LinIf module will call the following callbacks:

sion of a wakeup frame (LinSM\_WakeupConfirmation)

• The wakeup of the Lin bus (LinIf\_Wakeup)

applicable to LIN master node.

the function calls to the LinIf module listed above.c*()*

implementer to design the missing structure details.

LIN master node.

<span id="page-14-1"></span>**5.3 File structure**

<span id="page-14-2"></span>**5.3.1 Code file structure**

<span id="page-14-3"></span>**5.3.2 Header File structure**

possible other modules.

• Transmission of the goto-sleep command (LIN master node only) and setting the

• Request to change schedule tables (LinIf\_ScheduleRequest). Only applicable to

• Confirming that the operational mode has been entered, with or without transmis-

• Confirming that the sleep mode has been entered, after transmission of a gotosleep command (LIN master node) or after reception of a goto-sleep command

• Confirming a schedule change (LinSM\_ScheduleRequestConfirmation). Only

**[SWS\_LinSM\_00002]** dThe LinSM module shall not use or access the LIN driver or assume information about it any way other than what the LinIf module provides through

This chapter describes the c-files that implement the LinSM module Configuration. The code file structure is not defined completely within this specification. It is up to each

The pre compile and link time configuration parameters has to be kept in separate files:

This chapter describes the header files that will be included by the LinSM module and

15 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

or bus idle detection (LIN slave node) (LinSM\_GotoSleepConfirmation)

<span id="page-14-0"></span>**5.2.1 LinIf**

module:

<span id="page-15-0"></span>**5.3.2.1 LinSM header files**

extern types, and global data.c*()*

<span id="page-15-1"></span>**5.3.2.2 Included header files**

Following external header files shall be included:

related code files and header files.c*[\(SRS\\_BSW\\_00004\)](#page-16-1)*

Following header files will exist in a LinSM implementation:

**[SWS\_LinSM\_00005]** dA LinSM implementation shall provide a header file LinSM.h that contains all data exported from the LinSM - API declarations (except callbacks),

**[SWS\_LinSM\_00013]** dThe LinSM module shall include the ComM.h filec*()*

**[SWS\_LinSM\_00201]** dThe LinSM module shall include the BswM\_LinSM.hc*()*

**[SWS\_LinSM\_00305]** dThe LinSM module shall include the ComM\_BusSM.hc*()*

<span id="page-15-2"></span>**[SWS\_LinSM\_00208]** dThe LinSM module shall perform a consistency check between code files and header files based on pre-process-checking the version numbers of

16 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

<span id="page-16-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[9\]](#page-10-11) and [\[10\]](#page-10-12) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_LinSM\\_00208\]](#page-15-2)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_00155\]](#page-32-4)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_00073\]](#page-46-5)

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

horizontal interfaces

pre-processor check of the versions of all imported include files

(MCAL) may not have hard coded

able to initialize variables and hardware in a separate initialization

SW Modules shall be documented for a defined configuration for all supported platforms.

provide a microcontroller abstraction layer which provides a standardized interface to higher software layers

provide a hardware abstraction layer

Modules shall provide configuration rules and constraints to enable

function defined in a common API in

shall provide information about their dependency from faults, signal qualities, driver demands

Basic Software Modules shall be enumerated according specific rules

strictly separate error and status

specified if it is called from interrupt

provide an XML file that contains the

configuration of Basic SW modules shall be preferably in physical time

5

17 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

<span id="page-16-1"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall perform a

<span id="page-16-8"></span>**[SRS\_BSW\_00005]** Modules of the µC Abstraction Layer

<span id="page-16-11"></span>**[SRS\_BSW\_00010]** The memory consumption of all Basic

<span id="page-16-2"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

<span id="page-16-6"></span>**[SRS\_BSW\_00161]** The AUTOSAR Basic Software shall

<span id="page-16-7"></span>**[SRS\_BSW\_00162]** The AUTOSAR Basic Software shall

<span id="page-16-5"></span>**[SRS\_BSW\_00168]** SW components shall be tested by a

<span id="page-16-4"></span>**[SRS\_BSW\_00170]** The AUTOSAR SW Components

<span id="page-16-13"></span>**[SRS\_BSW\_00321]** The version numbers of AUTOSAR

<span id="page-16-10"></span>**[SRS\_BSW\_00331]** All Basic Software Modules shall

<span id="page-16-15"></span>**[SRS\_BSW\_00334]** All Basic Software Modules shall

information

context or not

meta data

<span id="page-16-14"></span>**[SRS\_BSW\_00341]** Module documentation shall contains

<span id="page-16-9"></span>**[SRS\_BSW\_00343]** The unit of time for specification and

unit

all needed informations

<span id="page-16-12"></span>**[SRS\_BSW\_00333]** For each callback function it shall be

the Basis-SW

plausibility checks

<span id="page-16-3"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

4

[\[SWS\\_LinSM\\_00155\]](#page-32-4)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_00126\]](#page-35-1)

[\[SWS\\_LinSM\\_00156\]](#page-36-2)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_00196\]](#page-12-6)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_00117\]](#page-34-3)

[\[SWS\\_LinSM\\_00155\]](#page-32-4)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_00113\]](#page-33-0) [\[SWS\\_LinSM\\_00122\]](#page-34-2)

[\[SWS\\_LinSM\\_00001\]](#page-12-2) [\[SWS\\_LinSM\\_00085\]](#page-12-3) [\[SWS\\_LinSM\\_00086\]](#page-12-4) [\[SWS\\_LinSM\\_00105\]](#page-12-5)

[\[SWS\\_LinSM\\_00116\]](#page-33-1) [\[SWS\\_LinSM\\_00125\]](#page-35-2) [\[SWS\\_LinSM\\_00128\]](#page-36-3) [\[SWS\\_LinSM\\_00131\]](#page-37-4) [\[SWS\\_LinSM\\_00134\]](#page-39-1) [\[SWS\\_LinSM\\_00137\]](#page-39-2)

**Requirement Description Satisfied by**

implemented by AUTOSAR Basic Software Modules shall be void

Modules callback functions shall avoid return types other than void if

callback functions are allowed to

Modules shall not return specific development error codes via the API

AUTOSAR Basic Software Module shall be named according the defined

specifications shall specify at least in the description which other modules

multiple sets of parameters after code has been loaded and started

BSW module is initialized shall be initialized with value 0 before any APIs of the BSW module is called

function to read out the version information of a dedicated module

configuration structure as single

exclusively for one module shall be separated into a dedicated header file

SW-C shall report error events only after the Dem is fully operational.

information is done within the Dem

5

18 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

initialized shall be configurable

separate segment and shall be loaded after the code

post-build configuration

<span id="page-17-1"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-17-16"></span>**[SRS\_BSW\_00359]** All AUTOSAR Basic Software

<span id="page-17-3"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

possible

<span id="page-17-17"></span>**[SRS\_BSW\_00360]** AUTOSAR Basic Software Modules

<span id="page-17-6"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

they require

<span id="page-17-9"></span>**[SRS\_BSW\_00399]** Parameter-sets shall be located in a

<span id="page-17-10"></span>**[SRS\_BSW\_00400]** Parameter shall be selected from

<span id="page-17-8"></span>**[SRS\_BSW\_00405]** BSW Modules shall support multiple configuration sets

<span id="page-17-4"></span>**[SRS\_BSW\_00406]** A static status variable denoting if a

<span id="page-17-5"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-17-2"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-17-15"></span>**[SRS\_BSW\_00415]** Interfaces which are provided

<span id="page-17-12"></span>**[SRS\_BSW\_00416]** The sequence of modules to be

<span id="page-17-14"></span>**[SRS\_BSW\_00417]** Software which is not part of the

<span id="page-17-13"></span>**[SRS\_BSW\_00422]** Pre-de-bouncing of error status

implementation

<span id="page-17-7"></span>**[SRS\_BSW\_00404]** BSW Modules shall support

<span id="page-17-11"></span>**[SRS\_BSW\_00375]** Basic Software Modules shall report wake-up reasons

<span id="page-17-0"></span>**[SRS\_BSW\_00384]** The Basic Software Module

have parameters

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

[\[SWS\\_LinSM\\_NA\\_00211\]](#page-53-0)

4

**Table 6.1: RequirementsTracing**

19 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

**Requirement Description Satisfied by**

of schedulable objects

template shall provide means to model the defined trigger conditions

processing functions for read/receive and write/transmit data path

allowed to be called from task bodies provided by the BSW Scheduler

possibility to define RAM segments which are not to be initialized during

to sleep-mode, this channel shall go

back to the running mode

shall only be done via defined schedule table(s) in master nodes.

<span id="page-18-1"></span>**[SRS\_BSW\_00425]** The BSW module description

<span id="page-18-2"></span>**[SRS\_BSW\_00432]** Modules should have separate main

<span id="page-18-3"></span>**[SRS\_BSW\_00433]** Main processing functions are only

<span id="page-18-0"></span>**[SRS\_BSW\_00437]** Memory mapping shall provide the

startup

<span id="page-18-4"></span>**[SRS\_BSW\_00439]** Enable BSW modules to handle interrupts

<span id="page-18-6"></span>**[SRS\_Lin\_01560]** If a wakeup occurs during transition

<span id="page-18-7"></span>**[SRS\_Lin\_01577]** It shall be compatible to LIN protocol specification

<span id="page-18-5"></span>**[SRS\_Lin\_01590]** The node configuration of LIN slaves

<span id="page-18-8"></span>**[SRS\_BSW\_00438]** Configuration data shall be defined in a structure

<span id="page-19-0"></span>**7 Functional specification**

The main responsibilities for the LinSM are:

• Handle communication mode requests

• Notify of state changes to upper layers

all LIN networks

the ComM network handles.

rather give an overview.

the states LINSM\_UNINIT and LINSM\_INIT.c*()*

NO\_COM or LINSM\_FULL\_COM independently.c*()*

networks.c*()*

This chapter specifies the requirements on the module LinSM module. See the Basic Software Modules document [\[11\]](#page-10-13) for an overview of the responsibilities of the LinSM.

• Control the communication status (no communication or full communication) of

• Handle schedule change requests (Only applicable to LIN master node)

conforming to the LIN 1.3, 2.0, 2.1, 2.2 and ISO 17987 specifications.

dled via the NetworkHandleType specified by the ComM module.

<span id="page-19-1"></span>**7.1 States and transitions of the LinSM state machine**

network with the states LINSM\_NO\_COM and LINSM\_FULL\_COM.c*()*

The LinSM module will not directly implement functionality in the LIN specification. The LinSM module will support the behavior defined in the ISO 17987 specification. The LIN behavior provided by the LinSM module will allow the reuse of existing LIN nodes

**[SWS\_LinSM\_00019]** dThe LinSM module shall be able to handle one or more LIN

Number of LIN networks are restricted by the LinIf specification. All networks are han-

The identification of the LIN networks is made using reference in the configuration to

The LinSM module will operate in a state-machine. Each network connected will operate in an independent sub-state-machine. Figure [7.1](#page-20-0) and Figure [7.2](#page-21-0) show a simplified version of the requirements below, the intention of the figures is not to be complete,

**[SWS\_LinSM\_00020]** dThe LinSM module shall have one state-machine containing

**[SWS\_LinSM\_00173]** dIn the LINSM\_INIT there shall be a sub-state-machine for each

**[SWS\_LinSM\_00021]** dIn LINSM\_INIT each network may be in the sub-states LINSM\_

20 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

<span id="page-20-0"></span>**Figure 7.1: LinSM State Machine (master node)**

21 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

<span id="page-21-0"></span>**Figure 7.2: LinSM State Machine (slave node)**

22 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

<span id="page-22-0"></span>**7.1.1 LINSM\_UNINIT**

any API is called.c*()*

<span id="page-22-1"></span>**7.1.2 LINSM\_INIT**

value).c*()*

master node.c*()*

<span id="page-22-2"></span>**7.1.3 LINSM\_NO\_COM**

event (LIN slave node).

LINSM\_INIT.c*()*

The uninit state is the first state that is active in the LinSM module.

**[SWS\_LinSM\_00022]** dThere shall be a state called LINSM\_UNINITc*()*

in no communication or full communication independent of each other.

**[SWS\_LinSM\_00024]** dThere shall be a state called LINSM\_INITc*()*

the LINSM\_INIT state, for all networks when LinSM\_Init is called.c*()*

has therefore additional requirement, see [8.3.1](#page-32-2)

state to the state LINSM\_INIT when LinSM\_Init is called.c*()*

**[SWS\_LinSM\_00161]** dThe state LINSM\_UNINIT shall be active at start-up, before

After the initialization is made the LinSM module will activate the init state. There are two sub-states in this state. One is the no communication state where no communication is made on the LIN bus, the other is full communication where all communication is made and, for LIN master nodes, schedule tables are active. Each network may be

**[SWS\_LinSM\_00025]** dThe LinSM state-machine shall transit from any state or sub-

**[SWS\_LinSM\_00152]** dThe LinSM state-machine shall transit from any state or substate to sub-state LINSM\_NO\_COM for all networks when LinSM\_Init is called.c*()*

**[SWS\_LinSM\_00043]** dWhen entering LINSM\_INIT the LinSM shall be put in an init state. Init state means that global variables, etc, shall be set to default value (reset

**[SWS\_LinSM\_00160]** dThe sub-state LINSM\_NO\_COM shall be active when entering

**[SWS\_LinSM\_00216]** dThe LinSM\_Init function shall set the schedule type NULL\_ SCHEDULE for each configured channel. This requirement is only applicable for LIN

To make the LinSM independent from the LinIf module the LinSM module should not call the LinIf module in when the LinSM module is in the init function. The LinSM\_Init

The no communication state is active after initialization and when the ComM module requests no communication (LIN master node) or when the LinIf indicates a bus sleep

**[SWS\_LinSM\_00026]** dThere shall be a sub-state called LINSM\_NO\_COM in the state

23 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

**[SWS\_LinSM\_00027]** dWhen entering LINSM\_NO\_COM the LinSM module shall notify (with the exception [SWS\_LinSM\_00166]) ComM of the state change by calling the ComM\_BusSM\_ModeIndication with the parameter COMM\_NO\_COMMUNICATION

**[SWS\_LinSM\_00193]** dWhen entering LINSM\_NO\_COM the LinSM module shall notify (with the exception [SWS\_LinSM\_00166]) BswM of the state change by calling the BswM\_LinSM\_CurrentState with the parameter LINSM\_NO\_COM for the specific net-

There is one exception to the above two requirements. The rationale is that the ComM

**[SWS\_LinSM\_00166]** dThe LinSM module shall not notify the state change to LINSM\_ NO\_COM when the LinSM is executing the LinSM\_Init function, i.e. the LinSM\_Init function shall neither call ComM\_BusSM\_ModeIndication nor BswM\_LinSM\_Current

**[SWS\_LinSM\_00028]** dWhen LINSM\_NO\_COM is active, the LinSM module shall not command the LinIf module to communicate for the selected network, i.e. bus shall be

Note: Upon entering or exiting the LINSM\_NO\_COM state the LinSM module will not set the hardware interface or µ-controller into a new power mode. This is not in the

**[SWS\_LinSM\_00203]** dWhen entering LINSM\_NO\_COM the transceiver shall be set to STANDBY if LinSMTransceiverPassiveMode is true and SLEEP otherwise by using the LinIf\_SetTrcvMode. This requirement is applicable only when LinSMTransceiver

**[SWS\_LinSM\_00204]** dThe LinIf\_SetTrcvMode shall not be called from the function

Note: There is no need to set the mode in the LinSM init function since the Transceiver will set the mode in its init function. The mode is selected in the Transceiver configura-

The LINSM\_FULL\_COM is the only state where communication on the LIN bus is allowed. Each network can be in LINSM\_FULL\_COM independent of each other. All of

**[SWS\_LinSM\_00032]** dThere shall be a sub-state called LINSM\_FULL\_COM for each

24 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

may not be initialized when executing the LinSM\_Init function.

for the specific network.c*()*

work.c*()*

State.c*()*

silent.

LinSM\_Init.

tion.c*()*

scope of the LinSMc*()*

<span id="page-23-0"></span>**7.1.4 LINSM\_FULL\_COM**

network in the state LINSM\_INIT.c*()*

PassiveMode is configured for the channel.c*()*

the following requirements are applicable for each network.

**[SWS\_LinSM\_00033]** dWhen entering LINSM\_FULL\_COM the ComM shall be notified of the state change by calling the ComM\_BusSM\_ModeIndication with the parameter

**[SWS\_LinSM\_00192]** dWhen entering LINSM\_FULL\_COM the BswM shall be notified of the state change by calling the BswM\_LinSM\_CurrentState with the parameter

**[SWS\_LinSM\_00205]** dWhen entering LINSM\_FULL\_COM the transceiver shall be set to active by using the LinIf\_SetTrcvMode. This requirement is applicable only when Lin

**[SWS\_LinSM\_00301]** dWhen entering LINSM\_FULL\_COM, the sub-state LINSM\_

In a master node, when the ComM module requests the no communication mode, the

In a slave node, the LIN Interface indicates the bus sleep event to LinSM, either caused by reception of a goto-sleep command or by detection of a bus idle condition. If the ComM module has requested the no communication mode before, the bus sleep event is forwarded to ComM. Otherwise if the full communication mode requested by Com M module is active, the bus sleep event is not forwarded to ComM, but the wakeup

In all cases, the entering of the no communication mode is notified to BswM and Com

**[SWS\_LinSM\_00035]** dThe LinSM module may only call LinIf\_GotoSleep API in Lin If when the state LINSM\_FULL\_COM and the sub-state LINSM\_RUN\_COMMUNICA-

**[SWS\_LinSM\_00046]** dWhen LinSM\_GotoSleepConfirmation is called, and the current state/substate is LINSM\_FULL\_COM/LINSM\_GOTOSLEEP, the LinSM shall set the state to LINSM\_NO\_COM, regardless of the "success" parameter. In any other

**[SWS\_LinSM\_00302]** dIf the LinIf\_GotoSleep returns E\_OK the LinSM sets the sub-

25 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

COMM\_FULL\_COMMUNICATION for the specified network.c*()*

SMTransceiverPassiveMode is configured for the channel.c*()*

The goto-sleep sequence differs between master and slave nodes.

LinSM will request the goto-sleep command to be sent on the LIN bus.

process is restarted by LinSM after the goto-sleep sequence is completed.

M. The callback will always be made, even if there was a problem.

state, the LinSM\_GotoSleepConfirmation shall be ignored.c*()*

<span id="page-24-1"></span>**7.1.5.1 Goto sleep specific for master node**

This chapter is only applicable for LIN master nodes.

LINSM\_FULL\_COM for the specified network.c*()*

RUN\_COMMUNICATION will be entered.c*()*

<span id="page-24-0"></span>**7.1.5 Goto sleep**

TION is active.c*()*

state LINSM\_GOTOSLEEP.c*()*

**[SWS\_LinSM\_10208]** dIf the state is LINSM\_FULL\_COM, the ComM requests COMM\_NO\_COMMUNICATION; the LinSM shall call LinIf\_GotoSleep to transmit a

**[SWS\_LinSM\_10209]** dIn all other cases from [SWS\_LinSM\_10208] the LinIf\_Goto

**[SWS\_LinSM\_00036]** dIf the ComM module calls LinSM\_RequestComMode requesting COMM\_NO\_COMMUNICATION the LinSM module shall directly call (and not wait for next main function call) the LinIf module function LinIf\_GotoSleep on the specified

**[SWS\_LinSM\_00177]** dIf the LinIf\_GotoSleep returns E\_NOT\_OK the LinSM\_Request

If the LinSM module returns LinSM\_RequestComMode with E\_NOT\_OK, the same state shall be set (so that a ComM\_BusSM\_ModeIndication and BswM\_LinSM\_Current

**[SWS\_LinSM\_00230]** dIf the state is LINSM\_FULL\_COM, the ComM requests COMM\_NO\_COMMUNICATION; the LinSM shall store the requested communication

**[SWS\_LinSM\_00231]** dWhen LinSM\_GotoSleepIndication is called, and the current state is LINSM\_FULL\_COM, the LinSM shall directly call LinIf\_GotoSleep (and not wait for next main function call) to enter sleep mode on the requested network.c*()*

**[SWS\_LinSM\_00232]** dIn all other cases from SWS\_LinSM\_00231 the LinIf\_Goto

<span id="page-25-0"></span>**[SWS\_LinSM\_00233]** dWhen the current state is LINSM\_FULL\_COM, and the requested communication mode by ComM module is COMM\_NO\_COMMUNICATION, LinIf shall call LinIf\_GotoSleep and afterwards notifiy ComM of the bus sleep event by

**[SWS\_LinSM\_00234]** dIn the case of [SWS\_LinSM\_00046] and the requested communication mode by ComM module is COMM\_FULL\_COMMUNICATION, the LinSM

26 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

calling ComM\_BusSM\_BusSleepMode for the specified network.c*()*

goto sleep command on the requested network.c*()*

Sleep shall not be called.c*()*

ComMode shall return E\_NOT\_OK.

<span id="page-25-1"></span>**7.1.5.2 Goto sleep specific for slave node**

This chapter is only applicable for LIN slave nodes.

mode and return E\_OK without further action.c*()*

network.c*()*

State are called).c*()*

Sleep shall not be called.c*()*

shall restart the wakeup up process.c*()*

<span id="page-25-2"></span>**7.1.6 Changing schedule table (Master only)**

This chapter is only applicable for LIN master nodes.

**[SWS\_LinSM\_00079]** dIf the function LinSM\_ScheduleRequest is called, the LinSM module shall forward (and not wait for the next main function call) the request to the

**[SWS\_LinSM\_00168]** dWhen the LinSM called LinIf\_ScheduleRequest from a call to

**[SWS\_LinSM\_00213]** dIf LinIf\_ScheduleRequest returns with E\_NOT\_OK the LinSM module shall call BswM\_LinSM\_CurrentSchedule with the old schedule table in the

**[SWS\_LinSM\_00206]** dWhen the LinSM module gets the confirmation of setting a schedule table from the LinIf module the BswM\_LinSM\_CurrentSchedule shall be

**[SWS\_LinSM\_00214]** dIf timer has elapsed, the LinSM module shall call BswM\_Lin

Be aware of that the LinIf will switch to a NULL schedule when entering sleep, then it

**[SWS\_LinSM\_00207]** dIf the LinIf confirms a schedule switch without a preceding call to request new schedule table the BswM\_LinSM\_CurrentSchedule shall be calledc*()*

A LIN network will be woken up if ComM module requests a wake up through the LinSM\_RequestComMode call or if a LIN node transmits the wakeup signal on the network. The wakeup by cluster is not handled by the LinSM module, it is handled by the EcuM module and will lead to that the ComM requests the network. In both cases the ComM will request full communication to the LinSM module for the specific

In case the LinIf is already awake (because of a LIN node waking up the bus) the LinIf

**[SWS\_LinSM\_00047]** dIf the ComM requests COMM\_FULL\_COMMUNICATION the LinSM shall call LinIf\_Wakeup directly (and not wait for next main function call) to transmit a wake up signal on the requested network, except in the case of SWS\_Lin

**[SWS\_LinSM\_00178]** dIn all other cases from [SWS\_LinSM\_00047] the LinSM mod-

**[SWS\_LinSM\_00049]** dWhen the LinIf notifies that the WakeUp is successfully sent

**[SWS\_LinSM\_00202]** dIn all other cases from [SWS\_LinSM\_00049] the state shall be set same state as previous to the request (so that a mode indication callback is made

27 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

(success = true), the state shall be set to LINSM\_FULL\_COM.c*()*

LinIf module using the function call LinIf\_ScheduleRequest.c*()*

SM\_CurrentSchedule with unchanged schedule table.

next main function call.c*()*

<span id="page-26-0"></span>**7.1.7 Wake up process**

will just ignore the wakeup call.

ule shall not call LinIf\_Wakeup.c*()*

to BswM and ComM).c*()*

network.

SM\_00237.c*()*

called, if not timer has elapsed.c*()*

may make a schedule switch callback.c*()*

LinSM\_ScheduleRequest, it shall forward the return value to its caller.c*()*

**[SWS\_LinSM\_00176]** dIf the LinIf\_Wakeup returns E\_NOT\_OK the LinSM\_Request

After calling LinIf\_GotoSleep, LinIf\_Wakeup or LinIf\_ScheduleRequest the LinSM module is waiting for the LinIf module to confirm the transmission of the goto sleep command, the wake up on the bus or schedule is changed. There is a possibility that the confirmation is not received, and therefore the LinSM module will wait forever. The only cause for this situation is problem in the software, i.e. no bus event or similar can

After calling LinIf\_GotoSleep or LinIf\_Wakeup, the LinSM module is waiting for the Lin If module to confirm the transition into sleep mode or the transmission of the wake up on the bus. There is a possibility that the confirmation is not received, and therefore

The only cause for a missing sleep mode confirmation is problem in the software, i.e.

The cause for a missing wakeup confirmation could be a problem in software, but also a bus failure or a problem in the master node. A slave node confirms a bus wakeup not after wakeup transmission like a master node, but with reception of the first LIN header from the master node. A LIN slave node shall repeat the wakeup frame transmission up to three times if the communication does not start. After three (failing) wakeup requests

**[SWS\_LinSM\_00175]** dThere shall be request timers for each network. One network

**[SWS\_LinSM\_00162]** dThe handling (countdown and expiration) of the all request timers used by the LinSM module shall be made done in the LinSM\_MainFunction.c*()*

**[SWS\_LinSM\_00159]** dAll request timers shall have a time that is a divisible by the Lin

**[SWS\_LinSM\_00100]** dBefore the LinSM calls the LinIf\_GotoSleep, LinIf\_Wakeup or

**[SWS\_LinSM\_00101]** dWhen a timer expires, i.e. greater than the configuration pa-

**[SWS\_LinSM\_00154]** dIf the LinIf module calls the confirmation callback before the

28 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

timeout occurs, the active timer shall stop, so that the timeout will not occur.c*()*

the node shall wait a minimum time before restarting the wake up process.

SM\_MainFunction (i.e. LinSM\_MainFunction period \* m; m integer >0)c*()*

LinIf\_ScheduleRequest is called, the LinSM module shall start a timer.c*()*

rameter LinSMConfirmationTimeout, a timeout occurs.c*()*

ComMode shall return E\_NOT\_OK directly with no further actionc*()*

<span id="page-27-0"></span>**7.1.8 Timeout of requests**

cause this situation.

Applicable for LIN master node:

Applicable for LIN slave node:

the LinSM module will wait forever.

no bus event or similar can cause this situation.

shall be independent of another network.c*()*

**[SWS\_LinSM\_00102]** dWhen a timeout occurs, the error code LINSM\_E\_CONFIRMA-

**[SWS\_LinSM\_00170]** dIf request timer elapses (i.e. module LinIf is not notifying within the timeout) and the maximum number of retries have been reached, in the case of a LinIf\_Wakeup request, the LinSM module shall notify ComM module with same state.c

**[SWS\_LinSM\_00215]** dIf request timer elapses (i.e. module LinIf is not notifying within the timeout) ) and the maximum number of retries have been reached, in the case of a LinIf\_Wakeup request, the LinSM module shall notify BswM module with same state.c

Making the timeout optional enhances implementation size, if the timeout is not re-

**[SWS\_LinSM\_00103]** dIf the configuration parameter LinSMConfirmationTimeout is set to zero the timer is not used, and hence a timeout cannot occur. This means that requirements [SWS\_LinSM\_00102], [SWS\_LinSM\_00170] and [SWS\_LinSM\_00215]

**[SWS\_LinSM\_00172]** dIf LinIf module calls the confirmation callback after the timer has elapsed, no further notification shall be made to the ComM modules, i.e. the

**[SWS\_LinSM\_00304]** dIf request timout has occurred for LinIf\_Wakeup and the maximum retries (LinSMModeRequestRepetitionMax) have not been reached, the LinIf\_

**[SWS\_LinSM\_00307]** dThe timer elapses for LinIf\_Wakeup only, in the sense of [SWS\_LinSM\_00170] and [SWS\_LinSM\_00215], if the maximum number of retries (Lin

**[SWS\_LinSM\_00235]** dIn case of SWS\_LinSM\_00307, the LinSM shall start the silence-after-wakeup timer with value given by configuration parameter LinSMSilence

**[SWS\_LinSM\_00236]** dIf the silence-after-wakeup timout has occurred, and the requested communication mode by ComM module is COMM\_FULL\_COMMUNICATION,

**[SWS\_LinSM\_00237]** dIf the silence-after-wakeup timer is running and the ComM requests COMM\_FULL\_COMMUNICATION, the LinSM shall delay the call of Lin If\_Wakeup until the silence-after-wakeup timer has timed out. (see also SWS\_Lin

29 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

TION\_TIMEOUT shall be reported to the DET module.c*()*

*()*

*()*

quired:

will not happen.c*()*

confirmation is ignored.c*()*

AfterWakeupTimeout.c*()*

SM\_00047)c*()*

Wakeup request will be sent again.c*()*

SMModeRequestRepetitionMax) has been reached.c*()*

<span id="page-28-0"></span>**7.1.8.1 Wakeup repetition for slave nodes**

the LinSM shall restart the wakeup process.c*()*

This chapter is only applicable for LIN slave nodes.

<span id="page-29-0"></span>**7.2 Handling multiple networks and drivers**

maps to, this will be handled by the LinIf.

may be used directly to the LinIf module APIs.

module directly.

SM configuration.

BSW modules.

<span id="page-29-1"></span>**7.2.1 Multiple networks**

required as a parameter).c*()*

<span id="page-29-2"></span>**7.3 Error Classification**

the respective subsections below.

Usually only one LIN driver module (supporting multiple networks) is needed in an ECU to handle all LIN networks. However, rarely, some hardware configurations the ECU contain different LIN hardware (e.g. an advanced LIN controller and a UART). In such case, more than one different LIN drivers are required. This will not affect the Lin SM module since the LIN driver only interfaces the LinIf module and not the LIN driver

The LinSM will only handle networks, and is not concerned to which driver the network

Each network has a unique network index (LinSMComMNetworkHandleRef) in the Lin

The configuration parameter LinSMComMNetworkHandleRef is referencing the ComM module configuration directly. This means that no mapping between networks has to be made in the LinSM module when interfacing to the LinIf module. The network index

**[SWS\_LinSM\_00164]** dThe LinSM module shall use the same NetworkHandle value, received through an API, when interfacing to the LinIf module (when LIN network is

Section "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

30 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

LINSM\_E\_NONEXISTENT\_NETWORK 0x20

<span id="page-30-0"></span>**7.3.1 Development Errors**

Referenced network does not exist (identification

*Type of error Related error code Error value* API called without initialization of LinSM LINSM\_E\_UNINIT 0x00

*Type of error Related error code Error value* Timeout of the callbacks from LinIf LINSM\_E\_CONFIRMATION\_TIMEOUT 0x00

31 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

API service called with wrong parameter LINSM\_E\_PARAMETER 0x30 API service called with invalid pointer LINSM\_E\_PARAM\_POINTER 0x40 Init function failed LINSM\_E\_INIT\_FAILED 0x50

**[SWS\_LinSM\_00053]** d

<span id="page-30-1"></span>**7.3.2 Runtime Errors**

**[SWS\_LinSM\_00224]** d

<span id="page-30-2"></span>**7.3.3 Transient Faults**

There are no transient faults.

<span id="page-30-3"></span>**7.3.4 Production Errors**

There are no production errors.

<span id="page-30-4"></span>**7.3.5 Extended Production Errors**

There are no extended production errors.

is out of range)

c*()*

c*()*

<span id="page-31-0"></span>**8 API specification**

Following types are used by the LinSM module:

*Module Header File Imported Type* ComM Rte\_ComM\_Type.h ComM\_ModeType ComStack\_Types ComStack\_Types.h NetworkHandleType LinIf LinIf.h LinIf\_SchHandleType LinTrcv Lin\_GeneralTypes.h LinTrcv\_TrcvModeType Std Std\_Types.h Std\_ReturnType

Following types are defined by the LinSM module:

*Description* Type used to report the current mode to the BswM

In this chapter all types included from the following modules are listed. The standard AUTOSAR types are defined in the AUTOSAR Specification of Standard Types docu-

Std\_Types.h Std\_VersionInfoType

*Range* LINSM\_FULL\_COM 0x01 Full communication

LINSM\_NO\_COM 0x02 No communication

32 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

<span id="page-31-1"></span>**8.1 Imported types**

<span id="page-31-2"></span>**8.1.1 Standard types**

**[SWS\_LinSM\_00219]** d

<span id="page-31-3"></span>**8.2 Type definitions**

<span id="page-31-4"></span>**8.2.1 LinSM\_ModeType**

*Name* LinSM\_ModeType

**[SWS\_LinSM\_00220]** d

*Kind* Type *Derived from* uint8

*Available via* LinSM.h

ment [\[12\]](#page-10-14).

c*()*

c*()*

<span id="page-32-0"></span>**8.2.2 LinSM\_ConfigType**

*Name* LinSM\_ConfigType

<span id="page-32-5"></span>implementation specific *Type* –

*Comment* – *Description* Data structure type for the post-build configuration parameters.

This is a list of API calls provided for upper layer modules.

[const LinSM\\_ConfigType\\*](#page-32-5) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to the LinSM post-build configuration data.

called from the LinSM\_Init function. Other modules may not be initialized.c*()*

The service LinSM\_ScheduleRequest is only applicable for LIN master node.

**[SWS\_LinSM\_00151]** dNo other LinSM API or other module's (e.g. LinIf) API shall be

33 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

**[SWS\_LinSM\_00221]** d

*Kind* Structure

*Available via* LinSM.h

<span id="page-32-1"></span>**8.3 LinSM API**

<span id="page-32-2"></span>**8.3.1 LinSM\_Init**

<span id="page-32-4"></span>**[SWS\_LinSM\_00155]** d

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LinSM.h

<span id="page-32-3"></span>**8.3.2 LinSM\_ScheduleRequest**

*Service Name* LinSM\_Init

*Sync/Async* Synchronous *Reentrancy* Non reentrant

*Syntax* void LinSM\_Init (

)

*Description* This function initializes the LinSM.

c*[\(SRS\\_BSW\\_00101,](#page-16-2) [SRS\\_BSW\\_00358,](#page-17-1) [SRS\\_BSW\\_00414\)](#page-17-2)*

*Elements*

c*()*

E\_NOT\_OK - Not possible to perform the request, e.g. not

<span id="page-33-0"></span>**[SWS\_LinSM\_00113]** d

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Available via* LinSM.h

directly with E\_NOT\_OK.c*()*

parameters LinSMNodeType.c*()*

NOT\_OK.c*()*

c*[\(SRS\\_BSW\\_00369\)](#page-17-3)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Service Name* LinSM\_ScheduleRequest

)

*Syntax* Std\_ReturnType LinSM\_ScheduleRequest (

NetworkHandleType network,

*Parameters (in)* network Identification of the LIN channel

LinIf\_SchHandleType ScheduleTableIdx

ScheduleTableIdx Index of the scheduled table

initialized.

**[SWS\_LinSM\_00114]** dIf LinSMDevErrorDetect is enabled: If the network parameter has an invalid value then the error-code LINSM\_E\_NONEXISTENT\_NETWORK shall

**[SWS\_LinSM\_00115]** dIf LinSMDevErrorDetect is enabled: If the schedule parameter has an invalid value, then the error-code LINSM\_E\_PARAMETER shall be reported to

<span id="page-33-1"></span>**[SWS\_LinSM\_00116]** dIf LinSMDevErrorDetect is enabled: If the state LINSM\_UNINIT is active then the error-code LINSM\_E\_UNINIT shall be reported to the DET module

**[SWS\_LinSM\_00163]** dIf the function LinSM\_ScheduleRequest is called and another request is in process on the same network, the LinSM\_ScheduleRequest shall return

**[SWS\_LinSM\_10211]** dIf the function LinSM\_ScheduleRequest is called and the state is not LINSM\_FULL\_COM, the LinSM\_ScheduleRequest shall return directly with E\_

**[SWS\_LinSM\_00241]** dThe function LinSM\_ScheduleRequest is only available if the LinSM module is configured as LIN master node on at least one channel. In a pure LIN slave configuration, this function is not available. This depends on the configuration

34 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

*Return value* Std\_ReturnType E\_OK - Schedule table request has been accepted.

*Description* The upper layer requests a schedule table to be changed on one LIN network.

be reported to the DET module and E\_NOT\_OK shall be returned.c*()*

the DET module and E\_NOT\_OK shall be returned.c*()*

and E\_NOT\_OK shall be returned.c*[\(SRS\\_BSW\\_00406\)](#page-17-4)*

<span id="page-34-0"></span>**8.3.3 LinSM\_GetVersionInfo**

*Service Name* LinSM\_GetVersionInfo

<span id="page-34-1"></span>**8.3.4 LinSM\_GetCurrentComMode**

*Service Name* LinSM\_GetCurrentComMode

)

*Return value* Std\_ReturnType E\_OK - Ok

*Description* Function to query the current communication mode.

*Syntax* Std\_ReturnType LinSM\_GetCurrentComMode (

*Parameters (in)* network Identification of the LIN channel

be reported to the DET module and E\_NOT\_OK shall be returned.c*()*

*Syntax* void LinSM\_GetVersionInfo (

)

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

**[SWS\_LinSM\_00119]** dIf LinSMDevErrorDetect is enabled: If the versioninfo pointer parameter is invalid (e.g. NULL), the error-code LINSM\_E\_PARAM\_POINTER shall

*Parameters (out)* mode Returns the active mode, see ComM\_ModeType for descriptions of the modes

initialized.

**[SWS\_LinSM\_00123]** dIf LinSMDevErrorDetect is enabled: If the network parameter has an invalid value, then the error-code LINSM\_E\_NONEXISTENT\_NETWORK shall

35 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

E\_NOT\_OK - Not possible to perform the request, e.g. not

be reported to the DET module and E\_NOT\_OK shall be returned.c*()*

NetworkHandleType network, ComM\_ModeType\* mode

<span id="page-34-3"></span>**[SWS\_LinSM\_00117]** d

*Service ID [hex]* 0x02

*Return value* None *Description* – *Available via* LinSM.h

c*[\(SRS\\_BSW\\_00407\)](#page-17-5)*

<span id="page-34-2"></span>**[SWS\_LinSM\_00122]** d

*Service ID [hex]* 0x11

*Parameters (inout)* None

*Available via* LinSM.h

c*[\(SRS\\_BSW\\_00369\)](#page-17-3)*

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

**[SWS\_LinSM\_00124]** dIf LinSMDevErrorDetect is enabled: If the mode pointer parameter is invalid (e.g. NULL), then the error-code LINSM\_E\_PARAM\_POINTER shall be

<span id="page-35-2"></span>**[SWS\_LinSM\_00125]** dIf LinSMDevErrorDetect is enabled: If the state LINSM\_UNINIT is active, then the error-code LINSM\_E\_UNINIT shall be reported to the DET module

**[SWS\_LinSM\_00180]** dIf active state is LINSM\_NO\_COM the state COMM\_NO\_

**[SWS\_LinSM\_00181]** dIf active state is LINSM\_FULL\_COM the state COMM\_FULL\_

**[SWS\_LinSM\_00182]** dIf active state is LINSM\_UNINIT the state COMM\_NO\_COM-MUNICATION shall be returned. This is also captured above when the DET is enabled.

Note that COMM\_SILENT\_COMMUNICATION is not used by the LinSM module.

reported to the DET module and E\_NOT\_OK shall be returned.c*()*

and E\_NOT\_OK shall be returnedc*[\(SRS\\_BSW\\_00406\)](#page-17-4)*

COMMUNICATION shall be returned.c*()*

COMMUNICATION shall be returned.c*()*

<span id="page-35-0"></span>**8.3.5 LinSM\_RequestComMode**

*Service Name* LinSM\_RequestComMode

)

*Syntax* Std\_ReturnType LinSM\_RequestComMode (

ComM\_ModeType mode

*Parameters (in)* network Identification of the LIN channel

*Return value* Std\_ReturnType E\_OK - Request accepted

*Description* Requesting of a communication mode.

is made.

NetworkHandleType network,

mode Request mode

be reported to the DET module and E\_NOT\_OK shall be returned.c*()*

initialized.

**[SWS\_LinSM\_00127]** dIf LinSMDevErrorDetect is enabled: If the network parameter has an invalid value, then the error-code LINSM\_E\_NONEXISTENT\_NETWORK shall

36 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

E\_NOT\_OK - Not possible to perform the request, e.g. not

The mode switch will not be made instant. The LinSM will notify the caller when mode transition

This is to be defensive.c*()*

<span id="page-35-1"></span>**[SWS\_LinSM\_00126]** d

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* LinSM.h

c*[\(SRS\\_BSW\\_00369\)](#page-17-3)*

*Sync/Async* Asynchronous *Reentrancy* Reentrant

**[SWS\_LinSM\_00191]** dIf LinSMDevErrorDetect is enabled: If the mode parameter has an invalid value, then the error-code LINSM\_E\_PARAMETER shall be reported to the

<span id="page-36-3"></span>**[SWS\_LinSM\_00128]** dIf LinSMDevErrorDetect is enabled: If the state LINSM\_UNINIT is active, then the error-code LINSM\_E\_UNINIT shall be reported to the DET module

**[SWS\_LinSM\_00183]** dIf COMM\_SILENT\_COMMUNICATION is requested the func-

**[SWS\_LinSM\_00223]** dLinSM\_RequestComMode shall store the requested mode, if

The next activation of the LinSM\_MainFunction will then process this request when

Note, that the state machine definition in section refers to this stored request as req

This function is directly called by the Basic Software Scheduler module. The following

There is no dependency to other main functions. This main function may be executed without considering other main functions. But scheduling the different main functions

c*[\(SRS\\_BSW\\_00373\)](#page-17-6)* Design hint: The function LinSM\_MainFunction may be interrupted by other functions. It should be assured that the timers operated by this function are protected so that they behave correctly (e.g. by using critical sections if necessary).

37 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

DET module and E\_NOT\_OK shall be returned.c*()*

and E\_NOT\_OK shall be returned.c*[\(SRS\\_BSW\\_00406\)](#page-17-4)*

tion shall return E\_NOT\_OK directly without actionc*()*

This chapter lists the functions that are called with a fixed period.

function has no return value, no parameter and is non-reentrant.

*Description* Periodic function that runs the timers of different request timeouts

intelligent will minimize execution time and jitter.

*Syntax* void LinSM\_MainFunction ( void )

the return value is E\_OK.

ComMode.c*()*

processing the state machine.

<span id="page-36-0"></span>**8.4 Scheduled functions**

<span id="page-36-1"></span>**8.4.1 LinSM\_MainFunction**

<span id="page-36-2"></span>**[SWS\_LinSM\_00156]** d

*Service ID [hex]* 0x30

*Available via* SchM\_LinSm.h

*Service Name* LinSM\_MainFunction

**[SWS\_LinSM\_00157]** dThe LinSM\_MainFunction shall handle the timers that are attached to the functions LinIf\_GotoSleep, LinIf\_Wakeup or LinIf\_ScheduleRequest (see

The callback LinSM\_ScheduleRequestConfirmation is only applicable for LIN master

paragraph)c*()*

node.

c*()*

<span id="page-37-1"></span>**8.5 LinSM callbacks**

<span id="page-37-0"></span>**[SWS\_LinSM\_00129]** d

*Service ID [hex]* 0x20

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LinSM.h

*[\(SRS\\_BSW\\_00406\)](#page-17-4)*

be reported to the DET module.c*()*

<span id="page-37-3"></span>**8.5.2 LinSM\_GotoSleepIndication**

on the configuration parameters LinSMNodeType.c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-37-2"></span>**8.5.1 LinSM\_ScheduleRequestConfirmation**

*Service Name* LinSM\_ScheduleRequestConfirmation

)

*Syntax* void LinSM\_ScheduleRequestConfirmation (

*Parameters (in)* network Identification of the LIN channel

NetworkHandleType network,

LinIf\_SchHandleType ScheduleTableIdx

ScheduleTableIdx Index of the scheduled table

*Description* The LinIf module will call this callback when the new requested schedule table is active.

**[SWS\_LinSM\_00130]** dIf LinSMDevErrorDetect is enabled: If the network parameter has an invalid value, then the error-code LINSM\_E\_NONEXISTENT\_NETWORK shall

<span id="page-37-4"></span>**[SWS\_LinSM\_00131]** dIf LinSMDevErrorDetect is enabled: If the state LINSM\_UNINIT is active, then the error-code LINSM\_E\_UNINIT shall be reported to DET module.c

**[SWS\_LinSM\_00242]** dThe callback function LinSM\_ScheduleRequestConfirmation is only available if the LinSM module is configured as LIN master node on at least one channel. In a pure LIN slave configuration, this function is not available. This depends

The callback LinSM\_GotoSleepIndication is only applicable for LIN slave node.

38 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

**[SWS\_LinSM\_91000]** d

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LinSM.h

be reported to the DET module.c*()*

configuration parameters LinSMNodeType.c*()*

<span id="page-38-0"></span>**8.5.3 LinSM\_GotoSleepConfirmation**

*Service Name* LinSM\_GotoSleepConfirmation

)

*Syntax* void LinSM\_GotoSleepConfirmation (

boolean success

*Parameters (in)* network Identification of the LIN channel

NetworkHandleType network,

**[SWS\_LinSM\_00135]** d

*Service ID [hex]* 0x22

*Parameters (inout)* None *Parameters (out)* None

*Sync/Async* Synchronous *Reentrancy* Reentrant

c*()*

*Sync/Async* Synchronous

*Service Name* LinSM\_GotoSleepIndication

)

*Reentrancy* Reentrant for different Channels

*Syntax* void LinSM\_GotoSleepIndication (

NetworkHandleType Channel

*Description* The LinIf will call this callback when the go to sleep command is received on the network or a

**[SWS\_LinSM\_00239]** dIf LinSMDevErrorDetect is enabled: If the network parameter has an invalid value, then the error-code LINSM\_E\_NONEXISTENT\_NETWORK shall

**[SWS\_LinSM\_00240]** dIf LinSMDevErrorDetect is enabled: If the state LINSM\_UNINIT is active, then the error-code LINSM\_E\_UNINIT shall be reported to DET module.c*()*

**[SWS\_LinSM\_00243]** dThe callback function LinSM\_GotoSleepIndication is only available if the LinSM module is configured as LIN slave node on at least one channel. In a pure LIN master configuration, this function is not available. This depends on the

success True if goto sleep was successfully sent, false otherwise

5

39 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

*Parameters (in)* Channel Identification of the LIN channel

Only applicable for LIN slave nodes.

bus idle timeout occurs.

4

*Description* The LinIf will call this callback when the go to sleep command is sent successfully or not sent

**[SWS\_LinSM\_00136]** dIf LinSMDevErrorDetect is enabled: If the network parameter has an invalid value, then the error-code LINSM\_E\_NONEXISTENT\_NETWORK shall

<span id="page-39-2"></span>**[SWS\_LinSM\_00137]** dIf LinSMDevErrorDetect is enabled: If the state LINSM\_UNINIT is active, then the error-code LINSM\_E\_UNINIT shall be reported to the DET module.c

success True if wakeup was successfully sent, false otherwise

*Description* The LinIf will call this callback when the wake up signal command is sent not successfully/

**[SWS\_LinSM\_00133]** dIf LinSMDevErrorDetect is enabled: If the network parameter has an invalid value, then the error-code LINSM\_E\_NONEXISTENT\_NETWORK shall

<span id="page-39-1"></span>**[SWS\_LinSM\_00134]** dIf LinSMDevErrorDetect is enabled: If the state LINSM\_UNINIT is active, then the error-code LINSM\_E\_UNINIT shall be reported to the DET module.c

40 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

successfully on the network.

*Return value* None

*Available via* LinSM.h

*[\(SRS\\_BSW\\_00406\)](#page-17-4)*

**[SWS\_LinSM\_00132]** d

*Service ID [hex]* 0x21

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LinSM.h

*[\(SRS\\_BSW\\_00406\)](#page-17-4)*

be reported to the DET module.c*()*

c*()*

*Sync/Async* Synchronous *Reentrancy* Reentrant

be reported to the DET module.c*()*

<span id="page-39-0"></span>**8.5.4 LinSM\_WakeupConfirmation**

*Service Name* LinSM\_WakeupConfirmation

)

*Syntax* void LinSM\_WakeupConfirmation (

boolean success

*Parameters (in)* network Identification of the LIN channel

successfully on the network.

NetworkHandleType network,

c*()*

active schedule table for a specific LIN channel.

Only applicable for ComM channels with ComMNm Variant set to SLAVE\_ACTIVE or SLAVE\_PASSIVE. E.g. LIN slaves (ComMNMVariant = SLAVE\_ ACTIVE) or Ethernet channels with OA TC10 compliant Ethernet hardware which act as passive communication slave (ComMNMVariant = SLAVE\_ PASSIVE and EthTrcvActAsSlavePassiveEnabled

corresponding Bus State Manager. ComM shall propagate the indicated state to the users with

been configured then this callout shall be called.

means of the RTE and BswM.

Only used for LIN master nodes.

that the actual bus mode is Bus-Sleep.

set to TRUE)

selected channel.

<span id="page-40-0"></span>**8.6 Mandatory Interfaces**

**[SWS\_LinSM\_00229]** d

c*()*

c*()*

of the module.

**[SWS\_LinSM\_00138]** d

<span id="page-40-1"></span>**8.7 Optional Interfaces**

<span id="page-40-2"></span>**8.8 Configurable Interfaces**

No configurable interfaces.

This chapter defines all interfaces that are required to fulfill the core functionality.

BswM\_LinSM\_CurrentSchedule BswM\_LinSM.h Function called by LinSM to indicate the currently

ComM\_BusSM\_ModeIndication ComM.h Indication of the actual bus mode by the

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

LinIf\_GotoSleep LinIf.h Initiates a transition into the Sleep Mode on the

This chapter defines all interfaces, which are required to fulfill an optional functionality

Det\_ReportError Det.h Service to report development errors.

LinIf\_SetTrcvMode LinIf.h Set the given LIN transceiver to the given mode.

41 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

LinIf\_ScheduleRequest LinIf.h Requests a schedule table to be executed.

LinIf\_Wakeup LinIf.h Initiates the wake up process.

*API Function Header File Description*

BswM\_LinSM\_CurrentState BswM\_LinSM.h Function called by LinSM to indicate its current state. ComM\_BusSM\_BusSleepMode ComM.h Notification of the corresponding Bus State Manager

*API Function Header File Description*

<span id="page-41-0"></span>**9 Sequence diagrams**

<span id="page-41-1"></span>**9.1 Goto-sleep process**

This chapter is only applicable for LIN master nodes.

sleep command has been sent successfully on the bus.

UML diagram.

shown.

<span id="page-41-2"></span>**9.1.1 Master**

This chapter will show use-cases for LIN communication and API usage. As the communication is in real-time it is not easy to show the real-time behavior in the UML dynamic diagrams. It is advisable to read the corresponding descriptive text to each

To show the behavior of the modules in the different use-cases, there are local function calls made to show what is done and when to get information. It is not mandatory to use these local functions; they are here just to make the use-cases more understandable.

Note that all parameters and return types are left out to make the diagrams easier to read and understand. If needed for clarification the parameter value or return value are

This use-case shows the transition into the LINSM\_NO\_COM state when the goto-

42 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

**Figure 9.1: Goto-sleep command process (Master)**

This use-case shows the transition into the LINSM\_NO\_COM state when the gotosleep command has been received on the bus when no communication is requested.

43 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

<span id="page-42-0"></span>**9.1.2 Slave**

This chapter is only applicable for LIN slave nodes.

**Figure 9.2: - Goto-sleep-command process (Slave)**

The Figure [9.3](#page-44-1) shows the internal wakeup. A wakeup is requested from module above

44 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

<span id="page-43-0"></span>**9.2 Internal wake up**

the LinSM.

<span id="page-44-1"></span>**Figure 9.3: - Internal wake up**

Figure [9.4](#page-45-0) shows the use-cases of switching the schedule table when the LinSM ac-

45 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

<span id="page-44-0"></span>**9.3 Schedule switch (Master only)**

cepts the request.

This chapter is only applicable for LIN master nodes.

<span id="page-45-0"></span>**Figure 9.4: Schedule Table switch**

46 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

<span id="page-46-0"></span>**10 Configuration specification**

<span id="page-46-1"></span>**10.1 How to read this chapter**

<span id="page-46-2"></span>**10.2 Containers and configuration parameters**

sector may be reflashed after the ECU is placed in the vehicle.

Development Error Detection is enabled.c*[\(SRS\\_BSW\\_00167\)](#page-16-3)*

of the parameters describe Chapters [7](#page-19-0) and Chapter [8.](#page-31-0)

tainers.

module.

SM.

SWS\_BSWGeneral.

<span id="page-46-3"></span>**10.2.1 Configuration Tool**

<span id="page-46-4"></span>**10.3 LinSM\_Configuration**

The paragraph defines the LinSM configuration.

In general, this chapter defines configuration parameters and their clustering into con-

The chapter [10.3](#page-46-4) specifies the structure (containers) and the parameters of the LinSM

For details refer to the chapter 10.1 "Introduction to configuration specification" in

he following chapters summarize all configuration parameters. The detailed meanings

Example: The LinSM\_Configuration is placed in a specific Flash sector. This flash

A configuration tool will create a configuration structure that is understood by the Lin

<span id="page-46-5"></span>**[SWS\_LinSM\_00073]** dThe LinSM module shall not make any consistency check of the configuration in run-time in production software. It may, however, be done if the

47 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

<span id="page-47-0"></span>**10.3.1 LinSM**

**Included Containers**

<span id="page-47-1"></span>**10.3.2 LinSMConfigSet**

**Configuration Parameters**

**Parent Container** [LinSM](#page-47-3)

**SWS Item [ECUC\_LinSM\_00207] Container Name** LinSMConfigSet

**SWS Item [ECUC\_LinSM\_00208]**

**Type** EcucIntegerParamDef

**Parent Container** [LinSMConfigSet](#page-47-2)

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parameter Name** LinSMModeRequestRepetitionMax

**Container Name Multiplicity Scope / Dependency**

**SWS Item [ECUC\_LinSM\_00209]**

**Description** Configuration of the Lin State Manager module.

**Container Name Multiplicity Scope / Dependency**

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[LinSMConfigSet](#page-47-2) 1 This container contains the configuration parameters and sub

Manager module.

[LinSMGeneral](#page-50-1) 1 This container contains general parameters of LIN State

**Description** This container contains the configuration parameters and sub containers of the

**Description** Specifies the maximal amount of mode request repetitions without a respective mode

[LinSMChannel](#page-48-1) 1..\* Describes each LIN channel the LinSM is connected to.

48 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

the Det and tries to go back to no communication.

<span id="page-47-2"></span>AUTOSAR LinSm module.

<span id="page-47-3"></span>containers of the AUTOSAR LinSm module.

indication from the LinIf module until the LinSM module reports a Development Error to

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

**Module Name** LinSM

**Post-Build Variant Support** true

VARIANT-POST-BUILD

<span id="page-48-0"></span>**10.3.3 LinSMChannel**

**Configuration Parameters**

**SWS Item [ECUC\_LinSM\_00142]**

**SWS Item [ECUC\_LinSM\_00144] Parameter Name** LinSMConfirmationTimeout

**Description** Describes each LIN channel the LinSM is connected to.

dependent).

**Description** Timeout in seconds for the goto sleep, wakeup and schedule request calls to LinIf. The

**Post-build time** –

SLAVE Slave node

**Link time** –

**Post-build time** –

**Description** Timeout in seconds after a failed wakeup sequence until a new wakeup process is

5

49 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

**Pre-compile time** X All Variants

<span id="page-48-1"></span>timeout must be longer than a goto-sleep command on the bus (i.e. it is bit rate

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Container Name** LinSMChannel **Parent Container** [LinSMConfigSet](#page-47-2)

**Parent Container** [LinSMChannel](#page-48-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [LinSMChannel](#page-48-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**SWS Item [ECUC\_LinSM\_00210]**

**Parameter Name** LinSMSilenceAfterWakeupTimeout

started.

**Value Configuration Class**

**SWS Item [ECUC\_LinSM\_00211] Parameter Name** LinSMNodeType **Parent Container** [LinSMChannel](#page-48-1)

**Type** EcucEnumerationParamDef

**Description** Specifies the LIN node type of this channel.

**Range** MASTER Master node

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

configuration. Moreover, the PDU groups are located in the COM configuration. Note that there are two references to PDU groups. The simple reason is that a PDU group is only allowed to contain one direction (TX or RX). Only applicable to LIN master nodes.

4

**Post-build time** –

**Description** Selects STANDBY (true) or SLEEP (false) transceiver mode when entering LINSM\_

**Post-build time** –

**Post-build time** –

**Description** Unique handle to identify one certain LIN network. Reference to one of the network

handles configured in the ComM.

**Post-build time** –

[LinSMSchedule](#page-51-1) 0..\* The schedule references to a schedule that is located in the LinIf

50 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

parameter LinSMNodeType.

NO\_COM.

**Value Configuration Class**

**Scope / Dependency** scope: local

**Parent Container** [LinSMChannel](#page-48-1)

**Scope / Dependency** scope: local

**Parent Container** [LinSMChannel](#page-48-1)

**Multiplicity** 1

**Value Configuration Class**

**Included Containers**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**SWS Item [ECUC\_LinSM\_00145]**

**Parameter Name** LinSMComMNetworkHandleRef

**Type** Symbolic name reference to ComMChannel

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 0..1

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Multiplicity Configuration Class**

**Value Configuration Class**

**SWS Item [ECUC\_LinSM\_00202] Parameter Name** LinSMTransceiverPassiveMode

**Type** EcucBooleanParamDef

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: This parameter is only applicable for LIN slave nodes, depending on

<span id="page-50-0"></span>**10.3.4 LinSMGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [LinSMGeneral](#page-50-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**SWS Item [ECUC\_LinSM\_00140] Parameter Name** LinSMVersionInfoApi **Parent Container** [LinSMGeneral](#page-50-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_LinSM\_00139]**

**SWS Item [ECUC\_LinSM\_00206] Parameter Name** LinSMDevErrorDetect **Parent Container** [LinSMGeneral](#page-50-1)

**Type** EcucBooleanParamDef

**SWS Item [ECUC\_LinSM\_00141] Parameter Name** LinSMMainProcessingPeriod

**Description** Fixed period that the MainFunction shall be called.

**Description** Switches the LinSM\_GetVersionInfo function ON or OFF.

**Description** This container contains general parameters of LIN State Manager module.

**Description** Switches the development error detection and notification on or off.

<span id="page-50-1"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

5

51 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

**Container Name** LinSMGeneral **Parent Container** [LinSM](#page-47-3)

4

**Description** The schedule references to a schedule that is located in the LinIf configuration.

**Description** This index parameter can be used by the BswM as a SymbolicNameReference target.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

**Description** Reference to a schedule table in the LinIf configuration

**Type** Symbolic name reference to LinIfScheduleTable

<span id="page-51-1"></span>Moreover, the PDU groups are located in the COM configuration. Note that there are two references to PDU groups. The simple reason is that a PDU group is only allowed

The LinSM just forwards the request from the BswM to LinIf. Note that the value of the

to contain one direction (TX or RX). Only applicable to LIN master nodes.

LinSMScheduleIndex shall be the same as the value from the LinIf.

**Pre-compile time** X All Variants

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

52 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

**Scope / Dependency** scope: local

**SWS Item [ECUC\_LinSM\_00146] Container Name** LinSMSchedule **Parent Container** [LinSMChannel](#page-48-1)

**SWS Item [ECUC\_LinSM\_00001] Parameter Name** LinSMScheduleIndex **Parent Container** [LinSMSchedule](#page-51-1)

**No Included Containers**

<span id="page-51-0"></span>**10.3.5 LinSMSchedule**

**Configuration Parameters**

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [LinSMSchedule](#page-51-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**SWS Item [ECUC\_LinSM\_00149] Parameter Name** LinSMScheduleIndexRef

<span id="page-52-0"></span>**10.4 Published Information**

For details refer to the chapter 10.3 "Published Information" in SWS\_BSWGeneral.

53 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager

<span id="page-53-1"></span>**A Not applicable requirements**

*[01590,](#page-18-5) [SRS\\_Lin\\_01560,](#page-18-6) [SRS\\_Lin\\_01577,](#page-18-7) [SRS\\_BSW\\_00438\)](#page-18-8)*

<span id="page-53-0"></span>**[SWS\_LinSM\_NA\_00211]** dThese requirements are not applicable to this specification.c*[\(SRS\\_BSW\\_00404,](#page-17-7) [SRS\\_BSW\\_00405,](#page-17-8) [SRS\\_BSW\\_00170,](#page-16-4) [SRS\\_BSW\\_00399,](#page-17-9) [SRS\\_BSW\\_00400,](#page-17-10) [SRS\\_BSW\\_00375,](#page-17-11) [SRS\\_BSW\\_00416,](#page-17-12) [SRS\\_BSW\\_00437,](#page-18-0) [SRS\\_-](#page-16-5) [BSW\\_00168,](#page-16-5) [SRS\\_BSW\\_00425,](#page-18-1) [SRS\\_BSW\\_00432,](#page-18-2) [SRS\\_BSW\\_00433,](#page-18-3) [SRS\\_-](#page-17-13) [BSW\\_00422,](#page-17-13) [SRS\\_BSW\\_00417,](#page-17-14) [SRS\\_BSW\\_00161,](#page-16-6) [SRS\\_BSW\\_00162,](#page-16-7) [SRS\\_-](#page-16-8) [BSW\\_00005,](#page-16-8) [SRS\\_BSW\\_00415,](#page-17-15) [SRS\\_BSW\\_00343,](#page-16-9) [SRS\\_BSW\\_00439,](#page-18-4) [SRS\\_-](#page-17-16) [BSW\\_00359,](#page-17-16) [SRS\\_BSW\\_00360,](#page-17-17) [SRS\\_BSW\\_00331,](#page-16-10) [SRS\\_BSW\\_00010,](#page-16-11) [SRS\\_-](#page-16-12) [BSW\\_00333,](#page-16-12) [SRS\\_BSW\\_00321,](#page-16-13) [SRS\\_BSW\\_00341,](#page-16-14) [SRS\\_BSW\\_00334,](#page-16-15) [SRS\\_Lin\\_-](#page-18-5)*

54 of 54 Document ID 255: AUTOSAR\_SWS\_LINStateManager