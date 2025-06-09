• CAN HW timestamping added • Hysteresis added for sequence

• Time Validation updated for

• Time out handling of Synchronized and Offset Time messages corrected • Post build variant value corrected for CanTSynGlobalTimeMasterConfir-

CanTSynGlobalTimeSlaveHandleId

• Clarification regarding messages with stuck sequence counter • Clarification regarding cyclic operation entry after timebase

• Clarification regarding transmission

and reception of User Bytes • Changed Document Status from

counter validation

mationHandleId and

• Time Validation (draft)

Final to published

gateways

startup

1 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

Synchronization over CAN

**Document Title** Specification of Time

**Document Change History**

**Document Owner** AUTOSAR

**Document Responsibility** AUTOSAR

**Document Status** published

**Part of Standard Release** R21-11

2021-11-25 R21-11

2020-11-30 R20-11

2019-11-28 R19-11

**Part of AUTOSAR Standard** Classic Platform

**Date Release Changed by Description**

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

**Document Identification No** 674

• Modifications to enhance the precision of Global Time

• Additional minor corrections /

details please refer to the ChangeDocumentation

• Minor corrections / clarifications /

• Offset message formats changed • Extended Offset message formats

• Immediate Time Synchronization

• CanTSyn\_SetTransmissionMode

• Minor corrections / clarifications /

message transmission • Various enhancements and

changed to return "void"

editorial changes

• Initial Release

2 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

clarifications / editorial changes; For

editorial changes; For details please refer to the ChangeDocumentation

Synchronization

added

corrections

2018-10-31 4.4.0

2017-12-08 4.3.1

2016-11-30 4.3.0

2015-07-31 4.2.2

2014-10-31 4.2.1

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

AUTOSAR Release Management

This work (specification and/or software implementation) and the material contained in it, as released by AUTOSAR, is for the purpose of information only. AUTOSAR and the

The material contained in this work is protected by copyright and other types of intellectual property rights. The commercial exploitation of the material contained in this

This work may be utilized or reproduced without any modification, in any form or by any means, for informational purposes only. For any other purpose, no part of the work may be utilized or reproduced, in any form or by any means, without permission in

The work has been developed for automotive applications only. It has neither been

3 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

The word AUTOSAR and the AUTOSAR logo are registered trademarks.

companies that have contributed to it shall not be liable for any use of the work.

work requires a license to such intellectual property rights.

developed, nor tested for non-automotive applications.

**Disclaimer**

writing from the publisher.

[1 Introduction and functional overview](#page-6-0) 7

[2 Acronyms and Abbreviations](#page-7-0) 8

[3 Related documentation](#page-7-1) 8

[4 Constraints and assumptions](#page-8-1) 9

[5 Dependencies to other modules](#page-9-0) 10

[6 Requirements Tracing](#page-10-3) 11

[7 Functional specification](#page-19-0) 20

[7.1 Overview](#page-19-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2 Module Handling](#page-19-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 20 [7.2.1 Interrupt Handling](#page-20-0) . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.2 Initialization](#page-20-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 21 [7.2.3 Error Handling](#page-21-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3 Message Format](#page-21-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 22 [7.3.1 SYNC and FUP Message](#page-22-0) . . . . . . . . . . . . . . . . . . . . 23 [7.3.2 Offset Messages](#page-23-0) . . . . . . . . . . . . . . . . . . . . . . . . . 24 [7.3.2.1 Normal Offset Messages](#page-24-0) . . . . . . . . . . . . . . . . 25 [7.3.2.2 Extended Offset messages](#page-25-0) . . . . . . . . . . . . . . 26

[7.4 Acting as Time Master](#page-26-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . 27 [7.4.1 SYNC and FUP message processing](#page-27-0) . . . . . . . . . . . . . 28 [7.4.2 OFS message processing](#page-29-0) . . . . . . . . . . . . . . . . . . . . 30 [7.4.3 Transmission mode](#page-30-0) . . . . . . . . . . . . . . . . . . . . . . . 31 [7.4.4 Debounce Time](#page-31-0) . . . . . . . . . . . . . . . . . . . . . . . . . 32 [7.4.5 Immediate Time Synchronization](#page-31-1) . . . . . . . . . . . . . . . . 32

[7.4.6 Calculation and Assembling of Time Synchronization Mes-](#page-32-0)

[7.5 Acting as Time Slave](#page-38-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 39

4 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

[sages](#page-32-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 33

[7.4.6.1 Global Time Calculation](#page-33-0) . . . . . . . . . . . . . . . . 34 [7.4.6.2 OVS Calculation](#page-36-0) . . . . . . . . . . . . . . . . . . . . 37 [7.4.6.3 SGW Calculation](#page-37-0) . . . . . . . . . . . . . . . . . . . . 38 [7.4.6.4 Sequence Counter Calculation](#page-37-1) . . . . . . . . . . . . 38 [7.4.6.5 CRC Calculation](#page-37-2) . . . . . . . . . . . . . . . . . . . . 38 [7.4.6.6 Message Assembling](#page-38-0) . . . . . . . . . . . . . . . . . . 39

[3.1 Input documents & related standards and norms](#page-7-2) . . . . . . . . . . . . 8 [3.2 Related specification](#page-8-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9

[4.1 Limitations](#page-8-2) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 9 [4.2 Applicability to car domains](#page-8-3) . . . . . . . . . . . . . . . . . . . . . . . . 9

[5.1 File structure](#page-10-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.1 Code file structure](#page-10-1) . . . . . . . . . . . . . . . . . . . . . . . . 11 [5.1.2 Header file structure](#page-10-2) . . . . . . . . . . . . . . . . . . . . . . . 11

**Table of Contents**

[7.5.1 SYNC and FUP message processing](#page-38-2) . . . . . . . . . . . . . 39 [7.5.2 OFS and OFNS message processing](#page-39-0) . . . . . . . . . . . . . 40

[sages](#page-41-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 42

[7.5.3.1 Global Time Calculation](#page-41-1) . . . . . . . . . . . . . . . . 42 [7.5.3.2 OVS Consideration](#page-44-0) . . . . . . . . . . . . . . . . . . . 45 [7.5.3.3 SGW Calculation](#page-45-0) . . . . . . . . . . . . . . . . . . . . 46 [7.5.3.4 Sequence Counter Validation](#page-45-1) . . . . . . . . . . . . . 46 [7.5.3.5 CRC Validation](#page-46-0) . . . . . . . . . . . . . . . . . . . . . 47 [7.5.3.6 Message Disassembling](#page-46-1) . . . . . . . . . . . . . . . . 47

[7.5.3 Validation and Disassembling of Time Synchronization Mes-](#page-41-0)

[7.6 Time Recording](#page-47-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.6.1 Global Time Precision Measurement](#page-47-1) . . . . . . . . . . . . . . 48 [7.6.2 Time Validation](#page-47-2) . . . . . . . . . . . . . . . . . . . . . . . . . . 48 [7.7 Error Classification](#page-49-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 50 [7.7.1 Development Errors](#page-49-1) . . . . . . . . . . . . . . . . . . . . . . . 50 [7.7.2 Runtime Errors](#page-50-0) . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.7.3 Transient Faults](#page-50-1) . . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.7.4 Production Errors](#page-50-2) . . . . . . . . . . . . . . . . . . . . . . . . 51 [7.7.5 Extended Production Errors](#page-50-3) . . . . . . . . . . . . . . . . . . . 51

[8 API specification](#page-50-4) 51

[9 Sequence diagrams](#page-58-0) 59

[10 Configuration specification](#page-62-0) 63

5 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

[10.1 How to read this chapter](#page-62-1) . . . . . . . . . . . . . . . . . . . . . . . . . . 63 [10.2 Containers and configuration parameters](#page-62-2) . . . . . . . . . . . . . . . . . 63 [10.2.1 Variants](#page-63-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64

[9.1 CAN Time Synchronization \(Time Master\)](#page-58-1) . . . . . . . . . . . . . . . . 59 [9.2 CAN Time Synchronization \(Time Master\)](#page-59-0) . . . . . . . . . . . . . . . . 60 [9.3 CAN Time Synchronization \(Time Slave\)](#page-61-0) . . . . . . . . . . . . . . . . . 62

[8.1 Imported types](#page-50-5) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 51 [8.2 Type definitions](#page-51-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 52 [8.2.1 CanTSyn\\_ConfigType](#page-51-1) . . . . . . . . . . . . . . . . . . . . . . 52 [8.2.2 CanTSyn\\_TransmissionModeType](#page-51-2) . . . . . . . . . . . . . . . 52 [8.3 Function definitions](#page-52-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.3.1 CanTSyn\\_Init](#page-52-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 53 [8.3.2 CanTSyn\\_GetVersionInfo](#page-52-2) . . . . . . . . . . . . . . . . . . . . 53 [8.3.3 CanTSyn\\_SetTransmissionMode](#page-53-0) . . . . . . . . . . . . . . . . 54 [8.4 Callback notifications](#page-53-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 54 [8.4.1 CanTSyn\\_RxIndication](#page-53-2) . . . . . . . . . . . . . . . . . . . . . 54 [8.4.2 CanTSyn\\_TxConfirmation](#page-54-0) . . . . . . . . . . . . . . . . . . . 55 [8.5 Scheduled functions](#page-55-0) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 56 [8.5.1 CanTSyn\\_MainFunction](#page-56-0) . . . . . . . . . . . . . . . . . . . . . 57 [8.6 Expected interfaces](#page-56-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 57 [8.6.1 Mandatory interfaces](#page-56-2) . . . . . . . . . . . . . . . . . . . . . . 57 [8.6.2 Optional interfaces](#page-56-3) . . . . . . . . . . . . . . . . . . . . . . . . 57

[10.2.2 CanTSyn](#page-63-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 64 [10.2.3 CanTSynGeneral](#page-63-2) . . . . . . . . . . . . . . . . . . . . . . . . 64 [10.2.4 CanTSynGlobalTimeDomain](#page-66-0) . . . . . . . . . . . . . . . . . . 67 [10.2.5 CanTSynGlobalTimeSyncDataIDList](#page-70-0) . . . . . . . . . . . . . . 71 [10.2.6 CanTSynGlobalTimeSyncDataIDListElement](#page-72-0) . . . . . . . . . 73 [10.2.7 CanTSynGlobalTimeFupDataIDList](#page-72-1) . . . . . . . . . . . . . . 73 [10.2.8 CanTSynGlobalTimeFupDataIDListElement](#page-74-0) . . . . . . . . . 75 [10.2.9 CanTSynGlobalTimeOfsDataIDList](#page-75-0) . . . . . . . . . . . . . . 76 [10.2.10 CanTSynGlobalTimeOfsDataIDListElement](#page-76-0) . . . . . . . . . . 77 [10.2.11 CanTSynGlobalTimeOfnsDataIDList](#page-77-0) . . . . . . . . . . . . . . 78 [10.2.12 CanTSynGlobalTimeOfnsDataIDListElement](#page-79-0) . . . . . . . . . 80 [10.2.13 CanTSynGlobalTimeMaster](#page-79-1) . . . . . . . . . . . . . . . . . . 80 [10.2.14 CanTSynGlobalTimeMasterPdu](#page-83-0) . . . . . . . . . . . . . . . . 84 [10.2.15 CanTSynGlobalTimeSlave](#page-85-0) . . . . . . . . . . . . . . . . . . . 86 [10.2.16 CanTSynGlobalTimeSlavePdu](#page-90-0) . . . . . . . . . . . . . . . . . 91 [10.3 Published Information](#page-90-1) . . . . . . . . . . . . . . . . . . . . . . . . . . . 91

[A Not applicable requirements](#page-91-0) 92

6 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

<span id="page-6-0"></span>**1 Introduction and functional overview**

CAN specific effects like arbitration and BSW specific delays.

The concept proposes a two-step mechanism:

when the message was actually received.

takes a timestamp.

ing side.

The [CanTSyn](#page-7-3) module handles the distribution of time information over CAN buses.

Just transmitting the time information from the master to the slaves in a broadcast CAN message has the disadvantage that the time value becomes inaccurate due to

• In a first broadcast message (the so-called SYNC message), the second portion of the time information (t0r) is transmitted. The transmitting ECU, i.e. the Time Master, uses CAN low-level mechanisms like the "CAN transmit confirmation" to detect the point in time (t1r) when the message was actually transmitted, i.e. it

A receiving ECU, i.e. the Time Slave, receives the message and uses CAN lowlevel mechanisms like the "CAN receive indication" to detect the point in time (t2r)

• In a second broadcast message (the so-called Follow-Up (FUP) message), the Time Master transmits the offset between the time information transmitted in the previous SYNC message and the actual detected transmission time. No timestamp is taken for the FUP message, neither on the transmitting nor on the receiv-

• The Time Slave can now combine the information within the SYNC and within the FUP message and with its previously taken timestamp for the received SYNC message and determine the transmitted time information in a more precise way

<span id="page-6-1"></span>**Figure 1.1: CAN Time Synchronization Mechanism**

7 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

by just receiving one message and omitting timestamps.

[Figure](#page-6-1) [1.1](#page-6-1) shows the CAN Time Synchronization mechanism.

<span id="page-7-0"></span>**2 Acronyms and Abbreviations**

**Abbreviation Description**

GTM Global Time Master

<span id="page-7-15"></span><span id="page-7-9"></span>DLC Data Length Code CanIf CAN interface module FUP message Follow-Up message

<span id="page-7-10"></span>BswM BSW Mode Manager module

<span id="page-7-7"></span>CRC Cyclic Redundancy Checksum

<span id="page-7-11"></span>Det Default Error Tracer module

OFNS message Offset adjustment message OFS message Offset Synchronization message

Timesync Time Synchronization

<span id="page-7-1"></span>**3 Related documentation**

<span id="page-7-4"></span>[1] Requirements on Time Synchronization

<span id="page-7-6"></span>[3] General Specification of Basic Software Modules

<span id="page-7-12"></span>[4] General Requirements on Basic Software Modules

<span id="page-7-13"></span>[5] Specification of Synchronized Time-Base Manager

8 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

AUTOSAR\_RS\_TimeSync

AUTOSAR\_TR\_Glossary

AUTOSAR\_SWS\_BSWGeneral

AUTOSAR\_SRS\_BSWGeneral

<span id="page-7-5"></span>[2] Glossary

<span id="page-7-17"></span><span id="page-7-8"></span>StbM Synchronized Time-Base Manager SYNC message Time Synchronization message

<Bus>TSyn Bus specific Time Synchronization module

<span id="page-7-3"></span>CanTSyn Time Synchronization over CAN module

<span id="page-7-16"></span>CAN FD Controller Area Network (CAN) - Flexible Data Rate

<span id="page-7-18"></span><span id="page-7-14"></span>OVS Overflow Seconds value (field in FUP message) SC Sequence Counter in Time Synchronization messages SGW "Synchronized to Gateway" state of Time Synchronization

<span id="page-7-2"></span>**3.1 Input documents & related standards and norms**

Debounce Time Minimum gap between two TX messages with the same PDU

sary [\[2\]](#page-7-5).

This section lists module local abbreviations and definitions. For additional Time Synchronization related abbreviations and definitions refer to chapter 3 in the RS Time Synchronization [\[1\]](#page-7-4). For general terms and abbreviations refer to the AUTOSAR Glos-

AUTOSAR\_SWS\_SynchronizedTimeBaseManager

sidered additionally and as required specification for [CanTSyn](#page-7-3).

AUTOSAR provides a General Specification on Basic Software modules [\[3,](#page-7-6) SWS BSW

Thus, the General Specification on Basic Software (SWS BSW General) shall be con-

• The current version of [CanTSyn](#page-7-3) does not support hardware timestamping capa-

**–** The first consequence is that the Time Synchronization is less accurate due to RX-/TX-ISR latencies and execution time until the Virtual Local Time is

**–** The second consequence is the need of not nested interrupts in the CAN driver for the Global Time PDUs (i.e., it is strongly recommended not to invoke the TX confirmation and RX indication functions in polling mode).

• The Time Base in the SYNC and OFS messages is limited to 32 bit, wherefore

• Time Masters, Time Gateways and Time Slaves shall work with a Time Base

• "CRC secured" in the context of this document refers to [CRC](#page-7-7) integrity protection mechanism and does not imply that [CRC](#page-7-7) is used as a cybersecurity solution.

Automotive systems requiring a common Time Base for ECUs regardless of which bus

9 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

the maximum supported time value is 4294967295 seconds (2<sup>32</sup>-1).

reference clock with a worst-case accuracy of 2µs.

<span id="page-8-3"></span>**4.2 Applicability to car domains**

system the ECUs are connected to.

<span id="page-8-4"></span>[6] Specification of CRC Routines AUTOSAR\_SWS\_CRCLibrary

<span id="page-8-0"></span>**3.2 Related specification**

<span id="page-8-2"></span>**4.1 Limitations**

bilities.

retrieved.

General], which is also valid for [CanTSyn](#page-7-3).

<span id="page-8-1"></span>**4 Constraints and assumptions**

<span id="page-9-0"></span>**5 Dependencies to other modules**

ager ([BswM](#page-7-10)) and the Default Error Tracer ([Det](#page-7-11)).

StbM\_GetOffset

StbM\_GetTimeBaseUpdateCounter

StbM\_BusSetGlobalTime

StbM\_GetTimeBaseStatus

StbM\_GetCurrentVirtualLocalTime

StbM\_BusGetCurrentTime

Crc\_CalculateCRC8H2F

StbM\_GetCurrentTime

Det\_ReportError

CanIf\_Transmit

Det\_ReportRuntimeError

«derived\_generic\_interface»

«optional»

• StbM - Get and set the current time value

• CanIf - Receiving and transmitting messages

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«optional»

«mandatory»

«optional»

«optional»

The Time Synchronization over CAN ([CanTSyn](#page-7-3)) has interfaces towards the Synchronized Time-Base Manager ([StbM](#page-7-8)), the CAN Interface ([CanIf](#page-7-9)), the BSW Mode Man-

> «module» CanTSyn

AUTOSAR CP R21-11

CanTSyn\_GetVersionInfo

«derived\_generic\_interface» CanTSyn\_RxIndication

«derived\_generic\_interface» CanTSyn\_TxConfirmation

CanTSyn\_Init

CanTSyn\_SetTransmissionMode

«realize»

«realize»

«realize»

«realize»

«realize»

«realize»

«optional»

«optional»

**Figure 5.1: Module dependencies of the [CanTSyn](#page-7-3) module**

10 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

«optional»

«optional»

«optional»

«optional»

«realize»

CanTSyn\_Types

CanTSyn\_MainFunction

StbM\_CanSetSlaveTimingData

StbM\_CanSetMasterTimingData

CanIf\_EnableEgressTimeStamp

CanIf\_GetCurrentTime

CanIf\_GetEgressTimeStamp

CanIf\_GetIngressTimeStamp

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00003\]](#page-20-2)

[\[SWS\\_CanTSyn\\_00003\]](#page-20-2)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

• BswM - Coordination of network access (via [CanTSyn\\_SetTransmission-](#page-53-3)

For details, refer to the section 5.1.6 "Code file structure" of the SWS BSW General

For details, refer to the section 5.1.7 "Header file structure" of the SWS BSW General

The following tables reference the requirements specified in [\[1,](#page-7-4) RS TimeSync] and [\[4,](#page-7-12) SRS BSWGeneral] and links to the fulfillment of these. Please note that if column "Satisfied by" is empty for a specific requirement this means that this requirement is

**Requirement Description Satisfied by**

its own Time Base

Synchronization shall maintain

independently of the acting role.

Time Base with a configurable

Synchronization shall initialize the Global Time Base with a configurable startup value.

Synchronization shall allow customers to have access to the Synchronized Time Base

Synchronization shall provide time information to TSP modules

11 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

[Mode](#page-53-3))

[\[3\]](#page-7-6).

[\[3\]](#page-7-6).

<span id="page-10-0"></span>**5.1 File structure**

<span id="page-10-1"></span>**5.1.1 Code file structure**

<span id="page-10-2"></span>**5.1.2 Header file structure**

not fulfilled by this document.

<span id="page-10-3"></span>**6 Requirements Tracing**

<span id="page-10-6"></span>**[RS\_TS\_00002]** The Implementation of Time

<span id="page-10-4"></span>**[RS\_TS\_00003]** The TS shall initialize the Local

<span id="page-10-5"></span>**[RS\_TS\_00004]** The Implementation of Time

<span id="page-10-7"></span>**[RS\_TS\_00005]** The Implementation of Time

<span id="page-10-8"></span>**[RS\_TS\_00006]** The Implementation of Time

startup value

• DET - Reporting of development errors

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

**Requirement Description Satisfied by**

synchronize the Time Base of a Time Slave, on reception of a

continuously maintain its Time Bases based on a Time Base

Synchronization shall maintain the synchronization status of a

Synchronization shall allow customer on master side to set

Synchronization shall allow customers on master side to trigger time transmission by the

Synchronization shall allow customers and TSP modules to read the offset value of an Offset

Synchronization shall allow the customers and TSP modules to set the offset value of an Offset

Synchronization shall allow customers to read User Data propagated via the TSP

Synchronization shall allow customers to set User Data propagated via the TSP

Synchronization shall notify customers about status events

Synchronization shall notify customers about elapsed pre-defined time span.

Synchronization shall support

12 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

Synchronization shall

Time Master value

reference clock

the Global Time

TSP module

Time Base

Master Time Base

Time Base

Synchronization shall

<span id="page-11-0"></span>**[RS\_TS\_00007]** The Implementation of Time

<span id="page-11-1"></span>**[RS\_TS\_00008]** The Implementation of Time

<span id="page-11-2"></span>**[RS\_TS\_00009]** The Implementation of Time

<span id="page-11-3"></span>**[RS\_TS\_00010]** The Implementation of Time

<span id="page-11-4"></span>**[RS\_TS\_00011]** The Implementation of Time

<span id="page-11-5"></span>**[RS\_TS\_00012]** The Implementation of Time

<span id="page-11-6"></span>**[RS\_TS\_00013]** The Implementation of Time

<span id="page-11-7"></span>**[RS\_TS\_00014]** The Implementation of Time

<span id="page-11-8"></span>**[RS\_TS\_00015]** The Implementation of Time

<span id="page-11-9"></span>**[RS\_TS\_00016]** The Implementation of Time

<span id="page-11-10"></span>**[RS\_TS\_00017]** The Implementation of Time

<span id="page-11-11"></span>**[RS\_TS\_00018]** The Implementation of Time

rate correction

modules.

modules.

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00137\]](#page-47-3) [\[SWS\\_CanTSyn\\_00138\]](#page-47-4) [\[SWS\\_CanTSyn\\_00139\]](#page-47-5) [\[SWS\\_CanTSyn\\_00140\]](#page-48-0) [\[SWS\\_CanTSyn\\_00141\]](#page-48-1) [\[SWS\\_CanTSyn\\_00142\]](#page-49-2)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

**Requirement Description Satisfied by**

Synchronization shall support damping offset correction

Synchronization shall provide interfaces to query the synchronization status

Synchronization shall support storage of the Time Base value at shutdown if configured as

Synchronization shall provide fault detection mechanisms

Synchronization shall provide to the customers a specific API per type of Time Base Resource

independent customer interface

Synchronization implementation shall allow the implementation to behave as a (vehicle wide) Time

Synchronization implementation shall allow the implementation to

Synchronization implementation shall allow the implementation to behave as a Time Gateway

Synchronization shall trigger

Synchronization shall use a time format with a resolution of 1 ns

Synchronization shall provide measurement data to the

Synchronization shall provide a system service interface to

Synchronization shall provide a bus independent customer

13 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

registered customers

behave as a Time Slave

<span id="page-12-1"></span>**[RS\_TS\_00019]** The Implementation of Time

<span id="page-12-2"></span>**[RS\_TS\_00021]** The Implementation of Time

<span id="page-12-3"></span>**[RS\_TS\_00024]** The Implementation of Time

<span id="page-12-4"></span>**[RS\_TS\_00025]** The Implementation of Time

<span id="page-12-5"></span>**[RS\_TS\_00026]** The Implementation of Time

<span id="page-12-6"></span>**[RS\_TS\_00027]** The TS shall provide a bus

<span id="page-12-7"></span>**[RS\_TS\_00029]** The configuration of the Time

Master

<span id="page-12-8"></span>**[RS\_TS\_00030]** The configuration of the Time

<span id="page-12-9"></span>**[RS\_TS\_00031]** The configuration of the Time

<span id="page-12-10"></span>**[RS\_TS\_00032]** The Implementation of Time

<span id="page-12-11"></span>**[RS\_TS\_00033]** The Implementation of Time

<span id="page-12-0"></span>**[RS\_TS\_00034]** The Implementation of Time

<span id="page-12-12"></span>**[RS\_TS\_00035]** The Implementation of Time

<span id="page-12-13"></span>**[RS\_TS\_00036]** The Implementation of Time

interface

application

applications

Time Master

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00025\]](#page-27-1) [\[SWS\\_CanTSyn\\_00026\]](#page-27-2) [\[SWS\\_CanTSyn\\_00028\]](#page-27-3) [\[SWS\\_CanTSyn\\_00032\]](#page-28-0) [\[SWS\\_CanTSyn\\_00035\]](#page-29-1) [\[SWS\\_CanTSyn\\_00036\]](#page-29-2) [\[SWS\\_CanTSyn\\_00038\]](#page-29-3) [\[SWS\\_CanTSyn\\_00043\]](#page-30-1) [\[SWS\\_CanTSyn\\_00044\]](#page-31-2) [\[SWS\\_CanTSyn\\_00117\]](#page-32-1) [\[SWS\\_CanTSyn\\_00118\]](#page-32-2) [\[SWS\\_CanTSyn\\_00119\]](#page-32-3) [\[SWS\\_CanTSyn\\_00120\]](#page-32-4) [\[SWS\\_CanTSyn\\_00121\]](#page-32-5) [\[SWS\\_CanTSyn\\_00122\]](#page-32-6) [\[SWS\\_CanTSyn\\_00123\]](#page-31-3) [\[SWS\\_CanTSyn\\_00124\]](#page-31-4) [\[SWS\\_CanTSyn\\_00125\]](#page-31-5) [\[SWS\\_CanTSyn\\_00136\]](#page-27-4)

[\[SWS\\_CanTSyn\\_00064\]](#page-39-1) [\[SWS\\_CanTSyn\\_00072\]](#page-40-0) [\[SWS\\_CanTSyn\\_00133\]](#page-45-2) [\[SWS\\_CanTSyn\\_00135\]](#page-19-3)

[\[SWS\\_CanTSyn\\_00007\]](#page-20-3) [\[SWS\\_CanTSyn\\_00015\]](#page-22-1) [\[SWS\\_CanTSyn\\_00016\]](#page-22-2) [\[SWS\\_CanTSyn\\_00017\]](#page-22-3) [\[SWS\\_CanTSyn\\_00018\]](#page-23-1) [\[SWS\\_CanTSyn\\_00031\]](#page-28-1) [\[SWS\\_CanTSyn\\_00041\]](#page-30-2) [\[SWS\\_CanTSyn\\_00048\]](#page-37-3) [\[SWS\\_CanTSyn\\_00049\]](#page-37-4) [\[SWS\\_CanTSyn\\_00050\]](#page-37-5) [\[SWS\\_CanTSyn\\_00054\]](#page-37-6) [\[SWS\\_CanTSyn\\_00055\]](#page-37-7) [\[SWS\\_CanTSyn\\_00056\]](#page-38-3) [\[SWS\\_CanTSyn\\_00111\]](#page-25-1) [\[SWS\\_CanTSyn\\_00112\]](#page-26-1) [\[SWS\\_CanTSyn\\_00126\]](#page-24-1) [\[SWS\\_CanTSyn\\_00127\]](#page-24-2) [\[SWS\\_CanTSyn\\_00128\]](#page-24-3) [\[SWS\\_CanTSyn\\_00129\]](#page-25-2)

**Requirement Description Satisfied by**

shall trigger Time Base Synchronization transmission

Synchronization implementation shall allow the interaction with different types of customers

Synchronization shall copy Time Base information upon user

<span id="page-13-3"></span>**[RS\_TS\_00037]** The configuration of the Time

<span id="page-13-4"></span>**[RS\_TS\_00038]** The Implementation of Time

request

<span id="page-13-2"></span>**[RS\_TS\_20031]** The Timesync over CAN module

<span id="page-13-0"></span>**[RS\_TS\_20032]** The Timesync over CAN module

<span id="page-13-1"></span>**[RS\_TS\_20033]** The Timesync over CAN module

protocol

shall provide the Time Base after reception of a valid Timesync/TS messages

shall support means to protect the Time synchronization

14 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

[\[SWS\\_CanTSyn\\_00027\]](#page-27-5) [\[SWS\\_CanTSyn\\_00033\]](#page-28-2) [\[SWS\\_CanTSyn\\_00037\]](#page-29-4) [\[SWS\\_CanTSyn\\_00042\]](#page-30-3) [\[SWS\\_CanTSyn\\_00057\]](#page-38-4) [\[SWS\\_CanTSyn\\_00060\]](#page-38-5) [\[SWS\\_CanTSyn\\_00061\]](#page-38-6) [\[SWS\\_CanTSyn\\_00062\]](#page-39-2) [\[SWS\\_CanTSyn\\_00063\]](#page-39-3) [\[SWS\\_CanTSyn\\_00064\]](#page-39-1) [\[SWS\\_CanTSyn\\_00065\]](#page-39-4) [\[SWS\\_CanTSyn\\_00068\]](#page-40-1) [\[SWS\\_CanTSyn\\_00071\]](#page-40-2) [\[SWS\\_CanTSyn\\_00072\]](#page-40-0) [\[SWS\\_CanTSyn\\_00076\]](#page-45-3) [\[SWS\\_CanTSyn\\_00077\]](#page-45-4) [\[SWS\\_CanTSyn\\_00078\]](#page-45-5) [\[SWS\\_CanTSyn\\_00079\]](#page-45-6) [\[SWS\\_CanTSyn\\_00080\]](#page-46-2) [\[SWS\\_CanTSyn\\_00084\]](#page-46-3) [\[SWS\\_CanTSyn\\_00085\]](#page-46-4) [\[SWS\\_CanTSyn\\_00087\]](#page-47-6) [\[SWS\\_CanTSyn\\_00088\]](#page-21-2) [\[SWS\\_CanTSyn\\_00109\]](#page-38-7) [\[SWS\\_CanTSyn\\_00110\]](#page-39-5) [\[SWS\\_CanTSyn\\_00113\]](#page-40-3) [\[SWS\\_CanTSyn\\_00114\]](#page-40-4) [\[SWS\\_CanTSyn\\_00115\]](#page-47-7) [\[SWS\\_CanTSyn\\_00116\]](#page-41-2) [\[SWS\\_CanTSyn\\_00133\]](#page-45-2) [\[SWS\\_CanTSyn\\_00143\]](#page-46-5)

[\[SWS\\_CanTSyn\\_00008\]](#page-21-3) [\[SWS\\_CanTSyn\\_00010\]](#page-21-4) [\[SWS\\_CanTSyn\\_00011\]](#page-21-5) [\[SWS\\_CanTSyn\\_00015\]](#page-22-1) [\[SWS\\_CanTSyn\\_00016\]](#page-22-2) [\[SWS\\_CanTSyn\\_00017\]](#page-22-3) [\[SWS\\_CanTSyn\\_00018\]](#page-23-1) [\[SWS\\_CanTSyn\\_00025\]](#page-27-1) [\[SWS\\_CanTSyn\\_00026\]](#page-27-2) [\[SWS\\_CanTSyn\\_00027\]](#page-27-5) [\[SWS\\_CanTSyn\\_00028\]](#page-27-3) [\[SWS\\_CanTSyn\\_00029\]](#page-28-3) [\[SWS\\_CanTSyn\\_00030\]](#page-37-8) [\[SWS\\_CanTSyn\\_00031\]](#page-28-1) [\[SWS\\_CanTSyn\\_00032\]](#page-28-0) [\[SWS\\_CanTSyn\\_00033\]](#page-28-2) [\[SWS\\_CanTSyn\\_00043\]](#page-30-1) [\[SWS\\_CanTSyn\\_00044\]](#page-31-2) [\[SWS\\_CanTSyn\\_00045\]](#page-33-1) [\[SWS\\_CanTSyn\\_00047\]](#page-36-1) [\[SWS\\_CanTSyn\\_00048\]](#page-37-3) [\[SWS\\_CanTSyn\\_00049\]](#page-37-4) [\[SWS\\_CanTSyn\\_00050\]](#page-37-5) [\[SWS\\_CanTSyn\\_00054\]](#page-37-6)

**Requirement Description Satisfied by**

shall detect and handle timeout and integrity errors in the Time Synchronization protocol

<span id="page-14-0"></span>**[RS\_TS\_20034]** The Timesync over CAN module

<span id="page-14-1"></span>**[RS\_TS\_20035]** The Timesync over CAN module

shall support a protocol for precise time measurement and synchronization over CAN

15 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

[\[SWS\\_CanTSyn\\_00055\]](#page-37-7) [\[SWS\\_CanTSyn\\_00056\]](#page-38-3) [\[SWS\\_CanTSyn\\_00057\]](#page-38-4) [\[SWS\\_CanTSyn\\_00058\]](#page-38-8) [\[SWS\\_CanTSyn\\_00059\]](#page-38-9) [\[SWS\\_CanTSyn\\_00060\]](#page-38-5) [\[SWS\\_CanTSyn\\_00061\]](#page-38-6) [\[SWS\\_CanTSyn\\_00062\]](#page-39-2) [\[SWS\\_CanTSyn\\_00063\]](#page-39-3) [\[SWS\\_CanTSyn\\_00073\]](#page-41-3) [\[SWS\\_CanTSyn\\_00075\]](#page-44-1) [\[SWS\\_CanTSyn\\_00076\]](#page-45-3) [\[SWS\\_CanTSyn\\_00078\]](#page-45-5) [\[SWS\\_CanTSyn\\_00079\]](#page-45-6) [\[SWS\\_CanTSyn\\_00080\]](#page-46-2) [\[SWS\\_CanTSyn\\_00084\]](#page-46-3) [\[SWS\\_CanTSyn\\_00085\]](#page-46-4) [\[SWS\\_CanTSyn\\_00086\]](#page-46-6) [\[SWS\\_CanTSyn\\_00087\]](#page-47-6) [\[SWS\\_CanTSyn\\_00090\]](#page-50-6) [\[SWS\\_CanTSyn\\_00091\]](#page-51-3) [\[SWS\\_CanTSyn\\_00092\]](#page-51-4) [\[SWS\\_CanTSyn\\_00093\]](#page-52-3) [\[SWS\\_CanTSyn\\_00094\]](#page-52-4) [\[SWS\\_CanTSyn\\_00095\]](#page-53-4) [\[SWS\\_CanTSyn\\_00096\]](#page-53-5) [\[SWS\\_CanTSyn\\_00099\]](#page-54-1) [\[SWS\\_CanTSyn\\_00102\]](#page-56-4) [\[SWS\\_CanTSyn\\_00103\]](#page-56-5) [\[SWS\\_CanTSyn\\_00105\]](#page-56-6) [\[SWS\\_CanTSyn\\_00106\]](#page-56-7) [\[SWS\\_CanTSyn\\_00109\]](#page-38-7) [\[SWS\\_CanTSyn\\_00110\]](#page-39-5) [\[SWS\\_CanTSyn\\_00144\]](#page-42-0) [\[SWS\\_CanTSyn\\_00145\]](#page-42-1) [\[SWS\\_CanTSyn\\_00146\]](#page-43-0) [\[SWS\\_CanTSyn\\_00147\]](#page-43-1) [\[SWS\\_CanTSyn\\_00148\]](#page-44-2) [\[SWS\\_CanTSyn\\_00149\]](#page-34-0) [\[SWS\\_CanTSyn\\_00150\]](#page-34-1) [\[SWS\\_CanTSyn\\_00151\]](#page-35-0) [\[SWS\\_CanTSyn\\_00152\]](#page-35-1) [\[SWS\\_CanTSyn\\_00153\]](#page-35-2) [\[SWS\\_CanTSyn\\_00154\]](#page-36-2)

**Requirement Description Satisfied by**

16 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

[\[SWS\\_CanTSyn\\_00030\]](#page-37-8) [\[SWS\\_CanTSyn\\_00035\]](#page-29-1) [\[SWS\\_CanTSyn\\_00036\]](#page-29-2) [\[SWS\\_CanTSyn\\_00037\]](#page-29-4) [\[SWS\\_CanTSyn\\_00038\]](#page-29-3) [\[SWS\\_CanTSyn\\_00039\]](#page-29-5) [\[SWS\\_CanTSyn\\_00040\]](#page-30-4) [\[SWS\\_CanTSyn\\_00041\]](#page-30-2) [\[SWS\\_CanTSyn\\_00042\]](#page-30-3) [\[SWS\\_CanTSyn\\_00043\]](#page-30-1) [\[SWS\\_CanTSyn\\_00044\]](#page-31-2) [\[SWS\\_CanTSyn\\_00046\]](#page-36-3) [\[SWS\\_CanTSyn\\_00048\]](#page-37-3) [\[SWS\\_CanTSyn\\_00049\]](#page-37-4) [\[SWS\\_CanTSyn\\_00050\]](#page-37-5) [\[SWS\\_CanTSyn\\_00054\]](#page-37-6) [\[SWS\\_CanTSyn\\_00055\]](#page-37-7) [\[SWS\\_CanTSyn\\_00056\]](#page-38-3) [\[SWS\\_CanTSyn\\_00065\]](#page-39-4) [\[SWS\\_CanTSyn\\_00066\]](#page-39-6) [\[SWS\\_CanTSyn\\_00067\]](#page-39-7) [\[SWS\\_CanTSyn\\_00068\]](#page-40-1) [\[SWS\\_CanTSyn\\_00069\]](#page-40-5) [\[SWS\\_CanTSyn\\_00070\]](#page-40-6) [\[SWS\\_CanTSyn\\_00071\]](#page-40-2) [\[SWS\\_CanTSyn\\_00074\]](#page-44-3) [\[SWS\\_CanTSyn\\_00077\]](#page-45-4) [\[SWS\\_CanTSyn\\_00078\]](#page-45-5) [\[SWS\\_CanTSyn\\_00079\]](#page-45-6) [\[SWS\\_CanTSyn\\_00080\]](#page-46-2) [\[SWS\\_CanTSyn\\_00085\]](#page-46-4) [\[SWS\\_CanTSyn\\_00086\]](#page-46-6) [\[SWS\\_CanTSyn\\_00087\]](#page-47-6) [\[SWS\\_CanTSyn\\_00111\]](#page-25-1) [\[SWS\\_CanTSyn\\_00112\]](#page-26-1) [\[SWS\\_CanTSyn\\_00113\]](#page-40-3) [\[SWS\\_CanTSyn\\_00114\]](#page-40-4) [\[SWS\\_CanTSyn\\_00126\]](#page-24-1) [\[SWS\\_CanTSyn\\_00127\]](#page-24-2) [\[SWS\\_CanTSyn\\_00128\]](#page-24-3) [\[SWS\\_CanTSyn\\_00129\]](#page-25-2)

[\[SWS\\_CanTSyn\\_00011\]](#page-21-5) [\[SWS\\_CanTSyn\\_00012\]](#page-21-6) [\[SWS\\_CanTSyn\\_00013\]](#page-21-7) [\[SWS\\_CanTSyn\\_00014\]](#page-22-4)

[\[SWS\\_CanTSyn\\_00108\]](#page-63-3) [\[SWS\\_CanTSyn\\_00135\]](#page-19-3)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

**Requirement Description Satisfied by**

shall use the time measurement and synchronization protocol to transmit and receive an offset

<span id="page-16-2"></span>**[RS\_TS\_20036]** The Timesync over CAN module

value

<span id="page-16-1"></span>**[RS\_TS\_20037]** The Timesync over CAN module

<span id="page-16-0"></span>**[RS\_TS\_20038]** The Timesync over CAN module

Base

<span id="page-16-3"></span>**[RS\_TS\_20039]** The Timesync over FlexRay

shall support user specific data within the time measurement and synchronization protocol

configuration shall allow the Implementation of Time Synchronization for CAN to support different roles for a Time

module shall trigger Time Base Synchronization transmission

17 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

**Requirement Description Satisfied by**

protocol information

protect the Time

module shall provide a Time Base after reception of a valid

module shall support means to

module shall detect and handle timeout and integrity errors in the Time Synchronization protocol

module shall support a protocol for precise time measurement and synchronization over Flex

module shall use the time

synchronization protocol to transmit and receive an offset

module shall support user specific data within the time

synchronization over FlexRay shall allow the FlexRay Time Synchronization module to support different roles for a Time

module shall trigger Time Base Synchronization transmission

module shall detect and handle errors in synchronization protocol / communication

Synchronization over Ethernet module shall allow the module to

Synchronization over Ethernet module shall allow the module to

18 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

work as a Time Master

work as a Time Slave

module shall support IEEE 802.1AS as well as AUTOSAR

measurement and

measurement and synchronization protocol

Synchronization protocol

<span id="page-17-0"></span>**[RS\_TS\_20040]** The Timesync over FlexRay

<span id="page-17-1"></span>**[RS\_TS\_20041]** The Timesync over FlexRay

<span id="page-17-2"></span>**[RS\_TS\_20042]** The Timesync over FlexRay

<span id="page-17-3"></span>**[RS\_TS\_20043]** The Timesync over FlexRay

Ray

<span id="page-17-4"></span>**[RS\_TS\_20044]** The Timesync over FlexRay

value

<span id="page-17-5"></span>**[RS\_TS\_20045]** The Timesync over FlexRay

<span id="page-17-6"></span>**[RS\_TS\_20046]** The configuration for Time

Base

<span id="page-17-7"></span>**[RS\_TS\_20047]** The Timesync over Ethernet

<span id="page-17-8"></span>**[RS\_TS\_20048]** The Timesync over Ethernet

<span id="page-17-9"></span>**[RS\_TS\_20051]** The Timesync over Ethernet

<span id="page-17-10"></span>**[RS\_TS\_20052]** The configuration of the Time

<span id="page-17-11"></span>**[RS\_TS\_20053]** The configuration of the Time

extensions

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00010\]](#page-21-4) [\[SWS\\_CanTSyn\\_00015\]](#page-22-1) [\[SWS\\_CanTSyn\\_00016\]](#page-22-2) [\[SWS\\_CanTSyn\\_00017\]](#page-22-3) [\[SWS\\_CanTSyn\\_00018\]](#page-23-1) [\[SWS\\_CanTSyn\\_00036\]](#page-29-2) [\[SWS\\_CanTSyn\\_00041\]](#page-30-2) [\[SWS\\_CanTSyn\\_00055\]](#page-37-7) [\[SWS\\_CanTSyn\\_00071\]](#page-40-2) [\[SWS\\_CanTSyn\\_00072\]](#page-40-0) [\[SWS\\_CanTSyn\\_00077\]](#page-45-4) [\[SWS\\_CanTSyn\\_00085\]](#page-46-4) [\[SWS\\_CanTSyn\\_00111\]](#page-25-1) [\[SWS\\_CanTSyn\\_00112\]](#page-26-1) [\[SWS\\_CanTSyn\\_00130\]](#page-23-2) [\[SWS\\_CanTSyn\\_00131\]](#page-24-4) [\[SWS\\_CanTSyn\\_00132\]](#page-23-3)

**Requirement Description Satisfied by**

relevant information

module shall provide the precision of Synchronized Time

module shall access all

protocol information

protect the Time

measurement and synchronization protocol

802.1AS Pdelay

<span id="page-18-0"></span>**[RS\_TS\_20068]** The Timesync over CAN module

CAN FD

communication ports belonging to Time Synchronization

module shall provide a Time Base after reception of a valid

module shall support means to

Synchronization protocol

module shall support user specific data within the time

module shall use the Time Synchronization protocol for Synchronized Time Bases to transmit and receive Offset Time

module shall support a static (pre)configuration of IEEE

shall support classic CAN and

19 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

Synchronization shall evaluate and propagate Time Gateway

<span id="page-18-1"></span>**[RS\_TS\_20054]** The Implementation of the Time

<span id="page-18-2"></span>**[RS\_TS\_20058]** The Timesync over Ethernet

Bases

<span id="page-18-3"></span>**[RS\_TS\_20059]** The Timesync over Ethernet

<span id="page-18-4"></span>**[RS\_TS\_20060]** The Timesync over Ethernet

<span id="page-18-5"></span>**[RS\_TS\_20061]** The Timesync over Ethernet

<span id="page-18-6"></span>**[RS\_TS\_20062]** The Timesync over Ethernet

<span id="page-18-7"></span>**[RS\_TS\_20063]** The Timesync over Ethernet

Bases

<span id="page-18-8"></span>**[RS\_TS\_20066]** The Timesync over Ethernet

[\[SWS\\_CanTSyn\\_00999\]](#page-91-1)

[\[SWS\\_CanTSyn\\_00144\]](#page-42-0) [\[SWS\\_CanTSyn\\_00147\]](#page-43-1) [\[SWS\\_CanTSyn\\_00148\]](#page-44-2) [\[SWS\\_CanTSyn\\_00150\]](#page-34-1) [\[SWS\\_CanTSyn\\_00152\]](#page-35-1) [\[SWS\\_CanTSyn\\_00153\]](#page-35-2)

[\[SWS\\_CanTSyn\\_00088\]](#page-21-2) [\[SWS\\_CanTSyn\\_00097\]](#page-54-2) [\[SWS\\_CanTSyn\\_00100\]](#page-55-1) [\[SWS\\_CanTSyn\\_00134\]](#page-53-6)

[\[SWS\\_CanTSyn\\_00097\]](#page-54-2) [\[SWS\\_CanTSyn\\_00100\]](#page-55-1) [\[SWS\\_CanTSyn\\_00134\]](#page-53-6)

**Requirement Description Satisfied by**

shall support hardware and software timestamping

module shall provide read / write access to bus protocol specific

Modules shall check passed API

<span id="page-19-6"></span>**[SRS\_BSW\_00385]** List possible error notifications [\[SWS\\_CanTSyn\\_00089\]](#page-49-3)

This chapter defines the behavior of the Time Synchronization over CAN. The API of the module is defined in chapter [8,](#page-50-4) while the configuration is defined in chapter [10.](#page-62-0)

The Time Synchronization over CAN is responsible to realize the CAN specific Time

Time Synchronization principles and common wording is described in the SWS Syn-

This section contains description of auxiliary functionality of the Time Synchronization

<span id="page-19-3"></span>**[SWS\_CanTSyn\_00135]** dIf [CanTSyn](#page-7-3) calls an API of the [StbM](#page-7-8), it shall use the Time Base ID of the Time Base referenced via the parameter [CanTSynSynchronized-](#page-69-0)[TimeBaseRef](#page-69-0) of the corresponding Time Domain.c*[\(RS\\_TS\\_20032,](#page-13-0) [RS\\_TS\\_20038\)](#page-16-0)*

20 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

chronized Time-Base Manager [\[5\]](#page-7-13) and RS Time Synchronization [\[1\]](#page-7-4).

parameters for validity

<span id="page-19-8"></span>**[RS\_TS\_20069]** The TimeSync over Ethernet

parameters

<span id="page-19-5"></span>**[RS\_TS\_20070]** The Timesync over CAN module

<span id="page-19-4"></span>**[SRS\_BSW\_00323]** All AUTOSAR Basic Software

<span id="page-19-7"></span>**[SRS\_BSW\_00337]** Classification of development errors

<span id="page-19-0"></span>**7 Functional specification**

<span id="page-19-1"></span>**7.1 Overview**

over CAN.

Synchronization protocol.

<span id="page-19-2"></span>**7.2 Module Handling**

When transmitting or receiving a SYNC message, the current value of the Virtual Local

• or in polling mode in the main function (Note: it is strongly recommended not to

Any delay between the occurrence of the interrupt itself and the determination of the current Virtual Local Time worsens the precision of either the transmitted or received

Therefore, it is inevitable that these RX indication / TX confirmation callbacks establish a protection against interruptions immediately after being called (if called in context of the RX / TX interrupt with interrupt nesting disabled, this is implicitly ensured by the

Thereafter only the necessary checks shall be made to determine that the message is a SYNC message (and to determine the Time Base ID if necessary). Once the Time Base ID and the SYNC message type are confirmed the current value of the Virtual Local Time is obtained from a function call to the [StbM](#page-7-8) (still in the context of locked interrupts). Afterwards the interruption protection can be removed without having a

As a consequence it might be possible that a snapshot of the Virtual Local Time is taken although the subsequent frame checks (e.g., [CRC](#page-7-7) validation, [SC](#page-7-14) validation) might

The Time Synchronization over CAN is initialized via [CanTSyn\\_Init](#page-52-5). Except for [CanTSyn\\_GetVersionInfo](#page-52-6) and [CanTSyn\\_Init](#page-52-5), the API functions of the Time Synchronization over CAN may only be called when the module has been properly initial-

<span id="page-20-2"></span>**[SWS\_CanTSyn\_00003]** dA call to [CanTSyn\\_Init](#page-52-5) initializes all internal variables and

<span id="page-20-3"></span>**[SWS\_CanTSyn\_00007]** dThe Sequence Counter ([SC](#page-7-14)) shall be initialized with 0.c

21 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

sets the Time Synchronization over CAN to the initialized state.

Time needs to be captured in the RX indication / TX confirmation callbacks

• either in interrupt mode in context of the RX / TX interrupt

use polling mode for Time Slaves).

negative impact on the precision.

c*[\(RS\\_TS\\_00003,](#page-10-4) [RS\\_TS\\_00004\)](#page-10-5)*

<span id="page-20-1"></span>**7.2.2 Initialization**

*[\(RS\\_TS\\_20033\)](#page-13-1)*

ized.

fail and thus the snapshot becomes superfluous.

<span id="page-20-0"></span>**7.2.1 Interrupt Handling**

Time Base.

controller).

<span id="page-21-2"></span>**[SWS\_CanTSyn\_00088]** dOn errors and exceptions, the [CanTSyn](#page-7-3) module shall not modify its current module state but shall simply report the error event.c*[\(RS\\_TS\\_20034,](#page-14-0)*

SYNC, FUP, OFS and OFNS messages are assigned to a dedicated message type

SYNC, FUP, OFS and OFNS messages of the same Time Domain share the same CAN ID by using a multiplexed signal group. For different Time Domains the same CAN ID may be used if Timesync messages are sent by the same Time Master or Time Gateway. For different Time Domains different CAN IDs shall be used if Timesync messages are sent by different Time Masters or Time Gateways. The multiplexer is

The usage of a [CRC](#page-7-7) is optional. To ensure a great variability between several time observing units, the configuration decides of how to handle CRC secured Timesync messages if the receiver does not support the CRC calculation. Hence it might be possible, that a receiver is just using the given Time Base value without evaluating the

<span id="page-21-3"></span>**[SWS\_CanTSyn\_00008]** dThe byte order for time value signals in Time Synchroniza-

<span id="page-21-4"></span>**[SWS\_CanTSyn\_00010]** dThe [DLC](#page-7-15) of SYNC, FUP, OFS and OFNS messages is 8 for

The [DLC](#page-7-15) of SYNC, FUP, OFS and OFNS messages is 16 for [CAN FD](#page-7-16) if [CanTSynUse-](#page-68-0)

<span id="page-21-5"></span>**[SWS\_CanTSyn\_00011]** dDepending on its type Time Synchronization messages may

<span id="page-21-6"></span>**[SWS\_CanTSyn\_00012]** dUser Data shall be read consistently from incoming Time

<span id="page-21-7"></span>**[SWS\_CanTSyn\_00013]** dUser Data shall be written consistently to outgoing Time

If the number of User Data Fields in a Time Synchronization message is greater than the number of User Data Bytes provided by the [StbM](#page-7-8), the remaining User Data Fields

22 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

Synchronization messages that contain User Data Fields.c*[\(RS\\_TS\\_20037\)](#page-16-1)*

[ExtendedMsgFormat](#page-68-0) is TRUE.c*[\(RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20068\)](#page-18-0)*

contain User Data according to the given message format.

Synchronization messages that contain User Data Fields.

shall be set to 0 (default value).c*[\(RS\\_TS\\_20037\)](#page-16-1)*

<span id="page-21-0"></span>**7.2.3 Error Handling**

*[SRS\\_BSW\\_00323\)](#page-19-4)*

"TimeSync".

[CRC](#page-7-7).

classic CAN.

<span id="page-21-1"></span>**7.3 Message Format**

located at Byte 0, named as Type.

c*[\(RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20037\)](#page-16-1)*

tion messages is "Big Endian".c*[\(RS\\_TS\\_20035\)](#page-14-1)*

<span id="page-22-4"></span>**[SWS\_CanTSyn\_00014]** dUser Data shall be mapped to the StbM\_UserDataType, where the byte number given in the message and by the StbM\_UserDataType shall

StbM\_UserDataType.userDataLength shall be set to the Time Synchronization

match (User Byte 0 mapped to StbM\_UserDataType.userByte0, etc.).

message type specific number of User Bytes.c*[\(RS\\_TS\\_20037\)](#page-16-1)*

<span id="page-22-1"></span>**[SWS\_CanTSyn\_00015]** dSYNC not CRC secured message format:

**Byte Bit Position Field Name Field Value Range Description**

2 7..4 D 0..15 Time Domain Id

4-7 SyncTimeSec 32 bit LSB of the

<span id="page-22-2"></span>**[SWS\_CanTSyn\_00016]** dFUP not CRC secured message format:

2 [SGW](#page-7-17) SyncToGTM = 0

<span id="page-22-3"></span>**[SWS\_CanTSyn\_00017]** dSYNC CRC secured message format:

**Byte Bit Position Field Name Field Value Range Description**

3..0 [SC](#page-7-14) 0..15 Sequence Counter

If [CanTSynUseExtendedMsgFormat](#page-68-0) = TRUE:

**Table 7.1: SYNC not CRC secured message format**

**Byte Bit Position Field Name Field Value Range Description**

2 7..4 D 0..15 Time Domain Id

4-7 SyncTimeNSec 32 Bit time value

If [CanTSynUseExtendedMsgFormat](#page-68-0) = TRUE:

**Table 7.2: FUP not CRC secured message format**

23 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

3..0 [SC](#page-7-14) 0..15 Sequence Counter

1..0 [OVS](#page-7-18) Overflow of seconds

SyncToSubDomain = 1

<span id="page-22-0"></span>**7.3.1 SYNC and FUP Message**

0 Type 0x10 1 User Byte 1 default: 0

3 User Byte 0 default: 0

8-15 reserved always 0

c*[\(RS\\_TS\\_20033,](#page-13-1) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20068\)](#page-18-0)*

0 Type 0x18 1 User Byte 2 default: 0

3 7..3 reserved default: 0

8-15 reserved always 0

c*[\(RS\\_TS\\_20033,](#page-13-1) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20068\)](#page-18-0)*

0 Type 0x20

1 [CRC](#page-7-7)

AUTOSAR CP R21-11

48 bits seconds part of the time

in nanoseconds

2 7..4 D 0..15 Time Domain Id

4-7 SyncTimeSec 32 bit LSB of the

3 User Byte 0 default: 0

8-15 reserved always 0

c*[\(RS\\_TS\\_20033,](#page-13-1) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20068\)](#page-18-0)*

0 Type 0x28

3 7..3 reserved default: 0

8-15 reserved always 0

c*[\(RS\\_TS\\_20033,](#page-13-1) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20068\)](#page-18-0)*

FALSE for CAN 2.0 buses.c*[\(RS\\_TS\\_20068\)](#page-18-0)*

1 [CRC](#page-7-7)

<span id="page-23-0"></span>**7.3.2 Offset Messages**

the same PDU, etc.).

[CRC](#page-7-7) field exist as well).

<span id="page-23-1"></span>**[SWS\_CanTSyn\_00018]** dFUP CRC secured message format:

2 [SGW](#page-7-17) SyncToGTM = 0

For both of them there are variants with and without a [CRC](#page-7-7) field.

3..0 [SC](#page-7-14) 0..15 Sequence Counter

If [CanTSynUseExtendedMsgFormat](#page-68-0) = TRUE:

**Table 7.3: SYNC CRC secured message format**

**Byte Bit Position Field Name Field Value Range Description**

2 7..4 D 0..15 Time Domain Id

4-7 SyncTimeNSec 32 Bit time value

If [CanTSynUseExtendedMsgFormat](#page-68-0) = TRUE:

**Table 7.4: FUP CRC secured message format**

Offset messages can be multiplexed with the Time Synchronization messages (using

For Classic CAN (CAN 2.0) two different Offset messages are used, OFS and OFNS.

For [CAN FD,](#page-7-16) if [CanTSynUseExtendedMsgFormat](#page-68-0) is TRUE, the content of OFS and OFNS is merged into a single Extended OFS message (variants with and without a

<span id="page-23-3"></span>**[SWS\_CanTSyn\_00132]** d[CanTSynUseExtendedMsgFormat](#page-68-0) shall always be

<span id="page-23-2"></span>**[SWS\_CanTSyn\_00130]** dIf [CanTSynUseExtendedMsgFormat](#page-68-0) is FALSE, then the Normal Offset Message Format shall be used, i.e., Offset Messages with message

24 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

3..0 [SC](#page-7-14) 0..15 Sequence Counter

1..0 [OVS](#page-7-18) Overflow of seconds

SyncToSubDomain = 1

AUTOSAR CP R21-11

48 bits seconds part of the time

in nanoseconds

in seconds

in nanoseconds

Type 0x34, 0x44, 0x3C and 0x4C.

<span id="page-24-0"></span>**7.3.2.1 Normal Offset Messages**

c*[\(RS\\_TS\\_20033,](#page-13-1) [RS\\_TS\\_20036\)](#page-16-2)*

c*[\(RS\\_TS\\_20033,](#page-13-1) [RS\\_TS\\_20036\)](#page-16-2)*

1 [CRC](#page-7-7)

**Note:** For Normal Offset Message Format refer to chapter [7.3.2.1](#page-24-0)

**Note:** For Extended Offset Message Format refer to chapter [7.3.2.2](#page-25-0)

<span id="page-24-1"></span>**[SWS\_CanTSyn\_00126]** dOFS not CRC secured message format:

<span id="page-24-2"></span>**[SWS\_CanTSyn\_00127]** dOFNS not CRC secured message format:

0 SGW SyncToGTM = 0

<span id="page-24-3"></span>**[SWS\_CanTSyn\_00128]** dOFS CRC secured message format:

**Byte Bit Position Field Name Field Value Range Description**

2 7..4 D 16..31 Time Domain Id

3..0 [SC](#page-7-14) 0..15 Sequence Counter

4-7 OfsTimeNSec 32 Bit offset time value

**Table 7.6: OFNS not CRC secured message format**

25 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

**Byte Bit Position Field Name Field Value Range Description**

SyncToSubDomain = 1

0 Type 0x34 1 User Byte 1 default: 0

3 User Byte 0 default: 0

0 Type 0x3C 1 User Byte 2 default: 0

3 7..1 reserved default: 0

0 Type 0x44

**Byte Bit Position Field Name Field Value Range Description**

2 7..4 D 16..31 Time Domain Id

3..0 [SC](#page-7-14) Sequence Counter

4-7 OfsTimeSec 32 Bit offset time value

**Table 7.5: OFS not CRC secured message format**

<span id="page-24-4"></span>**[SWS\_CanTSyn\_00131]** dIf [CanTSynUseExtendedMsgFormat](#page-68-0) is TRUE, then the Extended Offset Message Format shall be used, i.e., Offset Messages with message

c*[\(RS\\_TS\\_20068\)](#page-18-0)*

Type 0x54 and 0x64.

c*[\(RS\\_TS\\_20068\)](#page-18-0)*

in seconds

in nanoseconds

in seconds

in nanoseconds

2 7..4 D 16..31 Time Domain Id

3 User Byte 0 default: 0

0 Type 0x4C

3 7..1 reserved default: 0

<span id="page-25-2"></span>**[SWS\_CanTSyn\_00129]** dOFNS CRC secured message format:

0 [SGW](#page-7-17) SyncToGTM = 0

**Byte Bit Position Field Name Field Value Range Description**

2 7..4 D 16..31 Time Domain Id

3..0 [SC](#page-7-14) Sequence Counter

4-7 OfsTimeNSec 32 Bit offset time value

**Table 7.8: OFNS CRC secured message format**

If [CanTSynUseExtendedMsgFormat](#page-68-0) is TRUE, the message layout of the Extended

<span id="page-25-1"></span>**[SWS\_CanTSyn\_00111]** dOFS not CRC secured message format for [CAN FD](#page-7-16) PDUs:

3..0 [SC](#page-7-14) Sequence Counter

8-11 OfsTimeSec 32 Bit offset time value

12-15 OfsTimeNSec 32 Bit offset time value

**Table 7.9: OFS not CRC secured message format for [CAN FD](#page-7-16)**

26 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

SyncToSubDomain = 1

OFS message is as follows. A separate OFNS message is not required.

**Byte Bit Position Field Name Field Value Range Description**

2 7..4 D 16..31 Time Domain Id

SyncToSubDomain = 1

c*[\(RS\\_TS\\_20033,](#page-13-1) [RS\\_TS\\_20036\)](#page-16-2)*

1 [CRC](#page-7-7)

c*[\(RS\\_TS\\_20033,](#page-13-1) [RS\\_TS\\_20036\)](#page-16-2)*

<span id="page-25-0"></span>**7.3.2.2 Extended Offset messages**

0 Type 0x54 1 User Byte 2 default: 0

3 7..1 reserved default: 0

 User Byte 0 default: 0 User Byte 1 default: 0 reserved default: 0 reserved default: 0

0 [SGW](#page-7-17) SyncToGTM = 0

3..0 [SC](#page-7-14) Sequence Counter

4-7 OfsTimeSec 32 Bit offset time value

**Table 7.7: OFS CRC secured message format**

in seconds

in nanoseconds

c*[\(RS\\_TS\\_20033,](#page-13-1) [RS\\_TS\\_20036,](#page-16-2) [RS\\_TS\\_20068\)](#page-18-0)*

0 Type 0x64

3 7..1 reserved default: 0

 User Byte 0 default: 0 User Byte 1 default: 0 reserved default: 0 reserved default: 0

c*[\(RS\\_TS\\_20033,](#page-13-1) [RS\\_TS\\_20036,](#page-16-2) [RS\\_TS\\_20068\)](#page-18-0)*

munication network, being a source for this Time Base.

one Time Base and Time Slave for another Time Base.

<span id="page-26-0"></span>**7.4 Acting as Time Master**

0 [SGW](#page-7-17) SyncToGTM = 0

1 [CRC](#page-7-7)

<span id="page-26-1"></span>**[SWS\_CanTSyn\_00112]** dOFS CRC secured message format for [CAN FD](#page-7-16) PDUs:

**Byte Bit Position Field Name Field Value Range Description**

2 7..4 D 16..31 Time Domain

3..0 [SC](#page-7-14) Sequence Counter

8-11 OfsTimeSec 32 Bit offset time value

12-15 OfsTimeNSec 32 Bit offset time value

**Table 7.10: OFS CRC secured message format for [CAN FD](#page-7-16)**

A Time Master is an entity which is the master for a certain Time Base and which propagates this Time Base to a set of Time Slaves within a certain segment of a com-

If a Time Master is also the owner of the Global Time Base, the Time Base from which all further Time Bases are derived from, then it is the Global Time Master (refer to [Figure](#page-27-6) [7.1\)](#page-27-6). A Time Gateway typically consists of one Time Master port which is connected to one or more Time Slaves. When mapping time entities to real ECUs it has to be noted, that an ECU could be Time Master (or even Global Time Master) for

27 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

SyncToSubDomain = 1

<span id="page-27-6"></span>**Figure 7.1: Terminology Example**

<span id="page-27-4"></span>**[SWS\_CanTSyn\_00136]** dA master shall transmit SYNC, FUP, OFS and OFNS messages by calling CanIf\_Transmit with the PduId derived via [CanTSynGlobal-](#page-84-0)

<span id="page-27-1"></span>**[SWS\_CanTSyn\_00025]** dA Time Master shall start each Time Synchronization se-

<span id="page-27-2"></span>**[SWS\_CanTSyn\_00026]** dA Time Master shall finish each Time Synchronization se-

<span id="page-27-5"></span>**[SWS\_CanTSyn\_00027]** dIf a transmission of a SYNC or FUP message fails [\(](#page-55-2) [CanTSyn\\_TxConfirmation](#page-55-2) is called with E\_NOT\_OK), [CanTSyn](#page-7-3) shall reset the state machine to start with a new SYNC transmission again once it is due.c*[\(RS\\_TS\\_20034,](#page-14-0)*

<span id="page-27-3"></span>**[SWS\_CanTSyn\_00028]** dIf configured as Time Master of a Synchronized Time Domain (refer to [CanTSynGlobalTimeDomain](#page-66-1)) the [CanTSyn](#page-7-3) module shall periodically

28 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

**Note:** No FUP message will be sent, if the SYNC message transmission fails.

transmit SYNC messages with the cycle [CanTSynGlobalTimeTxPeriod](#page-81-0) if

• the GLOBAL\_TIME\_BASE bit within the timeBaseStatus is set

• and [CanTSynGlobalTimeTxPeriod](#page-81-0) is unequal to 0

[TimePduRef](#page-84-0) of the corresponding Time Domain.c*[\(RS\\_TS\\_20031\)](#page-13-2)*

quence for a Synchronized Time Base with a SYNC message.

quence for a Synchronized Time Base with a FUP message.

<span id="page-27-0"></span>**7.4.1 SYNC and FUP message processing**

c*[\(RS\\_TS\\_20031,](#page-13-2) [RS\\_TS\\_20035\)](#page-14-1)*

c*[\(RS\\_TS\\_20031,](#page-13-2) [RS\\_TS\\_20035\)](#page-14-1)*

*[RS\\_TS\\_20035\)](#page-14-1)*

• and if the associated cyclicMsgResumeCounter is not running.

**Note:** "earliest possible" means:

[Function](#page-56-8)).

[CRC\\_NOT\\_SUPPORTED](#page-81-2)

c*[\(RS\\_TS\\_20033,](#page-13-1) [RS\\_TS\\_20035\)](#page-14-1)*

monitored for a transmit confirmation timeout.

• send no FUP message and

c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035\)](#page-14-1)*

*[TS\\_20031,](#page-13-2) [RS\\_TS\\_20035\)](#page-14-1)*

[CanTSyn](#page-7-3) shall

due.

[CRC\\_SUPPORTED](#page-81-3)

side the [CanTSyn\\_MainFunction](#page-56-8).

Synchronization messages.c*[\(RS\\_TS\\_20035\)](#page-14-1)*

SYNC / FUP message shall be of type:

The cyclic transmission shall be started in the earliest possible [CanTSyn\\_MainFunc](#page-56-8)[tion](#page-56-8) call once the requirements above are fulfilled.c*[\(RS\\_TS\\_20031,](#page-13-2) [RS\\_TS\\_20035\)](#page-14-1)*

• In the next [CanTSyn\\_MainFunction](#page-56-8), because GLOBAL\_TIME\_BASE is set out-

• In the current [CanTSyn\\_MainFunction](#page-56-8), when switching from immediate to cyclic transmission (because this decision is made inside the [CanTSyn\\_Main-](#page-56-8)

<span id="page-28-3"></span>**[SWS\_CanTSyn\_00029]** dThe SYNC and FUP sequence shall not be interrupted, neither by Time Synchronization messages of the same Time Domain nor by Time Synchronization messages of other Time Domains if the same CAN ID is used for the Time

<span id="page-28-1"></span>**[SWS\_CanTSyn\_00031]** dDepending on [CanTSynGlobalTimeTxCrcSecured](#page-81-1) the

[CanTSynGlobalTimeTxCrcSecured](#page-81-1) **Value SYNC Message Type FUP Message Type**

**Table 7.11**

<span id="page-28-0"></span>**[SWS\_CanTSyn\_00032]** dA transmitter of FUP messages (Time Master) is using as trigger condition for SYNC to FUP that the debounceCounter value reaches 0.c*[\(RS\\_-](#page-13-2)*

<span id="page-28-2"></span>**[SWS\_CanTSyn\_00033]** dEach transmission request of a SYNC message shall be

If [CanTSyn\\_TxConfirmation](#page-55-2) is not called within 3 sec after transmission request,

• wait until [CanTSyn\\_TxConfirmation](#page-55-2) is called (with E\_OK or E\_NOT\_OK) and

• instead reset the state machine to start with a new SYNC transmission once it is

29 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

**Note:** Refer to chapter [7.4.4](#page-31-0) for the use of the debounceCounter.

0x10 0x18

0x20 0x28 SYNC CRC FUP CRC

SYNC not CRC FUP not CRC secured message secured message

secured message secured message

**Note:** A timeout of 3 sec is used to avoid an overflow of the SyncTimeNSec value in the FUP message (value range: 0 .. 2<sup>32</sup> - 1 ns), if [CanTSyn\\_TxConfirmation](#page-55-2) is

<span id="page-29-1"></span>**[SWS\_CanTSyn\_00035]** dA Time Master shall start each Time Synchronization se-

<span id="page-29-2"></span>**[SWS\_CanTSyn\_00036]** dIf [CanTSynUseExtendedMsgFormat](#page-68-0) is FALSE, a Time Master shall finish each Time Synchronization sequence for an Offset Time Base with

**Note:** If [CanTSynUseExtendedMsgFormat](#page-68-0) is TRUE, OFNS messages are not re-

<span id="page-29-4"></span>**[SWS\_CanTSyn\_00037]** dIf the transmission of an OFS or an OFNS message fails (i.e., [CanTSyn\\_TxConfirmation](#page-55-2) for the corresponding PDU is called with parameter result set to E\_NOT\_OK), the state machine shall be reset to start with a new OFS

<span id="page-29-3"></span>**[SWS\_CanTSyn\_00038]** dIf configured as Time Master of an Offset Time Domain (refer to [CanTSynGlobalTimeDomain](#page-66-1)) the [CanTSyn](#page-7-3) module shall periodically transmit

• the GLOBAL\_TIME\_BASE bit within the timeBaseStatus of the referenced

The cyclic transmission shall be started in the earliest possible [CanTSyn\\_MainFunc](#page-56-8)[tion](#page-56-8) call once the requirements above are fulfilled.c*[\(RS\\_TS\\_20031,](#page-13-2) [RS\\_TS\\_20036\)](#page-16-2)*

• In the next [CanTSyn\\_MainFunction](#page-56-8), because GLOBAL\_TIME\_BASE is set out-

• In the current [CanTSyn\\_MainFunction](#page-56-8), when switching from immediate to cyclic transmission (because this decision is made inside the [CanTSyn\\_Main-](#page-56-8)

<span id="page-29-5"></span>**[SWS\_CanTSyn\_00039]** dThe OFS and OFNS sequence shall not be interrupted, neither by Time Synchronization messages of the same Time Domain nor by Time Synchronization messages of other Time Domains if the same CAN ID is used for the Time

30 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

an OFNS message.c*[\(RS\\_TS\\_20031,](#page-13-2) [RS\\_TS\\_20036,](#page-16-2) [RS\\_TS\\_20068\)](#page-18-0)*

transmission again (once it is due).c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20036\)](#page-16-2)*

OFS messages with the cycle [CanTSynGlobalTimeTxPeriod](#page-81-0) if

• and [CanTSynGlobalTimeTxPeriod](#page-81-0) is unequal to 0

Time Base [CanTSynSynchronizedTimeBaseRef](#page-69-0) is set

• and if the associated cyclicMsgResumeCounter is not running.

**Note:** No OFNS message will be sent, if the OFS message transmission fails

called late

quired.

<span id="page-29-0"></span>**7.4.2 OFS message processing**

c*[\(RS\\_TS\\_20031,](#page-13-2) [RS\\_TS\\_20036\)](#page-16-2)*

**Note:** "earliest possible" means:

[Function](#page-56-8)).

side the [CanTSyn\\_MainFunction](#page-56-8).

Synchronization messages.c*[\(RS\\_TS\\_20036\)](#page-16-2)*

quence for an Offset Time Base with an OFS message.

<span id="page-30-4"></span>**[SWS\_CanTSyn\_00040]** dA transmitter of OFNS messages (Time Master) is using as trigger condition for OFS to OFNS that the debounceCounter value reaches 0.c

<span id="page-30-2"></span>**[SWS\_CanTSyn\_00041]** dDepending on [CanTSynGlobalTimeTxCrcSecured](#page-81-1) the

**Bus Type Value of Parameter OFS Message Type OFNS Message Type**

[CRC\\_SUPPORTED](#page-81-3) 0x44 0x4C

**Table 7.12**

<span id="page-30-3"></span>**[SWS\_CanTSyn\_00042]** dEach transmission request of an OFS message shall be

If [CanTSyn\\_TxConfirmation](#page-55-2) is not called within 3 sec after transmission request,

• wait until [CanTSyn\\_TxConfirmation](#page-55-2) is called (with E\_OK or E\_NOT\_OK) and

• instead reset the state machine to start with a new OFS transmission once it is

**Note:** A reset of the state machine in the event of a timeout avoids, that a possibly outdated Offset Time is sent. Instead the latest Offset Time via StbM\_GetOffset is

<span id="page-30-1"></span>**[SWS\_CanTSyn\_00043]** dIf [CanTSyn\\_SetTransmissionMode\(Controller,](#page-53-3) [Mode\)](#page-53-3) is called and parameter Mode equals [CANTSYN\\_TX\\_OFF](#page-51-5), all transmit requests

31 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

**Note:** Refer to chapter [7.4.4](#page-31-0) for the use of the debounceCounter.

[CanTSynGlobalTimeTxCrcSecured](#page-81-1)

(CanTSyn- OFS not CRC UseExtended- secured message

MsgFormat [CRC\\_SUPPORTED](#page-81-3) 0x64 = TRUE) OFS CRC

c*[\(RS\\_TS\\_20033,](#page-13-1) [RS\\_TS\\_20036,](#page-16-2) [RS\\_TS\\_20068\)](#page-18-0)*

monitored for a transmit confirmation timeout.

• send no OFNS message and

c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20036\)](#page-16-2)*

<span id="page-30-0"></span>**7.4.3 Transmission mode**

CAN [CRC\\_NOT\\_SUPPORTED](#page-81-2) 0x34 0x3C

[CAN FD](#page-7-16) [CRC\\_NOT\\_SUPPORTED](#page-81-2) 0x54 Not Available

*[\(RS\\_TS\\_20036\)](#page-16-2)*

[CanTSyn](#page-7-3) shall

due.

retrieved.

OFS / OFNS message shall be of type:

AUTOSAR CP R21-11

OFS not CRC OFNS not CRC secured message secured message

OFS CRC OFNS CRC secured message secured message

secured message

from [CanTSyn](#page-7-3) shall be omitted on this CAN channel.c*[\(RS\\_TS\\_20031,](#page-13-2) [RS\\_TS\\_20035,](#page-14-1)*

<span id="page-31-2"></span>**[SWS\_CanTSyn\_00044]** dIf [CanTSyn\\_SetTransmissionMode\(Controller,](#page-53-3) [Mode\)](#page-53-3) is called and parameter Mode equals [CANTSYN\\_TX\\_ON](#page-51-6), all transmit requests from [CanTSyn](#page-7-3) on this CAN channel shall be able to be transmitted.c*[\(RS\\_TS\\_20031,](#page-13-2)*

The debounce time shall inhibit transmission bursts of a specific CAN PDU. Inhibiting transmission bursts of Timesync messages on a specific CAN bus is not possible if multiple PDUs are used for multiple Time Domains since there is no inter-PDU debounce

<span id="page-31-3"></span>**[SWS\_CanTSyn\_00123]** dIf [CanTSynGlobalTimeDebounceTime](#page-80-0) is greater than 0 for a Time Base, [CanTSyn](#page-7-3) shall always do debouncing for the corresponding Timesync

<span id="page-31-4"></span>**[SWS\_CanTSyn\_00124]** d[CanTSynGlobalTimeDebounceTime](#page-80-0) represents the debounce value of a PDU specific debounceCounter that shall be started after the Timesync PDU has been successfully sent (i.e., [CanTSyn\\_TxConfirmation](#page-55-2) for the

CanTSyn shall decrement the debounceCounter value on each invocation of

<span id="page-31-5"></span>**[SWS\_CanTSyn\_00125]** dA new Timesync PDU shall only be sent if the corresponding

**Note:** Since the decrement of the debounceCounter takes place in the [CanTSyn\\_-](#page-56-8) [MainFunction](#page-56-8) call but the start of the counter takes place when the Timesync PDU has been sent (either in the subsequent [CanTSyn\\_MainFunction](#page-56-8) call or in the transmit confirmation callback function) the effective debounce time will be equal or larger than [CanTSynGlobalTimeDebounceTime](#page-80-0). The extension of the debounce time

In addition to the cyclic Timesync message transmission, an immediate message trans-

Depending on configuration, the CanTSyn module checks on each [CanTSyn\\_Main-](#page-56-8)[Function](#page-56-8) call the necessity for a Timesync message transmission for each Time

32 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

PDUs as described below, otherwise [CanTSyn](#page-7-3) shall not do any debouncing.

corresponding PDU is called with parameter result set to E\_OK).

shall be limited to the value of [CanTSynMainFunctionPeriod](#page-64-0)

debounceCounter has a value equal or less than 0.c*[\(RS\\_TS\\_20031\)](#page-13-2)*

*[RS\\_TS\\_20036\)](#page-16-2)*

*[RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036\)](#page-16-2)*

time configurable within the [CanTSyn](#page-7-3) module.

[CanTSyn\\_MainFunction](#page-56-8)c*[\(RS\\_TS\\_20031\)](#page-13-2)*

<span id="page-31-1"></span>**7.4.5 Immediate Time Synchronization**

Base, where a Master Port belongs to.

mission might be required.

<span id="page-31-0"></span>**7.4.4 Debounce Time**

c*[\(RS\\_TS\\_20031\)](#page-13-2)*

<span id="page-32-1"></span>**[SWS\_CanTSyn\_00117]** dIf [CanTSynImmediateTimeSync](#page-81-4) is set to TRUE for a Time Base, [CanTSyn](#page-7-3) shall check on each [CanTSyn\\_MainFunction](#page-56-8) call by calling StbM\_GetTimeBaseUpdateCounter, if the timeBaseUpdateCounter of the cor-

• no transmission of the corresponding PDU is pending ([CanTSyn\\_TxConfirma-](#page-55-2)

[CanTSyn](#page-7-3) shall trigger an immediate transmission of Time Synchronization messages

**Note:** timeBaseStatus can be obtained by StbM\_GetTimeBaseStatus, StbM\_-

<span id="page-32-3"></span>**[SWS\_CanTSyn\_00119]** dIf [CanTSynImmediateTimeSync](#page-81-4) is set to TRUE, cyclic MsgResumeCounter and [CanTSynCyclicMsgResumeTime](#page-80-1) shall be considered.c

<span id="page-32-4"></span>**[SWS\_CanTSyn\_00120]** d[CanTSynCyclicMsgResumeTime](#page-80-1) represents the timeout value of a cyclicMsgResumeCounter that shall be started after an immediate transmission of a SYNC or an OFS message has been successfully completed (i.e., [CanTSyn\\_TxConfirmation](#page-55-2) for the corresponding PDU is called with parameter re-

cyclicMsgResumeCounter shall be decremented on each invocation of [CanTSyn\\_-](#page-56-8) [MainFunction](#page-56-8), if no Timesync PDU is transmitted asynchronously.c*[\(RS\\_TS\\_20031\)](#page-13-2)*

<span id="page-32-5"></span>**[SWS\_CanTSyn\_00121]** dIf the cyclicMsgResumeCounter has reached a value equal or less than zero, [CanTSyn](#page-7-3) shall resume cyclic Timesync message transmission

<span id="page-32-6"></span>**[SWS\_CanTSyn\_00122]** dIf the cyclicMsgResumeCounter is started [CanTSyn](#page-7-3)

This chapter describes the workflow, how the items of a Time Synchronization message will be calculated (1st step) and how the message will be assembled (2nd step).

33 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

sult set to E\_OK), asynchronously to the cyclic Timesync message transmission.

responding Time Base has changed.c*[\(RS\\_TS\\_20031\)](#page-13-2)*

• [CanTSynImmediateTimeSync](#page-81-4) is set to TRUE and

[tion](#page-55-2) has been called with E\_OK or E\_NOT\_OK),

by sending either a SYNC or OFS message.c*[\(RS\\_TS\\_20031\)](#page-13-2)*

shall stop cyclic Timesync message transmission.c*[\(RS\\_TS\\_20031\)](#page-13-2)*

<span id="page-32-0"></span>**7.4.6 Calculation and Assembling of Time Synchronization Messages**

for the corresponding Time Base.c*[\(RS\\_TS\\_20031\)](#page-13-2)*

BusGetCurrentTime or StbM\_GetCurrentTime.

• the timeBaseUpdateCounter of a Time Base has changed and

• the GLOBAL\_TIME\_BASE bit of the timeBaseStatus is set and

<span id="page-32-2"></span>**[SWS\_CanTSyn\_00118]** dIf

*[\(RS\\_TS\\_20031\)](#page-13-2)*

• the debounceCounter is 0 and

<span id="page-33-0"></span>**7.4.6.1 Global Time Calculation**

• SyncTimeSec

• SyncTimeNSec,

T0SYNC from [StbM](#page-7-8)

message on the bus.

1. On transmission of SYNC message

2. On SYNC message TX confirmation

rentVirtualLocalTime

the requirements below.

TimeSec

step:

Base exactly:

• [OVS](#page-7-18) and

[StbM](#page-7-8)

In addition to the message fields (refer to chapter [7.3\)](#page-21-1)

on the bus for Synchronized Time Domains:

• T0SYNC: Global Time retrieved from [StbM](#page-7-8)

• T0SYNC\_ns: Nanosecond part of T0SYNC

which are actually transmitted on the bus by the Time Master, this chapter defines and uses the following internal variables for calculation of the Global Time to be transmitted

• T0VLT: Virtual Local Time that corresponds to T0SYNC. Retrieved together with

• T1VLT: Egress timestamp of SYNC message relative to Virtual Local Time in

• T1CAN: Egress timestamp of SYNC message as captured by CAN controller HW

• T4: Correction value for T0SYNC, which accounts for the delay between retrieving the time tuple [T0SYNC;T0VLT] from [StbM](#page-7-8) and actually transmitting the SYNC

• TcurrentTime\_CAN: Current local time as read from CAN controller HW when TX con-

Refer to [Figure](#page-6-1) [1.1](#page-6-1) and to sequence diagram [Figure](#page-59-1) [9.2](#page-59-1) for a better understanding of all steps of the Global Time Calculation sequence of the Time Master as specified in

<span id="page-33-1"></span>**[SWS\_CanTSyn\_00045]**{OBSOLETE} dThe transmitter of a Synchronized Time Base (Time Master) shall perform the following steps to distribute the Synchronized Time

(a) Get current Synchronized Time Base's Time Tuple as [T0SYNC;T0VLT] via StbM\_BusGetCurrentTime and write second portion of T0SYNC to Sync

(a) Immediately establish a protection against interruptions and run the next

(b) Retrieve current Virtual Local Time value as T1VLT via StbM\_GetCur-

34 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

firmation interrupt for SYNC message is processed in [CanTSyn](#page-7-3)

(c) The protection against interruptions may be released

T0SYNC\_ns as nanosecond portion of T0SYNC

(a) Write seconds portion of T4 (T4 >= 1s) to [OVS](#page-7-18)

(b) Write nanoseconds portion of T4 to SyncTimeNSec

3. On transmission of FUP message

BusGetCurrentTime and

egress timestamp of the SYNC message.

• if HW timestamping is enabled,

CanIf\_GetEgressTimestamp

GetCurrentVirtualLocalTime would impair precision.

[CanTSyn\\_TxConfirmation](#page-55-2))

c*[\(RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20070\)](#page-19-5)*

TimeSec field of the message data.

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

• else

(d) Calculate T4 for FUP message as T4 = T0SYNC\_ns + (T1VLT - T0VLT) with

<span id="page-34-0"></span>**[SWS\_CanTSyn\_00149]**{DRAFT} dIf for a Synchronized Time Domain a cyclic or im-

1. get current Synchronized Time Base's Time Tuple as [T0SYNC;T0VLT] via StbM\_-

2. call CanIf\_Transmit with the seconds portion of T0SYNC written to Sync-

After a successful transmission of the SYNC message the [CanTSyn](#page-7-3) captures the

<span id="page-34-1"></span>**[SWS\_CanTSyn\_00150]**{DRAFT} dUpon successful SYNC message TX confirmation for a Synchronized Time Domain and if no TX confirmation timeout has occurred (refer to [\[SWS\\_CanTSyn\\_00033\]](#page-28-2)) the Time Master shall within the TX confirmation routine [\(](#page-55-2)

**–** Retrieve T1CAN as egress timestamp from CAN controller HW value via

**–** Retrieve T1VLT as egress timestamp by reading current Virtual Local Time

**Note:** If SW timestamping is used, SW should immediately establish a protection against interruptions in the TX confirmation callback - unless interrupt nesting is disabled (when this is typically done implicitly by the controller). Any delay of StbM\_-

Based on the egress timestamps T1CAN and T1VLT, respectively, [CanTSyn](#page-7-3) can calculate the delay between reading the tuple [T0SYNC;T0VLT] from [StbM](#page-7-8) via StbM\_BusGetCur-

35 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

rentTime and actual transmission of T0SYNC in the SYNC message on the bus.

T4, which accounts for that delay, is calculated in 3 different ways depending on

value via StbM\_GetCurrentVirtualLocalTime

mediate transmission of a SYNC message is requested, the Time Master shall

• whether HW timestamping is enabled or not and

or in the subsequent [CanTSyn\\_MainFunction](#page-56-8) invocation.

as the [CanTSyn](#page-7-3) for Virtual Local Time

• calculate T4 = T0SYNC\_ns + (T1VLT - T0VLT)

<span id="page-35-0"></span>**[SWS\_CanTSyn\_00151]**{DRAFT} d

• HW timestamping is disabled,

<span id="page-35-1"></span>**[SWS\_CanTSyn\_00152]**{DRAFT} d

• HW timestamping is enabled and

• calculate T4 = T0SYNC\_ns + T1VLT - T0VLT,

the [StbM](#page-7-8) for Virtual Local Time T1CAN equals T1VLT.

1. establish a protection against interruptions

2. read TcurrentTime\_CAN via CanIf\_GetCurrentTime,

3. read T1VLT via StbM\_GetCurrentVirtualLocalTime,

[StbM](#page-7-8) for Virtual Local Time,

[\[SWS\\_CanTSyn\\_00150\]](#page-34-1)):

[\[SWS\\_CanTSyn\\_00150\]](#page-34-1))

with T1VLT = T1CAN

c*[\(RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20070\)](#page-19-5)*

<span id="page-35-2"></span>**[SWS\_CanTSyn\_00153]**{DRAFT} d

• HW timestamping is enabled and

[StbM](#page-7-8) for Virtual Local Time,

[\[SWS\\_CanTSyn\\_00150\]](#page-34-1)):

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

If

If

If

• whether the [StbM](#page-7-8) is using for internal time measurement the same time source

This can be done either in the TX confirmation routine ([CanTSyn\\_TxConfirmation](#page-55-2))

[CanTSyn](#page-7-3) shall after successful capture of the egress timestamp (refer to

• [CanTSyn](#page-7-3) is using for internal time measurement the same time source as the

[CanTSyn](#page-7-3) shall after successful capture of the egress timestamp (refer to

**Note:** In case [CanTSyn](#page-7-3) uses for internal time measurement the same time source as

• [CanTSyn](#page-7-3) is using for internal time measurement a different time source as the

[CanTSyn](#page-7-3) shall after successful capture of the egress timestamp (refer to

36 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

4. release the protection against interruptions and

c*[\(RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20070\)](#page-19-5)*

StbM\_GetCurrentVirtualLocalTime.

2. write the following data to the message:

sage is due, the Time Master shall

1. call CanIf\_Transmit and

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

c*[\(RS\\_TS\\_20036\)](#page-16-2)*

*[\(RS\\_TS\\_20035\)](#page-14-1)*

<span id="page-36-0"></span>**7.4.6.2 OVS Calculation**

and hence the Global Time.

5. calculate T4 = T0SYNC\_ns + (T1VLT - T0VLT) - (TcurrentTime\_CAN - T1CAN)

(a) seconds portion of T4 (T4 >= 1s) to the [OVS](#page-7-18) field and

perform the following steps to distribute the Offset Time Base exactly:

• Write seconds portion of the Offset Time to the OfsTimeSec field

• Write nanoseconds portion of the Offset Time to the OfsTimeNSec field

<span id="page-36-1"></span>**[SWS\_CanTSyn\_00047]** d[OVS](#page-7-18) shall be set within FUP messages if the transmitter detects a nanosecond overflow greater than the defined range of StbM\_TimeStamp-Type.nanoseconds (refer to [\[SWS\\_CanTSyn\\_00154\]](#page-36-2)). The leftover part of seconds which does not fit into StbM\_TimeStampType.nanoseconds shall be written to [OVS](#page-7-18).c

37 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

• Retrieve current Offset Time via StbM\_GetOffset

**Note:** OFS and OFNS messages are not time stamped.

(b) nanoseconds portion of T4 to the SyncTimeNSec field

**Note:** In the above sequence protection against interruptions is important, because any interruption of the sequence of step 2 and step 3 would worsen the precision of T4

**Note:** The term TcurrentTime\_CAN - T1CAN compensates the interrupt delay from egress timestamping in HW until T1VLT can be sampled in [CanTSyn\\_TxConfirmation](#page-55-2) via

<span id="page-36-2"></span>**[SWS\_CanTSyn\_00154]**{DRAFT} dIf for a Synchronized Time Domain a FUP mes-

<span id="page-36-3"></span>**[SWS\_CanTSyn\_00046]** dThe transmitter of an Offset Time Base (Time Master) shall

<span id="page-37-8"></span>**[SWS\_CanTSyn\_00030]** dThe [SGW](#page-7-17) value (Time Gateway synchronization status) shall be retrieved from the Time Base synchronization status. If the SYNC\_TO\_GATEWAY bit within timeBaseStatus is not set the [SGW](#page-7-17) value shall be SyncToGTM. Otherwise the

<span id="page-37-3"></span>**[SWS\_CanTSyn\_00048]** dA Sequence Counter ([SC](#page-7-14)) of 4 bit is representing numbers from 0 to 15 per Time Domain. The Sequence Counter shall be independent between SYNC and OFS messages and shall be incremented by 1 continuously on every transmission request of a SYNC or OFS message. It shall wrap around at 15 to 0 again.c

<span id="page-37-4"></span>**[SWS\_CanTSyn\_00049]** dThe Sequence Counter ([SC](#page-7-14)) value for a FUP message shall be set to the [SC](#page-7-14) value of the corresponding SYNC message. The [SC](#page-7-14) value for an OFNS message shall be set to the [SC](#page-7-14) value of the corresponding OFS message.c

<span id="page-37-5"></span>**[SWS\_CanTSyn\_00050]** dThe function Crc\_CalculateCRC8H2F as defined in [\[6\]](#page-8-4)

<span id="page-37-6"></span>**[SWS\_CanTSyn\_00054]** dThe DataID shall be calculated as DataID = DataIDList [SC], where DataIDList is given by configuration for each message type (refer to configuration containers [CanTSynGlobalTimeSyncDataIDList](#page-70-1), [CanTSynGlob](#page-73-0)[alTimeFupDataIDList](#page-73-0), [CanTSynGlobalTimeOfsDataIDList](#page-75-1) and [CanTSyn-](#page-77-1)[GlobalTimeOfnsDataIDList](#page-77-1)).c*[\(RS\\_TS\\_20033,](#page-13-1) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036\)](#page-16-2)*

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

<span id="page-37-7"></span>**[SWS\_CanTSyn\_00055]** dIf [CanTSynUseExtendedMsgFormat](#page-68-0) is FALSE, the [CRC](#page-7-7) shall be calculated over Time Synchronization message Byte 2 to Byte 7 and DataID, where Byte 2 is applied first, followed by the other bytes in ascending order, and Data

If [CanTSynUseExtendedMsgFormat](#page-68-0) is TRUE, the [CRC](#page-7-7) shall be calculated over Time Synchronization message Byte 2 to Byte 15 and DataID for Extended Timesync message formats, where Byte 2 is applied first, followed by the other bytes in ascending

38 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

[SGW](#page-7-17) value shall be set to SyncToSubDomain.c*[\(RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036\)](#page-16-2)*

<span id="page-37-0"></span>**7.4.6.3 SGW Calculation**

<span id="page-37-2"></span>**7.4.6.5 CRC Calculation**

ID last.

order, and DataID last.

<span id="page-37-1"></span>**7.4.6.4 Sequence Counter Calculation**

*[\(RS\\_TS\\_20033,](#page-13-1) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036\)](#page-16-2)*

*[\(RS\\_TS\\_20033,](#page-13-1) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036\)](#page-16-2)*

shall be used to calculate the [CRC](#page-7-7) if configured. c*[\(RS\\_TS\\_20033,](#page-13-1) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036\)](#page-16-2)*

of data elements of Time Synchronization messages.

c*[\(RS\\_TS\\_20033,](#page-13-1) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036,](#page-16-2) [RS\\_TS\\_20068\)](#page-18-0)*

<span id="page-38-3"></span>**[SWS\_CanTSyn\_00056]** dFor each transmission of a Time Synchronization message

A Time Slave is an entity, which is the recipient for a certain Time Base within a certain

<span id="page-38-4"></span>**[SWS\_CanTSyn\_00057]** dThe [CanTSyn](#page-7-3) shall only accept a SYNC message with Type equal to 0x20 and a correct CRC value if [CanTSynRxCrcValidated](#page-87-0) is config-

<span id="page-38-8"></span>**[SWS\_CanTSyn\_00058]** dThe [CanTSyn](#page-7-3) shall only accept a SYNC message with Type equal to 0x10 if [CanTSynRxCrcValidated](#page-87-0) is configured to [CRC\\_NOT\\_VAL-](#page-88-1)

<span id="page-38-9"></span>**[SWS\_CanTSyn\_00059]** dThe [CanTSyn](#page-7-3) shall only accept a SYNC message with Type equal to 0x10 or 0x20 if [CanTSynRxCrcValidated](#page-87-0) is configured to [CRC\\_-](#page-87-1)

<span id="page-38-7"></span>**[SWS\_CanTSyn\_00109]** dThe [CanTSyn](#page-7-3) shall only accept a SYNC message with Type equal to 0x10 or a SYNC message with Type equal to 0x20 and a correct

<span id="page-38-5"></span>**[SWS\_CanTSyn\_00060]** dThe [CanTSyn](#page-7-3) shall only accept a FUP message with an identical Sequence Counter to the value of the corresponding SYNC message and Type equal to 0x28 and a correct [CRC](#page-7-7) value if [CanTSynRxCrcValidated](#page-87-0) is config-

<span id="page-38-6"></span>**[SWS\_CanTSyn\_00061]** dThe [CanTSyn](#page-7-3) shall only accept a FUP message with an identical Sequence Counter to the value of the corresponding SYNC message and

39 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

[CRC](#page-7-7) value if [CanTSynRxCrcValidated](#page-87-0) is configured to [CRC\\_OPTIONAL](#page-88-2).

segment of a communication network, being a consumer for this Time Base.

4. Copy all data to the appropriate position within the related message

the [CanTSyn](#page-7-3) module shall assemble the message as follows:

2. Calculate [SGW](#page-7-17) (FUP, OFNS and Extended OFS)

5. Calculate [CRC](#page-7-7) (configuration dependent)

c*[\(RS\\_TS\\_20033,](#page-13-1) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036\)](#page-16-2)*

<span id="page-38-2"></span>**7.5.1 SYNC and FUP message processing**

ured to [CRC\\_VALIDATED](#page-88-0).c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035\)](#page-14-1)*

ured to [CRC\\_VALIDATED](#page-88-0).c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035\)](#page-14-1)*

<span id="page-38-0"></span>**7.4.6.6 Message Assembling**

1. Calculate [OVS](#page-7-18) (FUP only)

<span id="page-38-1"></span>**7.5 Acting as Time Slave**

[IDATED](#page-88-1).c*[\(RS\\_TS\\_20035\)](#page-14-1)*

[IGNORED](#page-87-1).c*[\(RS\\_TS\\_20035\)](#page-14-1)*

c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035\)](#page-14-1)*

3. Calculate [SC](#page-7-14)

Type equal to 0x18 if [CanTSynRxCrcValidated](#page-87-0) is configured to [CRC\\_NOT\\_VALI-](#page-88-1)

<span id="page-39-2"></span>**[SWS\_CanTSyn\_00062]** dThe [CanTSyn](#page-7-3) shall only accept a FUP message with an identical Sequence Counter to the value of the corresponding SYNC message and Type equal to 0x18 or 0x28 if [CanTSynRxCrcValidated](#page-87-0) is configured to [CRC\\_-](#page-87-1)

<span id="page-39-5"></span>**[SWS\_CanTSyn\_00110]** dThe [CanTSyn](#page-7-3) shall only accept a FUP message with an identical Sequence Counter to the value of the corresponding SYNC message and Type equal to 0x18 or a FUP message with an identical sequence counter to the value of the corresponding SYNC message and Type equal to 0x28 and a correct

<span id="page-39-3"></span>**[SWS\_CanTSyn\_00063]** dFor each configured Time Slave (refer to [CanTSynGlob](#page-85-1)[alTimeSlave](#page-85-1)) the [CanTSyn](#page-7-3) module shall observe the reception timeout [CanTSyn-](#page-86-0)[GlobalTimeFollowUpTimeout](#page-86-0) between the SYNC and its FUP message. If the reception timeout occurs the sequence shall be reset (i.e., waiting for a new SYNC

**Note:** The general timeout monitoring for the Time Base update is located in the [StbM](#page-7-8)

<span id="page-39-1"></span>**[SWS\_CanTSyn\_00064]** dFor a valid pair of SYNC and FUP messages with successfully validated set of values SyncTimeSec, [OVS](#page-7-18) and SyncTimeNSec a new Synclocal Time Tuple [TLSync;T3VLT] (refer to [\[5\]](#page-7-13)), consisting of the Global Time value and the associated value of the Virtual Local Time, shall be calculated (refer to [\[SWS\\_CanTSyn\\_00146\]](#page-43-0), [\[SWS\\_CanTSyn\\_00147\]](#page-43-1), [\[SWS\\_CanTSyn\\_00148\]](#page-44-2)) and forwarded to the [StbM](#page-7-8) module via StbM\_BusSetGlobalTime.c*[\(RS\\_TS\\_20032,](#page-13-0) [RS\\_-](#page-14-0)*

**Note:** For the detailed sequence of actions to derive a new Synclocal Time Tuple refer

<span id="page-39-4"></span>**[SWS\_CanTSyn\_00065]** dThe [CanTSyn](#page-7-3) shall only accept an OFS message with Type equal to 0x44 or 0x64 and a correct [CRC](#page-7-7) value if [CanTSynRxCrcValidated](#page-87-0) is con-

<span id="page-39-6"></span>**[SWS\_CanTSyn\_00066]** dThe [CanTSyn](#page-7-3) shall only accept an OFS message with Type equal to 0x34 or 0x54 if [CanTSynRxCrcValidated](#page-87-0) is configured to [CRC\\_NOT\\_-](#page-88-1)

<span id="page-39-7"></span>**[SWS\_CanTSyn\_00067]** dThe [CanTSyn](#page-7-3) shall only accept an OFS message with Type equal to 0x34, 0x44, 0x54 or 0x64 if [CanTSynRxCrcValidated](#page-87-0) is configured to

40 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

[CRC](#page-7-7) value if [CanTSynRxCrcValidated](#page-87-0) is configured to [CRC\\_OPTIONAL](#page-88-2).

[DATED](#page-88-1).c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035\)](#page-14-1)*

[IGNORED](#page-87-1).c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035\)](#page-14-1)*

message).c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035\)](#page-14-1)*

<span id="page-39-0"></span>**7.5.2 OFS and OFNS message processing**

[VALIDATED](#page-88-1).c*[\(RS\\_TS\\_20036\)](#page-16-2)*

[CRC\\_IGNORED](#page-87-1).c*[\(RS\\_TS\\_20036\)](#page-16-2)*

figured to [CRC\\_VALIDATED](#page-88-0).c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20036\)](#page-16-2)*

c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035\)](#page-14-1)*

and not in the Timesync modules.

*[TS\\_20034\)](#page-14-0)*

to [Figure](#page-61-1) [9.4](#page-61-1)

<span id="page-40-3"></span>**[SWS\_CanTSyn\_00113]** dThe [CanTSyn](#page-7-3)n shall only accept an OFS message with Type equal to 0x34 or 0x54 or an OFS message with Type equal to 0x44 or 0x64 and a correct [CRC](#page-7-7) value if [CanTSynRxCrcValidated](#page-87-0) is configured to [CRC\\_OPTIONAL](#page-88-2).c

<span id="page-40-1"></span>**[SWS\_CanTSyn\_00068]** dThe [CanTSyn](#page-7-3) shall only accept an OFNS message with an identical Sequence Counter to the value of the corresponding OFS message and Type equal to 0x4C and a correct [CRC](#page-7-7) value if [CanTSynRxCrcValidated](#page-87-0) is configured to

<span id="page-40-5"></span>**[SWS\_CanTSyn\_00069]** dThe [CanTSyn](#page-7-3) shall only accept an OFNS message with an identical Sequence Counter to the value of the corresponding OFS message and Type equal to 0x3C if [CanTSynRxCrcValidated](#page-87-0) is configured to [CRC\\_VALIDATED](#page-88-0).c

<span id="page-40-6"></span>**[SWS\_CanTSyn\_00070]** dThe [CanTSyn](#page-7-3) shall only accept an OFNS message with an identical Sequence Counter to the value of the corresponding OFS message and Type equal to 0x3C or 0x4C if [CanTSynRxCrcValidated](#page-87-0) is configured to [CRC\\_IGNORED](#page-87-1).c

<span id="page-40-4"></span>**[SWS\_CanTSyn\_00114]** dThe [CanTSyn](#page-7-3) shall only accept an OFNS message with an identical Sequence Counter to the value of the corresponding OFS message and Type equal to 0x3C or an OFNS message with an identical Sequence Counter to the value of the corresponding OFS message and Type equal to 0x4C and a correct [CRC](#page-7-7) value

<span id="page-40-2"></span>**[SWS\_CanTSyn\_00071]** dIf [CanTSynUseExtendedMsgFormat](#page-68-0) is FALSE, the [CanTSyn](#page-7-3) shall observe for each configured Time Slave ([CanTSynGlobal-](#page-85-1)[TimeSlave](#page-85-1)) the reception timeout [CanTSynGlobalTimeFollowUpTimeout](#page-86-0) between the OFS and its OFNS message. If the reception timeout occurs the sequence shall be reset (i.e. waiting for a new OFS message).c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20036,](#page-16-2)*

**Note:** The general timeout monitoring for the Time Base update is located in the [StbM](#page-7-8)

<span id="page-40-0"></span>**[SWS\_CanTSyn\_00072]** dFor a valid pair of OFS and OFNS messages and if [CanTSynUseExtendedMsgFormat](#page-68-0) is FALSE, the [CanTSyn](#page-7-3) shall calculate a new Time Tuple, consisting of the Offset Time value and the associated value of the Virtual Local Time, (according to [\[SWS\\_CanTSyn\\_00074\]](#page-44-3)) and forward it to the [StbM](#page-7-8)

If [CanTSynUseExtendedMsgFormat](#page-68-0) is TRUE, the [CanTSyn](#page-7-3) shall calculate a new Time Tuple, consisting of the Offset Time value and the associated value of the Virtual Local Time, (according to [\[SWS\\_CanTSyn\\_00074\]](#page-44-3)) after receiving a valid OFS mes-

41 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

sage and forward it to the [StbM](#page-7-8) module via StbM\_BusSetGlobalTime.

if [CanTSynRxCrcValidated](#page-87-0) is configured to [CRC\\_OPTIONAL](#page-88-2).

*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20036\)](#page-16-2)*

c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20036\)](#page-16-2)*

and not in the Timesync modules.

module via StbM\_BusSetGlobalTime.

c*[\(RS\\_TS\\_20032,](#page-13-0) [RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20068\)](#page-18-0)*

*[\(RS\\_TS\\_20036\)](#page-16-2)*

*[\(RS\\_TS\\_20036\)](#page-16-2)*

*[RS\\_TS\\_20068\)](#page-18-0)*

[CRC\\_VALIDATED](#page-88-0).c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20036\)](#page-16-2)*

<span id="page-41-2"></span>**[SWS\_CanTSyn\_00116]** dOn an invocation of StbM\_BusSetGlobalTime the parameter pathDelay of the measureDataPtr structure shall be set to 0.c*[\(RS\\_TS\\_-](#page-14-0)*

This chapter describes the workflow, how the items of a Time Synchronization message will be validated (1st step) and how the message will be disassembled (2nd step).

which are actually received from the bus by the Time Master, this chapter defines and uses the following internal variables for calculation of the Global Time to be transmitted

• T0: Global Time (seconds portion) received from Time Master in SYNC message

• T2VLT: Ingress timestamp of SYNC message relative to Virtual Local Time in

• T2CAN: Ingress timestamp of SYNC message as captured by CAN controller HW.

• T3VLT: Current time relative to Virtual Local Time when FUP message is pro-

• T3CAN: Current time read from CAN controller HW when FUP message is pro-

• T4: Correction value for T0 as received from the Time Master. It is calculated

Refer to [Figure](#page-6-1) [1.1](#page-6-1) and to sequence diagram [Figure](#page-61-1) [9.4](#page-61-1) for a better understanding of all steps of the Global Time Calculation sequence of the Time Slave as specified in the

<span id="page-41-3"></span>**[SWS\_CanTSyn\_00073]**{OBSOLETE} dThe receiver of a Synchronized Time Base shall perform the following steps to retrieve the Synchronized Time Base exactly:

1. On SYNC message RX indication, which delivers Synchronized Time Base part

42 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

from values of [OVS](#page-7-18) and SyncTimeNSec field in the FUP message.

• TLSync: Local Instance of Global Time calculated by Time Slave

<span id="page-41-0"></span>**7.5.3 Validation and Disassembling of Time Synchronization Messages**

In addition to the message fields (refer to chapter [section](#page-21-1) [7.3\)](#page-21-1)

*[20034\)](#page-14-0)*

<span id="page-41-1"></span>**7.5.3.1 Global Time Calculation**

on the bus for Synchronized Time Domains:

• SyncTimeSec

• SyncTimeNSec,

• [OVS](#page-7-18) and

[StbM](#page-7-8)

cessed

cessed

requirements below.

T0:

(a) Immediately establish a protection against interruptions and run the next

(b) Retrieve the current Virtual Local Time value as T2VLT via StbM\_GetCur-

2. On FUP message reception (either in RX indication or in the subsequent Main Function invocation), which delivers Synchronized Time Base part T4 = ([OVS](#page-7-18) + SyncTimeNSec), retrieve current Virtual Local Time value as T5VLT via StbM\_-

3. Calculate the Time Tuple [T5;T5VLT] to update the Time Slave's Local Time Base:

<span id="page-42-0"></span>**[SWS\_CanTSyn\_00144]**{DRAFT} dUpon SYNC message RX indication for a Synchronized Time Domain, the Time Slave shall within the RX indication routine [\(](#page-53-7)

Time value via StbM\_GetCurrentVirtualLocalTime

**Note:** If SW timestamping is used, SW should immediately establish a protection against interruptions in the RX indication callback until T2VLT is retrieved (if called in context of the RX interrupt with interrupt nesting disabled, interrupt protection is typically implicitly ensured by the controller). Immediately protecting against interruptions means that there shall be no frame checks before. Once the interrupts are locked, it is ok to check whether the received message is a SYNC message for which a snapshot of the Virtual Local Time shall be taken, but no other frame checks (e.g., CRC validation, SC validation, etc.) shall be done before taking T2VLT. Once T2VLT has been sampled it is ok to remove the protection against interruptions and to make the necessary validations. This means that T2VLT will be taken even if the succeeding validations fail and

<span id="page-42-1"></span>**[SWS\_CanTSyn\_00145]**{DRAFT} dUpon reception of a FUP message, [CanTSyn](#page-7-3)

43 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

**–** Retrieve T2CAN as ingress timestamp from CAN controller HW value via

**–** Retrieve T2VLT as ingress timestamp by reading current Virtual Local

step directly afterwards:

rentVirtualLocalTime

GetCurrentVirtualLocalTime

T5 = T0 + T4 + (T5VLT - T2VLT).

1. • If HW timestamping is enabled,

2. Retrieve T0 from the SYNC message data

CanIf\_GetIngressTimestamp

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

[CanTSyn\\_RxIndication](#page-53-7))

• else

c*[\(RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20070\)](#page-19-5)*

thus making the snapshot superfluous.

1. retrieve the following data from the FUP message

shall

(c) The protection against interruptions may be released

• the [OVS](#page-7-18) field and

• the SyncTimeNSec field

2. calculate T4 = [OVS](#page-7-18) + SyncTimeNSec

TLSync is calculated in 3 different ways depending on

the [CanTSyn](#page-7-3) for Virtual Local Time

<span id="page-43-0"></span>**[SWS\_CanTSyn\_00146]**{DRAFT} dIf

• HW timestamping is disabled,

Time from [StbM](#page-7-8) as T3VLT and

<span id="page-43-1"></span>**[SWS\_CanTSyn\_00147]**{DRAFT} dIf

• HW timestamping is enabled and

[StbM](#page-7-8) for Virtual Local Time,

Time as T3CAN,

2. set T2VLT = T2CAN,

3. set T3VLT = T3CAN and

c*[\(RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20070\)](#page-19-5)*

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

2. calculate TLSync = (T0 + T4) + (T3VLT - T2VLT)

4. calculate TLSync = (T0 + T4) + (T3VLT - T2VLT)

HW, T3VLT and T2VLT equal T3CAN and T2CAN, respectively.

• whether HW timestamping is enabled or not and

or in the subsequent [CanTSyn\\_MainFunction](#page-56-8) invocation.

in the RX indication routine ([CanTSyn\\_RxIndication](#page-53-7)).c*[\(RS\\_TS\\_20035\)](#page-14-1)*

the value for the local instance of the Global Time for the Time Slave, TLSync.

Based on the ingress timestamp T2VLT (or T2CAN respectively), [CanTSyn](#page-7-3) can determine

• whether [StbM](#page-7-8) is using for internal time measurement the same time source as

This can be done either in the TX confirmation routine ([CanTSyn\\_TxConfirmation](#page-55-2))

[CanTSyn](#page-7-3) shall after successful capture of T4 (refer to [\[SWS\\_CanTSyn\\_00145\]](#page-42-1)):

1. capture the current Virtual Local Time via StbM\_GetCurrentVirtualLocal-

• [CanTSyn](#page-7-3) is using for internal time measurement the same time source as the

1. retrieve current time from CAN controller HW value via CanIf\_GetCurrent-

**Note:** In case [CanTSyn](#page-7-3) uses for internal time measurement the same time source as the [StbM](#page-7-8) for Virtual Local Time, i.e., Virtual Local Time is read from CAN controller

44 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

[CanTSyn](#page-7-3) shall after successful capture of T4 (refer to [\[SWS\\_CanTSyn\\_00145\]](#page-42-1)):

• [CanTSyn](#page-7-3) is using for internal time measurement a different time source as the

2. retrieve current time from CAN controller HW value via CanIf\_GetCurrent-

3. capture the current Virtual Local Time via StbM\_GetCurrentVirtualLocal-

**Note:** In the above sequence protection against interruptions is important, because any interruption of the sequence of step 2 and step 3 would worsen the precision of

<span id="page-44-3"></span>**[SWS\_CanTSyn\_00074]** dThe receiver of an Offset Time Base shall perform the fol-

3. Retrieve current Virtual Local Time value via StbM\_GetCurrentVirtualLo-

<span id="page-44-1"></span>**[SWS\_CanTSyn\_00075]** d[OVS](#page-7-18) (FUP only) shall be considered on the receiver side to retrieve the second portion of the received Synchronized Time Base.c*[\(RS\\_TS\\_20035\)](#page-14-1)*

45 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

local instance of the Global Time, which depends on time tuple [TLSync;T3VLT].

1. Get seconds portion of the Offset Time out of OfsTimeSec

**Note:** OFS and OFNS messages are not time stamped.

2. Get nanoseconds portion of the Offset Time out of OfsTimeNSec

[CanTSyn](#page-7-3) shall after successful capture of T4 (refer to [\[SWS\\_CanTSyn\\_00145\]](#page-42-1)):

<span id="page-44-2"></span>**[SWS\_CanTSyn\_00148]**{DRAFT} dIf

• HW timestamping is enabled and

1. establish a protection against interruptions

4. release the protection against interruptions

6. calculate TLSync = (T0 + T4) + (T3CAN - T2CAN)

5. calculate T2VLT = T3VLT - (T3CAN - T2CAN),

[StbM](#page-7-8) for Virtual Local Time,

Time from [StbM](#page-7-8) as T3VLT

c*[\(RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20070\)](#page-19-5)*

calTime

<span id="page-44-0"></span>**7.5.3.2 OVS Consideration**

c*[\(RS\\_TS\\_20036\)](#page-16-2)*

lowing steps to assemble the Offset Time:

Time as T3CAN,

<span id="page-45-2"></span>**[SWS\_CanTSyn\_00133]** dIf the [SGW](#page-7-17) value (FUP, OFNS and Extended OFS) is set to SyncToSubDomain, the SYNC\_TO\_GATEWAY bit within timeBaseStatus shall be set to TRUE. Otherwise, it shall be set to FALSE.c*[\(RS\\_TS\\_20032,](#page-13-0) [RS\\_TS\\_20034\)](#page-14-0)*

<span id="page-45-3"></span>**[SWS\_CanTSyn\_00076]** dThe Sequence Counter of each SYNC message must match to the Sequence Counter of the next incoming FUP message of the same Time Domain. Otherwise, the contents of the already received SYNC message shall be dis-

<span id="page-45-4"></span>**[SWS\_CanTSyn\_00077]** dIf [CanTSynUseExtendedMsgFormat](#page-68-0) is FALSE, the Sequence Counter of each OFS message must match to the Sequence Counter of the next incoming OFNS message of the same Time Domain. If the [SC](#page-7-14)s do not match, the received OFNS message shall be ignored and the contents of the already received OFS message shall be discarded.c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20036,](#page-16-2) [RS\\_TS\\_20068\)](#page-18-0)*

<span id="page-45-5"></span>**[SWS\_CanTSyn\_00078]** dThe Sequence Counter Jump Width between two consecutive SYNC or two consecutive OFS messages of the same Time Domain shall be greater than 0 and smaller than or equal to [CanTSynGlobalTimeSequenceCoun](#page-87-2)[terJumpWidth](#page-87-2). Otherwise, a Time Slave shall ignore the respective SYNC / OFS

If the [CanTSynGlobalTimeSequenceCounterJumpWidth](#page-87-2) value is set to 0, the Time Slave shall not do Sequence Counter Jump Width checks.c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_-](#page-14-1)*

<span id="page-45-6"></span>**[SWS\_CanTSyn\_00079]** dUpon reception of a SYNC (or OFS) message a Time Slave shall check the Sequence Counter of the received message per Time Domain against the configured value of [CanTSynGlobalTimeSequenceCounterJumpWidth](#page-87-2) (ac-

• after a Time Base update timeout has been detected (TIMEOUT bit set in Time

**Note:** There are scenarios when it makes sense to skip the check of the Sequence Counter Jump Width, e.g. at startup (Time Slaves start asynchronously to the Time Master) or after a message timeout to allow for Sequence Counter (re- )synchronization. In case of a timeout the error has been detected already by the timeout monitoring, there is no benefit in generating a subsequent error by the jump

46 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

cording to [\[SWS\\_CanTSyn\\_00078\]](#page-45-5)), unless it is the first message

Base synchronization status timeBaseStatus).

c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036\)](#page-16-2)*

<span id="page-45-0"></span>**7.5.3.3 SGW Calculation**

<span id="page-45-1"></span>**7.5.3.4 Sequence Counter Validation**

c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035\)](#page-14-1)*

message.

*[TS\\_20035,](#page-14-1) [RS\\_TS\\_20036\)](#page-16-2)*

• at Startup or

width check.

carded and the received FUP message shall be ignored.

**Note:** According to [\[SWS\\_CanTSyn\\_00078\]](#page-45-5) the Sequence Counter validation will still discard messages with a Sequence Counter Jump Width being zero (i.e., stuck Se-

<span id="page-46-5"></span>**[SWS\_CanTSyn\_00143]** dWhile a Time Base Timeout is present (TIMEOUT bit is set in Time Base synchronization status timeBaseStatus), [CanTSyn](#page-7-3) shall discard SYNC/FUP (or OFS/OFNS) messages until it has successfully validated (refer to [\[SWS\\_CanTSyn\\_00078\]](#page-45-5)) n consecutive SYNC/FUP (or OFS/OFNS) message pairs (n is given by the parameter [CanTSynGlobalTimeSequenceCounterHysteresis](#page-87-3)).c

**Note:** [\[SWS\\_CanTSyn\\_00143\]](#page-46-5) improves robustness against a scenario with a buggy master implementation or injection of invalid master messages (sequence counter increments greater than [CanTSynGlobalTimeSequenceCounterJumpWidth](#page-87-2). In such a scenario any valid message pair would cause the Time Slave to leave the Timeout state (refer to [\[SWS\\_CanTSyn\\_00079\]](#page-45-6)) although the sequence counter is not

<span id="page-46-2"></span>**[SWS\_CanTSyn\_00080]** dThe function Crc\_CalculateCRC8H2F as defined in [\[6\]](#page-8-4)

<span id="page-46-3"></span>**[SWS\_CanTSyn\_00084]** dThe DataID shall be calculated as DataID = Data IDList[[SC](#page-7-14)], where DataIDList is given by configuration for each message Type.c

**Note:** A specific DataID out of a predefined DataIDList ensures the identification

<span id="page-46-4"></span>**[SWS\_CanTSyn\_00085]** dIf [CanTSynUseExtendedMsgFormat](#page-68-0) is FALSE, the [CRC](#page-7-7) shall be calculated over Time Synchronization message Byte 2 to Byte 7 and DataID, where Byte 2 is applied first, followed by the other Bytes in ascending order, and Data

If [CanTSynUseExtendedMsgFormat](#page-68-0) is TRUE, the [CRC](#page-7-7) shall be calculated over Time Synchronization message Byte 2 to Byte 15 and DataID for Extended Timesync message formats, where Byte 2 is applied first, followed by the other bytes in ascending

<span id="page-46-6"></span>**[SWS\_CanTSyn\_00086]** dFor each received Time Synchronization message the

47 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

[CanTSyn](#page-7-3) shall validate the message as follows (all conditions must match):

c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036,](#page-16-2) [RS\\_TS\\_20068\)](#page-18-0)*

quence Counter) during Time Base update timeout.

incremented correctly. An additional hysteresis avoids this.

shall be used to validate the [CRC](#page-7-7) if configured. c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036\)](#page-16-2)*

of data elements of time synchronization messages.

*[\(RS\\_TS\\_20034\)](#page-14-0)*

<span id="page-46-0"></span>**7.5.3.5 CRC Validation**

*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035\)](#page-14-1)*

ID last.

order, and DataID last.

<span id="page-46-1"></span>**7.5.3.6 Message Disassembling**

1. Type matches depending on the [CanTSynRxCrcValidated](#page-87-0) parameter

3. D matches to the defined Time Domain range for each Type

[\[SWS\\_CanTSyn\\_00079\]](#page-45-6))

parameter

c*[\(RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036\)](#page-16-2)*

<span id="page-47-0"></span>**7.6 Time Recording**

c*[\(RS\\_TS\\_20034\)](#page-14-0)*

c*[\(RS\\_TS\\_00034\)](#page-12-0)*

If

If

<span id="page-47-2"></span>**7.6.2 Time Validation**

<span id="page-47-4"></span>**[SWS\_CanTSyn\_00138]** d

<span id="page-47-5"></span>**[SWS\_CanTSyn\_00139]** d

[CanTSynGlobalTimeDomainId](#page-67-0))

<span id="page-47-1"></span>**7.6.1 Global Time Precision Measurement**

of StbM\_TimeStampType.nanoseconds.

2. [SC](#page-7-14) value is within the accepted range (refer to [\[SWS\\_CanTSyn\\_00078\]](#page-45-5) and

4. D matches to one of the configured Time Domains (given by parameter

5. SyncTimeNSec (FUP / OFNS / Extended OFS only) matches the defined range

6. [CRC](#page-7-7) (including DataID) matches depending on the [CanTSynRxCrcValidated](#page-87-0)

<span id="page-47-6"></span>**[SWS\_CanTSyn\_00087]** dFor each received Time Synchronization message the [CanTSyn](#page-7-3) shall disassemble the message after successful validation (refer to

<span id="page-47-7"></span>**[SWS\_CanTSyn\_00115]** dOn an invocation of StbM\_BusSetGlobalTime the pa-

<span id="page-47-3"></span>**[SWS\_CanTSyn\_00137]** dThe [CanTSyn](#page-7-3) shall support Time Validation, if [CanTSyn-](#page-65-0)

48 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

• [CanTSynEnableTimeValidation](#page-67-1) for the Time Domain is enabled

[CanTSyn](#page-7-3) shall do time recording for Time Validation for that Time Domain

[\[SWS\\_CanTSyn\\_00086\]](#page-46-6)).c*[\(RS\\_TS\\_20034,](#page-14-0) [RS\\_TS\\_20035,](#page-14-1) [RS\\_TS\\_20036\)](#page-16-2)*

rameter pathDelay of the measureDataPtr structure shall be set to 0.

[TimeValidationSupport](#page-65-0) set to TRUE.c*[\(RS\\_TS\\_00034\)](#page-12-0)*

• [CanTSynTimeValidationSupport](#page-65-0) is enabled and

• time recording for Time Validation is enabled for a Time Domain (refer to

[CanTSyn](#page-7-3) shall call StbM\_CanSetSlaveTimingData upon successful reception of a

StbM\_CanSetSlaveTimingData shall be called after StbM\_BusSetGlobalTime.

**Note:** StbM\_BusSetGlobalTime shall be called first, because it updates the Synclocal Time Tuple (refer to [\[5\]](#page-7-13)), which is required by StbM\_CanSetSlaveTimingData.

<span id="page-48-0"></span>**[SWS\_CanTSyn\_00140]** dUpon invocation of StbM\_CanSetSlaveTimingData

• the segment id of the physical channel on which the SYNC message has been received (refer to parameter [CanTSynGlobalTimeNetworkSegmentId](#page-67-2))

• T2VLT as syncIngressTimestamp for the SYNC message (refer to step 1 in [\[SWS\\_CanTSyn\\_00144\]](#page-42-0), [\[SWS\\_CanTSyn\\_00147\]](#page-43-1) and

• T0 + T4 as preciseOriginTimestamp received from the Time Master (refer

**Note:** The [CanTSyn](#page-7-3) passes 0 to avoid undefined values. The structure members referenceLocalTimestamp and referenceGlobalTimestamp will be set by the [StbM](#page-7-8) via StbM\_CanSetSlaveTimingData internally (refer to [SWS\_StbM\_00471]

• time recording for Time Validation is enabled for a Time Domain (refer to

49 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

[\[SWS\\_CanTSyn\\_00115\]](#page-47-7) and [\[SWS\\_CanTSyn\\_00115\]](#page-47-7)) and

• [CanTSyn](#page-7-3) is configured as Time Master for that Time Domain

• the sequence counter value from the transmitter (Time Master),

to [\[SWS\\_CanTSyn\\_00144\]](#page-42-0) and [\[SWS\\_CanTSyn\\_00145\]](#page-42-1))

• measureDataPtr→referenceLocalTimestamp and

• measureDataPtr→referenceGlobalTimestamp

to the function by the parameter measureDataPtr.

[\[SWS\\_CanTSyn\\_00115\]](#page-47-7) and [\[SWS\\_CanTSyn\\_00116\]](#page-41-2)) and

• [CanTSyn](#page-7-3) is configured as Time Slave for that Time Domain,

FUP message.

c*[\(RS\\_TS\\_00034\)](#page-12-0)*

Struct members

in [\[5\]](#page-7-13)).

If

shall be passed as 0. c*[\(RS\\_TS\\_00034\)](#page-12-0)*

<span id="page-48-1"></span>**[SWS\_CanTSyn\_00141]** d

[CanTSyn](#page-7-3) shall pass following values

[\[SWS\\_CanTSyn\\_00148\]](#page-44-2)),

[CanTSyn](#page-7-3) shall call StbM\_CanSetMasterValidationData upon successful trans-

<span id="page-49-2"></span>**[SWS\_CanTSyn\_00142]** dUpon invocation of StbM\_CanSetMasterValidation-

• the segment id of the physical channel on which the SYNC message has been

• T1VLT as the syncEgressTimestamp of SYNC message (refer to [\[SWS\\_CanTSyn\\_00149\]](#page-34-0), [\[SWS\\_CanTSyn\\_00152\]](#page-35-1) and

• T0SYNC + (T1VLT - T0VLT) as precise preciseOriginTimestamp (refer to [\[SWS\\_CanTSyn\\_00149\]](#page-34-0), [\[SWS\\_CanTSyn\\_00151\]](#page-35-0), [\[SWS\\_CanTSyn\\_00152\]](#page-35-1)

Section 7.2 "Error Handling" of the document "General Specification of Basic Software Modules" [\[3\]](#page-7-6) describes the error handling of the Basic Software in detail. Above all, it constitutes a classification scheme consisting of five error types which may occur in

Based on this foundation, the following section specifies particular errors arranged in

<span id="page-49-8"></span><span id="page-49-7"></span><span id="page-49-6"></span><span id="page-49-4"></span>*Type of error Related error code Error value* API service called with wrong PDU or SDU CANTSYN\_E\_INVALID\_PDUID 0x01 API service used in un-initialized state CANTSYN\_E\_UNINIT 0x02 A pointer is NULL CANTSYN\_E\_NULL\_POINTER 0x03 CanTSyn initialization failed CANTSYN\_E\_INIT\_FAILED 0x04 API called with invalid parameter CANTSYN\_E\_PARAM 0x05 Invalid Controller index CANTSYN\_E\_INV\_CTRL\_IDX 0x06

50 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

sent (refer to parameter [CanTSynGlobalTimeNetworkSegmentId](#page-67-2))

mission of a SYNC message).

Data [CanTSyn](#page-7-3) shall pass the following data

[\[SWS\\_CanTSyn\\_00153\]](#page-35-2)),

<span id="page-49-0"></span>**7.7 Error Classification**

the respective subsections below.

<span id="page-49-1"></span>**7.7.1 Development Errors**

<span id="page-49-3"></span>**[SWS\_CanTSyn\_00089]** d

<span id="page-49-5"></span>c*[\(SRS\\_BSW\\_00385\)](#page-19-6)*

and [\[SWS\\_CanTSyn\\_00153\]](#page-35-2)),

to the function by the parameter measureDataPtr.

• the sequence counter as sent in the SYNC message

c*[\(RS\\_TS\\_00034\)](#page-12-0)*

c*[\(RS\\_TS\\_00034\)](#page-12-0)*

BSW modules.

<span id="page-50-0"></span>**7.7.2 Runtime Errors**

<span id="page-50-1"></span>**7.7.3 Transient Faults**

There are no runtime errors.

There are no transient faults.

<span id="page-50-2"></span>**7.7.4 Production Errors**

There are no production errors.

<span id="page-50-4"></span>**8 API specification**

<span id="page-50-5"></span>**8.1 Imported types**

<span id="page-50-6"></span>**[SWS\_CanTSyn\_00090]** d

ComStack\_Types

StbM

<span id="page-50-3"></span>**7.7.5 Extended Production Errors**

There are no extended production errors.

In this section all types included from the following files are listed:

Can Can\_GeneralTypes.h Can\_TimeStampType (draft)

ComStack\_Types.h PduIdType ComStack\_Types.h PduInfoType

ComStack\_Types.h PduLengthType

Rte\_StbM\_Type.h StbM\_CanTimeMasterMeasurementType Rte\_StbM\_Type.h StbM\_CanTimeSlaveMeasurementType Rte\_StbM\_Type.h StbM\_SynchronizedTimeBaseType Rte\_StbM\_Type.h StbM\_TimeBaseStatusType Rte\_StbM\_Type.h StbM\_TimeStampShortType Rte\_StbM\_Type.h StbM\_TimeStampType Rte\_StbM\_Type.h StbM\_UserDataType StbM.h StbM\_MeasurementType

StbM.h StbM\_VirtualLocalTimeType

5

51 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

*Module Header File Imported Type*

Std Std\_Types.h Std\_ReturnType

4

Std\_Types.h Std\_VersionInfoType

*Module Header File Imported Type*

implementation specific *Type* –

*Comment* –

Synchronization over CAN.

<span id="page-51-2"></span>**8.2.2 CanTSyn\_TransmissionModeType**

*Name* CanTSyn\_TransmissionModeType

*Description* This is the base type for the configuration of the Time Synchronization over CAN.

*Range* CANTSYN\_TX\_OFF – Transmission Disabled

*Description* Handles the enabling and disabling of the transmission mode

<span id="page-51-6"></span><span id="page-51-5"></span>CANTSYN\_TX\_ON – Transmission Enabled

52 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

A pointer to an instance of this structure will be used in the initialization of the Time

The content of this structure is defined in chapter 10 Configuration specification.

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

<span id="page-51-0"></span>**8.2 Type definitions**

<span id="page-51-3"></span>**[SWS\_CanTSyn\_00091]** d

*Kind* Structure

*Available via* CanTSyn.h

<span id="page-51-4"></span>**[SWS\_CanTSyn\_00092]** d

*Kind* Enumeration

*Available via* CanTSyn.h

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

*Elements*

<span id="page-51-1"></span>**8.2.1 CanTSyn\_ConfigType**

*Name* CanTSyn\_ConfigType

<span id="page-52-0"></span>**8.3 Function definitions**

<span id="page-52-1"></span>**8.3.1 CanTSyn\_Init**

<span id="page-52-3"></span>**[SWS\_CanTSyn\_00093]** d

*Service ID [hex]* 0x01

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanTSyn.h

<span id="page-52-2"></span>**8.3.2 CanTSyn\_GetVersionInfo**

*Service Name* CanTSyn\_GetVersionInfo

**)**

*Syntax* void CanTSyn\_GetVersionInfo **(**

*Description* Returns the version information of this module.

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

section [7.2.2](#page-20-1) for details.

<span id="page-52-4"></span>**[SWS\_CanTSyn\_00094]** d

*Service ID [hex]* 0x02

*Parameters (in)* None *Parameters (inout)* None

*Return value* None

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

*Available via* CanTSyn.h

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Service Name* CanTSyn\_Init

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

*Syntax* void CanTSyn\_Init **(**

**)**

<span id="page-52-5"></span>const CanTSyn\_ConfigType**\*** configPtr

[CANTSYN\\_E\\_INIT\\_FAILED](#page-49-4) is reported as specified by [SWS\_BSW\_00050] in [\[3\]](#page-7-6). See

<span id="page-52-6"></span>Std\_VersionInfoType**\*** versioninfo

*Parameters (out)* versioninfo Pointer to where to store the version information of this module.

53 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

*Parameters (in)* configPtr Pointer to selected configuration structure

*Description* This function initializes the Time Synchronization over CAN.

<span id="page-53-0"></span>**8.3.3 CanTSyn\_SetTransmissionMode**

*Service Name* CanTSyn\_SetTransmissionMode

**)**

*Syntax* void CanTSyn\_SetTransmissionMode **(** uint8 CtrlIdx,

*Parameters (in)* CtrlIdx Index of the CAN channel

• Invalid CtrlIdx [\(CANTSYN\\_E\\_INV\\_CTRL\\_IDX\)](#page-49-5)

This is a list of functions provided for other modules.

• Invalid Mode [\(CANTSYN\\_E\\_PARAM\)](#page-49-6)

c*[\(SRS\\_BSW\\_00323,](#page-19-4) [SRS\\_BSW\\_00337\)](#page-19-7)*

<span id="page-53-1"></span>**8.4 Callback notifications**

<span id="page-53-2"></span>**8.4.1 CanTSyn\_RxIndication**

*Service Name* CanTSyn\_RxIndication

*Syntax* void CanTSyn\_RxIndication **(**

**)**

PduIdType RxPduId,

const PduInfoType**\*** PduInfoPtr

<span id="page-53-7"></span>5

54 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

<span id="page-53-5"></span>**[SWS\_CanTSyn\_00096]** d

*Description* This API is used to turn on and off the TX capabilities of the CanTSyn.

<span id="page-53-3"></span>CanTSyn\_TransmissionModeType Mode

Mode CANTSYN\_TX\_OFF CANTSYN\_TX\_ON

<span id="page-53-6"></span>**[SWS\_CanTSyn\_00134]** dThe function [CanTSyn\\_SetTransmissionMode](#page-53-3) shall inform the [Det](#page-7-11), if development error detection is enabled (i.e., [CanTSynDevErrorDe](#page-63-4)[tect](#page-63-4) is set to TRUE) and if function call has failed because of the following reasons:

<span id="page-53-4"></span>**[SWS\_CanTSyn\_00095]** d

*Service ID [hex]* 0x03

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanTSyn.h

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

*Sync/Async* Synchronous *Reentrancy* Non Reentrant

to a buffer (SduDataPtr) containing the PDU, and the MetaData

4

<span id="page-54-3"></span>PduInfoPtr Contains the length (SduLength) of the received PDU, a pointer

related to this PDU.

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId.

*Description* Indication of a received PDU from a lower layer communication interface module.

**Note:** The callback function [CanTSyn\\_RxIndication](#page-53-7) called by the CAN Interface and implemented by the [CanTSyn](#page-7-3) module. It is called in case of a receive indication

<span id="page-54-2"></span>**[SWS\_CanTSyn\_00097]** dThe callback function [CanTSyn\\_RxIndication](#page-53-7) shall inform the [Det](#page-7-11), if development error detection is enabled ([CanTSynDevErrorDetect](#page-63-4)

• [PduInfoPtr](#page-54-3) or SduDataPtr equals NULL\_PTR [\(CANTSYN\\_E\\_NULL\\_](#page-49-8)

• Until this service returns, the CAN Interface will not access canSduPtr. The canSduPtr is only valid and can be used by upper layers until the indication returns. The CAN Interface guarantees that the number of configured bytes for this CanTSynRxPduId is valid. The call context is either on interrupt level (interrupt mode) or on task level (polling mode). This callback service is re-entrant for

**Note:** Using polling mode as call context significantly increases the latency and thus reduces the precision. It is therefore highly recommended to only use inter-

55 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

is set to TRUE) and if function call has failed because of the following reasons:

*Parameters (in)* RxPduId ID of the received PDU.

• Invalid PDU ID [\(CANTSYN\\_E\\_INVALID\\_PDUID\)](#page-49-7)

*Service ID [hex]* 0x42

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanTSyn.h

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

event of the CAN Driver.

[POINTER\)](#page-49-8)

rupt mode.

c*[\(SRS\\_BSW\\_00323,](#page-19-4) [SRS\\_BSW\\_00337\)](#page-19-7)*

multiple CAN controller usage.

<span id="page-54-0"></span>**8.4.2 CanTSyn\_TxConfirmation**

<span id="page-54-1"></span>**[SWS\_CanTSyn\_00099]** d

• The [CanTSyn](#page-7-3) module is initialized correctly.

Caveats of [CanTSyn\\_RxIndication](#page-53-7):

*Sync/Async* Synchronous

result E\_OK: The PDU was transmitted. E\_NOT\_OK: Transmission of

the PDU failed.

*Description* The lower layer communication interface module confirms the transmission of a PDU, or the

**Note:** The callback function [CanTSyn\\_TxConfirmation](#page-55-2) is called by the CAN Inter-

<span id="page-55-1"></span>**[SWS\_CanTSyn\_00100]** dThe callback function [CanTSyn\\_TxConfirmation](#page-55-2) shall inform the [Det](#page-7-11), if development error detection is enabled ([CanTSynDevErrorDetect](#page-63-4) is set to TRUE) and if the function call has failed because of the following reason:

• Invalid PDU ID [\(CANTSYN\\_E\\_INVALID\\_PDUID\)](#page-49-7), i.e., a PDU ID not configured

• The call context is either on interrupt level (interrupt mode) or on task level (polling mode). This callback service is re-entrant for multiple CAN controller usage.

**Note:** Using polling mode as call context significantly increases the latency and thus reduces the precision. It is therefore highly recommended to only use inter-

These functions are directly called by the Basic Software Scheduler. The following functions shall have no return value and no parameters. All functions shall be non-

56 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

by parameter [CanTSynGlobalTimeMasterConfirmationHandleId](#page-84-1)

*Service Name* CanTSyn\_TxConfirmation

**)**

*Service ID [hex]* 0x40

*Parameters (inout)* None *Parameters (out)* None *Return value* None

*Available via* CanTSyn.h

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

rupt mode.

reentrant.

<span id="page-55-0"></span>**8.5 Scheduled functions**

*Sync/Async* Synchronous

*Syntax* void CanTSyn\_TxConfirmation **(**

<span id="page-55-2"></span>PduIdType TxPduId, Std\_ReturnType result

*Reentrancy* Reentrant for different PduIds. Non reentrant for the same PduId. *Parameters (in)* TxPduId ID of the PDU that has been transmitted.

failure to transmit a PDU.

face and implemented by the [CanTSyn](#page-7-3) module.

c*[\(SRS\\_BSW\\_00323,](#page-19-4) [SRS\\_BSW\\_00337\)](#page-19-7)*

Caveats of [CanTSyn\\_TxConfirmation](#page-55-2):

• The [CanTSyn](#page-7-3) module is initialized correctly.

<span id="page-56-0"></span>**8.5.1 CanTSyn\_MainFunction**

<span id="page-56-8"></span>*Service Name* CanTSyn\_MainFunction

*Available via* CanTSyn\_SchM.h

*Syntax* void CanTSyn\_MainFunction **(** void **)**

*Description* Main function for cyclic call / resp. Timesync message transmission

In this chapter all interfaces required from other modules are listed.

*API Function Header File Description*

<span id="page-56-5"></span>**[SWS\_CanTSyn\_00103]** dThe frequency of invocations of [CanTSyn\\_MainFunc](#page-56-8)[tion](#page-56-8) is determined by the configuration parameter [CanTSynMainFunctionPe-](#page-64-0)

Note: This section defines all interfaces, which are required to fulfill the core function-

StbM\_GetCurrentVirtualLocalTime StbM.h Returns the Virtual Local Time of the referenced

This section defines all interfaces, which are required to fulfill an optional functionality

57 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

Time Base.

<span id="page-56-4"></span>**[SWS\_CanTSyn\_00102]** d

*Service ID [hex]* 0x06

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

[riod](#page-64-0).c*[\(RS\\_TS\\_20035\)](#page-14-1)*

<span id="page-56-1"></span>**8.6 Expected interfaces**

<span id="page-56-2"></span>**8.6.1 Mandatory interfaces**

<span id="page-56-6"></span>**[SWS\_CanTSyn\_00105]** d

<span id="page-56-3"></span>**8.6.2 Optional interfaces**

<span id="page-56-7"></span>**[SWS\_CanTSyn\_00106]** d

ality of the module.

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

of the module.

service to activate egress time stamping on a

service to retrieve the current time value out of the

service to read back the egress time stamp on a dedicated message object. It needs to be called

service to reads back the ingress time stamp on a dedicated message object. It needs to be called

been configured then this callout shall be called.

new Global Time tuple (i.e., Rx Time Tuple) to the

within the TxConfirmation() function.

within the RxIndication() function.

Polynomial 0x2F on Crc\_Length

dedicated message object. **Tags:** atp.Status=draft

HW registers.

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

**Tags:** atp.Status=draft

Data of the Time Base.

Time Master to the StbM. **Tags:** atp.Status=draft

return of the function call).

Offset Time and User Data.

Global Time Base) in standard format.

Note: This API shall be called with locked interrupts / within an Exclusive Area to prevent interruption (i.e., the risk that the time stamp is outdated on

Synchronized (or Pure Local) Time Base and, if called for an Offset Time Base, for the Offset Time Base and the underlying Synchronized Time Base.

Time Base should be transmitted immediately in the subsequent <Bus>TSyn\_MainFunction() cycle.

details to the StbM. **Tags:** atp.Status=draft

StbM.

*API Function Header File Description*

CanIf\_EnableEgressTimeStamp (draft) CanIf.h This service calls the corresponding CAN Driver

CanIf\_GetCurrentTime (draft) CanIf.h This service calls the corresponding CAN Driver

CanIf\_GetEgressTimeStamp (draft) CanIf.h This service calls the corresponding CAN Driver

CanIf\_GetIngressTimeStamp (draft) CanIf.h This service calls the corresponding CAN Driver

Crc\_CalculateCRC8H2F Crc.h This service makes a CRC8 calculation with the

Det\_ReportRuntimeError Det.h Service to report runtime errors. If a callout has

StbM\_BusGetCurrentTime StbM.h Returns the current Time Tuple, status and User

StbM\_BusSetGlobalTime StbM.h Allows the Time Base Provider Modules to forward a

StbM\_CanSetMasterTimingData (draft) StbM\_CanTSyn.h Provides CAN Timesyn module specific data for a

StbM\_CanSetSlaveTimingData (draft) StbM\_CanTSyn.h Allows the CanTSyn Module to forward CAN specific

StbM\_GetCurrentTime StbM.h Returns a time value (Local Time Base derived from

StbM\_GetOffset StbM.h Allows the Timesync Modules to get the current

StbM\_GetTimeBaseUpdateCounter StbM.h Allows the Timesync Modules to detect, whether a

58 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

StbM\_GetTimeBaseStatus StbM.h Returns detailed status information for a

c*[\(RS\\_TS\\_20035\)](#page-14-1)*

CanIf\_Transmit CanIf.h Requests transmission of a PDU.

Det\_ReportError Det.h Service to report development errors.

Can\_EnableEgressTimeStamp(Can\_HwHandleType)

<span id="page-58-0"></span>**9 Sequence diagrams**

«module» CanTSyn

opt CanTSyn\_HardwareTimestampSupport [CanTSyn\_HardwareTimestampSupport == TRUE]

<span id="page-58-1"></span>**9.1 CAN Time Synchronization (Time Master)**

CanIf\_EnableEgressTimeStamp(PduIdType)

«module» CanIf

**Figure 9.1: CAN Time Synchronization (Time Master)**

59 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

AUTOSAR CP R21-11

«module» Can

CanIf\_GetEgressTimeStamp(Std\_ReturnType, PduIdType,

CanTSyn\_TxConfirmation(SYNC)

CanIf\_Transmit(SYNC)

T0diff = (T1vlt - T0vlt) - (TcurrentTime\_CAN - T1CAN)

<span id="page-59-0"></span>**9.2 CAN Time Synchronization (Time Master)**

«module» CanTSyn

«module» StbM

> - - -

-

-

 -

StbM\_GetCurrentVirtualLocalTime(Std\_ReturnType,

[Time Source of StbM == CAN controller free-running counter] [Time Source of StbM != CAN controller free-running counter]

StbM\_BusGetCurrentTime(Std\_ReturnType,

StbM\_SynchronizedTimeBaseType, StbM\_TimeStampType\*, StbM\_VirtualLocalTimeType\*, StbM\_UserDataType\*)

StbM\_GetCurrentVirtualLocalTime(Std\_ReturnType,

 

StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\*\*)

 # #

 ' ! \$

'#-

 - ! -

 -

 -

[CanTSyn\_HardwareTimestampSupport == FALSE]

StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\*\*)

 -

 "#- -\$

 %& --

alt CanTSyn\_HardwareTimestampSupport [CanTSyn\_HardwareTimestampSupport == TRUE]

alt Time Source of StbM

% --

-

 - -

> # "'- -

! \$

 # --

 

<span id="page-59-1"></span>()\*(+,( ,-+./+\*(0 -+ +(1. 234(555

**Figure 9.2: CAN Time Synchronization (Time Master), Part 1**

60 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

 ! - 

T1vlt = T1CAN; T0diff = T1vlt - T0vlt

Can\_TimeStampType\*\*)

T1CAN =\*timeStampPtr

T1vlt=\*localTimePtr

TcurrentTime\_CAN=\*timeStampPtr

CanIf\_GetCurrentTime(Std\_ReturnType, uint8,

T4 = T0sync\_ns + T0diff

T0diff = T1vlt - T0vlt

T1VLT=\*localTimePtr

[T4 >= 1s]:

OVS = second portion of T4

SyncTimeNSec = nanosecond portion of T4

Can\_TimeStampType\*\*)

T0sync=\*globalTimePtr; T0sync\_ns=nanosecond part of

CanTSyn\_MainFunction()

\*globalTimePtr; T0vlt=\*localTimePtr AUTOSAR CP R21-11

«module» CanIf

CanIf\_Transmit(FUP)

«module» CanTSyn


-

**Figure 9.3: CAN Time Synchronization (Time Master), Part 1**

61 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

 

 

measurementData= {sequenceCounter, T1vlt, T0sync + T4}

CanTSyn\_MainFunction()

-

StbM\_CanSetMasterTimingData(timeBaseId, &measurementData)

«module» StbM

opt

[Time Validation enabled]

AUTOSAR CP R21-11

«module» CanIf

+ --

T2vlt=\*localTimePtr

T2CAN = \*timeStampPtr

T0

\* - 

Std\_ReturnType StbM\_GetCurrentVirtualLocalTime

\*timeStampPtr = (T0+T4) + T3diff; \*localTimePtr = T3vlt

StbM\_TimeStampType\*, const StbM\_UserDataType\*, const

Std\_ReturnType StbM\_BusSetGlobalTime (StbM\_SynchronizedTimeBaseType, const

StbM\_MeasurementType\*, const StbM\_VirtualLocalTimeType\* )

StbM\_GetCurrentVirtualLocalTime(Std\_ReturnType,

StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\*\*)

T3CAN = \*timeStampPtr; T3diff = T3CAN - T2CAN

T3vlt = \*timeStampPtr; T2vlt = T3vlt - T3diff

T3vlt = T3CAN; T2vlt = T2CAN

-

T3vlt=\*localTimePtr; T3diff = T3vlt - T2vlt

T4

' -

(StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\*)

Std\_ReturnType StbM\_GetCurrentVirtualLocalTime

-

. / -

 (- 

01&

(StbM\_SynchronizedTimeBaseType, StbM\_VirtualLocalTimeType\*)

,-

<span id="page-61-0"></span>**9.3 CAN Time Synchronization (Time Slave)**

 - -

 ( --

 #

 ( "# \$- -

! %

-(-

«module» CanIf

> ---

 ( -

alt Time Source of StbM

%

-

2 (

 ( -

)'-

-

-

 

alt CanTSyn\_HardwareTimestampSupport [CanTSyn\_HardwareTimestampSupport == FALSE]

> &' --

Can\_TimeStampType\*\*)

alt CanTSyn\_HardwareTimestampSupport [CanTSyn\_HardwareTimestampSupport == FALSE]

[CanTSyn\_HardwareTimestampSupport == TRUE]

Can\_TimeStampType\*\*)

[Time Source of StbM != CAN controller free-running counter]

CanIf\_GetCurrentTime(Std\_ReturnType, uint8,

' (

> -!

\$(-

!

 

<span id="page-61-1"></span>3453673 7869:653; <sup>86</sup> 63<9 =>?3@@@

**Figure 9.4: CAN Time Synchronization (Time Slave), Part 1**

62 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

[Time Source of StbM == CAN controller free-running counter]

 -

 -

\* 

 - "# \$- -%

[CanTSyn\_HardwareTimestampSupport == TRUE]

 -

> - !

CanTSync\_RxIndication(SYNC)

 -

CanIf\_GetIngressTimeStamp(Std\_ReturnType, PduIdType,

CanTSyn\_RxIndication(FUP)

«module» CanTSyn

AUTOSAR CP R21-11

«module» StbM

- (

«module» CanTSyn

 
- 

**Figure 9.5: CAN Time Synchronization (Time Slave), Part 2**

In general, this chapter defines configuration parameters and their clustering into containers. In order to support the specification Chapter [10.1](#page-62-1) describes fundamentals. It also specifies a template (table) you shall use for the parameter specification. We

Chapter [10.2](#page-62-2) specifies the structure (containers) and the parameters of the module

For details refer to the chapter 10.1 "Introduction to configuration specification" in [\[3\]](#page-7-6).

The following chapters summarize all configuration parameters. The detailed meanings

63 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

intend to leave Chapter [10.1](#page-62-1) in the specification to guarantee comprehension.

Chapter [10.3](#page-90-1) specifies published information of the module [CanTSyn](#page-7-3).

<span id="page-62-2"></span>**10.2 Containers and configuration parameters**

of the parameters describe Chapter [7](#page-19-0) and Chapter [8.](#page-50-4)

 

T2vlt, T0+T4, 0, 0}

measurementData= {sequenceCounter,

StbM\_CanSetMasterTimingData(Std\_ReturnType, StbM\_SynchronizedTimeBaseType, const StbM\_CanTimeMasterMeasurementType\*)

CanTSyn\_MainFunction()

opt

<span id="page-62-0"></span>**10 Configuration specification**

<span id="page-62-1"></span>**10.1 How to read this chapter**

-

[Time Validation enabled]

«module» CanIf

[CanTSyn](#page-7-3).

AUTOSAR CP R21-11

«module» StbM

<span id="page-63-3"></span>**[SWS\_CanTSyn\_00108]** dThe Time Synchronization over CAN shall support the con-

The module supports different post-build variants (previously known as post-build se-

**Module Description** Configuration of the Synchronized Time-base Manager (StbM)

[CanTSynGeneral](#page-63-5) 1 This container holds the general parameters of the

**Description** This container holds the general parameters of the CAN-specific Synchronized Time-base Manager

**Description** Switches the development error detection and notification on or off.

64 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

<span id="page-63-4"></span>• true: detection and notification is enabled. • false: detection and notification is disabled.

**Name** CanTSynDevErrorDetect [ECUC\_CanTSyn\_00002]

VARIANT-PRE-COMPILE

<span id="page-63-6"></span>module with respect to global time handling on CAN.

<span id="page-63-5"></span>global time domain exists.

CAN-specific Synchronized Time-base Manager

If the CanTSyn exists it is assumed that at least one

1..\* This represents the existence of a global time domain on CAN. The CanTSyn module can administrate several global time domains at the same time that in itself form a hierarchy of domains and sub-domains.

figuration for Time Master, Time Slave and Time Gateway.c*[\(RS\\_TS\\_20038\)](#page-16-0)*

lectable configuration sets), but not post-build loadable configuration.

**Module SWS Item** ECUC\_CanTSyn\_00001

**SWS Item** [ECUC\_CanTSyn\_00003]

**Container Name** CanTSynGeneral

**Parent Container** [CanTSynGeneral](#page-63-5)

**Type** EcucBooleanParamDef

**Parent Container** [CanTSyn](#page-63-6)

true

**Container Name Multiplicity Scope / Dependency**

**Module Name** CanTSyn

<span id="page-63-0"></span>**10.2.1 Variants**

<span id="page-63-1"></span>**10.2.2 CanTSyn**

**Post-Build Variant**

**Supported Config**

**Included Containers**

[CanTSynGlobalTime](#page-66-1)

<span id="page-63-2"></span>**10.2.3 CanTSynGeneral**

**Configuration Parameters**

**Multiplicity** 1

**Default Value** false

**Support**

**Variants**

[Domain](#page-66-1)

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** ]0 .. INF[

**Scope / Dependency** scope: local

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Parent Container** [CanTSynGeneral](#page-63-5)

false

**Tags:**

false

<span id="page-64-0"></span>[s].

false

**Type** EcucBooleanParamDef

**Scope / Dependency** scope: local

**Parent Container** [CanTSynGeneral](#page-63-5)

**Type** EcucFloatParamDef

atp.Status=draft

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** CanTSynHardwareTimestampSupport [ECUC\_CanTSyn\_00054]

**Description** Activate/Deactivate the hardware time stamping functionality of the

False: Timestamp is retrieved from the StbM

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** CanTSynMainFunctionPeriod [ECUC\_CanTSyn\_00019]

**Description** Schedule period of the main function CanTSyn\_MainFunction. Unit:

**Pre-compile time** X All Variants

65 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

**Link time** – **Post-build time** –

CAN hardware. True: Timestamp is retrieved from the CAN hardware

**Value**

**Class**

**Name** CanTSynTimeValidationSupport [ECUC\_CanTSyn\_00050]

<span id="page-65-0"></span>• true: Time Validation is enabled. • false: Time Validation is disabled

**Pre-compile time** X All Variants

False: version information API deactivated.

**Pre-compile time** X All Variants

66 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

**Link time** – **Post-build time** –

(CanTSyn\_GetVersionInfo). True: version information API activated

**Link time** – **Post-build time** –

**Name** CanTSynVersionInfoApi [ECUC\_CanTSyn\_00023]

**Description** Activate/Deactivate the version information API

**Description** Switches support for Time Validation on or off.

**Parent Container** [CanTSynGeneral](#page-63-5)

**Type** EcucBooleanParamDef

false

**Multiplicity** 1

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanTSynGeneral](#page-63-5)

**Type** EcucBooleanParamDef

false

CanTSynDevErrorDetect: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

CanTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

CanTSynMainFunctionPeriod: EcucFloatParamDef

CanTSynVersionInfoApi: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

CanTSynTimeValidationSupport: EcucBooleanParamDef lowerMultiplicity = 1 upperMultiplicity = 1 defaultValue = false

CanTSynHardwareTimestampSupport: EcucBooleanParamDef

<span id="page-66-1"></span>CanTSyn module can administrate several global time domains at the same time that in itself form a hierarchy of domains and sub-domains.

If the CanTSyn exists it is assumed that at least one global time

+parameter

**Figure 10.1: CanTSynGeneral**

**Description** This represents the existence of a global time domain on CAN. The

67 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

+parameter

+parameter

+parameter

+parameter

+container

lowerMultiplicity = 1 upperMultiplicity = 1 max = INF

min = 0

CanTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynGeneral: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

+container

<span id="page-66-0"></span>**10.2.4 CanTSynGlobalTimeDomain**

**Parent Container** [CanTSyn](#page-63-6)

**Configuration Parameters**

**SWS Item** [ECUC\_CanTSyn\_00004] **Container Name** CanTSynGlobalTimeDomain

domain exists.

**Name** CanTSynEnableTimeValidation [ECUC\_CanTSyn\_00051]

**Link time** – **Post-build time** –

<span id="page-67-0"></span>referenced Time Base in the StbM.

**Name** CanTSynGlobalTimeDomainId [ECUC\_CanTSyn\_00005]

**Link time** – **Post-build time** –

**Name** CanTSynGlobalTimeNetworkSegmentId [ECUC\_CanTSyn\_00052]

**Description** This represents the numerical identifier of the network on system level

**Pre-compile time** X All Variants

68 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

**Link time** – **Post-build time** –

<span id="page-67-2"></span>scope where this Global Time has been communicated on.

**Description** Enables/disables time recording for Time Validation for a specific Time

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

dependency: Only valid if CanTSynTimeValidationSupport is TRUE. Value set according to parameter StbMEnableTimeValidation of the

**Parent Container** [CanTSynGlobalTimeDomain](#page-66-1)

**Type** EcucBooleanParamDef

**Multiplicity** 0..1

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Default Value Post-Build Variant**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 31

**Scope / Dependency** scope: local

**Multiplicity** 0..1

**Range** 0 .. 255

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

<span id="page-67-1"></span>Domain.

false

**Parent Container** [CanTSynGlobalTimeDomain](#page-66-1) **Description** The global time domain ID.

false

**Parent Container** [CanTSynGlobalTimeDomain](#page-66-1)

false

true

**Type** EcucIntegerParamDef

**Type** EcucIntegerParamDef

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** CanTSynGlobalTimeSecureTmacLength [ECUC\_CanTSyn\_00046]

**Description** Represents the number of bytes for the used Truncated Message

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** CanTSynUseExtendedMsgFormat [ECUC\_CanTSyn\_00042]

Timesync messages

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

69 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

**Description** Switches support for 16 Byte Timesync messages on or off (for CAN

Authentication Code (TMAC). If 0, no message authentication will be

<span id="page-68-0"></span>• true: CAN FD support is active: use at least 16 byte for Timesync messages (depending on configuration)

• false: Classic CAN support is active: use always 8 byte for

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 16 **Default Value** 0

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Default Value** false

**Scope / Dependency** scope: local

**Parent Container** [CanTSynGlobalTimeDomain](#page-66-1)

**Type** EcucIntegerParamDef

used.

**Tags:**

false

**Parent Container** [CanTSynGlobalTimeDomain](#page-66-1)

**Type** EcucBooleanParamDef

false

FD only)

atp.Status=draft

**Class**

**Name** CanTSynSynchronizedTimeBaseRef [ECUC\_CanTSyn\_00022]

**Description** Mandatory reference to the required synchronized time-base.

**Pre-compile time** X All Variants

configured ECU.

70 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

0..1 The DataIDList for FUP messages ensures the

and message authentication process.

0..1 The DataIDList for OFNS messages ensures the

and message authentication process.

0..1 The DataIDList for OFS messages ensures the

and message authentication process.

0..1 The DataIDList for SYNC messages ensures the

and message authentication process.

0..1 Configuration of a global time slave. Each global time

0..1 Configuration of the global time master. Each global

identification of data elements due to CRC calculation

time domain is required to have exactly one global time master. This master may or may not exist on the

identification of data elements due to CRC calculation

identification of data elements due to CRC calculation

domain is required to have at least one time slave. The configured ECU may or may not represent a time slave.

identification of data elements due to CRC calculation

**Type** Symbolic name reference to StbMSynchronizedTimeBase

**Link time** – **Post-build time** –

**Parent Container** [CanTSynGlobalTimeDomain](#page-66-1)

<span id="page-69-0"></span>false

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 1

**Scope / Dependency** scope: local

**Post-Build Variant**

**Value Configuration**

**Included Containers**

[CanTSynGlobalTime](#page-80-2)

[CanTSynGlobalTime](#page-77-1) [OfnsDataIDList](#page-77-1)

[CanTSynGlobalTime](#page-85-1)

[CanTSynGlobalTime](#page-70-1) [SyncDataIDList](#page-70-1)

[CanTSynGlobalTimeOfs](#page-75-1)

[CanTSynGlobalTimeFup](#page-73-0)

**Value**

**Class**

[DataIDList](#page-73-0)

[DataIDList](#page-75-1)

[Slave](#page-85-1)

[Master](#page-80-2)

+destination

upperMultiplicity = 1 CanTSynGlobalTimeFupDataIDList:

+subContainer

+parameter

upperMultiplicity = 1 CanTSynGlobalTimeOfnsDataIDList:

+subContainer

+subContainer

upperMultiplicity = 1 CanTSynEnableTimeValidation:

+parameter

CanTSynSynchronizedTimeBaseRef: EcucReferenceDef

requiresSymbolicNameValue = true

CanTSynGlobalTimeDomainId: EcucIntegerParamDef

CanTSynGlobalTimeSyncDataIDList: EcucParamConfContainerDef

CanTSynGlobalTimeOfsDataIDList: EcucParamConfContainerDef

CanTSynGlobalTimeMaster: EcucParamConfContainerDef

CanTSynGlobalTimeSecureTmacLength: EcucIntegerParamDef

CanTSynGlobalTimeNetworkSegmentId: EcucIntegerParamDef

**Figure 10.2: CanTSynGlobalTimeDomain**

71 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

lowerMultiplicity = 0

lowerMultiplicity = 0

lowerMultiplicity = 0 upperMultiplicity = 1

min = 0 max = 16 defaultValue = 0 lowerMultiplicity = 1

<span id="page-70-1"></span>min = 0 max = 255 lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 31 lowerMultiplicity = 1 upperMultiplicity = 1

+reference

+parameter

+subContainer

+subContainer

+parameter

+parameter

<span id="page-70-0"></span>**10.2.5 CanTSynGlobalTimeSyncDataIDList**

**SWS Item** [ECUC\_CanTSyn\_00024]

**Parent Container** [CanTSynGlobalTimeDomain](#page-66-1)

**Container Name** CanTSynGlobalTimeSyncDataIDList

+subContainer

CanTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

AUTOSAR CP R21-11

StbMSynchronizedTimeBase: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

EcucParamConfContainerDef

CanTSynUseExtendedMsgFormat: EcucBooleanParamDef

EcucParamConfContainerDef

CanTSynGlobalTimeSlave: EcucParamConfContainerDef

EcucBooleanParamDef

lowerMultiplicity = 0 upperMultiplicity = 1

defaultValue = false

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 0 upperMultiplicity = 1

elements due to CRC calculation and message authentication process.

16 Element of the DataIDList for SYNC messages ensures the identification of data elements due to CRC calculation and message authentication process.

> CanTSynGlobalTimeSyncDataIDListIndex: EcucIntegerParamDef

CanTSynGlobalTimeSyncDataIDListValue: EcucIntegerParamDef

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

**Figure 10.3: CanTSynGlobalTimeSyncDataIDList**

72 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

+parameter

**Description** The DataIDList for SYNC messages ensures the identification of data

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

true

**Container Name Multiplicity Scope / Dependency**

CanTSyn: EcucModuleDef

CanTSynGlobalTimeDomain: EcucParamConfContainerDef

CanTSynGlobalTimeSyncDataIDList: EcucParamConfContainerDef

CanTSynGlobalTimeSyncDataIDListElement: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 16 upperMultiplicity = 16

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+container

**Post-Build Variant**

**Configuration Class**

**Included Containers**

[CanTSynGlobalTime](#page-72-2) [SyncDataIDListElement](#page-72-2)

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

<span id="page-72-2"></span>identification of data elements due to CRC calculation and message

of data elements due to CRC calculation and message authentication

of data elements due to CRC calculation and message authentication

<span id="page-72-0"></span>**10.2.6 CanTSynGlobalTimeSyncDataIDListElement**

**Parent Container** [CanTSynGlobalTimeSyncDataIDList](#page-70-1)

**Container Name** CanTSynGlobalTimeSyncDataIDListElement

**Parent Container** [CanTSynGlobalTimeSyncDataIDListElement](#page-72-2)

**Parent Container** [CanTSynGlobalTimeSyncDataIDListElement](#page-72-2)

process.

true

**Type** EcucIntegerParamDef

process.

true

**Type** EcucIntegerParamDef

**Description** Element of the DataIDList for SYNC messages ensures the

**Name** CanTSynGlobalTimeSyncDataIDListIndex [ECUC\_CanTSyn\_00029]

**Description** Index for the DataIDList for SYNC messages ensures the identification

**Pre-compile time** X All Variants

**Name** CanTSynGlobalTimeSyncDataIDListValue [ECUC\_CanTSyn\_00030]

**Description** Value of the DataIDList for SYNC messages ensures the identification

**Pre-compile time** X All Variants

73 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

**Link time** – **Post-build time** –

**Link time** – **Post-build time** –

authentication process.

**SWS Item** [ECUC\_CanTSyn\_00028]

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 15

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: local

<span id="page-72-1"></span>**10.2.7 CanTSynGlobalTimeFupDataIDList**

<span id="page-73-0"></span>elements due to CRC calculation and message authentication process.

16 Element of the DataIDList for FUP messages ensures the identification of data elements due to CRC calculation and message authentication process.

**SWS Item** [ECUC\_CanTSyn\_00025]

**Post-Build Variant**

**Configuration Class**

**Included Containers**

[CanTSynGlobalTimeFup](#page-74-1) [DataIDListElement](#page-74-1)

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

**Parent Container** [CanTSynGlobalTimeDomain](#page-66-1)

true

**Container Name Multiplicity Scope / Dependency**

**Container Name** CanTSynGlobalTimeFupDataIDList

**Description** The DataIDList for FUP messages ensures the identification of data

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

74 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

CanTSynGlobalTimeFupDataIDListIndex: EcucIntegerParamDef

CanTSynGlobalTimeFupDataIDListValue: EcucIntegerParamDef

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

**Figure 10.4: CanTSynGlobalTimeFupDataIDList**

**Description** Element of the DataIDList for FUP messages ensures the identification

75 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-74-1"></span>of data elements due to CRC calculation and message authentication

CanTSyn: EcucModuleDef

CanTSynGlobalTimeDomain: EcucParamConfContainerDef

CanTSynGlobalTimeFupDataIDListElement: EcucParamConfContainerDef

<span id="page-74-0"></span>**10.2.8 CanTSynGlobalTimeFupDataIDListElement**

**Parent Container** [CanTSynGlobalTimeFupDataIDList](#page-73-0)

process.

**Container Name** CanTSynGlobalTimeFupDataIDListElement

**SWS Item** [ECUC\_CanTSyn\_00031]

**Configuration Parameters**

CanTSynGlobalTimeFupDataIDList: EcucParamConfContainerDef

lowerMultiplicity = 16 upperMultiplicity = 16

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+container

**Name** CanTSynGlobalTimeFupDataIDListIndex [ECUC\_CanTSyn\_00032]

**Description** Index of the DataIDList for FUP messages ensures the identification of

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** CanTSynGlobalTimeFupDataIDListValue [ECUC\_CanTSyn\_00033]

**Description** Value of the DataIDList for FUP messages ensures the identification of

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** The DataIDList for OFS messages ensures the identification of data

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

76 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

data elements due to CRC calculation and message authentication

data elements due to CRC calculation and message authentication

<span id="page-75-1"></span>elements due to CRC calculation and message authentication process.

**Parent Container** [CanTSynGlobalTimeFupDataIDListElement](#page-74-1)

**Parent Container** [CanTSynGlobalTimeFupDataIDListElement](#page-74-1)

process.

true

**Type** EcucIntegerParamDef

process.

true

**Type** EcucIntegerParamDef

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 15

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Post-Build Variant**

**Configuration Class**

**Multiplicity**

**Multiplicity**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: local

<span id="page-75-0"></span>**10.2.9 CanTSynGlobalTimeOfsDataIDList**

**SWS Item** [ECUC\_CanTSyn\_00026]

**Container Name** CanTSynGlobalTimeOfsDataIDList **Parent Container** [CanTSynGlobalTimeDomain](#page-66-1)

true

16 Element of the DataIDList for OFS messages ensures the identification of data elements due to CRC calculation and message authentication process.

> CanTSynGlobalTimeOfsDataIDListIndex: EcucIntegerParamDef

> CanTSynGlobalTimeOfsDataIDListValue: EcucIntegerParamDef

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

<span id="page-76-1"></span>min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

**Figure 10.5: CanTSynGlobalTimeOfsDataIDList**

77 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

+parameter

**Configuration Parameters**

**Container Name Multiplicity Scope / Dependency**

CanTSyn: EcucModuleDef

CanTSynGlobalTimeDomain: EcucParamConfContainerDef

CanTSynGlobalTimeOfsDataIDList: EcucParamConfContainerDef

CanTSynGlobalTimeOfsDataIDListElement: EcucParamConfContainerDef

<span id="page-76-0"></span>**10.2.10 CanTSynGlobalTimeOfsDataIDListElement**

**Parent Container** [CanTSynGlobalTimeOfsDataIDList](#page-75-1)

**Container Name** CanTSynGlobalTimeOfsDataIDListElement

**SWS Item** [ECUC\_CanTSyn\_00034]

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

lowerMultiplicity = 1 upperMultiplicity = \*

+container

lowerMultiplicity = 16 upperMultiplicity = 16

lowerMultiplicity = 0 upperMultiplicity = 1

**Included Containers**

[CanTSynGlobalTimeOfs](#page-76-1) [DataIDListElement](#page-76-1)

of data elements due to CRC calculation and message authentication

data elements due to CRC calculation and message authentication

data elements due to CRC calculation and message authentication

**Description** Element of the DataIDList for OFS messages ensures the identification

**Name** CanTSynGlobalTimeOfsDataIDListIndex [ECUC\_CanTSyn\_00035]

**Description** Index of the DataIDList for OFS messages ensures the identification of

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** CanTSynGlobalTimeOfsDataIDListValue [ECUC\_CanTSyn\_00036]

**Description** Value of the DataIDList for OFS messages ensures the identification of

**Pre-compile time** X All Variants

78 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

<span id="page-77-1"></span>**Link time** – **Post-build time** –

process.

process.

true

**Type** EcucIntegerParamDef

**Parent Container** [CanTSynGlobalTimeOfsDataIDListElement](#page-76-1)

**Parent Container** [CanTSynGlobalTimeOfsDataIDListElement](#page-76-1)

process.

true

<span id="page-77-0"></span>**10.2.11 CanTSynGlobalTimeOfnsDataIDList**

**SWS Item** [ECUC\_CanTSyn\_00041]

**Parent Container** [CanTSynGlobalTimeDomain](#page-66-1)

**Container Name** CanTSynGlobalTimeOfnsDataIDList

**Type** EcucIntegerParamDef

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 15

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: local

elements due to CRC calculation and message authentication process.

16 Element of the DataIDList for OFNS messages ensures the identification of data elements due to CRC calculation and message authentication process.

> CanTSynGlobalTimeOfnsDataIDListIndex: EcucIntegerParamDef

> CanTSynGlobalTimeOfnsDataIDListValue: EcucIntegerParamDef

min = 0 max = 15 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0 max = 255 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

**Figure 10.6: CanTSynGlobalTimeOfnsDataIDList**

79 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

+parameter

**Description** The DataIDList for OFNS messages ensures the identification of data

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

true

**Container Name Multiplicity Scope / Dependency**

CanTSyn: EcucModuleDef

CanTSynGlobalTimeDomain: EcucParamConfContainerDef

CanTSynGlobalTimeOfnsDataIDList: EcucParamConfContainerDef

CanTSynGlobalTimeOfnsDataIDListElement: EcucParamConfContainerDef

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+container

lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

lowerMultiplicity = 16 upperMultiplicity = 16

+subContainer

**Post-Build Variant**

**Configuration Class**

**Included Containers**

[CanTSynGlobalTime](#page-79-2) [OfnsDataIDListElement](#page-79-2)

**Configuration Parameters**

**Multiplicity**

**Multiplicity**

<span id="page-79-2"></span>identification of data elements due to CRC calculation and message

of data elements due to CRC calculation and message authentication

of data elements due to CRC calculation and message authentication

<span id="page-79-0"></span>**10.2.12 CanTSynGlobalTimeOfnsDataIDListElement**

**Parent Container** [CanTSynGlobalTimeOfnsDataIDList](#page-77-1)

**Container Name** CanTSynGlobalTimeOfnsDataIDListElement

**Parent Container** [CanTSynGlobalTimeOfnsDataIDListElement](#page-79-2)

**Parent Container** [CanTSynGlobalTimeOfnsDataIDListElement](#page-79-2)

process.

true

**Type** EcucIntegerParamDef

process.

true

**Type** EcucIntegerParamDef

**Description** Element of the DataIDList for OFNS messages ensures the

**Name** CanTSynGlobalTimeOfnsDataIDListIndex [ECUC\_CanTSyn\_00038]

**Description** Index of the DataIDList for OFNS messages ensures the identification

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** CanTSynGlobalTimeOfnsDataIDListValue [ECUC\_CanTSyn\_00039]

**Description** Value of the DataIDList for OFNS messages ensures the identification

**Pre-compile time** X All Variants

80 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

**Link time** – **Post-build time** –

authentication process.

**SWS Item** [ECUC\_CanTSyn\_00037]

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 15

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Range** 0 .. 255

**Scope / Dependency** scope: local

<span id="page-79-1"></span>**10.2.13 CanTSynGlobalTimeMaster**

<span id="page-80-2"></span>required to have exactly one global time master. This master may or

<span id="page-80-1"></span>transmission takes place, after an immediate transmission before. Unit:

<span id="page-80-0"></span>FUP, OFS and OFNS messages compared to a message before with

**SWS Item** [ECUC\_CanTSyn\_00007] **Container Name** CanTSynGlobalTimeMaster **Parent Container** [CanTSynGlobalTimeDomain](#page-66-1)

true

**Parent Container** [CanTSynGlobalTimeMaster](#page-80-2)

**Type** EcucFloatParamDef

seconds

true

**Parent Container** [CanTSynGlobalTimeMaster](#page-80-2)

true

**Type** EcucFloatParamDef

**Post-Build Variant**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** [0 .. INF]

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** [0 .. INF]

**Scope / Dependency** scope: local

**Multiplicity**

**Multiplicity**

**Description** Configuration of the global time master. Each global time domain is

may not exist on the configured ECU.

**Link time** – **Post-build time** –

**Name** CanTSynCyclicMsgResumeTime [ECUC\_CanTSyn\_00044]

**Link time** – **Post-build time** –

**Name** CanTSynGlobalTimeDebounceTime [ECUC\_CanTSyn\_00045]

the same PDU. Unit: seconds

**Link time** – **Post-build time** –

**Description** This represents the configuration of a TX debounce time for SYNC,

**Pre-compile time** X All Variants

81 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

**Description** Defines the time where the 1st regular cycle time based message

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

<span id="page-81-1"></span>CRC is not supported.

<span id="page-81-0"></span>CRC is supported.

<span id="page-81-3"></span><span id="page-81-2"></span>CRC\_SUPPORTED This represents a configuration where

**Name** CanTSynGlobalTimeTxCrcSecured [ECUC\_CanTSyn\_00015]

**Description** This represents the configuration of whether or not CRC is supported.

**Range** CRC\_NOT\_SUPPORTED This represents a configuration where

**Link time** – **Post-build time** –

**Name** CanTSynGlobalTimeTxPeriod [ECUC\_CanTSyn\_00017]

**Description** This represents configuration of the TX period. Unit: seconds

**Link time** – **Post-build time** –

**Name** CanTSynImmediateTimeSync [ECUC\_CanTSyn\_00043]

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

**Pre-compile time** X All Variants

82 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

<span id="page-81-4"></span>StbM\_GetTimeBaseUpdateCounter() within CanTSyn\_MainFunction().

**Parent Container** [CanTSynGlobalTimeMaster](#page-80-2)

**Type** EcucEnumerationParamDef

true

**Parent Container** [CanTSynGlobalTimeMaster](#page-80-2)

true

**Parent Container** [CanTSynGlobalTimeMaster](#page-80-2)

**Type** EcucBooleanParamDef

**Description** Enables/Disables the cyclic polling of

true

**Type** EcucFloatParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** [0 .. INF]

**Scope / Dependency** scope: local

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Value**

**Class**

The Timesync module shall not

calculate any TMAC.

**Name** CanTSynTxTmacCalculated [ECUC\_CanTSyn\_00047]

TMAC\_NOT\_CALCULATE

**Link time** – **Post-build time** –

**Description** This parameter controls whether or not TMAC calculation shall be

**Range** TMAC\_CALCULATED The Timesync module shall calculate

**Pre-compile time** X All Variants

83 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

the TMAC.

1 This container encloses the configuration of the PDU

that is supposed to contain the global time information.

**Parent Container** [CanTSynGlobalTimeMaster](#page-80-2)

**Type** EcucEnumerationParamDef

D

true

**Container Name Multiplicity Scope / Dependency**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

[CanTSynGlobalTime](#page-83-1)

[MasterPdu](#page-83-1)

**Scope / Dependency** scope: local

**Value**

**Class**

supported.

atp.Status=draft

**Tags:**

+literal

+literal

CanTSynGlobalTimeTxPeriod: EcucFloatParamDef

CanTSynGlobalTimeTxCrcSecured: EcucEnumerationParamDef

CanTSynImmediateTimeSync: EcucBooleanParamDef

CanTSynCyclicMsgResumeTime: EcucFloatParamDef

CanTSynGlobalTimeDebounceTime: EcucFloatParamDef

CanTSynGlobalTimeMasterPdu: EcucParamConfContainerDef

CanTSynTxTmacCalculated: EcucEnumerationParamDef

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.7: CanTSynGlobalTimeMaster**

84 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

lowerMultiplicity = 1 upperMultiplicity = 1

min = 0.0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+parameter

+parameter

+subContainer

+parameter

<span id="page-83-0"></span>**10.2.14 CanTSynGlobalTimeMasterPdu**

**SWS Item** [ECUC\_CanTSyn\_00009]

min = 0.0

min = 0.0

CanTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

+subContainer

CanTSynGlobalTimeMaster: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

AUTOSAR CP R21-11

CRC\_SUPPORTED: EcucEnumerationLiteralDef

CRC\_NOT\_SUPPORTED: EcucEnumerationLiteralDef

TMAC\_CALCULATED: EcucEnumerationLiteralDef

TMAC\_NOT\_CALCULATED: EcucEnumerationLiteralDef

<span id="page-83-1"></span>+literal

+literal

**Container Name** CanTSynGlobalTimeMasterPdu **Parent Container** [CanTSynGlobalTimeMaster](#page-80-2)

**Parent Container** [CanTSynGlobalTimeMasterPdu](#page-83-1)

false

**Parent Container** [CanTSynGlobalTimeMasterPdu](#page-83-1)

true

<span id="page-84-1"></span>information.

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Type** Reference to Pdu

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**Description** This container encloses the configuration of the PDU that is supposed to contain the global time information.

**Description** This represents the handle ID of the PDU that contains the global time

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** CanTSynGlobalTimePduRef [ECUC\_CanTSyn\_00027]

receive the Pdu.

**Description** This represents the reference to the Pdu taken to transmit the global

**Pre-compile time** X All Variants

85 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

**Link time** – **Post-build time** –

<span id="page-84-0"></span>time information. The global time master of a global time domain acts as the sender of the Pdu while all the time slaves are supposed to

**Name** CanTSynGlobalTimeMasterConfirmationHandleId [ECUC\_CanTSyn\_00008]

CanTSynGlobalTimeDomain: EcucParamConfContainerDef

CanTSynGlobalTimePduRef: EcucReferenceDef

> Pdu: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = \*

lowerMultiplicity = 1 upperMultiplicity = 1

+parameter +destination +parameter

**Figure 10.8: CanTSynGlobalTimePdu**

**Description** Configuration of a global time slave. Each global time domain is

86 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

may not represent a time slave.

<span id="page-85-1"></span>required to have at least one time slave. The configured ECU may or

+reference

CanTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = \*

+container

+subContainer

CanTSynGlobalTimeMaster: EcucParamConfContainerDef

CanTSynGlobalTimeMasterPdu: EcucParamConfContainerDef

CanTSynGlobalTimeMasterConfirmationHandleId: EcucIntegerParamDef

<span id="page-85-0"></span>**10.2.15 CanTSynGlobalTimeSlave**

**SWS Item** [ECUC\_CanTSyn\_00012] **Container Name** CanTSynGlobalTimeSlave **Parent Container** [CanTSynGlobalTimeDomain](#page-66-1)

true

lowerMultiplicity = 0 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

+subContainer

min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

**Post-Build Variant**

**Multiplicity**

AUTOSAR CP R21-11

CanTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

+subContainer

+reference

CanTSynGlobalTimeSlavePdu: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = 1

CanTSynGlobalTimeSlaveHandleId: EcucIntegerParamDef

> min = 0 max = 65535 lowerMultiplicity = 1 upperMultiplicity = 1 symbolicNameValue = true

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Name** CanTSynGlobalTimeFollowUpTimeout [ECUC\_CanTSyn\_00006]

<span id="page-86-0"></span>bus systems Unit:seconds

**Link time** – **Post-build time** –

**Name** CanTSynGlobalTimeMinMsgGap [ECUC\_CanTSyn\_00049]

**Description** This parameter represents the configuration of a minimum message

**Pre-compile time** X All Variants

87 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

**Link time** – **Post-build time** –

gap time for received Timesync messages compared to a message before with the same PDU. If PDUs are received more often in between than this parameter allows, they shall be ignored.

**Description** Rx timeout for the follow-up message. This is only relevant for selected

**Pre-compile time** X All Variants

**Multiplicity**

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Configuration Class**

**Configuration Parameters**

**Multiplicity** 1

**Range** [0 .. INF]

**Scope / Dependency** scope: local

**Multiplicity** 1

**Default Value** 0

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** [0 .. INF[

**Scope / Dependency** scope: local

**Parent Container** [CanTSynGlobalTimeSlave](#page-85-1)

true

**Parent Container** [CanTSynGlobalTimeSlave](#page-85-1)

Unit: seconds

atp.Status=draft

**Tags:**

true

**Type** EcucFloatParamDef

**Type** EcucFloatParamDef

<span id="page-87-3"></span>number of consecutive valid message pairs that are required by the Time Slave while being in Timeout state until a Time Tuple is forwarded

**Name** CanTSynGlobalTimeSequenceCounterHysteresis [ECUC\_CanTSyn\_00053]

to the StbM.

**Description** CanTSynGlobalTimeSequenceCounterHysteresis specifies the

**Pre-compile time** X All Variants

**Description** The SequenceCounterJumpWidth specifies the maximum allowed gap

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** Definition of whether or not validation of the CRC is supported.

<span id="page-87-1"></span>**Range** CRC\_IGNORED The Timesync module accepts Time

88 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

<span id="page-87-0"></span>Synchronization messages, which are

CRC secured (without actually validating the CRC) and those, which are not CRC secured. That means, the Timesync module ignores the CRC.

**Name** CanTSynRxCrcValidated [ECUC\_CanTSyn\_00021]

<span id="page-87-2"></span>of the Sequence Counter between two SYNC resp. two OFS

**Link time** – **Post-build time** –

**Name** CanTSynGlobalTimeSequenceCounterJumpWidth [ECUC\_CanTSyn\_00011]

**Parent Container** [CanTSynGlobalTimeSlave](#page-85-1)

**Type** EcucIntegerParamDef

true

**Parent Container** [CanTSynGlobalTimeSlave](#page-85-1)

**Type** EcucIntegerParamDef

messages.

true

**Parent Container** [CanTSynGlobalTimeSlave](#page-85-1)

**Type** EcucEnumerationParamDef

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 15 **Default Value** 0

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 15 **Default Value** 0

**Scope / Dependency** scope: local

**Multiplicity** 1

Time Synchronization messages, which are not CRC secured. All other Time Synchronization messages are

are not CRC secured and Time Synchronization messages which are CRC secured and have the correct CRC. All other Time Synchronization

Time Synchronization messages, which are CRC secured and have the

correct CRC. All other Time Synchronization messages are

messages are ignored.

validate the TMAC.

TMAC\_VALIDATED The Timesync module shall validate the TMAC.

1 This container encloses the configuration of the PDU

that is supposed to contain the global time information.

Time Synchronization messages which

<span id="page-88-1"></span>CRC\_NOT\_VALIDATED The Timesync module accepts only

<span id="page-88-2"></span>ignored. CRC\_OPTIONAL The Timesync module accepts only

<span id="page-88-0"></span>CRC\_VALIDATED The Timesync module accepts only

ignored.

**Pre-compile time** X All Variants

**Link time** – **Post-build time** –

**Description** This parameter controls whether or not TMAC validation shall be

**Range** TMAC\_NOT\_VALIDATED The Timesync module shall not

**Link time** – **Post-build time** –

**Pre-compile time** X All Variants

89 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

**Name** CanTSynRxTmacValidated [ECUC\_CanTSyn\_00048]

**Post-Build Variant**

**Value Configuration**

**Scope / Dependency** scope: local

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**Included Containers**

[CanTSynGlobalTime](#page-90-2)

[SlavePdu](#page-90-2)

**Scope / Dependency** scope: local

**Value**

**Class**

true

**Parent Container** [CanTSynGlobalTimeSlave](#page-85-1)

**Type** EcucEnumerationParamDef

true

**Container Name Multiplicity Scope / Dependency**

supported.

atp.Status=draft

**Tags:**

**Value**

**Class**

+literal

+literal

+literal

CanTSynRxCrcValidated: EcucEnumerationParamDef lowerMultiplicity = 1 upperMultiplicity = 1

+parameter +literal

CanTSynGlobalTimeSequenceCounterJumpWidth: EcucIntegerParamDef

CanTSynGlobalTimeSequenceCounterHysteresis: EcucIntegerParamDef

> CanTSynGlobalTimeFollowUpTimeout: EcucFloatParamDef

> > CanTSynGlobalTimeSlavePdu: EcucParamConfContainerDef

CanTSynRxTmacValidated: EcucEnumerationParamDef

CanTSynGlobalTimeMinMsgGap: EcucFloatParamDef

min = 0 max = 15 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

+parameter

+subContainer

min = 0 max = 15 defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

min = 0.0 lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

lowerMultiplicity = 1 upperMultiplicity = 1

**Figure 10.9: CanTSynGlobalTimeSlave**

90 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

min = 0 max = INF defaultValue = 0 lowerMultiplicity = 1 upperMultiplicity = 1

+parameter

+parameter

CanTSyn: EcucModuleDef lowerMultiplicity = 0 upperMultiplicity = 1

CanTSynGlobalTimeDomain: EcucParamConfContainerDef lowerMultiplicity = 1 upperMultiplicity = \*

+container

CanTSynGlobalTimeSlave: EcucParamConfContainerDef lowerMultiplicity = 0 upperMultiplicity = 1

+subContainer

AUTOSAR CP R21-11

CRC\_VALIDATED: EcucEnumerationLiteralDef

CRC\_OPTIONAL: EcucEnumerationLiteralDef

> TMAC\_VALIDATED: EcucEnumerationLiteralDef

> TMAC\_NOT\_VALIDATED: EcucEnumerationLiteralDef

+literal

+literal

CRC\_NOT\_VALIDATED: EcucEnumerationLiteralDef

CRC\_IGNORED: EcucEnumerationLiteralDef

<span id="page-90-0"></span>**10.2.16 CanTSynGlobalTimeSlavePdu**

**Configuration Parameters**

**Multiplicity** 1

**Default Value Post-Build Variant**

**Value Configuration**

**Value**

**Class**

**Range** 0 .. 65535

**Scope / Dependency** scope: local

**Type** Reference to Pdu

**Scope / Dependency** scope: local

<span id="page-90-1"></span>**10.3 Published Information**

**Multiplicity** 1

**Post-Build Variant**

**Value Configuration**

**No Included Containers**

**Value**

**Class**

**SWS Item** [ECUC\_CanTSyn\_00014] **Container Name** CanTSynGlobalTimeSlavePdu **Parent Container** [CanTSynGlobalTimeSlave](#page-85-1)

**Parent Container** [CanTSynGlobalTimeSlavePdu](#page-90-2)

false

**Parent Container** [CanTSynGlobalTimeSlavePdu](#page-90-2)

true

<span id="page-90-2"></span>information.

**Description** This container encloses the configuration of the PDU that is supposed to contain the global time information.

**Description** This represents the handle ID of the PDU that contains the global time

**Type** EcucIntegerParamDef (Symbolic Name generated for this parameter)

**Pre-compile time** X All Variants

**Name** CanTSynGlobalTimeSlaveHandleId [ECUC\_CanTSyn\_00013]

**Link time** – **Post-build time** –

**Name** CanTSynGlobalTimePduRef [ECUC\_CanTSyn\_00040]

receive the Pdu.

For details, refer to the chapter 10.3 "Published Information" in [\[3\]](#page-7-6).

**Description** This represents the reference to the Pdu taken to transmit the global

**Pre-compile time** X All Variants

91 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN

**Link time** – **Post-build time** –

time information. The global time master of a global time domain acts as the sender of the Pdu while all the time slaves are supposed to

<span id="page-91-0"></span>**A Not applicable requirements**

*[20069\)](#page-19-8)*

<span id="page-91-1"></span>**[SWS\_CanTSyn\_00999]** dThese requirements on Time Synchronization from the RS Time Synchronization [\[1\]](#page-7-4) are not applicable to [CanTSyn](#page-7-3), because they refer either to network types other than CAN or to the Time Base Manager module.c*[\(RS\\_TS\\_00002,](#page-10-6) [RS\\_TS\\_00005,](#page-10-7) [RS\\_TS\\_00006,](#page-10-8) [RS\\_TS\\_00007,](#page-11-0) [RS\\_TS\\_00008,](#page-11-1) [RS\\_TS\\_00009,](#page-11-2) [RS\\_-](#page-11-3) [TS\\_00010,](#page-11-3) [RS\\_TS\\_00011,](#page-11-4) [RS\\_TS\\_00012,](#page-11-5) [RS\\_TS\\_00013,](#page-11-6) [RS\\_TS\\_00014,](#page-11-7) [RS\\_-](#page-11-8) [TS\\_00015,](#page-11-8) [RS\\_TS\\_00016,](#page-11-9) [RS\\_TS\\_00017,](#page-11-10) [RS\\_TS\\_00018,](#page-11-11) [RS\\_TS\\_00019,](#page-12-1) [RS\\_-](#page-12-2) [TS\\_00021,](#page-12-2) [RS\\_TS\\_00024,](#page-12-3) [RS\\_TS\\_00025,](#page-12-4) [RS\\_TS\\_00026,](#page-12-5) [RS\\_TS\\_00027,](#page-12-6) [RS\\_-](#page-12-7) [TS\\_00029,](#page-12-7) [RS\\_TS\\_00030,](#page-12-8) [RS\\_TS\\_00031,](#page-12-9) [RS\\_TS\\_00032,](#page-12-10) [RS\\_TS\\_00033,](#page-12-11) [RS\\_-](#page-12-12) [TS\\_00035,](#page-12-12) [RS\\_TS\\_00036,](#page-12-13) [RS\\_TS\\_00037,](#page-13-3) [RS\\_TS\\_00038,](#page-13-4) [RS\\_TS\\_20039,](#page-16-3) [RS\\_-](#page-17-0) [TS\\_20040,](#page-17-0) [RS\\_TS\\_20041,](#page-17-1) [RS\\_TS\\_20042,](#page-17-2) [RS\\_TS\\_20043,](#page-17-3) [RS\\_TS\\_20044,](#page-17-4) [RS\\_-](#page-17-5) [TS\\_20045,](#page-17-5) [RS\\_TS\\_20046,](#page-17-6) [RS\\_TS\\_20047,](#page-17-7) [RS\\_TS\\_20048,](#page-17-8) [RS\\_TS\\_20051,](#page-17-9) [RS\\_-](#page-17-10) [TS\\_20052,](#page-17-10) [RS\\_TS\\_20053,](#page-17-11) [RS\\_TS\\_20054,](#page-18-1) [RS\\_TS\\_20058,](#page-18-2) [RS\\_TS\\_20059,](#page-18-3) [RS\\_-](#page-18-4) [TS\\_20060,](#page-18-4) [RS\\_TS\\_20061,](#page-18-5) [RS\\_TS\\_20062,](#page-18-6) [RS\\_TS\\_20063,](#page-18-7) [RS\\_TS\\_20066,](#page-18-8) [RS\\_TS\\_-](#page-19-8)*

92 of 92 Document ID 674: AUTOSAR\_SWS\_TimeSyncOverCAN