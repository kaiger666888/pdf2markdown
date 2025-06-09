**Document Title** Specification of TTCAN Driver

**Document Change History**

• Editorial changes

Final to published

• Header File Cleanup

• Editorial changes

• Remove CCMSM • Editorial changes

• Fixed error section

• Updated disclaimer • Editorial changes

• Removed timing in [\[SWS\\_TtCan\\_00113\]](#page-35-0)

• Editorial changes

— AUTOSAR CONFIDENTIAL —

containers • Editorial changes

• Changed Document Status from

• Inconsistent behavior of BSW modules in un-initialized state • MCAL Multicore Distribution

• Replace Can\_ReturnType with Std\_ReturnType overlay

• Updated description of TTCAN EcuC

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R19-11

2019-11-28 R19-11

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

1 of 53

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 432

• Updated scope of parameters • Formal update for traceability

• Aligned to General Documents

Updated artifacts of configuration

• Provided min/max values of configuration parameters

• New tracebility matrix

analysis

section

Administration Initial Release

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

2 of 53

Administration

Administration

Administration

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

3 of 53

writing from the publisher.

**Table of Contents**

4 of 53

[1 Introduction and functional overview](#page-5-0) 6

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-8-0) 9

[4 Constraints and assumptions](#page-9-0) 10

[5 Dependencies to other modules](#page-10-0) 11

[6 Requirements Tracing](#page-11-0) 12

[7 Functional specification](#page-12-0) 13

[8 API specification](#page-18-0) 19

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

[8.1 Imported types](#page-18-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.2 Type definitions](#page-18-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.2.1 Can\\_TTTimeType](#page-18-3) . . . . . . . . . . . . . . . . . . . . . . . . 19 [8.2.2 Can\\_TTMasterSlaveModeType](#page-19-0) . . . . . . . . . . . . . . . . . 20 [8.2.3 Can\\_TTSyncModeEnumType](#page-19-1) . . . . . . . . . . . . . . . . . . 20 [8.2.4 Can\\_TTMasterStateType](#page-20-0) . . . . . . . . . . . . . . . . . . . . 21 [8.2.5 Can\\_TTErrorLevelEnumType](#page-20-1) . . . . . . . . . . . . . . . . . . 21 [8.2.6 Can\\_TTErrorLevelType](#page-20-2) . . . . . . . . . . . . . . . . . . . . . 21 [8.2.7 Can\\_TTTimeSourceType](#page-21-0) . . . . . . . . . . . . . . . . . . . . 22 [8.3 Function definitions](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22

[7.1 TTCAN Controller State Machine](#page-12-1) . . . . . . . . . . . . . . . . . . . . . 13 [7.1.1 TTCAN Controller specific State Description](#page-12-2) . . . . . . . . . 13 [7.1.2 TTCAN Controller specific State Transitions](#page-12-3) . . . . . . . . . . 13 [7.2 L-PDU Transmission](#page-13-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14 [7.2.1 Priority Inversion](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.3 L-PDU Reception](#page-14-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4 Synchronization](#page-14-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.4.1 Event Synchronization](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . 16 [7.5 Time-Triggered Operation](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.6 Application Watchdog](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.7 TTCAN error handling](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.8 Error Classification](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.8.1 Development Errors](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . 17 [7.8.2 Runtime Errors](#page-16-3) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.8.3 Transient Faults](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.8.4 Production Errors](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.8.5 Extended Production Errors](#page-17-2) . . . . . . . . . . . . . . . . . . . 18

[5.1 TTCAN Interface](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11

[3.1 Input documents & related standards and norms](#page-8-1) . . . . . . . . . . . . 9 [3.2 Related specification](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[8.3.1 Can\\_TTGetControllerTime](#page-21-2) . . . . . . . . . . . . . . . . . . . 22 [8.3.2 Can\\_TTGetMasterState](#page-22-0) . . . . . . . . . . . . . . . . . . . . . 23 [8.3.3 Can\\_TTGetNTUActual](#page-23-0) . . . . . . . . . . . . . . . . . . . . . 24 [8.3.4 Can\\_TTGetErrorLevel](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . 25 [8.3.5 Can\\_TTSetNextIsGap](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . 26 [8.3.6 Can\\_TTSetEndOfGap](#page-25-1) . . . . . . . . . . . . . . . . . . . . . . 26 [8.3.7 Can\\_TTSetTimeCommand](#page-26-0) . . . . . . . . . . . . . . . . . . . 27 [8.3.8 Can\\_TTGlobalTimePreset](#page-27-0) . . . . . . . . . . . . . . . . . . . 28 [8.3.9 Can\\_TTSetExtClockSyncCommand](#page-28-0) . . . . . . . . . . . . . . 29 [8.3.10 Can\\_TTSetNTUAdjust](#page-29-0) . . . . . . . . . . . . . . . . . . . . . . 30 [8.4 Optional Function definitions](#page-29-1) . . . . . . . . . . . . . . . . . . . . . . . . 30 [8.4.1 Can\\_TTGetSyncQuality](#page-30-0) . . . . . . . . . . . . . . . . . . . . . 31 [8.4.2 Can\\_TTSetTimeMark](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . 31 [8.4.3 Can\\_TTCancelTimeMark](#page-31-0) . . . . . . . . . . . . . . . . . . . . 32 [8.4.4 Can\\_TTAckTimeMark](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . 33 [8.4.5 Can\\_TTEnableTimeMarkIRQ](#page-32-1) . . . . . . . . . . . . . . . . . . 33 [8.4.6 Can\\_TTDisableTimeMarkIRQ](#page-33-0) . . . . . . . . . . . . . . . . . 34 [8.4.7 Can\\_TTGetTimeMarkIRQStatus](#page-34-0) . . . . . . . . . . . . . . . . 35 [8.4.8 Can\\_TTReceive](#page-34-1) . . . . . . . . . . . . . . . . . . . . . . . . . 35 [8.5 Scheduled Functions](#page-35-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.5.1 Can\\_TTMainFunction\\_IRQ](#page-35-2) . . . . . . . . . . . . . . . . . . . 36 [8.6 Expected interfaces](#page-36-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.6.1 Mandatory interfaces](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . 37

[9 Sequence diagrams](#page-37-0) 38

[10 Configuration specification](#page-38-0) 39

[A Not applicable requirements](#page-52-0) 53

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

5 of 53

[9.1 Interaction between Ttcan and TtcanIf module](#page-37-1) . . . . . . . . . . . . . . 38 [9.2 Wakeup sequence](#page-37-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 38

[10.1 Containers and configuration parameters](#page-38-1) . . . . . . . . . . . . . . . . . 39 [10.1.1 CanTTController](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . . . 39 [10.1.2 CanTTHardwareObjectTrigger](#page-48-0) . . . . . . . . . . . . . . . . . 49 [10.2 Published information](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 52

<span id="page-5-0"></span>**1 Introduction and functional overview**

offers a hardware independent API to the upper layer.

information is given for a better understanding.

(see also SRS\_SPAL\_12092).

hardware.

6 of 53

This specification specifies the functionality, API and the configuration of the AUTOSAR Basic Software module TTCAN Driver (called "'Ttcan module"' in this document).

The base for this document is ISO 11898-4 [\[1\]](#page-8-3). It is assumed that the reader is familiar with this specification. This document will not describe TTCAN functionality again.

The [Ttcan module](#page-7-1) is part of the lowest layer, performs the hardware access and

The only upper layer that has access to the [Ttcan module](#page-7-1) is the [TtcanIf](#page-7-2) module

The [Ttcan](#page-7-1) module is an extension of the Can module so this document shall only provide information and specifications which differ from the CAN stack. Some general

**Figure 1.1: AUTOSAR TTCAN Layer Model (see [\[2\]](#page-8-4))**

The [Ttcan module](#page-7-1) provides services for initiating transmissions and calls the callback functions of the [TtcanIf module](#page-7-2) for notifying events, independently from the

Furthermore, it provides services to control the behavior and state of the [TTCAN Con-](#page-7-3)

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

[trollers](#page-7-3) that are belonging to the same TTCAN Hardware Unit.

Several [TTCAN Controllers](#page-7-3) can be controlled by a single [Ttcan module](#page-7-1) as long

Messages, which are configured for [Exclusive Time Windows](#page-7-4), will be transmitted periodically with every [Tx\\_Trigger](#page-7-5) configured for this message ([Continuous](#page-7-6)

Messages, which are configured for [Arbitrating Time Windows](#page-7-7), will be transmit-

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

as they belong to the same TTCAN Hardware Unit.

ted only once per transmit request ([Single Shot](#page-7-8)).

[Transmission](#page-7-6)).

7 of 53

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

<span id="page-7-10"></span><span id="page-7-7"></span>Arbitrating Time Window See ISO 11898-4 [\[1\]](#page-8-3) Basic Cycle See ISO 11898-4 [\[1\]](#page-8-3) BSW Basic Software CanIf CAN Interface

Current Time Master See ISO 11898-4 [\[1\]](#page-8-3)

<span id="page-7-4"></span>Cycle Time See ISO 11898-4 [\[1\]](#page-8-3) Exclusive Time Window See ISO 11898-4 [\[1\]](#page-8-3) Global Time See ISO 11898-4 [\[1\]](#page-8-3)

<span id="page-7-16"></span>Hardware Receive Handle

(HRH)

8 of 53

module that are not included in the [\[3,](#page-8-5) AUTOSAR glossary].

filtering.

object.

MCAL Microcontroller Abstraction Layer

<span id="page-7-9"></span>L-PDU Protocol Data Unit for the data link layer (DLL)

[Transmission](#page-7-6).

<span id="page-7-3"></span><span id="page-7-1"></span>TTCAN Controller A TTCAN Controller serves exactly one physical channel. TtcanDrv CAN Driver module with enabled TTCAN functionality TtcanIf CAN Interface module with enabled TTCAN functionality

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

ISR Interrupt Service Routine

<span id="page-7-13"></span>Local Time See ISO 11898-4 [\[1\]](#page-8-3) Matrix Cycle See ISO 11898-4 [\[1\]](#page-8-3)

<span id="page-7-11"></span>NTU See ISO 11898-4 [\[1\]](#page-8-3) Reference Message See ISO 11898-4 [\[1\]](#page-8-3)

<span id="page-7-15"></span><span id="page-7-14"></span>System Matrix See ISO 11898-4 [\[1\]](#page-8-3) Time Gap See ISO 11898-4 [\[1\]](#page-8-3) Time Master See ISO 11898-4 [\[1\]](#page-8-3) Time Window See ISO 11898-4 [\[1\]](#page-8-3) Transmission Column See ISO 11898-4 [\[1\]](#page-8-3) Transmit Trigger Event See ISO 11898-4 [\[1\]](#page-8-3)

<span id="page-7-5"></span><span id="page-7-2"></span>Tx\_Trigger See ISO 11898-4 [\[1\]](#page-8-3)

The glossary below includes acronyms and abbreviations relevant to the TTCAN Driver

<span id="page-7-12"></span><span id="page-7-6"></span>Continuous Transmission Contrary to [Single Shot](#page-7-8) a message will be transmitted cyclically even without a new transmit request.

DLC Data Length Code (part of [L-PDU](#page-7-9) that describes the SDU length)

Inner Priority Inversion Transmission of a high-priority [L-PDU](#page-7-9) is prevented by the presence

<span id="page-7-8"></span>Single Shot A message will be transmitted only once contrary to [Continuous](#page-7-6)

The Hardware Receive Handle (HRH) is defined and provided by the TTCAN driver. Typically each HRH represents exactly one hardware object. The HRH can be used to optimize software

of a pending low-priority [L-PDU](#page-7-9) in the same transmit hardware

<span id="page-8-0"></span>**3 Related documentation**

triggered communication

<span id="page-8-4"></span>[2] Layered Software Architecture

AUTOSAR\_TR\_Glossary

<span id="page-8-6"></span>[4] Specification of CAN Driver

AUTOSAR\_SWS\_CANDriver

AUTOSAR\_SWS\_BSWGeneral

<span id="page-8-9"></span>[7] Specification of TTCAN Interface

<span id="page-8-10"></span>[8] Specification of Watchdog Driver

<span id="page-8-11"></span>[9] Specification of CAN Interface

<span id="page-8-2"></span>**3.2 Related specification**

quired specification for TTCAN Driver.

9 of 53

<span id="page-8-8"></span>[6] Specification of CAN Transceiver Driver AUTOSAR\_SWS\_CANTransceiverDriver

AUTOSAR\_SWS\_TTCANInterface

AUTOSAR\_SWS\_WatchdogDriver

AUTOSAR\_SWS\_CANInterface

<span id="page-8-12"></span>[10] Specification of ECU State Manager

AUTOSAR\_SWS\_ECUStateManager

General], which is also valid for TTCAN Driver.

AUTOSAR\_EXP\_LayeredSoftwareArchitecture

<span id="page-8-7"></span>[5] General Specification of Basic Software Modules

ment.

**References**

<span id="page-8-5"></span>[3] Glossary

All documents of the referenced CAN Driver document [\[4\]](#page-8-6) are also valid for this docu-

<span id="page-8-3"></span>[1] ISO 11898-4:2004 - Road vehicles - Controller area network (CAN) - Part 4: Time-

AUTOSAR provides a General Specification on Basic Software modules [\[5,](#page-8-7) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

<span id="page-8-1"></span>**3.1 Input documents & related standards and norms**

<span id="page-9-0"></span>**4 Constraints and assumptions**

Driver module [\[6\]](#page-8-8).

10 of 53

The constraints and assumptions of the [Ttcan module](#page-7-1) are the same as for the CAN

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

<span id="page-10-0"></span>**5 Dependencies to other modules**

the [TTCAN Driver module](#page-7-1).

<span id="page-10-1"></span>**5.1 TTCAN Interface**

11 of 53

[terface](#page-7-2) (refer to [subsection](#page-35-2) [8.5.1\)](#page-35-2).

This chapter contains brief descriptions of configuration information and services, which are additional required by the [TTCAN Driver module](#page-7-1) from other modules.

The dependencies described in the referenced CAN Driver module [\[6\]](#page-8-8) also apply for

The [TTCAN Driver](#page-7-1) needs additional callback functions provided by the [TTCAN In-](#page-7-2)

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

<span id="page-11-0"></span>**6 Requirements Tracing**

<span id="page-11-3"></span>**[SRS\_TtCan\_41003]** The Hardware Object Handles shall be

**Requirement Description Satisfied by**

ISO 11898 by configuration.

<span id="page-11-4"></span>**[SRS\_TtCan\_41005]** The CAN Driver with TTCAN functionality shall

<span id="page-11-5"></span>**[SRS\_TtCan\_41006]** The CAN Driver with TTCAN functionality shall

<span id="page-11-6"></span>**[SRS\_TtCan\_41007]** The CAN Driver with TTCAN functionality shall

communication.

11898-4:2004.

severe error (S3).

<span id="page-11-2"></span>**[SRS\_TtCan\_41009]** The CAN Driver with TTCAN functionality shall

<span id="page-11-1"></span>**[SRS\_TtCan\_41008]** The CAN Driver with enabled TTCAN

12 of 53

<span id="page-11-7"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_TtCan\\_00010\]](#page-16-4)

mappable to all types of time windows defined in

provide means for influencing timing parameters and providing information from the TTCAN controller for synchronization purposes.

support the event synchronized time-triggered

indicate occurred events according to chapter 10.2.2 "Interrupt\_Status\_Vector" of ISO

functionality shall provide a notification for

not recover from severe error (S3) automatically.

— AUTOSAR CONFIDENTIAL —

AUTOSAR CP R19-11

[\[SWS\\_TtCan\\_00156\]](#page-13-1)

[\[SWS\\_TtCan\\_00004\]](#page-14-3) [\[SWS\\_TtCan\\_00005\]](#page-14-4) [\[SWS\\_TtCan\\_00006\]](#page-14-5) [\[SWS\\_TtCan\\_00091\]](#page-22-1) [\[SWS\\_TtCan\\_00092\]](#page-23-1) [\[SWS\\_TtCan\\_00093\]](#page-24-1) [\[SWS\\_TtCan\\_00094\]](#page-25-2) [\[SWS\\_TtCan\\_00095\]](#page-25-3) [\[SWS\\_TtCan\\_00096\]](#page-26-1) [\[SWS\\_TtCan\\_00097\]](#page-27-1) [\[SWS\\_TtCan\\_00098\]](#page-28-1) [\[SWS\\_TtCan\\_00099\]](#page-29-2) [\[SWS\\_TtCan\\_00101\]](#page-30-2) [\[SWS\\_TtCan\\_00102\]](#page-30-3) [\[SWS\\_TtCan\\_00103\]](#page-31-1) [\[SWS\\_TtCan\\_00104\]](#page-32-2) [\[SWS\\_TtCan\\_00105\]](#page-32-3) [\[SWS\\_TtCan\\_00106\]](#page-33-1) [\[SWS\\_TtCan\\_00107\]](#page-34-2)

[\[SWS\\_TtCan\\_00007\]](#page-15-3) [\[SWS\\_TtCan\\_00094\]](#page-25-2) [\[SWS\\_TtCan\\_00095\]](#page-25-3)

[\[SWS\\_TtCan\\_00009\]](#page-15-4) [\[SWS\\_TtCan\\_00124\]](#page-16-5) [\[SWS\\_TtCan\\_00126\]](#page-16-6)

[\[SWS\\_TtCan\\_00082\]](#page-36-2) [\[SWS\\_TtCan\\_00120\]](#page-13-2) [\[SWS\\_TtCan\\_00126\]](#page-16-6)

[\[SWS\\_TtCan\\_00121\]](#page-13-3) [\[SWS\\_TtCan\\_00122\]](#page-13-4) [\[SWS\\_TtCan\\_00123\]](#page-13-5)

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

<span id="page-12-0"></span>**7 Functional specification**

<span id="page-12-1"></span>**7.1 TTCAN Controller State Machine**

<span id="page-12-2"></span>**7.1.1 TTCAN Controller specific State Description**

state changes do not affect the [Ttcan module](#page-7-1).

<span id="page-12-3"></span>**7.1.2 TTCAN Controller specific State Transitions**

troller states STOPPED and STARTED.

Driver SWS [\[4\]](#page-8-6).

to STARTED.

refer to [\[1,](#page-8-3) ISO 11898-4].

*SWS\_Can\_00371*).c*()*

13 of 53

The following section only describes additional TTCAN specific 'Functional specifications'. The Specification of CAN Driver [\[4\]](#page-8-6) is the base of this [TtcanDrv](#page-7-1) 'extension'.

For a description of the specific functional behaviour of TTCAN refer to the Specifica-

An additional state SYNCHRONIZING has to be incorporated between the CAN Con-

This chapter corresponds to the chapter "'Can Controller State Machine"' of the CAN

[TTCAN Controller](#page-7-3) state SYNCHRONIZING: The controller has left the state STOPPED and is ready for normal operation. However, in order to participate on the bus, the controller needs to be synchronized to the global bus timing. As long as the controller is not synchronized to the bus, the controller stays in the state SYNCHRONIZ-ING and error frames and acknowledges must not be sent. As soon as the controller is synchronized to the bus, the state of the controller changes from SYNCHRONIZING

For description of the procedure for a controller to become synchronized to the bus

[TTCAN Controller](#page-7-3) states IN\_GAP and IN\_SCHEDULE: During normal operation the controller may switch between IN\_SCHEDULE (normal time-triggered operation) and IN\_GAP (as soon as a gap at the end of the current [Basic Cycle](#page-7-10) is signaled until next [Reference Message](#page-7-11) is sent on the bus to indicate the end of the gap). These

State transition caused by function Can\_SetControllerMode(CAN\_CS\_STARTED):

<span id="page-12-4"></span>**[SWS\_TtCan\_00155]** dReplaces *SWS\_Can\_00262*: The function Can\_SetControllerMode(CAN\_CS\_STARTED) shall wait for a limited time until the [TTCAN Controller](#page-7-3) has changed to the state SYNCHRONIZING (Compare to

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

tion of the [TTCAN Interface](#page-7-2) [\[7\]](#page-8-9) and the TTCAN ISO Specification [\[1\]](#page-8-3).

Rational for [\[SWS\\_TtCan\\_00155\]](#page-12-4): The controller will switch to the state SYNCHRONIS-ING and will try to become synchronized to the bus. The procedure of synchronizing the controller to the bus might be significantly longer than CanTimeoutTime. Therefore, only the change to the state SYNCHRONIZING shall be observed by the function Can\_SetControllerMode (compare to *SWS\_Can\_00371*) and the function Can\_-

State Transition caused by Severe Error (triggered by state change of [TTCAN Con-](#page-7-3)

• Triggered by hardware if the [TTCAN Controller](#page-7-3) reaches error level S3 (see

• The [CanIf](#page-7-12) module is notified with the function CanIf\_TTSevereError after

<span id="page-13-3"></span>**[SWS\_TtCan\_00121]** dAfter severe error detection, the [TTCAN Controller](#page-7-3) shall transition to the state STOPPED and the [Ttcan Driver module](#page-7-1) shall ensure that the CAN Controller doesn't participate on the network anymore.c*[\(SRS\\_TtCan\\_41009\)](#page-11-2)*

<span id="page-13-4"></span>**[SWS\_TtCan\_00122]** dAfter severe error detection, [TtcanDrv](#page-7-1) shall cancel still pend-

<span id="page-13-5"></span>**[SWS\_TtCan\_00123]** d[TtcanDrv](#page-7-1) shall disable or suppress automatic severe error

Due to the time-triggered schedule, the [L-PDU](#page-7-9) transmission is scheduled according to the [Matrix Cycle](#page-7-13) configured during initialization, i.e. a call of the function Can\_- Write() does not directly trigger an immediate transmission but rather stores the [L-PDU](#page-7-9) in the corresponding HW object, which is scheduled for transmission in a spe-

**[SWS\_TtCan\_00156]** dIt shall be possible to map all transmit message objects to specific [Time Windows](#page-7-14) (see TTCAN ISO Specification [\[1\]](#page-8-3)) by configuration (see *TTCANIF145\_Conf*, *TTCANIF146\_Conf*, *TTCANIF147\_Conf*, *TTCANIF148\_Conf*).c

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

ing messages without raising a cancellation notification.c*[\(SRS\\_TtCan\\_41009\)](#page-11-2)*

Mainfunction\_Timeout (compare to SWS\_Can\_00372).

<span id="page-13-2"></span>[troller](#page-7-3))

**[SWS\_TtCan\_00120]** d

c*[\(SRS\\_TtCan\\_41008\)](#page-11-1)*

• STARTED -> STOPPED

TTCAN ISO Specification [\[1\]](#page-8-3))

STOPPED state is reached.

recovery.c*[\(SRS\\_TtCan\\_41009\)](#page-11-2)*

<span id="page-13-0"></span>**7.2 L-PDU Transmission**

<span id="page-13-1"></span>cific [Time Window](#page-7-14).

*[\(SRS\\_TtCan\\_41003\)](#page-11-3)*

14 of 53

**[SWS\_TtCan\_00154]** dMultiplexed transmission and transmit cancellation described in the Specification of CAN Driver [\[4\]](#page-8-6) shall only be used in [Arbitrating Time Win-](#page-7-7)

Note: In TTCAN communication priority inversion can only happen in [Arbitration](#page-7-7) [Time Windows](#page-7-7), because the [L-PDU](#page-7-9) with its corresponding CAN ID, which has to be

The verification of the message reception is controlled by the HW using the configured

A detailed description of reception triggering and the verification of message reception

Configuration hint: To suppress regular notifications of consecutive received messages, which maybe needed not that frequently as they arrive, the notifications can be switched-off. In this case the polling via "'Read received data"' and API CanIf\_- ReadRxPduData(), can be used to get the data from [CanIf](#page-7-12), when it is needed.

Since TTCAN supports time-triggered communication, [TtcanDrv](#page-7-1) needs to support maintaining the timing parameters and the master-controlled synchronization mecha-

**[SWS\_TtCan\_00004]** d[TtcanDrv](#page-7-1) shall provide information from the [TTCAN Con](#page-7-3)[troller](#page-7-3) about the timing parameters (see [\[SWS\\_TtCan\\_00090\]](#page-21-3)), the synchronization

<span id="page-14-4"></span>**[SWS\_TtCan\_00005]** d[TtcanDrv](#page-7-1) shall provide means to influence the timing parameters of a [TTCAN Controller](#page-7-3) (see [\[SWS\\_TtCan\\_00096\]](#page-26-1), [\[SWS\\_TtCan\\_00097\]](#page-27-1), [\[SWS\\_TtCan\\_00098\]](#page-28-1), [\[SWS\\_TtCan\\_00099\]](#page-29-2)) during runtime, if the [TTCAN Con-](#page-7-3)

<span id="page-14-5"></span>**[SWS\_TtCan\_00006]** d[TtcanDrv](#page-7-1) shall provide the functionality of a timer, which is based on the time marks of the communication system, provided by the [TTCAN Con-](#page-7-3)

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

state and the master state (see [\[SWS\\_TtCan\\_00091\]](#page-22-1)).c*[\(SRS\\_TtCan\\_41005\)](#page-11-4)*

[troller](#page-7-3) acts as [Time Master](#page-7-15).c*[\(SRS\\_TtCan\\_41005\)](#page-11-4)*

available in a HW object is fixed for [Exclusive Time Windows](#page-7-4).

trigger for reception CAN\_TT\_RX\_TRIGGER (see *ECUC\_Can\_00145*).

<span id="page-14-0"></span>**7.2.1 Priority Inversion**

<span id="page-14-1"></span>**7.3 L-PDU Reception**

can be found in [\[1,](#page-8-3) ISO 11898-4].

<span id="page-14-2"></span>**7.4 Synchronization**

[troller](#page-7-3).c*[\(SRS\\_TtCan\\_41005\)](#page-11-4)*

<span id="page-14-3"></span>nisms.

15 of 53

[dows](#page-7-7).c*()*

TtcanIf\_ApplWatchdogError

TtcanIf\_TimingError

TtcanIf\_StartOfCycle

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

TtcanIf\_MasterStateChange

<span id="page-15-0"></span>**7.4.1 Event Synchronization**

<span id="page-15-1"></span>**7.5 Time-Triggered Operation**

plication via [TtcanIf](#page-7-2).c*[\(SRS\\_TtCan\\_41007\)](#page-11-6)*

*[TtCan\\_41006\)](#page-11-5)*

Application Watchdog

level

trigger

16 of 53

Master state change

Change of error

Initialization watch

<span id="page-15-3"></span>**[SWS\_TtCan\_00007]** d[TtcanDrv](#page-7-1) shall support event-synchronized communication (see [\[SWS\\_TtCan\\_00094\]](#page-25-2), [\[SWS\\_TtCan\\_00095\]](#page-25-3)) (refer to [\[1,](#page-8-3) ISO 11898-4]).c*[\(SRS\\_-](#page-11-5)*

<span id="page-15-4"></span>The events listed below are related to the time-triggered operation of a TTCAN system.

**[SWS\_TtCan\_00009]** dThe events according to Table [7.1](#page-15-5) shall be indicated to the ap-

<span id="page-15-5"></span>**Event Description TtcanIf Function\***

The application has not served the application watchdog in time.

[Controller](#page-7-3) changes between the

Gap "'Next is Gap"' bit is set TtcanIf\_Gap

Time discontinuity "'Disc Bit"' is set TtcanIf\_TimeDisc

**Table 7.1: Events indicated to application via [TtcanIf](#page-7-2)**

Note: The TTCAN Application Watchdog shall be served by using a Watchdog Driver instance (see [\[8,](#page-8-10) Wachtdog Driver SWS]). The Watchdog Driver instance shall serve

Note: The timeout is the maximum time period between two consecutive calls to serve

Note: The Application Watchdog timeout limit shall be configured by CanTTCon-

— AUTOSAR CONFIDENTIAL —

the TTCAN Application Watchdog regularly before the timeout is reached.

Change of the master state between potential and current [Time Master](#page-7-15)

Tx overflow More Tx triggers than expected TtcanIf\_TimingError Tx underflow Less Tx triggers than expected TtcanIf\_TimingError Global time error Synchronization failed TtcanIf\_TimingError Watch trigger Watch trigger occurs TtcanIf\_TimingError

Init\_watch\_trigger is reached TtcanIf\_TimingError

The error level of the [TTCAN](#page-7-3)

states S0 - S3

Start of Cycle Start of a [Basic Cycle](#page-7-10) (including the cycle count value).

\* to be called in interrupt context (refer to [section](#page-36-0) [8.6\)](#page-36-0)

trollerApplWatchdogLimit (see *ECUC\_Can\_00139*).

<span id="page-15-2"></span>**7.6 Application Watchdog**

the TTCAN Application Watchdog.

<span id="page-16-0"></span>**7.7 TTCAN error handling**

<span id="page-16-6"></span>*[\(SRS\\_TtCan\\_41007\)](#page-11-6)*

*[41007,](#page-11-6) [SRS\\_TtCan\\_41008\)](#page-11-1)*

<span id="page-16-1"></span>**7.8 Error Classification**

<span id="page-16-2"></span>**7.8.1 Development Errors**

to [Ttcan](#page-7-1).c*[\(SRS\\_BSW\\_00337\)](#page-11-7)*

TTCAN Controller is not a potential time master

TTCAN Controller is not a current time master

transmits two consecutive reference messages which both have the "'Disc\_bit"' set

Adjustment of global time fails, because external synchronization has been

TTCAN Controller

disabled during configuration

<span id="page-16-3"></span>**7.8.2 Runtime Errors**

17 of 53

There are no runtime errors.

<span id="page-16-5"></span>This chapter corresponds to the chapter "'Error handling"' of the CAN Driver SWS [\[4\]](#page-8-6).

**[SWS\_TtCan\_00124]** dEither the function Can\_TTMainFunction\_IRQ() or an interrupt shall call the function CanIf\_TTTimingError() with the corresponding event type, when error levels S1 or S2 (see TTCAN ISO Specification [\[1\]](#page-8-3)) are reached.c

**[SWS\_TtCan\_00126]** dEither the function Can\_TTMainFunction\_IRQ() or an interrupt shall call the function CanIf\_TTSevereError() with the corresponding event type, when error level S3 (see TTCAN ISO Specification [\[1\]](#page-8-3)) is reached.c*[\(SRS\\_TtCan\\_-](#page-11-6)*

<span id="page-16-4"></span>**[SWS\_TtCan\_00010]** dThe errors and exceptions according to Table [7.2](#page-16-7) are specific

<span id="page-16-7"></span>**Type of error Relevance Related error code Value**

**Table 7.2: Errors and exceptions specific to [Ttcan](#page-7-1)**

— AUTOSAR CONFIDENTIAL —

Development CAN\_TT\_E\_NOT\_MASTER 0x08

Development CAN\_TT\_E\_NOT\_CURRENT\_MASTER 0x09

Development CAN\_TT\_E\_CONSEQUTIVE\_DISC 0x0a

Development CAN\_TT\_E\_SYNC\_DISABLED 0x0b

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

AUTOSAR CP R19-11

**[hex]**

<span id="page-17-0"></span>**7.8.3 Transient Faults**

There are no transient faults.

<span id="page-17-1"></span>**7.8.4 Production Errors**

18 of 53

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

There are no production errors.

<span id="page-17-2"></span>**7.8.5 Extended Production Errors**

There are no extended production errors.

<span id="page-18-0"></span>**8 API specification**

within this chapter.

<span id="page-18-1"></span>**8.1 Imported types**

**[SWS\_TtCan\_00125]** d

<span id="page-18-2"></span>**8.2 Type definitions**

<span id="page-18-3"></span>**8.2.1 Can\_TTTimeType**

**[SWS\_TtCan\_00084]** d

Additional TTCAN specific type definitions

CanIf

c*()*

19 of 53

Additional TTCAN specific imported types

*Module Header File Imported Type* Can\_GeneralTypes Can\_GeneralTypes.h Can\_IdType

Std Std\_Types.h Std\_ReturnType

Since the [Ttcan module](#page-7-1) is an extension of the CAN Driver module [\[4\]](#page-8-6), only specifications which differ from the CAN stack and which are TTCAN specific shall be provided

TtcanIf.h CanIf\_TTErrorLevelEnumType

TtcanIf.h CanIf\_TTMasterSlaveModeType

TtcanIf.h CanIf\_TTSevereErrorEnumType TtcanIf.h CanIf\_TTSyncModeEnumType

TtcanIf.h CanIf\_TTTimingErrorIRQType

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

TtcanIf.h CanIf\_TTMasterStateType

TtcanIf.h CanIf\_TTErrorLevelType TtcanIf.h CanIf\_TTEventEnumType

<span id="page-19-2"></span>– Master-Slave Mode: Backup master

– Master-Slave Mode: Current master

<span id="page-19-3"></span>– Sync mode: Synchronizing

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

CAN\_TT\_MASTER\_OFF – Master-Slave Mode: Master off

CAN\_TT\_SLAVE – Master-Slave Mode: Slave

CAN\_TT\_IN\_GAP – Sync mode: In\_Gap CAN\_TT\_IN\_SCHEDULE – Sync mode: In\_Schedule CAN\_TT\_SYNC\_OFF – Sync mode: Sync\_Off

— AUTOSAR CONFIDENTIAL —

*Name* Can\_TTTimeType

<span id="page-19-0"></span>**8.2.2 Can\_TTMasterSlaveModeType**

*Name* Can\_TTMasterSlaveModeType

MASTER

MASTER

CAN\_TT\_BACKUP\_

CAN\_TT\_CURRENT\_

*Description* 16 bit value representing time values of TTCAN, e.g. cycle, local or global time

*Kind* Type *Derived from* uint16

*Available via* Ttcan.h

**[SWS\_TtCan\_00115]** d

*Kind* Enumeration

*Description* Master-Slave Mode

<span id="page-19-1"></span>**8.2.3 Can\_TTSyncModeEnumType**

*Name* Can\_TTSyncModeEnumType

CAN\_TT\_ SYNCHRONIZING

*Available via* Ttcan.h

**[SWS\_TtCan\_00116]** d

*Kind* Enumeration

*Description* Sync mode *Available via* Ttcan.h

c*()*

*Range*

c*()*

*Range*

c*()*

20 of 53

<span id="page-20-0"></span>**8.2.4 Can\_TTMasterStateType**

*Name* Can\_TTMasterStateType

masterSlaveMode

refTriggerOffset

syncMode

<span id="page-20-1"></span>**8.2.5 Can\_TTErrorLevelEnumType**

*Name* Can\_TTErrorLevelEnumType

*Comment* –

*Comment* –

*Type* uint8

*Type* [Can\\_TTMasterSlaveModeType](#page-19-2)

*Comment* current value of ref trigger offset

*Type* [Can\\_TTSyncModeEnumType](#page-19-3)

*Description* Master state type including sync mode, master-slave mode and current ref trigger offset

<span id="page-20-3"></span>CAN\_TT\_ERROR\_S0 – Error level S0: No Error CAN\_TT\_ERROR\_S1 – Error level S1: Warning CAN\_TT\_ERROR\_S2 – Error level S2: Error

CAN\_TT\_ERROR\_S3 – Error level S3: Fatal Error

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

**[SWS\_TtCan\_00085]** d

*Elements*

c*()*

*Range*

c*()*

21 of 53

*Kind* Structure

*Available via* Ttcan.h

**[SWS\_TtCan\_00117]** d

*Kind* Enumeration

*Description* Error level (S0-S3)

<span id="page-20-2"></span>**8.2.6 Can\_TTErrorLevelType**

*Available via* Ttcan.h

**[SWS\_TtCan\_00086]** d

*Name* Can\_TTErrorLevelType

errorLevel

maxMessageStatusCount *Type* uint8

minMessageStatusCount

*Type* uint8

*Type* [Can\\_TTErrorLevelEnumType](#page-20-3)

*Comment* Max value of message status count (0-7)

*Comment* Min value of message status count (0-7)

CAN\_TT\_CYCLE\_TIME – Time source: Cycle Time CAN\_TT\_GLOBAL\_TIME – Time source: Global Time CAN\_TT\_LOCAL\_TIME – Time source: Local Time

CAN\_TT\_UNDEFINED – Time source: Undefined

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

*Comment* Error Level (S0-S3)

*Description* TTCAN error level including min and max values of message status count

*Kind* Structure

*Available via* Ttcan.h

**[SWS\_TtCan\_00088]** d

*Kind* Enumeration

*Description* Time source *Available via* Ttcan.h

<span id="page-21-1"></span>**8.3 Function definitions**

<span id="page-21-2"></span>**8.3.1 Can\_TTGetControllerTime**

<span id="page-21-3"></span>**[SWS\_TtCan\_00090]** d

Additional TTCAN specific function definitions

<span id="page-21-0"></span>**8.2.7 Can\_TTTimeSourceType**

*Name* Can\_TTTimeSourceType

*Elements*

c*()*

*Range*

c*()*

22 of 53

*Service Name* Can\_TTGetControllerTime

**)**

UNINIT if the driver is not yet initialized.c*()*

rameter Can\_TTCycelCount is a NULL pointer.c*()*

<span id="page-22-0"></span>**8.3.2 Can\_TTGetMasterState**

*Service Name* Can\_TTGetMasterState

<span id="page-22-1"></span>**[SWS\_TtCan\_00091]** d

23 of 53

*Service ID [hex]* 0x33

*Parameters (inout)* None

*Return value* None

*Available via* Ttcan.h

*Parameters (out)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Can\_TTGetControllerTime **(**

uint8 Controller,

uint8**\*** Can\_TTCycleCount

Can\_TTTimeType**\*** Can\_TTGlobalTime, Can\_TTTimeType**\*** Can\_TTLocalTime, Can\_TTTimeType**\*** Can\_TTCycleTime,

*Parameters (in)* Controller Controller from which the time information shall be retrieved

Can\_TTGlobalTime Address to store return value: Global time Can\_TTLocalTime Address to store return value: Local time Can\_TTCycleTime Address to store return value: Cycle time

*Description* Gets the current values for the global, local and cycle time and the cycle count of the controller

**[SWS\_TtCan\_00012]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTGetControllerTime() shall raise the error CAN\_E\_-

**[SWS\_TtCan\_00013]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTGetControllerTime() shall raise the error CAN\_E\_-

**[SWS\_TtCan\_00014]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTGetControllerTime() shall raise the error CAN\_E\_- PARAM\_POINTER and shall return E\_NOT\_OK if the parameter Can\_TTGlobalTime or the parameter Can\_TTLocalTime or the parameter Can\_TTCycleTime or the pa-

5

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

PARAM\_CONTROLLER if the parameter Controller is out of range.c*()*

Can\_TTCycleCount Address to store return value: Cycle count value

4

Can\_TTMasterStateType**\*** Can\_TTMasterState

*Parameters (in)* Controller Controller from which the master state shall be retrieved

*Description* Gets the master state. The master state includes the sync mode (sync\_off, synchronizing, in\_

**[SWS\_TtCan\_00016]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTGetMasterState() shall raise the error CAN\_E\_UNINIT

**[SWS\_TtCan\_00017]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTGetMasterState() shall raise the error CAN\_E\_-

**[SWS\_TtCan\_00018]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTGetMasterState() shall raise the error CAN\_E\_- PARAM\_POINTER and shall return E\_NOT\_OK if the parameter Can\_TTMasterState

gap, in\_schedule) the master-slave mode (master\_off, slave, backup\_master, current\_master)

*Parameters (out)* Can\_TTMasterState Address to store return value: Master state

and the current value for ref trigger offset.

PARAM\_CONTROLLER if the parameter Controller is out of range.c*()*

*Syntax* void Can\_TTGetMasterState **(**

**)**

*Service ID [hex]* 0x34

*Parameters (inout)* None

*Return value* None

*Available via* Ttcan.h

if the driver is not yet initialized.c*()*

c*[\(SRS\\_TtCan\\_41005\)](#page-11-4)*

is a NULL pointer.c*()*

<span id="page-23-1"></span>**[SWS\_TtCan\_00092]** d

*Service ID [hex]* 0x35

24 of 53

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

<span id="page-23-0"></span>**8.3.3 Can\_TTGetNTUActual**

*Service Name* Can\_TTGetNTUActual

*Syntax* void Can\_TTGetNTUActual **(**

**)**

uint8 Controller,

Can\_TTTURType**\*** Can\_TTTURAct

*Parameters (in)* Controller Controller from which the NTU vale shall be retrieved

5

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

uint8 Controller,

4

*Parameters (out)* Can\_TTTURAct Address to store return value: Actual value of NTU. Value is given

*Description* Gets the actual value of NTU (network time unit). Together with the local oscillator period, the actual value of NTU can be derived from the actual value of TUR.

**[SWS\_TtCan\_00020]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTGetNTUActual() shall raise the error CAN\_E\_UNINIT if

**[SWS\_TtCan\_00021]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTGetNTUActual() shall raise the error CAN\_E\_PARAM\_-

**[SWS\_TtCan\_00022]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTGetNTUActual() shall raise the error CAN\_E\_PARAM\_- POINTER and shall return E\_NOT\_OK if the parameter Can\_TTNTUAct is a NULL

Can\_TTErrorLevelType**\*** Can\_TTErrorLevel

*Parameters (in)* Controller Controller from which the error level shall be retrieved

*Description* Gets the error level. This includes the severity of the error level (S0-S3) and the minimum and

**[SWS\_TtCan\_00024]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTGetErrorLevel() shall raise the error CAN\_E\_UNINIT

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

*Parameters (out)* Can\_TTErrorLevel Address to store return value: Error level

maximum value of the message status count.

CONTROLLER if the parameter Controller is out of range.c*()*

in microseconds.

*Parameters (inout)* None

*Return value* None

*Available via* Ttcan.h

the driver is not yet initialized.c*()*

<span id="page-24-0"></span>**8.3.4 Can\_TTGetErrorLevel**

*Service Name* Can\_TTGetErrorLevel

*Syntax* void Can\_TTGetErrorLevel **(**

**)**

uint8 Controller,

<span id="page-24-1"></span>**[SWS\_TtCan\_00093]** d

*Service ID [hex]* 0x36

*Parameters (inout)* None

*Return value* None

*Available via* Ttcan.h

if the driver is not yet initialized.c*()*

c*[\(SRS\\_TtCan\\_41005\)](#page-11-4)*

25 of 53

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(SRS\\_TtCan\\_41005\)](#page-11-4)*

pointer.c*()*

**[SWS\_TtCan\_00025]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTGetErrorLevel() shall raise the error CAN\_E\_PARAM\_-

**[SWS\_TtCan\_00026]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTGetErrorLevel() shall raise the error CAN\_E\_PARAM\_- POINTER and shall return E\_NOT\_OK if the parameter Can\_TTErrorLevel is a NULL

*Parameters (in)* Controller Controller for which the "next is gap" indication shall be set.

**[SWS\_TtCan\_00028]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTSetNextIsGap() shall raise the error CAN\_E\_UNINIT if

**[SWS\_TtCan\_00029]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTSetNextIsGap() shall raise the error CAN\_E\_PARAM\_-

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

CONTROLLER if the parameter Controller is out of range.c*()*

pointer.c*()*

<span id="page-25-0"></span>**8.3.5 Can\_TTSetNextIsGap**

*Service Name* Can\_TTSetNextIsGap

*Syntax* void Can\_TTSetNextIsGap **(**

**)**

*Description* Sets the "Next\_is\_Gap" bit.

c*[\(SRS\\_TtCan\\_41005,](#page-11-4) [SRS\\_TtCan\\_41006\)](#page-11-5)*

uint8 Controller

CONTROLLER if the parameter Controller is out of range.c*()*

<span id="page-25-2"></span>**[SWS\_TtCan\_00094]** d

*Service ID [hex]* 0x37

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ttcan.h

the driver is not yet initialized.c*()*

<span id="page-25-1"></span>**8.3.6 Can\_TTSetEndOfGap**

<span id="page-25-3"></span>**[SWS\_TtCan\_00095]** d

26 of 53

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Can\_TTSetEndOfGap

*Service ID [hex]* 0x38

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ttcan.h

the driver is not yet initialized.c*()*

<span id="page-26-0"></span>**8.3.7 Can\_TTSetTimeCommand**

*Service Name* Can\_TTSetTimeCommand

*Syntax* void Can\_TTSetTimeCommand **(**

**)**

<span id="page-26-1"></span>**[SWS\_TtCan\_00096]** d

*Service ID [hex]* 0x39

*Parameters (inout)* None

27 of 53

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Can\_TTSetEndOfGap **(**

**)**

*Description* Signals the end of a gap.

c*[\(SRS\\_TtCan\\_41005,](#page-11-4) [SRS\\_TtCan\\_41006\)](#page-11-5)*

uint8 Controller

the [TTCAN Controller](#page-7-3) is a potentional [Time Master](#page-7-15).c*()*

CONTROLLER if the parameter Controller is out of range.c*()*

uint8 Controller

*Parameters (in)* Controller Controller for which the global time shall be adjusted

5

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

*Parameters (in)* Controller Controller for which the "set end of gap" indication shall be set

**[SWS\_TtCan\_00031]** dThe function Can\_TTSetEndOfGap() shall only take effect if

**[SWS\_TtCan\_00032]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTSetEndOfGap() shall raise the error CAN\_TT\_E\_NOT\_-

**[SWS\_TtCan\_00033]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTSetEndOfGap() shall raise the error CAN\_E\_UNINIT if

**[SWS\_TtCan\_00034]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTSetEndOfGap() shall raise the error CAN\_E\_PARAM\_-

MASTER if the [TTCAN Controller](#page-7-3) is not a potentional [Time Master](#page-7-15).c*()*

4

*Description* Adjusts the global time at the beginning of the next basic cycle by the amount of "global time

**[SWS\_TtCan\_00036]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTSetTimeCommand() shall raise the error CAN\_TT\_E\_- CONSEQUTIVE\_DISC if two consecutive reference messages are transmitted wich both

**[SWS\_TtCan\_00037]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTSetTimeCommand() shall raise the error CAN\_TT\_E\_- SYNC\_DISABLED if the adjustment of the [Global Time](#page-7-16) fails, because the external

**[SWS\_TtCan\_00038]** dThe function Can\_TTSetTimeCommand() shall only take ef-

**[SWS\_TtCan\_00039]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTSetTimeCommand() shall raise the error CAN\_TT\_E\_- NOT\_CURRENT\_MASTER if the [TTCAN Controller](#page-7-3) is not the current [Time Master](#page-7-15).c

**[SWS\_TtCan\_00040]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTSetTimeCommand() shall raise the error CAN\_E\_UNINIT

**[SWS\_TtCan\_00041]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTSetTimeCommand() shall raise the error CAN\_E\_-

*Parameters (out)* None *Return value* None

*Available via* Ttcan.h

have the "'Disc\_bit"' set.c*()*

if the driver is not yet initialized.c*()*

<span id="page-27-0"></span>**8.3.8 Can\_TTGlobalTimePreset**

*Service Name* Can\_TTGlobalTimePreset

**)**

*Syntax* void Can\_TTGlobalTimePreset **(**

uint8 Controller,

Can\_TTTimeType Can\_TTGlobalTimePreset

5

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

<span id="page-27-1"></span>**[SWS\_TtCan\_00097]** d

*Service ID [hex]* 0x3a

28 of 53

*()*

c*[\(SRS\\_TtCan\\_41005\)](#page-11-4)*

preset"

synchronization has been disabled during configuration.c*()*

fect if the [TTCAN Controller](#page-7-3) is the current [Time Master](#page-7-15).c*()*

PARAM\_CONTROLLER if the parameter Controller is out of range.c*()*

4

**[SWS\_TtCan\_00043]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTGlobalTimePreset() shall raise the error CAN\_E\_-

**[SWS\_TtCan\_00044]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTGlobalTimePreset() shall raise the error CAN\_E\_-

PARAM\_CONTROLLER if the parameter Controller is out of range.c*()*

*Parameters (in)* Controller Controller for which the NTU shall be adjusted.

*Description* Adjusts the NTU (network time unit) according to the value given by "NTU adjust". Together

**[SWS\_TtCan\_00046]** dThe function Can\_TTSetExtClockSyncCommand() shall

**[SWS\_TtCan\_00047]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTSetExtClockSyncCommand() shall raise the error

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

only take effect if the [TTCAN Controller](#page-7-3) is the current [Time Master](#page-7-15).c*()*

with the local oscillator period, "TUR adjust" can be derived from "NTU adjust".

New value for "global time preset"

*Parameters (in)* Controller Controller for which the "global time preset" shall be set

Can\_TTGlobalTime

Preset

*Description* Sets the value of "global time preset".

UNINIT if the driver is not yet initialized.c*()*

<span id="page-28-0"></span>**8.3.9 Can\_TTSetExtClockSyncCommand**

*Service Name* Can\_TTSetExtClockSyncCommand

**)**

*Syntax* void Can\_TTSetExtClockSyncCommand **(** uint8 Controller

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ttcan.h

c*[\(SRS\\_TtCan\\_41005\)](#page-11-4)*

<span id="page-28-1"></span>**[SWS\_TtCan\_00098]** d

*Service ID [hex]* 0x3b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ttcan.h

c*[\(SRS\\_TtCan\\_41005\)](#page-11-4)*

29 of 53

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

CAN\_TT\_E\_NOT\_CURRENT\_MASTER if the [TTCAN Controller](#page-7-3) is not the current

**[SWS\_TtCan\_00048]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTSetExtClockSyncCommand() shall raise the error

**[SWS\_TtCan\_00049]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTSetExtClockSyncCommand() shall raise the error

CAN\_E\_PARAM\_CONTROLLER if the parameter Controller is out of range.c*()*

[Time Master](#page-7-15).c*()*

<span id="page-29-0"></span>**8.3.10 Can\_TTSetNTUAdjust**

*Service Name* Can\_TTSetNTUAdjust

*Syntax* void Can\_TTSetNTUAdjust **(**

**)**

uint8 Controller,

derived from "NTU adjust".

CONTROLLER if the parameter Controller is out of range.c*()*

Additional optional TTCAN specific function definitions

<span id="page-29-1"></span>**8.4 Optional Function definitions**

Can\_TTTURType Can\_TTTURAdjust

*Parameters (in)* Controller Controller for which the "NTU adjust" shall be set

*Description* Sets the value of "NTU adjust". Together with the local oscillator period, "TUR adjust" can be

**[SWS\_TtCan\_00051]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTSetNTUAdjust() shall raise the error CAN\_E\_UNINIT if

**[SWS\_TtCan\_00052]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTSetNTUAdjust() shall raise the error CAN\_E\_PARAM\_-

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

Can\_TTTURAdjust New value for "NTU adjust" Value is given in microseconds.

<span id="page-29-2"></span>**[SWS\_TtCan\_00099]** d

*Service ID [hex]* 0x3c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ttcan.h

the driver is not yet initialized.c*()*

c*[\(SRS\\_TtCan\\_41005\)](#page-11-4)*

30 of 53

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

CAN\_E\_UNINIT if the driver is not yet initialized.c*()*

<span id="page-30-0"></span>**8.4.1 Can\_TTGetSyncQuality**

*Service Name* Can\_TTGetSyncQuality

*Syntax* void Can\_TTGetSyncQuality **(**

**)**

*Description* Gets the synchronization quality.

uint8 Controller,

boolean**\*** Can\_TTClockSpeed, boolean**\*** Can\_TTGlobalTimePhase

*Parameters (in)* Controller Controller from which the sync quality shall be retrieved

Can\_TTClockSpeed Address to store return value: True if the synchronization

with the time master.

**[SWS\_TtCan\_00057]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTGetSyncQuality() shall raise the error CAN\_E\_UNINIT

**[SWS\_TtCan\_00058]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTGetSyncQuality() shall raise the error CAN\_E\_-

**[SWS\_TtCan\_00059]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTGetSyncQuality() shall raise the error CAN\_E\_- PARAM\_POINTER and shall return E\_NOT\_OK if the parameter Can\_TTClockSpeed

5

— AUTOSAR CONFIDENTIAL —

PARAM\_CONTROLLER if the parameter Controller is out of range.c*()*

or the parameter Can\_TTGlobalTimePhase is a NULL pointer.c*()*

Can\_TTGlobalTimePhase Address to store return value: True if the global time is in phase

deviation is smaller than the "Synchronization deviation limit"

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

<span id="page-30-2"></span>**[SWS\_TtCan\_00101]** d

*Service ID [hex]* 0x47

*Parameters (inout)* None

*Return value* None

*Available via* Ttcan.h

if the driver is not yet initialized.c*()*

<span id="page-30-1"></span>**8.4.2 Can\_TTSetTimeMark**

*Service Name* Can\_TTSetTimeMark

<span id="page-30-3"></span>**[SWS\_TtCan\_00102]** d

31 of 53

c*[\(SRS\\_TtCan\\_41005\)](#page-11-4)*

*Parameters (out)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

4

Controller Controller for which the time mark shall be set Can\_TTTimeMark Gives the value of the time mark to be set.

**[SWS\_TtCan\_00061]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTSetTimeMark() shall raise the error CAN\_E\_UNINIT if

**[SWS\_TtCan\_00062]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTSetTimeMark() shall raise the error CAN\_E\_PARAM\_-

Can\_TTTimeSource Defines the time source for the time mark to be set.

*Syntax* void Can\_TTSetTimeMark **(**

**)**

*Service ID [hex]* 0x48

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ttcan.h

the driver is not yet initialized.c*()*

<span id="page-31-0"></span>**8.4.3 Can\_TTCancelTimeMark**

*Service Name* Can\_TTCancelTimeMark

*Description* Cancels the time mark.

*Syntax* void Can\_TTCancelTimeMark **(**

**)**

<span id="page-31-1"></span>**[SWS\_TtCan\_00103]** d

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None *Return value* None

32 of 53

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(SRS\\_TtCan\\_41005\)](#page-11-4)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

uint8 Controller,

*Description* Sets a new value for the time mark for the given time source.

CONTROLLER if the parameter Controller is out of range.c*()*

uint8 Controller

*Parameters (in)* Controller Controller for which the time mark shall be cancelled.

5

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

Can\_TTTimeType Can\_TTTimeMark, Can\_TTTimeSourceType Can\_TTTimeSource

4

**[SWS\_TtCan\_00064]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTCancelTimeMark() shall raise the error CAN\_E\_UNINIT

**[SWS\_TtCan\_00065]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTCancelTimeMark() shall raise the error CAN\_E\_-

*Parameters (in)* Controller Controller for which the time mark shall be acknowledged.

*Description* Acknowledges the time mark interrupt by resetting the flag in the interrupt vector register.

**[SWS\_TtCan\_00067]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTAckTimeMark() shall raise the error CAN\_E\_UNINIT if

**[SWS\_TtCan\_00068]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTAckTimeMark() shall raise the error CAN\_E\_PARAM\_-

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

PARAM\_CONTROLLER if the parameter Controller is out of range.c*()*

uint8 Controller

CONTROLLER if the parameter Controller is out of range.c*()*

*Available via* Ttcan.h

if the driver is not yet initialized.c*()*

<span id="page-32-0"></span>**8.4.4 Can\_TTAckTimeMark**

*Service Name* Can\_TTAckTimeMark

*Syntax* void Can\_TTAckTimeMark **(**

**)**

<span id="page-32-2"></span>**[SWS\_TtCan\_00104]** d

*Service ID [hex]* 0x4a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ttcan.h

the driver is not yet initialized.c*()*

<span id="page-32-1"></span>**8.4.5 Can\_TTEnableTimeMarkIRQ**

c*[\(SRS\\_TtCan\\_41005\)](#page-11-4)*

<span id="page-32-3"></span>**[SWS\_TtCan\_00105]** d

33 of 53

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

c*[\(SRS\\_TtCan\\_41005\)](#page-11-4)*

*Service Name* Can\_TTEnableTimeMarkIRQ

**)**

*Description* Enables the time mark interrupt.

UNINIT if the driver is not yet initialized.c*()*

<span id="page-33-0"></span>**8.4.6 Can\_TTDisableTimeMarkIRQ**

*Service Name* Can\_TTDisableTimeMarkIRQ

**)**

*Description* Disables the time mark interrupt.

UNINIT if the driver is not yet initialized.c*()*

*Syntax* void Can\_TTDisableTimeMarkIRQ **(**

uint8 Controller

*Service ID [hex]* 0x4b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ttcan.h

c*[\(SRS\\_TtCan\\_41005\)](#page-11-4)*

<span id="page-33-1"></span>**[SWS\_TtCan\_00106]** d

*Service ID [hex]* 0x4c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ttcan.h

c*[\(SRS\\_TtCan\\_41005\)](#page-11-4)*

34 of 53

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Can\_TTEnableTimeMarkIRQ **(**

uint8 Controller

*Parameters (in)* Controller Controller for which the time mark interrupt shall be enabled.

**[SWS\_TtCan\_00070]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTEnableTimeMarkIRQ() shall raise the error CAN\_E\_-

**[SWS\_TtCan\_00071]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTEnableTimeMarkIRQ() shall raise the error CAN\_E\_-

*Parameters (in)* Controller Controller for which the time mark interrupt shall be disabled.

**[SWS\_TtCan\_00073]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTDisableTimeMarkIRQ() shall raise the error CAN\_E\_-

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

PARAM\_CONTROLLER if the parameter Controller is out of range.c*()*

**[SWS\_TtCan\_00074]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTDisableTimeMarkIRQ() shall raise the error CAN\_E\_-

*Parameters (in)* Controller Controller from which the status of the time mark IRQ shall be retrieved.

*Parameters (out)* Can\_TTIRQStatus Address to store return value: True if the timer for the time mark is pending.

**[SWS\_TtCan\_00076]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTGetTimeMarkIRQStatus() shall raise the error CAN\_-

**[SWS\_TtCan\_00077]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTGetTimeMarkIRQStatus() shall raise the error CAN\_-

**[SWS\_TtCan\_00078]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTGetTimeMarkIRQStatus() shall raise the error CAN\_- E\_PARAM\_POINTER and shall return E\_NOT\_OK if the parameter Can\_TT IRQStatus

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

E\_PARAM\_CONTROLLER if the parameter Controller is out of range.c*()*

PARAM\_CONTROLLER if the parameter Controller is out of range.c*()*

<span id="page-34-0"></span>**8.4.7 Can\_TTGetTimeMarkIRQStatus**

*Service Name* Can\_TTGetTimeMarkIRQStatus

**)**

*Description* Gets the IRQ status of the time mark.

E\_UNINIT if the driver is not yet initialized.c*()*

*Syntax* void Can\_TTGetTimeMarkIRQStatus **(**

uint8 Controller, boolean**\*** Can\_TTIRQStatus

<span id="page-34-2"></span>**[SWS\_TtCan\_00107]** d

*Service ID [hex]* 0x4d

*Parameters (inout)* None

*Return value* None

*Available via* Ttcan.h

c*[\(SRS\\_TtCan\\_41005\)](#page-11-4)*

is a NULL pointer.c*()*

<span id="page-34-1"></span>**8.4.8 Can\_TTReceive**

**[SWS\_TtCan\_00108]** d

35 of 53

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Can\_TTReceive

*Service ID [hex]* 0

*Parameters (inout)* None

*Return value* None

*Available via* Ttcan.h

driver is not yet initialized.c*()*

<span id="page-35-1"></span>**8.5 Scheduled Functions**

<span id="page-35-2"></span>**8.5.1 Can\_TTMainFunction\_IRQ**

<span id="page-35-0"></span>**[SWS\_TtCan\_00113]** d

36 of 53

a NULL pointer.c*()*

*Parameters (out)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Can\_TTReceive **(**

**)**

uint8 Controller, uint8 Hrh,

Can\_IdType**\*** CanId, uint8**\*** CanDlc, uint8**\*** CanSduPtr

*Parameters (in)* Controller Controller for which data shall be read out

Data of the message in the requested HRH.

TROLLER if the parameter Controller is out of range.c*()*

Additional TTCAN specific scheduled function definitions

Hrh Hardware receive handle of the hardware object, to read the

CanId Address to store return value: Can ID of the received frame CanDlc Address to store return value: Length of the received frame

CanSduPtr Address to store return value: SDU of received frame

*Description* Reads received data from the controller by returning the pointer of the CanID, the DLC and the

**[SWS\_TtCan\_00110]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTReceive() shall raise the error CAN\_E\_UNINIT if the

**[SWS\_TtCan\_00111]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTReceive() shall raise the error CAN\_E\_PARAM\_CON-

**[SWS\_TtCan\_00112]** dIf development error detection for the [Ttcan module](#page-7-1) is enabled: The function Can\_TTReceive() shall raise the error CAN\_E\_PARAM\_POINTER and shall return E\_NOT\_OK if one of the parameter CanId, CanDlc or CanSduPtr is

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

received data from

*Service Name* Can\_TTMainFunction\_IRQ

for Can\_TTMainFunction\_IRQ(), too.

<span id="page-36-2"></span>Additional TTCAN specific mandatory interfaces

*API Function Header File Description*

CanIf\_TTApplWatchdogError TtcanIf.h Reports an application watchdog error.

CanIf\_TTMasterStateChange TtcanIf.h Reports change of the master state between

potential and current master.

• config error

• failed to serve appl. watchdog

• watch trigger reached

• Change of error level • Tx overflow / underflow • Synchronization failed • Init watch trigger

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

CanIf\_TTGap TtcanIf.h Reports the occurrence of a gap.

CanIf\_TTSevereError TtcanIf.h Reports one of the following errors:

CanIf\_TTStartOfCycle TtcanIf.h Reports the start of a basic cycle.

CanIf\_TTTimingError TtcanIf.h Reports one of the following errors:

may occur during time triggered operation as described in [\[1,](#page-8-3) ISO 11898-4].

Hint: These additional mandatory interfaces for TTCAN shall serve the interrupts that

— AUTOSAR CONFIDENTIAL —

CanIf\_TTTimeDisc TtcanIf.h Reports a time discontinuity.

*Service ID [hex]* 0x50

c*()*

*Available via* SchM\_Ttcan.h

<span id="page-36-0"></span>**8.6 Expected interfaces**

<span id="page-36-1"></span>**8.6.1 Mandatory interfaces**

**[SWS\_TtCan\_00082]** d

c*[\(SRS\\_TtCan\\_41008\)](#page-11-1)*

37 of 53

*Syntax* void Can\_TTMainFunction\_IRQ **(** void **)**

*Description* Polls the interrupt flags specific to TTCAN

Note: The generic items from CAN Driver SWS [\[4\]](#page-8-6) regarding the main functions apply

<span id="page-37-0"></span>**9 Sequence diagrams**

ception and Error Handling.

<span id="page-37-2"></span>**9.2 Wakeup sequence**

38 of 53

<span id="page-37-1"></span>**9.1 Interaction between Ttcan and TtcanIf module**

For sequence diagrams see the TTCAN Interface specification [\[7\]](#page-8-9) and CAN Interface specification [\[9\]](#page-8-11). There are described the complete sequences for Transmission, Re-

For Wakeup sequence diagrams refer to specification of ECU State Manager [\[10\]](#page-8-12).

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

<span id="page-38-0"></span>**10 Configuration specification**

SWS\_BSWGeneral].

[ule](#page-7-1).

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the [\[5,](#page-8-7) chapter 10.1 "Introduction to configuration specification" in

[chapter](#page-38-0) [10](#page-38-0) specifies the structure (containers) and the parameters of the [Ttcan mod-](#page-7-1)

**Figure 10.1: CAN Driver Time Triggered General Configuration**

The reference CanSupportTTCANRef is described in Specification of CAN Driver [\[4\]](#page-8-6),

**[SWS\_TtCan\_00157]** dThe TT Can Driver module shall reject configurations with par-

**Description** CanTTController is specified in the SWS TTCAN and contains the

— AUTOSAR CONFIDENTIAL —

<span id="page-38-3"></span>configuration parameters of the TTCAN controller(s) (which are needed in addition to the configuration parameters of the CAN controller(s)).

This container is only included and valid if TTCAN is supported by the controller, enabled (see CanSupportTTCANRef, ECUC\_Can\_00430),

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

tition mappings which are not supported by the implementation.c*()*

and used.

[Figure](#page-51-1) [10.1.2](#page-51-1) specifies published information of the [Ttcan module](#page-7-1).

<span id="page-38-1"></span>**10.1 Containers and configuration parameters**

Additional TTCAN specific configuration parameters

SWS Item Id *ECUC\_Can\_00430*.

**SWS Item** [ECUC\_Can\_00001] **Container Name** CanTTController **Parent Container** CanController

<span id="page-38-2"></span>**10.1.1 CanTTController**

**Configuration Parameters**

39 of 53

**Name** CanTTControllerApplWatchdogLimit [ECUC\_Can\_00139]

**Link time** –

**Link time** –

**Name** CanTTControllerExpectedTxTrigger [ECUC\_Can\_00136]

**Link time** –

— AUTOSAR CONFIDENTIAL —

**Description** Defines the value for cycle\_count\_max. Allowed values: 0x00: 1 basic

**Name** CanTTControllerCycleCountMax [ECUC\_Can\_00138]

**Description** Defines the maximum time period (unit is 256 times NTU) after which the application has to serve the watchdog.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

cycle 0x01: 2 basic cycles 0x03: 4 basic cycles 0x07: 8 basic cycles 0x0F: 16 basic cycles 0x1F: 32 basic cycles 0x3F: 64 basic cycles

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

**Parent Container** [CanTTController](#page-38-3)

**Type** EcucIntegerParamDef

true

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

40 of 53

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 63

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Range** 0 .. 255

**Scope / Dependency** scope: local

**Parent Container** [CanTTController](#page-38-3)

**Type** EcucIntegerParamDef

**Parent Container** [CanTTController](#page-38-3)

**Type** EcucIntegerParamDef

true

**Description** Number of expected\_tx\_trigger.

true

**Name** CanTTControllerExternalClockSynchronisation [ECUC\_Can\_00135]

**Description** Enables/disables the external clock synchronization. TRUE: External

CanTTControllerLevel2 equals TRUE.

**Link time** –

**Name** CanTTControllerGlobalTimeFiltering [ECUC\_Can\_00134]

**Description** Enables/disables the global time filtering. TRUE: Global time filtering enabled. FALSE: Global time filtering disabled.

CanTTControllerLevel2 equals TRUE.

**Link time** –

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

**Name** CanTTControllerInitialRefOffset [ECUC\_Can\_00128]

**Description** Defines the initial value for ref trigger offset.

This parameter shall only be configurable if parameter

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: CanTTControllerLevel2 (ECUC\_Can\_00131)

This parameter shall only be configurable if parameter

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: CanTTControllerLevel2 (ECUC\_Can\_00131)

clock synchronization enabled. FALSE: External clock synchronization

**Parent Container** [CanTTController](#page-38-3)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: ECU

**Parent Container** [CanTTController](#page-38-3)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

**Parent Container** [CanTTController](#page-38-3)

**Type** EcucIntegerParamDef

true

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value**

41 of 53

**Range** 0 .. 127

true

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

true

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

disabled.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

respective interrupt. Bit Position set to 0: Disable respective interrupt.

Bit Position / Interrupt Source: 10: Application Watchdog. 9: Watch Trigger reached. 8: Initialization Watch Trigger reached. 7: Change of Error Level. 6: Tx Overflow. 5: Tx Underflow. 4: Global Time Error. 3: Gap. 2: Start of Cycle. 1: Time Discontinuity. 0: Master State Change.

Bit position "1: Time Discontinuity" and "4: Global Time Error" shall only be configurable if parameter CanTTControllerLevel2 equals TRUE.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: CanTTControllerLevel2 (ECUC\_Can\_00131)

If this parameter is set to FALSE then all parameters with dependency

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

**Link time** –

**Link time** –

**Description** Defines whether Level 2 or Level 1 is used. TRUE: Level 2. FALSE:

**Link time** –

— AUTOSAR CONFIDENTIAL —

to CanTTControllerLevel2 need not be configured.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Name** CanTTControllerLevel2 [ECUC\_Can\_00131]

Level 1.

**Description** Enables/disables the respective interrupts. Bit Position set to 1: Enable

**Name** CanTTControllerInterruptEnable [ECUC\_Can\_00140]

**Value Configuration**

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 1023

**Scope / Dependency** scope: local

**Parent Container** [CanTTController](#page-38-3)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

true

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

42 of 53

**Parent Container** [CanTTController](#page-38-3)

**Type** EcucIntegerParamDef

true

**Class**

**Name** CanTTControllerNTUConfig [ECUC\_Can\_00141]

**Description** Defines the config value for NTU (network time unit). Value given in

CanTTControllerLevel2 equals TRUE.

**Link time** –

**Name** CanTTControllerOperationMode [ECUC\_Can\_00127]

TIME\_TRIGGERED

CAN\_TT\_EVENT\_TRIGG

CAN\_TT\_TIME\_TRIGGER

**Link time** –

**Description** Defines the maximum synchronization deviation: Given as a

**Name** CanTTControllerSyncDeviation [ECUC\_Can\_00132]

microseconds. The value configured shall be greater than 0. Together with the local oscillator period, the TUR (time unit ratio) can be derived from the NTU. This parameter shall only be configurable if parameter

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: CanTTControllerLevel2 (ECUC\_Can\_00131)

operation

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

parameter CanTTControllerLevel2 equals TRUE.

— AUTOSAR CONFIDENTIAL —

percentage value of the NTU (network time unit). The value configured shall be greater than 0. This parameter shall only be configurable if

Event-synchronized time triggered

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

Time triggered operation

Event triggered operation (normal can operation without time schedule)

**Parent Container** [CanTTController](#page-38-3)

**Type** EcucFloatParamDef

true

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** [0 .. 100]

**Scope / Dependency** scope: ECU

**Parent Container** [CanTTController](#page-38-3)

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default Value**

43 of 53

**Range** [0 .. 100]

**Parent Container** [CanTTController](#page-38-3)

**Type** EcucFloatParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Description** Defines the operation mode.

**Type** EcucEnumerationParamDef **Range** CAN\_TT\_EVENT\_SYNC\_

ERED

ED

true

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: CanTTControllerLevel2 (ECUC\_Can\_00131)

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

**Link time** –

**Name** CanTTControllerTimeMasterPriority [ECUC\_Can\_00130]

**Link time** –

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

**Description** Defines whether the controller acts as a potential time master. TRUE: Potential time master. FALSE: Time slave.

**Name** CanTTControllerTimeMaster [ECUC\_Can\_00129]

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Parent Container** [CanTTController](#page-38-3)

**Scope / Dependency** scope: ECU

**Parent Container** [CanTTController](#page-38-3)

**Type** EcucIntegerParamDef

**Type** EcucBooleanParamDef

true

**Description** Defines the time master priority.

true

**Multiplicity** 1

**Multiplicity** 1

**Range** 0 .. 7

**Scope / Dependency** scope: ECU

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

44 of 53

**Value Configuration**

**Value**

**Class**

true

**Value**

**Class**

**Name** CanTTControllerTURRestore [ECUC\_Can\_00133]

disabled.

**Description** Enables/disables the TUR restore. Note that the value configured for

CanTTControllerLevel2 equals TRUE.

**Link time** –

**Name** CanTTControllerTxEnableWindowLength [ECUC\_Can\_00137]

**Description** Length of the tx enable window given in CAN bit times. Definition

**Link time** –

**Name** CanTTControllerWatchTriggerGapTimeMark [ECUC\_Can\_00158]

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

TUR can be derived from the value configured for NTU and the local oscillator preriod. TRUE: TUR restore enabled. FALSE: TUR restore

This parameter shall only be configurable if parameter

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: CanTTControllerLevel2 (ECUC\_Can\_00131)

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

parameter "CanTTControllerTxEnableWindowlength" is used such that: Length of enable window = CanTTControllerTxEnableWindowLength +

**Parent Container** [CanTTController](#page-38-3)

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

**Parent Container** [CanTTController](#page-38-3)

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Value**

45 of 53

**Value Configuration**

**Value**

**Class**

**Range** 1 .. 16

**Scope / Dependency** scope: ECU

**Range** 0 .. 65535

**Multiplicity** 1

**Parent Container** [CanTTController](#page-38-3)

**Type** EcucIntegerParamDef

1

true

**Description** watch trigger time mark after a gap

true

**Type** EcucIntegerParamDef

true

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

POLLING Polling Mode of operation.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

partitions. The ECUC partition referenced is a subset of the ECUC

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

**Link time** –

**Name** CanTTControllerWatchTriggerTimeMark [ECUC\_Can\_00157]

**Link time** –

**Description** Enables / disables API Can\_MainFunction\_BusOff() for handling busoff

**Value Configuration**

**Scope / Dependency** scope: local

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [CanTTController](#page-38-3)

**Scope / Dependency** scope: ECU

**Multiplicity** 0..1

**Post-Build Variant**

**Post-Build Variant**

**Multiplicity**

**Value**

46 of 53

**Parent Container** [CanTTController](#page-38-3)

**Type** Reference to EcucPartition

false

true

**Type** EcucEnumerationParamDef

true

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [CanTTController](#page-38-3)

**Description** watch trigger time mark

**Type** EcucIntegerParamDef

true

**Name** CanTTIRQProcessing [ECUC\_Can\_00142]

events in polling mode.

**Range** INTERRUPT Interrupt Mode of operation.

**Link time** –

**Name** CanTTControllerEcucPartitionRef [ECUC\_Can\_00493]

**Description** Maps the Time triggered CAN controller to zero or one ECUC

partitions where the CAN driver is mapped to.

— AUTOSAR CONFIDENTIAL —

**Class**

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

**Multiplicity**

**Class**

47 of 53

**Configuration Class**

**Value Configuration**

**No Included Containers**

**Scope / Dependency** scope: ECU

**Figure 10.2: CAN Driver Time Triggered Controller Configuration**

**[SWS\_TtCan\_CONSTR\_00001]** dThe ECUC partitions referenced by CanTTControllerEcucPartitionRef shall be a subset of the ECUC partitions referenced

**[SWS\_TtCan\_CONSTR\_00002]** dCanTTController and CanTrcvChannel of one

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

communication channel shall all reference the same ECUC partition.c*()*

by CanEcucPartitionRef.c*()*

48 of 53

<span id="page-48-0"></span>**10.1.2 CanTTHardwareObjectTrigger**

**SWS Item** [ECUC\_Can\_00002]

**Parent Container** CanHardwareObject

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 63

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

49 of 53

**Range** 1 .. 64

**Scope / Dependency** scope: ECU

**Container Name** CanTTHardwareObjectTrigger

**Parent Container** [CanTTHardwareObjectTrigger](#page-48-1)

true

**Parent Container** [CanTTHardwareObjectTrigger](#page-48-1) **Description** Defines the repeat\_factor.

true

**Type** EcucIntegerParamDef

**Type** EcucIntegerParamDef

**Description** CanTTHardwareObjectTrigger is specified in the SWS TTCAN and

(parameters) of CAN Hardware Objects.

**Description** Defines the cycle\_offset. CanTTHardwareObjectBaseCycle must be not greater than cycle\_count\_max.

ECUC\_Can\_00430), and used.

**Link time** –

**Name** CanTTHardwareObjectCycleRepetition [ECUC\_Can\_00148]

**Link time** –

— AUTOSAR CONFIDENTIAL —

**Name** CanTTHardwareObjectBaseCycle [ECUC\_Can\_00147]

<span id="page-48-1"></span>contains the configuration (parameters) of TTCAN triggers for Hardware Objects, which are additional to the configuration

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

CanTTHardwareObjectCycleRepetition shall be a power of two (2), greater than cycle\_offset but not greater than cycle\_count\_max + 1.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

controller and, enabled (see CanSupportTTCANRef,

This container is only included and valid if TTCAN is supported by the

**Name** CanTTHardwareObjectTimeMark [ECUC\_Can\_00146]

given in cycle time.

**Description** Defines the point in time, when the trigger will be activated. Value is

**Link time** –

**Description** Sequential number which allows separation of different TTCAN triggers

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** CanTTHardwareObjectTriggerType [ECUC\_Can\_00145]

**Description** Defines the type of the trigger associated with the hardware object.

CAN\_TT\_TX\_REF\_TRIGGER\_GAP, CAN\_TT\_TX\_TRIGGER\_MERGED, CAN\_TT\_TX\_TRIGGER\_SINGLE, CAN\_TT\_TX\_TRIGGER\_EXCLUSIVE.

**Range** CAN\_TT\_RX\_TRIGGER Trigger for verifying the successful

— AUTOSAR CONFIDENTIAL —

CAN\_TT\_TX\_REF\_TRIG

This parameter depends on plain CAN parameter

this parameter is fixed to CAN\_TT\_RX\_TRIGGER. If

literals is configurable: CAN\_TT\_TX\_REF\_TRIGGER,

CAN\_OBJECT\_TYPE. If CAN\_OBJECT\_TYPE equals RECEIVE than

reception of messages.

Trigger for transmitting the reference

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

CAN\_OBJECT\_TYPE equals TRANSMIT than one of the following

message.

configured for one and the same hardware object.

**Name** CanTTHardwareObjectTriggerId [ECUC\_Can\_00155]

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Parent Container** [CanTTHardwareObjectTrigger](#page-48-1)

true

**Parent Container** [CanTTHardwareObjectTrigger](#page-48-1)

false

**Parent Container** [CanTTHardwareObjectTrigger](#page-48-1)

**Type** EcucEnumerationParamDef

GER

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

50 of 53

**Range** 0 .. 63

**Scope / Dependency** scope: local

**Multiplicity** 1

Trigger for transmitting the reference message in case no event occurs after

Trigger for transmitting a message in

Note, that messages in an exclusive window are transmitted continuously, i.e. regardless whether the same message has been transmitted before, the message, which is currently

available, will be transmitted every time

Trigger for transmitting a message inside a merged arbitration window (the last tx trigger in a merged arbitration window is of type

CAN\_TT\_TX\_TRIGGER\_SINGLE).

Note, that messages in an arbitration window are transmitted only, if new

transmission was not successful, it will be repeated at the next tx trigger for this message. When the transmission was successful, this message will not be transmitted again at the next tx triggers until a new message for this tx

Trigger for transmitting a message in a single (non-merged) arbitration window (or the last tx trigger in a merged

Note, that messages in an arbitration window are transmitted only, if new

transmission was not successful, it will be repeated at the next tx trigger for this message. When the transmission was successful, this message will not be transmitted again at the next tx triggers until a new message for this tx

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

data is available. When the

trigger is provided.

arbitration window).

trigger is provided.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

data is available. When the

an exclusive time window.

the tx trigger occurs.

a gap.

CAN\_TT\_TX\_REF\_TRIG

CAN\_TT\_TX\_TRIGGER\_

CAN\_TT\_TX\_TRIGGER\_

CAN\_TT\_TX\_TRIGGER\_

**Link time** –

dependency: CAN\_OBJECT\_TYPE

— AUTOSAR CONFIDENTIAL —

SINGLE

true

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Value**

**Class**

51 of 53

GER\_GAP

EXCLUSIVE

MERGED

<span id="page-51-1"></span>**Figure 10.3: CAN Driver Time Triggered Hardware Object Configuration**

For details refer to the chapter 10.3 "'Published Information"' in *SWS\_BSWGeneral* [\[5\]](#page-8-7)

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver

**No Included Containers**

<span id="page-51-0"></span>**10.2 Published information**

52 of 53

<span id="page-52-0"></span>**A Not applicable requirements**

53 of 53

**[SWS\_TtCan\_00726]** dThese requirements are not applicable to this specification.c*()*

— AUTOSAR CONFIDENTIAL —

Document ID 432: AUTOSAR\_SWS\_TTCANDriver