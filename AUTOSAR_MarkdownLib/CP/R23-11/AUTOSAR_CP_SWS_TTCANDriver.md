**Document Title** Specification of TTCAN Driver

**Document Change History**

• Editorial changes

Can\_TTTURType

• Editorial changes

• No content changes

• Editorial changes

• Editorial changes

• Header File Cleanup

in un-initialized state

• Editorial changes

5

1 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

• MCAL Multicore Distribution

• Replace Can\_ReturnType with Std\_ReturnType overlay

published

• Add Definition of datatype

• Fix Can\_TTReceive Service ID

• Changed Document Status from Final to

• Inconsistent behavior of BSW modules

**Document Owner** AUTOSAR **Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R23-11

2023-11-23 R23-11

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

AUTOSAR Release Management

**Document Identification No** 432

4

• Remove CCMSM

• Editorial changes

• Fixed error section

• Updated disclaimer

• Updated description of TTCAN EcuC

• Removed timing in [\[SWS\\_TtCan\\_00113\]](#page-36-0)

• Formal update for traceability analysis

• Editorial changes

• Editorial changes

• Editorial changes

• Updated scope of parameters

• Aligned to General Documents

• Updated artifacts of configuration

• Provided min/max values of configuration parameters

• New tracebility matrix

section

Administration • Initial Release

2 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

containers

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

Administration

Administration

Administration

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

2014-03-31 4.1.3

2013-10-31 4.1.2

2013-03-15 4.1.1 AUTOSAR

2011-12-22 4.0.3 AUTOSAR

2009-12-18 4.0.1 AUTOSAR

2010-02-02 3.1.4 AUTOSAR

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-8-0) 9

[3 Related documentation](#page-9-0) 10

[4 Constraints and assumptions](#page-10-0) 11

[5 Dependencies to other modules](#page-11-0) 12

[6 Requirements Tracing](#page-12-0) 13

[7 Functional specification](#page-13-0) 14

[8 API specification](#page-19-0) 20

4 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

[8.1 Imported types](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2 Type definitions](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2.1 Can\\_TTTimeType](#page-19-3) . . . . . . . . . . . . . . . . . . . . . . . . . 20 [8.2.2 Can\\_TTMasterSlaveModeType](#page-20-0) . . . . . . . . . . . . . . . . . . 21 [8.2.3 Can\\_TTSyncModeEnumType](#page-20-1) . . . . . . . . . . . . . . . . . . . 21 [8.2.4 Can\\_TTMasterStateType](#page-20-2) . . . . . . . . . . . . . . . . . . . . . 21 [8.2.5 Can\\_TTErrorLevelEnumType](#page-21-0) . . . . . . . . . . . . . . . . . . . 22 [8.2.6 Can\\_TTErrorLevelType](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . 22 [8.2.7 Can\\_TTTimeSourceType](#page-22-0) . . . . . . . . . . . . . . . . . . . . . 23 [8.2.8 Can\\_TTTURType](#page-22-1) . . . . . . . . . . . . . . . . . . . . . . . . . 23

[7.1 TTCAN Controller State Machine](#page-13-1) . . . . . . . . . . . . . . . . . . . . . . 14 [7.1.1 TTCAN Controller specific State Description](#page-13-2) . . . . . . . . . . 14 [7.1.2 TTCAN Controller specific State Transitions](#page-13-3) . . . . . . . . . . . 14 [7.2 L-PDU Transmission](#page-14-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 15 [7.2.1 Priority Inversion](#page-15-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.3 L-PDU Reception](#page-15-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.4 Synchronization](#page-15-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 16 [7.4.1 Event Synchronization](#page-16-0) . . . . . . . . . . . . . . . . . . . . . . . 17 [7.5 Time-Triggered Operation](#page-16-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.6 Application Watchdog](#page-16-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 17 [7.7 TTCAN error handling](#page-17-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.8 Error Classification](#page-17-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.8.1 Development Errors](#page-17-2) . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.8.2 Runtime Errors](#page-17-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.8.3 Transient Faults](#page-17-4) . . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.8.4 Production Errors](#page-17-5) . . . . . . . . . . . . . . . . . . . . . . . . . 18 [7.8.5 Extended Production Errors](#page-18-0) . . . . . . . . . . . . . . . . . . . . 19

[5.1 TTCAN Interface](#page-11-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 12

[3.1 Input documents & related standards and norms](#page-9-1) . . . . . . . . . . . . . 10 [3.2 Related specification](#page-9-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 10

**Contents**

[8.3 Function definitions](#page-22-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 23 [8.3.1 Can\\_TTGetControllerTime](#page-23-0) . . . . . . . . . . . . . . . . . . . . 24 [8.3.2 Can\\_TTGetMasterState](#page-24-0) . . . . . . . . . . . . . . . . . . . . . . 25 [8.3.3 Can\\_TTGetNTUActual](#page-24-1) . . . . . . . . . . . . . . . . . . . . . . 25 [8.3.4 Can\\_TTGetErrorLevel](#page-25-0) . . . . . . . . . . . . . . . . . . . . . . . 26 [8.3.5 Can\\_TTSetNextIsGap](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.6 Can\\_TTSetEndOfGap](#page-26-1) . . . . . . . . . . . . . . . . . . . . . . . 27 [8.3.7 Can\\_TTSetTimeCommand](#page-27-0) . . . . . . . . . . . . . . . . . . . . 28 [8.3.8 Can\\_TTGlobalTimePreset](#page-28-0) . . . . . . . . . . . . . . . . . . . . 29 [8.3.9 Can\\_TTSetExtClockSyncCommand](#page-29-0) . . . . . . . . . . . . . . . 30 [8.3.10 Can\\_TTSetNTUAdjust](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . 31 [8.4 Optional Function definitions](#page-30-1) . . . . . . . . . . . . . . . . . . . . . . . . . 31 [8.4.1 Can\\_TTGetSyncQuality](#page-30-2) . . . . . . . . . . . . . . . . . . . . . . 31 [8.4.2 Can\\_TTSetTimeMark](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . 32 [8.4.3 Can\\_TTCancelTimeMark](#page-32-0) . . . . . . . . . . . . . . . . . . . . . 33 [8.4.4 Can\\_TTAckTimeMark](#page-32-1) . . . . . . . . . . . . . . . . . . . . . . . 33 [8.4.5 Can\\_TTEnableTimeMarkIRQ](#page-33-0) . . . . . . . . . . . . . . . . . . . 34 [8.4.6 Can\\_TTDisableTimeMarkIRQ](#page-34-0) . . . . . . . . . . . . . . . . . . 35 [8.4.7 Can\\_TTGetTimeMarkIRQStatus](#page-34-1) . . . . . . . . . . . . . . . . . 35 [8.4.8 Can\\_TTReceive](#page-35-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 36 [8.5 Scheduled Functions](#page-36-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.5.1 Can\\_TTMainFunction\\_IRQ](#page-36-2) . . . . . . . . . . . . . . . . . . . . 37 [8.6 Expected interfaces](#page-36-3) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 37 [8.6.1 Mandatory interfaces](#page-36-4) . . . . . . . . . . . . . . . . . . . . . . . 37

[9 Sequence diagrams](#page-38-0) 39

[10 Configuration specification](#page-39-0) 40

[A Not applicable requirements](#page-52-0) 53

[B Change History](#page-53-0) 54

5 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

[R22-11](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [B.1.1 Added Specification Items in R22-11](#page-53-2) . . . . . . . . . . . . . . . 54 [B.1.2 Changed Specification Items in R22-11](#page-53-3) . . . . . . . . . . . . . 54 [B.1.3 Deleted Specification Items in R22-11](#page-53-4) . . . . . . . . . . . . . . 54 [B.1.4 Added Constraints in R22-11](#page-53-5) . . . . . . . . . . . . . . . . . . . 54 [B.1.5 Changed Constraints in R22-11](#page-53-6) . . . . . . . . . . . . . . . . . 54 [B.1.6 Deleted Constraints in R22-11](#page-53-7) . . . . . . . . . . . . . . . . . . 54

[B.1 Change History of this document according to AUTOSAR Release](#page-53-1)

[9.1 Interaction between Ttcan and TtcanIf module](#page-38-1) . . . . . . . . . . . . . . . 39 [9.2 Wakeup sequence](#page-38-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39

[10.1 Containers and configuration parameters](#page-39-1) . . . . . . . . . . . . . . . . . . 40 [10.1.1 CanTTController](#page-39-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 40 [10.1.2 CanTTHardwareObjectTrigger](#page-48-0) . . . . . . . . . . . . . . . . . . 49 [10.2 Published information](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52

[B.2 Change History of this document according to AUTOSAR Release](#page-54-0)

6 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

[R23-11](#page-54-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 55 [B.2.1 Added Specification Items in R23-11](#page-54-1) . . . . . . . . . . . . . . . 55 [B.2.2 Changed Specification Items in R23-11](#page-54-2) . . . . . . . . . . . . . 55 [B.2.3 Deleted Specification Items in R23-11](#page-54-3) . . . . . . . . . . . . . . 55 [B.2.4 Added Constraints in R23-11](#page-54-4) . . . . . . . . . . . . . . . . . . . 55 [B.2.5 Changed Constraints in R23-11](#page-54-5) . . . . . . . . . . . . . . . . . 55 [B.2.6 Deleted Constraints in R23-11](#page-54-6) . . . . . . . . . . . . . . . . . . 55

<span id="page-6-0"></span>**1 Introduction and functional overview**

offers a hardware independent API to the upper layer.

information is given for a better understanding.

(see also SRS\_SPAL\_12092).

hardware.

This specification specifies the functionality, API and the configuration of the AUTOSAR Basic Software module TTCAN Driver (called "'Ttcan module"' in this document).

The base for this document is ISO 11898-4 [\[1\]](#page-9-3). It is assumed that the reader is familiar with this specification. This document will not describe TTCAN functionality again.

The [Ttcan module](#page-8-1) is part of the lowest layer, performs the hardware access and

The only upper layer that has access to the [Ttcan module](#page-8-1) is the [TtcanIf](#page-8-2) module

The [Ttcan](#page-8-1) module is an extension of the Can module so this document shall only provide information and specifications which differ from the CAN stack. Some general

**Figure 1.1: AUTOSAR TTCAN Layer Model (see [\[2\]](#page-9-4))**

The [Ttcan module](#page-8-1) provides services for initiating transmissions and calls the callback functions of the [TtcanIf module](#page-8-2) for notifying events, independently from the

Furthermore, it provides services to control the behavior and state of the [TTCAN Con-](#page-8-3)

7 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

[trollers](#page-8-3) that are belonging to the same TTCAN Hardware Unit.

Several [TTCAN Controllers](#page-8-3) can be controlled by a single [Ttcan module](#page-8-1) as long

Messages, which are configured for [Exclusive Time Windows](#page-8-4), will be transmitted periodically with every [Tx\\_Trigger](#page-8-5) configured for this message ([Continuous](#page-8-6)

Messages, which are configured for [Arbitrating Time Windows](#page-8-7), will be transmit-

8 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

as they belong to the same TTCAN Hardware Unit.

ted only once per transmit request ([Single Shot](#page-8-8)).

[Transmission](#page-8-6)).

<span id="page-8-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation / Acronym: Description:**

<span id="page-8-10"></span><span id="page-8-7"></span>Arbitrating Time Window See ISO 11898-4 [\[1\]](#page-9-3) Basic Cycle See ISO 11898-4 [\[1\]](#page-9-3) BSW Basic Software CanIf CAN Interface

Current Time Master See ISO 11898-4 [\[1\]](#page-9-3)

<span id="page-8-4"></span>Cycle Time See ISO 11898-4 [\[1\]](#page-9-3) Exclusive Time Window See ISO 11898-4 [\[1\]](#page-9-3) Global Time See ISO 11898-4 [\[1\]](#page-9-3)

<span id="page-8-16"></span>Hardware Receive Handle

(HRH)

module that are not included in the [\[3,](#page-9-5) AUTOSAR glossary].

filtering.

object.

MCAL Microcontroller Abstraction Layer

<span id="page-8-9"></span>L-PDU Protocol Data Unit for the data link layer (DLL)

[Transmission](#page-8-6).

<span id="page-8-3"></span><span id="page-8-1"></span>TTCAN Controller A TTCAN Controller serves exactly one physical channel. TtcanDrv CAN Driver module with enabled TTCAN functionality TtcanIf CAN Interface module with enabled TTCAN functionality

9 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

ISR Interrupt Service Routine

<span id="page-8-13"></span>Local Time See ISO 11898-4 [\[1\]](#page-9-3) Matrix Cycle See ISO 11898-4 [\[1\]](#page-9-3)

<span id="page-8-11"></span>NTU See ISO 11898-4 [\[1\]](#page-9-3) Reference Message See ISO 11898-4 [\[1\]](#page-9-3)

<span id="page-8-15"></span><span id="page-8-14"></span>System Matrix See ISO 11898-4 [\[1\]](#page-9-3) Time Gap See ISO 11898-4 [\[1\]](#page-9-3) Time Master See ISO 11898-4 [\[1\]](#page-9-3) Time Window See ISO 11898-4 [\[1\]](#page-9-3) Transmission Column See ISO 11898-4 [\[1\]](#page-9-3) Transmit Trigger Event See ISO 11898-4 [\[1\]](#page-9-3)

<span id="page-8-5"></span><span id="page-8-2"></span>Tx\_Trigger See ISO 11898-4 [\[1\]](#page-9-3)

The glossary below includes acronyms and abbreviations relevant to the TTCAN Driver

<span id="page-8-12"></span><span id="page-8-6"></span>Continuous Transmission Contrary to [Single Shot](#page-8-8) a message will be transmitted cyclically even without a new transmit request.

DLC Data Length Code (part of [L-PDU](#page-8-9) that describes the SDU length)

Inner Priority Inversion Transmission of a high-priority [L-PDU](#page-8-9) is prevented by the presence

<span id="page-8-8"></span>Single Shot A message will be transmitted only once contrary to [Continuous](#page-8-6)

The Hardware Receive Handle (HRH) is defined and provided by the TTCAN driver. Typically each HRH represents exactly one hardware object. The HRH can be used to optimize software

of a pending low-priority [L-PDU](#page-8-9) in the same transmit hardware

<span id="page-9-0"></span>**3 Related documentation**

triggered communication

<span id="page-9-4"></span>[2] Layered Software Architecture

AUTOSAR\_FO\_TR\_Glossary

AUTOSAR\_CP\_SWS\_CANDriver

AUTOSAR\_CP\_SWS\_BSWGeneral

<span id="page-9-8"></span>[6] Specification of CAN Transceiver Driver

AUTOSAR\_CP\_SWS\_TTCANInterface

AUTOSAR\_CP\_SWS\_WatchdogDriver

AUTOSAR\_CP\_SWS\_CANInterface

General], which is also valid for TTCAN Driver.

AUTOSAR\_CP\_SWS\_ECUStateManager

<span id="page-9-12"></span>[10] Specification of ECU State Manager

<span id="page-9-9"></span>[7] Specification of TTCAN Interface

<span id="page-9-10"></span>[8] Specification of Watchdog Driver

<span id="page-9-11"></span>[9] Specification of CAN Interface

<span id="page-9-2"></span>**3.2 Related specification**

quired specification for TTCAN Driver.

<span id="page-9-6"></span>[4] Specification of CAN Driver

ment.

<span id="page-9-5"></span>[3] Glossary

All documents of the referenced CAN Driver document [\[4\]](#page-9-6) are also valid for this docu-

<span id="page-9-3"></span>[1] ISO 11898-4:2004 - Road vehicles - Controller area network (CAN) - Part 4:Time-

AUTOSAR provides a General Specification on Basic Software modules [\[5,](#page-9-7) SWS BSW

Thus, the specification SWS BSW General shall be considered as additional and re-

10 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

<span id="page-9-1"></span>**3.1 Input documents & related standards and norms**

AUTOSAR\_CP\_EXP\_LayeredSoftwareArchitecture

<span id="page-9-7"></span>[5] General Specification of Basic Software Modules

AUTOSAR\_CP\_SWS\_CANTransceiverDriver

<span id="page-10-0"></span>**4 Constraints and assumptions**

Driver module [\[6\]](#page-9-8).

The constraints and assumptions of the [Ttcan module](#page-8-1) are the same as for the CAN

11 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

<span id="page-11-0"></span>**5 Dependencies to other modules**

the [TTCAN Driver module](#page-8-1).

<span id="page-11-1"></span>**5.1 TTCAN Interface**

[terface](#page-8-2) (refer to [section](#page-36-3) [8.6\)](#page-36-3).

This chapter contains brief descriptions of configuration information and services, which are additional required by the [TTCAN Driver module](#page-8-1) from other modules.

The dependencies described in the referenced CAN Driver module [\[6\]](#page-9-8) also apply for

The [TTCAN Driver](#page-8-1) needs additional callback functions provided by the [TTCAN In-](#page-8-2)

12 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

[\[SWS\\_TtCan\\_00156\]](#page-14-1)

[\[SWS\\_TtCan\\_00107\]](#page-34-3)

[\[SWS\\_TtCan\\_00095\]](#page-26-3)

[\[SWS\\_TtCan\\_00126\]](#page-17-8)

[\[SWS\\_TtCan\\_00126\]](#page-17-8)

[\[SWS\\_TtCan\\_00123\]](#page-14-5)

[\[SWS\\_TtCan\\_00004\]](#page-15-3) [\[SWS\\_TtCan\\_00005\]](#page-15-4) [\[SWS\\_TtCan\\_00006\]](#page-15-5) [\[SWS\\_TtCan\\_00091\]](#page-24-2) [\[SWS\\_TtCan\\_00092\]](#page-24-3) [\[SWS\\_TtCan\\_00093\]](#page-25-1) [\[SWS\\_TtCan\\_00094\]](#page-26-2) [\[SWS\\_TtCan\\_00095\]](#page-26-3) [\[SWS\\_TtCan\\_00096\]](#page-27-1) [\[SWS\\_TtCan\\_00097\]](#page-28-1) [\[SWS\\_TtCan\\_00098\]](#page-29-1) [\[SWS\\_TtCan\\_00099\]](#page-30-3) [\[SWS\\_TtCan\\_00101\]](#page-30-4) [\[SWS\\_TtCan\\_00102\]](#page-31-1) [\[SWS\\_TtCan\\_00103\]](#page-32-2) [\[SWS\\_TtCan\\_00104\]](#page-32-3) [\[SWS\\_TtCan\\_00105\]](#page-33-1) [\[SWS\\_TtCan\\_00106\]](#page-34-2)

[\[SWS\\_TtCan\\_00007\]](#page-16-3) [\[SWS\\_TtCan\\_00094\]](#page-26-2)

[\[SWS\\_TtCan\\_00009\]](#page-16-4) [\[SWS\\_TtCan\\_00124\]](#page-17-7)

[\[SWS\\_TtCan\\_00082\]](#page-36-5) [\[SWS\\_TtCan\\_00120\]](#page-14-2)

[\[SWS\\_TtCan\\_00121\]](#page-14-3) [\[SWS\\_TtCan\\_00122\]](#page-14-4)

<span id="page-12-0"></span>**6 Requirements Tracing**

<span id="page-12-3"></span>**[SRS\_TtCan\_41003]** The Hardware Object Handles shall

<span id="page-12-4"></span>**[SRS\_TtCan\_41005]** The CAN Driver with TTCAN

<span id="page-12-5"></span>**[SRS\_TtCan\_41006]** The CAN Driver with TTCAN

<span id="page-12-6"></span>**[SRS\_TtCan\_41007]** The CAN Driver with TTCAN

<span id="page-12-2"></span>**[SRS\_TtCan\_41009]** The CAN Driver with TTCAN

configuration.

purposes.

communication.

11898-4:2004.

<span id="page-12-1"></span>**[SRS\_TtCan\_41008]** The CAN Driver with enabled TTCAN

**Requirement Description Satisfied by**

<span id="page-12-7"></span>**[SRS\_BSW\_00337]** Classification of development errors [\[SWS\\_TtCan\\_00010\]](#page-17-6)

be mappable to all types of time windows defined in ISO 11898 by

functionality shall provide means for influencing timing parameters and providing information from the TTCAN controller for synchronization

functionality shall support the event synchronized time-triggered

functionality shall indicate occurred events according to chapter 10.2.2 "Interrupt\_Status\_Vector" of ISO

functionality shall not recover from severe error (S3) automatically.

**Table 6.1: RequirementsTracing**

13 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

functionality shall provide a notification for severe error (S3).

<span id="page-13-0"></span>**7 Functional specification**

<span id="page-13-1"></span>**7.1 TTCAN Controller State Machine**

<span id="page-13-2"></span>**7.1.1 TTCAN Controller specific State Description**

state changes do not affect the [Ttcan module](#page-8-1).

<span id="page-13-3"></span>**7.1.2 TTCAN Controller specific State Transitions**

troller states STOPPED and STARTED.

Driver SWS [\[4\]](#page-9-6).

to STARTED.

refer to [\[1,](#page-9-3) ISO 11898-4].

*SWS\_Can\_00371*).c*()*

The following section only describes additional TTCAN specific 'Functional specifications'. The Specification of CAN Driver [\[4\]](#page-9-6) is the base of this [TtcanDrv](#page-8-1) 'extension'.

For a description of the specific functional behaviour of TTCAN refer to the Specifica-

An additional state SYNCHRONIZING has to be incorporated between the CAN Con-

This chapter corresponds to the chapter "'Can Controller State Machine"' of the CAN

[TTCAN Controller](#page-8-3) state SYNCHRONIZING: The controller has left the state STOPPED and is ready for normal operation. However, in order to participate on the bus, the controller needs to be synchronized to the global bus timing. As long as the controller is not synchronized to the bus, the controller stays in the state SYNCHRONIZ-ING and error frames and acknowledges must not be sent. As soon as the controller is synchronized to the bus, the state of the controller changes from SYNCHRONIZING

For description of the procedure for a controller to become synchronized to the bus

[TTCAN Controller](#page-8-3) states IN\_GAP and IN\_SCHEDULE: During normal operation the controller may switch between IN\_SCHEDULE (normal time-triggered operation) and IN\_GAP (as soon as a gap at the end of the current [Basic Cycle](#page-8-10) is signaled until next [Reference Message](#page-8-11) is sent on the bus to indicate the end of the gap). These

State transition caused by function Can\_SetControllerMode(CAN\_CS\_STARTED):

<span id="page-13-4"></span>**[SWS\_TtCan\_00155]** dReplaces *SWS\_Can\_00262*: The function Can\_SetControllerMode(CAN\_CS\_STARTED) shall wait for a limited time until the [TTCAN Controller](#page-8-3) has changed to the state SYNCHRONIZING (Compare to

14 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

tion of the [TTCAN Interface](#page-8-2) [\[7\]](#page-9-9) and the TTCAN ISO Specification [\[1\]](#page-9-3).

Rational for [\[SWS\\_TtCan\\_00155\]](#page-13-4): The controller will switch to the state SYNCHRONIS-ING and will try to become synchronized to the bus. The procedure of synchronizing the controller to the bus might be significantly longer than CanTimeoutTime. Therefore, only the change to the state SYNCHRONIZING shall be observed by the function Can\_SetControllerMode (compare to *SWS\_Can\_00371*) and the function Can\_-

State Transition caused by Severe Error (triggered by state change of [TTCAN Con-](#page-8-3)

• Triggered by hardware if the [TTCAN Controller](#page-8-3) reaches error level S3 (see

• The [CanIf](#page-8-12) module is notified with the function CanIf\_TTSevereError after

<span id="page-14-3"></span>**[SWS\_TtCan\_00121]** dAfter severe error detection, the [TTCAN Controller](#page-8-3) shall transition to the state STOPPED and the [Ttcan Driver module](#page-8-1) shall ensure that the CAN Controller doesn't participate on the network anymore.c*[\(SRS\\_TtCan\\_41009\)](#page-12-2)*

<span id="page-14-4"></span>**[SWS\_TtCan\_00122]** dAfter severe error detection, [TtcanDrv](#page-8-1) shall cancel still pend-

<span id="page-14-5"></span>**[SWS\_TtCan\_00123]** d[TtcanDrv](#page-8-1) shall disable or suppress automatic severe error

Due to the time-triggered schedule, the [L-PDU](#page-8-9) transmission is scheduled according to the [Matrix Cycle](#page-8-13) configured during initialization, i.e. a call of the function Can\_- Write() does not directly trigger an immediate transmission but rather stores the [L-](#page-8-9) [-PDU](#page-8-9) in the corresponding HW object, which is scheduled for transmission in a specific

<span id="page-14-1"></span>**[SWS\_TtCan\_00156]** dIt shall be possible to map all transmit message objects to specific [Time Windows](#page-8-14) (see TTCAN ISO Specification [\[1\]](#page-9-3)) by configuration (see *TTCANIF145\_Conf*, *TTCANIF146\_Conf*, *TTCANIF147\_Conf*, *TTCANIF148\_Conf*).c

15 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

ing messages without raising a cancellation notification.c*[\(SRS\\_TtCan\\_41009\)](#page-12-2)*

Mainfunction\_Timeout (compare to SWS\_Can\_00372).

[troller](#page-8-3))

<span id="page-14-2"></span>**[SWS\_TtCan\_00120]** d

c*[\(SRS\\_TtCan\\_41008\)](#page-12-1)*

• STARTED -> STOPPED

TTCAN ISO Specification [\[1\]](#page-9-3))

STOPPED state is reached.

recovery.c*[\(SRS\\_TtCan\\_41009\)](#page-12-2)*

<span id="page-14-0"></span>**7.2 L-PDU Transmission**

[Time Window](#page-8-14).

*[\(SRS\\_TtCan\\_41003\)](#page-12-3)*

**[SWS\_TtCan\_00154]** dMultiplexed transmission and transmit cancellation described in the Specification of CAN Driver [\[4\]](#page-9-6) shall only be used in [Arbitrating Time Win-](#page-8-7)

Note: In TTCAN communication priority inversion can only happen in [Arbitration](#page-8-7) [Time Windows](#page-8-7), because the [L-PDU](#page-8-9) with its corresponding CAN ID, which has to be

The verification of the message reception is controlled by the HW using the configured

A detailed description of reception triggering and the verification of message reception

Configuration hint: To suppress regular notifications of consecutive received messages, which maybe needed not that frequently as they arrive, the notifications can be switched-off. In this case the polling via "'Read received data"' and API CanIf\_- ReadRxPduData(), can be used to get the data from [CanIf](#page-8-12), when it is needed.

Since TTCAN supports time-triggered communication, [TtcanDrv](#page-8-1) needs to support maintaining the timing parameters and the master-controlled synchronization mecha-

<span id="page-15-3"></span>**[SWS\_TtCan\_00004]** d[TtcanDrv](#page-8-1) shall provide information from the [TTCAN Con](#page-8-3)[troller](#page-8-3) about the timing parameters (see [\[SWS\\_TtCan\\_00090\]](#page-23-1)), the synchronization

<span id="page-15-4"></span>**[SWS\_TtCan\_00005]** d[TtcanDrv](#page-8-1) shall provide means to influence the timing parameters of a [TTCAN Controller](#page-8-3) (see [\[SWS\\_TtCan\\_00096\]](#page-27-1), [\[SWS\\_TtCan\\_00097\]](#page-28-1), [\[SWS\\_TtCan\\_00098\]](#page-29-1), [\[SWS\\_TtCan\\_00099\]](#page-30-3)) during runtime, if the [TTCAN Con-](#page-8-3)

<span id="page-15-5"></span>**[SWS\_TtCan\_00006]** d[TtcanDrv](#page-8-1) shall provide the functionality of a timer, which is based on the time marks of the communication system, provided by the [TTCAN Con-](#page-8-3)

16 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

state and the master state (see [\[SWS\\_TtCan\\_00091\]](#page-24-2)).c*[\(SRS\\_TtCan\\_41005\)](#page-12-4)*

[troller](#page-8-3) acts as [Time Master](#page-8-15).c*[\(SRS\\_TtCan\\_41005\)](#page-12-4)*

available in a HW object is fixed for [Exclusive Time Windows](#page-8-4).

trigger for reception CAN\_TT\_RX\_TRIGGER (see *ECUC\_Can\_00145*).

<span id="page-15-0"></span>**7.2.1 Priority Inversion**

<span id="page-15-1"></span>**7.3 L-PDU Reception**

can be found in [\[1,](#page-9-3) ISO 11898-4].

<span id="page-15-2"></span>**7.4 Synchronization**

[troller](#page-8-3).c*[\(SRS\\_TtCan\\_41005\)](#page-12-4)*

nisms.

[dows](#page-8-7).c*()*

TtcanIf\_ApplWatchdogError

TtcanIf\_TimingError

TtcanIf\_StartOfCycle

TtcanIf\_MasterStateChange

<span id="page-16-0"></span>**7.4.1 Event Synchronization**

<span id="page-16-1"></span>**7.5 Time-Triggered Operation**

*[TtCan\\_41006\)](#page-12-5)*

Application Watchdog

level

trigger

Master state change

c*[\(SRS\\_TtCan\\_41007\)](#page-12-6)*

<span id="page-16-2"></span>**7.6 Application Watchdog**

the TTCAN Application Watchdog.

Change of error

Initialization watch

<span id="page-16-4"></span>**[SWS\_TtCan\_00009]** d

<span id="page-16-3"></span>**[SWS\_TtCan\_00007]** d[TtcanDrv](#page-8-1) shall support event-synchronized communication (see [\[SWS\\_TtCan\\_00094\]](#page-26-2), [\[SWS\\_TtCan\\_00095\]](#page-26-3)) (refer to [\[1,](#page-9-3) ISO 11898-4]).c*[\(SRS\\_-](#page-12-5)*

The events listed below are related to the time-triggered operation of a TTCAN system.

**Event Description TtcanIf Function\***

The application has not served the application watchdog in time.

[Controller](#page-8-3) changes between the

Gap "'Next is Gap"' bit is set TtcanIf\_Gap

Time discontinuity "'Disc Bit"' is set TtcanIf\_TimeDisc

**Table 7.1: Events indicated to application via [TtcanIf](#page-8-2)**

Note: The TTCAN Application Watchdog shall be served by using a Watchdog Driver instance (see [\[8,](#page-9-10) Wachtdog Driver SWS]). The Watchdog Driver instance shall serve

Note: The timeout is the maximum time period between two consecutive calls to serve

Note: The Application Watchdog timeout limit shall be configured by CanTTCon-

17 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

the TTCAN Application Watchdog regularly before the timeout is reached.

Change of the master state between potential and current [Time Master](#page-8-15)

Tx overflow More Tx triggers than expected TtcanIf\_TimingError Tx underflow Less Tx triggers than expected TtcanIf\_TimingError Global time error Synchronization failed TtcanIf\_TimingError Watch trigger Watch trigger occurs TtcanIf\_TimingError

Init\_watch\_trigger is reached TtcanIf\_TimingError

The error level of the [TTCAN](#page-8-3)

states S0 - S3

Start of Cycle Start of a [Basic Cycle](#page-8-10) (including the cycle count value).

\* to be called in interrupt context (refer to [subsection](#page-36-4) [8.6.1\)](#page-36-4)

trollerApplWatchdogLimit (see *ECUC\_Can\_00139*).

<span id="page-17-0"></span>**7.7 TTCAN error handling**

*[\(SRS\\_TtCan\\_41007\)](#page-12-6)*

*[41007,](#page-12-6) [SRS\\_TtCan\\_41008\)](#page-12-1)*

<span id="page-17-1"></span>**7.8 Error Classification**

TTCAN Controller transmits two consecutive reference messages which both have the "'Disc\_

Adjustment of global time fails, because external synchronization has been disabled during

bit"' set

configuration

c*[\(SRS\\_BSW\\_00337\)](#page-12-7)*

<span id="page-17-3"></span>**7.8.2 Runtime Errors**

<span id="page-17-4"></span>**7.8.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-17-5"></span>**7.8.4 Production Errors**

There are no production errors.

<span id="page-17-2"></span>**7.8.1 Development Errors**

This chapter corresponds to the chapter "'Error handling"' of the CAN Driver SWS [\[4\]](#page-9-6).

<span id="page-17-7"></span>**[SWS\_TtCan\_00124]** dEither the function Can\_TTMainFunction\_IRQ() or an interrupt shall call the function CanIf\_TTTimingError() with the corresponding event type, when error levels S1 or S2 (see TTCAN ISO Specification [\[1\]](#page-9-3)) are reached.c

<span id="page-17-8"></span>**[SWS\_TtCan\_00126]** dEither the function Can\_TTMainFunction\_IRQ() or an interrupt shall call the function CanIf\_TTSevereError() with the corresponding event type, when error level S3 (see TTCAN ISO Specification [\[1\]](#page-9-3)) is reached.c*[\(SRS\\_TtCan\\_-](#page-12-6)*

<span id="page-17-6"></span>**[SWS\_TtCan\_00010] Definiton of development errors in module Can** d

*Type of error Related error code Error value* TTCAN Controller is not a potential time master CAN\_TT\_E\_NOT\_MASTER 0x08 TTCAN Controller is not a current time master CAN\_TT\_E\_NOT\_CURRENT\_MASTER 0x09

18 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

CAN\_TT\_E\_CONSEQUTIVE\_DISC 0x0a

CAN\_TT\_E\_SYNC\_DISABLED 0x0b

<span id="page-18-0"></span>**7.8.5 Extended Production Errors**

There are no extended production errors.

19 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

<span id="page-19-0"></span>**8 API specification**

within this chapter.

CanIf

c*()*

c*()*

<span id="page-19-1"></span>**8.1 Imported types**

<span id="page-19-2"></span>**8.2 Type definitions**

<span id="page-19-3"></span>**8.2.1 Can\_TTTimeType**

*Kind* Type *Derived from* uint16

*Available via* Ttcan.h

<span id="page-19-4"></span>*Name* Can\_TTTimeType

Additional TTCAN specific type definitions

Additional TTCAN specific imported types

*Module Header File Imported Type* Can Can\_GeneralTypes.h Can\_IdType

Std Std\_Types.h Std\_ReturnType

**[SWS\_TtCan\_00084] Definition of datatype Can\_TTTimeType** d

*Description* 16 bit value representing time values of TTCAN, e.g. cycle, local or global time

20 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

Since the [Ttcan module](#page-8-1) is an extension of the CAN Driver module [\[4\]](#page-9-6), only specifications which differ from the CAN stack and which are TTCAN specific shall be provided

**[SWS\_TtCan\_00125] Definition of imported datatypes of module Can** d

TtcanIf.h CanIf\_TTErrorLevelEnumType TtcanIf.h CanIf\_TTErrorLevelType TtcanIf.h CanIf\_TTEventEnumType TtcanIf.h CanIf\_TTMasterSlaveModeType TtcanIf.h CanIf\_TTMasterStateType TtcanIf.h CanIf\_TTSevereErrorEnumType TtcanIf.h CanIf\_TTSyncModeEnumType

TtcanIf.h CanIf\_TTTimingErrorIRQType

<span id="page-20-3"></span>– Master-Slave Mode: Backup master

– Master-Slave Mode: Current master

<span id="page-20-4"></span>– Sync mode: Synchronizing

<span id="page-20-0"></span>**8.2.2 Can\_TTMasterSlaveModeType**

*Name* Can\_TTMasterSlaveModeType

MASTER

MASTER

CAN\_TT\_BACKUP\_

CAN\_TT\_CURRENT\_

*Kind* Enumeration

*Description* Master-Slave Mode

<span id="page-20-1"></span>**8.2.3 Can\_TTSyncModeEnumType**

*Name* Can\_TTSyncModeEnumType

CAN\_TT\_ SYNCHRONIZING

*Kind* Enumeration

*Description* Sync mode *Available via* Ttcan.h

<span id="page-20-2"></span>**8.2.4 Can\_TTMasterStateType**

*Name* Can\_TTMasterStateType

<span id="page-20-5"></span>masterSlaveMode

refTriggerOffset

*Comment* –

*Type* uint8

*Kind* Structure

*Available via* Ttcan.h

*Range*

c*()*

*Range*

c*()*

*Elements*

**[SWS\_TtCan\_00115] Definition of datatype Can\_TTMasterSlaveModeType** d

**[SWS\_TtCan\_00116] Definition of datatype Can\_TTSyncModeEnumType** d

**[SWS\_TtCan\_00085] Definition of datatype Can\_TTMasterStateType** d

*Type* [Can\\_TTMasterSlaveModeType](#page-20-3)

*Comment* current value of ref trigger offset

5

21 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

CAN\_TT\_IN\_GAP – Sync mode: In\_Gap CAN\_TT\_IN\_SCHEDULE – Sync mode: In\_Schedule CAN\_TT\_SYNC\_OFF – Sync mode: Sync\_Off

CAN\_TT\_MASTER\_OFF – Master-Slave Mode: Master off

CAN\_TT\_SLAVE – Master-Slave Mode: Slave

4

*Type* [Can\\_TTSyncModeEnumType](#page-20-4)

*Description* Master state type including sync mode, master-slave mode and current ref trigger offset

**[SWS\_TtCan\_00117] Definition of datatype Can\_TTErrorLevelEnumType** d

**[SWS\_TtCan\_00086] Definition of datatype Can\_TTErrorLevelType** d

*Type* [Can\\_TTErrorLevelEnumType](#page-21-2)

*Comment* Max value of message status count (0-7)

*Comment* Min value of message status count (0-7)

22 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

*Comment* Error Level (S0-S3)

*Description* TTCAN error level including min and max values of message status count

<span id="page-21-2"></span>CAN\_TT\_ERROR\_S0 – Error level S0: No Error CAN\_TT\_ERROR\_S1 – Error level S1: Warning CAN\_TT\_ERROR\_S2 – Error level S2: Error

CAN\_TT\_ERROR\_S3 – Error level S3: Fatal Error

syncMode

<span id="page-21-0"></span>**8.2.5 Can\_TTErrorLevelEnumType**

*Name* Can\_TTErrorLevelEnumType

*Kind* Enumeration

*Description* Error level (S0-S3)

<span id="page-21-1"></span>**8.2.6 Can\_TTErrorLevelType**

*Kind* Structure

*Available via* Ttcan.h

*Name* Can\_TTErrorLevelType

<span id="page-21-3"></span>errorLevel

maxMessageStatusCount *Type* uint8

minMessageStatusCount *Type* uint8

*Available via* Ttcan.h

*Available via* Ttcan.h

c*()*

*Range*

c*()*

*Elements*

c*()*

*Comment* –

<span id="page-22-0"></span>**8.2.7 Can\_TTTimeSourceType**

*Name* Can\_TTTimeSourceType

*Kind* Enumeration

*Description* Time source *Available via* Ttcan.h

<span id="page-22-1"></span>**8.2.8 Can\_TTTURType**

*Kind* Type *Derived from* uint16

*Available via* Ttcan.h

*Name* Can\_TTTURType

<span id="page-22-2"></span>**8.3 Function definitions**

Additional TTCAN specific function definitions

*Range*

c*()*

c*()*

**[SWS\_TtCan\_00088] Definition of datatype Can\_TTTimeSourceType** d

<span id="page-22-5"></span>**[SWS\_TtCan\_91000] Definition of datatype Can\_TTTURType** d

*Description* 16 bit value representing lower bits of TUR numerator [15...0]

value, bits [17...16] are hard wired to 0x01

<span id="page-22-4"></span>CAN\_TT\_CYCLE\_TIME – Time source: Cycle Time CAN\_TT\_GLOBAL\_TIME – Time source: Global Time CAN\_TT\_LOCAL\_TIME – Time source: Local Time

CAN\_TT\_UNDEFINED – Time source: Undefined

<span id="page-22-3"></span>If Can\_TTTURType is = 0xnnnn then TUR Numerator is = 0x1nnnn TUR Numerator is a 18 bit

23 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

<span id="page-23-0"></span>**8.3.1 Can\_TTGetControllerTime**

*Service Name* Can\_TTGetControllerTime

)

UNINIT if the driver is not yet initialized.c*()*

rameter Can\_TTCycelCount is a NULL pointer.c*()*

*Service ID [hex]* 0x33

*Parameters (inout)* None

*Return value* None

*Available via* Ttcan.h

*Parameters (out)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Can\_TTGetControllerTime (

uint8 Controller,

uint8\* Can\_TTCycleCount

<span id="page-23-1"></span>**[SWS\_TtCan\_00090] Definition of API function Can\_TTGetControllerTime** d

*Parameters (in)* Controller Controller from which the time information shall be retrieved

Can\_TTGlobalTime Address to store return value: Global time Can\_TTLocalTime Address to store return value: Local time Can\_TTCycleTime Address to store return value: Cycle time

*Description* Gets the current values for the global, local and cycle time and the cycle count of the controller

**[SWS\_TtCan\_00012]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTGetControllerTime() shall raise the error CAN\_E\_-

**[SWS\_TtCan\_00013]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTGetControllerTime() shall raise the error CAN\_E\_-

**[SWS\_TtCan\_00014]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTGetControllerTime() shall raise the error CAN\_E\_- PARAM\_POINTER and shall return E\_NOT\_OK if the parameter Can\_TTGlobalTime or the parameter Can\_TTLocalTime or the parameter Can\_TTCycleTime or the pa-

24 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

PARAM\_CONTROLLER if the parameter Controller is out of range.c*()*

Can\_TTCycleCount Address to store return value: Cycle count value

[Can\\_TTTimeType\\*](#page-19-4) Can\_TTGlobalTime, [Can\\_TTTimeType\\*](#page-19-4) Can\_TTLocalTime, [Can\\_TTTimeType\\*](#page-19-4) Can\_TTCycleTime,

<span id="page-24-0"></span>**8.3.2 Can\_TTGetMasterState**

*Service ID [hex]* 0x34

*Parameters (inout)* None

*Return value* None

*Available via* Ttcan.h

if the driver is not yet initialized.c*()*

c*[\(SRS\\_TtCan\\_41005\)](#page-12-4)*

is a NULL pointer.c*()*

<span id="page-24-1"></span>**8.3.3 Can\_TTGetNTUActual**

*Service ID [hex]* 0x35

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Can\_TTGetNTUActual

*Syntax* void Can\_TTGetNTUActual (

)

uint8 Controller,

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Can\_TTGetMasterState

*Syntax* void Can\_TTGetMasterState (

)

uint8 Controller,

<span id="page-24-2"></span>**[SWS\_TtCan\_00091] Definition of API function Can\_TTGetMasterState** d

[Can\\_TTMasterStateType\\*](#page-20-5) Can\_TTMasterState

*Parameters (in)* Controller Controller from which the master state shall be retrieved

*Description* Gets the master state. The master state includes the sync mode (sync\_off, synchronizing, in\_

**[SWS\_TtCan\_00016]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTGetMasterState() shall raise the error CAN\_E\_UNINIT

**[SWS\_TtCan\_00017]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTGetMasterState() shall raise the error CAN\_E\_-

**[SWS\_TtCan\_00018]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTGetMasterState() shall raise the error CAN\_E\_- PARAM\_POINTER and shall return E\_NOT\_OK if the parameter Can\_TTMasterState

<span id="page-24-3"></span>**[SWS\_TtCan\_00092] Definition of API function Can\_TTGetNTUActual** d

*Parameters (in)* Controller Controller from which the NTU vale shall be retrieved

5

25 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

[Can\\_TTTURType\\*](#page-22-3) Can\_TTTURAct

gap, in\_schedule) the master-slave mode (master\_off, slave, backup\_master, current\_master)

*Parameters (out)* Can\_TTMasterState Address to store return value: Master state

and the current value for ref trigger offset.

PARAM\_CONTROLLER if the parameter Controller is out of range.c*()*

4

*Parameters (out)* Can\_TTTURAct Address to store return value: Actual value of NTU. Value is given

*Description* Gets the actual value of NTU (network time unit). Together with the local oscillator period, the actual value of NTU can be derived from the actual value of TUR.

**[SWS\_TtCan\_00020]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTGetNTUActual() shall raise the error CAN\_E\_UNINIT if

**[SWS\_TtCan\_00021]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTGetNTUActual() shall raise the error CAN\_E\_PARAM\_-

**[SWS\_TtCan\_00022]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTGetNTUActual() shall raise the error CAN\_E\_PARAM\_- POINTER and shall return E\_NOT\_OK if the parameter Can\_TTNTUAct is a NULL

<span id="page-25-1"></span>**[SWS\_TtCan\_00093] Definition of API function Can\_TTGetErrorLevel** d

[Can\\_TTErrorLevelType\\*](#page-21-3) Can\_TTErrorLevel

*Parameters (in)* Controller Controller from which the error level shall be retrieved

*Description* Gets the error level. This includes the severity of the error level (S0-S3) and the minimum and

**[SWS\_TtCan\_00024]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTGetErrorLevel() shall raise the error CAN\_E\_UNINIT

26 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

*Parameters (out)* Can\_TTErrorLevel Address to store return value: Error level

maximum value of the message status count.

CONTROLLER if the parameter Controller is out of range.c*()*

in microseconds.

*Parameters (inout)* None

*Return value* None

*Available via* Ttcan.h

the driver is not yet initialized.c*()*

<span id="page-25-0"></span>**8.3.4 Can\_TTGetErrorLevel**

*Service ID [hex]* 0x36

*Parameters (inout)* None

*Return value* None

*Available via* Ttcan.h

if the driver is not yet initialized.c*()*

c*[\(SRS\\_TtCan\\_41005\)](#page-12-4)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Can\_TTGetErrorLevel

*Syntax* void Can\_TTGetErrorLevel (

)

uint8 Controller,

c*[\(SRS\\_TtCan\\_41005\)](#page-12-4)*

pointer.c*()*

**[SWS\_TtCan\_00025]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTGetErrorLevel() shall raise the error CAN\_E\_PARAM\_-

**[SWS\_TtCan\_00026]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTGetErrorLevel() shall raise the error CAN\_E\_PARAM\_- POINTER and shall return E\_NOT\_OK if the parameter Can\_TTErrorLevel is a NULL

<span id="page-26-2"></span>**[SWS\_TtCan\_00094] Definition of API function Can\_TTSetNextIsGap** d

*Parameters (in)* Controller Controller for which the "next is gap" indication shall be set.

**[SWS\_TtCan\_00028]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTSetNextIsGap() shall raise the error CAN\_E\_UNINIT if

**[SWS\_TtCan\_00029]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTSetNextIsGap() shall raise the error CAN\_E\_PARAM\_-

5

27 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

<span id="page-26-3"></span>**[SWS\_TtCan\_00095] Definition of API function Can\_TTSetEndOfGap** d

CONTROLLER if the parameter Controller is out of range.c*()*

uint8 Controller

CONTROLLER if the parameter Controller is out of range.c*()*

uint8 Controller

pointer.c*()*

<span id="page-26-0"></span>**8.3.5 Can\_TTSetNextIsGap**

*Service ID [hex]* 0x37

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ttcan.h

the driver is not yet initialized.c*()*

<span id="page-26-1"></span>**8.3.6 Can\_TTSetEndOfGap**

*Service ID [hex]* 0x38

*Service Name* Can\_TTSetEndOfGap

*Syntax* void Can\_TTSetEndOfGap (

)

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Can\_TTSetNextIsGap

*Syntax* void Can\_TTSetNextIsGap (

)

*Description* Sets the "Next\_is\_Gap" bit.

c*[\(SRS\\_TtCan\\_41005,](#page-12-4) [SRS\\_TtCan\\_41006\)](#page-12-5)*

4

*Parameters (in)* Controller Controller for which the "set end of gap" indication shall be set

**[SWS\_TtCan\_00031]** dThe function Can\_TTSetEndOfGap() shall only take effect if

**[SWS\_TtCan\_00032]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTSetEndOfGap() shall raise the error CAN\_TT\_E\_NOT\_-

**[SWS\_TtCan\_00033]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTSetEndOfGap() shall raise the error CAN\_E\_UNINIT if

**[SWS\_TtCan\_00034]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTSetEndOfGap() shall raise the error CAN\_E\_PARAM\_-

<span id="page-27-1"></span>**[SWS\_TtCan\_00096] Definition of API function Can\_TTSetTimeCommand** d

*Parameters (in)* Controller Controller for which the global time shall be adjusted

*Description* Adjusts the global time at the beginning of the next basic cycle by the amount of "global time

**[SWS\_TtCan\_00036]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTSetTimeCommand() shall raise the error CAN\_TT\_E\_-

28 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

MASTER if the [TTCAN Controller](#page-8-3) is not a potentional [Time Master](#page-8-15).c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Description* Signals the end of a gap.

c*[\(SRS\\_TtCan\\_41005,](#page-12-4) [SRS\\_TtCan\\_41006\)](#page-12-5)*

the [TTCAN Controller](#page-8-3) is a potentional [Time Master](#page-8-15).c*()*

CONTROLLER if the parameter Controller is out of range.c*()*

uint8 Controller

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ttcan.h

the driver is not yet initialized.c*()*

<span id="page-27-0"></span>**8.3.7 Can\_TTSetTimeCommand**

*Service ID [hex]* 0x39

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ttcan.h

c*[\(SRS\\_TtCan\\_41005\)](#page-12-4)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Can\_TTSetTimeCommand

*Syntax* void Can\_TTSetTimeCommand (

preset"

)

CONSEQUTIVE\_DISC if two consecutive reference messages are transmitted wich both

**[SWS\_TtCan\_00037]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTSetTimeCommand() shall raise the error CAN\_TT\_E\_- SYNC\_DISABLED if the adjustment of the [Global Time](#page-8-16) fails, because the external

**[SWS\_TtCan\_00038]** dThe function Can\_TTSetTimeCommand() shall only take ef-

**[SWS\_TtCan\_00039]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTSetTimeCommand() shall raise the error CAN\_TT\_E\_- NOT\_CURRENT\_MASTER if the [TTCAN Controller](#page-8-3) is not the current [Time Master](#page-8-15).c

**[SWS\_TtCan\_00040]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTSetTimeCommand() shall raise the error CAN\_E\_UNINIT

**[SWS\_TtCan\_00041]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTSetTimeCommand() shall raise the error CAN\_E\_-

<span id="page-28-1"></span>**[SWS\_TtCan\_00097] Definition of API function Can\_TTGlobalTimePreset** d

[Can\\_TTTimeType](#page-19-4) Can\_TTGlobalTimePreset

*Parameters (in)* Controller Controller for which the "global time preset" shall be set

**[SWS\_TtCan\_00043]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTGlobalTimePreset() shall raise the error CAN\_E\_-

29 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

New value for "global time preset"

synchronization has been disabled during configuration.c*()*

fect if the [TTCAN Controller](#page-8-3) is the current [Time Master](#page-8-15).c*()*

PARAM\_CONTROLLER if the parameter Controller is out of range.c*()*

have the "'Disc\_bit"' set.c*()*

if the driver is not yet initialized.c*()*

<span id="page-28-0"></span>**8.3.8 Can\_TTGlobalTimePreset**

*Service ID [hex]* 0x3a

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ttcan.h

c*[\(SRS\\_TtCan\\_41005\)](#page-12-4)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Can\_TTGlobalTimePreset

)

Preset

*Description* Sets the value of "global time preset".

UNINIT if the driver is not yet initialized.c*()*

*Syntax* void Can\_TTGlobalTimePreset (

uint8 Controller,

Can\_TTGlobalTime

*()*

**[SWS\_TtCan\_00044]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTGlobalTimePreset() shall raise the error CAN\_E\_-

<span id="page-29-1"></span>**[SWS\_TtCan\_00098] Definition of API function Can\_TTSetExtClockSyncCom-**

PARAM\_CONTROLLER if the parameter Controller is out of range.c*()*

*Parameters (in)* Controller Controller for which the NTU shall be adjusted.

*Description* Adjusts the NTU (network time unit) according to the value given by "NTU adjust". Together

**[SWS\_TtCan\_00046]** dThe function Can\_TTSetExtClockSyncCommand() shall

**[SWS\_TtCan\_00047]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTSetExtClockSyncCommand() shall raise the error CAN\_TT\_E\_NOT\_CURRENT\_MASTER if the [TTCAN Controller](#page-8-3) is not the current

**[SWS\_TtCan\_00048]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTSetExtClockSyncCommand() shall raise the error

**[SWS\_TtCan\_00049]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTSetExtClockSyncCommand() shall raise the error

30 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

CAN\_E\_PARAM\_CONTROLLER if the parameter Controller is out of range.c*()*

only take effect if the [TTCAN Controller](#page-8-3) is the current [Time Master](#page-8-15).c*()*

with the local oscillator period, "TUR adjust" can be derived from "NTU adjust".

<span id="page-29-0"></span>**8.3.9 Can\_TTSetExtClockSyncCommand**

*Service Name* Can\_TTSetExtClockSyncCommand

)

*Service ID [hex]* 0x3b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ttcan.h

c*[\(SRS\\_TtCan\\_41005\)](#page-12-4)*

[Time Master](#page-8-15).c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Can\_TTSetExtClockSyncCommand ( uint8 Controller

CAN\_E\_UNINIT if the driver is not yet initialized.c*()*

**mand** d

<span id="page-30-0"></span>**8.3.10 Can\_TTSetNTUAdjust**

*Service ID [hex]* 0x3c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ttcan.h

the driver is not yet initialized.c*()*

<span id="page-30-2"></span>**8.4.1 Can\_TTGetSyncQuality**

*Service ID [hex]* 0x47

*Sync/Async* Synchronous

*Service Name* Can\_TTGetSyncQuality

*Syntax* void Can\_TTGetSyncQuality (

)

uint8 Controller,

boolean\* Can\_TTClockSpeed, boolean\* Can\_TTGlobalTimePhase

c*[\(SRS\\_TtCan\\_41005\)](#page-12-4)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Can\_TTSetNTUAdjust

*Syntax* void Can\_TTSetNTUAdjust (

)

uint8 Controller,

derived from "NTU adjust".

CONTROLLER if the parameter Controller is out of range.c*()*

Additional optional TTCAN specific function definitions

<span id="page-30-1"></span>**8.4 Optional Function definitions**

<span id="page-30-3"></span>**[SWS\_TtCan\_00099] Definition of API function Can\_TTSetNTUAdjust** d

[Can\\_TTTURType](#page-22-3) Can\_TTTURAdjust

*Parameters (in)* Controller Controller for which the "NTU adjust" shall be set

*Description* Sets the value of "NTU adjust". Together with the local oscillator period, "TUR adjust" can be

**[SWS\_TtCan\_00051]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTSetNTUAdjust() shall raise the error CAN\_E\_UNINIT if

**[SWS\_TtCan\_00052]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTSetNTUAdjust() shall raise the error CAN\_E\_PARAM\_-

<span id="page-30-4"></span>**[SWS\_TtCan\_00101] Definition of API function Can\_TTGetSyncQuality** d

5

31 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

Can\_TTTURAdjust New value for "NTU adjust" Value is given in microseconds.

4

**[SWS\_TtCan\_00057]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTGetSyncQuality() shall raise the error CAN\_E\_UNINIT

**[SWS\_TtCan\_00058]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTGetSyncQuality() shall raise the error CAN\_E\_-

**[SWS\_TtCan\_00059]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTGetSyncQuality() shall raise the error CAN\_E\_- PARAM\_POINTER and shall return E\_NOT\_OK if the parameter Can\_TTClockSpeed

PARAM\_CONTROLLER if the parameter Controller is out of range.c*()*

or the parameter Can\_TTGlobalTimePhase is a NULL pointer.c*()*

uint8 Controller,

*Description* Sets a new value for the time mark for the given time source.

<span id="page-31-1"></span>**[SWS\_TtCan\_00102] Definition of API function Can\_TTSetTimeMark** d

[Can\\_TTTimeType](#page-19-4) Can\_TTTimeMark, [Can\\_TTTimeSourceType](#page-22-4) Can\_TTTimeSource

Controller Controller for which the time mark shall be set Can\_TTTimeMark Gives the value of the time mark to be set.

32 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

Can\_TTTimeSource Defines the time source for the time mark to be set.

Can\_TTClockSpeed Address to store return value: True if the synchronization

with the time master.

Can\_TTGlobalTimePhase Address to store return value: True if the global time is in phase

deviation is smaller than the "Synchronization deviation limit"

*Parameters (in)* Controller Controller from which the sync quality shall be retrieved

*Reentrancy* Non Reentrant

*Parameters (inout)* None

*Return value* None

*Available via* Ttcan.h

if the driver is not yet initialized.c*()*

<span id="page-31-0"></span>**8.4.2 Can\_TTSetTimeMark**

*Service ID [hex]* 0x48

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ttcan.h

c*[\(SRS\\_TtCan\\_41005\)](#page-12-4)*

*Parameters (in)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Can\_TTSetTimeMark

*Syntax* void Can\_TTSetTimeMark (

)

c*[\(SRS\\_TtCan\\_41005\)](#page-12-4)*

*Description* Gets the synchronization quality.

*Parameters (out)*

**[SWS\_TtCan\_00061]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTSetTimeMark() shall raise the error CAN\_E\_UNINIT if

**[SWS\_TtCan\_00062]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTSetTimeMark() shall raise the error CAN\_E\_PARAM\_-

<span id="page-32-2"></span>**[SWS\_TtCan\_00103] Definition of API function Can\_TTCancelTimeMark** d

*Parameters (in)* Controller Controller for which the time mark shall be cancelled.

**[SWS\_TtCan\_00064]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTCancelTimeMark() shall raise the error CAN\_E\_UNINIT

**[SWS\_TtCan\_00065]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTCancelTimeMark() shall raise the error CAN\_E\_-

5

33 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

PARAM\_CONTROLLER if the parameter Controller is out of range.c*()*

uint8 Controller

<span id="page-32-3"></span>**[SWS\_TtCan\_00104] Definition of API function Can\_TTAckTimeMark** d

CONTROLLER if the parameter Controller is out of range.c*()*

uint8 Controller

the driver is not yet initialized.c*()*

<span id="page-32-0"></span>**8.4.3 Can\_TTCancelTimeMark**

*Service ID [hex]* 0x49

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ttcan.h

c*[\(SRS\\_TtCan\\_41005\)](#page-12-4)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Can\_TTCancelTimeMark

*Description* Cancels the time mark.

if the driver is not yet initialized.c*()*

<span id="page-32-1"></span>**8.4.4 Can\_TTAckTimeMark**

*Service ID [hex]* 0x4a

*Sync/Async* Synchronous

*Service Name* Can\_TTAckTimeMark

*Syntax* void Can\_TTAckTimeMark (

)

*Syntax* void Can\_TTCancelTimeMark (

)

4

*Parameters (in)* Controller Controller for which the time mark shall be acknowledged.

*Description* Acknowledges the time mark interrupt by resetting the flag in the interrupt vector register.

**[SWS\_TtCan\_00067]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTAckTimeMark() shall raise the error CAN\_E\_UNINIT if

**[SWS\_TtCan\_00068]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTAckTimeMark() shall raise the error CAN\_E\_PARAM\_-

<span id="page-33-1"></span>**[SWS\_TtCan\_00105] Definition of API function Can\_TTEnableTimeMarkIRQ** d

*Parameters (in)* Controller Controller for which the time mark interrupt shall be enabled.

**[SWS\_TtCan\_00070]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTEnableTimeMarkIRQ() shall raise the error CAN\_E\_-

**[SWS\_TtCan\_00071]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTEnableTimeMarkIRQ() shall raise the error CAN\_E\_-

34 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

PARAM\_CONTROLLER if the parameter Controller is out of range.c*()*

CONTROLLER if the parameter Controller is out of range.c*()*

uint8 Controller

*Reentrancy* Non Reentrant

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ttcan.h

the driver is not yet initialized.c*()*

<span id="page-33-0"></span>**8.4.5 Can\_TTEnableTimeMarkIRQ**

*Service Name* Can\_TTEnableTimeMarkIRQ

)

*Description* Enables the time mark interrupt.

UNINIT if the driver is not yet initialized.c*()*

*Service ID [hex]* 0x4b

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ttcan.h

c*[\(SRS\\_TtCan\\_41005\)](#page-12-4)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Can\_TTEnableTimeMarkIRQ (

c*[\(SRS\\_TtCan\\_41005\)](#page-12-4)*

<span id="page-34-0"></span>**8.4.6 Can\_TTDisableTimeMarkIRQ**

*Service Name* Can\_TTDisableTimeMarkIRQ

)

*Description* Disables the time mark interrupt.

UNINIT if the driver is not yet initialized.c*()*

<span id="page-34-1"></span>**8.4.7 Can\_TTGetTimeMarkIRQStatus**

*Service Name* Can\_TTGetTimeMarkIRQStatus

)

*Description* Gets the IRQ status of the time mark.

*Service ID [hex]* 0x4d

*Parameters (inout)* None

*Return value* None

*Available via* Ttcan.h

c*[\(SRS\\_TtCan\\_41005\)](#page-12-4)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Can\_TTGetTimeMarkIRQStatus (

uint8 Controller, boolean\* Can\_TTIRQStatus

*Service ID [hex]* 0x4c

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* Ttcan.h

c*[\(SRS\\_TtCan\\_41005\)](#page-12-4)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void Can\_TTDisableTimeMarkIRQ (

uint8 Controller

<span id="page-34-2"></span>**[SWS\_TtCan\_00106] Definition of API function Can\_TTDisableTimeMarkIRQ** d

*Parameters (in)* Controller Controller for which the time mark interrupt shall be disabled.

**[SWS\_TtCan\_00073]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTDisableTimeMarkIRQ() shall raise the error CAN\_E\_-

**[SWS\_TtCan\_00074]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTDisableTimeMarkIRQ() shall raise the error CAN\_E\_-

<span id="page-34-3"></span>**[SWS\_TtCan\_00107] Definition of API function Can\_TTGetTimeMarkIRQStatus** d

*Parameters (in)* Controller Controller from which the status of the time mark IRQ shall be retrieved.

*Parameters (out)* Can\_TTIRQStatus Address to store return value: True if the timer for the time mark is pending.

35 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

PARAM\_CONTROLLER if the parameter Controller is out of range.c*()*

**[SWS\_TtCan\_00076]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTGetTimeMarkIRQStatus() shall raise the error CAN\_-

**[SWS\_TtCan\_00077]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTGetTimeMarkIRQStatus() shall raise the error CAN\_-

**[SWS\_TtCan\_00078]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTGetTimeMarkIRQStatus() shall raise the error CAN\_- E\_PARAM\_POINTER and shall return E\_NOT\_OK if the parameter Can\_TT IRQStatus

E\_PARAM\_CONTROLLER if the parameter Controller is out of range.c*()*

<span id="page-35-1"></span>**[SWS\_TtCan\_00108] Definition of API function Can\_TTReceive** d

*Parameters (in)* Controller Controller for which data shall be read out

Data of the message in the requested HRH.

TROLLER if the parameter Controller is out of range.c*()*

Hrh Hardware receive handle of the hardware object, to read the

CanId Address to store return value: Can ID of the received frame CanDlc Address to store return value: Length of the received frame

CanSduPtr Address to store return value: SDU of received frame

*Description* Reads received data from the controller by returning the pointer of the CanID, the DLC and the

**[SWS\_TtCan\_00110]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTReceive() shall raise the error CAN\_E\_UNINIT if the

**[SWS\_TtCan\_00111]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTReceive() shall raise the error CAN\_E\_PARAM\_CON-

**[SWS\_TtCan\_00112]** dIf development error detection for the [Ttcan module](#page-8-1) is enabled: The function Can\_TTReceive() shall raise the error CAN\_E\_PARAM\_POINTER

36 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

received data from

uint8 Controller, uint8 Hrh,

Can\_IdType\* CanId, uint8\* CanDlc, uint8\* CanSduPtr

E\_UNINIT if the driver is not yet initialized.c*()*

is a NULL pointer.c*()*

<span id="page-35-0"></span>**8.4.8 Can\_TTReceive**

*Service ID [hex]* 0x4e

*Parameters (inout)* None

*Return value* None

*Available via* Ttcan.h

driver is not yet initialized.c*()*

*Parameters (out)*

c*()*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* Can\_TTReceive

*Syntax* void Can\_TTReceive (

)

and shall return E\_NOT\_OK if one of the parameter CanId, CanDlc or CanSduPtr is

<span id="page-36-0"></span>**[SWS\_TtCan\_00113] Definition of scheduled function Can\_TTMainFunction\_IRQ**

Note: The generic items from CAN Driver SWS [\[4\]](#page-9-6) regarding the main functions apply

<span id="page-36-5"></span>**[SWS\_TtCan\_00082] Definition of mandatory interfaces in module Can** d

CanIf\_TTApplWatchdogError TtcanIf.h Reports an application watchdog error. CanIf\_TTGap TtcanIf.h Reports the occurrence of a gap.

CanIf\_TTSevereError TtcanIf.h Reports one of the following errors:

CanIf\_TTStartOfCycle TtcanIf.h Reports the start of a basic cycle.

CanIf\_TTMasterStateChange TtcanIf.h Reports change of the master state between

5

37 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

potential and current master.

• watch trigger reached

• config error

• failed to serve appl. watchdog

a NULL pointer.c*()*

d

c*()*

<span id="page-36-1"></span>**8.5 Scheduled Functions**

<span id="page-36-2"></span>**8.5.1 Can\_TTMainFunction\_IRQ**

*Service Name* Can\_TTMainFunction\_IRQ

for Can\_TTMainFunction\_IRQ(), too.

Additional TTCAN specific mandatory interfaces

*API Function Header File Description*

*Service ID [hex]* 0x50

*Available via* SchM\_Ttcan.h

<span id="page-36-3"></span>**8.6 Expected interfaces**

<span id="page-36-4"></span>**8.6.1 Mandatory interfaces**

*Syntax* void Can\_TTMainFunction\_IRQ ( void )

*Description* Polls the interrupt flags specific to TTCAN

Additional TTCAN specific scheduled function definitions

4

Hint: These additional mandatory interfaces for TTCAN shall serve the interrupts that

38 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

may occur during time triggered operation as described in [\[1,](#page-9-3) ISO 11898-4].

• Change of error level • Tx overflow / underflow • Synchronization failed • Init watch trigger

*API Function Header File Description*

c*[\(SRS\\_TtCan\\_41008\)](#page-12-1)*

CanIf\_TTTimeDisc TtcanIf.h Reports a time discontinuity. CanIf\_TTTimingError TtcanIf.h Reports one of the following errors:

<span id="page-38-0"></span>**9 Sequence diagrams**

ception and Error Handling.

<span id="page-38-2"></span>**9.2 Wakeup sequence**

<span id="page-38-1"></span>**9.1 Interaction between Ttcan and TtcanIf module**

For sequence diagrams see the TTCAN Interface specification [\[7\]](#page-9-9) and CAN Interface specification [\[9\]](#page-9-11). There are described the complete sequences for Transmission, Re-

For Wakeup sequence diagrams refer to specification of ECU State Manager [\[10\]](#page-9-12).

39 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

<span id="page-39-0"></span>**10 Configuration specification**

SWS\_BSWGeneral].

[module](#page-8-1).

In general, this chapter defines configuration parameters and their clustering into containers. For general information about the definition of containers and parameters, refer to the [\[5,](#page-9-7) chapter 10.1 "Introduction to configuration specification" in

[section](#page-39-1) [10.1](#page-39-1) specifies the structure (containers) and the parameters of the [Ttcan](#page-8-1)

**Figure 10.1: CAN Driver Time Triggered General Configuration**

The reference CanSupportTTCANRef is described in Specification of CAN Driver [\[4\]](#page-9-6),

**[SWS\_TtCan\_00157]** dThe TT Can Driver module shall reject configurations with par-

<span id="page-39-3"></span>5

40 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

tition mappings which are not supported by the implementation.c*()*

[section](#page-51-0) [10.2](#page-51-0) specifies published information of the [Ttcan module](#page-8-1).

<span id="page-39-1"></span>**10.1 Containers and configuration parameters**

Additional TTCAN specific configuration parameters

SWS Item Id *ECUC\_Can\_00430*.

**SWS Item [ECUC\_Can\_00001] Container Name** CanTTController **Parent Container** CanController

<span id="page-39-2"></span>**10.1.1 CanTTController**

4

configuration parameters of the CAN controller(s)).

**Description** Defines the maximum time period (unit is 256 times NTU) after which the application

**Link time** –

**Description** Defines the value for cycle\_count\_max. Allowed values: 0x00: 1 basic cycle 0x01: 2

basic cycles 0x3F: 64 basic cycles

**Link time** –

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

41 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

has to serve the watchdog.

parameters of the TTCAN controller(s) (which are needed in addition to the

enabled (see CanSupportTTCANRef, ECUC\_Can\_00430), and used.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

basic cycles 0x03: 4 basic cycles 0x07: 8 basic cycles 0x0F: 16 basic cycles 0x1F: 32

This container is only included and valid if TTCAN is supported by the controller,

**Description** CanTTController is specified in the SWS TTCAN and contains the configuration

**Configuration Parameters**

**Value Configuration Class**

**SWS Item [ECUC\_Can\_00139]**

**Type** EcucIntegerParamDef

**Parent Container** [CanTTController](#page-39-3)

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Can\_00138]**

**Type** EcucIntegerParamDef

**Parent Container** [CanTTController](#page-39-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 63 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Can\_00136]**

**Type** EcucIntegerParamDef

**Parent Container** [CanTTController](#page-39-3)

**Multiplicity** 1

**Range** 0 .. 255 **Default value** – **Post-Build Variant Value** true

**Parameter Name** CanTTControllerExpectedTxTrigger

**Description** Number of expected\_tx\_trigger.

**Parameter Name** CanTTControllerCycleCountMax

**Parameter Name** CanTTControllerApplWatchdogLimit

4

**Post-build time** X VARIANT-POST-BUILD

synchronization enabled. FALSE: External clock synchronization disabled.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: CanTTControllerLevel2 (ECUC\_Can\_00131)

**Description** Enables/disables the global time filtering. TRUE: Global time filtering enabled. FALSE:

Global time filtering disabled.

**Link time** –

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE

5

42 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

This parameter shall only be configurable if parameter CanTTControllerLevel2 equals

This parameter shall only be configurable if parameter CanTTControllerLevel2 equals

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: CanTTControllerLevel2 (ECUC\_Can\_00131)

**Link time** –

**Description** Enables/disables the external clock synchronization. TRUE: External clock

**Link time** –

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Can\_00135]**

**Type** EcucBooleanParamDef

**Parent Container** [CanTTController](#page-39-3)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Range** 0 .. 127 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Can\_00128]**

**Type** EcucIntegerParamDef

**Parent Container** [CanTTController](#page-39-3)

**Parameter Name** CanTTControllerInitialRefOffset

**Description** Defines the initial value for ref trigger offset.

**Value Configuration Class**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Can\_00134]**

**Type** EcucBooleanParamDef

**Parent Container** [CanTTController](#page-39-3)

**Parameter Name** CanTTControllerGlobalTimeFiltering

TRUE.

**Value Configuration Class**

**Parameter Name** CanTTControllerExternalClockSynchronisation

TRUE.

4

**Post-build time** X VARIANT-POST-BUILD

Bit Position / Interrupt Source: 10: Application Watchdog. 9: Watch Trigger reached. 8: Initialization Watch Trigger reached. 7: Change of Error Level. 6: Tx Overflow. 5: Tx Underflow. 4: Global Time Error. 3: Gap. 2: Start of Cycle. 1: Time Discontinuity. 0:

Bit position "1: Time Discontinuity" and "4: Global Time Error" shall only be

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

If this parameter is set to FALSE then all parameters with dependency to Can

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

value configured shall be greater than 0. Together with the local oscillator period, the TUR (time unit ratio) can be derived from the NTU. This parameter shall only be

dependency: CanTTControllerLevel2 (ECUC\_Can\_00131)

configurable if parameter CanTTControllerLevel2 equals TRUE.

**Link time** –

**Description** Enables/disables the respective interrupts. Bit Position set to 1: Enable respective

**Link time** –

**Description** Defines whether Level 2 or Level 1 is used. TRUE: Level 2. FALSE: Level 1.

**Link time** –

**Description** Defines the config value for NTU (network time unit). Value given in microseconds. The

5

43 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

configurable if parameter CanTTControllerLevel2 equals TRUE.

TTControllerLevel2 need not be configured.

Master State Change.

interrupt. Bit Position set to 0: Disable respective interrupt.

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Can\_00140]**

**Type** EcucIntegerParamDef

**Parent Container** [CanTTController](#page-39-3)

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 1023 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Can\_00141] Parameter Name** CanTTControllerNTUConfig

**Parent Container** [CanTTController](#page-39-3)

**Value Configuration Class**

**SWS Item [ECUC\_Can\_00131] Parameter Name** CanTTControllerLevel2 **Parent Container** [CanTTController](#page-39-3)

**Type** EcucBooleanParamDef

**Parameter Name** CanTTControllerInterruptEnable

Event-synchronized time triggered operation

4

**Link time** –

CAN\_TT\_EVENT\_SYNC\_TIME\_

**Link time** –

**Description** Defines the maximum synchronization deviation: Given as a percentage value of the

**Link time** –

5

44 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

<= 2ˆ(CanTTSyncDeviation + 5)

TRIGGERED

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

CAN\_TT\_EVENT\_TRIGGERED Event triggered operation (normal can operation

NTU (network time unit). The value configured shall be greater than 0. This parameter shall only be configurable if parameter CanTTControllerLevel2 equals TRUE.

dependency: CanTTControllerLevel2 (ECUC\_Can\_00131) Synchronisation Deviation

without time schedule)

dependency: CanTTControllerLevel2 (ECUC\_Can\_00131)

CAN\_TT\_TIME\_TRIGGERED Time triggered operation

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Type** EcucFloatParamDef

**Range** [0 .. 100] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Can\_00127]**

**Parent Container** [CanTTController](#page-39-3)

**Multiplicity** 1

**Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** [0 .. 100] **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Can\_00129] Parameter Name** CanTTControllerTimeMaster

**Parent Container** [CanTTController](#page-39-3)

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Can\_00132]**

**Parent Container** [CanTTController](#page-39-3)

**Type** EcucFloatParamDef

**Parameter Name** CanTTControllerSyncDeviation

**Value Configuration Class**

**Range**

**Parameter Name** CanTTControllerOperationMode

**Description** Defines the operation mode.

**Type** EcucEnumerationParamDef

**Value Configuration Class**

4 **Description** Defines whether the controller acts as a potential time master. TRUE: Potential time

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

derived from the value configured for NTU and the local oscillator preriod. TRUE: TUR

This parameter shall only be configurable if parameter CanTTControllerLevel2 equals

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

dependency: CanTTControllerLevel2 (ECUC\_Can\_00131)

5

45 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

master. FALSE: Time slave.

**Link time** –

**Link time** –

**Description** Enables/disables the TUR restore. Note that the value configured for TUR can be

**Link time** –

restore enabled. FALSE: TUR restore disabled.

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 7 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Can\_00133]**

**Type** EcucBooleanParamDef

**Parent Container** [CanTTController](#page-39-3)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Can\_00137]**

**Parent Container** [CanTTController](#page-39-3)

**Value Configuration Class**

**Parameter Name** CanTTControllerTURRestore

TRUE.

**Parameter Name** CanTTControllerTxEnableWindowLength

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Can\_00130]**

**Type** EcucIntegerParamDef

**Parent Container** [CanTTController](#page-39-3)

**Parameter Name** CanTTControllerTimeMasterPriority

**Description** Defines the time master priority.

**Value Configuration Class**

**Type** EcucBooleanParamDef

4 **Description** Length of the tx enable window given in CAN bit times. Definition parameter "Can

CanTTControllerTxEnableWindowLength + 1

**Link time** –

**Link time** –

**Link time** –

**Description** Enables / disables API Can\_MainFunction\_BusOff() for handling busoff events in

5

46 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

polling mode.

**Multiplicity** 1

**Value Configuration Class**

**Range** 1 .. 16 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Can\_00158]**

**Type** EcucIntegerParamDef

**Parent Container** [CanTTController](#page-39-3)

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Can\_00142] Parameter Name** CanTTIRQProcessing **Parent Container** [CanTTController](#page-39-3)

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Can\_00157]**

**Type** EcucIntegerParamDef

**Parent Container** [CanTTController](#page-39-3) **Description** watch trigger time mark

**Parameter Name** CanTTControllerWatchTriggerTimeMark

**Parameter Name** CanTTControllerWatchTriggerGapTimeMark

**Description** watch trigger time mark after a gap

**Type** EcucIntegerParamDef

TTControllerTxEnableWindowlength" is used such that: Length of enable window =

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

4

POLLING Polling Mode of operation.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

partition referenced is a subset of the ECUC partitions where the CAN driver is

**Range** INTERRUPT Interrupt Mode of operation.

**Link time** –

**Description** Maps the Time triggered CAN controller to zero or one ECUC partitions. The ECUC

**Link time** –

**Post-build time** –

**Link time** –

**Post-build time** –

47 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Type** EcucEnumerationParamDef

**Post-Build Variant Value** true

**Multiplicity** 0..1

**Post-Build Variant Multiplicity** false **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity Configuration Class**

**Value Configuration Class**

**No Included Containers**

**Scope / Dependency** scope: ECU

**SWS Item [ECUC\_Can\_00493]**

**Parent Container** [CanTTController](#page-39-3)

**Parameter Name** CanTTControllerEcucPartitionRef

**Type** Reference to EcucPartition

mapped to.

**Value Configuration Class**

**Figure 10.2: CAN Driver Time Triggered Controller Configuration**

48 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

**[SWS\_TtCan\_CONSTR\_00001]** dThe ECUC partitions referenced by CanTTControllerEcucPartitionRef shall be a subset of the ECUC partitions referenced

**[SWS\_TtCan\_CONSTR\_00002]** dCanTTController and CanTrcvChannel of one

**Description** CanTTHardwareObjectTrigger is specified in the SWS TTCAN and contains the

**Description** Defines the cycle\_offset. CanTTHardwareObjectBaseCycle must be not greater than

**Link time** –

offset but not greater than cycle\_count\_max + 1.

5

49 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

**Value Configuration Class Pre-compile time** X VARIANT-PRE-COMPILE **Link time** –

<span id="page-48-1"></span>configuration (parameters) of TTCAN triggers for Hardware Objects, which are additional to the configuration (parameters) of CAN Hardware Objects.

enabled (see CanSupportTTCANRef, ECUC\_Can\_00430), and used.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

CanTTHardwareObjectCycleRepetition shall be a power of two (2), greater than cycle\_

This container is only included and valid if TTCAN is supported by the controller and,

communication channel shall all reference the same ECUC partition.c*()*

by CanEcucPartitionRef.c*()*

<span id="page-48-0"></span>**10.1.2 CanTTHardwareObjectTrigger**

**SWS Item [ECUC\_Can\_00002]**

**Parent Container** CanHardwareObject

**SWS Item [ECUC\_Can\_00147]**

**Type** EcucIntegerParamDef

**Parameter Name** CanTTHardwareObjectBaseCycle **Parent Container** [CanTTHardwareObjectTrigger](#page-48-1)

cycle\_count\_max.

**Configuration Parameters**

**Value Configuration Class**

**Multiplicity** 1

**Range** 0 .. 63 **Default value** – **Post-Build Variant Value** true

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Range** 1 .. 64 **Default value** – **Post-Build Variant Value** true

**SWS Item [ECUC\_Can\_00148]**

**Type** EcucIntegerParamDef

**Parameter Name** CanTTHardwareObjectCycleRepetition

**Parent Container** [CanTTHardwareObjectTrigger](#page-48-1) **Description** Defines the repeat\_factor.

**Container Name** CanTTHardwareObjectTrigger

4

**Description** Defines the point in time, when the trigger will be activated. Value is given in cycle time.

**Link time** –

**Description** Sequential number which allows separation of different TTCAN triggers configured for

**Pre-compile time** X All Variants

one and the same hardware object.

**Link time** –

**Post-build time** –

**Description** Defines the type of the trigger associated with the hardware object. This parameter

5

50 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

depends on plain CAN parameter CAN\_OBJECT\_TYPE. If CAN\_OBJECT\_TYPE equals RECEIVE than this parameter is fixed to CAN\_TT\_RX\_TRIGGER. If CAN\_ OBJECT\_TYPE equals TRANSMIT than one of the following literals is configurable: CAN\_TT\_TX\_REF\_TRIGGER, CAN\_TT\_TX\_REF\_TRIGGER\_GAP, CAN\_TT\_TX\_ TRIGGER\_MERGED, CAN\_TT\_TX\_TRIGGER\_SINGLE, CAN\_TT\_TX\_TRIGGER\_

CAN\_TT\_RX\_TRIGGER Trigger for verifying the successful reception of messages.

CAN\_TT\_TX\_REF\_TRIGGER Trigger for transmitting the reference message.

withAuto = true

EXCLUSIVE.

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Scope / Dependency** scope: ECU

**Multiplicity** 1

**Default value** – **Post-Build Variant Value** true

**Multiplicity** 1

**Value Configuration Class**

**Range** 0 .. 63 **Default value** – **Post-Build Variant Value** false

**Scope / Dependency** scope: local

**Multiplicity** 1

**Range**

**SWS Item [ECUC\_Can\_00145]**

**Parameter Name** CanTTHardwareObjectTriggerType **Parent Container** [CanTTHardwareObjectTrigger](#page-48-1)

**Type** EcucEnumerationParamDef

**Value Configuration Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**SWS Item [ECUC\_Can\_00155]**

**Parameter Name** CanTTHardwareObjectTriggerId **Parent Container** [CanTTHardwareObjectTrigger](#page-48-1)

**SWS Item [ECUC\_Can\_00146]**

**Type** EcucIntegerParamDef

**Parameter Name** CanTTHardwareObjectTimeMark **Parent Container** [CanTTHardwareObjectTrigger](#page-48-1)

**Post-build time** X VARIANT-POST-BUILD

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

Trigger for transmitting the reference message in

Note, that messages in an exclusive window are transmitted continuously, i.e. regardless whether the same message has been transmitted before, the message, which is currently available, will be transmitted every time the tx trigger occurs.

Trigger for transmitting a message inside a merged arbitration window (the last tx trigger in a merged arbitration window is of type CAN\_TT\_

Note, that messages in an arbitration window are transmitted only, if new data is available. When the transmission was not successful, it will be repeated at the next tx trigger for this message. When the transmission was successful, this message will not be transmitted again at the next tx triggers until a new message for this tx trigger

(non-merged) arbitration window (or the last tx trigger in a merged arbitration window).

Note, that messages in an arbitration window are transmitted only, if new data is available. When the transmission was not successful, it will be repeated at the next tx trigger for this message. When the transmission was successful, this message will not be transmitted again at the next tx triggers until a new message for this tx trigger

case no event occurs after a gap.

exclusive time window.

TX\_TRIGGER\_SINGLE).

is provided. CAN\_TT\_TX\_TRIGGER\_SINGLE Trigger for transmitting a message in a single

is provided.

**Pre-compile time** X VARIANT-PRE-COMPILE

**Post-build time** X VARIANT-POST-BUILD

**Link time** –

dependency: CAN\_OBJECT\_TYPE

51 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

Trigger for transmitting a message in an

4

CAN\_TT\_TX\_REF\_TRIGGER\_

CAN\_TT\_TX\_TRIGGER\_

CAN\_TT\_TX\_TRIGGER\_

GAP

EXCLUSIVE

MERGED

**Post-Build Variant Value** true

**Scope / Dependency** scope: local

**Value Configuration Class**

**No Included Containers**

**Figure 10.3: CAN Driver Time Triggered Hardware Object Configuration**

For details refer to the chapter 10.3 "'Published Information"' in *SWS\_BSWGeneral* [\[5\]](#page-9-7)

52 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

<span id="page-51-0"></span>**10.2 Published information**

<span id="page-52-0"></span>**A Not applicable requirements**

**[SWS\_TtCan\_00726]** dThese requirements are not applicable to this specification.c*()*

53 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

<span id="page-53-0"></span>**B Change History**

**lease R22-11**

none

none

none

none

none

none

<span id="page-53-2"></span>**B.1.1 Added Specification Items in R22-11**

<span id="page-53-3"></span>**B.1.2 Changed Specification Items in R22-11**

<span id="page-53-4"></span>**B.1.3 Deleted Specification Items in R22-11**

<span id="page-53-5"></span>**B.1.4 Added Constraints in R22-11**

<span id="page-53-6"></span>**B.1.5 Changed Constraints in R22-11**

<span id="page-53-7"></span>**B.1.6 Deleted Constraints in R22-11**

Please note that the lists in this chapter also include constraints and specification items that have been removed from the specification in a later version. These constraints and

<span id="page-53-1"></span>**B.1 Change History of this document according to AUTOSAR Re-**

54 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

specification items do not appear as hyperlinks in the document.

<span id="page-54-0"></span>**B.2 Change History of this document according to AUTOSAR Re-**

**Table B.1: Added Specification Items in R23-11**

**Table B.2: Changed Specification Items in R23-11**

55 of 55 Document ID 432: AUTOSAR\_CP\_SWS\_TTCANDriver

**lease R23-11**

**Number Heading**

**Number Heading**

[\[SWS\\_TtCan\\_00009\]](#page-16-4)

none

none

none

none

<span id="page-54-1"></span>**B.2.1 Added Specification Items in R23-11**

<span id="page-54-2"></span>**B.2.2 Changed Specification Items in R23-11**

<span id="page-54-3"></span>**B.2.3 Deleted Specification Items in R23-11**

<span id="page-54-4"></span>**B.2.4 Added Constraints in R23-11**

<span id="page-54-5"></span>**B.2.5 Changed Constraints in R23-11**

<span id="page-54-6"></span>**B.2.6 Deleted Constraints in R23-11**

[\[SWS\\_TtCan\\_91000\]](#page-22-5) Definition of datatype Can\_TTTURType

[\[SWS\\_TtCan\\_00108\]](#page-35-1) Definition of API function Can\_TTReceive