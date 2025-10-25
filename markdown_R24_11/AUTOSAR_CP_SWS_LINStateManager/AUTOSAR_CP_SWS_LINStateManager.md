**Document Title** Specification of LIN State

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R24-11

2024-11-27 R24-11

2023-11-23 R23-11

2022-11-24 R22-11

2021-11-25 R21-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

5

1 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

**Document Identification No** 255

Manager

**Document Change History**

• Editorial Changes

• Updated Chapter 7.1.8

• Updated Chapter 8.3.2

repetitions for slave

• Added new parameter

([\[SWS\\_LinSM\\_00113\]](#page-33-0)

• Corrected Figure 7 and [\[SWS\\_LinSM\\_00233\]](#page-25-0)

• removed uptrace to [SRS\_BSW\_00334]

• Removed Chapter 7.1.8.1 Wakeup

• Editorial Changes in Chapter 8.5.1

• Editorial Changes in Chapter 8.5.2

[\[ECUC\\_LinSM\\_00212\]](#page-50-0) in Chapter 10.3.2

• Changed ID from [SWS\_LinSM\_00211]

• Renamed the arguments "Schedule"

LinSM\_ScheduleRequest) and "schedule" ([\[SWS\\_LinSM\\_00129\]](#page-38-0) LinSM\_ScheduleRequestConfirmation)

• Corrected Figure in Chapter 9.1

to [\[SWS\\_LinSM\\_NA\\_00211\]](#page-57-0)

• Cleanup error sections in chapter 7

• LIN Slave support (CONC 631)

• Changed Document Status from Final to

• Replaced references to Lin 2.1 by ISO

• LINSM E CONFIRMATION TIMEOUT

• Debugging support marked as obsolete

requirement and moved to BSW General

changed to Runtime Error

• Modified header file structure

• Removed NULL pointer check

• Corrections in ECU parameter

• Removed chapter(s) on change

• LIN wakeup and sleep mode handling

• Added post-build configuration support

• Added completion of Production error

• Editorial changes

published

17987:2016

• Editorial changes

• Editorial changes

• Editorial changes

configuration

• Editorial changes

• Minor bug fixes

• Editorial changes

documentation

concept in Com Stack

• Removed local network index

corrected

4

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

5

2 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

2020-11-30 R20-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

• Post-build configuration variant added

• TrcvModeType definition moved from

• Controlling of I-PDU groups has been moved to the BSW Mode Manager

• Interface to the LIN Transceiver module

Transceiver driver is a new module in

has been introduced since LIN

• Legal disclaimer revised

• Legal disclaimer revised

• Module version check changed according SRS General SRS BSW

4

Administration • Initial Release

3 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

00004

module

release 4.0

LinIf to LinTrcv

Administration

Administration

Administration

2010-09-30 3.1.5 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2008-08-13 3.1.1 AUTOSAR

2007-12-21 3.0.1 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

4 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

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

[6 Requirements Tracing](#page-17-0) 18

[7 Functional specification](#page-18-0) 19

5 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

[7.1 States and transitions of the LinSM state machine](#page-18-1) . . . . . . . . . . . . . 19 [7.1.1 LINSM\\_UNINIT](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.2 LINSM\\_INIT](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.1.3 LINSM\\_NO\\_COM](#page-22-0) . . . . . . . . . . . . . . . . . . . . . . . . . 23 [7.1.4 LINSM\\_FULL\\_COM](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.1.5 Goto sleep](#page-23-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.1.5.1 Goto sleep specific for master node](#page-24-0) . . . . . . . . . . 25 [7.1.5.2 Goto sleep specific for slave node](#page-25-1) . . . . . . . . . . . 26 [7.1.6 Changing schedule table \(Master only\)](#page-25-2) . . . . . . . . . . . . . 26 [7.1.7 Wake up process](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.1.8 Timeout of requests](#page-27-0) . . . . . . . . . . . . . . . . . . . . . . . . 28 [7.2 Handling multiple networks and drivers](#page-28-0) . . . . . . . . . . . . . . . . . . . 29 [7.2.1 Multiple networks](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . . . . 30

[3.1 Input documents & related standards and norms](#page-10-1) . . . . . . . . . . . . . 11 [3.2 Related specification](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[4.1 Limitations](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12 [4.2 Applicability to car domains](#page-11-2) . . . . . . . . . . . . . . . . . . . . . . . . . 12

[5.1 Relation to Upper layers](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.1 Operating System](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . . . . 14 [5.1.2 Module DET \(Default Error Tracer\)](#page-14-0) . . . . . . . . . . . . . . . . 15 [5.1.3 Module DEM \(Diagnostic Event Manager\)](#page-14-1) . . . . . . . . . . . . 15 [5.1.4 ComM](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.1.5 BSW Mode Manager](#page-14-3) . . . . . . . . . . . . . . . . . . . . . . . 15 [5.2 Relation to Lower layers](#page-14-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.2.1 LinIf](#page-14-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [5.3 File structure](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.3.1 Code file structure](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [5.3.2 Header File structure](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . 16 [5.3.2.1 LinSM header files](#page-15-3) . . . . . . . . . . . . . . . . . . . . 16 [5.3.2.2 Included header files](#page-15-4) . . . . . . . . . . . . . . . . . . . 16

[1.1 Architectural overview](#page-7-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 8 [1.2 Functional overview](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

**Contents**

[7.3 Error Classification](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.3.1 Development Errors](#page-29-2) . . . . . . . . . . . . . . . . . . . . . . . . 30 [7.3.2 Runtime Errors](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.3.3 Production Errors](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . 31 [7.3.4 Extended Production Errors](#page-30-2) . . . . . . . . . . . . . . . . . . . . 31

[8 API specification](#page-31-0) 32

[9 Sequence diagrams](#page-44-0) 45

[10 Configuration specification](#page-48-0) 49

6 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

[10.1 How to read this chapter](#page-48-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [10.2 Containers and configuration parameters](#page-48-2) . . . . . . . . . . . . . . . . . . 49 [10.2.1 Configuration Tool](#page-48-3) . . . . . . . . . . . . . . . . . . . . . . . . . 49 [10.3 LinSM\\_Configuration](#page-48-4) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 49 [10.3.1 LinSM](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [10.3.2 LinSMConfigSet](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [10.3.3 LinSMChannel](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [10.3.4 LinSMGeneral](#page-53-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [10.3.5 LinSMSchedule](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [10.4 Published Information](#page-56-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57

[9.1 Goto-sleep process](#page-44-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [9.1.1 Master](#page-44-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 45 [9.1.2 Slave](#page-45-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [9.2 Internal wake up](#page-45-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 46 [9.3 Schedule switch \(Master only\)](#page-46-0) . . . . . . . . . . . . . . . . . . . . . . . . 47

[8.1 Imported types](#page-31-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.1.1 Standard types](#page-31-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.2 Type definitions](#page-31-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.2.1 LinSM\\_ModeType](#page-31-4) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [8.2.2 LinSM\\_ConfigType](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3 LinSM API](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.1 LinSM\\_Init](#page-32-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33 [8.3.2 LinSM\\_ScheduleRequest](#page-33-1) . . . . . . . . . . . . . . . . . . . . . 34 [8.3.3 LinSM\\_GetVersionInfo](#page-34-0) . . . . . . . . . . . . . . . . . . . . . . 35 [8.3.4 LinSM\\_GetCurrentComMode](#page-35-0) . . . . . . . . . . . . . . . . . . . 36 [8.3.5 LinSM\\_RequestComMode](#page-36-0) . . . . . . . . . . . . . . . . . . . . 37 [8.4 Scheduled functions](#page-37-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38 [8.4.1 LinSM\\_MainFunction](#page-37-1) . . . . . . . . . . . . . . . . . . . . . . . 38 [8.5 LinSM callbacks](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39 [8.5.1 LinSM\\_ScheduleRequestConfirmation](#page-38-2) . . . . . . . . . . . . . 39 [8.5.2 LinSM\\_GotoSleepIndication](#page-39-0) . . . . . . . . . . . . . . . . . . . 40 [8.5.3 LinSM\\_GotoSleepConfirmation](#page-40-0) . . . . . . . . . . . . . . . . . . 41 [8.5.4 LinSM\\_WakeupConfirmation](#page-41-0) . . . . . . . . . . . . . . . . . . . 42 [8.6 Mandatory Interfaces](#page-41-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42 [8.7 Optional Interfaces](#page-42-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 43 [8.8 Configurable Interfaces](#page-43-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 44

[A Not applicable requirements](#page-57-1) 58

[A.2 Traceable item history of this document according to AUTOSAR Re-](#page-57-3)

[A.3 Traceable item history of this document according to AUTOSAR Re-](#page-58-2)

[A.4 Traceable item history of this document according to AUTOSAR Re-](#page-59-1)

7 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

[A.1 Change history of AUTOSAR traceable items](#page-57-2) . . . . . . . . . . . . . . . 58

[lease R22-11](#page-57-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 58 [A.2.1 Added Specification Items in R22-11](#page-57-4) . . . . . . . . . . . . . . . 58 [A.2.2 Changed Specification Items in R22-11](#page-58-0) . . . . . . . . . . . . . 59 [A.2.3 Deleted Specification Items in R22-11](#page-58-1) . . . . . . . . . . . . . . 59

[lease R23-11](#page-58-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 59 [A.3.1 Added Specification Items in R23-11](#page-58-3) . . . . . . . . . . . . . . . 59 [A.3.2 Changed Specification Items in R23-11](#page-58-4) . . . . . . . . . . . . . 59 [A.3.3 Deleted Specification Items in R23-11](#page-59-0) . . . . . . . . . . . . . . 60

[lease R24-11](#page-59-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60 [A.4.1 Added Specification Items in R24-11](#page-59-2) . . . . . . . . . . . . . . . 60 [A.4.2 Changed Specification Items in R24-11](#page-59-3) . . . . . . . . . . . . . 60 [A.4.3 Deleted Specification Items in R24-11](#page-59-4) . . . . . . . . . . . . . . 60

<span id="page-7-0"></span>**1 Introduction and functional overview**

The LIN State Manager is designed to be hardware independent.

lower module LIN Interface [\[2\]](#page-10-4) (LinIf).

<span id="page-7-1"></span>**1.1 Architectural overview**

with a requirement shall be seen as informative text.

SM within the BSW architecture as shown below.

This specification specifies the functionality, API and the configuration of the AUTOSAR Basic Software module LIN State Manager (LinSM). The LinSM together with the LIN

The LinSM is dependent on upper module Communication Manager [\[1\]](#page-10-3)(ComM) and

It is assumed that the reader is familiar with the ISO 17987 specification. This document will not describe functionality already described in the ISO 17987 specification.

Note that figures in this document are not regarded as requirements. All requirements are described in text prefixed with a requirement tag (e.g. LINSM042). Text not prefixed

The Layered Software Architecture [\[3,](#page-10-5) Layered Software Architecture] positions the Lin

8 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

Interface, LIN driver, LIN Transceiver driver forms the complete LIN protocol.

**Figure 1.1: AUTOSAR BSW software architecture - LIN stack scope**

• Switching schedule tables when requested by the upper layer(s) (for LIN master

• Go to sleep and wake up handling, when requested by the upper layer(s) or

9 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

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

10 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

<span id="page-10-0"></span>**3 Related documentation**

<span id="page-10-4"></span>[2] Specification of LIN Interface

<span id="page-10-7"></span>[5] Specification of LIN Driver

<span id="page-10-11"></span>[9] Requirements on LIN

AUTOSAR\_CP\_RS\_LIN

<span id="page-10-12"></span>[10] Layered Software Architecture

<span id="page-10-13"></span>[11] Specification of Standard Types

<span id="page-10-2"></span>**3.2 Related specification**

AUTOSAR\_CP\_SWS\_StandardTypes

General], which is also valid for Lin State Manager.

quired specification for Lin State Manager.

<span id="page-10-3"></span>[1] Specification of Communication Manager AUTOSAR\_CP\_SWS\_COMManager

AUTOSAR\_CP\_SWS\_LINInterface

AUTOSAR\_CP\_RS\_BSWGeneral

AUTOSAR\_CP\_SWS\_BSWGeneral

AUTOSAR\_CP\_SWS\_LINDriver

<span id="page-10-8"></span>[6] Specification of Default Error Tracer

AUTOSAR\_CP\_SWS\_DefaultErrorTracer

AUTOSAR\_CP\_SWS\_DiagnosticEventManager

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

AUTOSAR provides a General Specification on Basic Software modules [\[4,](#page-10-6) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

11 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

<span id="page-10-10"></span>[8] Specification of Basic Software Mode Manager AUTOSAR\_CP\_SWS\_BSWModeManager

<span id="page-10-9"></span>[7] Specification of Diagnostic Event Manager

<span id="page-10-5"></span>[3] General Requirements on Basic Software Modules

<span id="page-10-6"></span>[4] General Specification of Basic Software Modules

<span id="page-10-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-11-0"></span>**4 Constraints and assumptions**

are no schedule tables for LIN slave node.

<span id="page-11-2"></span>**4.2 Applicability to car domains**

There is at most one instance of the LinSM in each ECU. If the underlying LIN Driver [\[5\]](#page-10-7) supports multiple networks, the LinSM may be LIN master or LIN slave on more

All references to (switching of) schedule tables do only apply to LIN master node; there

12 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

This specification is applicable to all car domains, where LIN is used.

<span id="page-11-1"></span>**4.1 Limitations**

than one cluster.

<span id="page-12-0"></span>**5 Dependencies to other modules**

complete but is not regarded as requirement.

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-17-1)

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-17-1)

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-17-1)

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-17-1)

*Upstream requirements:* [SRS\\_BSW\\_00384](#page-17-1)

dCommunication Manager - ComMc

dBSW Mode Manager - BswMc

dDiagnostic Event Manager - DEMc

<span id="page-12-1"></span>**[SWS\_LinSM\_00001]**

dLIN Interface - LinIfc

<span id="page-12-2"></span>**[SWS\_LinSM\_00085]**

<span id="page-12-3"></span>**[SWS\_LinSM\_00086]**

<span id="page-12-4"></span>**[SWS\_LinSM\_00105]**

<span id="page-12-5"></span>**[SWS\_LinSM\_00196]**

not listed.

dDefault Error Tracer - DETc

This section describes the relations to other modules within the basic software. It describes the services that are used from these modules. Figure [5.1](#page-13-2) shows the modules that are required or optional for the realization of the LinSM module. The figure is

To be able for the LinSM module to operate the following modules will be interfaced:

Note that modules that are using the interface (except callbacks) from this module are

13 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

<span id="page-13-2"></span>**Figure 5.1: Dependencies to other modules**

In principle, there is no requirement that specific modules shall call the interfaces of

The LinSM module does contain access of shared data with above or below modules (using the API). The data that is shared will not need a help of the OS to protect the data for consistency (there are no array accesses, only simple type accesses). However, there may be reentrant functions that access the same data in the LinSM module. It is

14 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

the LinSM module. Below, the normal users of LinSM module are listed.

<span id="page-13-0"></span>**5.1 Relation to Upper layers**

up to the implementer to solve these accesses.

<span id="page-13-1"></span>**5.1.1 Operating System**

<span id="page-14-0"></span>**5.1.2 Module DET (Default Error Tracer)**

<span id="page-14-1"></span>**5.1.3 Module DEM (Diagnostic Event Manager)**

requesting a new schedule table (LIN master node only).

lower layers to sleep mode (LinIf\_GotoSleep)

It is assumed that the LinIf module will call the following callbacks:

sion of a wakeup frame (LinSM\_WakeupConfirmation)

• The wakeup of the Lin bus (LinIf\_Wakeup)

Below are the BSW modules that will be interfaced by LinSM module.

runtime errors.

<span id="page-14-2"></span>**5.1.4 ComM**

<span id="page-14-5"></span>**5.2.1 LinIf**

module:

the state of the LinSM module.

<span id="page-14-3"></span>**5.1.5 BSW Mode Manager**

LIN master node.

<span id="page-14-4"></span>**5.2 Relation to Lower layers**

The Det\_ReportError - function of module DET [\[6\]](#page-10-8) will be called for development and

The Com manager module requests the communication via the LIN stack and queries

The LinSM module will notify the BSW Mode Manager module [\[8\]](#page-10-10) when a state is changed. The BSW Mode Manager module will interface the LinSM module when

The LinSM module assumes the following primitives to be provided by the LinIf [\[2\]](#page-10-4)

• Transmission of the goto-sleep command (LIN master node only) and setting the

• Request to change schedule tables (LinIf\_ScheduleRequest). Only applicable to

• Confirming that the operational mode has been entered, with or without transmis-

15 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

Production errors will be reported to the Diagnostic Event Manager [\[7\]](#page-10-9) module.

• Confirming that the sleep mode has been entered, after transmission of a gotosleep command (LIN master node) or after reception of a goto-sleep command

• Confirming a schedule change (LinSM\_ScheduleRequestConfirmation). Only

<span id="page-15-5"></span>**[SWS\_LinSM\_00002]** dThe LinSM module shall not use or access the LIN driver or assume information about it any way other than what the LinIf module provides through

This chapter describes the c-files that implement the LinSM module Configuration. The code file structure is not defined completely within this specification. It is up to each

The pre compile and link time configuration parameters has to be kept in separate files:

This chapter describes the header files that will be included by the LinSM module and

<span id="page-15-6"></span>**[SWS\_LinSM\_00005]** dA LinSM implementation shall provide a header file LinSM.h that contains all data exported from the LinSM - API declarations (except callbacks),

16 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

<span id="page-15-7"></span>**[SWS\_LinSM\_00013]** dThe LinSM module shall include the ComM.h filec

or bus idle detection (LIN slave node) (LinSM\_GotoSleepConfirmation)

applicable to LIN master node.

<span id="page-15-0"></span>**5.3 File structure**

<span id="page-15-1"></span>**5.3.1 Code file structure**

<span id="page-15-2"></span>**5.3.2 Header File structure**

<span id="page-15-3"></span>**5.3.2.1 LinSM header files**

extern types, and global data.c

<span id="page-15-4"></span>**5.3.2.2 Included header files**

Following external header files shall be included:

possible other modules.

the function calls to the LinIf module listed above.c

implementer to design the missing structure details.

Following header files will exist in a LinSM implementation:

<span id="page-16-1"></span>**[SWS\_LinSM\_00201]** dThe LinSM module shall include the BswM\_LinSM.hc

<span id="page-16-2"></span>**[SWS\_LinSM\_00305]** dThe LinSM module shall include the ComM\_BusSM.hc

dThe LinSM module shall perform a consistency check between code files and header files based on pre-process-checking the version numbers of related code files and

17 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

<span id="page-16-0"></span>**[SWS\_LinSM\_00208]**

header files.c

*Upstream requirements:* [SRS\\_BSW\\_00004](#page-17-2)

<span id="page-17-0"></span>**6 Requirements Tracing**

The following tables reference the requirements specified in [\[3\]](#page-10-5) and [\[9\]](#page-10-11) and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific

[\[SWS\\_LinSM\\_00208\]](#page-16-0)

[\[SWS\\_LinSM\\_00155\]](#page-32-3)

[\[SWS\\_LinSM\\_00073\]](#page-48-5)

[\[SWS\\_LinSM\\_00155\]](#page-32-3)

[\[SWS\\_LinSM\\_00126\]](#page-36-1)

[\[SWS\\_LinSM\\_00156\]](#page-37-2)

[\[SWS\\_LinSM\\_00196\]](#page-12-5)

[\[SWS\\_LinSM\\_00117\]](#page-34-1)

[\[SWS\\_LinSM\\_00155\]](#page-32-3)

[\[SWS\\_LinSM\\_00113\]](#page-33-0) [\[SWS\\_LinSM\\_00122\]](#page-35-1)

[\[SWS\\_LinSM\\_00001\]](#page-12-1) [\[SWS\\_LinSM\\_00085\]](#page-12-2) [\[SWS\\_LinSM\\_00086\]](#page-12-3) [\[SWS\\_LinSM\\_00105\]](#page-12-4)

[\[SWS\\_LinSM\\_00128\]](#page-37-3) [\[SWS\\_LinSM\\_00131\]](#page-39-1) [\[SWS\\_LinSM\\_00134\]](#page-41-2) [\[SWS\\_LinSM\\_00137\]](#page-40-1)

requirement this means that this requirement is not fulfilled by this document.

**Requirement Description Satisfied by**

pre-processor check of the versions of all imported include files

Modules shall provide configuration rules and constraints to enable

implemented by AUTOSAR Basic Software Modules shall be void

Modules shall not return specific development error codes via the API

AUTOSAR Basic Software Module shall be named according the defined

specifications shall specify at least in the description which other modules

function to read out the version information of a dedicated module

configuration structure as single

<span id="page-17-7"></span>**[SRS\_BSW\_00406]** API handling in uninitialized state [\[SWS\\_LinSM\\_00116\]](#page-33-2) [\[SWS\\_LinSM\\_00125\]](#page-35-2)

**Table 6.1: Requirements Tracing**

18 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

able to initialize variables and hardware in a separate initialization

<span id="page-17-2"></span>**[SRS\_BSW\_00004]** All Basic SW Modules shall perform a

<span id="page-17-3"></span>**[SRS\_BSW\_00101]** The Basic Software Module shall be

function

plausibility checks

<span id="page-17-10"></span>**[SRS\_BSW\_00167]** All AUTOSAR Basic Software

<span id="page-17-4"></span>**[SRS\_BSW\_00358]** The return type of init() functions

<span id="page-17-6"></span>**[SRS\_BSW\_00369]** All AUTOSAR Basic Software

<span id="page-17-1"></span>**[SRS\_BSW\_00384]** The Basic Software Module

<span id="page-17-9"></span>**[SRS\_BSW\_00373]** The main processing function of each

convention

they require

implementation

<span id="page-17-8"></span>**[SRS\_BSW\_00407]** Each BSW module shall provide a

<span id="page-17-5"></span>**[SRS\_BSW\_00414]** Init functions shall have a pointer to a

parameter

<span id="page-18-0"></span>**7 Functional specification**

The main responsibilities for the LinSM are:

• Handle communication mode requests

• Notify of state changes to upper layers

all LIN networks

the ComM network handles.

rather give an overview.

the states LINSM\_UNINIT and LINSM\_INIT.c

NO\_COM or LINSM\_FULL\_COM independently.c

networks.c

This chapter specifies the requirements on the module LinSM module. See the Basic Software Modules document [\[10\]](#page-10-12) for an overview of the responsibilities of the LinSM.

• Control the communication status (no communication or full communication) of

• Handle schedule change requests (Only applicable to LIN master node)

conforming to the LIN 1.3, 2.0, 2.1, 2.2 and ISO 17987 specifications.

dled via the NetworkHandleType specified by the ComM module.

<span id="page-18-1"></span>**7.1 States and transitions of the LinSM state machine**

network with the states LINSM\_NO\_COM and LINSM\_FULL\_COM.c

The LinSM module will not directly implement functionality in the LIN specification. The LinSM module will support the behavior defined in the ISO 17987 specification. The LIN behavior provided by the LinSM module will allow the reuse of existing LIN nodes

<span id="page-18-2"></span>**[SWS\_LinSM\_00019]** dThe LinSM module shall be able to handle one or more LIN

Number of LIN networks are restricted by the LinIf specification. All networks are han-

The identification of the LIN networks is made using reference in the configuration to

The LinSM module will operate in a state-machine. Each network connected will operate in an independent sub-state-machine. Figure [7.1](#page-19-0) and Figure [7.2](#page-20-0) show a simplified version of the requirements below, the intention of the figures is not to be complete,

<span id="page-18-3"></span>**[SWS\_LinSM\_00020]** dThe LinSM module shall have one state-machine containing

<span id="page-18-5"></span>**[SWS\_LinSM\_00173]** dIn the LINSM\_INIT there shall be a sub-state-machine for each

<span id="page-18-4"></span>**[SWS\_LinSM\_00021]** dIn LINSM\_INIT each network may be in the sub-states LINSM\_

19 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

<span id="page-19-0"></span>**Figure 7.1: LinSM State Machine (master node)**

20 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

<span id="page-20-0"></span>**Figure 7.2: LinSM State Machine (slave node)**

21 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

<span id="page-21-0"></span>**7.1.1 LINSM\_UNINIT**

any API is called.c

<span id="page-21-1"></span>**7.1.2 LINSM\_INIT**

value).c

master node.c

The uninit state is the first state that is active in the LinSM module.

<span id="page-21-2"></span>**[SWS\_LinSM\_00022]** dThere shall be a state called LINSM\_UNINITc

in no communication or full communication independent of each other.

<span id="page-21-3"></span>**[SWS\_LinSM\_00024]** dThere shall be a state called LINSM\_INITc

the LINSM\_INIT state, for all networks when LinSM\_Init is called.c

has therefore additional requirement, see [8.3.1](#page-32-2)

state to the state LINSM\_INIT when LinSM\_Init is called.c

<span id="page-21-8"></span>**[SWS\_LinSM\_00161]** dThe state LINSM\_UNINIT shall be active at start-up, before

After the initialization is made the LinSM module will activate the init state. There are two sub-states in this state. One is the no communication state where no communication is made on the LIN bus, the other is full communication where all communication is made and, for LIN master nodes, schedule tables are active. Each network may be

<span id="page-21-4"></span>**[SWS\_LinSM\_00025]** dThe LinSM state-machine shall transit from any state or sub-

<span id="page-21-6"></span>**[SWS\_LinSM\_00152]** dThe LinSM state-machine shall transit from any state or sub-

<span id="page-21-5"></span>**[SWS\_LinSM\_00043]** dWhen entering LINSM\_INIT the LinSM shall be put in an init state. Init state means that global variables, etc, shall be set to default value (reset

<span id="page-21-7"></span>**[SWS\_LinSM\_00160]** dThe sub-state LINSM\_NO\_COM shall be active when entering

<span id="page-21-9"></span>**[SWS\_LinSM\_00216]** dThe LinSM\_Init function shall set the schedule type NULL\_ SCHEDULE for each configured channel. This requirement is only applicable for LIN

To make the LinSM independent from the LinIf module the LinSM module should not call the LinIf module in when the LinSM module is in the init function. The LinSM\_Init

22 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

state to sub-state LINSM\_NO\_COM for all networks when LinSM\_Init is called.c

The no communication state is active after initialization and when the ComM module requests no communication (LIN master node) or when the LinIf indicates a bus sleep

<span id="page-22-1"></span>**[SWS\_LinSM\_00026]** dThere shall be a sub-state called LINSM\_NO\_COM in the state

<span id="page-22-2"></span>**[SWS\_LinSM\_00027]** dWhen entering LINSM\_NO\_COM the LinSM module shall notify (with the exception [SWS\_LinSM\_00166]) ComM of the state change by calling the ComM\_BusSM\_ModeIndication with the parameter COMM\_NO\_COMMUNICATION

<span id="page-22-5"></span>**[SWS\_LinSM\_00193]** dWhen entering LINSM\_NO\_COM the LinSM module shall notify (with the exception [SWS\_LinSM\_00166]) BswM of the state change by calling the BswM\_LinSM\_CurrentState with the parameter LINSM\_NO\_COM for the specific net-

There is one exception to the above two requirements. The rationale is that the ComM

<span id="page-22-4"></span>**[SWS\_LinSM\_00166]** dThe LinSM module shall not notify the state change to LINSM\_ NO\_COM when the LinSM is executing the LinSM\_Init function, i.e. the LinSM\_Init function shall neither call ComM\_BusSM\_ModeIndication nor BswM\_LinSM\_Current

<span id="page-22-3"></span>**[SWS\_LinSM\_00028]** dWhen LINSM\_NO\_COM is active, the LinSM module shall not command the LinIf module to communicate for the selected network, i.e. bus shall be

Note: Upon entering or exiting the LINSM\_NO\_COM state the LinSM module will not set the hardware interface or µ-controller into a new power mode. This is not in the

<span id="page-22-6"></span>**[SWS\_LinSM\_00203]** dWhen entering LINSM\_NO\_COM the transceiver shall be set to STANDBY if LinSMTransceiverPassiveMode is true and SLEEP otherwise by using the LinIf\_SetTrcvMode. This requirement is applicable only when LinSMTransceiver

<span id="page-22-7"></span>**[SWS\_LinSM\_00204]** dThe LinIf\_SetTrcvMode shall not be called from the function

23 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

may not be initialized when executing the LinSM\_Init function.

<span id="page-22-0"></span>**7.1.3 LINSM\_NO\_COM**

event (LIN slave node).

for the specific network.c

LINSM\_INIT.c

work.c

State.c

silent.

scope of the LinSMc

LinSM\_Init.

PassiveMode is configured for the channel.c

Note: There is no need to set the mode in the LinSM init function since the Transceiver will set the mode in its init function. The mode is selected in the Transceiver configura-

The LINSM\_FULL\_COM is the only state where communication on the LIN bus is allowed. Each network can be in LINSM\_FULL\_COM independent of each other. All of

<span id="page-23-2"></span>**[SWS\_LinSM\_00032]** dThere shall be a sub-state called LINSM\_FULL\_COM for each

<span id="page-23-3"></span>**[SWS\_LinSM\_00033]** dWhen entering LINSM\_FULL\_COM the ComM shall be notified of the state change by calling the ComM\_BusSM\_ModeIndication with the param-

<span id="page-23-4"></span>**[SWS\_LinSM\_00192]** dWhen entering LINSM\_FULL\_COM the BswM shall be notified of the state change by calling the BswM\_LinSM\_CurrentState with the parameter

<span id="page-23-5"></span>**[SWS\_LinSM\_00205]** dWhen entering LINSM\_FULL\_COM the transceiver shall be set to active by using the LinIf\_SetTrcvMode. This requirement is applicable only when

<span id="page-23-6"></span>**[SWS\_LinSM\_00301]** dWhen entering LINSM\_FULL\_COM, the sub-state LINSM\_

In a master node, when the ComM module requests the no communication mode, the

In a slave node, the LIN Interface indicates the bus sleep event to LinSM, either caused by reception of a goto-sleep command or by detection of a bus idle condition. If the ComM module has requested the no communication mode before, the bus sleep event is forwarded to ComM. Otherwise if the full communication mode requested by Com M module is active, the bus sleep event is not forwarded to ComM, but the wakeup

24 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

the following requirements are applicable for each network.

eter COMM\_FULL\_COMMUNICATION for the specified network.c

LinSMTransceiverPassiveMode is configured for the channel.c

The goto-sleep sequence differs between master and slave nodes.

LinSM will request the goto-sleep command to be sent on the LIN bus.

process is restarted by LinSM after the goto-sleep sequence is completed.

tion.c

<span id="page-23-0"></span>**7.1.4 LINSM\_FULL\_COM**

network in the state LINSM\_INIT.c

LINSM\_FULL\_COM for the specified network.c

RUN\_COMMUNICATION will be entered.c

<span id="page-23-1"></span>**7.1.5 Goto sleep**

In all cases, the entering of the no communication mode is notified to BswM and Com

<span id="page-24-1"></span>**[SWS\_LinSM\_00035]** dThe LinSM module may only call LinIf\_GotoSleep API in Lin If when the state LINSM\_FULL\_COM and the sub-state LINSM\_RUN\_COMMUNICA-

<span id="page-24-3"></span>**[SWS\_LinSM\_00046]** dWhen LinSM\_GotoSleepConfirmation is called, and the current state/substate is LINSM\_FULL\_COM/LINSM\_GOTOSLEEP, the LinSM shall set the state to LINSM\_NO\_COM, regardless of the "success" parameter. In any other

<span id="page-24-5"></span>**[SWS\_LinSM\_00302]** dIf the LinIf\_GotoSleep returns E\_OK the LinSM sets the sub-

<span id="page-24-6"></span>**[SWS\_LinSM\_10208]** dIf the state is LINSM\_FULL\_COM, the ComM requests COMM\_NO\_COMMUNICATION; the LinSM shall call LinIf\_GotoSleep to transmit a

<span id="page-24-7"></span>**[SWS\_LinSM\_10209]** dIn all other cases from [SWS\_LinSM\_10208] the LinIf\_Goto

<span id="page-24-2"></span>**[SWS\_LinSM\_00036]** dIf the ComM module calls LinSM\_RequestComMode requesting COMM\_NO\_COMMUNICATION the LinSM module shall directly call (and not wait for next main function call) the LinIf module function LinIf\_GotoSleep on the specified

<span id="page-24-4"></span>**[SWS\_LinSM\_00177]** dIf the LinIf\_GotoSleep returns E\_NOT\_OK the LinSM\_Request

If the LinSM module returns LinSM\_RequestComMode with E\_NOT\_OK, the same state shall be set (so that a ComM\_BusSM\_ModeIndication and BswM\_LinSM\_Current

25 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

M. The callback will always be made, even if there was a problem.

state, the LinSM\_GotoSleepConfirmation shall be ignored.c

<span id="page-24-0"></span>**7.1.5.1 Goto sleep specific for master node**

goto sleep command on the requested network.c

This chapter is only applicable for LIN master nodes.

TION is active.c

state LINSM\_GOTOSLEEP.c

Sleep shall not be called.c

ComMode shall return E\_NOT\_OK.

network.c

State are called).c

<span id="page-25-1"></span>**7.1.5.2 Goto sleep specific for slave node**

mode and return E\_OK without further action.c

Sleep shall not be called.c

next main function call.c

shall restart the wakeup up process.c

<span id="page-25-2"></span>**7.1.6 Changing schedule table (Master only)**

This chapter is only applicable for LIN master nodes.

LinIf module using the function call LinIf\_ScheduleRequest.c

LinSM\_ScheduleRequest, it shall forward the return value to its caller.c

This chapter is only applicable for LIN slave nodes.

<span id="page-25-6"></span>**[SWS\_LinSM\_00230]** dIf the state is LINSM\_FULL\_COM, the ComM requests COMM\_NO\_COMMUNICATION; the LinSM shall store the requested communication

<span id="page-25-7"></span>**[SWS\_LinSM\_00231]** dWhen LinSM\_GotoSleepIndication is called, and the current state is LINSM\_FULL\_COM, the LinSM shall directly call LinIf\_GotoSleep (and not

<span id="page-25-8"></span>**[SWS\_LinSM\_00232]** dIn all other cases from SWS\_LinSM\_00231 the LinIf\_Goto

<span id="page-25-0"></span>**[SWS\_LinSM\_00233]** dWhen the current state is LINSM\_FULL\_COM, and the requested communication mode by ComM module is COMM\_NO\_COMMUNICATION, LinIf shall call LinIf\_GotoSleep and afterwards notifiy ComM of the bus sleep event by

<span id="page-25-9"></span>**[SWS\_LinSM\_00234]** dIn the case of [SWS\_LinSM\_00046] and the requested communication mode by ComM module is COMM\_FULL\_COMMUNICATION, the LinSM

<span id="page-25-3"></span>**[SWS\_LinSM\_00079]** dIf the function LinSM\_ScheduleRequest is called, the LinSM module shall forward (and not wait for the next main function call) the request to the

<span id="page-25-4"></span>**[SWS\_LinSM\_00168]** dWhen the LinSM called LinIf\_ScheduleRequest from a call to

<span id="page-25-5"></span>**[SWS\_LinSM\_00213]** dIf LinIf\_ScheduleRequest returns with E\_NOT\_OK the LinSM module shall call BswM\_LinSM\_CurrentSchedule with the old schedule table in the

26 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

calling ComM\_BusSM\_BusSleepMode for the specified network.c

wait for next main function call) to enter sleep mode on the requested network.c

<span id="page-26-6"></span>**[SWS\_LinSM\_00206]** dWhen the LinSM module gets the confirmation of setting a schedule table from the LinIf module the BswM\_LinSM\_CurrentSchedule shall be

<span id="page-26-8"></span>**[SWS\_LinSM\_00214]** dIf timer has elapsed, the LinSM module shall call BswM\_Lin

Be aware of that the LinIf will switch to a NULL schedule when entering sleep, then it

<span id="page-26-7"></span>**[SWS\_LinSM\_00207]** dIf the LinIf confirms a schedule switch without a preceding call to request new schedule table the BswM\_LinSM\_CurrentSchedule shall be calledc

A LIN network will be woken up if ComM module requests a wake up through the LinSM\_RequestComMode call or if a LIN node transmits the wakeup signal on the network. The wakeup by cluster is not handled by the LinSM module, it is handled by the EcuM module and will lead to that the ComM requests the network. In both cases the ComM will request full communication to the LinSM module for the specific

In case the LinIf is already awake (because of a LIN node waking up the bus) the LinIf

<span id="page-26-1"></span>**[SWS\_LinSM\_00047]** dIf the ComM requests COMM\_FULL\_COMMUNICATION the LinSM shall call LinIf\_Wakeup directly (and not wait for next main function call) to transmit a wake up signal on the requested network, except in the case of SWS\_Lin SM\_00237. Additionally LinSM shall reset the counter for maximum number of retries.c

<span id="page-26-4"></span>**[SWS\_LinSM\_00178]** dIn all other cases from [SWS\_LinSM\_00047] the LinSM mod-

<span id="page-26-2"></span>**[SWS\_LinSM\_00049]** dWhen the LinIf notifies that the WakeUp is successfully sent

<span id="page-26-5"></span>**[SWS\_LinSM\_00202]** dIn all other cases from [SWS\_LinSM\_00049] the state shall be set same state as previous to the request (so that a mode indication callback is made

<span id="page-26-3"></span>**[SWS\_LinSM\_00176]** dIf the LinIf\_Wakeup returns E\_NOT\_OK the LinSM\_Request

27 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

(success = true), the state shall be set to LINSM\_FULL\_COM.c

ComMode shall return E\_NOT\_OK directly with no further actionc

called, if not timer has elapsed.c

<span id="page-26-0"></span>**7.1.7 Wake up process**

will just ignore the wakeup call.

ule shall not call LinIf\_Wakeup.c

to BswM and ComM).c

network.

may make a schedule switch callback.c

SM\_CurrentSchedule with unchanged schedule table.

After calling LinIf\_Wakeup the LinSM module is waiting for the LinIf module to confirm the wake up on the bus. There is a possibility that the confirmation is not received, and

The cause for a missing wakeup confirmation could be a problem in software, but also a bus failure or a problem in the master node. A slave node confirms a bus wakeup not after wakeup transmission like a master node, but with reception of the first LIN header from the master node. A LIN slave node shall repeat the wakeup frame transmission up to three times if the communication does not start. After three (failing) wakeup requests

<span id="page-27-6"></span>**[SWS\_LinSM\_00175]** dThere shall be independent wakeup confirmation timers for

<span id="page-27-5"></span>**[SWS\_LinSM\_00162]** dThe (countdown and expiration) handling of wakeup confirma-

<span id="page-27-4"></span>**[SWS\_LinSM\_00159]** dThe wakeup confirmation timeout parameter LinSMConfirmationTimeout shall have a time that is either 0 or divisible by the LinSM\_MainFunction

<span id="page-27-1"></span>**[SWS\_LinSM\_00100]** dBefore the LinSM calls LinIf\_Wakeup on a channel it shall start a wakeup confirmation timer for the according channel with the configured timeout

<span id="page-27-3"></span>**[SWS\_LinSM\_00154]** dIf LinSM\_WakeupConfirmation is called on a channel before the wakeup confirmation timer has expired on the according channel LinSM shall stop

<span id="page-27-2"></span>**[SWS\_LinSM\_00102]** dIf a wakeup confirmation timer elapses (i.e. no wakeup confirmation occurred) and the maximum number of retries (LinSMModeRequestRepetitionMax) has been reached and LinSMDevErrorDetect (ECUC\_LinSM\_00206) is set to TRUE, the LinSM module shall report LINSM\_E\_CONFIRMATION\_TIMEOUT to DET.c

Making the timeout optional enhances implementation size, if the timeout is not re-

Note: If the configuration parameter LinSMConfirmationTimeout is set to zero the wakeup confirmation timer is not used, and hence a timeout cannot occur. This means

28 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

parameter LinSMConfirmationTimeout if LinSMConfirmationTimeout > 0.c

the node shall wait a minimum time before restarting the wake up process.

<span id="page-27-0"></span>**7.1.8 Timeout of requests**

each network.c

the timer.c

quired:

therefore the LinSM module will wait forever.

tion timers shall be done in the LinSM\_MainFunction.c

(i.e. LinSM\_MainFunction period \* m; m integer >0).c

that requirement [SWS\_LinSM\_00102] will not happen.

<span id="page-28-4"></span>**[SWS\_LinSM\_00304]** dIf a wakeup confirmation timer elapses (i.e. no wakeup confirmation occurred), LinSMNodeType is set to MASTER and ComM request is still

Note: LinSM stops to retry when confirmation callback LinSM\_WakeupConfirmation (SWS\_LinSM\_00132) occurs or timeout parameter LinSMConfirmationTimeout (ECUC\_LinSM\_00144) is expired and ComM requests COMM\_NO\_COMMUNICA-

<span id="page-28-1"></span>**[SWS\_LinSM\_00235]** dIf a wakeup confirmation timer elapses (i.e. no wakeup confirmation occurred), the maximum number of retries (LinSMModeRequestRepetition Max) has not been reached, LinSMNodeType is set to Slave and ComM request is still

<span id="page-28-2"></span>**[SWS\_LinSM\_00236]** dIf a wakeup confirmation timer elapses (i.e. no wakeup confirmation occurred), the maximum number of retries (LinSMModeRequestRepetition Max) has been reached, LinSMNodeType is set to Slave then LinSM shall wait the silence-after-wakeup time (LinSMSilenceAfterWakeupTimeout) and afterwards restart

• calling LinIf\_Wakeup if ComM request is still COMM\_FULL\_COMMUNICATION.

<span id="page-28-3"></span>**[SWS\_LinSM\_00237]** dIf a wakeup confirmation timer elapses (i.e. no wakeup confirmation occurred), the maximum number of retries (LinSMModeRequestRepetitionMax) has been reached, LinSMNodeType is set to Slave, the silence-after-wakeup time (Lin SMSilenceAfterWakeupTimeout) has not expired and ComM requests COMM\_FULL\_ COMMUNICATION then the call of LinIf\_Wakeup shall be delayed to the expiration of

Usually only one LIN driver module (supporting multiple networks) is needed in an ECU to handle all LIN networks. However, rarely, some hardware configurations the ECU contain different LIN hardware (e.g. an advanced LIN controller and a UART). In such case, more than one different LIN drivers are required. This will not affect the Lin SM module since the LIN driver only interfaces the LinIf module and not the LIN driver

The LinSM will only handle networks, and is not concerned to which driver the network

29 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

COMM\_FULL\_COMMUNICATION then LinIf\_Wakeup shall be called.c

COMM\_FULL\_COMMUNICATION then LinIf\_Wakeup shall be called.c

• resetting the counter for maximum number of retries.

<span id="page-28-0"></span>**7.2 Handling multiple networks and drivers**

TION.

c

the wakeup process by

the silence-after-wakeup time.c

maps to, this will be handled by the LinIf.

module directly.

Each network has a unique network index (LinSMComMNetworkHandleRef) in the Lin

The configuration parameter LinSMComMNetworkHandleRef is referencing the ComM module configuration directly. This means that no mapping between networks has to be made in the LinSM module when interfacing to the LinIf module. The network index

<span id="page-29-4"></span>**[SWS\_LinSM\_00164]** dThe LinSM module shall use the same NetworkHandle value, received through an API, when interfacing to the LinIf module (when LIN network is

Section "Error Handling" of the document "General Specification of Basic Software Modules" describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-29-3"></span>**[SWS\_LinSM\_00053] Definiton of development errors in module LinSM** d

API service called with wrong parameter LINSM\_E\_PARAMETER 0x30 API service called with invalid pointer LINSM\_E\_PARAM\_POINTER 0x40 Init function failed LINSM\_E\_INIT\_FAILED 0x50

*Type of error Related error code Error value* API called without initialization of LinSM LINSM\_E\_UNINIT 0x00

30 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

LINSM\_E\_NONEXISTENT\_NETWORK 0x20

<span id="page-29-0"></span>**7.2.1 Multiple networks**

required as a parameter).c

BSW modules.

is out of range)

c

<span id="page-29-1"></span>**7.3 Error Classification**

the respective subsections below.

Referenced network does not exist (identification

<span id="page-29-2"></span>**7.3.1 Development Errors**

may be used directly to the LinIf module APIs.

SM configuration.

<span id="page-30-0"></span>**7.3.2 Runtime Errors**

<span id="page-30-1"></span>**7.3.3 Production Errors**

There are no production errors.

<span id="page-30-2"></span>**7.3.4 Extended Production Errors**

There are no extended production errors.

c

<span id="page-30-3"></span>**[SWS\_LinSM\_00224] Definiton of runtime errors in module LinSM** d

*Type of error Related error code Error value* Timeout of the callbacks from LinIf LINSM\_E\_CONFIRMATION\_TIMEOUT 0x00

31 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

<span id="page-31-0"></span>**8 API specification**

Following types are used by the LinSM module:

*Module Header File Imported Type* ComM Rte\_ComM\_Type.h ComM\_ModeType Comtype ComStack\_Types.h NetworkHandleType LinIf LinIf.h LinIf\_SchHandleType LinTrcv Lin\_GeneralTypes.h LinTrcv\_TrcvModeType Std Std\_Types.h Std\_ReturnType

Following types are defined by the LinSM module:

*Description* Type used to report the current mode to the BswM

In this chapter all types included from the following modules are listed. The standard AUTOSAR types are defined in the AUTOSAR Specification of Standard Types docu-

<span id="page-31-5"></span>**[SWS\_LinSM\_00219] Definition of imported datatypes of module LinSM** d

Std\_Types.h Std\_VersionInfoType

<span id="page-31-6"></span>**[SWS\_LinSM\_00220] Definition of datatype LinSM\_ModeType** d

*Range* LINSM\_FULL\_COM 0x01 Full communication

LINSM\_NO\_COM 0x02 No communication

32 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

<span id="page-31-1"></span>**8.1 Imported types**

<span id="page-31-3"></span>**8.2 Type definitions**

<span id="page-31-4"></span>**8.2.1 LinSM\_ModeType**

*Kind* Type *Derived from* uint8

*Available via* LinSM.h

*Name* LinSM\_ModeType

<span id="page-31-2"></span>**8.1.1 Standard types**

ment [\[11\]](#page-10-13).

c

c

<span id="page-32-0"></span>**8.2.2 LinSM\_ConfigType**

*Kind* Structure

*Available via* LinSM.h

<span id="page-32-1"></span>**8.3 LinSM API**

<span id="page-32-2"></span>**8.3.1 LinSM\_Init**

*Service Name* LinSM\_Init

*Sync/Async* Synchronous *Reentrancy* Non reentrant

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LinSM.h

*Syntax* void LinSM\_Init (

)

*Description* This function initializes the LinSM.

*Elements*

c

d

c

*Name* LinSM\_ConfigType

<span id="page-32-6"></span>**[SWS\_LinSM\_00221] Definition of datatype LinSM\_ConfigType** d

<span id="page-32-4"></span>implementation specific *Type* –

*Comment* – *Description* Data structure type for the post-build configuration parameters.

This is a list of API calls provided for upper layer modules.

<span id="page-32-3"></span>**[SWS\_LinSM\_00155] Definition of API function LinSM\_Init**

*Upstream requirements:* [SRS\\_BSW\\_00101,](#page-17-3) [SRS\\_BSW\\_00358,](#page-17-4) [SRS\\_BSW\\_00414](#page-17-5)

[const LinSM\\_ConfigType\\*](#page-32-4) ConfigPtr

*Parameters (in)* ConfigPtr Pointer to the LinSM post-build configuration data.

called from the LinSM\_Init function. Other modules may not be initialized.c

<span id="page-32-5"></span>**[SWS\_LinSM\_00151]** dNo other LinSM API or other module's (e.g. LinIf) API shall be

33 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

E\_NOT\_OK - Not possible to perform the request, e.g. not

<span id="page-33-1"></span>**8.3.2 LinSM\_ScheduleRequest**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00369](#page-17-6)

*Service Name* LinSM\_ScheduleRequest

*Service ID [hex]* 0x10

*Parameters (inout)* None *Parameters (out)* None

*Available via* LinSM.h

<span id="page-33-2"></span>**[SWS\_LinSM\_00116]**

shall be returned.c

NOT\_OK.c

*Sync/Async* Asynchronous *Reentrancy* Reentrant

)

*Syntax* Std\_ReturnType LinSM\_ScheduleRequest (

NetworkHandleType network,

*Parameters (in)* network Identification of the LIN channel

The service LinSM\_ScheduleRequest is only applicable for LIN master node.

<span id="page-33-0"></span>**[SWS\_LinSM\_00113] Definition of API function LinSM\_ScheduleRequest**

LinIf\_SchHandleType ScheduleTableIdx

ScheduleTableIdx Index of the scheduled table

initialized.

<span id="page-33-3"></span>**[SWS\_LinSM\_00114]** dIf LinSMDevErrorDetect is enabled: If the network parameter has an invalid value then the error-code LINSM\_E\_NONEXISTENT\_NETWORK shall

<span id="page-33-4"></span>**[SWS\_LinSM\_00115]** dIf LinSMDevErrorDetect is enabled: If the schedule parameter has an invalid value, then the error-code LINSM\_E\_PARAMETER shall be reported to

dIf LinSMDevErrorDetect is enabled: If the state LINSM\_UNINIT is active then the error-code LINSM\_E\_UNINIT shall be reported to the DET module and E\_NOT\_OK

<span id="page-33-5"></span>**[SWS\_LinSM\_10211]** dIf the function LinSM\_ScheduleRequest is called and the state is not LINSM\_FULL\_COM, the LinSM\_ScheduleRequest shall return directly with E\_

34 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

*Return value* Std\_ReturnType E\_OK - Schedule table request has been accepted.

*Description* The upper layer requests a schedule table to be changed on one LIN network.

be reported to the DET module and E\_NOT\_OK shall be returned.c

the DET module and E\_NOT\_OK shall be returned.c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-17-7)

<span id="page-34-3"></span>**[SWS\_LinSM\_00163]** dIf the function LinSM\_ScheduleRequest is called, LinSMOverwritePendingScheduleRequestProcessing is set to FALSE and another schedule request on the same network is pending, the LinSM\_ScheduleRequest shall return di-

<span id="page-34-5"></span>**[SWS\_LinSM\_00165]** dIf the function LinSM\_ScheduleRequest is called, LinSMOverwritePendingScheduleRequestProcessing is set to TRUE and another schedule request on the same network is pending, the pending schedule request shall be overwrit-

<span id="page-34-4"></span>**[SWS\_LinSM\_00241]** dThe function LinSM\_ScheduleRequest shall be available if the

Note: In a pure LIN slave configuration, this function is not available. This depends on

LinSM module is configured as LIN master node on at least one channel.c

<span id="page-34-1"></span>**[SWS\_LinSM\_00117] Definition of API function LinSM\_GetVersionInfo**

Std\_VersionInfoType\* versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

<span id="page-34-2"></span>**[SWS\_LinSM\_00119]** dIf LinSMDevErrorDetect is enabled: If the versioninfo pointer parameter is invalid (e.g. NULL), the error-code LINSM\_E\_PARAM\_POINTER shall be

35 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

reported to the DET module and E\_NOT\_OK shall be returned.c

ten with the new schedule request and return with E\_OK.c

the configuration parameters LinSMNodeType.

<span id="page-34-0"></span>**8.3.3 LinSM\_GetVersionInfo**

d

c

*Upstream requirements:* [SRS\\_BSW\\_00407](#page-17-8)

*Service Name* LinSM\_GetVersionInfo

*Service ID [hex]* 0x02

*Return value* None *Description* – *Available via* LinSM.h

*Sync/Async* Synchronous *Reentrancy* Reentrant *Parameters (in)* None *Parameters (inout)* None

*Syntax* void LinSM\_GetVersionInfo (

)

rectly with E\_NOT\_OK.c

<span id="page-35-0"></span>**8.3.4 LinSM\_GetCurrentComMode**

*Upstream requirements:* [SRS\\_BSW\\_00369](#page-17-6)

*Service Name* LinSM\_GetCurrentComMode

)

*Return value* Std\_ReturnType E\_OK - Ok

*Description* Function to query the current communication mode.

*Service ID [hex]* 0x11

*Parameters (inout)* None

*Available via* LinSM.h

<span id="page-35-2"></span>**[SWS\_LinSM\_00125]**

shall be returnedc

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-17-7)

COMMUNICATION shall be returned.c

COMMUNICATION shall be returned.c

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType LinSM\_GetCurrentComMode (

*Parameters (in)* network Identification of the LIN channel

be reported to the DET module and E\_NOT\_OK shall be returned.c

reported to the DET module and E\_NOT\_OK shall be returned.c

NetworkHandleType network, ComM\_ModeType\* mode

d

c

<span id="page-35-1"></span>**[SWS\_LinSM\_00122] Definition of API function LinSM\_GetCurrentComMode**

*Parameters (out)* mode Returns the active mode, see ComM\_ModeType for descriptions of the modes

initialized.

<span id="page-35-3"></span>**[SWS\_LinSM\_00123]** dIf LinSMDevErrorDetect is enabled: If the network parameter has an invalid value, then the error-code LINSM\_E\_NONEXISTENT\_NETWORK shall

<span id="page-35-4"></span>**[SWS\_LinSM\_00124]** dIf LinSMDevErrorDetect is enabled: If the mode pointer parameter is invalid (e.g. NULL), then the error-code LINSM\_E\_PARAM\_POINTER shall be

dIf LinSMDevErrorDetect is enabled: If the state LINSM\_UNINIT is active, then the error-code LINSM\_E\_UNINIT shall be reported to the DET module and E\_NOT\_OK

<span id="page-35-5"></span>**[SWS\_LinSM\_00180]** dIf active state is LINSM\_NO\_COM the state COMM\_NO\_

<span id="page-35-6"></span>**[SWS\_LinSM\_00181]** dIf active state is LINSM\_FULL\_COM the state COMM\_FULL\_

36 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

E\_NOT\_OK - Not possible to perform the request, e.g. not

E\_NOT\_OK - Not possible to perform the request, e.g. not

The mode switch will not be made instant. The LinSM will notify the caller when mode transition

<span id="page-36-3"></span>**[SWS\_LinSM\_00182]** dIf active state is LINSM\_UNINIT the state COMM\_NO\_COM-MUNICATION shall be returned. This is also captured above when the DET is enabled.

Note that COMM\_SILENT\_COMMUNICATION is not used by the LinSM module.

<span id="page-36-1"></span>**[SWS\_LinSM\_00126] Definition of API function LinSM\_RequestComMode**

This is to be defensive.c

d

c

<span id="page-36-0"></span>**8.3.5 LinSM\_RequestComMode**

*Upstream requirements:* [SRS\\_BSW\\_00369](#page-17-6)

*Service Name* LinSM\_RequestComMode

)

*Service ID [hex]* 0x12

*Parameters (inout)* None *Parameters (out)* None

*Available via* LinSM.h

*Sync/Async* Asynchronous *Reentrancy* Reentrant

*Syntax* Std\_ReturnType LinSM\_RequestComMode (

ComM\_ModeType mode

*Parameters (in)* network Identification of the LIN channel

*Return value* Std\_ReturnType E\_OK - Request accepted

*Description* Requesting of a communication mode.

is made.

DET module and E\_NOT\_OK shall be returned.c

NetworkHandleType network,

mode Request mode

be reported to the DET module and E\_NOT\_OK shall be returned.c

initialized.

<span id="page-36-2"></span>**[SWS\_LinSM\_00127]** dIf LinSMDevErrorDetect is enabled: If the network parameter has an invalid value, then the error-code LINSM\_E\_NONEXISTENT\_NETWORK shall

<span id="page-36-4"></span>**[SWS\_LinSM\_00191]** dIf LinSMDevErrorDetect is enabled: If the mode parameter has an invalid value, then the error-code LINSM\_E\_PARAMETER shall be reported to the

37 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

<span id="page-37-3"></span>**[SWS\_LinSM\_00128]**

shall be returned.c

the return value is E\_OK.

ComMode.c

d

processing the state machine.

<span id="page-37-0"></span>**8.4 Scheduled functions**

<span id="page-37-1"></span>**8.4.1 LinSM\_MainFunction**

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-17-7)

tion shall return E\_NOT\_OK directly without actionc

dIf LinSMDevErrorDetect is enabled: If the state LINSM\_UNINIT is active, then the error-code LINSM\_E\_UNINIT shall be reported to the DET module and E\_NOT\_OK

<span id="page-37-4"></span>**[SWS\_LinSM\_00183]** dIf COMM\_SILENT\_COMMUNICATION is requested the func-

<span id="page-37-5"></span>**[SWS\_LinSM\_00223]** dLinSM\_RequestComMode shall store the requested mode, if

The next activation of the LinSM\_MainFunction will then process this request when

Note, that the state machine definition in section refers to this stored request as req

This function is directly called by the Basic Software Scheduler module. The following

There is no dependency to other main functions. This main function may be executed without considering other main functions. But scheduling the different main functions

5

38 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

<span id="page-37-2"></span>**[SWS\_LinSM\_00156] Definition of scheduled function LinSM\_MainFunction**

This chapter lists the functions that are called with a fixed period.

function has no return value, no parameter and is non-reentrant.

*Description* Periodic function that runs the timers of different request timeouts

intelligent will minimize execution time and jitter.

*Upstream requirements:* [SRS\\_BSW\\_00373](#page-17-9)

*Syntax* void LinSM\_MainFunction ( void )

*Service Name* LinSM\_MainFunction

*Service ID [hex]* 0x30

4

Design hint: The function LinSM\_MainFunction may be interrupted by other functions. It should be assured that the timers operated by this function are protected so that they

<span id="page-38-4"></span>**[SWS\_LinSM\_00157]** dThe LinSM\_MainFunction shall handle the timers that are attached to the functions LinIf\_GotoSleep, LinIf\_Wakeup or LinIf\_ScheduleRequest (see

The callback LinSM\_ScheduleRequestConfirmation is only applicable for LIN master

<span id="page-38-0"></span>**[SWS\_LinSM\_00129] Definition of callback function LinSM\_ScheduleRequest**

behave correctly (e.g. by using critical sections if necessary).

*Available via* SchM\_LinSm.h

c

paragraph)c

node.

c

**Confirmation** d

*Service ID [hex]* 0x20

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LinSM.h

be reported to the DET module.c

*Sync/Async* Synchronous *Reentrancy* Reentrant

<span id="page-38-1"></span>**8.5 LinSM callbacks**

<span id="page-38-2"></span>**8.5.1 LinSM\_ScheduleRequestConfirmation**

*Service Name* LinSM\_ScheduleRequestConfirmation

)

*Syntax* void LinSM\_ScheduleRequestConfirmation (

*Parameters (in)* network Identification of the LIN channel

NetworkHandleType network,

LinIf\_SchHandleType ScheduleTableIdx

ScheduleTableIdx Index of the scheduled table

*Description* The LinIf module will call this callback when the new requested schedule table is active.

<span id="page-38-3"></span>**[SWS\_LinSM\_00130]** dIf LinSMDevErrorDetect is enabled: If the network parameter has an invalid value, then the error-code LINSM\_E\_NONEXISTENT\_NETWORK shall

39 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

<span id="page-39-1"></span>**[SWS\_LinSM\_00131]**

one channel.c

d

c

ule.c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-17-7)

the configuration parameters LinSMNodeType.

<span id="page-39-0"></span>**8.5.2 LinSM\_GotoSleepIndication**

*Service Name* LinSM\_GotoSleepIndication

)

*Reentrancy* Reentrant for different Channels

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LinSM.h

be reported to the DET module.c

*Sync/Async* Synchronous

*Syntax* void LinSM\_GotoSleepIndication (

dIf LinSMDevErrorDetect is enabled: If the state LINSM\_UNINIT is active, then the

<span id="page-39-4"></span>**[SWS\_LinSM\_00242]** dThe callback function LinSM\_ScheduleRequestConfirmation shall be available if the LinSM module is configured as LIN master node on at least

Note: In a pure LIN slave configuration, this function is not available. This depends on

<span id="page-39-5"></span>**[SWS\_LinSM\_91000] Definition of callback function LinSM\_GotoSleepIndication**

*Description* The LinIf will call this callback when the go to sleep command is received on the network or a

<span id="page-39-2"></span>**[SWS\_LinSM\_00239]** dIf LinSMDevErrorDetect is enabled: If the network parameter has an invalid value, then the error-code LINSM\_E\_NONEXISTENT\_NETWORK shall

<span id="page-39-3"></span>**[SWS\_LinSM\_00240]** dIf LinSMDevErrorDetect is enabled: If the state LINSM\_ UNINIT is active, then the error-code LINSM\_E\_UNINIT shall be reported to DET mod-

40 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

The callback LinSM\_GotoSleepIndication is only applicable for LIN slave node.

NetworkHandleType Channel

*Parameters (in)* Channel Identification of the LIN channel

Only applicable for LIN slave nodes.

bus idle timeout occurs.

error-code LINSM\_E\_UNINIT shall be reported to DET module.c

<span id="page-40-4"></span>**[SWS\_LinSM\_00243]** dThe callback function LinSM\_GotoSleepIndication shall be available if the LinSM module is configured as LIN slave node on at least one channel.c

Note: In a pure LIN master configuration, this function is not available. This depends

<span id="page-40-2"></span>**[SWS\_LinSM\_00135] Definition of callback function LinSM\_GotoSleepConfirma-**

*Description* The LinIf will call this callback when the go to sleep command is sent successfully or not sent

<span id="page-40-3"></span>**[SWS\_LinSM\_00136]** dIf LinSMDevErrorDetect is enabled: If the network parameter has an invalid value, then the error-code LINSM\_E\_NONEXISTENT\_NETWORK shall

dIf LinSMDevErrorDetect is enabled: If the state LINSM\_UNINIT is active, then the

41 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

error-code LINSM\_E\_UNINIT shall be reported to the DET module.c

success True if goto sleep was successfully sent, false otherwise

on the configuration parameters LinSMNodeType.

<span id="page-40-0"></span>**8.5.3 LinSM\_GotoSleepConfirmation**

*Service Name* LinSM\_GotoSleepConfirmation

)

*Service ID [hex]* 0x22

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LinSM.h

be reported to the DET module.c

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-17-7)

<span id="page-40-1"></span>**[SWS\_LinSM\_00137]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void LinSM\_GotoSleepConfirmation (

boolean success

*Parameters (in)* network Identification of the LIN channel

successfully on the network.

NetworkHandleType network,

**tion** d

c

<span id="page-41-0"></span>**8.5.4 LinSM\_WakeupConfirmation**

*Service Name* LinSM\_WakeupConfirmation

)

*Service ID [hex]* 0x21

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* LinSM.h

be reported to the DET module.c

<span id="page-41-1"></span>**8.6 Mandatory Interfaces**

*Upstream requirements:* [SRS\\_BSW\\_00406](#page-17-7)

<span id="page-41-2"></span>**[SWS\_LinSM\_00134]**

*Sync/Async* Synchronous *Reentrancy* Reentrant

*Syntax* void LinSM\_WakeupConfirmation (

boolean success

*Parameters (in)* network Identification of the LIN channel

successfully on the network.

NetworkHandleType network,

d

c

<span id="page-41-3"></span>**[SWS\_LinSM\_00132] Definition of callback function LinSM\_WakeupConfirmation**

*Description* The LinIf will call this callback when the wake up signal command is sent not successfully/

<span id="page-41-4"></span>**[SWS\_LinSM\_00133]** dIf LinSMDevErrorDetect is enabled: If the network parameter has an invalid value, then the error-code LINSM\_E\_NONEXISTENT\_NETWORK shall

dIf LinSMDevErrorDetect is enabled: If the state LINSM\_UNINIT is active, then the

This chapter defines all interfaces that are required to fulfill the core functionality.

42 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

error-code LINSM\_E\_UNINIT shall be reported to the DET module.c

success True if wakeup was successfully sent, false otherwise

active schedule table for a specific LIN channel.

Only applicable for ComM channels with ComMNm Variant set to SLAVE\_ACTIVE or SLAVE\_PASSIVE. E.g. LIN slaves (ComMNMVariant = SLAVE\_ ACTIVE) or Ethernet channels with OA TC10 compliant Ethernet hardware which act as passive communication slave (ComMNMVariant = SLAVE\_ PASSIVE and EthTrcvActAsSlavePassiveEnabled

corresponding Bus State Manager. ComM shall propagate the indicated state to the users with

been configured then this callout shall be called.

means of the RTE and BswM.

Only used for LIN master nodes.

that the actual bus mode is Bus-Sleep.

set to TRUE)

selected channel.

<span id="page-42-2"></span>**[SWS\_LinSM\_00229] Definition of mandatory interfaces required by module Lin**

BswM\_LinSM\_CurrentSchedule BswM\_LinSM.h Function called by LinSM to indicate the currently

ComM\_BusSM\_ModeIndication ComM.h Indication of the actual bus mode by the

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

LinIf\_GotoSleep LinIf.h Initiates a transition into the Sleep Mode on the

This chapter defines all interfaces, which are required to fulfill an optional functionality

<span id="page-42-1"></span>**[SWS\_LinSM\_00138] Definition of optional interfaces requested by module Lin**

LinIf\_SetTrcvMode LinIf.h Set the given LIN transceiver to the given mode.

43 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

Det\_ReportError Det.h Service to report development errors.

LinIf\_ScheduleRequest LinIf.h Requests a schedule table to be executed.

LinIf\_Wakeup LinIf.h Initiates the wake up process.

*API Function Header File Description*

BswM\_LinSM\_CurrentState BswM\_LinSM.h Function called by LinSM to indicate its current state. ComM\_BusSM\_BusSleepMode ComM.h Notification of the corresponding Bus State Manager

*API Function Header File Description*

**SM** d

c

<span id="page-42-0"></span>**8.7 Optional Interfaces**

of the module.

**SM** d

c

<span id="page-43-0"></span>**8.8 Configurable Interfaces**

44 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

No configurable interfaces.

<span id="page-44-0"></span>**9 Sequence diagrams**

<span id="page-44-1"></span>**9.1 Goto-sleep process**

This chapter is only applicable for LIN master nodes.

sleep command has been sent successfully on the bus.

[mode=NO\_COM]:LinSM\_RequestComMode(network, mode)

[mode=NO\_COM]:ComM\_BusSM\_ModeIndication(Channel, ComMode)

[mode=NO\_COM]:BswM\_LinSM\_CurrentState(Network, CurrentState)

«module» ComM

UML diagram.

shown.

<span id="page-44-2"></span>**9.1.1 Master**

«module» BswM

This chapter will show use-cases for LIN communication and API usage. As the communication is in real-time it is not easy to show the real-time behavior in the UML dynamic diagrams. It is advisable to read the corresponding descriptive text to each

To show the behavior of the modules in the different use-cases, there are local function calls made to show what is done and when to get information. It is not mandatory to use these local functions; they are here just to make the use-cases more understandable.

Note that all parameters and return types are left out to make the diagrams easier to read and understand. If needed for clarification the parameter value or return value are

This use-case shows the transition into the LINSM\_NO\_COM state when the goto-

**Figure 9.1: Goto-sleep command process (Master)**

45 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

«module» LinSM

start\_timer()

AUTOSAR CP R24-11

«module» LinIf

LinSM\_GotoSleepConfirmation(network, success)

LinIf\_GotoSleep(Channel): Std\_ReturnType

setmode LINSM\_NO\_COM()

stop\_timer()

<span id="page-45-0"></span>**9.1.2 Slave**

«module» BswM

This chapter is only applicable for LIN slave nodes.

[mode=NO\_COM]:

LinSM\_RequestComMode(network, mode)

ComM\_BusSM\_BusSleepMode(Channel)

[mode=NO\_COM]:ComM\_BusSM\_ModeIndication(Channel, ComMode)

**Figure 9.2: - Goto-sleep-command process (Slave)**

The Figure [9.3](#page-46-1) shows the internal wakeup. A wakeup is requested from module above

46 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

[mode=NO\_COM]:BswM\_LinSM\_CurrentState(Network, CurrentState)

<span id="page-45-1"></span>**9.2 Internal wake up**

the LinSM.

«module» ComM

This use-case shows the transition into the LINSM\_NO\_COM state when the gotosleep command has been received on the bus when no communication is requested.

> «module» LinSM

> > stop\_timer()

setmode LINSM\_NO\_COM()

start\_timer()

LinSM\_GotoSleepIndication(Channel)

LinIf\_GotoSleep(Channel): Std\_ReturnType

LinSM\_GotoSleepConfirmation(network, success)

requestedmode LINSM\_NO\_COM()

AUTOSAR CP R24-11

«module» LinIf

<span id="page-46-1"></span>**Figure 9.3: - Internal wake up**

Figure [9.4](#page-47-0) shows the use-cases of switching the schedule table when the LinSM ac-

47 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

<span id="page-46-0"></span>**9.3 Schedule switch (Master only)**

cepts the request.

This chapter is only applicable for LIN master nodes.

<span id="page-47-0"></span>**Figure 9.4: Schedule Table switch**

48 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

<span id="page-48-0"></span>**10 Configuration specification**

<span id="page-48-1"></span>**10.1 How to read this chapter**

<span id="page-48-2"></span>**10.2 Containers and configuration parameters**

sector may be reflashed after the ECU is placed in the vehicle.

of the parameters describe Chapters [7](#page-18-0) and Chapter [8.](#page-31-0)

tainers.

module.

SM.

SWS\_BSWGeneral.

<span id="page-48-3"></span>**10.2.1 Configuration Tool**

*Upstream requirements:* [SRS\\_BSW\\_00167](#page-17-10)

<span id="page-48-4"></span>**10.3 LinSM\_Configuration**

The paragraph defines the LinSM configuration.

<span id="page-48-5"></span>**[SWS\_LinSM\_00073]**

tion is enabled.c

In general, this chapter defines configuration parameters and their clustering into con-

The chapter [10.3](#page-48-4) specifies the structure (containers) and the parameters of the LinSM

For details refer to the chapter 10.1 "Introduction to configuration specification" in

he following chapters summarize all configuration parameters. The detailed meanings

Example: The LinSM\_Configuration is placed in a specific Flash sector. This flash

A configuration tool will create a configuration structure that is understood by the Lin

dThe LinSM module shall not make any consistency check of the configuration in runtime in production software. It may, however, be done if the Development Error Detec-

49 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

<span id="page-49-0"></span>**10.3.1 LinSM**

**Included Containers**

<span id="page-49-1"></span>**10.3.2 LinSMConfigSet**

**Container Name** LinSMConfigSet

**Parent Container** [LinSM](#page-49-3)

**Configuration Parameters**

**Included Parameters**

**Included Containers**

c

c

**Set** d

**Module Name** LinSM

**Post-Build Variant Support** true

**[ECUC\_LinSM\_00209] Definition of EcucModuleDef LinSM** d

**Description** Configuration of the Lin State Manager module.

**Container Name Multiplicity Scope / Dependency**

**Supported Config Variants** VARIANT-LINK-TIME, VARIANT-POST-BUILD, VARIANT-PRE-COMPILE

[LinSMConfigSet](#page-49-2) 1 This container contains the configuration parameters and sub

**[ECUC\_LinSM\_00207] Definition of EcucParamConfContainerDef LinSMConfig**

**Description** This container contains the configuration parameters and sub containers of the

<span id="page-49-2"></span>AUTOSAR LinSm module.

[LinSMModeRequestRepetitionMax](#page-50-1) 1 [\[ECUC\\_LinSM\\_00208\]](#page-50-2) [LinSMOverwritePendingScheduleRequest](#page-50-3) 1 [\[ECUC\\_LinSM\\_00212\]](#page-50-0)

[LinSMChannel](#page-51-1) 1..\* Describes each LIN channel the LinSM is connected to.

50 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

Manager module.

[LinSMGeneral](#page-53-1) 1 This container contains general parameters of LIN State

<span id="page-49-3"></span>containers of the AUTOSAR LinSm module.

<span id="page-50-2"></span>**[ECUC\_LinSM\_00208] Definition of EcucIntegerParamDef LinSMModeRequest**

**Description** Specifies the maximum amount of wakeup repetitions without a respective wakeup

<span id="page-50-0"></span>**[ECUC\_LinSM\_00212] Definition of EcucBooleanParamDef LinSMOverwrite**

**Description** Select the handling of a pending schedule requests processing, if a new schedule

**Post-build time** –

**Post-build time** –

51 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

the silence-after-wakeup is started.

<span id="page-50-1"></span>confirmation from the LinIf module until the LinSM module reports a runtime Error to DET. In case the channel is configured as slave it also specifies after how many retries

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

• FALSE: Reject a new schedule request, if a schedule request processing is pending. • TRUE: Overwrite a pending request processing with the new schedule request.

<span id="page-50-3"></span>VARIANT-POST-BUILD

VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**RepetitionMax** d

**Parameter Name** LinSMModeRequestRepetitionMax

**Parameter Name** LinSMOverwritePendingScheduleRequest

request is requested.

**Parent Container** [LinSMConfigSet](#page-49-2)

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Value Configuration Class**

c

c

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Parent Container** [LinSMConfigSet](#page-49-2)

**Type** EcucBooleanParamDef

**PendingScheduleRequest** d

**Multiplicity** 1

**Multiplicity Configuration Class**

**Value Configuration Class**

**Default value** false

**Scope / Dependency** scope: local

<span id="page-51-2"></span>configuration. Moreover, the PDU groups are located in the COM configuration. Note that there are two references to PDU groups. The simple reason is that a PDU group is only allowed to contain one direction (TX or RX). Only applicable to LIN master nodes.

VARIANT-POST-BUILD

**[ECUC\_LinSM\_00142] Definition of EcucParamConfContainerDef LinSMChannel**

[LinSMSchedule](#page-55-1) 0..\* The schedule references to a schedule that is located in the LinIf

<span id="page-51-3"></span>**[ECUC\_LinSM\_00144] Definition of EcucFloatParamDef LinSMConfirmation**

**Description** Wakeup Confirmation Timeout in seconds. The timeout must be longer than a wakeup command on the bus (i.e. it is bit rate dependent).

**Post-build time** –

52 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Description** Describes each LIN channel the LinSM is connected to.

**Parameter Name Multiplicity ECUC ID**

**Container Name Multiplicity Scope / Dependency**

**Parameter Name** LinSMConfirmationTimeout

**Parent Container** [LinSMChannel](#page-51-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

[LinSMConfirmationTimeout](#page-51-2) 1 [\[ECUC\\_LinSM\\_00144\]](#page-51-3) [LinSMNodeType](#page-52-0) 1 [\[ECUC\\_LinSM\\_00211\]](#page-52-1) [LinSMSilenceAfterWakeupTimeout](#page-52-2) 0..1 [\[ECUC\\_LinSM\\_00210\]](#page-52-3) [LinSMTransceiverPassiveMode](#page-52-4) 0..1 [\[ECUC\\_LinSM\\_00202\]](#page-52-5) [LinSMComMNetworkHandleRef](#page-53-2) 1 [\[ECUC\\_LinSM\\_00145\]](#page-53-3)

<span id="page-51-0"></span>**10.3.3 LinSMChannel**

**Configuration Parameters**

**Included Parameters**

**Included Containers**

<span id="page-51-1"></span>**Container Name** LinSMChannel **Parent Container** [LinSMConfigSet](#page-49-2)

d

c

c

**Timeout** d

<span id="page-52-1"></span>**[ECUC\_LinSM\_00211] Definition of EcucEnumerationParamDef LinSMNodeType**

<span id="page-52-0"></span>SLAVE Slave node

<span id="page-52-3"></span>**[ECUC\_LinSM\_00210] Definition of EcucFloatParamDef LinSMSilenceAfter**

**Description** Timeout in seconds after a failed wakeup sequence until a new wakeup process is

**Post-build time** –

<span id="page-52-5"></span>**[ECUC\_LinSM\_00202] Definition of EcucBooleanParamDef LinSMTransceiver**

**Description** Selects STANDBY (true) or SLEEP (false) transceiver mode when entering LINSM\_

<span id="page-52-4"></span>5

53 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

parameter LinSMNodeType.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

dependency: This parameter is only applicable for LIN slave nodes, depending on

VARIANT-POST-BUILD

**Link time** –

**Post-build time** –

**Pre-compile time** X All Variants

d

c

c

**Parameter Name** LinSMNodeType **Parent Container** [LinSMChannel](#page-51-1)

**Type** EcucEnumerationParamDef

**Parameter Name** LinSMSilenceAfterWakeupTimeout

<span id="page-52-2"></span>started.

**Multiplicity** 1

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [LinSMChannel](#page-51-1)

**Type** EcucFloatParamDef

**Multiplicity** 0..1

**Range** [0 .. INF] **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** LinSMTransceiverPassiveMode

NO\_COM.

**Parent Container** [LinSMChannel](#page-51-1)

**Multiplicity** 0..1

**Value Configuration Class**

**WakeupTimeout** d

**Value Configuration Class**

**PassiveMode** d

**Description** Specifies the LIN node type of this channel.

**Range** MASTER Master node

VARIANT-POST-BUILD

VARIANT-POST-BUILD

VARIANT-POST-BUILD

4

**Post-build time** –

**Post-build time** –

<span id="page-53-3"></span>**[ECUC\_LinSM\_00145] Definition of EcucReferenceDef LinSMComMNetworkHan-**

**Description** Unique handle to identify one certain LIN network. Reference to one of the network

<span id="page-53-2"></span>handles configured in the ComM.

<span id="page-53-1"></span>**Post-build time** –

**[ECUC\_LinSM\_00139] Definition of EcucParamConfContainerDef LinSMGeneral**

54 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

**Description** This container contains general parameters of LIN State Manager module.

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME,

**Type** EcucBooleanParamDef

**Default value** – **Post-Build Variant Multiplicity** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [LinSMChannel](#page-51-1)

**Multiplicity** 1

**Value Configuration Class**

<span id="page-53-0"></span>**10.3.4 LinSMGeneral**

**Configuration Parameters**

**Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** LinSMGeneral **Parent Container** [LinSM](#page-49-3)

**Parameter Name** LinSMComMNetworkHandleRef

**Type** Symbolic name reference to ComMChannel

**Multiplicity Configuration Class**

**Value Configuration Class**

c

c

d

**dleRef** d

**Included Parameters**

**No Included Containers**

**Parameter Name** LinSMDevErrorDetect **Parent Container** [LinSMGeneral](#page-53-1)

**Type** EcucBooleanParamDef

**Parameter Name** LinSMMainProcessingPeriod

**Description** Fixed period that the MainFunction shall be called.

**Multiplicity** 1

**Value Configuration Class**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parent Container** [LinSMGeneral](#page-53-1)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Value Configuration Class**

**Range** ]0 .. INF[ **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

c

c

c

**Period** d

**tect** d

**Parameter Name Multiplicity ECUC ID**

[LinSMDevErrorDetect](#page-54-0) 1 [\[ECUC\\_LinSM\\_00206\]](#page-54-1) [LinSMMainProcessingPeriod](#page-54-2) 1 [\[ECUC\\_LinSM\\_00141\]](#page-54-3) [LinSMVersionInfoApi](#page-55-2) 1 [\[ECUC\\_LinSM\\_00140\]](#page-55-3)

**Description** Switches the development error detection and notification on or off.

<span id="page-54-1"></span>**[ECUC\_LinSM\_00206] Definition of EcucBooleanParamDef LinSMDevErrorDe-**

<span id="page-54-0"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Link time** –

<span id="page-54-2"></span>**Post-build time** –

<span id="page-54-3"></span>**[ECUC\_LinSM\_00141] Definition of EcucFloatParamDef LinSMMainProcessing**

**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

55 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

**Pre-compile time** X All Variants

<span id="page-55-3"></span>**[ECUC\_LinSM\_00140] Definition of EcucBooleanParamDef LinSMVersionInfoApi**

<span id="page-55-2"></span>**Pre-compile time** X All Variants

**Link time** –

**Post-build time** –

**[ECUC\_LinSM\_00146] Definition of EcucParamConfContainerDef LinSMSched-**

<span id="page-55-1"></span>Moreover, the PDU groups are located in the COM configuration. Note that there are two references to PDU groups. The simple reason is that a PDU group is only allowed

to contain one direction (TX or RX). Only applicable to LIN master nodes.

**Description** The schedule references to a schedule that is located in the LinIf configuration.

**Parameter Name Multiplicity ECUC ID**

[LinSMScheduleIndex](#page-56-1) 1 [\[ECUC\\_LinSM\\_00001\]](#page-56-2) [LinSMScheduleIndexRef](#page-56-3) 1 [\[ECUC\\_LinSM\\_00149\]](#page-56-4)

56 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

**Description** Switches the LinSM\_GetVersionInfo function ON or OFF.

d

c

**ule** d

c

**Parameter Name** LinSMVersionInfoApi **Parent Container** [LinSMGeneral](#page-53-1)

**Type** EcucBooleanParamDef

**Multiplicity** 1

**Value Configuration Class**

<span id="page-55-0"></span>**10.3.5 LinSMSchedule**

**Configuration Parameters**

**Included Parameters**

**No Included Containers**

**Default value** false **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Container Name** LinSMSchedule **Parent Container** [LinSMChannel](#page-51-1)

<span id="page-56-2"></span>**[ECUC\_LinSM\_00001] Definition of EcucIntegerParamDef LinSMScheduleIndex**

**Description** This index parameter can be used by the BswM as a SymbolicNameReference target.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Link time** –

**Post-build time** –

<span id="page-56-4"></span>**[ECUC\_LinSM\_00149] Definition of EcucReferenceDef LinSMScheduleIndexRef**

For details refer to the chapter 10.3 "Published Information" in [\[3,](#page-10-5) General Require-

57 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

<span id="page-56-3"></span>**Pre-compile time** X VARIANT-PRE-COMPILE **Link time** X VARIANT-LINK-TIME

**Post-build time** X VARIANT-POST-BUILD

withAuto = true

**Description** Reference to a schedule table in the LinIf configuration

**Type** Symbolic name reference to LinIfScheduleTable

<span id="page-56-1"></span>The LinSM just forwards the request from the BswM to LinIf. Note that the value of the

LinSMScheduleIndex shall be the same as the value from the LinIf.

**Pre-compile time** X All Variants

d

c

d

c

**Parameter Name** LinSMScheduleIndex **Parent Container** [LinSMSchedule](#page-55-1)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Parameter Name** LinSMScheduleIndexRef

**Parent Container** [LinSMSchedule](#page-55-1)

**Multiplicity** 1

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

<span id="page-56-0"></span>**10.4 Published Information**

ments on Basic Software Modules].

**Value Configuration Class**

<span id="page-57-1"></span>**A Not applicable requirements**

dThese requirements are not applicable to this specification.c

<span id="page-57-2"></span>**A.1 Change history of AUTOSAR traceable items**

*Upstream requirements:* SRS\_BSW\_00404, SRS\_BSW\_00405, SRS\_BSW\_00170, SRS\_BSW\_-

SRS\_Lin\_01560, SRS\_Lin\_01577, SRS\_BSW\_00438

Please note that the lists in this chapter also include traceable items that have been removed from the specification in a later version. These items do not appear as hyper-

<span id="page-57-3"></span>**A.2 Traceable item history of this document according to AU-**

[\[SWS\\_LinSM\\_00001\]](#page-12-1) [\[SWS\\_LinSM\\_00002\]](#page-15-5) [\[SWS\\_LinSM\\_00005\]](#page-15-6) [\[SWS\\_LinSM\\_-](#page-15-7) [00013\]](#page-15-7) [\[SWS\\_LinSM\\_00019\]](#page-18-2) [\[SWS\\_LinSM\\_00020\]](#page-18-3) [\[SWS\\_LinSM\\_00021\]](#page-18-4) [\[SWS\\_-](#page-21-2) [LinSM\\_00022\]](#page-21-2) [\[SWS\\_LinSM\\_00024\]](#page-21-3) [\[SWS\\_LinSM\\_00025\]](#page-21-4) [\[SWS\\_LinSM\\_00026\]](#page-22-1) [\[SWS\\_LinSM\\_00027\]](#page-22-2) [\[SWS\\_LinSM\\_00028\]](#page-22-3) [\[SWS\\_LinSM\\_00032\]](#page-23-2) [\[SWS\\_LinSM\\_-](#page-23-3) [00033\]](#page-23-3) [\[SWS\\_LinSM\\_00035\]](#page-24-1) [\[SWS\\_LinSM\\_00036\]](#page-24-2) [\[SWS\\_LinSM\\_00043\]](#page-21-5) [\[SWS\\_-](#page-24-3) [LinSM\\_00046\]](#page-24-3) [\[SWS\\_LinSM\\_00047\]](#page-26-1) [\[SWS\\_LinSM\\_00049\]](#page-26-2) [\[SWS\\_LinSM\\_00053\]](#page-29-3) [\[SWS\\_LinSM\\_00073\]](#page-48-5) [\[SWS\\_LinSM\\_00079\]](#page-25-3) [\[SWS\\_LinSM\\_00085\]](#page-12-2) [\[SWS\\_LinSM\\_-](#page-12-3) [00086\]](#page-12-3) [\[SWS\\_LinSM\\_00100\]](#page-27-1) [SWS\_LinSM\_00101] [\[SWS\\_LinSM\\_00102\]](#page-27-2) [SWS\_- LinSM\_00103] [\[SWS\\_LinSM\\_00105\]](#page-12-4) [\[SWS\\_LinSM\\_00113\]](#page-33-0) [\[SWS\\_LinSM\\_00114\]](#page-33-3) [\[SWS\\_LinSM\\_00115\]](#page-33-4) [\[SWS\\_LinSM\\_00116\]](#page-33-2) [\[SWS\\_LinSM\\_00117\]](#page-34-1) [\[SWS\\_LinSM\\_-](#page-34-2) [00119\]](#page-34-2) [\[SWS\\_LinSM\\_00122\]](#page-35-1) [\[SWS\\_LinSM\\_00123\]](#page-35-3) [\[SWS\\_LinSM\\_00124\]](#page-35-4) [\[SWS\\_-](#page-35-2) [LinSM\\_00125\]](#page-35-2) [\[SWS\\_LinSM\\_00126\]](#page-36-1) [\[SWS\\_LinSM\\_00127\]](#page-36-2) [\[SWS\\_LinSM\\_00128\]](#page-37-3) [\[SWS\\_LinSM\\_00129\]](#page-38-0) [\[SWS\\_LinSM\\_00130\]](#page-38-3) [\[SWS\\_LinSM\\_00131\]](#page-39-1) [\[SWS\\_LinSM\\_-](#page-41-3) [00132\]](#page-41-3) [\[SWS\\_LinSM\\_00133\]](#page-41-4) [\[SWS\\_LinSM\\_00134\]](#page-41-2) [\[SWS\\_LinSM\\_00135\]](#page-40-2) [\[SWS\\_-](#page-40-3) [LinSM\\_00136\]](#page-40-3) [\[SWS\\_LinSM\\_00137\]](#page-40-1) [\[SWS\\_LinSM\\_00138\]](#page-42-1) [\[SWS\\_LinSM\\_00151\]](#page-32-5) [\[SWS\\_LinSM\\_00152\]](#page-21-6) [\[SWS\\_LinSM\\_00154\]](#page-27-3) [\[SWS\\_LinSM\\_00155\]](#page-32-3) [\[SWS\\_LinSM\\_-](#page-37-2) [00156\]](#page-37-2) [\[SWS\\_LinSM\\_00157\]](#page-38-4) [\[SWS\\_LinSM\\_00159\]](#page-27-4) [\[SWS\\_LinSM\\_00160\]](#page-21-7) [\[SWS\\_-](#page-21-8)

58 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

00399, SRS\_BSW\_00400, SRS\_BSW\_00375, SRS\_BSW\_00416, SRS\_BSW\_00437, SRS\_BSW\_00168, SRS\_BSW\_00425, SRS\_BSW\_- 00432, SRS\_BSW\_00433, SRS\_BSW\_00422, SRS\_BSW\_00417, SRS\_BSW\_00161, SRS\_BSW\_00162, SRS\_BSW\_00005, SRS\_BSW\_- 00415, SRS\_BSW\_00343, SRS\_BSW\_00439, SRS\_BSW\_00359, SRS\_BSW\_00360, SRS\_BSW\_00331, SRS\_BSW\_00010, SRS\_- BSW\_00333, SRS\_BSW\_00321, SRS\_BSW\_00341, SRS\_Lin\_01590,

<span id="page-57-0"></span>**[SWS\_LinSM\_NA\_00211]**

links in the document.

**TOSAR Release R22-11**

<span id="page-57-4"></span>**A.2.1 Added Specification Items in R22-11**

[LinSM\\_00161\]](#page-21-8) [\[SWS\\_LinSM\\_00162\]](#page-27-5) [\[SWS\\_LinSM\\_00163\]](#page-34-3) [\[SWS\\_LinSM\\_00164\]](#page-29-4) [\[SWS\\_LinSM\\_00166\]](#page-22-4) [\[SWS\\_LinSM\\_00168\]](#page-25-4) [SWS\_LinSM\_00170] [SWS\_LinSM\_- 00172] [\[SWS\\_LinSM\\_00173\]](#page-18-5) [\[SWS\\_LinSM\\_00175\]](#page-27-6) [\[SWS\\_LinSM\\_00176\]](#page-26-3) [\[SWS\\_-](#page-24-4) [LinSM\\_00177\]](#page-24-4) [\[SWS\\_LinSM\\_00178\]](#page-26-4) [\[SWS\\_LinSM\\_00180\]](#page-35-5) [\[SWS\\_LinSM\\_00181\]](#page-35-6) [\[SWS\\_LinSM\\_00182\]](#page-36-3) [\[SWS\\_LinSM\\_00183\]](#page-37-4) [\[SWS\\_LinSM\\_00191\]](#page-36-4) [\[SWS\\_LinSM\\_-](#page-23-4) [00192\]](#page-23-4) [\[SWS\\_LinSM\\_00193\]](#page-22-5) [\[SWS\\_LinSM\\_00196\]](#page-12-5) [\[SWS\\_LinSM\\_00201\]](#page-16-1) [\[SWS\\_-](#page-26-5) [LinSM\\_00202\]](#page-26-5) [\[SWS\\_LinSM\\_00203\]](#page-22-6) [\[SWS\\_LinSM\\_00204\]](#page-22-7) [\[SWS\\_LinSM\\_00205\]](#page-23-5) [\[SWS\\_LinSM\\_00206\]](#page-26-6) [\[SWS\\_LinSM\\_00207\]](#page-26-7) [\[SWS\\_LinSM\\_00208\]](#page-16-0) [\[SWS\\_LinSM\\_-](#page-25-5) [00213\]](#page-25-5) [\[SWS\\_LinSM\\_00214\]](#page-26-8) [SWS\_LinSM\_00215] [\[SWS\\_LinSM\\_00216\]](#page-21-9) [\[SWS\\_-](#page-31-5) [LinSM\\_00219\]](#page-31-5) [\[SWS\\_LinSM\\_00220\]](#page-31-6) [\[SWS\\_LinSM\\_00221\]](#page-32-6) [\[SWS\\_LinSM\\_00223\]](#page-37-5) [\[SWS\\_LinSM\\_00224\]](#page-30-3) [\[SWS\\_LinSM\\_00229\]](#page-42-2) [\[SWS\\_LinSM\\_00230\]](#page-25-6) [\[SWS\\_LinSM\\_-](#page-25-7) [00231\]](#page-25-7) [\[SWS\\_LinSM\\_00232\]](#page-25-8) [\[SWS\\_LinSM\\_00233\]](#page-25-0) [\[SWS\\_LinSM\\_00234\]](#page-25-9) [\[SWS\\_-](#page-28-1) [LinSM\\_00235\]](#page-28-1) [\[SWS\\_LinSM\\_00236\]](#page-28-2) [\[SWS\\_LinSM\\_00237\]](#page-28-3) [\[SWS\\_LinSM\\_00239\]](#page-39-2) [\[SWS\\_LinSM\\_00240\]](#page-39-3) [\[SWS\\_LinSM\\_00241\]](#page-34-4) [\[SWS\\_LinSM\\_00242\]](#page-39-4) [\[SWS\\_LinSM\\_-](#page-40-4) [00243\]](#page-40-4) [\[SWS\\_LinSM\\_00301\]](#page-23-6) [\[SWS\\_LinSM\\_00302\]](#page-24-5) [\[SWS\\_LinSM\\_00304\]](#page-28-4) [\[SWS\\_-](#page-16-2) [LinSM\\_00305\]](#page-16-2) [SWS\_LinSM\_00307] [\[SWS\\_LinSM\\_10208\]](#page-24-6) [\[SWS\\_LinSM\\_10209\]](#page-24-7)

[\[SWS\\_LinSM\\_10211\]](#page-33-5) [\[SWS\\_LinSM\\_91000\]](#page-39-5) [\[SWS\\_LinSM\\_NA\\_00211\]](#page-57-0)

<span id="page-58-2"></span>**A.3 Traceable item history of this document according to AU-**

[\[SWS\\_LinSM\\_00047\]](#page-26-1) [\[SWS\\_LinSM\\_00100\]](#page-27-1) [\[SWS\\_LinSM\\_00102\]](#page-27-2) [\[SWS\\_LinSM\\_-](#page-33-0) [00113\]](#page-33-0) [\[SWS\\_LinSM\\_00122\]](#page-35-1) [\[SWS\\_LinSM\\_00126\]](#page-36-1) [\[SWS\\_LinSM\\_00138\]](#page-42-1) [\[SWS\\_-](#page-27-3) [LinSM\\_00154\]](#page-27-3) [\[SWS\\_LinSM\\_00159\]](#page-27-4) [\[SWS\\_LinSM\\_00162\]](#page-27-5) [\[SWS\\_LinSM\\_00163\]](#page-34-3) [\[SWS\\_LinSM\\_00175\]](#page-27-6) [\[SWS\\_LinSM\\_00219\]](#page-31-5) [\[SWS\\_LinSM\\_00220\]](#page-31-6) [\[SWS\\_LinSM\\_-](#page-32-6) [00221\]](#page-32-6) [\[SWS\\_LinSM\\_00229\]](#page-42-2) [\[SWS\\_LinSM\\_00235\]](#page-28-1) [\[SWS\\_LinSM\\_00236\]](#page-28-2) [\[SWS\\_-](#page-28-3)

59 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

<span id="page-58-0"></span>**A.2.2 Changed Specification Items in R22-11**

<span id="page-58-1"></span>**A.2.3 Deleted Specification Items in R22-11**

**TOSAR Release R23-11**

<span id="page-58-3"></span>**A.3.1 Added Specification Items in R23-11**

<span id="page-58-4"></span>**A.3.2 Changed Specification Items in R23-11**

none

none

[\[SWS\\_LinSM\\_00165\]](#page-34-5)

[LinSM\\_00237\]](#page-28-3) [\[SWS\\_LinSM\\_00241\]](#page-34-4) [\[SWS\\_LinSM\\_00242\]](#page-39-4) [\[SWS\\_LinSM\\_00243\]](#page-40-4)

[SWS\_LinSM\_00101] [SWS\_LinSM\_00103] [SWS\_LinSM\_00170] [SWS\_LinSM\_-

<span id="page-59-1"></span>**A.4 Traceable item history of this document according to AU-**

60 of 60 Document ID 255: AUTOSAR\_CP\_SWS\_LINStateManager

[\[SWS\\_LinSM\\_00304\]](#page-28-4)

none

none

none

<span id="page-59-0"></span>**A.3.3 Deleted Specification Items in R23-11**

**TOSAR Release R24-11**

<span id="page-59-2"></span>**A.4.1 Added Specification Items in R24-11**

<span id="page-59-3"></span>**A.4.2 Changed Specification Items in R24-11**

<span id="page-59-4"></span>**A.4.3 Deleted Specification Items in R24-11**

00172] [SWS\_LinSM\_00215] [SWS\_LinSM\_00307]